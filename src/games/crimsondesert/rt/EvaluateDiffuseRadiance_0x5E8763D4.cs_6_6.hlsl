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

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t28, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t85, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t86, space36);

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
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  int _1208;
  int _1210;
  int _1271;
  int _1272;
  float _1279;
  float _1339;
  float _1340;
  float _1341;
  float _1342;
  int _1348;
  int _1406;
  int _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  int _1450;
  float _1667;
  float _1668;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  float _1691;
  float _1693;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  int _1715;
  int _1778;
  int _1779;
  int _1780;
  int _1781;
  int _1807;
  int _1870;
  int _1871;
  int _1872;
  int _1873;
  int _1879;
  int _1880;
  int _1881;
  int _1882;
  int _1883;
  int _1886;
  int _1887;
  int _1888;
  int _1889;
  int _1892;
  int _1893;
  int _1894;
  int _1895;
  int _1896;
  int _1903;
  int _1924;
  int _1930;
  int _1931;
  int _1932;
  int _1933;
  int _1934;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  int _1997;
  float _2228;
  float _2229;
  float _2230;
  float _2231;
  float _2248;
  float _2249;
  float _2250;
  float _2251;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  bool _2297;
  float _2320;
  float _2321;
  float _2322;
  float _2323;
  float _2409;
  float _2410;
  float _2411;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  half _2559;
  half _2560;
  half _2561;
  half _2562;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  half _2708;
  half _2709;
  half _2710;
  half _2711;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  int _2766;
  int _2767;
  float _2814;
  float _2815;
  float _2816;
  float _2817;
  int _2818;
  int _2819;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  float _2971;
  float _2972;
  float _2973;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _3077;
  float _3112;
  float _3113;
  float _3114;
  float _3136;
  float _3168;
  float _3192;
  float _3250;
  float _3351;
  float _3352;
  float _3353;
  float _3421;
  float _3422;
  float _3423;
  float _3424;
  half _3425;
  half _3426;
  half _3427;
  float _3428;
  float _3429;
  float _3430;
  float _3431;
  float _3432;
  float _3564;
  float _3565;
  float _3566;
  float _3670;
  float _3671;
  float _3672;
  float _3673;
  float _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3815;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  int _3850;
  int _3851;
  float _3882;
  float _3883;
  float _3884;
  float _3885;
  int _3886;
  int _3887;
  float _3917;
  float _3918;
  float _3919;
  float _3920;
  float _3932;
  float _3933;
  float _3934;
  float _3953;
  float _4012;
  float _4071;
  float _4102;
  float _4125;
  float _4179;
  float _4248;
  float _4249;
  float _4250;
  float _4303;
  float _4304;
  float _4305;
  float _4325;
  float _4326;
  float _4327;
  float _4328;
  int _4339;
  int _4397;
  float _4438;
  float _4464;
  float _4465;
  float _4466;
  float _4523;
  float _4524;
  float _4525;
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
  float _1072;
  float _1075;
  float _1076;
  int _1094;
  int _1095;
  float _1103;
  float4 _1130;
  uint _1141;
  float _1157;
  float _1158;
  float _1159;
  float _1161;
  float _1162;
  float _1163;
  float _1164;
  float _1170;
  float _1172;
  float _1180;
  float _1189;
  float _1190;
  float4 _1212;
  float4 _1240;
  int _1250;
  int _1251;
  int _1252;
  int _1265;
  float _1285;
  float _1287;
  float _1288;
  float _1301;
  float _1302;
  float _1303;
  float _1307;
  float _1308;
  float _1309;
  float _1313;
  float _1314;
  float _1315;
  float _1325;
  float _1346;
  float4 _1350;
  float4 _1378;
  int _1388;
  int _1389;
  int _1390;
  int _1403;
  float _1416;
  float _1417;
  float _1418;
  bool _1422;
  bool _1423;
  bool _1424;
  float _1425;
  float _1426;
  float _1427;
  bool _1428;
  bool _1429;
  bool _1430;
  float4 _1452;
  float4 _1471;
  float _1475;
  float _1476;
  float _1477;
  int _1493;
  float _1500;
  float _1501;
  float _1502;
  float _1503;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  float _1516;
  float _1517;
  int _1521;
  int _1522;
  int _1523;
  uint4 _1530;
  float _1547;
  float _1570;
  float _1571;
  float _1572;
  float _1603;
  float _1605;
  float _1612;
  float _1624;
  float _1630;
  float _1631;
  float _1647;
  float _1653;
  float _1673;
  float _1674;
  float _1678;
  float _1679;
  float _1680;
  int _1681;
  int _1699;
  float _1702;
  float _1706;
  float _1707;
  float _1708;
  float4 _1717;
  float4 _1745;
  int _1755;
  int _1756;
  int _1757;
  int _1770;
  int _1793;
  bool _1797;
  int _1798;
  int _1799;
  int _1800;
  int _1801;
  float _1802;
  float4 _1809;
  float4 _1837;
  int _1847;
  int _1848;
  int _1849;
  int _1862;
  int _1898;
  int _1904;
  int _1905;
  int _1906;
  int _1918;
  int _1925;
  int _1935;
  uint _1940;
  int _1946;
  uint _1953;
  float _1955;
  float4 _1957;
  int _1999;
  int _2002;
  int _2004;
  int16_t _2007;
  half _2010;
  half _2011;
  half _2012;
  float _2018;
  float _2019;
  float _2020;
  float _2045;
  float _2046;
  float _2047;
  float _2059;
  float _2060;
  float _2061;
  float _2063;
  bool _2065;
  float _2069;
  float _2085;
  float _2086;
  float _2087;
  float _2109;
  float _2112;
  float _2115;
  float _2124;
  float _2125;
  float _2126;
  float _2146;
  float _2149;
  float _2152;
  float _2153;
  float _2157;
  float _2158;
  float _2159;
  float _2185;
  float _2189;
  float _2214;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  int _2225;
  float _2234;
  float _2259;
  float _2269;
  float _2270;
  float _2271;
  float _2273;
  float _2274;
  float _2286;
  bool _2287;
  float _2301;
  float _2302;
  float _2305;
  float _2326;
  float _2330;
  float _2332;
  float _2336;
  float _2337;
  float _2338;
  float _2368;
  float _2373;
  float _2374;
  half4 _2401;
  float _2417;
  float _2419;
  float _2420;
  float _2421;
  float _2426;
  float _2427;
  float _2428;
  float _2448;
  float _2452;
  float _2459;
  float _2460;
  bool _2467;
  float _2476;
  float _2477;
  float _2478;
  float _2498;
  float _2502;
  bool _2513;
  float _2514;
  float _2515;
  float _2516;
  int _2517;
  float _2523;
  float _2524;
  int _2527;
  int _2528;
  uint _2531;
  uint _2532;
  half4 _2549;
  int _2563;
  float4 _2565;
  float4 _2571;
  float4 _2577;
  float4 _2583;
  float _2588;
  float _2592;
  float _2596;
  float _2600;
  float _2603;
  float _2604;
  float _2605;
  float _2606;
  float _2609;
  float _2625;
  float _2631;
  float _2643;
  float _2647;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  float _2652;
  float _2655;
  float _2658;
  float _2661;
  float _2663;
  float _2664;
  float _2665;
  float _2666;
  float _2667;
  float _2672;
  float _2685;
  float _2687;
  float _2693;
  float _2731;
  float _2735;
  float _2739;
  float _2742;
  float _2743;
  bool _2754;
  float _2787;
  float _2791;
  float _2795;
  bool _2806;
  int _2829;
  int _2830;
  uint _2833;
  uint _2834;
  uint _2853;
  float4 _2855;
  float4 _2861;
  float4 _2867;
  float4 _2873;
  float _2878;
  float _2882;
  float _2886;
  float _2890;
  float _2893;
  float _2894;
  float _2895;
  float _2896;
  float _2899;
  float _2915;
  float _2921;
  float _2933;
  float _2937;
  float _2938;
  float _2939;
  float _2940;
  float _2941;
  float _2942;
  float _2945;
  float _2948;
  float _2951;
  float _2953;
  float _2979;
  float _3000;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3005;
  float _3025;
  float _3029;
  float _3033;
  float _3048;
  float4 _3052;
  float _3057;
  float _3062;
  float _3064;
  float _3071;
  float _3078;
  half _3079;
  half _3080;
  half _3081;
  half _3095;
  half _3096;
  half _3097;
  bool _3100;
  float _3195;
  float _3201;
  float _3206;
  float _3210;
  float _3212;
  float _3214;
  float _3220;
  float _3221;
  float _3227;
  float2 _3255;
  float _3274;
  float _3275;
  float _3277;
  float _3283;
  float _3286;
  float _3289;
  float _3295;
  float _3296;
  float _3297;
  float _3316;
  float _3324;
  float _3336;
  float _3339;
  float _3345;
  float _3366;
  float _3367;
  float _3373;
  float _3375;
  float _3382;
  float _3383;
  float _3384;
  float _3385;
  float _3404;
  bool _3406;
  float _3407;
  float _3408;
  float _3409;
  float _3410;
  half _3413;
  half _3414;
  half _3415;
  float _3440;
  float _3448;
  float _3459;
  float _3461;
  float _3462;
  float _3463;
  float _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3469;
  float _3470;
  float _3471;
  float _3476;
  float _3478;
  float _3481;
  float _3482;
  float _3484;
  float _3487;
  float _3488;
  float _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3511;
  float _3515;
  float _3526;
  float _3528;
  float _3530;
  float _3535;
  float _3536;
  float _3540;
  float _3541;
  float _3542;
  float _3543;
  float _3571;
  float _3572;
  float _3573;
  float _3574;
  float _3578;
  float _3579;
  float _3580;
  float _3584;
  float _3585;
  float _3586;
  float _3590;
  float _3594;
  bool _3605;
  float _3613;
  float _3614;
  float _3615;
  float _3619;
  float _3623;
  bool _3634;
  float _3636;
  float _3637;
  float _3638;
  float _3639;
  int _3640;
  float _3646;
  float _3647;
  int _3650;
  int _3651;
  uint _3654;
  uint _3655;
  int _3674;
  float4 _3676;
  float4 _3682;
  float4 _3688;
  float4 _3694;
  float _3699;
  float _3703;
  float _3707;
  float _3711;
  float _3714;
  float _3715;
  float _3716;
  float _3717;
  float _3720;
  float _3736;
  float _3742;
  float _3754;
  float _3758;
  float _3759;
  float _3760;
  float _3761;
  float _3762;
  float _3763;
  float _3766;
  float _3769;
  float _3772;
  float _3774;
  float _3778;
  float _3783;
  float _3796;
  float _3798;
  float _3804;
  float _3819;
  float _3823;
  float _3827;
  bool _3838;
  float _3855;
  float _3859;
  float _3863;
  bool _3874;
  int _3897;
  int _3898;
  uint _3901;
  uint _3902;
  float _3940;
  float _3954;
  float _3955;
  float _3956;
  float _3960;
  float _3964;
  float _3968;
  float _3983;
  float4 _3987;
  float _3992;
  float _3997;
  float _3999;
  float _4006;
  uint4 _4018;
  float _4024;
  float _4027;
  float _4031;
  float _4032;
  float _4033;
  float _4034;
  float _4126;
  float _4128;
  float _4129;
  float _4135;
  float _4140;
  float _4143;
  float _4150;
  float _4156;
  float2 _4182;
  float _4186;
  float _4196;
  float _4197;
  float _4198;
  float _4217;
  float _4223;
  float _4233;
  float _4236;
  float _4242;
  float _4264;
  float _4266;
  float _4273;
  float _4274;
  float _4275;
  float _4276;
  float _4292;
  float _4306;
  float _4307;
  float _4308;
  float _4312;
  float _4313;
  float _4314;
  float4 _4341;
  float4 _4369;
  int _4379;
  int _4380;
  int _4381;
  int _4394;
  float _4417;
  float _4421;
  float _4441;
  bool _4442;
  float4 _4450;
  float _4473;
  float _4477;
  float4 _4481;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4495;
  float _4496;
  float _4500;
  float _4510;
  float _4511;
  float _4512;
  float _4513;
  float _4518;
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
  _103 = ((uint)((uint)(_97.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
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
  _177 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_frameNumber.x)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_103 > (uint)11) || !(((uint)_103 < (uint)21) || (_103 == 107))) {
    _194 = (_103 == 40);
  } else {
    _194 = true;
  }
  _197 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].x;
  _198 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].y;
  _199 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].z;
  _200 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].w;
  _202 = rsqrt(dot(float3(_197, _198, _199), float3(_197, _198, _199)));  // [sem: invLength]
  _203 = _202 * _197;
  _204 = _202 * _198;
  _205 = _202 * _199;
  _206 = (_200 < 0.0f);
  _207 = abs(_200);
  if ((_207 > 0.0f) && (_207 < 10000.0f)) {
    _213 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _219 = __3__36__0__0__g_raytracingNormal.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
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
    _243 = _240 + _166;
    _244 = _241 + _167;
    _245 = _242 + _168;
    _247 = 0;
    while(true) {
      _249 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_247) + (int)(20)))];
      _277 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_247) + (int)(36)))];
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_298 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _243) * _249.w) + _277.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _244) * _249.w) + _277.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _245) * _249.w) + _277.z), float2(_83, _84), _177, _frameNumber.x);
      _287 = (int)(floor(_rndx_surfel_jitter_298.x));
      _288 = (int)(floor(_rndx_surfel_jitter_298.y));
      _289 = (int)(floor(_rndx_surfel_jitter_298.z));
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
        float3 _rndx_surfel_jitter_377 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _322) * _328.w) + _356.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _323) * _328.w) + _356.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _324) * _328.w) + _356.z), float2(_83, _84), _177, _frameNumber.x);
        _366 = (int)(floor(_rndx_surfel_jitter_377.x));
        _367 = (int)(floor(_rndx_surfel_jitter_377.y));
        _368 = (int)(floor(_rndx_surfel_jitter_377.z));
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
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_443 = RenoDXSurfelVoxelJitterInPlane(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _322) * _394.w) + _422.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _323) * _394.w) + _422.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _324) * _394.w) + _422.z), float2(_83, _84), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
              _432 = (int)(floor(_rndx_surfel_jitter_443.x));
              _433 = (int)(floor(_rndx_surfel_jitter_443.y));
              _434 = (int)(floor(_rndx_surfel_jitter_443.z));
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
                  // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                  // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
                  // before rounding to a grid cell. This preserves its depth along the lookup direction.
                  float3 _rndx_surfel_jitter_536 = RenoDXSurfelVoxelJitterInPlane(float3((((_322 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _487.w) + _515.x, (((_323 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _487.w) + _515.y, (((_324 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _487.w) + _515.z), float2(_83, _84), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
                  _525 = (int)(floor(_rndx_surfel_jitter_536.x));
                  _526 = (int)(floor(_rndx_surfel_jitter_536.y));
                  _527 = (int)(floor(_rndx_surfel_jitter_536.z));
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
                              _828 = ((-0.0f - _166) - _240) + _766;
                              _831 = ((-0.0f - _167) - _241) + _767;
                              _834 = ((-0.0f - _168) - _242) + _768;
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
  if ((_171 > (_lightingParams.z * 0.875f)) && (!_1007)) {
    _1020 = (_171 < (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 11585.126f));
  } else {
    _1020 = false;
  }
  _1031 = ((_1005 * _203) + _166) + _diffViewPosAccurate.x;
  _1032 = ((_1005 * _204) + _167) + _diffViewPosAccurate.y;
  _1033 = ((_1005 * _205) + _168) + _diffViewPosAccurate.z;
  _1069 = mad((_viewProjRelativePrev[3].z), _1033, mad((_viewProjRelativePrev[3].y), _1032, ((_viewProjRelativePrev[3].x) * _1031))) + (_viewProjRelativePrev[3].w);
  _1072 = (mad((_viewProjRelativePrev[2].z), _1033, mad((_viewProjRelativePrev[2].y), _1032, ((_viewProjRelativePrev[2].x) * _1031))) + (_viewProjRelativePrev[2].w)) / _1069;
  _1075 = (((mad((_viewProjRelativePrev[0].z), _1033, mad((_viewProjRelativePrev[0].y), _1032, ((_viewProjRelativePrev[0].x) * _1031))) + (_viewProjRelativePrev[0].w)) / _1069) * 0.5f) + 0.5f;
  _1076 = 0.5f - (((mad((_viewProjRelativePrev[1].z), _1033, mad((_viewProjRelativePrev[1].y), _1032, ((_viewProjRelativePrev[1].x) * _1031))) + (_viewProjRelativePrev[1].w)) / _1069) * 0.5f);
  if (_206) {
    if (_1007) {
      _1094 = (int)(_1075 * _bufferSizeAndInvSize.x);
      _1095 = (int)(_1076 * _bufferSizeAndInvSize.y);
      _1103 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1094, _1095, 0)))).x) & 16777215)))) * 5.960465e-08f));
      if ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f)))) {
        if (((_1103 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1103 - _1069) < max(0.5f, (_1069 * 0.05f)))) {
          _1130 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1075, _1076), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1130.w >= 0.0f))) {
            _1141 = __3__36__0__0__g_sceneNormal.Load(int3(_1094, _1095, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
            _1157 = min(1.0f, ((((float)((uint)((uint)(_1141.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1141.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1141.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1161 = rsqrt(dot(float3(_1157, _1158, _1159), float3(_1157, _1158, _1159)));  // [sem: invLength]
            _1162 = _1161 * _1157;
            _1163 = _1161 * _1158;
            _1164 = _1161 * _1159;
            _1170 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1162, _1163, _1164)) > 0.2f), 1.0f, 0.0f);
            _1172 = saturate(_171 * 0.01f);  // [sem: expr_sat]
            _1180 = (float)((bool)(abs(_nearFarProj.x - _1103) < (_1103 * 0.5f)));
            _1185 = _1162;
            _1186 = _1163;
            _1187 = _1164;
            _1188 = 0.8f;
            _1189 = _renderParams2.x * _renderParams2.x;
            _1190 = ((_1170 - (_1170 * _1172)) + _1172) * _1189;
            _1199 = ((_1005 * 0.9999f) * _renderParams2.x);
            _1200 = _1185;
            _1201 = _1186;
            _1202 = _1187;
            _1203 = _1188;
            _1204 = ((_1190 * min(10000.0f, _1130.x)) * _1180);
            _1205 = ((_1190 * min(10000.0f, _1130.y)) * _1180);
            _1206 = ((_1190 * min(10000.0f, _1130.z)) * _1180);
            _1207 = _1189;
            _1208 = 1;
          } else {
            _1199 = _1005;
            _1200 = _992;
            _1201 = _993;
            _1202 = _994;
            _1203 = _995;
            _1204 = 0.0f;
            _1205 = 0.0f;
            _1206 = 0.0f;
            _1207 = 0.0f;
            _1208 = 0;
          }
        } else {
          _1199 = _1005;
          _1200 = _992;
          _1201 = _993;
          _1202 = _994;
          _1203 = _995;
          _1204 = 0.0f;
          _1205 = 0.0f;
          _1206 = 0.0f;
          _1207 = 0.0f;
          _1208 = 0;
        }
      } else {
        _1199 = _1005;
        _1200 = _992;
        _1201 = _993;
        _1202 = _994;
        _1203 = _995;
        _1204 = 0.0f;
        _1205 = 0.0f;
        _1206 = 0.0f;
        _1207 = 0.0f;
        _1208 = 0;
      }
    } else {
      _1199 = _1005;
      _1200 = _992;
      _1201 = _993;
      _1202 = _994;
      _1203 = _995;
      _1204 = 0.0f;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0.0f;
      _1208 = 0;
    }
  } else {
    if (_1007 && ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f))))) {
      _1094 = (int)(_1075 * _bufferSizeAndInvSize.x);
      _1095 = (int)(_1076 * _bufferSizeAndInvSize.y);
      _1103 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1094, _1095, 0)))).x) & 16777215)))) * 5.960465e-08f));
      if ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f)))) {
        if (((_1103 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1103 - _1069) < max(0.5f, (_1069 * 0.05f)))) {
          _1130 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1075, _1076), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1130.w >= 0.0f))) {
            _1141 = __3__36__0__0__g_sceneNormal.Load(int3(_1094, _1095, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
            _1157 = min(1.0f, ((((float)((uint)((uint)(_1141.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1141.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1141.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1161 = rsqrt(dot(float3(_1157, _1158, _1159), float3(_1157, _1158, _1159)));  // [sem: invLength]
            _1162 = _1161 * _1157;
            _1163 = _1161 * _1158;
            _1164 = _1161 * _1159;
            _1170 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1162, _1163, _1164)) > 0.2f), 1.0f, 0.0f);
            _1172 = saturate(_171 * 0.01f);  // [sem: expr_sat]
            _1180 = (float)((bool)(abs(_nearFarProj.x - _1103) < (_1103 * 0.5f)));
            _1185 = _992;
            _1186 = _993;
            _1187 = _994;
            _1188 = _995;
            _1189 = _renderParams2.x * _renderParams2.x;
            _1190 = ((_1170 - (_1170 * _1172)) + _1172) * _1189;
            _1199 = ((_1005 * 0.9999f) * _renderParams2.x);
            _1200 = _1185;
            _1201 = _1186;
            _1202 = _1187;
            _1203 = _1188;
            _1204 = ((_1190 * min(10000.0f, _1130.x)) * _1180);
            _1205 = ((_1190 * min(10000.0f, _1130.y)) * _1180);
            _1206 = ((_1190 * min(10000.0f, _1130.z)) * _1180);
            _1207 = _1189;
            _1208 = 1;
          } else {
            _1199 = _1005;
            _1200 = _992;
            _1201 = _993;
            _1202 = _994;
            _1203 = _995;
            _1204 = 0.0f;
            _1205 = 0.0f;
            _1206 = 0.0f;
            _1207 = 0.0f;
            _1208 = 0;
          }
        } else {
          _1199 = _1005;
          _1200 = _992;
          _1201 = _993;
          _1202 = _994;
          _1203 = _995;
          _1204 = 0.0f;
          _1205 = 0.0f;
          _1206 = 0.0f;
          _1207 = 0.0f;
          _1208 = 0;
        }
      } else {
        _1199 = _1005;
        _1200 = _992;
        _1201 = _993;
        _1202 = _994;
        _1203 = _995;
        _1204 = 0.0f;
        _1205 = 0.0f;
        _1206 = 0.0f;
        _1207 = 0.0f;
        _1208 = 0;
      }
    } else {
      _1199 = _1005;
      _1200 = _992;
      _1201 = _993;
      _1202 = _994;
      _1203 = _995;
      _1204 = 0.0f;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0.0f;
      _1208 = 0;
    }
  }
  _1210 = 0;
  while(true) {
    _1212 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1210) + (int)(20)))];
    _1240 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1210) + (int)(36)))];
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1258 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _166) * _1212.w) + _1240.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _167) * _1212.w) + _1240.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _168) * _1212.w) + _1240.z), float2(_83, _84), _177, _frameNumber.x);
    _1250 = (int)(floor(_rndx_surfel_jitter_1258.x));
    _1251 = (int)(floor(_rndx_surfel_jitter_1258.y));
    _1252 = (int)(floor(_rndx_surfel_jitter_1258.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1250 >= (int)((int)(_1212.x + -63.0f))) && ((int)_1250 < (int)((int)(_1212.x + 63.0f)))) && (((int)_1251 >= (int)((int)(_1212.y + -31.0f))) && ((int)_1251 < (int)((int)(_1212.y + 31.0f))))) && (((int)_1252 >= (int)((int)(_1212.z + -63.0f))) && ((int)_1252 < (int)((int)(_1212.z + 63.0f))))) {
      _1271 = (_1250 & 127);
      _1272 = _1210;
    } else {
      _1265 = (int)(_1210) + (int)(1);
      if ((uint)_1265 < (uint)8) {
        _1210 = _1265;
        continue;
      } else {
        _1271 = -10000;
        _1272 = -10000;
      }
    }
    if (!(_1271 == -10000)) {
      _1279 = ((float)((int)((int)((uint)(1) << (_1272 & 31)))));
    } else {
      _1279 = 1.0f;
    }
    _1285 = select(_194, (((frac(frac(dot(float2(((_177 * 32.665f) + _83), ((_177 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1279) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x), 0.0f);
    if (_1020) {
      _1287 = _lightingParams.z * 1.3434899f;
      _1288 = -0.0f - _1287;
      if (((_168 > _1288) && (_168 < _1287)) && (((_166 > _1288) && (_166 < _1287)) && ((_167 > _1288) && (_167 < _1287)))) {
        _1301 = 1.0f / _203;
        _1302 = 1.0f / _204;
        _1303 = 1.0f / _205;
        _1307 = _1301 * (_1288 - _166);
        _1308 = _1302 * (_1288 - _167);
        _1309 = _1303 * (_1288 - _168);
        _1313 = _1301 * (_1287 - _166);
        _1314 = _1302 * (_1287 - _167);
        _1315 = _1303 * (_1287 - _168);
        _1325 = min(min(max(_1307, _1313), max(_1308, _1314)), max(_1309, _1315));
        if ((_1325 > 0.0f) && ((_1325 >= 0.0f) && (max(max(min(_1307, _1313), min(_1308, _1314)), min(_1309, _1315)) <= _1325))) {
          _1339 = _1325;
          _1340 = ((_1325 * _203) + _166);
          _1341 = ((_1325 * _204) + _167);
          _1342 = ((_1325 * _205) + _168);
        } else {
          _1339 = 0.0f;
          _1340 = _166;
          _1341 = _167;
          _1342 = _168;
        }
      } else {
        _1339 = 0.0f;
        _1340 = _166;
        _1341 = _167;
        _1342 = _168;
      }
      _1346 = select(((_1199 > 0.0f) && (_1207 >= 1.0f)), _1199, 256.0f);
      _1348 = 0;
      while(true) {
        _1350 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1348) + (int)(20)))];
        _1378 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1348) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_1396 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1340) * _1350.w) + _1378.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1341) * _1350.w) + _1378.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1342) * _1350.w) + _1378.z), float2(_83, _84), _177, _frameNumber.x);
        _1388 = (int)(floor(_rndx_surfel_jitter_1396.x));
        _1389 = (int)(floor(_rndx_surfel_jitter_1396.y));
        _1390 = (int)(floor(_rndx_surfel_jitter_1396.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_1388 >= (int)((int)(_1350.x + -63.0f))) && ((int)_1388 < (int)((int)(_1350.x + 63.0f)))) && (((int)_1389 >= (int)((int)(_1350.y + -31.0f))) && ((int)_1389 < (int)((int)(_1350.y + 31.0f))))) && (((int)_1390 >= (int)((int)(_1350.z + -63.0f))) && ((int)_1390 < (int)((int)(_1350.z + 63.0f)))))) {
          _1403 = (int)(_1348) + (int)(1);
          if ((uint)_1403 < (uint)8) {
            _1348 = _1403;
            continue;
          } else {
            _1406 = -10000;
          }
        } else {
          _1406 = _1348;
        }
        if (!((_1406 == -10000) || ((int)_1406 > (int)4))) {
          _1416 = _1340 + (_1285 * _203);
          _1417 = _1341 + (_1285 * _204);
          _1418 = _1342 + (_1285 * _205);
          _1422 = (_203 == 0.0f);
          _1423 = (_204 == 0.0f);
          _1424 = (_205 == 0.0f);
          _1425 = select(_1422, 0.0f, (1.0f / _203));
          _1426 = select(_1423, 0.0f, (1.0f / _204));
          _1427 = select(_1424, 0.0f, (1.0f / _205));
          _1428 = (_203 > 0.0f);
          _1429 = (_204 > 0.0f);
          _1430 = (_205 > 0.0f);
          if (_1346 > 0.0f) {
            _1443 = 0;
            _1444 = 0.0f;
            _1445 = 0.0f;
            _1446 = _1418;
            _1447 = _1417;
            _1448 = _1416;
            while(true) {
              _1450 = 0;
              while(true) {
                _1452 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1450) + (int)(20)))];
                _1471 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1450) + (int)(36)))];
                _1475 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1448) * _1452.w) + _1471.x;
                _1476 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1447) * _1452.w) + _1471.y;
                _1477 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1446) * _1452.w) + _1471.z;
                if (!((_1477 >= (_1452.z + -63.0f)) && ((_1475 >= (_1452.x + -63.0f)) && (_1476 >= (_1452.y + -31.0f)))) || (((_1477 >= (_1452.z + -63.0f)) && ((_1475 >= (_1452.x + -63.0f)) && (_1476 >= (_1452.y + -31.0f)))) && (!((_1477 < (_1452.z + 63.0f)) && ((_1475 < (_1452.x + 63.0f)) && (_1476 < (_1452.y + 31.0f))))))) {
                  _1493 = (int)(_1450) + (int)(1);
                  if ((int)_1493 < (int)8) {
                    _1450 = _1493;
                    continue;
                  } else {
                    _1693 = _1445;
                    _1694 = _1446;
                    _1695 = _1447;
                    _1696 = _1448;
                    _1697 = _1444;
                    _1698 = -10000.0f;
                  }
                } else {
                  if (_1450 == -10000) {
                    _1687 = _1445;
                    _1688 = _1446;
                    _1689 = _1447;
                    _1690 = _1448;
                    _1691 = _1444;
                    _1693 = _1687;
                    _1694 = _1688;
                    _1695 = _1689;
                    _1696 = _1690;
                    _1697 = _1691;
                    _1698 = -10000.0f;
                  } else {
                    _1500 = (float)((int)((int)((uint)(1) << (_1450 & 31))));
                    _1501 = _1500 * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                    _1502 = 1.0f / _1500;
                    _1503 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.0078125f;
                    _1512 = _1502 * ((_1448 * _1503) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x);
                    _1513 = _1502 * (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.015625f) * _1447) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y);
                    _1514 = _1502 * ((_1446 * _1503) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z);
                    _1515 = _1512 * 64.0f;
                    _1516 = _1513 * 32.0f;
                    _1517 = _1514 * 64.0f;
                    _1521 = (int)(floor(_1515));
                    _1522 = (int)(floor(_1516));
                    _1523 = (int)(floor(_1517));
                    // [sem: _3__36__0__0__g_axisAlignedDistance_load]
                    _1530 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1521 & 63), (_1522 & 31), ((int)(_1523 & 63) | (int)((int)(_1450) << 6)), 0));
                    _1547 = saturate(((float)((uint)((uint)((uint)((uint)(_1530.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
                    _1570 = _1515 - ((float)((int)(_1521)));
                    _1571 = _1516 - ((float)((int)(_1522)));
                    _1572 = _1517 - ((float)((int)(_1523)));
                    _1603 = max(((_1501 * 0.5f) * min(min(select(_1422, 999999.0f, ((select(_1428, 1.0f, 0.0f) - frac(_1512 * 256.0f)) * _1425)), select(_1423, 999999.0f, ((select(_1429, 1.0f, 0.0f) - frac(_1513 * 128.0f)) * _1426))), select(_1424, 999999.0f, ((select(_1430, 1.0f, 0.0f) - frac(_1514 * 256.0f)) * _1427)))), ((_1501 * 2.0f) * min(min(select(_1422, 999999.0f, (select(_1428, ((0.01f - _1570) + ((float)((uint)((uint)(((uint)((uint)(_1530.x)) >> 4) & 15))))), ((0.99f - _1570) - ((float)((uint)((uint)(_1530.x & 15)))))) * _1425)), select(_1423, 999999.0f, (select(_1429, ((0.01f - _1571) + ((float)((uint)((uint)(((uint)((uint)(_1530.y)) >> 4) & 15))))), ((0.99f - _1571) - ((float)((uint)((uint)(_1530.y & 15)))))) * _1426))), select(_1424, 999999.0f, (select(_1430, ((0.01f - _1572) + ((float)((uint)((uint)(((uint)((uint)(_1530.z)) >> 4) & 15))))), ((0.99f - _1572) - ((float)((uint)((uint)(_1530.z & 15)))))) * _1427)))));
                    _1605 = (float)((bool)(_1547 > 0.0f));
                    if (((uint)_1443 < (uint)16) || (_1445 < min(32.0f, (_1501 * 32.0f)))) {
                      _1612 = frac(_1514);
                      // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                      _1624 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1512, _1513, (((((float)((uint)((uint)((uint)(_1450)) * (uint)(130)))) + 1.0f) + ((select((_1612 < 0.0f), 1.0f, 0.0f) + _1612) * 128.0f)) * 0.00096153846f)), 0.0f);
                      _1630 = _1445 * 0.01f;
                      _1631 = 1.0f / _1501;
                      _1647 = (_1624.x + ((_171 * _171) * 0.0002f)) / (((max(((_1501 * 1.06066f) * saturate((_1445 * 0.5f) + 0.5f)), _1630) - _1630) * saturate(((max(1.0f, (_1631 * 0.5f)) * _1631) * min(_1445, max(0.0f, (_1346 - _1445)))) + -1.0f)) + _1630);
                      _1653 = saturate((saturate(1.0f - (_1647 * _1647)) * _1605) + _1444);  // [sem: expr_sat]
                      if (!(((int)_1450 > (int)2) || (_1624.x > _1501))) {
                        _1667 = _1653;  // [sem: expr_sat]
                        _1668 = min(_1603, _1624.x);
                      } else {
                        _1667 = _1653;  // [sem: expr_sat]
                        _1668 = _1603;
                      }
                    } else {
                      if (!((_1530.w & 1) == 0)) {
                        _1667 = saturate((_1605 * 0.5f) + _1444);  // [sem: expr_sat]
                        _1668 = _1603;
                      } else {
                        _1667 = _1444;  // [sem: expr_sat]
                        _1668 = _1603;
                      }
                    }
                    if (!(_1667 >= 0.5f)) {
                      _1673 = max(_1668, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                      _1674 = _1673 + _1445;
                      _1678 = (_1673 * _203) + _1448;
                      _1679 = (_1673 * _204) + _1447;
                      _1680 = (_1673 * _205) + _1446;
                      _1681 = (int)(_1443) + (int)(1);
                      if (((uint)_1681 < (uint)192) && (_1674 < _1346)) {
                        _1443 = _1681;
                        _1444 = _1667;
                        _1445 = _1674;
                        _1446 = _1680;
                        _1447 = _1679;
                        _1448 = _1678;
                        __loop_jump_target = 1442;
                        break;
                      } else {
                        _1687 = _1674;
                        _1688 = _1680;
                        _1689 = _1679;
                        _1690 = _1678;
                        _1691 = _1667;
                        _1693 = _1687;
                        _1694 = _1688;
                        _1695 = _1689;
                        _1696 = _1690;
                        _1697 = _1691;
                        _1698 = -10000.0f;
                      }
                    } else {
                      _1693 = _1445;
                      _1694 = _1446;
                      _1695 = _1447;
                      _1696 = _1448;
                      _1697 = _1547;
                      _1698 = ((float)((int)(_1450)));
                    }
                  }
                }
                break;
              }
              if (__loop_jump_target == 1442) {
                __loop_jump_target = -1;
                continue;
              }
              if (__loop_jump_target != -1) {
                break;
              }
              break;
            }
          } else {
            _1693 = 0.0f;
            _1694 = _1418;
            _1695 = _1417;
            _1696 = _1416;
            _1697 = 0.0f;
            _1698 = -10000.0f;
          }
          _1699 = (int)(_1698);
          if ((uint)_1699 < (uint)8) {
            _1702 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f;
            _1706 = _1696 - (_1702 * _203);
            _1707 = _1695 - (_1702 * _204);
            _1708 = _1694 - (_1702 * _205);
            if ((int)_1699 < (int)6) {
              _1715 = 0;
              while(true) {
                _1717 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1715) + (int)(20)))];
                _1745 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1715) + (int)(36)))];
                // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
                // before rounding to a grid cell. This preserves its depth along the lookup direction.
                float3 _rndx_surfel_jitter_1763 = RenoDXSurfelVoxelJitterInPlane(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1706) * _1717.w) + _1745.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1707) * _1717.w) + _1745.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1708) * _1717.w) + _1745.z), float2(_83, _84), _177, _frameNumber.x, float3(_203, _204, _205));
                _1755 = (int)(floor(_rndx_surfel_jitter_1763.x));
                _1756 = (int)(floor(_rndx_surfel_jitter_1763.y));
                _1757 = (int)(floor(_rndx_surfel_jitter_1763.z));
                // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                if (((((int)_1755 >= (int)((int)(_1717.x + -63.0f))) && ((int)_1755 < (int)((int)(_1717.x + 63.0f)))) && (((int)_1756 >= (int)((int)(_1717.y + -31.0f))) && ((int)_1756 < (int)((int)(_1717.y + 31.0f))))) && (((int)_1757 >= (int)((int)(_1717.z + -63.0f))) && ((int)_1757 < (int)((int)(_1717.z + 63.0f))))) {
                  _1778 = (_1755 & 127);
                  _1779 = (_1756 & 63);
                  _1780 = (_1757 & 127);
                  _1781 = _1715;
                } else {
                  _1770 = (int)(_1715) + (int)(1);
                  if ((uint)_1770 < (uint)8) {
                    _1715 = _1770;
                    continue;
                  } else {
                    _1778 = -10000;
                    _1779 = -10000;
                    _1780 = -10000;
                    _1781 = -10000;
                  }
                }
                if (!((uint)_1781 > (uint)5)) {
                  _1793 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1778, _1779, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1781)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1780)))), 0)))).x) & 4194303;
                  _1797 = (_1793 != 0) && ((uint)((int)(_1793) + (int)(4)) < (uint)3145729);
                  _1798 = select(_1797, _1778, -10000);
                  _1799 = select(_1797, _1779, -10000);
                  _1800 = select(_1797, _1780, -10000);
                  _1801 = select(_1797, _1781, -10000);
                  _1802 = _1702 * ((float)((int)((int)((uint)(1) << (_1781 & 31)))));
                  _1807 = 0;
                  while(true) {
                    _1809 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1807) + (int)(20)))];
                    _1837 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1807) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                    // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
                    // before rounding to a grid cell. This preserves its depth along the lookup direction.
                    float3 _rndx_surfel_jitter_1855 = RenoDXSurfelVoxelJitterInPlane(float3((((_1706 - _1802) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _1809.w) + _1837.x, (((_1707 - _1802) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _1809.w) + _1837.y, (((_1708 - _1802) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _1809.w) + _1837.z), float2(_83, _84), _177, _frameNumber.x, float3(_203, _204, _205));
                    _1847 = (int)(floor(_rndx_surfel_jitter_1855.x));
                    _1848 = (int)(floor(_rndx_surfel_jitter_1855.y));
                    _1849 = (int)(floor(_rndx_surfel_jitter_1855.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_1847 >= (int)((int)(_1809.x + -63.0f))) && ((int)_1847 < (int)((int)(_1809.x + 63.0f)))) && (((int)_1848 >= (int)((int)(_1809.y + -31.0f))) && ((int)_1848 < (int)((int)(_1809.y + 31.0f))))) && (((int)_1849 >= (int)((int)(_1809.z + -63.0f))) && ((int)_1849 < (int)((int)(_1809.z + 63.0f))))) {
                      _1870 = (_1847 & 127);
                      _1871 = (_1848 & 63);
                      _1872 = (_1849 & 127);
                      _1873 = _1807;
                    } else {
                      _1862 = (int)(_1807) + (int)(1);
                      if ((uint)_1862 < (uint)8) {
                        _1807 = _1862;
                        continue;
                      } else {
                        _1870 = -10000;
                        _1871 = -10000;
                        _1872 = -10000;
                        _1873 = -10000;
                      }
                    }
                    if (!((uint)_1873 > (uint)5)) {
                      if (_1793 == 0) {
                        _1879 = 0;
                        _1880 = _1801;
                        _1881 = _1800;
                        _1882 = _1799;
                        _1883 = _1798;
                        while(true) {
                          _1892 = 0;
                          _1893 = _1880;
                          _1894 = _1881;
                          _1895 = _1882;
                          _1896 = _1883;
                          while(true) {
                            _1903 = 0;
                            while(true) {
                              _1904 = (int)(_1903) + (int)(_1870);
                              _1905 = (int)(_1892) + (int)(_1871);
                              _1906 = (int)(_1879) + (int)(_1872);
                              bool __branch_chain_1902;
                              if (((uint)_1905 > (uint)63) || ((uint)((int)(_1904) | (int)(_1906)) > (uint)127)) {
                                _1924 = 0;
                                __branch_chain_1902 = true;
                              } else {
                                _1918 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1904, _1905, ((int)((uint)((uint)(_1906)) + (uint)((uint)((int)((int)((uint)((uint)(_1873)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                if (!((_1918 != 0) && ((uint)((int)(_1918) + (int)(4)) < (uint)3145729))) {
                                  _1924 = _1918;
                                  __branch_chain_1902 = true;
                                } else {
                                  _1930 = _1904;
                                  _1931 = _1905;
                                  _1932 = _1906;
                                  _1933 = _1873;
                                  _1934 = _1918;
                                  __branch_chain_1902 = false;
                                }
                              }
                              if (__branch_chain_1902) {
                                _1925 = (int)(_1903) + (int)(1);
                                if (((int)_1925 < (int)2) && (_1924 == 0)) {
                                  _1903 = _1925;
                                  continue;
                                } else {
                                  _1930 = _1896;
                                  _1931 = _1895;
                                  _1932 = _1894;
                                  _1933 = _1893;
                                  _1934 = _1924;
                                }
                              }
                              _1935 = (int)(_1892) + (int)(1);
                              if (((int)_1935 < (int)2) && (_1934 == 0)) {
                                _1892 = _1935;
                                _1893 = _1933;
                                _1894 = _1932;
                                _1895 = _1931;
                                _1896 = _1930;
                                __loop_jump_target = 1891;
                                break;
                              }
                              while(true) {
                                _1898 = (int)(_1879) + (int)(1);
                                if (((int)_1898 < (int)2) && (_1934 == 0)) {
                                  _1879 = _1898;
                                  _1880 = _1933;
                                  _1881 = _1932;
                                  _1882 = _1931;
                                  _1883 = _1930;
                                  __loop_jump_target = 1878;
                                  break;
                                }
                                while(true) {
                                  _1886 = _1933;
                                  _1887 = _1932;
                                  _1888 = _1931;
                                  _1889 = _1930;
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target == 1891) {
                              __loop_jump_target = -1;
                              continue;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 1878) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                      } else {
                        _1886 = _1801;
                        _1887 = _1800;
                        _1888 = _1799;
                        _1889 = _1798;
                      }
                      if ((uint)_1886 < (uint)6) {
                        _1940 = (uint)((uint)(_1886)) * (uint)(130);
                        _1946 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1889, _1888, ((int)((uint)((uint)((int)(_1940) | (int)(1))) + (uint)((uint)(_1887)))), 0)))).x) & 4194303;
                        if ((_1946 != 0) && ((uint)((int)(_1946) + (int)(4)) < (uint)3145729)) {
                          _1953 = (uint)(1) << (_1886 & 31);
                          _1955 = ((float)((int)(_1953))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                          _1957 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1886)) + (uint)(20)))];
                          _1993 = 0.0f;
                          _1994 = 0.0f;
                          _1995 = 0.0f;
                          _1996 = 0.0f;
                          _1997 = 0;
                          while(true) {
                            _1999 = (int)((int)(_1946) + (int)(-1)) + (int)(_1997);
                            _2002 = __3__37__0__0__g_surfelDataBuffer[_1999]._baseColor;
                            _2004 = __3__37__0__0__g_surfelDataBuffer[_1999]._normal;
                            _2007 = __3__37__0__0__g_surfelDataBuffer[_1999]._radius;
                            if (!(_2002 == 0)) {
                              _2010 = __3__37__0__0__g_surfelDataBuffer[_1999]._radiance.z;
                              _2011 = __3__37__0__0__g_surfelDataBuffer[_1999]._radiance.y;
                              _2012 = __3__37__0__0__g_surfelDataBuffer[_1999]._radiance.x;
                              _2018 = (float)((uint)((uint)(_2002 & 255)));
                              _2019 = (float)((uint)((uint)(((uint)((uint)(_2002)) >> 8) & 255)));
                              _2020 = (float)((uint)((uint)(((uint)((uint)(_2002)) >> 16) & 255)));
                              _2045 = select(((_2018 * 0.003921569f) < 0.04045f), (_2018 * 0.000303527f), exp2(log2((_2018 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2046 = select(((_2019 * 0.003921569f) < 0.04045f), (_2019 * 0.000303527f), exp2(log2((_2019 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2047 = select(((_2020 * 0.003921569f) < 0.04045f), (_2020 * 0.000303527f), exp2(log2((_2020 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2059 = (((float)((uint)((uint)(_2004 & 255)))) * 0.007874016f) + -1.0f;
                              _2060 = (((float)((uint)((uint)(((uint)((uint)(_2004)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                              _2061 = (((float)((uint)((uint)(((uint)((uint)(_2004)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                              _2063 = rsqrt(dot(float3(_2059, _2060, _2061), float3(_2059, _2060, _2061)));  // [sem: invLength]
                              _2065 = ((_2004 & 16777215) == 0);
                              _2069 = (_1955 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2007 & 255))));
                              _2085 = (((((float)((uint)((uint)((uint)((uint)(_2002)) >> 24)))) * 0.003937008f) + -0.5f) * _1955) + ((((_1957.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1889)) + (uint)(64)) - (uint)((uint)((int)(_1957.x))))) & 127)))) * _1955) - _viewPos.x);
                              _2086 = (((((float)((uint)((uint)((uint)((uint)(_2004)) >> 24)))) * 0.003937008f) + -0.5f) * _1955) + ((((_1957.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1888)) + (uint)(32)) - (uint)((uint)((int)(_1957.y))))) & 63)))) * _1955) - _viewPos.y);
                              _2087 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2007) >> 8)))) * 0.003937008f) + -0.5f) * _1955) + ((((_1957.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1887)) + (uint)(64)) - (uint)((uint)((int)(_1957.z))))) & 127)))) * _1955) - _viewPos.z);
                              if (!((((_2012 < 0.0h) || ((_2045 > 1.1f) || (_2045 < 0.0f))) || ((_2011 < 0.0h) || ((_2046 > 1.1f) || (_2046 < 0.0f)))) || ((_2010 < 0.0h) || ((_2047 > 1.1f) || (_2047 < 0.0f))))) {
                                _2109 = -0.0f - _205;
                                _2112 = -0.0f - _204;
                                _2115 = -0.0f - _203;
                                _2124 = -0.0f - min(0.0f, (-0.0f - float(_2012)));
                                _2125 = -0.0f - min(0.0f, (-0.0f - float(_2011)));
                                _2126 = -0.0f - min(0.0f, (-0.0f - float(_2010)));
                                _2146 = ((-0.0f - _1340) - (_1693 * _203)) + _2085;
                                _2149 = ((-0.0f - _1341) - (_1693 * _204)) + _2086;
                                _2152 = ((-0.0f - _1342) - (_1693 * _205)) + _2087;
                                _2153 = dot(float3(_2146, _2149, _2152), float3(_2115, _2112, _2109));
                                _2157 = _2146 - (_2153 * _2115);
                                _2158 = _2149 - (_2153 * _2112);
                                _2159 = _2152 - (_2153 * _2109);
                                _2185 = 1.0f / ((float)((uint)((uint)(_1953))));
                                _2189 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2087) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _2185);
                                _2214 = select(((int)_1886 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2115, _2112, _2109), float3(select(_2065, _2115, (_2063 * _2059)), select(_2065, _2112, (_2063 * _2060)), select(_2065, _2109, (_2063 * _2061))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2157, _2158, _2159), float3(_2157, _2158, _2159)) < ((_2069 * _2069) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2085) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _2185), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2086) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _2185), (((((float)((uint)((uint)(_1940)))) + 1.0f) + ((select((_2189 < 0.0f), 1.0f, 0.0f) + _2189) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1955 * 0.25f) * (saturate((dot(float3(_2124, _2125, _2126), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                _2221 = (((((_2046 * 0.33951f) + (_2045 * 0.61312f)) + (_2047 * 0.04737f)) * _2124) * _2214) + _1993;
                                _2222 = (((((_2046 * 0.91636f) + (_2045 * 0.0702f)) + (_2047 * 0.01345f)) * _2125) * _2214) + _1994;
                                _2223 = (((((_2046 * 0.10958f) + (_2045 * 0.02062f)) + (_2047 * 0.8698f)) * _2126) * _2214) + _1995;
                                _2224 = _2214 + _1996;
                                _2225 = (int)(_1997) + (int)(1);
                                if ((uint)_2225 < (uint)4) {
                                  _1993 = _2221;
                                  _1994 = _2222;
                                  _1995 = _2223;
                                  _1996 = _2224;
                                  _1997 = _2225;
                                  continue;
                                } else {
                                  _2228 = _2221;
                                  _2229 = _2222;
                                  _2230 = _2223;
                                  _2231 = _2224;
                                }
                              } else {
                                _2228 = _1993;
                                _2229 = _1994;
                                _2230 = _1995;
                                _2231 = _1996;
                              }
                            } else {
                              _2228 = _1993;
                              _2229 = _1994;
                              _2230 = _1995;
                              _2231 = _1996;
                            }
                            if (_2231 > 0.0f) {
                              _2234 = 1.0f / _2231;
                              _2248 = 1.0f;
                              _2249 = (-0.0f - min(0.0f, (-0.0f - (_2228 * _2234))));
                              _2250 = (-0.0f - min(0.0f, (-0.0f - (_2229 * _2234))));
                              _2251 = (-0.0f - min(0.0f, (-0.0f - (_2230 * _2234))));
                            } else {
                              _2248 = 0.0f;
                              _2249 = _2228;
                              _2250 = _2229;
                              _2251 = _2230;
                            }
                            break;
                          }
                        } else {
                          _2248 = 0.0f;
                          _2249 = 0.0f;
                          _2250 = 0.0f;
                          _2251 = 0.0f;
                        }
                      } else {
                        _2248 = 0.0f;
                        _2249 = 0.0f;
                        _2250 = 0.0f;
                        _2251 = 0.0f;
                      }
                    } else {
                      _2248 = 1.0f;
                      _2249 = 0.0f;
                      _2250 = 0.0f;
                      _2251 = 0.0f;
                    }
                    break;
                  }
                } else {
                  _2248 = 1.0f;
                  _2249 = 0.0f;
                  _2250 = 0.0f;
                  _2251 = 0.0f;
                }
                break;
              }
            } else {
              _2248 = 1.0f;
              _2249 = 0.0f;
              _2250 = 0.0f;
              _2251 = 0.0f;
            }
            _2259 = saturate((_1693 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1406 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x)) * _2248;
            _2269 = -0.0f - min(0.0f, (-0.0f - (_2249 * _2259)));
            _2270 = -0.0f - min(0.0f, (-0.0f - (_2250 * _2259)));
            _2271 = -0.0f - min(0.0f, (-0.0f - (_2251 * _2259)));
            _2273 = select(((int)_1699 > (int)-1), 1.0f, 0.0f);
            _2274 = max(1e-06f, _1693);
            if (_2274 > 0.0f) {
              _2279 = (_2274 + _1339);
              _2280 = _2269;
              _2281 = _2270;
              _2282 = _2271;
              _2283 = _2273;
            } else {
              _2279 = _2274;
              _2280 = _2269;
              _2281 = _2270;
              _2282 = _2271;
              _2283 = _2273;
            }
          } else {
            _2279 = 0.0f;
            _2280 = 0.0f;
            _2281 = 0.0f;
            _2282 = 0.0f;
            _2283 = _1697;
          }
        } else {
          _2279 = 0.0f;
          _2280 = 0.0f;
          _2281 = 0.0f;
          _2282 = 0.0f;
          _2283 = 0.0f;
        }
        break;
      }
    } else {
      _2279 = _1005;
      _2280 = _1001;
      _2281 = _1002;
      _2282 = _1003;
      _2283 = _1004;
    }
    _2286 = saturate(5.0000005f - (_171 * 0.019531252f));  // [sem: expr_sat]
    _2287 = (_1208 != 0);
    if ((_1207 > 0.0f) && ((_1199 > 0.0f) && _2287)) {
      if (!(_1199 < _2279)) {
        _2297 = (_2279 <= 0.0f);
      } else {
        _2297 = true;
      }
    } else {
      _2297 = false;
    }
    _2301 = saturate(max(select(_2297, 1.0f, 0.0f), (1.0f - _2286)));  // [sem: expr_sat]
    _2302 = _2301 * _1207;
    _2305 = min(_2286, saturate(1.0f - _2302));
    if (!(_2283 == 0.0f)) {
      _2320 = ((_2305 * _2280) + (_2301 * _1204));
      _2321 = ((_2305 * _2281) + (_2301 * _1205));
      _2322 = ((_2305 * _2282) + (_2301 * _1206));
      _2323 = ((_2305 * _2283) + _2302);
    } else {
      _2320 = _1204;
      _2321 = _1205;
      _2322 = _1206;
      _2323 = _1207;
    }
    _2326 = 1.0f / max(1e-06f, (_2305 + _2301));
    _2330 = _2326 * ((_2305 * _2279) + (_2301 * _1199));
    _2332 = _2326 * _2301;
    _2336 = (_2330 * _203) + _166;
    _2337 = (_2330 * _204) + _167;
    _2338 = (_2330 * _205) + _168;
    [branch]
    if (!(_2330 <= 0.0f)) {
      _2368 = mad((_viewProjRelative[3].z), _2338, mad((_viewProjRelative[3].y), _2337, ((_viewProjRelative[3].x) * _2336))) + (_viewProjRelative[3].w);
      _2373 = (((mad((_viewProjRelative[0].z), _2338, mad((_viewProjRelative[0].y), _2337, ((_viewProjRelative[0].x) * _2336))) + (_viewProjRelative[0].w)) / _2368) * 0.5f) + 0.5f;
      _2374 = 0.5f - (((mad((_viewProjRelative[1].z), _2338, mad((_viewProjRelative[1].y), _2337, ((_viewProjRelative[1].x) * _2336))) + (_viewProjRelative[1].w)) / _2368) * 0.5f);
      if (((_2373 >= 0.0f) && (_2373 <= 1.0f)) && ((_2374 >= 0.0f) && (_2374 <= 1.0f))) {
        if (_2287 && (((mad((_viewProjRelative[2].z), _2338, mad((_viewProjRelative[2].y), _2337, ((_viewProjRelative[2].x) * _2336))) + (_viewProjRelative[2].w)) / _2368) > 0.0f)) {
          if (_renderParams.x == 0.0f) {
            // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
            half4 _2401 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2373, _2374), 0.0f);
            _2409 = float(_2401.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2410 = float(_2401.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2411 = float(_2401.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          } else {
            _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          }
        } else {
          _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
      _2417 = -0.0f - _viewPos.y;
      _2419 = _viewPos.x + _2336;
      _2420 = _viewPos.y + _2337;
      _2421 = _viewPos.z + _2338;
      _2426 = _2419 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x);
      _2427 = _2420 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y);
      _2428 = _2421 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z);
      _2448 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _2428, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _2427, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x) * _2426))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
      _2452 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _2428, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _2427, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x) * _2426))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
      _2459 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _2460 = 1.0f - _2459;
      _2467 = (((!(_2448 <= _2460)) || (!(_2448 >= _2459))) || (!(_2452 <= _2460))) || (!(_2452 >= _2459));
      _2476 = _2419 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x);
      _2477 = _2420 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y);
      _2478 = _2421 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z);
      _2498 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _2478, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _2477, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x) * _2476))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
      _2502 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _2478, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _2477, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x) * _2476))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
      _2513 = (((!(_2498 <= _2460)) || (!(_2498 >= _2459))) || (!(_2502 <= _2460))) || (!(_2502 >= _2459));
      _2514 = select(_2513, select(_2467, 0.0f, _2448), _2498);
      _2515 = select(_2513, select(_2467, 0.0f, _2452), _2502);
      _2516 = select(_2513, select(_2467, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _2428, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _2427, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x) * _2426))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _2478, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _2477, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x) * _2476))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
      _2517 = select(_2513, select(_2467, -1, 1), 0);
      [branch]
      if (!(_2517 == -1)) {
        _2523 = (_2514 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
        _2524 = (_2515 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
        _2527 = (int)(floor(_2523));
        _2528 = (int)(floor(_2524));
        _2531 = (uint)((uint)(_2527)) + (uint)(1);
        _2532 = (uint)((uint)(_2528)) + (uint)(1);
        if (!(((uint)_2527 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_2528 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
          // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
          half4 _2549 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2514, _2515, ((float)((uint)((uint)(_2517))))), 0.0f);
          _2555 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2527, _2528, _2517, 0)))).x);
          _2556 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2531, _2528, _2517, 0)))).x);
          _2557 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2527, _2532, _2517, 0)))).x);
          _2558 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2531, _2532, _2517, 0)))).x);
          _2559 = (half)(_2549.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2560 = (half)(_2549.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2561 = (half)(_2549.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2562 = (half)(_2549.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        } else {
          _2555 = 0.0f;
          _2556 = 0.0f;
          _2557 = 0.0f;
          _2558 = 0.0f;
          _2559 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2560 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2561 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2562 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        }
        _2563 = (int)(_2517) << 2;
        _2565 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2563) + (int)(111)))];
        _2571 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2563) + (int)(112)))];
        _2577 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2563) + (int)(113)))];
        _2583 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2563) + (int)(114)))];
        _2588 = _2565.x * _2514;
        _2592 = _2565.y * _2514;
        _2596 = _2565.z * _2514;
        _2600 = _2565.w * _2514;
        _2603 = mad(_2577.w, _2555, mad(_2571.w, _2515, _2600)) + _2583.w;
        _2604 = (mad(_2577.x, _2555, mad(_2571.x, _2515, _2588)) + _2583.x) / _2603;
        _2605 = (mad(_2577.y, _2555, mad(_2571.y, _2515, _2592)) + _2583.y) / _2603;
        _2606 = (mad(_2577.z, _2555, mad(_2571.z, _2515, _2596)) + _2583.z) / _2603;
        _2609 = _2514 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
        _2625 = mad(_2577.w, _2556, mad(_2571.w, _2515, (_2565.w * _2609))) + _2583.w;
        _2631 = _2515 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
        _2643 = mad(_2577.w, _2557, mad(_2571.w, _2631, _2600)) + _2583.w;
        _2647 = ((mad(_2577.x, _2557, mad(_2571.x, _2631, _2588)) + _2583.x) / _2643) - _2604;
        _2648 = ((mad(_2577.y, _2557, mad(_2571.y, _2631, _2592)) + _2583.y) / _2643) - _2605;
        _2649 = ((mad(_2577.z, _2557, mad(_2571.z, _2631, _2596)) + _2583.z) / _2643) - _2606;
        _2650 = ((mad(_2577.x, _2556, mad(_2571.x, _2515, (_2565.x * _2609))) + _2583.x) / _2625) - _2604;
        _2651 = ((mad(_2577.y, _2556, mad(_2571.y, _2515, (_2565.y * _2609))) + _2583.y) / _2625) - _2605;
        _2652 = ((mad(_2577.z, _2556, mad(_2571.z, _2515, (_2565.z * _2609))) + _2583.z) / _2625) - _2606;
        _2655 = (_2649 * _2651) - (_2648 * _2652);
        _2658 = (_2647 * _2652) - (_2649 * _2650);
        _2661 = (_2648 * _2650) - (_2647 * _2651);
        _2663 = rsqrt(dot(float3(_2655, _2658, _2661), float3(_2655, _2658, _2661)));  // [sem: invLength]
        _2664 = _2655 * _2663;
        _2665 = _2658 * _2663;
        _2666 = _2661 * _2663;
        _2667 = frac(_2523);
        _2672 = (saturate(dot(float3(_203, _204, _205), float3(_2664, _2665, _2666))) * 0.002f) + _2516;
        _2685 = saturate(exp2((_2555 - _2672) * 1.442695e+06f));  // [sem: expr_sat]
        _2687 = saturate(exp2((_2557 - _2672) * 1.442695e+06f));  // [sem: expr_sat]
        _2693 = ((saturate(exp2((_2556 - _2672) * 1.442695e+06f)) - _2685) * _2667) + _2685;
        _2700 = _2664;
        _2701 = _2665;
        _2702 = _2666;
        // [sem: expr_sat]
        _2703 = saturate((((_2687 - _2693) + ((saturate(exp2((_2558 - _2672) * 1.442695e+06f)) - _2687) * _2667)) * frac(_2524)) + _2693);
        _2704 = _2555;
        _2705 = _2556;
        _2706 = _2557;
        _2707 = _2558;
        _2708 = _2559;
        _2709 = _2560;
        _2710 = _2561;
        _2711 = _2562;
      } else {
        _2700 = 0.0f;
        _2701 = 0.0f;
        _2702 = 0.0f;
        _2703 = 0.0f;  // [sem: expr_sat]
        _2704 = 0.0f;
        _2705 = 0.0f;
        _2706 = 0.0f;
        _2707 = 0.0f;
        _2708 = 0.0h;
        _2709 = 0.0h;
        _2710 = 0.0h;
        _2711 = 0.0h;
      }
      _2731 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
      _2735 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
      _2739 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
      _2742 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _2743 = 1.0f - _2742;
      if (!(((!(_2731 <= _2743)) || (!(_2731 >= _2742))) || (!(_2735 <= _2743)))) {
        _2754 = (_2739 >= -1.0f) && ((_2739 <= 1.0f) && (_2735 >= _2742));
        _2762 = select(_2754, 1e-05f, -0.0001f);
        _2763 = select(_2754, _2731, _2514);
        _2764 = select(_2754, _2735, _2515);
        _2765 = select(_2754, _2739, _2516);
        _2766 = select(_2754, 1, _2517);
        _2767 = ((int)(uint)(_2754));
      } else {
        _2762 = -0.0001f;
        _2763 = _2514;
        _2764 = _2515;
        _2765 = _2516;
        _2766 = _2517;
        _2767 = 0;
      }
      _2787 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
      _2791 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
      _2795 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _2338, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _2337, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _2336))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
      if (!(((!(_2787 <= _2743)) || (!(_2787 >= _2742))) || (!(_2791 <= _2743)))) {
        _2806 = (_2795 >= -1.0f) && ((_2791 >= _2742) && (_2795 <= 1.0f));
        _2814 = select(_2806, 1e-05f, _2762);
        _2815 = select(_2806, _2787, _2763);
        _2816 = select(_2806, _2791, _2764);
        _2817 = select(_2806, _2795, _2765);
        _2818 = select(_2806, 0, _2766);
        _2819 = select(_2806, 1, _2767);
      } else {
        _2814 = _2762;
        _2815 = _2763;
        _2816 = _2764;
        _2817 = _2765;
        _2818 = _2766;
        _2819 = _2767;
      }
      [branch]
      if (!(_2819 == 0)) {
        _2829 = (int)(floor((_2815 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
        _2830 = (int)(floor((_2816 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
        _2833 = (uint)((uint)(_2829)) + (uint)(1);
        _2834 = (uint)((uint)(_2830)) + (uint)(1);
        if (!(((uint)_2829 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_2830 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
          _2849 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2829, _2830, _2818, 0)))).x);
          _2850 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2833, _2830, _2818, 0)))).x);
          _2851 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2829, _2834, _2818, 0)))).x);
          _2852 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2833, _2834, _2818, 0)))).x);
        } else {
          _2849 = _2704;
          _2850 = _2705;
          _2851 = _2706;
          _2852 = _2707;
        }
        _2853 = (uint)((uint)(_2818)) << 2;
        _2855 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2853)) + (uint)(58)))];
        _2861 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2853)) + (uint)(59)))];
        _2867 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2853)) + (uint)(60)))];
        _2873 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2853)) + (uint)(61)))];
        _2878 = _2855.x * _2815;
        _2882 = _2855.y * _2815;
        _2886 = _2855.z * _2815;
        _2890 = _2855.w * _2815;
        _2893 = mad(_2867.w, _2849, mad(_2861.w, _2816, _2890)) + _2873.w;
        _2894 = (mad(_2867.x, _2849, mad(_2861.x, _2816, _2878)) + _2873.x) / _2893;
        _2895 = (mad(_2867.y, _2849, mad(_2861.y, _2816, _2882)) + _2873.y) / _2893;
        _2896 = (mad(_2867.z, _2849, mad(_2861.z, _2816, _2886)) + _2873.z) / _2893;
        _2899 = _2815 + (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z * 8.0f);
        _2915 = mad(_2867.w, _2850, mad(_2861.w, _2816, (_2855.w * _2899))) + _2873.w;
        _2921 = _2816 - (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w * 4.0f);
        _2933 = mad(_2867.w, _2851, mad(_2861.w, _2921, _2890)) + _2873.w;
        _2937 = ((mad(_2867.x, _2851, mad(_2861.x, _2921, _2878)) + _2873.x) / _2933) - _2894;
        _2938 = ((mad(_2867.y, _2851, mad(_2861.y, _2921, _2882)) + _2873.y) / _2933) - _2895;
        _2939 = ((mad(_2867.z, _2851, mad(_2861.z, _2921, _2886)) + _2873.z) / _2933) - _2896;
        _2940 = ((mad(_2867.x, _2850, mad(_2861.x, _2816, (_2855.x * _2899))) + _2873.x) / _2915) - _2894;
        _2941 = ((mad(_2867.y, _2850, mad(_2861.y, _2816, (_2855.y * _2899))) + _2873.y) / _2915) - _2895;
        _2942 = ((mad(_2867.z, _2850, mad(_2861.z, _2816, (_2855.z * _2899))) + _2873.z) / _2915) - _2896;
        _2945 = (_2939 * _2941) - (_2938 * _2942);
        _2948 = (_2937 * _2942) - (_2939 * _2940);
        _2951 = (_2938 * _2940) - (_2937 * _2941);
        _2953 = rsqrt(dot(float3(_2945, _2948, _2951), float3(_2945, _2948, _2951)));  // [sem: invLength]
        if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
          _2971 = _sunDirection.x;
          _2972 = _sunDirection.y;
          _2973 = _sunDirection.z;
        } else {
          _2971 = _moonDirection.x;
          _2972 = _moonDirection.y;
          _2973 = _moonDirection.z;
        }
        _2979 = (_2814 - (saturate(-0.0f - dot(float3(_2971, _2972, _2973), float3(_203, _204, _205))) * 0.0001f)) + _2817;
        _2992 = (_2945 * _2953);
        _2993 = (_2948 * _2953);
        _2994 = (_2951 * _2953);
        _2995 = min(((float)((bool)(_2849 > _2979))), min(min(((float)((bool)(_2850 > _2979))), ((float)((bool)(_2851 > _2979)))), ((float)((bool)(_2852 > _2979)))));
      } else {
        _2992 = _2700;
        _2993 = _2701;
        _2994 = _2702;
        _2995 = _2703;
      }
      _3000 = _viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _3001 = _viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _3002 = _viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _3003 = _3000 + _2336;
      _3004 = _3001 + _2337;
      _3005 = _3002 + _2338;
      _3025 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3005, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3004, (_3003 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
      _3029 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3005, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3004, (_3003 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
      _3033 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3005, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3004, (_3003 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
      if (saturate(_3025) == _3025) {
        if ((_3033 >= 0.0001f) && ((_3033 <= 1.0f) && (saturate(_3029) == _3029))) {
          _3048 = frac((_3025 * 1024.0f) + -0.5f);
          _3052 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3025, _3029));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3057 = _3033 + -0.005f;
          _3062 = select((_3052.w > _3057), 1.0f, 0.0f);
          _3064 = select((_3052.x > _3057), 1.0f, 0.0f);
          _3071 = ((select((_3052.z > _3057), 1.0f, 0.0f) - _3062) * _3048) + _3062;
          // [sem: expr_sat]
          _3077 = saturate((((((select((_3052.y > _3057), 1.0f, 0.0f) - _3064) * _3048) + _3064) - _3071) * frac((_3029 * 1024.0f) + -0.5f)) + _3071);
        } else {
          _3077 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3077 = 1.0f;  // [sem: expr_sat]
      }
      _3078 = min(_2995, _3077);
      _3079 = saturate(_2708);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3080 = saturate(_2709);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3081 = saturate(_2710);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3095 = ((half)(((half)(_3080 * 0.3395996h)) + ((half)(_3079 * 0.61328125h)))) + ((half)(_3081 * 0.04736328h));
      _3096 = ((half)(((half)(_3080 * 0.9165039h)) + ((half)(_3079 * 0.07019043h)))) + ((half)(_3081 * 0.013450623h));
      _3097 = ((half)(((half)(_3080 * 0.109558105h)) + ((half)(_3079 * 0.020614624h)))) + ((half)(_3081 * 0.8696289h));
      _3100 = (_sunDirection.y > 0.0f);
      if ((_3100) || ((!(_3100)) && (_sunDirection.y > _moonDirection.y))) {
        _3112 = _sunDirection.x;
        _3113 = _sunDirection.y;
        _3114 = _sunDirection.z;
      } else {
        _3112 = _moonDirection.x;
        _3113 = _moonDirection.y;
        _3114 = _moonDirection.z;
      }
      if ((_3100) || ((!(_3100)) && (_sunDirection.y > _moonDirection.y))) {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3136 = saturate(((_2417 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3136 = 0.0f;  // [sem: expr_sat]
        }
        _3192 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3136) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
      } else {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3168 = saturate(((_2417 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3168 = 0.0f;  // [sem: expr_sat]
        }
        _3192 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3168) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
      }
      _3195 = _2420 + _earthRadius;
      _3201 = sqrt(((_2421 * _2421) + (_2419 * _2419)) + (_3195 * _3195));
      _3206 = dot(float3((_2419 / _3201), (_3195 / _3201), (_2421 / _3201)), float3(_3112, _3113, _3114));
      _3210 = _atmosphereThickness + -16.0f;
      _3212 = min(max(((_3201 - _earthRadius) / _atmosphereThickness), 16.0f), _3210);
      _3214 = _atmosphereThickness + -32.0f;
      _3220 = max(_3212, 0.0f);
      _3221 = _earthRadius * 2.0f;
      _3227 = (-0.0f - sqrt((_3220 + _3221) * _3220)) / (_3220 + _earthRadius);
      if (_3206 > _3227) {
        _3250 = ((exp2(log2(saturate((_3206 - _3227) / (1.0f - _3227))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _3250 = ((exp2(log2(saturate((_3227 - _3206) / (_3227 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _3255 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3212 + -16.0f) / _3214)) * 0.5f) * 0.96875f) + 0.015625f), _3250), 0.0f);
      _3274 = _mieAerosolAbsorption + 1.0f;
      _3275 = _mieAerosolDensity * 2e-05f;
      _3277 = (_3275 * _3255.y) * _3274;
      _3283 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f);
      _3286 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f);
      _3289 = (_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f);
      _3295 = exp2(((_3283 * _3255.x) + _3277) * -1.442695f);
      _3296 = exp2(((_3286 * _3255.x) + _3277) * -1.442695f);
      _3297 = exp2(((_3289 * _3255.x) + _3277) * -1.442695f);
      _3316 = sqrt((_2336 * _2336) + (_2338 * _2338));
      _3324 = (_cloudAltitude - (max(((_3316 * _3316) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
      _3336 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3113 > 0.0f))) - (int)((int)(uint)((int)(_3113 < 0.0f)))))) * 0.5f))) + _3324;
      if (_2337 < _3324) {
        _3339 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3112, _3113, _3114));
        _3345 = select((abs(_3339) < 1e-08f), 1e+08f, ((_3336 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2336, _2337, _2338))) / _3339));
        _3351 = ((_3345 * _3112) + _2336);
        _3352 = _3336;
        _3353 = ((_3345 * _3114) + _2338);
      } else {
        _3351 = _2336;
        _3352 = _2337;
        _3353 = _2338;
      }
      _3366 = _cloudScatteringCoefficient / _distanceScale;
      _3367 = _distanceScale * -1.442695f;
      _3373 = saturate(abs(_3113) * 4.0f);  // [sem: expr_sat]
      _3375 = (_3373 * _3373) * exp2((_3367 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3351 * 5e-05f) + 0.5f), ((_3352 - _3324) / _cloudThickness), ((_3353 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3366);
      _3382 = ((1.0f - _3375) * saturate(((_2337 - _cloudThickness) - _3324) * 0.1f)) + _3375;
      _3383 = _3382 * (((_3296 * 0.33951f) + (_3295 * 0.61312f)) + (_3297 * 0.04737f));
      _3384 = _3382 * (((_3296 * 0.91636f) + (_3295 * 0.0702f)) + (_3297 * 0.01345f));
      _3385 = _3382 * (((_3296 * 0.10958f) + (_3295 * 0.02062f)) + (_3297 * 0.8698f));
      _3404 = float(saturate(_2711));
      if ((_1000 != 0) && (!_1020)) {
        _3406 = (_1203 > 0.0f);
        _3407 = select(_3406, _1200, _2992);
        _3408 = select(_3406, _1201, _2993);
        _3409 = select(_3406, _1202, _2994);
        _3410 = select(_3406, _1203, 0.8f);
        if (_999 > 0.0f) {
          _3413 = half(_996);
          _3414 = half(_997);
          _3415 = half(_998);
          _3421 = _3410;
          _3422 = _3407;
          _3423 = _3408;
          _3424 = _3409;
          _3425 = _3413;
          _3426 = _3414;
          _3427 = _3415;
          _3428 = _999;
          _3429 = float(_3413);
          _3430 = float(_3414);
          _3431 = float(_3415);
          _3432 = dot(float3(_3407, _3408, _3409), float3(_3112, _3113, _3114));
        } else {
          _3421 = _3410;
          _3422 = _3407;
          _3423 = _3408;
          _3424 = _3409;
          _3425 = _3095;
          _3426 = _3096;
          _3427 = _3097;
          _3428 = 0.1f;
          _3429 = 1.0f;
          _3430 = 1.0f;
          _3431 = 1.0f;
          _3432 = _3404;
        }
      } else {
        _3421 = 0.8f;
        _3422 = _2992;
        _3423 = _2993;
        _3424 = _2994;
        _3425 = _3095;
        _3426 = _3096;
        _3427 = _3097;
        _3428 = 0.1f;
        _3429 = 1.0f;
        _3430 = 1.0f;
        _3431 = 1.0f;
        _3432 = _3404;
      }
      _3440 = float(half(saturate(_3432) * 0.31830987f)) * _3078;
      _3448 = 0.7f / min(max(max(max(_3429, _3430), _3431), 0.01f), 0.7f);
      _3459 = (((_3448 * _3430) + -0.04f) * _3428) + 0.04f;
      _3461 = _3112 - _203;
      _3462 = _3113 - _204;
      _3463 = _3114 - _205;
      _3465 = rsqrt(dot(float3(_3461, _3462, _3463), float3(_3461, _3462, _3463)));  // [sem: invLength]
      _3466 = _3465 * _3461;
      _3467 = _3465 * _3462;
      _3468 = _3465 * _3463;
      _3469 = -0.0f - _203;
      _3470 = -0.0f - _204;
      _3471 = -0.0f - _205;
      _3476 = saturate(max(1e-05f, dot(float3(_3469, _3470, _3471), float3(_3422, _3423, _3424))));  // [sem: expr_sat]
      _3478 = saturate(dot(float3(_3422, _3423, _3424), float3(_3466, _3467, _3468)));  // [sem: expr_sat]
      _3481 = saturate(1.0f - saturate(saturate(dot(float3(_3469, _3470, _3471), float3(_3466, _3467, _3468)))));  // [sem: expr_sat]
      _3482 = _3481 * _3481;
      _3484 = (_3482 * _3482) * _3481;
      _3487 = _3484 * saturate(_3459 * 50.0f);
      _3488 = 1.0f - _3484;
      _3496 = saturate(_3432 * _3078);  // [sem: expr_sat]
      _3497 = _3421 * _3421;
      _3498 = _3497 * _3497;
      _3499 = 1.0f - _3497;
      _3511 = (((_3478 * _3498) - _3478) * _3478) + 1.0f;
      _3515 = (_3498 / ((_3511 * _3511) * 3.1415927f)) * (0.5f / ((((_3476 * _3499) + _3497) * _3432) + (_3476 * ((_3432 * _3499) + _3497))));
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _3526 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3383 * _3192) : ((((_3383 * 0.61312f) + (_3384 * 0.33951f)) + (_3385 * 0.04737f)) * _3192)) * ((max((((_3488 * ((((_3448 * _3429) + -0.04f) * _3428) + 0.04f)) + _3487) * _3515), 0.0f) * _3496) + (_3440 * float(_3425)));
      _3528 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3384 * _3192) : ((((_3383 * 0.0702f) + (_3384 * 0.91636f)) + (_3385 * 0.01345f)) * _3192)) * ((max((((_3488 * _3459) + _3487) * _3515), 0.0f) * _3496) + (_3440 * float(_3426)));
      _3530 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3385 * _3192) : ((((_3383 * 0.02062f) + (_3384 * 0.10958f)) + (_3385 * 0.8698f)) * _3192)) * ((max((((_3488 * ((((_3448 * _3431) + -0.04f) * _3428) + 0.04f)) + _3487) * _3515), 0.0f) * _3496) + (_3440 * float(_3427)));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
      _3535 = dot(float3(_3526, _3528, _3530), float3(0.212671f, 0.71516f, 0.072169f));
      _3536 = min((max(0.0005f, _exposure3.w) * 4096.0f), _3535);
      _3540 = max(1e-09f, _3535);
      _3541 = (_3536 * _3526) / _3540;
      _3542 = (_3536 * _3528) / _3540;
      _3543 = (_3536 * _3530) / _3540;
      if ((_103 == 33) || (_103 == 54)) {
        if ((_3100) || ((!(_3100)) && (_sunDirection.y > _moonDirection.y))) {
          _3564 = _sunDirection.x;
          _3565 = _sunDirection.y;
          _3566 = _sunDirection.z;
        } else {
          _3564 = _moonDirection.x;
          _3565 = _moonDirection.y;
          _3566 = _moonDirection.z;
        }
        _3571 = rsqrt(dot(float3(_166, _167, _168), float3(_166, _167, _168)));  // [sem: invLength]
        _3572 = _3571 * _166;
        _3573 = _3571 * _167;
        _3574 = _3571 * _168;
        _3578 = _166 - (_126 * 0.04f);
        _3579 = _167 - (_127 * 0.04f);
        _3580 = _168 - (_128 * 0.04f);
        _3584 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _3578;
        _3585 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _3579;
        _3586 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _3580;
        _3590 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _3586, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _3585, (_3584 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
        _3594 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _3586, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _3585, (_3584 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
        _3605 = (((!(_3590 <= _2460)) || (!(_3590 >= _2459))) || (!(_3594 <= _2460))) || (!(_3594 >= _2459));
        _3613 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _3578;
        _3614 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _3579;
        _3615 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _3580;
        _3619 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _3615, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _3614, (_3613 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
        _3623 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _3615, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _3614, (_3613 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
        _3634 = (((!(_3619 <= _2460)) || (!(_3619 >= _2459))) || (!(_3623 <= _2460))) || (!(_3623 >= _2459));
        _3636 = select((_3634 && _3605), 0.0f, 0.001f);
        _3637 = select(_3634, select(_3605, 0.0f, _3590), _3619);
        _3638 = select(_3634, select(_3605, 0.0f, _3594), _3623);
        _3639 = select(_3634, select(_3605, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _3586, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _3585, (_3584 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _3615, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _3614, (_3613 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
        _3640 = select(_3634, select(_3605, -1, 1), 0);
        [branch]
        if (!(_3640 == -1)) {
          _3646 = (_3637 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
          _3647 = (_3638 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
          _3650 = (int)(floor(_3646));
          _3651 = (int)(floor(_3647));
          _3654 = (uint)((uint)(_3650)) + (uint)(1);
          _3655 = (uint)((uint)(_3651)) + (uint)(1);
          if (!(((uint)_3650 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_3651 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
            _3670 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3650, _3651, _3640, 0)))).x);
            _3671 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3654, _3651, _3640, 0)))).x);
            _3672 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3650, _3655, _3640, 0)))).x);
            _3673 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3654, _3655, _3640, 0)))).x);
          } else {
            _3670 = 0.0f;
            _3671 = 0.0f;
            _3672 = 0.0f;
            _3673 = 0.0f;
          }
          _3674 = (int)(_3640) << 2;
          _3676 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3674) + (int)(111)))];
          _3682 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3674) + (int)(112)))];
          _3688 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3674) + (int)(113)))];
          _3694 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3674) + (int)(114)))];
          _3699 = _3676.x * _3637;
          _3703 = _3676.y * _3637;
          _3707 = _3676.z * _3637;
          _3711 = _3676.w * _3637;
          _3714 = mad(_3688.w, _3670, mad(_3682.w, _3638, _3711)) + _3694.w;
          _3715 = (mad(_3688.x, _3670, mad(_3682.x, _3638, _3699)) + _3694.x) / _3714;
          _3716 = (mad(_3688.y, _3670, mad(_3682.y, _3638, _3703)) + _3694.y) / _3714;
          _3717 = (mad(_3688.z, _3670, mad(_3682.z, _3638, _3707)) + _3694.z) / _3714;
          _3720 = _3637 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
          _3736 = mad(_3688.w, _3671, mad(_3682.w, _3638, (_3676.w * _3720))) + _3694.w;
          _3742 = _3638 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
          _3754 = mad(_3688.w, _3672, mad(_3682.w, _3742, _3711)) + _3694.w;
          _3758 = ((mad(_3688.x, _3672, mad(_3682.x, _3742, _3699)) + _3694.x) / _3754) - _3715;
          _3759 = ((mad(_3688.y, _3672, mad(_3682.y, _3742, _3703)) + _3694.y) / _3754) - _3716;
          _3760 = ((mad(_3688.z, _3672, mad(_3682.z, _3742, _3707)) + _3694.z) / _3754) - _3717;
          _3761 = ((mad(_3688.x, _3671, mad(_3682.x, _3638, (_3676.x * _3720))) + _3694.x) / _3736) - _3715;
          _3762 = ((mad(_3688.y, _3671, mad(_3682.y, _3638, (_3676.y * _3720))) + _3694.y) / _3736) - _3716;
          _3763 = ((mad(_3688.z, _3671, mad(_3682.z, _3638, (_3676.z * _3720))) + _3694.z) / _3736) - _3717;
          _3766 = (_3760 * _3762) - (_3759 * _3763);
          _3769 = (_3758 * _3763) - (_3760 * _3761);
          _3772 = (_3759 * _3761) - (_3758 * _3762);
          _3774 = rsqrt(dot(float3(_3766, _3769, _3772), float3(_3766, _3769, _3772)));  // [sem: invLength]
          _3778 = frac(_3646);
          _3783 = (saturate(dot(float3(_3572, _3573, _3574), float3((_3766 * _3774), (_3769 * _3774), (_3772 * _3774)))) * 0.002f) + _3639;
          _3796 = saturate(exp2((_3670 - _3783) * 1.442695e+06f));  // [sem: expr_sat]
          _3798 = saturate(exp2((_3672 - _3783) * 1.442695e+06f));  // [sem: expr_sat]
          _3804 = ((saturate(exp2((_3671 - _3783) * 1.442695e+06f)) - _3796) * _3778) + _3796;
          // [sem: expr_sat]
          _3811 = saturate((((_3798 - _3804) + ((saturate(exp2((_3673 - _3783) * 1.442695e+06f)) - _3798) * _3778)) * frac(_3647)) + _3804);
          _3812 = _3670;
          _3813 = _3671;
          _3814 = _3672;
          _3815 = _3673;
        } else {
          _3811 = 1.0f;  // [sem: expr_sat]
          _3812 = 0.0f;
          _3813 = 0.0f;
          _3814 = 0.0f;
          _3815 = 0.0f;
        }
        _3819 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
        _3823 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
        _3827 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
        if (!(((!(_3819 <= _2743)) || (!(_3819 >= _2742))) || (!(_3823 <= _2743)))) {
          _3838 = (_3827 >= -1.0f) && ((_3823 >= _2742) && (_3827 <= 1.0f));
          _3846 = select(_3838, 1e-05f, _3636);
          _3847 = select(_3838, _3819, _3637);
          _3848 = select(_3838, _3823, _3638);
          _3849 = select(_3838, _3827, _3639);
          _3850 = select(_3838, 1, _3640);
          _3851 = ((int)(uint)(_3838));
        } else {
          _3846 = _3636;
          _3847 = _3637;
          _3848 = _3638;
          _3849 = _3639;
          _3850 = _3640;
          _3851 = 0;
        }
        _3855 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
        _3859 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
        _3863 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _3580, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _3579, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _3578))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
        if (!(((!(_3855 <= _2743)) || (!(_3855 >= _2742))) || (!(_3859 <= _2743)))) {
          _3874 = (_3863 >= -1.0f) && ((_3859 >= _2742) && (_3863 <= 1.0f));
          _3882 = select(_3874, 1e-05f, _3846);
          _3883 = select(_3874, _3855, _3847);
          _3884 = select(_3874, _3859, _3848);
          _3885 = select(_3874, _3863, _3849);
          _3886 = select(_3874, 0, _3850);
          _3887 = select(_3874, 1, _3851);
        } else {
          _3882 = _3846;
          _3883 = _3847;
          _3884 = _3848;
          _3885 = _3849;
          _3886 = _3850;
          _3887 = _3851;
        }
        [branch]
        if (!(_3887 == 0)) {
          _3897 = (int)(floor((_3883 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
          _3898 = (int)(floor((_3884 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
          _3901 = (uint)((uint)(_3897)) + (uint)(1);
          _3902 = (uint)((uint)(_3898)) + (uint)(1);
          if (!(((uint)_3897 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_3898 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
            _3917 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3897, _3898, _3886, 0)))).x);
            _3918 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3901, _3898, _3886, 0)))).x);
            _3919 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3897, _3902, _3886, 0)))).x);
            _3920 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3901, _3902, _3886, 0)))).x);
          } else {
            _3917 = _3812;
            _3918 = _3813;
            _3919 = _3814;
            _3920 = _3815;
          }
          if ((_3100) || ((!(_3100)) && (_sunDirection.y > _moonDirection.y))) {
            _3932 = _sunDirection.x;
            _3933 = _sunDirection.y;
            _3934 = _sunDirection.z;
          } else {
            _3932 = _moonDirection.x;
            _3933 = _moonDirection.y;
            _3934 = _moonDirection.z;
          }
          _3940 = (_3882 - (saturate(-0.0f - dot(float3(_3932, _3933, _3934), float3(_3572, _3573, _3574))) * 0.0001f)) + _3885;
          _3953 = min(((float)((bool)(_3917 > _3940))), min(min(((float)((bool)(_3918 > _3940))), ((float)((bool)(_3919 > _3940)))), ((float)((bool)(_3920 > _3940)))));
        } else {
          _3953 = _3811;
        }
        _3954 = _3000 + _3578;
        _3955 = _3001 + _3579;
        _3956 = _3002 + _3580;
        _3960 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3956, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3955, (_3954 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
        _3964 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3956, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3955, (_3954 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
        _3968 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3956, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3955, (_3954 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
        if (saturate(_3960) == _3960) {
          if ((_3968 >= 0.0001f) && ((_3968 <= 1.0f) && (saturate(_3964) == _3964))) {
            _3983 = frac((_3960 * 1024.0f) + -0.5f);
            // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
            _3987 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3960, _3964));
            _3992 = _3968 + -0.005f;
            _3997 = select((_3987.w > _3992), 1.0f, 0.0f);
            _3999 = select((_3987.x > _3992), 1.0f, 0.0f);
            _4006 = ((select((_3987.z > _3992), 1.0f, 0.0f) - _3997) * _3983) + _3997;
            // [sem: expr_sat]
            _4012 = saturate((((((select((_3987.y > _3992), 1.0f, 0.0f) - _3999) * _3983) + _3999) - _4006) * frac((_3964 * 1024.0f) + -0.5f)) + _4006);
          } else {
            _4012 = 1.0f;  // [sem: expr_sat]
          }
        } else {
          _4012 = 1.0f;  // [sem: expr_sat]
        }
        _4018 = __3__36__0__0__g_baseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _4024 = ((float)((uint)((uint)(((uint)((uint)(_4018.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4027 = ((float)((uint)((uint)(_4018.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4031 = ((float)((uint)((uint)(((uint)((uint)(_4018.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4032 = _4024 * _4024;
        _4033 = _4027 * _4027;
        _4034 = _4031 * _4031;
        if ((_3100) || ((!(_3100)) && (_sunDirection.y > _moonDirection.y))) {
          if (!(_underwaterLightExtinction == 0.0f)) {
            _4071 = (-0.0f - saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
          } else {
            _4071 = -0.0f;
          }
          _4125 = (exp2((((_4071 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
        } else {
          if (!(_underwaterLightExtinction == 0.0f)) {
            _4102 = (-0.0f - saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
          } else {
            _4102 = -0.0f;
          }
          _4125 = ((exp2((((_4102 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
        }
        _4126 = _viewPos.x + _166;
        _4128 = (_earthRadius + _viewPos.y) + _167;
        _4129 = _viewPos.z + _168;
        _4135 = sqrt(((_4129 * _4129) + (_4126 * _4126)) + (_4128 * _4128));
        _4140 = dot(float3((_4126 / _4135), (_4128 / _4135), (_4129 / _4135)), float3(_3564, _3565, _3566));
        _4143 = min(max(((_4135 - _earthRadius) / _atmosphereThickness), 16.0f), _3210);
        _4150 = max(_4143, 0.0f);
        _4156 = (-0.0f - sqrt((_4150 + _3221) * _4150)) / (_4150 + _earthRadius);
        if (_4140 > _4156) {
          _4179 = ((exp2(log2(saturate((_4140 - _4156) / (1.0f - _4156))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _4179 = ((exp2(log2(saturate((_4156 - _4140) / (_4156 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _4182 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4143 + -16.0f) / _3214)) * 0.5f) * 0.96875f) + 0.015625f), _4179), 0.0f);
        _4186 = (_3275 * _3274) * _4182.y;
        _4196 = exp2((_4186 + (_4182.x * _3283)) * -1.442695f);
        _4197 = exp2((_4186 + (_4182.x * _3286)) * -1.442695f);
        _4198 = exp2((_4186 + (_4182.x * _3289)) * -1.442695f);
        _4217 = sqrt((_168 * _168) + (_166 * _166));
        _4223 = (_cloudAltitude - (max(((_4217 * _4217) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
        _4233 = _4223 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3565 > 0.0f))) - (int)((int)(uint)((int)(_3565 < 0.0f)))))) * 0.5f)) * _cloudThickness);
        if (_167 < _4223) {
          _4236 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3564, _3565, _3566));
          _4242 = select((abs(_4236) < 1e-08f), 1e+08f, ((_4233 - dot(float3(0.0f, 1.0f, 0.0f), float3(_166, _167, _168))) / _4236));
          _4248 = ((_4242 * _3564) + _166);
          _4249 = _4233;
          _4250 = ((_4242 * _3566) + _168);
        } else {
          _4248 = _166;
          _4249 = _167;
          _4250 = _168;
        }
        _4264 = saturate(abs(_3565) * 4.0f);  // [sem: expr_sat]
        _4266 = (_4264 * _4264) * exp2((_3367 * _3366) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4248 * 5e-05f) + 0.5f), ((_4249 - _4223) / _cloudThickness), ((_4250 * 5e-05f) + 0.5f)), 0.0f)).x));
        _4273 = ((1.0f - _4266) * saturate(((_167 - _cloudThickness) - _4223) * 0.1f)) + _4266;
        _4274 = _4273 * (((_4197 * 0.33951f) + (_4196 * 0.61312f)) + (_4198 * 0.04737f));
        _4275 = _4273 * (((_4197 * 0.91636f) + (_4196 * 0.0702f)) + (_4198 * 0.01345f));
        _4276 = _4273 * (((_4197 * 0.10958f) + (_4196 * 0.02062f)) + (_4198 * 0.8698f));
        _4292 = ((max(0.0f, (0.3f - dot(float3(_126, _127, _128), float3(_3564, _3565, _3566)))) * 0.15734209f) * saturate(min(_3953, _4012))) * _4125;
        // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
        // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
        _4303 = (((_4292 * (((_4032 * 0.61312f) + (_4033 * 0.33951f)) + (_4034 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4274 : (((_4274 * 0.61312f) + (_4275 * 0.33951f)) + (_4276 * 0.04737f)))) + _3541);
        _4304 = (((_4292 * (((_4032 * 0.0702f) + (_4033 * 0.91636f)) + (_4034 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4275 : (((_4274 * 0.0702f) + (_4275 * 0.91636f)) + (_4276 * 0.01345f)))) + _3542);
        _4305 = (((_4292 * (((_4032 * 0.02062f) + (_4033 * 0.10958f)) + (_4034 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4276 : (((_4274 * 0.02062f) + (_4275 * 0.10958f)) + (_4276 * 0.8698f)))) + _3543);
        // RenoDX: <<< [Patch: DirectLightMatrixFix]
      } else {
        _4303 = _3541;
        _4304 = _3542;
        _4305 = _3543;
      }
      _4306 = (_renderParams2.z * _2409) * _4303;
      _4307 = (_renderParams2.z * _2410) * _4304;
      _4308 = (_renderParams2.z * _2411) * _4305;
      _4312 = _4306 + _2320;
      _4313 = _4307 + _2321;
      _4314 = _4308 + _2322;
      _4325 = _2330;
      _4326 = (((max(_2320, _4306) - _4312) * _2332) + _4312);
      _4327 = (((max(_2321, _4307) - _4313) * _2332) + _4313);
      _4328 = (((max(_2322, _4308) - _4314) * _2332) + _4314);
    } else {
      _4325 = 1000.0f;
      _4326 = _2320;
      _4327 = _2321;
      _4328 = _2322;
    }
    if (!_1007) {
      __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)] = float4(_197, _198, _199, select((_4325 <= 0.0f), 1000.0f, _4325));
    }
    if ((_4325 > 128.0f) && (dot(float3(_4326, _4327, _4328), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f)) {
      _4339 = 1;
      while(true) {
        _4341 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4339) + (int)(20)))];
        _4369 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4339) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4272 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _2336) * _4341.w) + _4369.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _2337) * _4341.w) + _4369.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _2338) * _4341.w) + _4369.z), float2(_83, _84), _177, _frameNumber.x);
        _4379 = (int)(floor(_rndx_surfel_jitter_4272.x));
        _4380 = (int)(floor(_rndx_surfel_jitter_4272.y));
        _4381 = (int)(floor(_rndx_surfel_jitter_4272.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4379 >= (int)((int)(_4341.x + -63.0f))) && ((int)_4379 < (int)((int)(_4341.x + 63.0f)))) && (((int)_4380 >= (int)((int)(_4341.y + -31.0f))) && ((int)_4380 < (int)((int)(_4341.y + 31.0f))))) && (((int)_4381 >= (int)((int)(_4341.z + -63.0f))) && ((int)_4381 < (int)((int)(_4341.z + 63.0f)))))) {
          _4394 = (int)(_4339) + (int)(1);
          if ((uint)_4394 < (uint)8) {
            _4339 = _4394;
            continue;
          } else {
            _4397 = -10000;
          }
        } else {
          _4397 = _4339;
        }
        if (!((uint)_4397 > (uint)3)) {
          _4417 = 1.0f / ((float)((uint)((uint)(1) << (_4397 & 31))));
          _4421 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2338) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _4417);
          // [sem: expr_sat]
          _4438 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2336) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _4417), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2337) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _4417), (((((float)((uint)((uint)((uint)(_4397)) * (uint)(66)))) + 1.0f) + ((select((_4421 < 0.0f), 1.0f, 0.0f) + _4421) * 64.0f)) * 0.003787879f)), 0.0f)).x));
        } else {
          _4438 = 1.0f;  // [sem: expr_sat]
        }
        _4441 = _renderParams.w * _4438;
        _4442 = (_999 == 0.0f);
        // [sem: _3__36__0__0__g_environmentColor_sampleLod]
        _4450 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4442, (-0.0f - _203), _1200), select(_4442, _204, _1201), select(_4442, (-0.0f - _205), _1202)), 4.0f);
        _4464 = ((_4441 * select(_4442, 0.03125f, _996)) * _4450.x);
        _4465 = ((_4441 * select(_4442, 0.03125f, _997)) * _4450.y);
        _4466 = ((_4441 * select(_4442, 0.03125f, _998)) * _4450.z);
        break;
      }
    } else {
      _4464 = _4326;
      _4465 = _4327;
      _4466 = _4328;
    }
    _4473 = saturate(1.0f - saturate(_2323));  // [sem: expr_sat]
    _4477 = (_4473 - (_renderParams2.w * _4473)) + _renderParams2.w;
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4481 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_203, _204, _205), 4.0f);
    _4487 = _renderParams.w * _4477;
    _4488 = _4487 * _4481.x;
    _4489 = _4487 * _4481.y;
    _4490 = _4487 * _4481.z;
    _4495 = dot(float3(_4488, _4489, _4490), float3(0.212671f, 0.71516f, 0.072169f));
    _4496 = min((max(0.01f, _exposure3.w) * 2048.0f), _4495);
    _4500 = max(1e-09f, _4495);
    _4510 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_80, _82, 0))).x) * 2.0f;
    _4511 = _4510 * (((_4496 * _4488) / _4500) + (_renderParams2.y * _4464));
    _4512 = _4510 * (((_4496 * _4489) / _4500) + (_renderParams2.y * _4465));
    _4513 = _4510 * (((_4496 * _4490) / _4500) + (_renderParams2.y * _4466));
    if (!(_renderParams.y == 0.0f)) {
      _4518 = saturate(dot(float3(_126, _127, _128), float3(_203, _204, _205)));  // [sem: expr_sat]
      _4523 = (_4518 * _4511);
      _4524 = (_4518 * _4512);
      _4525 = (_4518 * _4513);
    } else {
      _4523 = _4511;
      _4524 = _4512;
      _4525 = _4513;
    }
    __3__38__0__1__g_diffuseResultUAV[int2(_80, _82)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4523)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4524)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4525)))))))), (half)(half(1.0f - _4477)));
    break;
  }
}
