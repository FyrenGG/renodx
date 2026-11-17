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
  int _54;
  int _55;
  int _56;
  int _57;
  int _63;
  int _67;
  uint _72;
  uint _73;
  float _74;
  float _75;
  float _79;
  float _80;
  int _84;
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
  float _129;
  float _130;
  float _131;
  float _132;
  float _134;
  float _135;
  float _136;
  float _137;
  float _139;
  float _140;
  float _141;
  float _142;
  float _144;
  float _145;
  float _146;
  float _147;
  float _163;
  float _164;
  float _165;
  float _166;
  float _168;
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
  int _4762;
  int _4825;
  int _4826;
  int _4827;
  int _4828;
  float _4883;
  float _4884;
  float _4885;
  float _4894;
  float _4895;
  float _4896;
  float _4897;
  int _4898;
  float _5079;
  float _5080;
  float _5081;
  float _5082;
  float _5099;
  float _5100;
  float _5101;
  float _5127;
  float _5128;
  float _5129;
  float _5130;
  float _5132;
  float _5133;
  float _5134;
  float _5135;
  float _5164;
  float _5165;
  float _5166;
  float _5190;
  float _5224;
  float _5248;
  float _5313;
  float _5414;
  float _5415;
  float _5416;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  int _5793;
  int _5794;
  float _5795;
  float _5796;
  float _5797;
  float _5798;
  int _5845;
  int _5846;
  float _5847;
  float _5848;
  float _5849;
  float _5850;
  float _5880;
  float _5881;
  float _5882;
  float _5883;
  float _5895;
  float _5896;
  float _5897;
  float _5916;
  float _5998;
  float _6016;
  float _6017;
  float _6018;
  float _6032;
  float _6033;
  float _6034;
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
  float _250;
  float _251;
  float _252;
  float _253;
  float _267;
  float _268;
  float _269;
  float4 _277;
  float _278;
  float _279;
  float _280;
  int _287;
  int _288;
  int _289;
  int _302;
  float _307;
  float _312;
  float _313;
  float _314;
  float _318;
  float _322;
  float _323;
  float _324;
  float4 _328;
  float _329;
  float _330;
  float _331;
  float _332;
  float _346;
  float _347;
  float _348;
  float4 _356;
  float _357;
  float _358;
  float _359;
  int _366;
  int _367;
  int _368;
  int _381;
  float4 _394;
  float _395;
  float _396;
  float _397;
  float _398;
  float _412;
  float _413;
  float _414;
  float4 _422;
  float _423;
  float _424;
  float _425;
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
  float _488;
  float _489;
  float _490;
  float _491;
  float _505;
  float _506;
  float _507;
  float4 _515;
  float _516;
  float _517;
  float _518;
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
  float _636;
  float _637;
  float _638;
  float _664;
  float _665;
  float _666;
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
  float _853;
  float _854;
  float _855;
  float _860;
  float _861;
  float _862;
  float _867;
  float _871;
  float _886;
  float _896;
  bool _900;
  float _910;
  float _911;
  float _912;
  float _913;
  int _914;
  float _923;
  float _941;
  float _943;
  float _944;
  float _945;
  float _946;
  float _949;
  float _950;
  float _954;
  float _975;
  float _987;
  bool _1007;
  float _1009;
  float _1016;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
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
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  float _1075;
  float _1076;
  float _1090;
  float _1091;
  uint2 _1101;
  float _1108;
  float _1120;
  float _1121;
  float _1122;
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
  float _1185;
  float _1192;
  float _1193;
  float4 _1215;
  float _1216;
  float _1217;
  float _1218;
  float _1219;
  float _1233;
  float _1234;
  float _1235;
  float4 _1243;
  float _1244;
  float _1245;
  float _1246;
  int _1253;
  int _1254;
  int _1255;
  int _1268;
  float _1284;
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
  float _1354;
  float _1355;
  float _1356;
  float _1357;
  float _1371;
  float _1372;
  float _1373;
  float4 _1381;
  float _1382;
  float _1383;
  float _1384;
  int _1391;
  int _1392;
  int _1393;
  int _1406;
  float _1414;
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
  float _1440;
  float _1441;
  float _1442;
  float4 _1455;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1464;
  float _1465;
  float _1466;
  float4 _1474;
  float _1475;
  float _1476;
  float _1477;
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
  float _1721;
  float _1722;
  float _1723;
  float _1724;
  float _1738;
  float _1739;
  float _1740;
  float4 _1748;
  float _1749;
  float _1750;
  float _1751;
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
  float _1813;
  float _1814;
  float _1815;
  float _1816;
  float _1830;
  float _1831;
  float _1832;
  float4 _1840;
  float _1841;
  float _1842;
  float _1843;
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
  float _1961;
  float _1962;
  float _1963;
  float _1989;
  float _1990;
  float _1991;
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
  float _2174;
  float _2175;
  float _2176;
  float _2181;
  float _2182;
  float _2183;
  float _2188;
  float _2192;
  float _2207;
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
  float _2345;
  float _2346;
  float _2347;
  float _2349;
  float _2350;
  float _2351;
  float _2353;
  float _2354;
  float _2355;
  float _2357;
  float _2358;
  float _2359;
  float _2371;
  float _2376;
  float _2377;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
  float _2399;
  half4 _2404;
  float _2418;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2424;
  float _2426;
  float _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2433;
  float _2434;
  float _2435;
  float _2437;
  float _2438;
  float _2439;
  float _2441;
  float _2442;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2451;
  float _2455;
  float _2461;
  float _2462;
  float _2463;
  bool _2470;
  float _2476;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
  float _2481;
  float _2483;
  float _2484;
  float _2485;
  float _2487;
  float _2488;
  float _2489;
  float _2491;
  float _2492;
  float _2493;
  float _2495;
  float _2496;
  float _2497;
  float _2501;
  float _2505;
  bool _2516;
  float _2517;
  float _2518;
  float _2519;
  int _2520;
  float _2523;
  float _2526;
  float _2527;
  int _2530;
  int _2531;
  uint _2534;
  uint _2535;
  half4 _2552;
  int _2566;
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
  float4 _2586;
  float _2587;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2595;
  float _2599;
  float _2603;
  float _2606;
  float _2607;
  float _2608;
  float _2609;
  float _2610;
  float _2612;
  float _2628;
  float _2632;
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
  float _2716;
  float _2717;
  float _2718;
  float _2720;
  float _2721;
  float _2722;
  float _2724;
  float _2725;
  float _2726;
  float _2728;
  float _2729;
  float _2730;
  float _2734;
  float _2738;
  float _2742;
  float _2744;
  float _2745;
  float _2746;
  bool _2757;
  float _2772;
  float _2773;
  float _2774;
  float _2776;
  float _2777;
  float _2778;
  float _2780;
  float _2781;
  float _2782;
  float _2784;
  float _2785;
  float _2786;
  float _2790;
  float _2794;
  float _2798;
  bool _2809;
  float _2825;
  int _2832;
  int _2833;
  uint _2836;
  uint _2837;
  uint _2856;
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
  float4 _2876;
  float _2877;
  float _2878;
  float _2879;
  float _2880;
  float _2881;
  float _2885;
  float _2889;
  float _2893;
  float _2896;
  float _2897;
  float _2898;
  float _2899;
  float _2900;
  float _2902;
  float _2918;
  float _2922;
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
  float _2961;
  float _2965;
  float _2968;
  float _2969;
  float _2971;
  float _2972;
  float _2982;
  float _3000;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3008;
  float _3010;
  float _3011;
  float _3012;
  float _3014;
  float _3015;
  float _3016;
  float _3018;
  float _3019;
  float _3020;
  float _3022;
  float _3023;
  float _3024;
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
  float _3102;
  bool _3103;
  float _3106;
  float _3109;
  float _3110;
  float _3112;
  float _3113;
  float _3120;
  float _3124;
  float _3126;
  float _3130;
  float _3131;
  float _3134;
  float _3141;
  float _3146;
  float _3148;
  float _3156;
  float _3158;
  float _3162;
  float _3163;
  float _3166;
  float _3173;
  float _3178;
  float _3180;
  float _3186;
  float _3187;
  float _3188;
  float _3189;
  float _3197;
  float _3198;
  float _3204;
  float _3209;
  float _3211;
  float _3213;
  float _3215;
  float _3217;
  float _3223;
  float _3224;
  float _3230;
  float2 _3258;
  int _3262;
  float _3275;
  float _3276;
  float _3277;
  float _3278;
  float _3280;
  float _3282;
  float _3286;
  float _3289;
  float _3292;
  float _3298;
  float _3299;
  float _3300;
  float _3319;
  float _3321;
  float _3327;
  float _3335;
  float _3339;
  float _3342;
  float _3348;
  float _3367;
  float _3368;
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
  float _3535;
  float _3538;
  float _3539;
  float _3543;
  float _3544;
  float _3545;
  float _3546;
  float _3548;
  float _3558;
  float _3561;
  float _3562;
  float _3564;
  float _3565;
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
  float _3646;
  float _3649;
  float _3650;
  int _3653;
  int _3654;
  uint _3657;
  uint _3658;
  int _3677;
  float4 _3679;
  float _3680;
  float _3681;
  float _3682;
  float _3683;
  float4 _3685;
  float _3686;
  float _3687;
  float _3688;
  float _3689;
  float4 _3691;
  float _3692;
  float _3693;
  float _3694;
  float _3695;
  float4 _3697;
  float _3698;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  float _3706;
  float _3710;
  float _3714;
  float _3717;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3723;
  float _3739;
  float _3743;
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
  float _3893;
  int _3900;
  int _3901;
  uint _3904;
  uint _3905;
  float _3926;
  float _3929;
  float _3930;
  float _3932;
  float _3933;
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
  float _4055;
  float _4059;
  float _4061;
  float _4064;
  float _4066;
  float _4068;
  float _4075;
  float _4080;
  float _4082;
  float _4090;
  float _4092;
  float _4095;
  float _4097;
  float _4099;
  float _4106;
  float _4111;
  float _4113;
  float _4119;
  float _4120;
  float _4121;
  float _4122;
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
  float _4345;
  float _4346;
  float _4347;
  float _4348;
  float _4362;
  float _4363;
  float _4364;
  float4 _4372;
  float _4373;
  float _4374;
  float _4375;
  int _4382;
  int _4383;
  int _4384;
  int _4397;
  float _4404;
  float _4405;
  float _4406;
  float _4411;
  float _4412;
  float _4413;
  float _4420;
  float _4424;
  float _4443;
  float _4444;
  bool _4445;
  float4 _4453;
  float _4471;
  float _4476;
  float _4477;
  float _4480;
  float4 _4484;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4495;
  float _4498;
  float _4499;
  float _4503;
  float _4513;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4521;
  int _4537;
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
  float _4626;
  float _4629;
  float4 _4633;
  float _4634;
  float _4635;
  float _4636;
  float _4637;
  float _4651;
  float _4652;
  float _4653;
  float4 _4661;
  float _4662;
  float _4663;
  float _4664;
  int _4671;
  int _4672;
  int _4673;
  int _4686;
  float _4701;
  float4 _4715;
  float _4716;
  float _4717;
  float _4718;
  float _4719;
  float _4724;
  float _4725;
  float _4726;
  float4 _4734;
  float _4735;
  float _4736;
  float _4737;
  float _4738;
  float _4739;
  float _4740;
  int _4756;
  float4 _4764;
  float _4765;
  float _4766;
  float _4767;
  float _4768;
  float _4782;
  float _4783;
  float _4784;
  float4 _4792;
  float _4793;
  float _4794;
  float _4795;
  int _4802;
  int _4803;
  int _4804;
  int _4817;
  int _4839;
  float _4848;
  float _4851;
  float _4852;
  float4 _4854;
  float _4855;
  float _4856;
  float _4857;
  float _4887;
  float _4888;
  float _4889;
  float _4891;
  float _4892;
  int _4900;
  int _4903;
  int _4905;
  int16_t _4908;
  half _4911;
  half _4912;
  half _4913;
  float _4919;
  float _4920;
  float _4921;
  float _4946;
  float _4947;
  float _4948;
  float _4960;
  float _4961;
  float _4962;
  float _4964;
  bool _4966;
  float _4970;
  float _5007;
  float _5010;
  float _5013;
  float _5041;
  float _5044;
  float _5047;
  float _5048;
  float _5052;
  float _5053;
  float _5054;
  float _5065;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  int _5076;
  float _5085;
  float _5102;
  float _5106;
  float _5107;
  float _5108;
  float _5111;
  float _5114;
  float _5118;
  float _5119;
  float _5120;
  int _5121;
  float _5147;
  float _5148;
  float _5149;
  float _5151;
  bool _5152;
  float _5155;
  float _5158;
  float _5159;
  float _5161;
  float _5162;
  float _5169;
  float _5173;
  float _5175;
  float _5179;
  float _5181;
  float _5182;
  float _5185;
  float _5192;
  float _5197;
  float _5199;
  float _5207;
  float _5209;
  float _5213;
  float _5215;
  float _5216;
  float _5219;
  float _5226;
  float _5231;
  float _5233;
  float _5239;
  float _5240;
  float _5241;
  float _5242;
  float _5250;
  float _5252;
  float _5253;
  float _5254;
  float _5255;
  float _5257;
  float _5258;
  float _5264;
  float _5269;
  float _5271;
  float _5275;
  float _5283;
  float _5290;
  float2 _5318;
  int _5322;
  float _5335;
  float _5336;
  float _5340;
  float _5342;
  float _5358;
  float _5359;
  float _5360;
  float _5379;
  float _5381;
  float _5387;
  float _5395;
  float _5399;
  float _5402;
  float _5408;
  float _5427;
  float _5428;
  float _5436;
  float _5438;
  float _5445;
  float _5446;
  float _5447;
  float _5448;
  float _5465;
  float _5466;
  float _5467;
  float _5471;
  float _5472;
  float _5473;
  float _5475;
  float _5476;
  float _5477;
  float _5479;
  float _5480;
  float _5481;
  float _5483;
  float _5484;
  float _5485;
  float _5487;
  float _5488;
  float _5489;
  float _5493;
  float _5497;
  float _5503;
  float _5504;
  float _5505;
  bool _5512;
  float _5518;
  float _5519;
  float _5520;
  float _5524;
  float _5525;
  float _5526;
  float _5528;
  float _5529;
  float _5530;
  float _5532;
  float _5533;
  float _5534;
  float _5536;
  float _5537;
  float _5538;
  float _5540;
  float _5541;
  float _5542;
  float _5546;
  float _5550;
  bool _5561;
  int _5562;
  float _5563;
  float _5564;
  float _5565;
  float _5567;
  float _5570;
  float _5573;
  float _5574;
  int _5577;
  int _5578;
  uint _5581;
  uint _5582;
  int _5601;
  float4 _5603;
  float _5604;
  float _5605;
  float _5606;
  float _5607;
  float4 _5609;
  float _5610;
  float _5611;
  float _5612;
  float _5613;
  float4 _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5619;
  float4 _5621;
  float _5622;
  float _5623;
  float _5624;
  float _5625;
  float _5626;
  float _5630;
  float _5634;
  float _5638;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5647;
  float _5663;
  float _5667;
  float _5669;
  float _5681;
  float _5685;
  float _5686;
  float _5687;
  float _5688;
  float _5689;
  float _5690;
  float _5693;
  float _5696;
  float _5699;
  float _5701;
  float _5705;
  float _5710;
  float _5723;
  float _5725;
  float _5731;
  float _5744;
  float _5745;
  float _5746;
  float _5748;
  float _5749;
  float _5750;
  float _5752;
  float _5753;
  float _5754;
  float _5756;
  float _5757;
  float _5758;
  float _5762;
  float _5766;
  float _5770;
  float _5772;
  float _5773;
  float _5774;
  bool _5785;
  float _5800;
  float _5801;
  float _5802;
  float _5804;
  float _5805;
  float _5806;
  float _5808;
  float _5809;
  float _5810;
  float _5812;
  float _5813;
  float _5814;
  float _5818;
  float _5822;
  float _5826;
  bool _5837;
  float _5853;
  int _5860;
  int _5861;
  uint _5864;
  uint _5865;
  float _5886;
  float _5889;
  float _5890;
  float _5892;
  float _5893;
  float _5903;
  float _5918;
  float _5919;
  float _5920;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5929;
  float _5930;
  float _5932;
  float _5933;
  float _5934;
  float _5936;
  float _5937;
  float _5938;
  float _5940;
  float _5941;
  float _5942;
  float _5946;
  float _5950;
  float _5954;
  float _5969;
  float4 _5973;
  float _5978;
  float _5983;
  float _5985;
  float _5992;
  float _6001;
  float _6002;
  float _6011;
  float _6024;
  float _6036;
  int __loop_jump_target = -1;
  int _38[4];
  _53 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 3))]);
  _54 = _53.x;
  _55 = _53.y;
  _56 = _53.z;
  _57 = _53.w;
  _38[0] = _54;
  _38[1] = _55;
  _38[2] = _56;
  _38[3] = _57;
  _63 = _38[(((uint)(SV_GroupID.x) >> 1) & 3)];
  _67 = select((((int)(SV_GroupID.x) & 1) == 0), _63, ((uint)((uint)(_63)) >> 16));
  _72 = (uint)((uint)(((int)((uint)((uint)(_67)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x);
  _73 = (uint)((uint)(((uint)((uint)(_67)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y);
  _74 = (float)((uint)((uint)(_72)));
  _75 = (float)((uint)((uint)(_73)));
  _79 = _bufferSizeAndInvSize.z;
  _80 = _bufferSizeAndInvSize.w;
  _84 = _frameNumber.x;
  _92 = ((_79 * 4.0f) * (_74 + 0.5f)) + -1.0f;
  _95 = 1.0f - ((_80 * 4.0f) * (_75 + 0.5f));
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
  _129 = _invViewProjRelative[0].x;
  _130 = _invViewProjRelative[1].x;
  _131 = _invViewProjRelative[2].x;
  _132 = _invViewProjRelative[3].x;
  _134 = _invViewProjRelative[0].y;
  _135 = _invViewProjRelative[1].y;
  _136 = _invViewProjRelative[2].y;
  _137 = _invViewProjRelative[3].y;
  _139 = _invViewProjRelative[0].z;
  _140 = _invViewProjRelative[1].z;
  _141 = _invViewProjRelative[2].z;
  _142 = _invViewProjRelative[3].z;
  _144 = _invViewProjRelative[0].w;
  _145 = _invViewProjRelative[1].w;
  _146 = _invViewProjRelative[2].w;
  _147 = _invViewProjRelative[3].w;
  _163 = mad(_142, _127, mad(_137, _95, (_132 * _92))) + _147;
  _164 = (mad(_139, _127, mad(_134, _95, (_129 * _92))) + _144) / _163;
  _165 = (mad(_140, _127, mad(_135, _95, (_130 * _92))) + _145) / _163;
  _166 = (mad(_141, _127, mad(_136, _95, (_131 * _92))) + _146) / _163;
  _168 = _nearFarProj.x;
  _169 = _168 / _127;
  _177 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_84)) >> 2)) * (uint)(71))) & 31)));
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
      _250 = _249.x;
      _251 = _249.y;
      _252 = _249.z;
      _253 = _249.w;
      _267 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _268 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _269 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _277 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_247) + (int)(36)))];
      _278 = _277.x;
      _279 = _277.y;
      _280 = _277.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_291 = RenoDXSurfelVoxelJitter(float3(((_267 + _243) * _253) + _278, ((_268 + _244) * _253) + _279, ((_269 + _245) * _253) + _280), float2(_74, _75), _177, _frameNumber.x);
      _287 = (int)(floor(_rndx_surfel_jitter_291.x));
      _288 = (int)(floor(_rndx_surfel_jitter_291.y));
      _289 = (int)(floor(_rndx_surfel_jitter_291.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_287 >= (int)((int)(_250 + -63.0f))) && ((int)_287 < (int)((int)(_250 + 63.0f)))) && (((int)_288 >= (int)((int)(_251 + -31.0f))) && ((int)_288 < (int)((int)(_251 + 31.0f))))) && (((int)_289 >= (int)((int)(_252 + -63.0f))) && ((int)_289 < (int)((int)(_252 + 63.0f)))))) {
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
      break;
      break;
    }
    _307 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _312 = -0.0f - _203;
    _313 = -0.0f - _204;
    _314 = -0.0f - _205;
    _318 = min(_207, (((float)((int)((int)((uint)(1) << (_305 & 31))))) * _307));
    _322 = (_318 * select(_206, _312, _232)) + _243;
    _323 = (_318 * select(_206, _313, _233)) + _244;
    _324 = (_318 * select(_206, _314, _234)) + _245;
    _326 = 0;
    while(true) {
      _328 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_326) + (int)(20)))];
      _329 = _328.x;
      _330 = _328.y;
      _331 = _328.z;
      _332 = _328.w;
      _346 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _347 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _348 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _356 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_326) + (int)(36)))];
      _357 = _356.x;
      _358 = _356.y;
      _359 = _356.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_370 = RenoDXSurfelVoxelJitter(float3(((_346 + _322) * _332) + _357, ((_347 + _323) * _332) + _358, ((_348 + _324) * _332) + _359), float2(_74, _75), _177, _frameNumber.x);
      _366 = (int)(floor(_rndx_surfel_jitter_370.x));
      _367 = (int)(floor(_rndx_surfel_jitter_370.y));
      _368 = (int)(floor(_rndx_surfel_jitter_370.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_366 >= (int)((int)(_329 + -63.0f))) && ((int)_366 < (int)((int)(_329 + 63.0f)))) && (((int)_367 >= (int)((int)(_330 + -31.0f))) && ((int)_367 < (int)((int)(_330 + 31.0f))))) && (((int)_368 >= (int)((int)(_331 + -63.0f))) && ((int)_368 < (int)((int)(_331 + 63.0f)))))) {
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
      break;
      break;
    }
    if ((_384 != -10000) && ((int)_384 < (int)4)) {
      if ((int)_384 < (int)6) {
        _392 = 0;
        int __loop_exit_391 = -1;
        while(true) {
          _394 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_392) + (int)(20)))];
          _395 = _394.x;
          _396 = _394.y;
          _397 = _394.z;
          _398 = _394.w;
          _412 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _413 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _414 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _422 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_392) + (int)(36)))];
          _423 = _422.x;
          _424 = _422.y;
          _425 = _422.z;
          // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
          // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
          // before rounding to a grid cell. This preserves its depth along the lookup direction.
          float3 _rndx_surfel_jitter_436 = RenoDXSurfelVoxelJitterInPlane(float3(((_412 + _322) * _398) + _423, ((_413 + _323) * _398) + _424, ((_414 + _324) * _398) + _425), float2(_74, _75), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
          _432 = (int)(floor(_rndx_surfel_jitter_436.x));
          _433 = (int)(floor(_rndx_surfel_jitter_436.y));
          _434 = (int)(floor(_rndx_surfel_jitter_436.z));
          // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
          if (((((int)_432 >= (int)((int)(_395 + -63.0f))) && ((int)_432 < (int)((int)(_395 + 63.0f)))) && (((int)_433 >= (int)((int)(_396 + -31.0f))) && ((int)_433 < (int)((int)(_396 + 31.0f))))) && (((int)_434 >= (int)((int)(_397 + -63.0f))) && ((int)_434 < (int)((int)(_397 + 63.0f))))) {
            __loop_exit_391 = 0;
            break;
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
          __loop_exit_391 = 1;
          break;
          break;
        }
        if (__loop_exit_391 == 0) {
          _455 = (_432 & 127);
          _456 = (_433 & 63);
          _457 = (_434 & 127);
          _458 = _392;
        }
        if (!((uint)_458 > (uint)5)) {
          _470 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_455, _456, ((int)((uint)((uint)((int)((int)((uint)((uint)(_458)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_457)))), 0)))).x) & 4194303;
          _474 = (_470 != 0) && ((uint)((int)(_470) + (int)(4)) < (uint)3145729);
          _475 = select(_474, _455, -10000);
          _476 = select(_474, _456, -10000);
          _477 = select(_474, _457, -10000);
          _478 = select(_474, _458, -10000);
          _480 = (_307 * 0.5f) * ((float)((int)((int)((uint)(1) << (_458 & 31)))));
          _485 = 0;
          int __loop_exit_484 = -1;
          while(true) {
            _487 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_485) + (int)(20)))];
            _488 = _487.x;
            _489 = _487.y;
            _490 = _487.z;
            _491 = _487.w;
            _505 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _506 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _507 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _515 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_485) + (int)(36)))];
            _516 = _515.x;
            _517 = _515.y;
            _518 = _515.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_529 = RenoDXSurfelVoxelJitterInPlane(float3((((_322 - _480) + _505) * _491) + _516, (((_323 - _480) + _506) * _491) + _517, (((_324 - _480) + _507) * _491) + _518), float2(_74, _75), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
            _525 = (int)(floor(_rndx_surfel_jitter_529.x));
            _526 = (int)(floor(_rndx_surfel_jitter_529.y));
            _527 = (int)(floor(_rndx_surfel_jitter_529.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (((((int)_525 >= (int)((int)(_488 + -63.0f))) && ((int)_525 < (int)((int)(_488 + 63.0f)))) && (((int)_526 >= (int)((int)(_489 + -31.0f))) && ((int)_526 < (int)((int)(_489 + 31.0f))))) && (((int)_527 >= (int)((int)(_490 + -63.0f))) && ((int)_527 < (int)((int)(_490 + 63.0f))))) {
              __loop_exit_484 = 0;
              break;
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
            __loop_exit_484 = 1;
            break;
            break;
          }
          if (__loop_exit_484 == 0) {
            _548 = (_525 & 127);
            _549 = (_526 & 63);
            _550 = (_527 & 127);
            _551 = _485;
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
                    break;
                    break;
                  }
                  _613 = (int)(_570) + (int)(1);
                  if (((int)_613 < (int)2) && (_612 == 0)) {
                    _570 = _613;
                    _571 = _611;
                    _572 = _610;
                    _573 = _609;
                    _574 = _608;
                    continue;
                  }
                  break;
                  break;
                }
                _576 = (int)(_557) + (int)(1);
                if (((int)_576 < (int)2) && (_612 == 0)) {
                  _557 = _576;
                  _558 = _611;
                  _559 = _610;
                  _560 = _609;
                  _561 = _608;
                  continue;
                }
                _564 = _611;
                _565 = _610;
                _566 = _609;
                _567 = _608;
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
                _633 = ((float)((int)(_631))) * _307;
                _635 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_564)) + (uint)(20)))];
                _636 = _635.x;
                _637 = _635.y;
                _638 = _635.z;
                _664 = _viewPos.x;
                _665 = _viewPos.y;
                _666 = _viewPos.z;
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
                    _766 = (((((float)((uint)((uint)((uint)((uint)(_683)) >> 24)))) * 0.003937008f) + -0.5f) * _633) + ((((_636 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_567)) + (uint)(64)) - (uint)((uint)((int)(_636))))) & 127)))) * _633) - _664);
                    _767 = (((((float)((uint)((uint)((uint)((uint)(_685)) >> 24)))) * 0.003937008f) + -0.5f) * _633) + ((((_637 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_566)) + (uint)(32)) - (uint)((uint)((int)(_637))))) & 63)))) * _633) - _665);
                    _768 = (((((float)((uint16_t)((int16_t)((uint16_t)(_688) >> 8)))) * 0.003937008f) + -0.5f) * _633) + ((((_638 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_565)) + (uint)(64)) - (uint)((uint)((int)(_638))))) & 127)))) * _633) - _666);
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
                      _853 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                      _854 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                      _855 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                      _860 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                      _861 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                      _862 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                      _867 = 1.0f / ((float)((uint)((uint)(_631))));
                      _871 = frac(((_855 * _768) + _862) * _867);
                      _886 = _exposure3.w;
                      _896 = select(((int)_564 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_312, _313, _314), float3(select(_746, _312, (_744 * _740)), select(_746, _313, (_744 * _741)), select(_746, _314, (_744 * _742))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_839, _840, _841), float3(_839, _840, _841)) < ((_750 * _750) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_853 * _766) + _860) * _867), (((_854 * _767) + _861) * _867), (((((float)((uint)((uint)(_618)))) + 1.0f) + ((select((_871 < 0.0f), 1.0f, 0.0f) + _871) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_633 * 0.25f) * (saturate((dot(float3(_802, _803, _804), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _886) + 1.0f)))))));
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
                  break;
                  break;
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
        } else {
          _937 = 0.0f;
          _938 = 0.0f;
          _939 = 0.0f;
        }
        _941 = _exposure3.w;
        _943 = max(1e-06f, (_941 * 0.001f));
        _944 = max(_943, _937);
        _945 = max(_943, _938);
        _946 = max(_943, _939);
        _949 = dot(float3(_944, _945, _946), float3(0.212671f, 0.71516f, 0.072169f));
        _950 = min((max(0.0005f, _941) * 512.0f), _949);
        _954 = max(1e-09f, _949);
        _959 = ((_950 * _944) / _954);
        _960 = ((_950 * _945) / _954);
        _961 = ((_950 * _946) / _954);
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
      _987 = _renderParams2.y;
      _992 = _235;
      _993 = _236;
      _994 = _237;
      _995 = _219.w;
      _996 = _213.x;
      _997 = _213.y;
      _998 = _213.z;
      _999 = _213.w;
      _1000 = _239;
      _1001 = (_987 * _983);
      _1002 = (_987 * _984);
      _1003 = (_987 * _985);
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
  _1009 = _lightingParams.z;
  if ((_169 > (_1009 * 0.875f)) && (!_1007)) {
    _1016 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1020 = (_169 < (_1016 * 11585.126f));
  } else {
    _1020 = false;
  }
  _1028 = _diffViewPosAccurate.x;
  _1029 = _diffViewPosAccurate.y;
  _1030 = _diffViewPosAccurate.z;
  _1031 = ((_1005 * _203) + _164) + _1028;
  _1032 = ((_1005 * _204) + _165) + _1029;
  _1033 = ((_1005 * _205) + _166) + _1030;
  _1035 = _viewProjRelativePrev[0].x;
  _1036 = _viewProjRelativePrev[1].x;
  _1037 = _viewProjRelativePrev[2].x;
  _1038 = _viewProjRelativePrev[3].x;
  _1040 = _viewProjRelativePrev[0].y;
  _1041 = _viewProjRelativePrev[1].y;
  _1042 = _viewProjRelativePrev[2].y;
  _1043 = _viewProjRelativePrev[3].y;
  _1045 = _viewProjRelativePrev[0].z;
  _1046 = _viewProjRelativePrev[1].z;
  _1047 = _viewProjRelativePrev[2].z;
  _1048 = _viewProjRelativePrev[3].z;
  _1050 = _viewProjRelativePrev[0].w;
  _1051 = _viewProjRelativePrev[1].w;
  _1052 = _viewProjRelativePrev[2].w;
  _1053 = _viewProjRelativePrev[3].w;
  _1069 = mad(_1048, _1033, mad(_1043, _1032, (_1038 * _1031))) + _1053;
  _1070 = (mad(_1045, _1033, mad(_1040, _1032, (_1035 * _1031))) + _1050) / _1069;
  _1071 = (mad(_1046, _1033, mad(_1041, _1032, (_1036 * _1031))) + _1051) / _1069;
  _1072 = (mad(_1047, _1033, mad(_1042, _1032, (_1037 * _1031))) + _1052) / _1069;
  _1075 = (_1070 * 0.5f) + 0.5f;
  _1076 = 0.5f - (_1071 * 0.5f);
  bool __defer_1019_1089 = false;
  if (_206) {
    if (_1007) {
      __defer_1019_1089 = true;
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
      __defer_1019_1089 = true;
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
  if (__defer_1019_1089) {
    _1090 = _bufferSizeAndInvSize.x;
    _1091 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_normalDepthPrev_load]
    _1101 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1070 * 0.25f) + 0.25f) * _1090)), ((int)((0.25f - (_1071 * 0.25f)) * _1091)), 0));
    _1108 = _168 / max(1e-07f, (((float)((uint)((uint)(_1101.y & 16777215)))) * 5.960465e-08f));
    if ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f)))) {
      _1120 = _viewDir.x;
      _1121 = _viewDir.y;
      _1122 = _viewDir.z;
      if (((_1108 - dot(float3(_1120, _1121, _1122), float3(_1028, _1029, _1030))) > 0.0f) && (abs(_1108 - _1069) < max(0.5f, (_1069 * 0.05f)))) {
        _1135 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1075, _1076), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1135.w >= 0.0f))) {
          _1160 = min(1.0f, ((((float)((uint)((uint)(_1101.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1164 = rsqrt(dot(float3(_1160, _1161, _1162), float3(_1160, _1161, _1162)));  // [sem: invLength]
          _1165 = _1164 * _1160;
          _1166 = _1164 * _1161;
          _1167 = _1164 * _1162;
          _1173 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1165, _1166, _1167)) > 0.2f), 1.0f, 0.0f);
          _1175 = saturate(_169 * 0.01f);  // [sem: expr_sat]
          _1183 = (float)((bool)(abs(_168 - _1108) < (_1108 * 0.5f)));
          _1185 = _renderParams2.x;
          if (_206) {
            _1188 = _1165;
            _1189 = _1166;
            _1190 = _1167;
            _1191 = 0.8f;
          } else {
            _1188 = _992;
            _1189 = _993;
            _1190 = _994;
            _1191 = _995;
          }
          _1192 = _1185 * _1185;
          _1193 = ((_1173 - (_1173 * _1175)) + _1175) * _1192;
          _1202 = ((_1005 * 0.9999f) * _1185);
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
  }
  _1213 = 0;
  int __loop_exit_1212 = -1;
  while(true) {
    _1215 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1213) + (int)(20)))];
    _1216 = _1215.x;
    _1217 = _1215.y;
    _1218 = _1215.z;
    _1219 = _1215.w;
    _1233 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1234 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1235 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1243 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1213) + (int)(36)))];
    _1244 = _1243.x;
    _1245 = _1243.y;
    _1246 = _1243.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1254 = RenoDXSurfelVoxelJitter(float3(((_1233 + _164) * _1219) + _1244, ((_1234 + _165) * _1219) + _1245, ((_1235 + _166) * _1219) + _1246), float2(_74, _75), _177, _frameNumber.x);
    _1253 = (int)(floor(_rndx_surfel_jitter_1254.x));
    _1254 = (int)(floor(_rndx_surfel_jitter_1254.y));
    _1255 = (int)(floor(_rndx_surfel_jitter_1254.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1253 >= (int)((int)(_1216 + -63.0f))) && ((int)_1253 < (int)((int)(_1216 + 63.0f)))) && (((int)_1254 >= (int)((int)(_1217 + -31.0f))) && ((int)_1254 < (int)((int)(_1217 + 31.0f))))) && (((int)_1255 >= (int)((int)(_1218 + -63.0f))) && ((int)_1255 < (int)((int)(_1218 + 63.0f))))) {
      __loop_exit_1212 = 0;
      break;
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
    __loop_exit_1212 = 1;
    break;
    break;
  }
  if (__loop_exit_1212 == 0) {
    _1274 = (_1253 & 127);
    _1275 = _1213;
  }
  if (!(_1274 == -10000)) {
    _1282 = ((float)((int)((int)((uint)(1) << (_1275 & 31)))));
  } else {
    _1282 = 1.0f;
  }
  _1284 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1288 = select(_194, (((frac(frac(dot(float2(((_177 * 32.665f) + _74), ((_177 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1282) * _1284), 0.0f);
  if (_1020) {
    _1290 = _1009 * 1.3434899f;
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
      _1354 = _1353.x;
      _1355 = _1353.y;
      _1356 = _1353.z;
      _1357 = _1353.w;
      _1371 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1372 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1373 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1381 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1351) + (int)(36)))];
      _1382 = _1381.x;
      _1383 = _1381.y;
      _1384 = _1381.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1392 = RenoDXSurfelVoxelJitter(float3(((_1371 + _1343) * _1357) + _1382, ((_1372 + _1344) * _1357) + _1383, ((_1373 + _1345) * _1357) + _1384), float2(_74, _75), _177, _frameNumber.x);
      _1391 = (int)(floor(_rndx_surfel_jitter_1392.x));
      _1392 = (int)(floor(_rndx_surfel_jitter_1392.y));
      _1393 = (int)(floor(_rndx_surfel_jitter_1392.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_1391 >= (int)((int)(_1354 + -63.0f))) && ((int)_1391 < (int)((int)(_1354 + 63.0f)))) && (((int)_1392 >= (int)((int)(_1355 + -31.0f))) && ((int)_1392 < (int)((int)(_1355 + 31.0f))))) && (((int)_1393 >= (int)((int)(_1356 + -63.0f))) && ((int)_1393 < (int)((int)(_1356 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((_1409 == -10000) || ((int)_1409 > (int)4))) {
      _1414 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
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
      _1440 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1441 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1442 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1349 > 0.0f) {
        _1446 = 0;
        _1447 = 0.0f;
        _1448 = 0.0f;
        _1449 = _1421;
        _1450 = _1420;
        _1451 = _1419;
        int __loop_exit_1445 = -1;
        while(true) {
          _1453 = 0;
          int __loop_exit_1452 = -1;
          while(true) {
            _1455 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1453) + (int)(20)))];
            _1456 = _1455.x;
            _1457 = _1455.y;
            _1458 = _1455.z;
            _1459 = _1455.w;
            _1464 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1465 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1466 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1474 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1453) + (int)(36)))];
            _1475 = _1474.x;
            _1476 = _1474.y;
            _1477 = _1474.z;
            _1478 = ((_1464 + _1451) * _1459) + _1475;
            _1479 = ((_1465 + _1450) * _1459) + _1476;
            _1480 = ((_1466 + _1449) * _1459) + _1477;
            bool __defer_1452_1495 = false;
            if (!((_1480 >= (_1458 + -63.0f)) && ((_1478 >= (_1456 + -63.0f)) && (_1479 >= (_1457 + -31.0f)))) || (((_1480 >= (_1458 + -63.0f)) && ((_1478 >= (_1456 + -63.0f)) && (_1479 >= (_1457 + -31.0f)))) && (!((_1480 < (_1458 + 63.0f)) && ((_1478 < (_1456 + 63.0f)) && (_1479 < (_1457 + 31.0f))))))) {
              __defer_1452_1495 = true;
            } else {
              __loop_exit_1452 = 0;
              break;
            }
            if (__defer_1452_1495) {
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
            }
            break;
          }
          if (__loop_exit_1452 == 0) {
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
              _1504 = _1503 * _1284;
              _1505 = 1.0f / _1503;
              _1506 = _1414 * 0.0078125f;
              _1515 = _1505 * ((_1451 * _1506) + _1440);
              _1516 = _1505 * (((_1414 * 0.015625f) * _1450) + _1441);
              _1517 = _1505 * ((_1449 * _1506) + _1442);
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
                _1676 = max(_1671, (_1284 * 0.05f));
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
                  continue;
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
                __loop_exit_1445 = 0;
                break;
              }
            }
          }
          break;
        }
        if (__loop_exit_1445 == 0) {
          _1696 = _1448;
          _1697 = _1449;
          _1698 = _1450;
          _1699 = _1451;
          _1700 = _1550;
          _1701 = ((float)((int)(_1453)));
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
        _1705 = _1284 * 0.5f;
        _1709 = _1699 - (_1705 * _203);
        _1710 = _1698 - (_1705 * _204);
        _1711 = _1697 - (_1705 * _205);
        if ((int)_1702 < (int)6) {
          _1718 = 0;
          int __loop_exit_1717 = -1;
          while(true) {
            _1720 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1718) + (int)(20)))];
            _1721 = _1720.x;
            _1722 = _1720.y;
            _1723 = _1720.z;
            _1724 = _1720.w;
            _1738 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1739 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1740 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1748 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1718) + (int)(36)))];
            _1749 = _1748.x;
            _1750 = _1748.y;
            _1751 = _1748.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1759 = RenoDXSurfelVoxelJitterInPlane(float3(((_1738 + _1709) * _1724) + _1749, ((_1739 + _1710) * _1724) + _1750, ((_1740 + _1711) * _1724) + _1751), float2(_74, _75), _177, _frameNumber.x, float3(_203, _204, _205));
            _1758 = (int)(floor(_rndx_surfel_jitter_1759.x));
            _1759 = (int)(floor(_rndx_surfel_jitter_1759.y));
            _1760 = (int)(floor(_rndx_surfel_jitter_1759.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (((((int)_1758 >= (int)((int)(_1721 + -63.0f))) && ((int)_1758 < (int)((int)(_1721 + 63.0f)))) && (((int)_1759 >= (int)((int)(_1722 + -31.0f))) && ((int)_1759 < (int)((int)(_1722 + 31.0f))))) && (((int)_1760 >= (int)((int)(_1723 + -63.0f))) && ((int)_1760 < (int)((int)(_1723 + 63.0f))))) {
              __loop_exit_1717 = 0;
              break;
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
            __loop_exit_1717 = 1;
            break;
            break;
          }
          if (__loop_exit_1717 == 0) {
            _1781 = (_1758 & 127);
            _1782 = (_1759 & 63);
            _1783 = (_1760 & 127);
            _1784 = _1718;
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
            int __loop_exit_1809 = -1;
            while(true) {
              _1812 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1810) + (int)(20)))];
              _1813 = _1812.x;
              _1814 = _1812.y;
              _1815 = _1812.z;
              _1816 = _1812.w;
              _1830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1831 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1832 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1840 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1810) + (int)(36)))];
              _1841 = _1840.x;
              _1842 = _1840.y;
              _1843 = _1840.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1851 = RenoDXSurfelVoxelJitterInPlane(float3((((_1709 - _1805) + _1830) * _1816) + _1841, (((_1710 - _1805) + _1831) * _1816) + _1842, (((_1711 - _1805) + _1832) * _1816) + _1843), float2(_74, _75), _177, _frameNumber.x, float3(_203, _204, _205));
              _1850 = (int)(floor(_rndx_surfel_jitter_1851.x));
              _1851 = (int)(floor(_rndx_surfel_jitter_1851.y));
              _1852 = (int)(floor(_rndx_surfel_jitter_1851.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_1850 >= (int)((int)(_1813 + -63.0f))) && ((int)_1850 < (int)((int)(_1813 + 63.0f)))) && (((int)_1851 >= (int)((int)(_1814 + -31.0f))) && ((int)_1851 < (int)((int)(_1814 + 31.0f))))) && (((int)_1852 >= (int)((int)(_1815 + -63.0f))) && ((int)_1852 < (int)((int)(_1815 + 63.0f))))) {
                __loop_exit_1809 = 0;
                break;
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
              __loop_exit_1809 = 1;
              break;
              break;
            }
            if (__loop_exit_1809 == 0) {
              _1873 = (_1850 & 127);
              _1874 = (_1851 & 63);
              _1875 = (_1852 & 127);
              _1876 = _1810;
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
                      break;
                      break;
                    }
                    _1938 = (int)(_1895) + (int)(1);
                    if (((int)_1938 < (int)2) && (_1937 == 0)) {
                      _1895 = _1938;
                      _1896 = _1936;
                      _1897 = _1935;
                      _1898 = _1934;
                      _1899 = _1933;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1901 = (int)(_1882) + (int)(1);
                  if (((int)_1901 < (int)2) && (_1937 == 0)) {
                    _1882 = _1901;
                    _1883 = _1936;
                    _1884 = _1935;
                    _1885 = _1934;
                    _1886 = _1933;
                    continue;
                  }
                  _1889 = _1936;
                  _1890 = _1935;
                  _1891 = _1934;
                  _1892 = _1933;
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
                  _1958 = ((float)((int)(_1956))) * _1284;
                  _1960 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1889)) + (uint)(20)))];
                  _1961 = _1960.x;
                  _1962 = _1960.y;
                  _1963 = _1960.z;
                  _1989 = _viewPos.x;
                  _1990 = _viewPos.y;
                  _1991 = _viewPos.z;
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
                      _2088 = (((((float)((uint)((uint)((uint)((uint)(_2005)) >> 24)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1961 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1892)) + (uint)(64)) - (uint)((uint)((int)(_1961))))) & 127)))) * _1958) - _1989);
                      _2089 = (((((float)((uint)((uint)((uint)((uint)(_2007)) >> 24)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1962 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1891)) + (uint)(32)) - (uint)((uint)((int)(_1962))))) & 63)))) * _1958) - _1990);
                      _2090 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2010) >> 8)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1963 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1890)) + (uint)(64)) - (uint)((uint)((int)(_1963))))) & 127)))) * _1958) - _1991);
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
                        _2174 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2175 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2176 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2181 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2182 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2183 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2188 = 1.0f / ((float)((uint)((uint)(_1956))));
                        _2192 = frac(((_2176 * _2090) + _2183) * _2188);
                        _2207 = _exposure3.w;
                        _2217 = select(((int)_1889 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2118, _2115, _2112), float3(select(_2068, _2118, (_2066 * _2062)), select(_2068, _2115, (_2066 * _2063)), select(_2068, _2112, (_2066 * _2064))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2160, _2161, _2162), float3(_2160, _2161, _2162)) < ((_2072 * _2072) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2174 * _2088) + _2181) * _2188), (((_2175 * _2089) + _2182) * _2188), (((((float)((uint)((uint)(_1943)))) + 1.0f) + ((select((_2192 < 0.0f), 1.0f, 0.0f) + _2192) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1958 * 0.25f) * (saturate((dot(float3(_2127, _2128, _2129), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2207) + 1.0f)))))));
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
                    break;
                    break;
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
          } else {
            _2251 = 1.0f;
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
        _2262 = saturate((_1696 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1409 & 31))))) * _1284)) * _2251;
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
    _2345 = _viewProjRelative[0].x;
    _2346 = _viewProjRelative[1].x;
    _2347 = _viewProjRelative[3].x;
    _2349 = _viewProjRelative[0].y;
    _2350 = _viewProjRelative[1].y;
    _2351 = _viewProjRelative[3].y;
    _2353 = _viewProjRelative[0].z;
    _2354 = _viewProjRelative[1].z;
    _2355 = _viewProjRelative[3].z;
    _2357 = _viewProjRelative[0].w;
    _2358 = _viewProjRelative[1].w;
    _2359 = _viewProjRelative[3].w;
    _2371 = mad(_2355, _2341, mad(_2351, _2340, (_2347 * _2339))) + _2359;
    _2376 = (((mad(_2353, _2341, mad(_2349, _2340, (_2345 * _2339))) + _2357) / _2371) * 0.5f) + 0.5f;
    _2377 = 0.5f - (((mad(_2354, _2341, mad(_2350, _2340, (_2346 * _2339))) + _2358) / _2371) * 0.5f);
    if (((_2376 >= 0.0f) && (_2376 <= 1.0f)) && ((_2377 >= 0.0f) && (_2377 <= 1.0f))) {
      _2386 = _viewProjRelative[2].w;
      _2387 = _viewProjRelative[2].z;
      _2388 = _viewProjRelative[2].y;
      _2389 = _viewProjRelative[2].x;
      if (_2290 && (((mad(_2387, _2341, mad(_2388, _2340, (_2389 * _2339))) + _2386) / _2371) > 0.0f)) {
        _2399 = _renderParams.x;
        if (_2399 == 0.0f) {
          _2404 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2376, _2377), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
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
    _2418 = _viewPos.x;
    _2419 = _viewPos.y;
    _2420 = -0.0f - _2419;
    _2421 = _viewPos.z;
    _2422 = _2418 + _2339;
    _2423 = _2419 + _2340;
    _2424 = _2421 + _2341;
    _2426 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2429 = _2422 - _2426;
    _2430 = _2423 - _2427;
    _2431 = _2424 - _2428;
    _2433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2441 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2442 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2443 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2445 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2446 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2447 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2451 = mad(_2441, _2431, mad(_2437, _2430, (_2433 * _2429))) + _2445;
    _2455 = mad(_2442, _2431, mad(_2438, _2430, (_2434 * _2429))) + _2446;
    _2461 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2462 = 2.0f / _2461;
    _2463 = 1.0f - _2462;
    _2470 = (((!(_2451 <= _2463)) || (!(_2451 >= _2462))) || (!(_2455 <= _2463))) || (!(_2455 >= _2462));
    _2476 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2479 = _2422 - _2476;
    _2480 = _2423 - _2477;
    _2481 = _2424 - _2478;
    _2483 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2487 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2488 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2491 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2492 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2493 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2495 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2496 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2497 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2501 = mad(_2491, _2481, mad(_2487, _2480, (_2483 * _2479))) + _2495;
    _2505 = mad(_2492, _2481, mad(_2488, _2480, (_2484 * _2479))) + _2496;
    _2516 = (((!(_2501 <= _2463)) || (!(_2501 >= _2462))) || (!(_2505 <= _2463))) || (!(_2505 >= _2462));
    _2517 = select(_2516, select(_2470, 0.0f, _2451), _2501);
    _2518 = select(_2516, select(_2470, 0.0f, _2455), _2505);
    _2519 = select(_2516, select(_2470, 0.0f, (mad(_2443, _2431, mad(_2439, _2430, (_2435 * _2429))) + _2447)), (mad(_2493, _2481, mad(_2489, _2480, (_2485 * _2479))) + _2497));
    _2520 = select(_2516, select(_2470, -1, 1), 0);
    [branch]
    if (!(_2520 == -1)) {
      _2523 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2526 = (_2517 * _2523) + -0.5f;
      _2527 = (_2518 * _2461) + -0.5f;
      _2530 = (int)(floor(_2526));
      _2531 = (int)(floor(_2527));
      _2534 = (uint)((uint)(_2530)) + (uint)(1);
      _2535 = (uint)((uint)(_2531)) + (uint)(1);
      if (!(((uint)_2530 > (uint)((int)((uint)(_2523)))) || ((uint)_2531 > (uint)((int)((uint)(_2461)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2552 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2517, _2518, ((float)((uint)((uint)(_2520))))), 0.0f);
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
      _2569 = _2568.x;
      _2570 = _2568.y;
      _2571 = _2568.z;
      _2572 = _2568.w;
      _2574 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(112)))];
      _2575 = _2574.x;
      _2576 = _2574.y;
      _2577 = _2574.z;
      _2578 = _2574.w;
      _2580 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(113)))];
      _2581 = _2580.x;
      _2582 = _2580.y;
      _2583 = _2580.z;
      _2584 = _2580.w;
      _2586 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(114)))];
      _2587 = _2586.x;
      _2588 = _2586.y;
      _2589 = _2586.z;
      _2590 = _2586.w;
      _2591 = _2569 * _2517;
      _2595 = _2570 * _2517;
      _2599 = _2571 * _2517;
      _2603 = _2572 * _2517;
      _2606 = mad(_2584, _2558, mad(_2578, _2518, _2603)) + _2590;
      _2607 = (mad(_2581, _2558, mad(_2575, _2518, _2591)) + _2587) / _2606;
      _2608 = (mad(_2582, _2558, mad(_2576, _2518, _2595)) + _2588) / _2606;
      _2609 = (mad(_2583, _2558, mad(_2577, _2518, _2599)) + _2589) / _2606;
      _2610 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2612 = _2517 + (_2610 * 4.0f);
      _2628 = mad(_2584, _2559, mad(_2578, _2518, (_2572 * _2612))) + _2590;
      _2632 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2634 = _2518 - (_2632 * 2.0f);
      _2646 = mad(_2584, _2560, mad(_2578, _2634, _2603)) + _2590;
      _2650 = ((mad(_2581, _2560, mad(_2575, _2634, _2591)) + _2587) / _2646) - _2607;
      _2651 = ((mad(_2582, _2560, mad(_2576, _2634, _2595)) + _2588) / _2646) - _2608;
      _2652 = ((mad(_2583, _2560, mad(_2577, _2634, _2599)) + _2589) / _2646) - _2609;
      _2653 = ((mad(_2581, _2559, mad(_2575, _2518, (_2569 * _2612))) + _2587) / _2628) - _2607;
      _2654 = ((mad(_2582, _2559, mad(_2576, _2518, (_2570 * _2612))) + _2588) / _2628) - _2608;
      _2655 = ((mad(_2583, _2559, mad(_2577, _2518, (_2571 * _2612))) + _2589) / _2628) - _2609;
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
    _2716 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2717 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2720 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2721 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2722 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2724 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2725 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2726 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2728 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2729 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2730 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2734 = mad(_2724, _2341, mad(_2720, _2340, (_2716 * _2339))) + _2728;
    _2738 = mad(_2725, _2341, mad(_2721, _2340, (_2717 * _2339))) + _2729;
    _2742 = mad(_2726, _2341, mad(_2722, _2340, (_2718 * _2339))) + _2730;
    _2744 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2745 = 4.0f / _2744;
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
    _2772 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2773 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2776 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2777 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2778 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2780 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2781 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2782 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2784 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2785 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2786 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2790 = mad(_2780, _2341, mad(_2776, _2340, (_2772 * _2339))) + _2784;
    _2794 = mad(_2781, _2341, mad(_2777, _2340, (_2773 * _2339))) + _2785;
    _2798 = mad(_2782, _2341, mad(_2778, _2340, (_2774 * _2339))) + _2786;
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
      _2825 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2832 = (int)(floor((_2818 * _2825) + -0.5f));
      _2833 = (int)(floor((_2819 * _2744) + -0.5f));
      _2836 = (uint)((uint)(_2832)) + (uint)(1);
      _2837 = (uint)((uint)(_2833)) + (uint)(1);
      if (!(((uint)_2832 > (uint)((int)((uint)(_2825)))) || ((uint)_2833 > (uint)((int)((uint)(_2744)))))) {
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
      _2859 = _2858.x;
      _2860 = _2858.y;
      _2861 = _2858.z;
      _2862 = _2858.w;
      _2864 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(59)))];
      _2865 = _2864.x;
      _2866 = _2864.y;
      _2867 = _2864.z;
      _2868 = _2864.w;
      _2870 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(60)))];
      _2871 = _2870.x;
      _2872 = _2870.y;
      _2873 = _2870.z;
      _2874 = _2870.w;
      _2876 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(61)))];
      _2877 = _2876.x;
      _2878 = _2876.y;
      _2879 = _2876.z;
      _2880 = _2876.w;
      _2881 = _2859 * _2818;
      _2885 = _2860 * _2818;
      _2889 = _2861 * _2818;
      _2893 = _2862 * _2818;
      _2896 = mad(_2874, _2852, mad(_2868, _2819, _2893)) + _2880;
      _2897 = (mad(_2871, _2852, mad(_2865, _2819, _2881)) + _2877) / _2896;
      _2898 = (mad(_2872, _2852, mad(_2866, _2819, _2885)) + _2878) / _2896;
      _2899 = (mad(_2873, _2852, mad(_2867, _2819, _2889)) + _2879) / _2896;
      _2900 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2902 = _2818 + (_2900 * 8.0f);
      _2918 = mad(_2874, _2853, mad(_2868, _2819, (_2862 * _2902))) + _2880;
      _2922 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2924 = _2819 - (_2922 * 4.0f);
      _2936 = mad(_2874, _2854, mad(_2868, _2924, _2893)) + _2880;
      _2940 = ((mad(_2871, _2854, mad(_2865, _2924, _2881)) + _2877) / _2936) - _2897;
      _2941 = ((mad(_2872, _2854, mad(_2866, _2924, _2885)) + _2878) / _2936) - _2898;
      _2942 = ((mad(_2873, _2854, mad(_2867, _2924, _2889)) + _2879) / _2936) - _2899;
      _2943 = ((mad(_2871, _2853, mad(_2865, _2819, (_2859 * _2902))) + _2877) / _2918) - _2897;
      _2944 = ((mad(_2872, _2853, mad(_2866, _2819, (_2860 * _2902))) + _2878) / _2918) - _2898;
      _2945 = ((mad(_2873, _2853, mad(_2867, _2819, (_2861 * _2902))) + _2879) / _2918) - _2899;
      _2948 = (_2942 * _2944) - (_2941 * _2945);
      _2951 = (_2940 * _2945) - (_2942 * _2943);
      _2954 = (_2941 * _2943) - (_2940 * _2944);
      _2956 = rsqrt(dot(float3(_2948, _2951, _2954), float3(_2948, _2951, _2954)));  // [sem: invLength]
      _2961 = _sunDirection.y;
      bool __branch_chain_2851;
      if (_2961 > 0.0f) {
        __branch_chain_2851 = true;
      } else {
        _2965 = _moonDirection.y;
        if (_2961 > _2965) {
          __branch_chain_2851 = true;
        } else {
          __branch_chain_2851 = false;
        }
      }
      if (__branch_chain_2851) {
        _2968 = _sunDirection.x;
        _2969 = _sunDirection.z;
        _2974 = _2968;
        _2975 = _2961;
        _2976 = _2969;
      } else {
        _2971 = _moonDirection.x;
        _2972 = _moonDirection.z;
        _2974 = _2971;
        _2975 = _2965;
        _2976 = _2972;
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
    _3000 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _3001 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _3002 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _3003 = _2418 - _3000;
    _3004 = _2419 - _3001;
    _3005 = _2421 - _3002;
    _3006 = _3003 + _2339;
    _3007 = _3004 + _2340;
    _3008 = _3005 + _2341;
    _3010 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3011 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3014 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3015 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3016 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3018 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3019 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3020 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3022 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3023 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3024 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3028 = mad(_3018, _3008, mad(_3014, _3007, (_3006 * _3010))) + _3022;
    _3032 = mad(_3019, _3008, mad(_3015, _3007, (_3006 * _3011))) + _3023;
    _3036 = mad(_3020, _3008, mad(_3016, _3007, (_3006 * _3012))) + _3024;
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
    _3102 = _sunDirection.y;
    _3103 = (_3102 > 0.0f);
    bool __branch_chain_3079;
    if (_3103) {
      __branch_chain_3079 = true;
    } else {
      _3106 = _moonDirection.y;
      if (_3102 > _3106) {
        __branch_chain_3079 = true;
      } else {
        __branch_chain_3079 = false;
      }
    }
    if (__branch_chain_3079) {
      _3109 = _sunDirection.x;
      _3110 = _sunDirection.z;
      _3115 = _3109;
      _3116 = _3102;
      _3117 = _3110;
    } else {
      _3112 = _moonDirection.x;
      _3113 = _moonDirection.z;
      _3115 = _3112;
      _3116 = _3106;
      _3117 = _3113;
    }
    bool __defer_3114_3122 = false;
    if (_3103) {
      __defer_3114_3122 = true;
    } else {
      _3120 = _moonDirection.y;
      if (_3102 > _3120) {
        __defer_3114_3122 = true;
      } else {
        _3156 = _precomputedAmbient7.w;
        _3158 = _underwaterLightExtinction;
        if (!(_3158 == 0.0f)) {
          _3162 = _atmosphereSeaBaseline;
          _3163 = _underwaterExtinctionStartDepth;
          _3166 = _underwaterExtinctionEndDepth;
          _3171 = saturate(((_2420 - _3163) + _3162) / (_3166 - _3163));  // [sem: expr_sat]
        } else {
          _3171 = 0.0f;  // [sem: expr_sat]
        }
        _3173 = _underwatertExtinctionScale.x;
        _3178 = _exposure0.x;
        _3180 = _inverseExposureBoostMax;
        _3186 = _moonDirection.x;
        _3187 = _moonDirection.z;
        _3188 = _sunDirection.x;
        _3189 = _sunDirection.z;
        _3195 = ((exp2(((-0.0f - ((_3158 * _3171) * _3173)) / min(_3180, max(1.0f, _3178))) * 1.442695f) * _3156) * (0.5f - (dot(float3(_3188, _3102, _3189), float3(_3186, _3120, _3187)) * 0.5f)));
      }
    }
    if (__defer_3114_3122) {
      _3124 = _precomputedAmbient7.y;
      _3126 = _underwaterLightExtinction;
      if (!(_3126 == 0.0f)) {
        _3130 = _atmosphereSeaBaseline;
        _3131 = _underwaterExtinctionStartDepth;
        _3134 = _underwaterExtinctionEndDepth;
        _3139 = saturate(((_2420 - _3131) + _3130) / (_3134 - _3131));  // [sem: expr_sat]
      } else {
        _3139 = 0.0f;  // [sem: expr_sat]
      }
      _3141 = _underwatertExtinctionScale.x;
      _3146 = _exposure0.x;
      _3148 = _inverseExposureBoostMax;
      _3195 = (exp2(((-0.0f - ((_3126 * _3139) * _3141)) / min(_3148, max(1.0f, _3146))) * 1.442695f) * _3124);
    }
    _3197 = _earthRadius;
    _3198 = _2423 + _3197;
    _3204 = sqrt(((_2424 * _2424) + (_2422 * _2422)) + (_3198 * _3198));
    _3209 = dot(float3((_2422 / _3204), (_3198 / _3204), (_2424 / _3204)), float3(_3115, _3116, _3117));
    _3211 = _atmosphereThickness;
    _3213 = _3211 + -16.0f;
    _3215 = min(max(((_3204 - _3197) / _3211), 16.0f), _3213);
    _3217 = _3211 + -32.0f;
    _3223 = max(_3215, 0.0f);
    _3224 = _3197 * 2.0f;
    _3230 = (-0.0f - sqrt((_3223 + _3224) * _3223)) / (_3223 + _3197);
    if (_3209 > _3230) {
      _3253 = ((exp2(log2(saturate((_3209 - _3230) / (1.0f - _3230))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3253 = ((exp2(log2(saturate((_3230 - _3209) / (_3230 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3258 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3215 + -16.0f) / _3217)) * 0.5f) * 0.96875f) + 0.015625f), _3253), 0.0f);
    _3262 = _rayleighScatteringColor;
    _3275 = _mieAerosolDensity;
    _3276 = _mieAerosolAbsorption;
    _3277 = _3276 + 1.0f;
    _3278 = _3275 * 2e-05f;
    _3280 = (_3278 * _3258.y) * _3277;
    _3282 = _ozoneRatio;
    _3286 = (((float)((uint)((uint)(((uint)((uint)(_3262)) >> 16) & 255)))) * 1.9607843e-07f) + (_3282 * 2.0556001e-06f);
    _3289 = (((float)((uint)((uint)(((uint)((uint)(_3262)) >> 8) & 255)))) * 1.9607843e-07f) + (_3282 * 4.9788005e-06f);
    _3292 = (_3282 * 2.1360002e-07f) + (((float)((uint)((uint)(_3262 & 255)))) * 1.9607843e-07f);
    _3298 = exp2(((_3286 * _3258.x) + _3280) * -1.442695f);
    _3299 = exp2(((_3289 * _3258.x) + _3280) * -1.442695f);
    _3300 = exp2(((_3292 * _3258.x) + _3280) * -1.442695f);
    _3319 = sqrt((_2339 * _2339) + (_2341 * _2341));
    _3321 = _cloudAltitude;
    _3327 = (_3321 - (max(((_3319 * _3319) + -400000.0f), 0.0f) * 1e-06f)) - _2419;
    _3335 = _cloudThickness;
    _3339 = (_3335 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3116 > 0.0f))) - (int)((int)(uint)((int)(_3116 < 0.0f)))))) * 0.5f))) + _3327;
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
    _3367 = _cloudScatteringCoefficient;
    _3368 = _distanceScale;
    _3369 = _3367 / _3368;
    _3370 = _3368 * -1.442695f;
    _3376 = saturate(abs(_3116) * 4.0f);  // [sem: expr_sat]
    _3378 = (_3376 * _3376) * exp2((_3370 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3354 * 5e-05f) + 0.5f), ((_3355 - _3327) / _3335), ((_3356 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3369);
    _3385 = ((1.0f - _3378) * saturate(((_2340 - _3335) - _3327) * 0.1f)) + _3378;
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
    _3535 = _exposure3.w;
    _3538 = dot(float3(_3529, _3531, _3533), float3(0.212671f, 0.71516f, 0.072169f));
    _3539 = min((max(0.0005f, _3535) * 4096.0f), _3538);
    _3543 = max(1e-09f, _3538);
    _3544 = (_3539 * _3529) / _3543;
    _3545 = (_3539 * _3531) / _3543;
    _3546 = (_3539 * _3533) / _3543;
    _3548 = _renderParams2.z;
    if ((_104 == 33) || (_104 == 54)) {
      bool __branch_chain_3555;
      if (_3103) {
        __branch_chain_3555 = true;
      } else {
        _3558 = _moonDirection.y;
        if (_3102 > _3558) {
          __branch_chain_3555 = true;
        } else {
          __branch_chain_3555 = false;
        }
      }
      if (__branch_chain_3555) {
        _3561 = _sunDirection.x;
        _3562 = _sunDirection.z;
        _3567 = _3561;
        _3568 = _3102;
        _3569 = _3562;
      } else {
        _3564 = _moonDirection.x;
        _3565 = _moonDirection.z;
        _3567 = _3564;
        _3568 = _3558;
        _3569 = _3565;
      }
      _3574 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
      _3575 = _3574 * _164;
      _3576 = _3574 * _165;
      _3577 = _3574 * _166;
      _3581 = _164 - (_124 * 0.04f);
      _3582 = _165 - (_125 * 0.04f);
      _3583 = _166 - (_126 * 0.04f);
      _3587 = (_2418 - _2426) + _3581;
      _3588 = (_2419 - _2427) + _3582;
      _3589 = (_2421 - _2428) + _3583;
      _3593 = mad(_2441, _3589, mad(_2437, _3588, (_3587 * _2433))) + _2445;
      _3597 = mad(_2442, _3589, mad(_2438, _3588, (_3587 * _2434))) + _2446;
      _3608 = (((!(_3593 <= _2463)) || (!(_3593 >= _2462))) || (!(_3597 <= _2463))) || (!(_3597 >= _2462));
      _3616 = (_2418 - _2476) + _3581;
      _3617 = (_2419 - _2477) + _3582;
      _3618 = (_2421 - _2478) + _3583;
      _3622 = mad(_2491, _3618, mad(_2487, _3617, (_3616 * _2483))) + _2495;
      _3626 = mad(_2492, _3618, mad(_2488, _3617, (_3616 * _2484))) + _2496;
      _3637 = (((!(_3622 <= _2463)) || (!(_3622 >= _2462))) || (!(_3626 <= _2463))) || (!(_3626 >= _2462));
      _3639 = select((_3637 && _3608), 0.0f, 0.001f);
      _3640 = select(_3637, select(_3608, 0.0f, _3593), _3622);
      _3641 = select(_3637, select(_3608, 0.0f, _3597), _3626);
      _3642 = select(_3637, select(_3608, 0.0f, (mad(_2443, _3589, mad(_2439, _3588, (_3587 * _2435))) + _2447)), (mad(_2493, _3618, mad(_2489, _3617, (_3616 * _2485))) + _2497));
      _3643 = select(_3637, select(_3608, -1, 1), 0);
      [branch]
      if (!(_3643 == -1)) {
        _3646 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3649 = (_3640 * _3646) + -0.5f;
        _3650 = (_3641 * _2461) + -0.5f;
        _3653 = (int)(floor(_3649));
        _3654 = (int)(floor(_3650));
        _3657 = (uint)((uint)(_3653)) + (uint)(1);
        _3658 = (uint)((uint)(_3654)) + (uint)(1);
        if (!(((uint)_3653 > (uint)((int)((uint)(_3646)))) || ((uint)_3654 > (uint)((int)((uint)(_2461)))))) {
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
        _3680 = _3679.x;
        _3681 = _3679.y;
        _3682 = _3679.z;
        _3683 = _3679.w;
        _3685 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(112)))];
        _3686 = _3685.x;
        _3687 = _3685.y;
        _3688 = _3685.z;
        _3689 = _3685.w;
        _3691 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(113)))];
        _3692 = _3691.x;
        _3693 = _3691.y;
        _3694 = _3691.z;
        _3695 = _3691.w;
        _3697 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(114)))];
        _3698 = _3697.x;
        _3699 = _3697.y;
        _3700 = _3697.z;
        _3701 = _3697.w;
        _3702 = _3680 * _3640;
        _3706 = _3681 * _3640;
        _3710 = _3682 * _3640;
        _3714 = _3683 * _3640;
        _3717 = mad(_3695, _3673, mad(_3689, _3641, _3714)) + _3701;
        _3718 = (mad(_3692, _3673, mad(_3686, _3641, _3702)) + _3698) / _3717;
        _3719 = (mad(_3693, _3673, mad(_3687, _3641, _3706)) + _3699) / _3717;
        _3720 = (mad(_3694, _3673, mad(_3688, _3641, _3710)) + _3700) / _3717;
        _3721 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3723 = _3640 + (_3721 * 4.0f);
        _3739 = mad(_3695, _3674, mad(_3689, _3641, (_3683 * _3723))) + _3701;
        _3743 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3745 = _3641 - (_3743 * 2.0f);
        _3757 = mad(_3695, _3675, mad(_3689, _3745, _3714)) + _3701;
        _3761 = ((mad(_3692, _3675, mad(_3686, _3745, _3702)) + _3698) / _3757) - _3718;
        _3762 = ((mad(_3693, _3675, mad(_3687, _3745, _3706)) + _3699) / _3757) - _3719;
        _3763 = ((mad(_3694, _3675, mad(_3688, _3745, _3710)) + _3700) / _3757) - _3720;
        _3764 = ((mad(_3692, _3674, mad(_3686, _3641, (_3680 * _3723))) + _3698) / _3739) - _3718;
        _3765 = ((mad(_3693, _3674, mad(_3687, _3641, (_3681 * _3723))) + _3699) / _3739) - _3719;
        _3766 = ((mad(_3694, _3674, mad(_3688, _3641, (_3682 * _3723))) + _3700) / _3739) - _3720;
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
      _3822 = mad(_2724, _3583, mad(_2720, _3582, (_2716 * _3581))) + _2728;
      _3826 = mad(_2725, _3583, mad(_2721, _3582, (_2717 * _3581))) + _2729;
      _3830 = mad(_2726, _3583, mad(_2722, _3582, (_2718 * _3581))) + _2730;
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
      _3858 = mad(_2780, _3583, mad(_2776, _3582, (_2772 * _3581))) + _2784;
      _3862 = mad(_2781, _3583, mad(_2777, _3582, (_2773 * _3581))) + _2785;
      _3866 = mad(_2782, _3583, mad(_2778, _3582, (_2774 * _3581))) + _2786;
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
        _3893 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3900 = (int)(floor((_3886 * _3893) + -0.5f));
        _3901 = (int)(floor((_3887 * _2744) + -0.5f));
        _3904 = (uint)((uint)(_3900)) + (uint)(1);
        _3905 = (uint)((uint)(_3901)) + (uint)(1);
        if (!(((uint)_3900 > (uint)((int)((uint)(_3893)))) || ((uint)_3901 > (uint)((int)((uint)(_2744)))))) {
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
        bool __branch_chain_3919;
        if (_3103) {
          __branch_chain_3919 = true;
        } else {
          _3926 = _moonDirection.y;
          if (_3102 > _3926) {
            __branch_chain_3919 = true;
          } else {
            __branch_chain_3919 = false;
          }
        }
        if (__branch_chain_3919) {
          _3929 = _sunDirection.x;
          _3930 = _sunDirection.z;
          _3935 = _3929;
          _3936 = _3102;
          _3937 = _3930;
        } else {
          _3932 = _moonDirection.x;
          _3933 = _moonDirection.z;
          _3935 = _3932;
          _3936 = _3926;
          _3937 = _3933;
        }
        _3943 = (_3885 - (saturate(-0.0f - dot(float3(_3935, _3936, _3937), float3(_3575, _3576, _3577))) * 0.0001f)) + _3888;
        _3956 = min(((float)((bool)(_3920 > _3943))), min(min(((float)((bool)(_3921 > _3943))), ((float)((bool)(_3922 > _3943)))), ((float)((bool)(_3923 > _3943)))));
      } else {
        _3956 = _3814;
      }
      _3957 = _3003 + _3581;
      _3958 = _3004 + _3582;
      _3959 = _3005 + _3583;
      _3963 = mad(_3018, _3959, mad(_3014, _3958, (_3957 * _3010))) + _3022;
      _3967 = mad(_3019, _3959, mad(_3015, _3958, (_3957 * _3011))) + _3023;
      _3971 = mad(_3020, _3959, mad(_3016, _3958, (_3957 * _3012))) + _3024;
      if (saturate(_3963) == _3963) {
        if ((_3971 >= 0.0001f) && ((_3971 <= 1.0f) && (saturate(_3967) == _3967))) {
          _3986 = frac((_3963 * 1024.0f) + -0.5f);
          _3990 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3963, _3967));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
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
      _4021 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_72)) << 1)) | (int)(_84 & 1)), ((int)((int)((uint)((uint)(_73)) << 1)) | (int)(((uint)((uint)(_84)) >> 1) & 1)), 0));
      _4027 = ((float)((uint)((uint)(((uint)((uint)(_4021.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _4030 = ((float)((uint)((uint)(_4021.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _4034 = ((float)((uint)((uint)(((uint)((uint)(_4021.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _4035 = _4027 * _4027;
      _4036 = _4030 * _4030;
      _4037 = _4034 * _4034;
      bool __defer_4014_4057 = false;
      if (_3103) {
        __defer_4014_4057 = true;
      } else {
        _4055 = _moonDirection.y;
        if (_3102 > _4055) {
          __defer_4014_4057 = true;
        } else {
          _4090 = _precomputedAmbient7.w;
          _4092 = _underwaterLightExtinction;
          if (!(_4092 == 0.0f)) {
            _4095 = _atmosphereSeaBaseline;
            _4097 = _underwaterExtinctionStartDepth;
            _4099 = _underwaterExtinctionEndDepth;
            _4104 = saturate(((_4095 - _2419) - _4097) / (_4099 - _4097));  // [sem: expr_sat]
          } else {
            _4104 = 0.0f;  // [sem: expr_sat]
          }
          _4106 = _underwatertExtinctionScale.x;
          _4111 = _exposure0.x;
          _4113 = _inverseExposureBoostMax;
          _4119 = _moonDirection.x;
          _4120 = _moonDirection.z;
          _4121 = _sunDirection.x;
          _4122 = _sunDirection.z;
          _4128 = ((exp2(((-0.0f - ((_4092 * _4104) * _4106)) / min(_4113, max(1.0f, _4111))) * 1.442695f) * _4090) * (0.5f - (dot(float3(_4121, _3102, _4122), float3(_4119, _4055, _4120)) * 0.5f)));
        }
      }
      if (__defer_4014_4057) {
        _4059 = _precomputedAmbient7.y;
        _4061 = _underwaterLightExtinction;
        if (!(_4061 == 0.0f)) {
          _4064 = _atmosphereSeaBaseline;
          _4066 = _underwaterExtinctionStartDepth;
          _4068 = _underwaterExtinctionEndDepth;
          _4073 = saturate(((_4064 - _2419) - _4066) / (_4068 - _4066));  // [sem: expr_sat]
        } else {
          _4073 = 0.0f;  // [sem: expr_sat]
        }
        _4075 = _underwatertExtinctionScale.x;
        _4080 = _exposure0.x;
        _4082 = _inverseExposureBoostMax;
        _4128 = (exp2(((-0.0f - ((_4061 * _4073) * _4075)) / min(_4082, max(1.0f, _4080))) * 1.442695f) * _4059);
      }
      _4129 = _2418 + _164;
      _4131 = (_3197 + _2419) + _165;
      _4132 = _2421 + _166;
      _4138 = sqrt(((_4132 * _4132) + (_4129 * _4129)) + (_4131 * _4131));
      _4143 = dot(float3((_4129 / _4138), (_4131 / _4138), (_4132 / _4138)), float3(_3567, _3568, _3569));
      _4146 = min(max(((_4138 - _3197) / _3211), 16.0f), _3213);
      _4153 = max(_4146, 0.0f);
      _4159 = (-0.0f - sqrt((_4153 + _3224) * _4153)) / (_4153 + _3197);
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
      _4226 = (_3321 - (max(((_4220 * _4220) + -400000.0f), 0.0f) * 1e-06f)) - _2419;
      _4236 = _4226 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3568 > 0.0f))) - (int)((int)(uint)((int)(_3568 < 0.0f)))))) * 0.5f)) * _3335);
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
      _4269 = (_4267 * _4267) * exp2((_3370 * _3369) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4251 * 5e-05f) + 0.5f), ((_4252 - _4226) / _3335), ((_4253 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4276 = ((1.0f - _4269) * saturate(((_165 - _3335) - _4226) * 0.1f)) + _4269;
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
    _4309 = (_3548 * _2412) * _4306;
    _4310 = (_3548 * _2413) * _4307;
    _4311 = (_3548 * _2414) * _4308;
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
      _4345 = _4344.x;
      _4346 = _4344.y;
      _4347 = _4344.z;
      _4348 = _4344.w;
      _4362 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4363 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4364 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4372 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4342) + (int)(36)))];
      _4373 = _4372.x;
      _4374 = _4372.y;
      _4375 = _4372.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4268 = RenoDXSurfelVoxelJitter(float3(((_4362 + _2339) * _4348) + _4373, ((_4363 + _2340) * _4348) + _4374, ((_4364 + _2341) * _4348) + _4375), float2(_74, _75), _177, _frameNumber.x);
      _4382 = (int)(floor(_rndx_surfel_jitter_4268.x));
      _4383 = (int)(floor(_rndx_surfel_jitter_4268.y));
      _4384 = (int)(floor(_rndx_surfel_jitter_4268.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_4382 >= (int)((int)(_4345 + -63.0f))) && ((int)_4382 < (int)((int)(_4345 + 63.0f)))) && (((int)_4383 >= (int)((int)(_4346 + -31.0f))) && ((int)_4383 < (int)((int)(_4346 + 31.0f))))) && (((int)_4384 >= (int)((int)(_4347 + -63.0f))) && ((int)_4384 < (int)((int)(_4347 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((uint)_4400 > (uint)3)) {
      _4404 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4405 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4406 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4411 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4412 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4413 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4420 = 1.0f / ((float)((uint)((uint)(1) << (_4400 & 31))));
      _4424 = frac(((_4406 * _2341) + _4413) * _4420);
      // [sem: expr_sat]
      _4441 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4404 * _2339) + _4411) * _4420), (((_4405 * _2340) + _4412) * _4420), (((((float)((uint)((uint)((uint)(_4400)) * (uint)(66)))) + 1.0f) + ((select((_4424 < 0.0f), 1.0f, 0.0f) + _4424) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4441 = 1.0f;  // [sem: expr_sat]
    }
    _4443 = _renderParams.w;
    _4444 = _4443 * _4441;
    _4445 = (_999 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4453 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4445, (-0.0f - _203), _1203), select(_4445, _204, _1204), select(_4445, (-0.0f - _205), _1205)), 4.0f);
    _4467 = ((_4444 * select(_4445, 0.03125f, _996)) * _4453.x);
    _4468 = ((_4444 * select(_4445, 0.03125f, _997)) * _4453.y);
    _4469 = ((_4444 * select(_4445, 0.03125f, _998)) * _4453.z);
  } else {
    _4467 = _4329;
    _4468 = _4330;
    _4469 = _4331;
  }
  _4471 = _renderParams2.y;
  _4476 = saturate(1.0f - saturate(_2326));  // [sem: expr_sat]
  _4477 = _renderParams2.w;
  _4480 = (_4476 - (_4477 * _4476)) + _4477;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4484 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_203, _204, _205), 4.0f);
  _4489 = _renderParams.w;
  _4490 = _4489 * _4480;
  _4491 = _4490 * _4484.x;
  _4492 = _4490 * _4484.y;
  _4493 = _4490 * _4484.z;
  _4495 = _exposure3.w;
  _4498 = dot(float3(_4491, _4492, _4493), float3(0.212671f, 0.71516f, 0.072169f));
  _4499 = min((max(0.01f, _4495) * 2048.0f), _4498);
  _4503 = max(1e-09f, _4498);
  _4513 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_72, _73, 0))).x) * 2.0f;
  _4514 = _4513 * (((_4499 * _4491) / _4503) + (_4471 * _4467));
  _4515 = _4513 * (((_4499 * _4492) / _4503) + (_4471 * _4468));
  _4516 = _4513 * (((_4499 * _4493) / _4503) + (_4471 * _4469));
  _4517 = _renderParams.y;
  if (!(_4517 == 0.0f)) {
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
    _4537 = _frameNumber.x;
    _4538 = (float)((uint)((uint)(_4537)));
    _4549 = (frac(((_4538 * 92.0f) + _74) * 0.0078125f) * 128.0f) + -64.34062f;
    _4550 = (frac(((_4538 * 71.0f) + _75) * 0.0078125f) * 128.0f) + -72.46562f;
    _4555 = frac(dot(float3((_4549 * _4549), (_4550 * _4550), (_4550 * _4549)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _4562 = (float)((uint)((uint)(((int)((uint)((uint)(_4537)) * (uint)(91))) & 15)));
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
    _4626 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _4629 = ((frac(frac(dot(float2(_74, _75), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * _4626;
    _4631 = 0;
    while(true) {
      _4633 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4631) + (int)(20)))];
      _4634 = _4633.x;
      _4635 = _4633.y;
      _4636 = _4633.z;
      _4637 = _4633.w;
      _4651 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4652 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4653 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4661 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4631) + (int)(36)))];
      _4662 = _4661.x;
      _4663 = _4661.y;
      _4664 = _4661.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4557 = RenoDXSurfelVoxelJitter(float3(((_4651 + _164) * _4637) + _4662, ((_4652 + _165) * _4637) + _4663, ((_4653 + _166) * _4637) + _4664), float2(_74, _75), _177, _frameNumber.x);
      _4671 = (int)(floor(_rndx_surfel_jitter_4557.x));
      _4672 = (int)(floor(_rndx_surfel_jitter_4557.y));
      _4673 = (int)(floor(_rndx_surfel_jitter_4557.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_4671 >= (int)((int)(_4634 + -63.0f))) && ((int)_4671 < (int)((int)(_4634 + 63.0f)))) && (((int)_4672 >= (int)((int)(_4635 + -31.0f))) && ((int)_4672 < (int)((int)(_4635 + 31.0f))))) && (((int)_4673 >= (int)((int)(_4636 + -63.0f))) && ((int)_4673 < (int)((int)(_4636 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((_4689 == -10000) || ((int)_4689 > (int)4))) {
      _4701 = max(0.05f, (_4626 * 0.05f));
      _4703 = 0;
      _4704 = 1.0f;
      _4705 = 0.0f;
      _4706 = 0.0f;
      _4707 = 0.0f;
      _4708 = 0.05f;
      _4709 = ((_4629 * _4624) + _166);
      _4710 = ((_4629 * _4621) + _165);
      _4711 = ((_4629 * _4617) + _164);
      while(true) {
        _4713 = 0;
        int __loop_exit_4712 = -1;
        while(true) {
          _4715 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4713) + (int)(20)))];
          _4716 = _4715.x;
          _4717 = _4715.y;
          _4718 = _4715.z;
          _4719 = _4715.w;
          _4724 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _4725 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _4726 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _4734 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4713) + (int)(36)))];
          _4735 = _4734.x;
          _4736 = _4734.y;
          _4737 = _4734.z;
          _4738 = ((_4724 + _4711) * _4719) + _4735;
          _4739 = ((_4725 + _4710) * _4719) + _4736;
          _4740 = ((_4726 + _4709) * _4719) + _4737;
          bool __defer_4712_4755 = false;
          if (!((_4740 >= (_4718 + -63.0f)) && ((_4738 >= (_4716 + -63.0f)) && (_4739 >= (_4717 + -31.0f)))) || (((_4740 >= (_4718 + -63.0f)) && ((_4738 >= (_4716 + -63.0f)) && (_4739 >= (_4717 + -31.0f)))) && (!((_4740 < (_4718 + 63.0f)) && ((_4738 < (_4716 + 63.0f)) && (_4739 < (_4717 + 31.0f))))))) {
            __defer_4712_4755 = true;
          } else {
            __loop_exit_4712 = 0;
            break;
          }
          if (__defer_4712_4755) {
            _4756 = (int)(_4713) + (int)(1);
            if ((int)_4756 < (int)8) {
              _4713 = _4756;
              continue;
            } else {
              _5132 = _4707;
              _5133 = _4706;
              _5134 = _4705;
              _5135 = 0.0f;
            }
          }
          break;
        }
        if (__loop_exit_4712 == 0) {
          if ((uint)_4713 > (uint)3) {
            _5127 = _4707;
            _5128 = _4706;
            _5129 = _4705;
            _5130 = 0.0f;
            _5132 = _5127;
            _5133 = _5128;
            _5134 = _5129;
            _5135 = _5130;
          } else {
            _4762 = 0;
            int __loop_exit_4761 = -1;
            while(true) {
              _4764 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4762) + (int)(20)))];
              _4765 = _4764.x;
              _4766 = _4764.y;
              _4767 = _4764.z;
              _4768 = _4764.w;
              _4782 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4783 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4784 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4792 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4762) + (int)(36)))];
              _4793 = _4792.x;
              _4794 = _4792.y;
              _4795 = _4792.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_4688 = RenoDXSurfelVoxelJitterInPlane(float3(((_4782 + _4711) * _4768) + _4793, ((_4783 + _4710) * _4768) + _4794, ((_4784 + _4709) * _4768) + _4795), float2(_74, _75), _177, _frameNumber.x, float3(_4617, _4621, _4624));
              _4802 = (int)(floor(_rndx_surfel_jitter_4688.x));
              _4803 = (int)(floor(_rndx_surfel_jitter_4688.y));
              _4804 = (int)(floor(_rndx_surfel_jitter_4688.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_4802 >= (int)((int)(_4765 + -63.0f))) && ((int)_4802 < (int)((int)(_4765 + 63.0f)))) && (((int)_4803 >= (int)((int)(_4766 + -31.0f))) && ((int)_4803 < (int)((int)(_4766 + 31.0f))))) && (((int)_4804 >= (int)((int)(_4767 + -63.0f))) && ((int)_4804 < (int)((int)(_4767 + 63.0f))))) {
                __loop_exit_4761 = 0;
                break;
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
              __loop_exit_4761 = 1;
              break;
              break;
            }
            if (__loop_exit_4761 == 0) {
              _4825 = (_4802 & 127);
              _4826 = (_4803 & 63);
              _4827 = (_4804 & 127);
              _4828 = _4762;
            }
            if (((uint)_4828 < (uint)6) && ((int)_4828 < (int)6)) {
              _4839 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4825, _4826, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4828)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4827)))), 0)))).x) & 4194303;
              if ((_4839 != 0) && ((uint)((int)(_4839) + (int)(4)) < (uint)3145729)) {
                _4848 = (float)((int)((int)((uint)(1) << (_4828 & 31))));
                if (!((uint)_4828 > (uint)7)) {
                  _4851 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                  _4852 = _4851 * _4848;
                  _4854 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4828)) + (uint)(20)))];
                  _4855 = _4854.x;
                  _4856 = _4854.y;
                  _4857 = _4854.z;
                  _4883 = (((_4855 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4825) + (int)(64))) - (uint)((uint)((int)(_4855))))) & 127)))) * _4852);
                  _4884 = (((_4856 + -31.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4826) + (int)(32))) - (uint)((uint)((int)(_4856))))) & 63)))) * _4852);
                  _4885 = (((_4857 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4827) + (int)(64))) - (uint)((uint)((int)(_4857))))) & 127)))) * _4852);
                } else {
                  _4883 = 0.0f;
                  _4884 = 0.0f;
                  _4885 = 0.0f;
                }
                _4887 = _viewPos.x;
                _4888 = _viewPos.y;
                _4889 = _viewPos.z;
                _4891 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _4892 = _4891 * _4848;
                _4894 = 0.0f;
                _4895 = 0.0f;
                _4896 = 0.0f;
                _4897 = 0.0f;
                _4898 = 0;
                while(true) {
                  _4900 = (int)((int)(_4839) + (int)(-1)) + (int)(_4898);
                  _4903 = __3__37__0__0__g_surfelDataBuffer[_4900]._baseColor;
                  _4905 = __3__37__0__0__g_surfelDataBuffer[_4900]._normal;
                  _4908 = __3__37__0__0__g_surfelDataBuffer[_4900]._radius;
                  if (!(_4903 == 0)) {
                    _4911 = __3__37__0__0__g_surfelDataBuffer[_4900]._radiance.z;
                    _4912 = __3__37__0__0__g_surfelDataBuffer[_4900]._radiance.y;
                    _4913 = __3__37__0__0__g_surfelDataBuffer[_4900]._radiance.x;
                    _4919 = (float)((uint)((uint)(_4903 & 255)));
                    _4920 = (float)((uint)((uint)(((uint)((uint)(_4903)) >> 8) & 255)));
                    _4921 = (float)((uint)((uint)(((uint)((uint)(_4903)) >> 16) & 255)));
                    _4946 = select(((_4919 * 0.003921569f) < 0.04045f), (_4919 * 0.000303527f), exp2(log2((_4919 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4947 = select(((_4920 * 0.003921569f) < 0.04045f), (_4920 * 0.000303527f), exp2(log2((_4920 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4948 = select(((_4921 * 0.003921569f) < 0.04045f), (_4921 * 0.000303527f), exp2(log2((_4921 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4960 = (((float)((uint)((uint)(_4905 & 255)))) * 0.007874016f) + -1.0f;
                    _4961 = (((float)((uint)((uint)(((uint)((uint)(_4905)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _4962 = (((float)((uint)((uint)(((uint)((uint)(_4905)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _4964 = rsqrt(dot(float3(_4960, _4961, _4962), float3(_4960, _4961, _4962)));  // [sem: invLength]
                    _4966 = ((_4905 & 16777215) == 0);
                    _4970 = (_4892 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_4908 & 255))));
                    if (!((((_4913 < 0.0h) || ((_4946 > 1.1f) || (_4946 < 0.0f))) || ((_4912 < 0.0h) || ((_4947 > 1.1f) || (_4947 < 0.0f)))) || ((_4911 < 0.0h) || ((_4948 > 1.1f) || (_4948 < 0.0f))))) {
                      _5007 = -0.0f - _4624;
                      _5010 = -0.0f - _4621;
                      _5013 = -0.0f - _4617;
                      _5041 = ((_4883 - _4711) - _4887) + (((((float)((uint)((uint)((uint)((uint)(_4903)) >> 24)))) * 0.003937008f) + -0.5f) * _4892);
                      _5044 = ((_4884 - _4710) - _4888) + (((((float)((uint)((uint)((uint)((uint)(_4905)) >> 24)))) * 0.003937008f) + -0.5f) * _4892);
                      _5047 = ((_4885 - _4709) - _4889) + (((((float)((uint16_t)((int16_t)((uint16_t)(_4908) >> 8)))) * 0.003937008f) + -0.5f) * _4892);
                      _5048 = dot(float3(_5041, _5044, _5047), float3(_5013, _5010, _5007));
                      _5052 = _5041 - (_5048 * _5013);
                      _5053 = _5044 - (_5048 * _5010);
                      _5054 = _5047 - (_5048 * _5007);
                      _5065 = select(((int)_4828 > (int)5), 1.0f, (((float)((bool)(dot(float3(_5052, _5053, _5054), float3(_5052, _5053, _5054)) < ((_4970 * _4970) * 64.0f)))) * saturate((saturate(dot(float3(_5013, _5010, _5007), float3(select(_4966, _5013, (_4964 * _4960)), select(_4966, _5010, (_4964 * _4961)), select(_4966, _5007, (_4964 * _4962))))) + -0.03125f) * 1.032258f)));
                      _5072 = _4894 - ((min(0.0f, (-0.0f - float(_4913))) * (((_4947 * 0.33951f) + (_4946 * 0.61312f)) + (_4948 * 0.04737f))) * _5065);
                      _5073 = _4895 - ((min(0.0f, (-0.0f - float(_4912))) * (((_4947 * 0.91636f) + (_4946 * 0.0702f)) + (_4948 * 0.01345f))) * _5065);
                      _5074 = _4896 - ((min(0.0f, (-0.0f - float(_4911))) * (((_4947 * 0.10958f) + (_4946 * 0.02062f)) + (_4948 * 0.8698f))) * _5065);
                      _5075 = _5065 + _4897;
                      _5076 = (int)(_4898) + (int)(1);
                      if ((uint)_5076 < (uint)4) {
                        _4894 = _5072;
                        _4895 = _5073;
                        _4896 = _5074;
                        _4897 = _5075;
                        _4898 = _5076;
                        continue;
                      } else {
                        _5079 = _5072;
                        _5080 = _5073;
                        _5081 = _5074;
                        _5082 = _5075;
                      }
                    } else {
                      _5079 = _4894;
                      _5080 = _4895;
                      _5081 = _4896;
                      _5082 = _4897;
                    }
                  } else {
                    _5079 = _4894;
                    _5080 = _4895;
                    _5081 = _4896;
                    _5082 = _4897;
                  }
                  break;
                  break;
                }
                if (_5082 > 0.0f) {
                  _5085 = 1.0f / _5082;
                  _5099 = (-0.0f - min(0.0f, (-0.0f - (_5079 * _5085))));
                  _5100 = (-0.0f - min(0.0f, (-0.0f - (_5080 * _5085))));
                  _5101 = (-0.0f - min(0.0f, (-0.0f - (_5081 * _5085))));
                } else {
                  _5099 = _5079;
                  _5100 = _5080;
                  _5101 = _5081;
                }
              } else {
                _5099 = 0.0f;
                _5100 = 0.0f;
                _5101 = 0.0f;
              }
            } else {
              _5099 = 0.0f;
              _5100 = 0.0f;
              _5101 = 0.0f;
            }
            _5102 = _4704 * 0.31830987f;
            _5106 = (_5099 * _5102) + _4707;
            _5107 = (_5100 * _5102) + _4706;
            _5108 = (_5101 * _5102) + _4705;
            _5111 = exp2(_4701 * -28.8539f) * _4704;
            if (_5111 < 0.050000012f) {
              _5127 = _5106;
              _5128 = _5107;
              _5129 = _5108;
              _5130 = _4708;
              _5132 = _5127;
              _5133 = _5128;
              _5134 = _5129;
              _5135 = _5130;
            } else {
              _5114 = _4708 + _4701;
              _5118 = _4711 + (_4701 * _4617);
              _5119 = _4710 + (_4701 * _4621);
              _5120 = _4709 + (_4701 * _4624);
              _5121 = (int)(_4703) + (int)(1);
              if (((uint)_5121 < (uint)32) && (_5114 < 32.0f)) {
                _4703 = _5121;
                _4704 = _5111;
                _4705 = _5108;
                _4706 = _5107;
                _4707 = _5106;
                _4708 = _5114;
                _4709 = _5120;
                _4710 = _5119;
                _4711 = _5118;
                continue;
              } else {
                _5127 = _5106;
                _5128 = _5107;
                _5129 = _5108;
                _5130 = 0.0f;
                _5132 = _5127;
                _5133 = _5128;
                _5134 = _5129;
                _5135 = _5130;
              }
            }
          }
        }
        break;
      }
    } else {
      _5132 = 0.0f;
      _5133 = 0.0f;
      _5134 = 0.0f;
      _5135 = 0.0f;
    }
    if (_5135 > 0.0f) {
      _5147 = (_5135 * _4617) + _164;
      _5148 = (_5135 * _4621) + _165;
      _5149 = (_5135 * _4624) + _166;
      _5151 = _sunDirection.y;
      _5152 = (_5151 > 0.0f);
      bool __branch_chain_5143;
      if (_5152) {
        __branch_chain_5143 = true;
      } else {
        _5155 = _moonDirection.y;
        if (_5151 > _5155) {
          __branch_chain_5143 = true;
        } else {
          __branch_chain_5143 = false;
        }
      }
      if (__branch_chain_5143) {
        _5158 = _sunDirection.x;
        _5159 = _sunDirection.z;
        _5164 = _5158;
        _5165 = _5151;
        _5166 = _5159;
      } else {
        _5161 = _moonDirection.x;
        _5162 = _moonDirection.z;
        _5164 = _5161;
        _5165 = _5155;
        _5166 = _5162;
      }
      bool __defer_5163_5171 = false;
      if (_5152) {
        __defer_5163_5171 = true;
      } else {
        _5169 = _moonDirection.y;
        if (_5151 > _5169) {
          __defer_5163_5171 = true;
        } else {
          _5207 = _precomputedAmbient7.w;
          _5209 = _underwaterLightExtinction;
          if (!(_5209 == 0.0f)) {
            _5213 = _atmosphereSeaBaseline;
            _5215 = _viewPos.y;
            _5216 = _underwaterExtinctionStartDepth;
            _5219 = _underwaterExtinctionEndDepth;
            _5224 = saturate(((_5213 - _5216) - _5215) / (_5219 - _5216));  // [sem: expr_sat]
          } else {
            _5224 = 0.0f;  // [sem: expr_sat]
          }
          _5226 = _underwatertExtinctionScale.x;
          _5231 = _exposure0.x;
          _5233 = _inverseExposureBoostMax;
          _5239 = _moonDirection.x;
          _5240 = _moonDirection.z;
          _5241 = _sunDirection.x;
          _5242 = _sunDirection.z;
          _5248 = ((exp2(((-0.0f - ((_5209 * _5224) * _5226)) / min(_5233, max(1.0f, _5231))) * 1.442695f) * _5207) * (0.5f - (dot(float3(_5241, _5151, _5242), float3(_5239, _5169, _5240)) * 0.5f)));
        }
      }
      if (__defer_5163_5171) {
        _5173 = _precomputedAmbient7.y;
        _5175 = _underwaterLightExtinction;
        if (!(_5175 == 0.0f)) {
          _5179 = _atmosphereSeaBaseline;
          _5181 = _viewPos.y;
          _5182 = _underwaterExtinctionStartDepth;
          _5185 = _underwaterExtinctionEndDepth;
          _5190 = saturate(((_5179 - _5182) - _5181) / (_5185 - _5182));  // [sem: expr_sat]
        } else {
          _5190 = 0.0f;  // [sem: expr_sat]
        }
        _5192 = _underwatertExtinctionScale.x;
        _5197 = _exposure0.x;
        _5199 = _inverseExposureBoostMax;
        _5248 = (exp2(((-0.0f - ((_5175 * _5190) * _5192)) / min(_5199, max(1.0f, _5197))) * 1.442695f) * _5173);
      }
      _5250 = _earthRadius;
      _5252 = _viewPos.x;
      _5253 = _viewPos.y;
      _5254 = _viewPos.z;
      _5255 = _5252 + _5147;
      _5257 = (_5250 + _5148) + _5253;
      _5258 = _5254 + _5149;
      _5264 = sqrt(((_5255 * _5255) + (_5257 * _5257)) + (_5258 * _5258));
      _5269 = dot(float3((_5255 / _5264), (_5257 / _5264), (_5258 / _5264)), float3(_5164, _5165, _5166));
      _5271 = _atmosphereThickness;
      _5275 = min(max(((_5264 - _5250) / _5271), 16.0f), (_5271 + -16.0f));
      _5283 = max(_5275, 0.0f);
      _5290 = (-0.0f - sqrt((_5283 + (_5250 * 2.0f)) * _5283)) / (_5283 + _5250);
      if (_5269 > _5290) {
        _5313 = ((exp2(log2(saturate((_5269 - _5290) / (1.0f - _5290))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _5313 = ((exp2(log2(saturate((_5290 - _5269) / (_5290 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _5318 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5275 + -16.0f) / (_5271 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5313), 0.0f);
      _5322 = _rayleighScatteringColor;
      _5335 = _mieAerosolDensity;
      _5336 = _mieAerosolAbsorption;
      _5340 = ((_5318.y * 2e-05f) * _5335) * (_5336 + 1.0f);
      _5342 = _ozoneRatio;
      _5358 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5322)) >> 16) & 255)))) * 1.9607843e-07f) + (_5342 * 2.0556001e-06f)) * _5318.x) + _5340) * -1.442695f);
      _5359 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5322)) >> 8) & 255)))) * 1.9607843e-07f) + (_5342 * 4.9788005e-06f)) * _5318.x) + _5340) * -1.442695f);
      _5360 = exp2(((((_5342 * 2.1360002e-07f) + (((float)((uint)((uint)(_5322 & 255)))) * 1.9607843e-07f)) * _5318.x) + _5340) * -1.442695f);
      _5379 = sqrt((_5147 * _5147) + (_5149 * _5149));
      _5381 = _cloudAltitude;
      _5387 = (_5381 - (max(((_5379 * _5379) + -400000.0f), 0.0f) * 1e-06f)) - _5253;
      _5395 = _cloudThickness;
      _5399 = (_5395 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5165 > 0.0f))) - (int)((int)(uint)((int)(_5165 < 0.0f)))))) * 0.5f))) + _5387;
      if (_5148 < _5387) {
        _5402 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5164, _5165, _5166));
        _5408 = select((abs(_5402) < 1e-08f), 1e+08f, ((_5399 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5147, _5148, _5149))) / _5402));
        _5414 = ((_5408 * _5164) + _5147);
        _5415 = _5399;
        _5416 = ((_5408 * _5166) + _5149);
      } else {
        _5414 = _5147;
        _5415 = _5148;
        _5416 = _5149;
      }
      _5427 = _cloudScatteringCoefficient;
      _5428 = _distanceScale;
      _5436 = saturate(abs(_5165) * 4.0f);  // [sem: expr_sat]
      _5438 = (_5436 * _5436) * exp2(((_5428 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5414 * 5e-05f) + 0.5f), ((_5415 - _5387) / _5395), ((_5416 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_5427 / _5428));
      _5445 = ((1.0f - _5438) * saturate(((_5148 - _5395) - _5387) * 0.1f)) + _5438;
      _5446 = _5445 * (((_5359 * 0.33951f) + (_5358 * 0.61312f)) + (_5360 * 0.04737f));
      _5447 = _5445 * (((_5359 * 0.91636f) + (_5358 * 0.0702f)) + (_5360 * 0.01345f));
      _5448 = _5445 * (((_5359 * 0.10958f) + (_5358 * 0.02062f)) + (_5360 * 0.8698f));
      _5465 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _5466 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _5467 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _5471 = (_5252 - _5465) + _5147;
      _5472 = (_5253 - _5466) + _5148;
      _5473 = (_5254 - _5467) + _5149;
      _5475 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _5476 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _5477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _5479 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _5480 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _5481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _5483 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _5484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _5485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _5487 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _5488 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _5489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _5493 = mad(_5483, _5473, mad(_5479, _5472, (_5471 * _5475))) + _5487;
      _5497 = mad(_5484, _5473, mad(_5480, _5472, (_5471 * _5476))) + _5488;
      _5503 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _5504 = 2.0f / _5503;
      _5505 = 1.0f - _5504;
      _5512 = (((!(_5493 <= _5505)) || (!(_5493 >= _5504))) || (!(_5497 <= _5505))) || (!(_5497 >= _5504));
      _5518 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _5519 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _5520 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _5524 = (_5252 - _5518) + _5147;
      _5525 = (_5253 - _5519) + _5148;
      _5526 = (_5254 - _5520) + _5149;
      _5528 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _5529 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _5530 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _5532 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _5533 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _5534 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _5536 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _5537 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _5538 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _5540 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _5541 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _5542 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _5546 = mad(_5536, _5526, mad(_5532, _5525, (_5524 * _5528))) + _5540;
      _5550 = mad(_5537, _5526, mad(_5533, _5525, (_5524 * _5529))) + _5541;
      _5561 = (((!(_5546 <= _5505)) || (!(_5546 >= _5504))) || (!(_5550 <= _5505))) || (!(_5550 >= _5504));
      _5562 = select(_5561, select(_5512, -1, 1), 0);
      _5563 = select(_5561, select(_5512, 0.0f, _5493), _5546);
      _5564 = select(_5561, select(_5512, 0.0f, _5497), _5550);
      _5565 = select(_5561, select(_5512, 0.0f, (mad(_5485, _5473, mad(_5481, _5472, (_5471 * _5477))) + _5489)), (mad(_5538, _5526, mad(_5534, _5525, (_5524 * _5530))) + _5542));
      _5567 = select((_5561 && _5512), 0.0f, 0.001f);
      [branch]
      if (!(_5562 == -1)) {
        _5570 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _5573 = (_5563 * _5570) + -0.5f;
        _5574 = (_5564 * _5503) + -0.5f;
        _5577 = (int)(floor(_5573));
        _5578 = (int)(floor(_5574));
        _5581 = (uint)((uint)(_5577)) + (uint)(1);
        _5582 = (uint)((uint)(_5578)) + (uint)(1);
        if (!(((uint)_5577 > (uint)((int)((uint)(_5570)))) || ((uint)_5578 > (uint)((int)((uint)(_5503)))))) {
          _5597 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5577, _5578, _5562, 0)))).x);
          _5598 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5581, _5578, _5562, 0)))).x);
          _5599 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5577, _5582, _5562, 0)))).x);
          _5600 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5581, _5582, _5562, 0)))).x);
        } else {
          _5597 = 0.0f;
          _5598 = 0.0f;
          _5599 = 0.0f;
          _5600 = 0.0f;
        }
        _5601 = (int)(_5562) << 2;
        _5603 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5601) + (int)(111)))];
        _5604 = _5603.x;
        _5605 = _5603.y;
        _5606 = _5603.z;
        _5607 = _5603.w;
        _5609 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5601) + (int)(112)))];
        _5610 = _5609.x;
        _5611 = _5609.y;
        _5612 = _5609.z;
        _5613 = _5609.w;
        _5615 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5601) + (int)(113)))];
        _5616 = _5615.x;
        _5617 = _5615.y;
        _5618 = _5615.z;
        _5619 = _5615.w;
        _5621 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5601) + (int)(114)))];
        _5622 = _5621.x;
        _5623 = _5621.y;
        _5624 = _5621.z;
        _5625 = _5621.w;
        _5626 = _5604 * _5563;
        _5630 = _5605 * _5563;
        _5634 = _5606 * _5563;
        _5638 = _5607 * _5563;
        _5641 = mad(_5619, _5597, mad(_5613, _5564, _5638)) + _5625;
        _5642 = (mad(_5616, _5597, mad(_5610, _5564, _5626)) + _5622) / _5641;
        _5643 = (mad(_5617, _5597, mad(_5611, _5564, _5630)) + _5623) / _5641;
        _5644 = (mad(_5618, _5597, mad(_5612, _5564, _5634)) + _5624) / _5641;
        _5645 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _5647 = _5563 + (_5645 * 4.0f);
        _5663 = mad(_5619, _5598, mad(_5613, _5564, (_5607 * _5647))) + _5625;
        _5667 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _5669 = _5564 - (_5667 * 2.0f);
        _5681 = mad(_5619, _5599, mad(_5613, _5669, _5638)) + _5625;
        _5685 = ((mad(_5616, _5599, mad(_5610, _5669, _5626)) + _5622) / _5681) - _5642;
        _5686 = ((mad(_5617, _5599, mad(_5611, _5669, _5630)) + _5623) / _5681) - _5643;
        _5687 = ((mad(_5618, _5599, mad(_5612, _5669, _5634)) + _5624) / _5681) - _5644;
        _5688 = ((mad(_5616, _5598, mad(_5610, _5564, (_5604 * _5647))) + _5622) / _5663) - _5642;
        _5689 = ((mad(_5617, _5598, mad(_5611, _5564, (_5605 * _5647))) + _5623) / _5663) - _5643;
        _5690 = ((mad(_5618, _5598, mad(_5612, _5564, (_5606 * _5647))) + _5624) / _5663) - _5644;
        _5693 = (_5687 * _5689) - (_5686 * _5690);
        _5696 = (_5685 * _5690) - (_5687 * _5688);
        _5699 = (_5686 * _5688) - (_5685 * _5689);
        _5701 = rsqrt(dot(float3(_5693, _5696, _5699), float3(_5693, _5696, _5699)));  // [sem: invLength]
        _5705 = frac(_5573);
        _5710 = (saturate(dot(float3(_4617, _4621, _4624), float3((_5693 * _5701), (_5696 * _5701), (_5699 * _5701)))) * 0.002f) + _5565;
        _5723 = saturate(exp2((_5597 - _5710) * 1.442695e+06f));  // [sem: expr_sat]
        _5725 = saturate(exp2((_5599 - _5710) * 1.442695e+06f));  // [sem: expr_sat]
        _5731 = ((saturate(exp2((_5598 - _5710) * 1.442695e+06f)) - _5723) * _5705) + _5723;
        _5738 = _5597;
        _5739 = _5598;
        _5740 = _5599;
        _5741 = _5600;
        // [sem: expr_sat]
        _5742 = saturate((((_5725 - _5731) + ((saturate(exp2((_5600 - _5710) * 1.442695e+06f)) - _5725) * _5705)) * frac(_5574)) + _5731);
      } else {
        _5738 = 0.0f;
        _5739 = 0.0f;
        _5740 = 0.0f;
        _5741 = 0.0f;
        _5742 = 1.0f;  // [sem: expr_sat]
      }
      _5744 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
      _5745 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
      _5746 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
      _5748 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
      _5749 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
      _5750 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
      _5752 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
      _5753 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
      _5754 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
      _5756 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
      _5757 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
      _5758 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
      _5762 = mad(_5752, _5149, mad(_5748, _5148, (_5744 * _5147))) + _5756;
      _5766 = mad(_5753, _5149, mad(_5749, _5148, (_5745 * _5147))) + _5757;
      _5770 = mad(_5754, _5149, mad(_5750, _5148, (_5746 * _5147))) + _5758;
      _5772 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _5773 = 4.0f / _5772;
      _5774 = 1.0f - _5773;
      if (!(((!(_5762 <= _5774)) || (!(_5762 >= _5773))) || (!(_5766 <= _5774)))) {
        _5785 = (_5770 >= -1.0f) && ((_5770 <= 1.0f) && (_5766 >= _5773));
        _5793 = ((int)(uint)(_5785));
        _5794 = select(_5785, 1, _5562);
        _5795 = select(_5785, _5762, _5563);
        _5796 = select(_5785, _5766, _5564);
        _5797 = select(_5785, _5770, _5565);
        _5798 = select(_5785, 1e-05f, _5567);
      } else {
        _5793 = 0;
        _5794 = _5562;
        _5795 = _5563;
        _5796 = _5564;
        _5797 = _5565;
        _5798 = _5567;
      }
      _5800 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
      _5801 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
      _5802 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
      _5804 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
      _5805 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
      _5806 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
      _5808 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
      _5809 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
      _5810 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
      _5812 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
      _5813 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
      _5814 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
      _5818 = mad(_5808, _5149, mad(_5804, _5148, (_5800 * _5147))) + _5812;
      _5822 = mad(_5809, _5149, mad(_5805, _5148, (_5801 * _5147))) + _5813;
      _5826 = mad(_5810, _5149, mad(_5806, _5148, (_5802 * _5147))) + _5814;
      if (!(((!(_5818 <= _5774)) || (!(_5818 >= _5773))) || (!(_5822 <= _5774)))) {
        _5837 = (_5826 >= -1.0f) && ((_5822 >= _5773) && (_5826 <= 1.0f));
        _5845 = select(_5837, 1, _5793);
        _5846 = select(_5837, 0, _5794);
        _5847 = select(_5837, _5818, _5795);
        _5848 = select(_5837, _5822, _5796);
        _5849 = select(_5837, _5826, _5797);
        _5850 = select(_5837, 1e-05f, _5798);
      } else {
        _5845 = _5793;
        _5846 = _5794;
        _5847 = _5795;
        _5848 = _5796;
        _5849 = _5797;
        _5850 = _5798;
      }
      [branch]
      if (!(_5845 == 0)) {
        _5853 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _5860 = (int)(floor((_5847 * _5853) + -0.5f));
        _5861 = (int)(floor((_5848 * _5772) + -0.5f));
        _5864 = (uint)((uint)(_5860)) + (uint)(1);
        _5865 = (uint)((uint)(_5861)) + (uint)(1);
        if (!(((uint)_5860 > (uint)((int)((uint)(_5853)))) || ((uint)_5861 > (uint)((int)((uint)(_5772)))))) {
          _5880 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5860, _5861, _5846, 0)))).x);
          _5881 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5864, _5861, _5846, 0)))).x);
          _5882 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5860, _5865, _5846, 0)))).x);
          _5883 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5864, _5865, _5846, 0)))).x);
        } else {
          _5880 = _5738;
          _5881 = _5739;
          _5882 = _5740;
          _5883 = _5741;
        }
        bool __branch_chain_5879;
        if (_5152) {
          __branch_chain_5879 = true;
        } else {
          _5886 = _moonDirection.y;
          if (_5151 > _5886) {
            __branch_chain_5879 = true;
          } else {
            __branch_chain_5879 = false;
          }
        }
        if (__branch_chain_5879) {
          _5889 = _sunDirection.x;
          _5890 = _sunDirection.z;
          _5895 = _5889;
          _5896 = _5151;
          _5897 = _5890;
        } else {
          _5892 = _moonDirection.x;
          _5893 = _moonDirection.z;
          _5895 = _5892;
          _5896 = _5886;
          _5897 = _5893;
        }
        _5903 = (_5850 - (saturate(-0.0f - dot(float3(_5895, _5896, _5897), float3(_4617, _4621, _4624))) * 0.0001f)) + _5849;
        _5916 = min(((float)((bool)(_5880 > _5903))), min(min(((float)((bool)(_5881 > _5903))), ((float)((bool)(_5882 > _5903)))), ((float)((bool)(_5883 > _5903)))));
      } else {
        _5916 = _5742;
      }
      _5918 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _5919 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _5920 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _5924 = (_5252 - _5918) + _5147;
      _5925 = (_5253 - _5919) + _5148;
      _5926 = (_5254 - _5920) + _5149;
      _5928 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
      _5929 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
      _5930 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
      _5932 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
      _5933 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
      _5934 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
      _5936 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
      _5937 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
      _5938 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
      _5940 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
      _5941 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
      _5942 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
      _5946 = mad(_5936, _5926, mad(_5932, _5925, (_5924 * _5928))) + _5940;
      _5950 = mad(_5937, _5926, mad(_5933, _5925, (_5924 * _5929))) + _5941;
      _5954 = mad(_5938, _5926, mad(_5934, _5925, (_5924 * _5930))) + _5942;
      if (saturate(_5946) == _5946) {
        if ((_5954 >= 0.0001f) && ((_5954 <= 1.0f) && (saturate(_5950) == _5950))) {
          _5969 = frac((_5946 * 1024.0f) + -0.5f);
          _5973 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_5946, _5950));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _5978 = _5954 + -0.005f;
          _5983 = select((_5973.w > _5978), 1.0f, 0.0f);
          _5985 = select((_5973.x > _5978), 1.0f, 0.0f);
          _5992 = ((select((_5973.z > _5978), 1.0f, 0.0f) - _5983) * _5969) + _5983;
          // [sem: expr_sat]
          _5998 = saturate((((((select((_5973.y > _5978), 1.0f, 0.0f) - _5985) * _5969) + _5985) - _5992) * frac((_5950 * 1024.0f) + -0.5f)) + _5992);
        } else {
          _5998 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _5998 = 1.0f;  // [sem: expr_sat]
      }
      _6001 = _5135 * 20.0f;
      _6002 = _6001 * _6001;
      _6011 = (((exp2(_6002 * -0.48089835f) * 3.0f) + exp2(_6002 * -1.442695f)) * 0.25f) * (saturate(min(_5916, _5998)) * _5248);
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _6016 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6011 * _5446) : (_6011 * (((_5446 * 0.61312f) + (_5447 * 0.33951f)) + (_5448 * 0.04737f))));
      _6017 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6011 * _5447) : (_6011 * (((_5446 * 0.0702f) + (_5447 * 0.91636f)) + (_5448 * 0.01345f))));
      _6018 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6011 * _5448) : (_6011 * (((_5446 * 0.02062f) + (_5447 * 0.10958f)) + (_5448 * 0.8698f))));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _6016 = -0.0f;
      _6017 = -0.0f;
      _6018 = -0.0f;
    }
    _6024 = saturate(1.0f - (_169 * 0.001f));  // [sem: expr_sat]
    _6032 = ((_6024 * (_6016 - min(0.0f, (-0.0f - _5132)))) + _4526);
    _6033 = ((_6024 * (_6017 - min(0.0f, (-0.0f - _5133)))) + _4527);
    _6034 = (((_6018 - min(0.0f, (-0.0f - _5134))) * _6024) + _4528);
  } else {
    _6032 = _4526;
    _6033 = _4527;
    _6034 = _4528;
  }
  _6036 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_72, _73)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6036 * _6032)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6036 * _6033)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6036 * _6034)))))))), (half)(half(1.0f - _4480)));
}
