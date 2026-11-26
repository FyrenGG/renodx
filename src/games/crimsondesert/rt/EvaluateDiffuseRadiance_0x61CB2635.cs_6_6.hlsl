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

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t71, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthPrev : register(t72, space36);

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
  float _956;
  float _957;
  float _958;
  float _980;
  float _981;
  float _982;
  float _989;
  float _990;
  float _991;
  float _992;
  float _993;
  float _994;
  float _995;
  float _996;
  int _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  bool _1017;
  float _1180;
  float _1181;
  float _1182;
  float _1183;
  float _1191;
  float _1192;
  float _1193;
  float _1194;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1199;
  int _1200;
  int _1202;
  int _1263;
  int _1264;
  float _1271;
  float _1331;
  float _1332;
  float _1333;
  float _1334;
  int _1340;
  int _1398;
  int _1433;
  float _1434;
  float _1435;
  float _1436;
  float _1437;
  float _1438;
  int _1440;
  float _1659;
  float _1660;
  float _1679;
  float _1680;
  float _1681;
  float _1682;
  float _1683;
  float _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  int _1707;
  int _1770;
  int _1771;
  int _1772;
  int _1773;
  int _1799;
  int _1862;
  int _1863;
  int _1864;
  int _1865;
  int _1871;
  int _1872;
  int _1873;
  int _1874;
  int _1875;
  int _1878;
  int _1879;
  int _1880;
  int _1881;
  int _1884;
  int _1885;
  int _1886;
  int _1887;
  int _1888;
  int _1895;
  int _1916;
  int _1922;
  int _1923;
  int _1924;
  int _1925;
  int _1926;
  float _1985;
  float _1986;
  float _1987;
  float _1988;
  int _1989;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2271;
  float _2272;
  float _2273;
  float _2274;
  float _2275;
  bool _2289;
  float _2312;
  float _2313;
  float _2314;
  float _2315;
  float _2401;
  float _2402;
  float _2403;
  float _2547;
  float _2548;
  float _2549;
  float _2550;
  half _2551;
  half _2552;
  half _2553;
  half _2554;
  float _2692;
  float _2693;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2699;
  half _2700;
  half _2701;
  half _2702;
  half _2703;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  int _2758;
  int _2759;
  float _2806;
  float _2807;
  float _2808;
  float _2809;
  int _2810;
  int _2811;
  float _2841;
  float _2842;
  float _2843;
  float _2844;
  float _2963;
  float _2964;
  float _2965;
  float _2984;
  float _2985;
  float _2986;
  float _2987;
  float _3069;
  float _3104;
  float _3105;
  float _3106;
  float _3128;
  float _3160;
  float _3184;
  float _3242;
  float _3343;
  float _3344;
  float _3345;
  half _3406;
  half _3407;
  half _3408;
  float _3409;
  float _3459;
  float _3460;
  float _3461;
  float _3565;
  float _3566;
  float _3567;
  float _3568;
  float _3706;
  float _3707;
  float _3708;
  float _3709;
  float _3710;
  float _3741;
  float _3742;
  float _3743;
  float _3744;
  int _3745;
  int _3746;
  float _3777;
  float _3778;
  float _3779;
  float _3780;
  int _3781;
  int _3782;
  float _3812;
  float _3813;
  float _3814;
  float _3815;
  float _3827;
  float _3828;
  float _3829;
  float _3848;
  float _3907;
  float _3966;
  float _3997;
  float _4020;
  float _4074;
  float _4143;
  float _4144;
  float _4145;
  float _4198;
  float _4199;
  float _4200;
  float _4220;
  float _4221;
  float _4222;
  float _4223;
  int _4234;
  int _4292;
  float _4333;
  float _4359;
  float _4360;
  float _4361;
  float _4418;
  float _4419;
  float _4420;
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
  float _246;
  float _247;
  float _248;
  float _249;
  float _263;
  float _264;
  float _265;
  float4 _273;
  float _274;
  float _275;
  float _276;
  int _283;
  int _284;
  int _285;
  int _298;
  float _303;
  float _307;
  float _308;
  float _309;
  float _310;
  float _314;
  float _318;
  float _319;
  float _320;
  float4 _324;
  float _325;
  float _326;
  float _327;
  float _328;
  float _342;
  float _343;
  float _344;
  float4 _352;
  float _353;
  float _354;
  float _355;
  int _362;
  int _363;
  int _364;
  int _377;
  float4 _390;
  float _391;
  float _392;
  float _393;
  float _394;
  float _408;
  float _409;
  float _410;
  float4 _418;
  float _419;
  float _420;
  float _421;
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
  float _484;
  float _485;
  float _486;
  float _487;
  float _501;
  float _502;
  float _503;
  float4 _511;
  float _512;
  float _513;
  float _514;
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
  float _632;
  float _633;
  float _634;
  float _660;
  float _661;
  float _662;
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
  float _849;
  float _850;
  float _851;
  float _856;
  float _857;
  float _858;
  float _863;
  float _867;
  float _882;
  float _892;
  bool _896;
  float _906;
  float _907;
  float _908;
  float _909;
  int _910;
  float _919;
  float _938;
  float _939;
  float _940;
  float _941;
  float _943;
  float _946;
  float _947;
  float _951;
  float _972;
  float _984;
  bool _1004;
  float _1006;
  float _1013;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1030;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1047;
  float _1048;
  float _1049;
  float _1050;
  float _1066;
  float _1067;
  float _1068;
  float _1069;
  float _1072;
  float _1073;
  float _1087;
  float _1088;
  uint2 _1098;
  float _1105;
  float _1117;
  float _1118;
  float _1119;
  float4 _1132;
  float _1157;
  float _1158;
  float _1159;
  float _1161;
  float _1162;
  float _1163;
  float _1164;
  float _1170;
  float _1172;
  float _1177;
  float _1184;
  float _1185;
  float4 _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1222;
  float _1223;
  float _1224;
  float4 _1232;
  float _1233;
  float _1234;
  float _1235;
  int _1242;
  int _1243;
  int _1244;
  int _1257;
  float _1273;
  float _1277;
  float _1279;
  float _1280;
  float _1293;
  float _1294;
  float _1295;
  float _1299;
  float _1300;
  float _1301;
  float _1305;
  float _1306;
  float _1307;
  float _1317;
  float _1338;
  float4 _1342;
  float _1343;
  float _1344;
  float _1345;
  float _1346;
  float _1360;
  float _1361;
  float _1362;
  float4 _1370;
  float _1371;
  float _1372;
  float _1373;
  int _1380;
  int _1381;
  int _1382;
  int _1395;
  float _1403;
  float _1408;
  float _1409;
  float _1410;
  bool _1414;
  bool _1415;
  bool _1416;
  float _1417;
  float _1418;
  float _1419;
  bool _1420;
  bool _1421;
  bool _1422;
  float _1427;
  float _1428;
  float _1429;
  float4 _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1451;
  float _1452;
  float _1453;
  float4 _1461;
  float _1462;
  float _1463;
  float _1464;
  float _1465;
  float _1466;
  float _1467;
  int _1483;
  float _1490;
  float _1491;
  float _1492;
  float _1493;
  float _1502;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  int _1511;
  int _1512;
  int _1513;
  uint4 _1520;
  float _1537;
  float _1560;
  float _1561;
  float _1562;
  float _1593;
  float _1595;
  float _1602;
  float _1614;
  float _1619;
  float _1620;
  float _1636;
  float _1639;
  float _1642;
  float _1665;
  float _1666;
  float _1670;
  float _1671;
  float _1672;
  int _1673;
  int _1691;
  float _1694;
  float _1698;
  float _1699;
  float _1700;
  float4 _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1727;
  float _1728;
  float _1729;
  float4 _1737;
  float _1738;
  float _1739;
  float _1740;
  int _1747;
  int _1748;
  int _1749;
  int _1762;
  int _1785;
  bool _1789;
  int _1790;
  int _1791;
  int _1792;
  int _1793;
  float _1794;
  float4 _1801;
  float _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1819;
  float _1820;
  float _1821;
  float4 _1829;
  float _1830;
  float _1831;
  float _1832;
  int _1839;
  int _1840;
  int _1841;
  int _1854;
  int _1890;
  int _1896;
  int _1897;
  int _1898;
  int _1910;
  int _1917;
  int _1927;
  uint _1932;
  int _1938;
  uint _1945;
  float _1947;
  float4 _1949;
  float _1950;
  float _1951;
  float _1952;
  float _1978;
  float _1979;
  float _1980;
  int _1991;
  int _1994;
  int _1996;
  int16_t _1999;
  half _2002;
  half _2003;
  half _2004;
  float _2010;
  float _2011;
  float _2012;
  float _2037;
  float _2038;
  float _2039;
  float _2051;
  float _2052;
  float _2053;
  float _2055;
  bool _2057;
  float _2061;
  float _2077;
  float _2078;
  float _2079;
  float _2101;
  float _2104;
  float _2107;
  float _2116;
  float _2117;
  float _2118;
  float _2138;
  float _2141;
  float _2144;
  float _2145;
  float _2149;
  float _2150;
  float _2151;
  float _2163;
  float _2164;
  float _2165;
  float _2170;
  float _2171;
  float _2172;
  float _2177;
  float _2181;
  float _2196;
  float _2206;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  int _2217;
  float _2226;
  float _2251;
  float _2261;
  float _2262;
  float _2263;
  float _2265;
  float _2266;
  float _2278;
  bool _2279;
  float _2293;
  float _2294;
  float _2297;
  float _2318;
  float _2322;
  float _2324;
  float _2328;
  float _2329;
  float _2330;
  float _2334;
  float _2335;
  float _2336;
  float _2338;
  float _2339;
  float _2340;
  float _2342;
  float _2343;
  float _2344;
  float _2346;
  float _2347;
  float _2348;
  float _2360;
  float _2365;
  float _2366;
  float _2375;
  float _2376;
  float _2377;
  float _2378;
  float _2388;
  half4 _2393;
  float _2407;
  float _2408;
  float _2409;
  float _2410;
  float _2411;
  float _2412;
  float _2413;
  float _2415;
  float _2416;
  float _2417;
  float _2418;
  float _2419;
  float _2420;
  float _2422;
  float _2423;
  float _2424;
  float _2426;
  float _2427;
  float _2428;
  float _2430;
  float _2431;
  float _2432;
  float _2434;
  float _2435;
  float _2436;
  float _2440;
  float _2444;
  float _2450;
  float _2451;
  float _2452;
  bool _2459;
  float _2465;
  float _2466;
  float _2467;
  float _2468;
  float _2469;
  float _2470;
  float _2472;
  float _2473;
  float _2474;
  float _2476;
  float _2477;
  float _2478;
  float _2480;
  float _2481;
  float _2482;
  float _2484;
  float _2485;
  float _2486;
  float _2490;
  float _2494;
  bool _2505;
  float _2506;
  float _2507;
  float _2508;
  int _2509;
  float _2512;
  float _2515;
  float _2516;
  int _2519;
  int _2520;
  uint _2523;
  uint _2524;
  half4 _2541;
  int _2555;
  float4 _2557;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  float4 _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float4 _2569;
  float _2570;
  float _2571;
  float _2572;
  float _2573;
  float4 _2575;
  float _2576;
  float _2577;
  float _2578;
  float _2579;
  float _2580;
  float _2584;
  float _2588;
  float _2592;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2601;
  float _2617;
  float _2621;
  float _2623;
  float _2635;
  float _2639;
  float _2640;
  float _2641;
  float _2642;
  float _2643;
  float _2644;
  float _2647;
  float _2650;
  float _2653;
  float _2655;
  float _2656;
  float _2657;
  float _2658;
  float _2659;
  float _2664;
  float _2677;
  float _2679;
  float _2685;
  float _2705;
  float _2706;
  float _2707;
  float _2709;
  float _2710;
  float _2711;
  float _2713;
  float _2714;
  float _2715;
  float _2717;
  float _2718;
  float _2719;
  float _2723;
  float _2727;
  float _2731;
  float _2733;
  float _2734;
  float _2735;
  bool _2746;
  float _2761;
  float _2762;
  float _2763;
  float _2765;
  float _2766;
  float _2767;
  float _2769;
  float _2770;
  float _2771;
  float _2773;
  float _2774;
  float _2775;
  float _2779;
  float _2783;
  float _2787;
  bool _2798;
  float _2814;
  int _2821;
  int _2822;
  uint _2825;
  uint _2826;
  uint _2845;
  float4 _2847;
  float _2848;
  float _2849;
  float _2850;
  float _2851;
  float4 _2853;
  float _2854;
  float _2855;
  float _2856;
  float _2857;
  float4 _2859;
  float _2860;
  float _2861;
  float _2862;
  float _2863;
  float4 _2865;
  float _2866;
  float _2867;
  float _2868;
  float _2869;
  float _2870;
  float _2874;
  float _2878;
  float _2882;
  float _2885;
  float _2886;
  float _2887;
  float _2888;
  float _2889;
  float _2891;
  float _2907;
  float _2911;
  float _2913;
  float _2925;
  float _2929;
  float _2930;
  float _2931;
  float _2932;
  float _2933;
  float _2934;
  float _2937;
  float _2940;
  float _2943;
  float _2945;
  float _2950;
  float _2954;
  float _2957;
  float _2958;
  float _2960;
  float _2961;
  float _2971;
  float _2989;
  float _2990;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  float _2999;
  float _3000;
  float _3001;
  float _3003;
  float _3004;
  float _3005;
  float _3007;
  float _3008;
  float _3009;
  float _3011;
  float _3012;
  float _3013;
  float _3017;
  float _3021;
  float _3025;
  float _3040;
  float4 _3044;
  float _3049;
  float _3054;
  float _3056;
  float _3063;
  half _3071;
  half _3072;
  half _3073;
  half _3087;
  half _3088;
  half _3089;
  float _3091;
  bool _3092;
  float _3095;
  float _3098;
  float _3099;
  float _3101;
  float _3102;
  float _3109;
  float _3113;
  float _3115;
  float _3119;
  float _3120;
  float _3123;
  float _3130;
  float _3135;
  float _3137;
  float _3145;
  float _3147;
  float _3151;
  float _3152;
  float _3155;
  float _3162;
  float _3167;
  float _3169;
  float _3175;
  float _3176;
  float _3177;
  float _3178;
  float _3186;
  float _3187;
  float _3193;
  float _3198;
  float _3200;
  float _3202;
  float _3204;
  float _3206;
  float _3212;
  float _3213;
  float _3219;
  float2 _3247;
  int _3251;
  float _3264;
  float _3265;
  float _3266;
  float _3267;
  float _3269;
  float _3271;
  float _3275;
  float _3278;
  float _3281;
  float _3287;
  float _3288;
  float _3289;
  float _3308;
  float _3310;
  float _3316;
  float _3324;
  float _3328;
  float _3331;
  float _3337;
  float _3356;
  float _3357;
  float _3358;
  float _3359;
  float _3365;
  float _3367;
  float _3374;
  float _3375;
  float _3376;
  float _3377;
  float _3393;
  bool _3395;
  float _3419;
  float _3421;
  float _3423;
  float _3425;
  float _3427;
  float _3430;
  float _3431;
  float _3435;
  float _3436;
  float _3437;
  float _3438;
  float _3440;
  float _3450;
  float _3453;
  float _3454;
  float _3456;
  float _3457;
  float _3466;
  float _3467;
  float _3468;
  float _3469;
  float _3473;
  float _3474;
  float _3475;
  float _3479;
  float _3480;
  float _3481;
  float _3485;
  float _3489;
  bool _3500;
  float _3508;
  float _3509;
  float _3510;
  float _3514;
  float _3518;
  bool _3529;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  int _3535;
  float _3538;
  float _3541;
  float _3542;
  int _3545;
  int _3546;
  uint _3549;
  uint _3550;
  int _3569;
  float4 _3571;
  float _3572;
  float _3573;
  float _3574;
  float _3575;
  float4 _3577;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float4 _3583;
  float _3584;
  float _3585;
  float _3586;
  float _3587;
  float4 _3589;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  float _3594;
  float _3598;
  float _3602;
  float _3606;
  float _3609;
  float _3610;
  float _3611;
  float _3612;
  float _3613;
  float _3615;
  float _3631;
  float _3635;
  float _3637;
  float _3649;
  float _3653;
  float _3654;
  float _3655;
  float _3656;
  float _3657;
  float _3658;
  float _3661;
  float _3664;
  float _3667;
  float _3669;
  float _3673;
  float _3678;
  float _3691;
  float _3693;
  float _3699;
  float _3714;
  float _3718;
  float _3722;
  bool _3733;
  float _3750;
  float _3754;
  float _3758;
  bool _3769;
  float _3785;
  int _3792;
  int _3793;
  uint _3796;
  uint _3797;
  float _3818;
  float _3821;
  float _3822;
  float _3824;
  float _3825;
  float _3835;
  float _3849;
  float _3850;
  float _3851;
  float _3855;
  float _3859;
  float _3863;
  float _3878;
  float4 _3882;
  float _3887;
  float _3892;
  float _3894;
  float _3901;
  uint4 _3913;
  float _3919;
  float _3922;
  float _3926;
  float _3927;
  float _3928;
  float _3929;
  float _3947;
  float _3951;
  float _3953;
  float _3956;
  float _3958;
  float _3960;
  float _3968;
  float _3972;
  float _3974;
  float _3982;
  float _3984;
  float _3987;
  float _3989;
  float _3991;
  float _3999;
  float _4003;
  float _4005;
  float _4011;
  float _4012;
  float _4013;
  float _4014;
  float _4021;
  float _4023;
  float _4024;
  float _4030;
  float _4035;
  float _4038;
  float _4045;
  float _4051;
  float2 _4077;
  float _4081;
  float _4091;
  float _4092;
  float _4093;
  float _4112;
  float _4118;
  float _4128;
  float _4131;
  float _4137;
  float _4159;
  float _4161;
  float _4168;
  float _4169;
  float _4170;
  float _4171;
  float _4187;
  float _4201;
  float _4202;
  float _4203;
  float _4207;
  float _4208;
  float _4209;
  float4 _4236;
  float _4237;
  float _4238;
  float _4239;
  float _4240;
  float _4254;
  float _4255;
  float _4256;
  float4 _4264;
  float _4265;
  float _4266;
  float _4267;
  int _4274;
  int _4275;
  int _4276;
  int _4289;
  float _4296;
  float _4297;
  float _4298;
  float _4303;
  float _4304;
  float _4305;
  float _4312;
  float _4316;
  float _4335;
  float _4336;
  bool _4337;
  float4 _4345;
  float _4363;
  float _4368;
  float _4369;
  float _4372;
  float4 _4376;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4387;
  float _4390;
  float _4391;
  float _4395;
  float _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4413;
  float _4422;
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
  _104 = ((uint)((uint)(_97.y)) >> 24) & 127;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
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
  _173 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_84)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_104 > (uint)11) || !(or(((uint)_104 < (uint)21), (_104 == 107)))) {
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
  if (and((_203 > 0.0f), (_203 < 10000.0f))) {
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
      _246 = _245.x;
      _247 = _245.y;
      _248 = _245.z;
      _249 = _245.w;
      _263 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _264 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _265 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_243) + (int)(36)))];
      _274 = _273.x;
      _275 = _273.y;
      _276 = _273.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_287 = RenoDXSurfelVoxelJitter(float3(((_263 + _239) * _249) + _274, ((_264 + _240) * _249) + _275, ((_265 + _241) * _249) + _276), float2(_74, _75), _173, _frameNumber.x);
      _283 = (int)(floor(_rndx_surfel_jitter_287.x));
      _284 = (int)(floor(_rndx_surfel_jitter_287.y));
      _285 = (int)(floor(_rndx_surfel_jitter_287.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_283 >= (int)((int)(_246 + -63.0f))), ((int)_283 < (int)((int)(_246 + 63.0f)))), and(((int)_284 >= (int)((int)(_247 + -31.0f))), ((int)_284 < (int)((int)(_247 + 31.0f))))), and(((int)_285 >= (int)((int)(_248 + -63.0f))), ((int)_285 < (int)((int)(_248 + 63.0f)))))) {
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
      break;
      break;
    }
    _303 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _307 = ((float)((int)((int)((uint)(1) << (_301 & 31))))) * _303;
    _308 = -0.0f - _199;
    _309 = -0.0f - _200;
    _310 = -0.0f - _201;
    _314 = min(_203, _307);
    _318 = (_314 * select(_202, _308, _228)) + _239;
    _319 = (_314 * select(_202, _309, _229)) + _240;
    _320 = (_314 * select(_202, _310, _230)) + _241;
    _322 = 0;
    while(true) {
      _324 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_322) + (int)(20)))];
      _325 = _324.x;
      _326 = _324.y;
      _327 = _324.z;
      _328 = _324.w;
      _342 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _343 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _344 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _352 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_322) + (int)(36)))];
      _353 = _352.x;
      _354 = _352.y;
      _355 = _352.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_366 = RenoDXSurfelVoxelJitter(float3(((_342 + _318) * _328) + _353, ((_343 + _319) * _328) + _354, ((_344 + _320) * _328) + _355), float2(_74, _75), _173, _frameNumber.x);
      _362 = (int)(floor(_rndx_surfel_jitter_366.x));
      _363 = (int)(floor(_rndx_surfel_jitter_366.y));
      _364 = (int)(floor(_rndx_surfel_jitter_366.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_362 >= (int)((int)(_325 + -63.0f))), ((int)_362 < (int)((int)(_325 + 63.0f)))), and(((int)_363 >= (int)((int)(_326 + -31.0f))), ((int)_363 < (int)((int)(_326 + 31.0f))))), and(((int)_364 >= (int)((int)(_327 + -63.0f))), ((int)_364 < (int)((int)(_327 + 63.0f)))))) {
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
      break;
      break;
    }
    if (and((_380 != -10000), ((int)_380 < (int)4))) {
      if ((int)_380 < (int)6) {
        _388 = 0;
        int __loop_exit_387 = -1;
        while(true) {
          _390 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_388) + (int)(20)))];
          _391 = _390.x;
          _392 = _390.y;
          _393 = _390.z;
          _394 = _390.w;
          _408 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _409 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _410 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _418 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_388) + (int)(36)))];
          _419 = _418.x;
          _420 = _418.y;
          _421 = _418.z;
          // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
          // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
          // before rounding to a grid cell. This preserves its depth along the lookup direction.
          float3 _rndx_surfel_jitter_432 = RenoDXSurfelVoxelJitterInPlane(float3(((_408 + _318) * _394) + _419, ((_409 + _319) * _394) + _420, ((_410 + _320) * _394) + _421), float2(_74, _75), _173, _frameNumber.x, float3(select(_202, _308, _228), select(_202, _309, _229), select(_202, _310, _230)));
          _428 = (int)(floor(_rndx_surfel_jitter_432.x));
          _429 = (int)(floor(_rndx_surfel_jitter_432.y));
          _430 = (int)(floor(_rndx_surfel_jitter_432.z));
          // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
          if (and(and(and(((int)_428 >= (int)((int)(_391 + -63.0f))), ((int)_428 < (int)((int)(_391 + 63.0f)))), and(((int)_429 >= (int)((int)(_392 + -31.0f))), ((int)_429 < (int)((int)(_392 + 31.0f))))), and(((int)_430 >= (int)((int)(_393 + -63.0f))), ((int)_430 < (int)((int)(_393 + 63.0f)))))) {
            __loop_exit_387 = 0;
            break;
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
          __loop_exit_387 = 1;
          break;
          break;
        }
        if (__loop_exit_387 == 0) {
          _451 = (_428 & 127);
          _452 = (_429 & 63);
          _453 = (_430 & 127);
          _454 = _388;
        }
        if (!((uint)_454 > (uint)5)) {
          _466 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_451, _452, ((int)((uint)((uint)((int)((int)((uint)((uint)(_454)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_453)))), 0)))).x) & 4194303;
          _470 = and((_466 != 0), ((uint)((int)(_466) + (int)(4)) < (uint)3145729));
          _471 = select(_470, _451, -10000);
          _472 = select(_470, _452, -10000);
          _473 = select(_470, _453, -10000);
          _474 = select(_470, _454, -10000);
          _476 = (_303 * 0.5f) * ((float)((int)((int)((uint)(1) << (_454 & 31)))));
          _481 = 0;
          int __loop_exit_480 = -1;
          while(true) {
            _483 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_481) + (int)(20)))];
            _484 = _483.x;
            _485 = _483.y;
            _486 = _483.z;
            _487 = _483.w;
            _501 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _502 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _503 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _511 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_481) + (int)(36)))];
            _512 = _511.x;
            _513 = _511.y;
            _514 = _511.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_525 = RenoDXSurfelVoxelJitterInPlane(float3((((_318 - _476) + _501) * _487) + _512, (((_319 - _476) + _502) * _487) + _513, (((_320 - _476) + _503) * _487) + _514), float2(_74, _75), _173, _frameNumber.x, float3(select(_202, _308, _228), select(_202, _309, _229), select(_202, _310, _230)));
            _521 = (int)(floor(_rndx_surfel_jitter_525.x));
            _522 = (int)(floor(_rndx_surfel_jitter_525.y));
            _523 = (int)(floor(_rndx_surfel_jitter_525.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_521 >= (int)((int)(_484 + -63.0f))), ((int)_521 < (int)((int)(_484 + 63.0f)))), and(((int)_522 >= (int)((int)(_485 + -31.0f))), ((int)_522 < (int)((int)(_485 + 31.0f))))), and(((int)_523 >= (int)((int)(_486 + -63.0f))), ((int)_523 < (int)((int)(_486 + 63.0f)))))) {
              __loop_exit_480 = 0;
              break;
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
            __loop_exit_480 = 1;
            break;
            break;
          }
          if (__loop_exit_480 == 0) {
            _544 = (_521 & 127);
            _545 = (_522 & 63);
            _546 = (_523 & 127);
            _547 = _481;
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
                    if (or(((uint)_579 > (uint)63), ((uint)((int)(_578) | (int)(_580)) > (uint)127))) {
                      _598 = 0;
                      __branch_chain_576 = true;
                    } else {
                      _592 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_578, _579, ((int)((uint)((uint)(_580)) + (uint)((uint)((int)((int)((uint)((uint)(_547)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                      if (!and((_592 != 0), ((uint)((int)(_592) + (int)(4)) < (uint)3145729))) {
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
                      if (and(((int)_599 < (int)2), (_598 == 0))) {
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
                    break;
                    break;
                  }
                  _609 = (int)(_566) + (int)(1);
                  if (and(((int)_609 < (int)2), (_608 == 0))) {
                    _566 = _609;
                    _567 = _607;
                    _568 = _606;
                    _569 = _605;
                    _570 = _604;
                    continue;
                  }
                  break;
                  break;
                }
                _572 = (int)(_553) + (int)(1);
                if (and(((int)_572 < (int)2), (_608 == 0))) {
                  _553 = _572;
                  _554 = _607;
                  _555 = _606;
                  _556 = _605;
                  _557 = _604;
                  continue;
                }
                _560 = _607;
                _561 = _606;
                _562 = _605;
                _563 = _604;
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
              if (and((_620 != 0), ((uint)((int)(_620) + (int)(4)) < (uint)3145729))) {
                _627 = (uint)(1) << (_560 & 31);
                _629 = ((float)((int)(_627))) * _303;
                _631 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_560)) + (uint)(20)))];
                _632 = _631.x;
                _633 = _631.y;
                _634 = _631.z;
                _660 = _viewPos.x;
                _661 = _viewPos.y;
                _662 = _viewPos.z;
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
                    _762 = (((((float)((uint)((uint)((uint)((uint)(_679)) >> 24)))) * 0.003937008f) + -0.5f) * _629) + ((((_632 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_563)) + (uint)(64)) - (uint)((uint)((int)(_632))))) & 127)))) * _629) - _660);
                    _763 = (((((float)((uint)((uint)((uint)((uint)(_681)) >> 24)))) * 0.003937008f) + -0.5f) * _629) + ((((_633 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_562)) + (uint)(32)) - (uint)((uint)((int)(_633))))) & 63)))) * _629) - _661);
                    _764 = (((((float)((uint16_t)((int16_t)((uint16_t)(_684) >> 8)))) * 0.003937008f) + -0.5f) * _629) + ((((_634 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_561)) + (uint)(64)) - (uint)((uint)((int)(_634))))) & 127)))) * _629) - _662);
                    if (!or(or(or((_689 < 0.0h), or((_722 > 1.1f), (_722 < 0.0f))), or((_688 < 0.0h), or((_723 > 1.1f), (_723 < 0.0f)))), or((_687 < 0.0h), or((_724 > 1.1f), (_724 < 0.0f))))) {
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
                      _849 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                      _850 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                      _851 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                      _856 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                      _857 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                      _858 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                      _863 = 1.0f / ((float)((uint)((uint)(_627))));
                      _867 = frac(((_851 * _764) + _858) * _863);
                      _882 = _exposure3.w;
                      _892 = select(((int)_560 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_308, _309, _310), float3(select(_742, _308, (_740 * _736)), select(_742, _309, (_740 * _737)), select(_742, _310, (_740 * _738))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_835, _836, _837), float3(_835, _836, _837)) < ((_746 * _746) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_849 * _762) + _856) * _863), (((_850 * _763) + _857) * _863), (((((float)((uint)((uint)(_614)))) + 1.0f) + ((select((_867 < 0.0f), 1.0f, 0.0f) + _867) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_629 * 0.25f) * (saturate((dot(float3(_798, _799, _800), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _882) + 1.0f)))))));
                      _896 = or((!(_209.w > 0.0f)), ((_679 & 16777215) == 16777215));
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
                  break;
                  break;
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
        } else {
          _933 = 0.0f;
          _934 = 0.0f;
          _935 = 0.0f;
        }
        _938 = saturate((_203 * 2.0f) / _307);  // [sem: expr_sat]
        _939 = _938 * _933;
        _940 = _938 * _934;
        _941 = _938 * _935;
        _943 = _exposure3.w;
        _946 = dot(float3(_939, _940, _941), float3(0.212671f, 0.71516f, 0.072169f));
        _947 = min((max(0.0005f, _943) * 512.0f), _946);
        _951 = max(1e-09f, _946);
        _956 = ((_947 * _939) / _951);
        _957 = ((_947 * _940) / _951);
        _958 = ((_947 * _941) / _951);
      } else {
        _956 = 0.0f;
        _957 = 0.0f;
        _958 = 0.0f;
      }
      if (saturate(_215.w) == 0.0f) {
        _972 = (exp2((saturate(saturate(_209.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_203 * _203) * 0.1f) + 1.0f));
        _980 = ((_972 * _209.x) + _956);
        _981 = ((_972 * _209.y) + _957);
        _982 = ((_972 * _209.z) + _958);
      } else {
        _980 = _956;
        _981 = _957;
        _982 = _958;
      }
      _984 = _renderParams2.y;
      _989 = _231;
      _990 = _232;
      _991 = _233;
      _992 = _215.w;
      _993 = _209.x;
      _994 = _209.y;
      _995 = _209.z;
      _996 = _209.w;
      _997 = _235;
      _998 = (_984 * _980);
      _999 = (_984 * _981);
      _1000 = (_984 * _982);
      _1001 = 1.0f;
      _1002 = _203;
    } else {
      _989 = _231;
      _990 = _232;
      _991 = _233;
      _992 = _215.w;
      _993 = _209.x;
      _994 = _209.y;
      _995 = _209.z;
      _996 = _209.w;
      _997 = _235;
      _998 = 0.0f;
      _999 = 0.0f;
      _1000 = 0.0f;
      _1001 = 1.0f;
      _1002 = _203;
    }
  } else {
    _989 = 0.0f;
    _990 = 0.0f;
    _991 = 0.0f;
    _992 = 0.0f;
    _993 = 0.0f;
    _994 = 0.0f;
    _995 = 0.0f;
    _996 = 0.0f;
    _997 = 0;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
    _1002 = 0.0f;
  }
  _1004 = (_1002 > 0.0f);
  _1006 = _lightingParams.z;
  if (and((_169 > (_1006 * 0.875f)), (!_1004))) {
    _1013 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1017 = (_169 < (_1013 * 11585.126f));
  } else {
    _1017 = false;
  }
  _1025 = _diffViewPosAccurate.x;
  _1026 = _diffViewPosAccurate.y;
  _1027 = _diffViewPosAccurate.z;
  _1028 = ((_1002 * _199) + _164) + _1025;
  _1029 = ((_1002 * _200) + _165) + _1026;
  _1030 = ((_1002 * _201) + _166) + _1027;
  _1032 = _viewProjRelativePrev[0].x;
  _1033 = _viewProjRelativePrev[1].x;
  _1034 = _viewProjRelativePrev[2].x;
  _1035 = _viewProjRelativePrev[3].x;
  _1037 = _viewProjRelativePrev[0].y;
  _1038 = _viewProjRelativePrev[1].y;
  _1039 = _viewProjRelativePrev[2].y;
  _1040 = _viewProjRelativePrev[3].y;
  _1042 = _viewProjRelativePrev[0].z;
  _1043 = _viewProjRelativePrev[1].z;
  _1044 = _viewProjRelativePrev[2].z;
  _1045 = _viewProjRelativePrev[3].z;
  _1047 = _viewProjRelativePrev[0].w;
  _1048 = _viewProjRelativePrev[1].w;
  _1049 = _viewProjRelativePrev[2].w;
  _1050 = _viewProjRelativePrev[3].w;
  _1066 = mad(_1045, _1030, mad(_1040, _1029, (_1035 * _1028))) + _1050;
  _1067 = (mad(_1042, _1030, mad(_1037, _1029, (_1032 * _1028))) + _1047) / _1066;
  _1068 = (mad(_1043, _1030, mad(_1038, _1029, (_1033 * _1028))) + _1048) / _1066;
  _1069 = (mad(_1044, _1030, mad(_1039, _1029, (_1034 * _1028))) + _1049) / _1066;
  _1072 = (_1067 * 0.5f) + 0.5f;
  _1073 = 0.5f - (_1068 * 0.5f);
  bool __defer_1016_1086 = false;
  if (_202) {
    if (_1004) {
      __defer_1016_1086 = true;
    } else {
      _1191 = _1002;
      _1192 = _989;
      _1193 = _990;
      _1194 = _991;
      _1195 = _992;
      _1196 = 0.0f;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0;
    }
  } else {
    if (and(_1004, and((_1069 > 0.0f), and(and((_1072 >= 0.0f), (_1072 <= 1.0f)), and((_1073 >= 0.0f), (_1073 <= 1.0f)))))) {
      __defer_1016_1086 = true;
    } else {
      _1191 = _1002;
      _1192 = _989;
      _1193 = _990;
      _1194 = _991;
      _1195 = _992;
      _1196 = 0.0f;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0;
    }
  }
  if (__defer_1016_1086) {
    _1087 = _bufferSizeAndInvSize.x;
    _1088 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_normalDepthPrev_load]
    _1098 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1067 * 0.25f) + 0.25f) * _1087)), ((int)((0.25f - (_1068 * 0.25f)) * _1088)), 0));
    _1105 = _168 / max(1e-07f, (((float)((uint)((uint)(_1098.y & 16777215)))) * 5.960465e-08f));
    if (and((_1069 > 0.0f), and(and((_1072 >= 0.0f), (_1072 <= 1.0f)), and((_1073 >= 0.0f), (_1073 <= 1.0f))))) {
      _1117 = _viewDir.x;
      _1118 = _viewDir.y;
      _1119 = _viewDir.z;
      if (and(((_1105 - dot(float3(_1117, _1118, _1119), float3(_1025, _1026, _1027))) > 0.0f), (abs(_1105 - _1066) < max(0.5f, (_1066 * 0.05f))))) {
        _1132 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1072, _1073), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1132.w >= 0.0f))) {
          _1157 = min(1.0f, ((((float)((uint)((uint)(_1098.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1098.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1098.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1161 = rsqrt(dot(float3(_1157, _1158, _1159), float3(_1157, _1158, _1159)));  // [sem: invLength]
          _1162 = _1161 * _1157;
          _1163 = _1161 * _1158;
          _1164 = _1161 * _1159;
          _1170 = select((dot(float3((-0.0f - _199), (-0.0f - _200), (-0.0f - _201)), float3(_1162, _1163, _1164)) > 0.2f), 1.0f, 0.0f);
          _1172 = saturate(_169 * 0.01f);  // [sem: expr_sat]
          _1177 = _renderParams2.x;
          if (_202) {
            _1180 = _1162;
            _1181 = _1163;
            _1182 = _1164;
            _1183 = 0.8f;
          } else {
            _1180 = _989;
            _1181 = _990;
            _1182 = _991;
            _1183 = _992;
          }
          _1184 = _1177 * _1177;
          _1185 = ((_1170 - (_1170 * _1172)) + _1172) * _1184;
          _1191 = ((_1002 * 0.9999f) * _1177);
          _1192 = _1180;
          _1193 = _1181;
          _1194 = _1182;
          _1195 = _1183;
          _1196 = (_1185 * min(10000.0f, _1132.x));
          _1197 = (_1185 * min(10000.0f, _1132.y));
          _1198 = (_1185 * min(10000.0f, _1132.z));
          _1199 = _1184;
          _1200 = 1;
        } else {
          _1191 = _1002;
          _1192 = _989;
          _1193 = _990;
          _1194 = _991;
          _1195 = _992;
          _1196 = 0.0f;
          _1197 = 0.0f;
          _1198 = 0.0f;
          _1199 = 0.0f;
          _1200 = 0;
        }
      } else {
        _1191 = _1002;
        _1192 = _989;
        _1193 = _990;
        _1194 = _991;
        _1195 = _992;
        _1196 = 0.0f;
        _1197 = 0.0f;
        _1198 = 0.0f;
        _1199 = 0.0f;
        _1200 = 0;
      }
    } else {
      _1191 = _1002;
      _1192 = _989;
      _1193 = _990;
      _1194 = _991;
      _1195 = _992;
      _1196 = 0.0f;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0;
    }
  }
  _1202 = 0;
  int __loop_exit_1201 = -1;
  while(true) {
    _1204 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1202) + (int)(20)))];
    _1205 = _1204.x;
    _1206 = _1204.y;
    _1207 = _1204.z;
    _1208 = _1204.w;
    _1222 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1223 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1224 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1232 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1202) + (int)(36)))];
    _1233 = _1232.x;
    _1234 = _1232.y;
    _1235 = _1232.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1250 = RenoDXSurfelVoxelJitter(float3(((_1222 + _164) * _1208) + _1233, ((_1223 + _165) * _1208) + _1234, ((_1224 + _166) * _1208) + _1235), float2(_74, _75), _173, _frameNumber.x);
    _1242 = (int)(floor(_rndx_surfel_jitter_1250.x));
    _1243 = (int)(floor(_rndx_surfel_jitter_1250.y));
    _1244 = (int)(floor(_rndx_surfel_jitter_1250.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (and(and(and(((int)_1242 >= (int)((int)(_1205 + -63.0f))), ((int)_1242 < (int)((int)(_1205 + 63.0f)))), and(((int)_1243 >= (int)((int)(_1206 + -31.0f))), ((int)_1243 < (int)((int)(_1206 + 31.0f))))), and(((int)_1244 >= (int)((int)(_1207 + -63.0f))), ((int)_1244 < (int)((int)(_1207 + 63.0f)))))) {
      __loop_exit_1201 = 0;
      break;
    } else {
      _1257 = (int)(_1202) + (int)(1);
      if ((uint)_1257 < (uint)8) {
        _1202 = _1257;
        continue;
      } else {
        _1263 = -10000;
        _1264 = -10000;
      }
    }
    __loop_exit_1201 = 1;
    break;
    break;
  }
  if (__loop_exit_1201 == 0) {
    _1263 = (_1242 & 127);
    _1264 = _1202;
  }
  if (!(_1263 == -10000)) {
    _1271 = ((float)((int)((int)((uint)(1) << (_1264 & 31)))));
  } else {
    _1271 = 1.0f;
  }
  _1273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1277 = select(_190, (((frac(frac(dot(float2(((_173 * 32.665f) + _74), ((_173 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1271) * _1273), 0.0f);
  if (_1017) {
    _1279 = _1006 * 1.3434899f;
    _1280 = -0.0f - _1279;
    if (and(and((_166 > _1280), (_166 < _1279)), and(and((_164 > _1280), (_164 < _1279)), and((_165 > _1280), (_165 < _1279))))) {
      _1293 = 1.0f / _199;
      _1294 = 1.0f / _200;
      _1295 = 1.0f / _201;
      _1299 = _1293 * (_1280 - _164);
      _1300 = _1294 * (_1280 - _165);
      _1301 = _1295 * (_1280 - _166);
      _1305 = _1293 * (_1279 - _164);
      _1306 = _1294 * (_1279 - _165);
      _1307 = _1295 * (_1279 - _166);
      _1317 = min(min(max(_1299, _1305), max(_1300, _1306)), max(_1301, _1307));
      if (and((_1317 > 0.0f), and((_1317 >= 0.0f), (max(max(min(_1299, _1305), min(_1300, _1306)), min(_1301, _1307)) <= _1317)))) {
        _1331 = _1317;
        _1332 = ((_1317 * _199) + _164);
        _1333 = ((_1317 * _200) + _165);
        _1334 = ((_1317 * _201) + _166);
      } else {
        _1331 = 0.0f;
        _1332 = _164;
        _1333 = _165;
        _1334 = _166;
      }
    } else {
      _1331 = 0.0f;
      _1332 = _164;
      _1333 = _165;
      _1334 = _166;
    }
    _1338 = select(and((_1191 > 0.0f), (_1199 >= 1.0f)), _1191, 256.0f);
    _1340 = 0;
    while(true) {
      _1342 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1340) + (int)(20)))];
      _1343 = _1342.x;
      _1344 = _1342.y;
      _1345 = _1342.z;
      _1346 = _1342.w;
      _1360 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1361 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1362 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1370 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1340) + (int)(36)))];
      _1371 = _1370.x;
      _1372 = _1370.y;
      _1373 = _1370.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1388 = RenoDXSurfelVoxelJitter(float3(((_1360 + _1332) * _1346) + _1371, ((_1361 + _1333) * _1346) + _1372, ((_1362 + _1334) * _1346) + _1373), float2(_74, _75), _173, _frameNumber.x);
      _1380 = (int)(floor(_rndx_surfel_jitter_1388.x));
      _1381 = (int)(floor(_rndx_surfel_jitter_1388.y));
      _1382 = (int)(floor(_rndx_surfel_jitter_1388.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_1380 >= (int)((int)(_1343 + -63.0f))), ((int)_1380 < (int)((int)(_1343 + 63.0f)))), and(((int)_1381 >= (int)((int)(_1344 + -31.0f))), ((int)_1381 < (int)((int)(_1344 + 31.0f))))), and(((int)_1382 >= (int)((int)(_1345 + -63.0f))), ((int)_1382 < (int)((int)(_1345 + 63.0f)))))) {
        _1395 = (int)(_1340) + (int)(1);
        if ((uint)_1395 < (uint)8) {
          _1340 = _1395;
          continue;
        } else {
          _1398 = -10000;
        }
      } else {
        _1398 = _1340;
      }
      break;
      break;
    }
    if (!or((_1398 == -10000), ((int)_1398 > (int)4))) {
      _1403 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
      _1408 = _1332 + (_1277 * _199);
      _1409 = _1333 + (_1277 * _200);
      _1410 = _1334 + (_1277 * _201);
      _1414 = (_199 == 0.0f);
      _1415 = (_200 == 0.0f);
      _1416 = (_201 == 0.0f);
      _1417 = select(_1414, 0.0f, (1.0f / _199));
      _1418 = select(_1415, 0.0f, (1.0f / _200));
      _1419 = select(_1416, 0.0f, (1.0f / _201));
      _1420 = (_199 > 0.0f);
      _1421 = (_200 > 0.0f);
      _1422 = (_201 > 0.0f);
      _1427 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1428 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1429 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1338 > 0.0f) {
        _1433 = 0;
        _1434 = 0.0f;
        _1435 = 0.0f;
        _1436 = _1410;
        _1437 = _1409;
        _1438 = _1408;
        int __loop_exit_1432 = -1;
        [loop]
        do {
          _1440 = 0;
          int __loop_exit_1439 = -1;
          while(true) {
            _1442 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1440) + (int)(20)))];
            _1443 = _1442.x;
            _1444 = _1442.y;
            _1445 = _1442.z;
            _1446 = _1442.w;
            _1451 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1452 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1453 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1461 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1440) + (int)(36)))];
            _1462 = _1461.x;
            _1463 = _1461.y;
            _1464 = _1461.z;
            _1465 = ((_1451 + _1438) * _1446) + _1462;
            _1466 = ((_1452 + _1437) * _1446) + _1463;
            _1467 = ((_1453 + _1436) * _1446) + _1464;
            bool __defer_1439_1482 = false;
            if (!(and((_1467 >= (_1445 + -63.0f)), and((_1465 >= (_1443 + -63.0f)), (_1466 >= (_1444 + -31.0f))))) || ((and((_1467 >= (_1445 + -63.0f)), and((_1465 >= (_1443 + -63.0f)), (_1466 >= (_1444 + -31.0f))))) && (!(and((_1467 < (_1445 + 63.0f)), and((_1465 < (_1443 + 63.0f)), (_1466 < (_1444 + 31.0f)))))))) {
              __defer_1439_1482 = true;
            } else {
              __loop_exit_1439 = 0;
              break;
            }
            if (__defer_1439_1482) {
              _1483 = (int)(_1440) + (int)(1);
              if ((int)_1483 < (int)8) {
                _1440 = _1483;
                continue;
              } else {
                _1685 = _1435;
                _1686 = _1436;
                _1687 = _1437;
                _1688 = _1438;
                _1689 = _1434;
                _1690 = -10000.0f;
              }
            }
            break;
          }
          if (__loop_exit_1439 == 0) {
            if (_1440 == -10000) {
              _1679 = _1435;
              _1680 = _1436;
              _1681 = _1437;
              _1682 = _1438;
              _1683 = _1434;
              _1685 = _1679;
              _1686 = _1680;
              _1687 = _1681;
              _1688 = _1682;
              _1689 = _1683;
              _1690 = -10000.0f;
            } else {
              _1490 = (float)((int)((int)((uint)(1) << (_1440 & 31))));
              _1491 = _1490 * _1273;
              _1492 = 1.0f / _1490;
              _1493 = _1403 * 0.0078125f;
              _1502 = _1492 * ((_1438 * _1493) + _1427);
              _1503 = _1492 * (((_1403 * 0.015625f) * _1437) + _1428);
              _1504 = _1492 * ((_1436 * _1493) + _1429);
              _1505 = _1502 * 64.0f;
              _1506 = _1503 * 32.0f;
              _1507 = _1504 * 64.0f;
              _1511 = (int)(floor(_1505));
              _1512 = (int)(floor(_1506));
              _1513 = (int)(floor(_1507));
              // [sem: _3__36__0__0__g_axisAlignedDistance_load]
              _1520 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1511 & 63), (_1512 & 31), ((int)(_1513 & 63) | (int)((int)(_1440) << 6)), 0));
              _1537 = saturate(((float)((uint)((uint)((uint)((uint)(_1520.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
              _1560 = _1505 - ((float)((int)(_1511)));
              _1561 = _1506 - ((float)((int)(_1512)));
              _1562 = _1507 - ((float)((int)(_1513)));
              _1593 = max(((_1491 * 0.5f) * min(min(select(_1414, 999999.0f, ((select(_1420, 1.0f, 0.0f) - frac(_1502 * 256.0f)) * _1417)), select(_1415, 999999.0f, ((select(_1421, 1.0f, 0.0f) - frac(_1503 * 128.0f)) * _1418))), select(_1416, 999999.0f, ((select(_1422, 1.0f, 0.0f) - frac(_1504 * 256.0f)) * _1419)))), ((_1491 * 2.0f) * min(min(select(_1414, 999999.0f, (select(_1420, ((0.01f - _1560) + ((float)((uint)((uint)(((uint)((uint)(_1520.x)) >> 4) & 15))))), ((0.99f - _1560) - ((float)((uint)((uint)(_1520.x & 15)))))) * _1417)), select(_1415, 999999.0f, (select(_1421, ((0.01f - _1561) + ((float)((uint)((uint)(((uint)((uint)(_1520.y)) >> 4) & 15))))), ((0.99f - _1561) - ((float)((uint)((uint)(_1520.y & 15)))))) * _1418))), select(_1416, 999999.0f, (select(_1422, ((0.01f - _1562) + ((float)((uint)((uint)(((uint)((uint)(_1520.z)) >> 4) & 15))))), ((0.99f - _1562) - ((float)((uint)((uint)(_1520.z & 15)))))) * _1419)))));
              _1595 = (float)((bool)(_1537 > 0.0f));
              if (or(((uint)_1433 < (uint)16), (_1435 < min(32.0f, (_1491 * 32.0f))))) {
                _1602 = frac(_1504);
                // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                _1614 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1502, _1503, (((((float)((uint)((uint)((uint)(_1440)) * (uint)(130)))) + 1.0f) + ((select((_1602 < 0.0f), 1.0f, 0.0f) + _1602) * 128.0f)) * 0.00096153846f)), 0.0f);
                _1619 = _1435 * 0.01f;
                _1620 = 1.0f / _1491;
                _1636 = _1614.x / (((max(((_1491 * 0.53033f) * saturate((_1435 * 0.5f) + 0.5f)), _1619) - _1619) * saturate(((max(1.0f, (_1620 * 0.5f)) * _1620) * min(_1435, max(0.0f, (_1338 - _1435)))) + -1.0f)) + _1619);
                _1639 = saturate(1.0f - (_1636 * _1636));  // [sem: expr_sat]
                _1642 = saturate((_1639 * _1595) + _1434);  // [sem: expr_sat]
                if (!or(((int)_1440 > (int)2), (_1614.x > _1491))) {
                  _1659 = _1642;  // [sem: expr_sat]
                  _1660 = min(_1593, (select((_1639 > 0.0f), 0.125f, 1.0f) * _1614.x));
                } else {
                  _1659 = _1642;  // [sem: expr_sat]
                  _1660 = _1593;
                }
              } else {
                if (!((_1520.w & 1) == 0)) {
                  _1659 = saturate((_1595 * 0.5f) + _1434);  // [sem: expr_sat]
                  _1660 = _1593;
                } else {
                  _1659 = _1434;  // [sem: expr_sat]
                  _1660 = _1593;
                }
              }
              if (!(_1659 >= 0.5f)) {
                _1665 = max(_1660, (_1273 * 0.05f));
                _1666 = _1665 + _1435;
                _1670 = (_1665 * _199) + _1438;
                _1671 = (_1665 * _200) + _1437;
                _1672 = (_1665 * _201) + _1436;
                _1673 = (int)(_1433) + (int)(1);
                if (and(((uint)_1673 < (uint)192), (_1666 < _1338))) {
                  _1433 = _1673;
                  _1434 = _1659;
                  _1435 = _1666;
                  _1436 = _1672;
                  _1437 = _1671;
                  _1438 = _1670;
                  continue;
                } else {
                  _1679 = _1666;
                  _1680 = _1672;
                  _1681 = _1671;
                  _1682 = _1670;
                  _1683 = _1659;
                  _1685 = _1679;
                  _1686 = _1680;
                  _1687 = _1681;
                  _1688 = _1682;
                  _1689 = _1683;
                  _1690 = -10000.0f;
                }
              } else {
                __loop_exit_1432 = 0;
                break;
              }
            }
          }
          break;
        } while (true);
        if (__loop_exit_1432 == 0) {
          _1685 = _1435;
          _1686 = _1436;
          _1687 = _1437;
          _1688 = _1438;
          _1689 = _1537;
          _1690 = ((float)((int)(_1440)));
        }
      } else {
        _1685 = 0.0f;
        _1686 = _1410;
        _1687 = _1409;
        _1688 = _1408;
        _1689 = 0.0f;
        _1690 = -10000.0f;
      }
      _1691 = (int)(_1690);
      if ((uint)_1691 < (uint)8) {
        _1694 = _1273 * 0.5f;
        _1698 = _1688 - (_1694 * _199);
        _1699 = _1687 - (_1694 * _200);
        _1700 = _1686 - (_1694 * _201);
        if ((int)_1691 < (int)6) {
          _1707 = 0;
          int __loop_exit_1706 = -1;
          while(true) {
            _1709 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1707) + (int)(20)))];
            _1710 = _1709.x;
            _1711 = _1709.y;
            _1712 = _1709.z;
            _1713 = _1709.w;
            _1727 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1728 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1729 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1737 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1707) + (int)(36)))];
            _1738 = _1737.x;
            _1739 = _1737.y;
            _1740 = _1737.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1755 = RenoDXSurfelVoxelJitterInPlane(float3(((_1727 + _1698) * _1713) + _1738, ((_1728 + _1699) * _1713) + _1739, ((_1729 + _1700) * _1713) + _1740), float2(_74, _75), _173, _frameNumber.x, float3(_199, _200, _201));
            _1747 = (int)(floor(_rndx_surfel_jitter_1755.x));
            _1748 = (int)(floor(_rndx_surfel_jitter_1755.y));
            _1749 = (int)(floor(_rndx_surfel_jitter_1755.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_1747 >= (int)((int)(_1710 + -63.0f))), ((int)_1747 < (int)((int)(_1710 + 63.0f)))), and(((int)_1748 >= (int)((int)(_1711 + -31.0f))), ((int)_1748 < (int)((int)(_1711 + 31.0f))))), and(((int)_1749 >= (int)((int)(_1712 + -63.0f))), ((int)_1749 < (int)((int)(_1712 + 63.0f)))))) {
              __loop_exit_1706 = 0;
              break;
            } else {
              _1762 = (int)(_1707) + (int)(1);
              if ((uint)_1762 < (uint)8) {
                _1707 = _1762;
                continue;
              } else {
                _1770 = -10000;
                _1771 = -10000;
                _1772 = -10000;
                _1773 = -10000;
              }
            }
            __loop_exit_1706 = 1;
            break;
            break;
          }
          if (__loop_exit_1706 == 0) {
            _1770 = (_1747 & 127);
            _1771 = (_1748 & 63);
            _1772 = (_1749 & 127);
            _1773 = _1707;
          }
          if (!((uint)_1773 > (uint)5)) {
            _1785 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1770, _1771, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1773)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1772)))), 0)))).x) & 4194303;
            _1789 = and((_1785 != 0), ((uint)((int)(_1785) + (int)(4)) < (uint)3145729));
            _1790 = select(_1789, _1770, -10000);
            _1791 = select(_1789, _1771, -10000);
            _1792 = select(_1789, _1772, -10000);
            _1793 = select(_1789, _1773, -10000);
            _1794 = _1694 * ((float)((int)((int)((uint)(1) << (_1773 & 31)))));
            _1799 = 0;
            int __loop_exit_1798 = -1;
            while(true) {
              _1801 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1799) + (int)(20)))];
              _1802 = _1801.x;
              _1803 = _1801.y;
              _1804 = _1801.z;
              _1805 = _1801.w;
              _1819 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1829 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1799) + (int)(36)))];
              _1830 = _1829.x;
              _1831 = _1829.y;
              _1832 = _1829.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1847 = RenoDXSurfelVoxelJitterInPlane(float3((((_1698 - _1794) + _1819) * _1805) + _1830, (((_1699 - _1794) + _1820) * _1805) + _1831, (((_1700 - _1794) + _1821) * _1805) + _1832), float2(_74, _75), _173, _frameNumber.x, float3(_199, _200, _201));
              _1839 = (int)(floor(_rndx_surfel_jitter_1847.x));
              _1840 = (int)(floor(_rndx_surfel_jitter_1847.y));
              _1841 = (int)(floor(_rndx_surfel_jitter_1847.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_1839 >= (int)((int)(_1802 + -63.0f))), ((int)_1839 < (int)((int)(_1802 + 63.0f)))), and(((int)_1840 >= (int)((int)(_1803 + -31.0f))), ((int)_1840 < (int)((int)(_1803 + 31.0f))))), and(((int)_1841 >= (int)((int)(_1804 + -63.0f))), ((int)_1841 < (int)((int)(_1804 + 63.0f)))))) {
                __loop_exit_1798 = 0;
                break;
              } else {
                _1854 = (int)(_1799) + (int)(1);
                if ((uint)_1854 < (uint)8) {
                  _1799 = _1854;
                  continue;
                } else {
                  _1862 = -10000;
                  _1863 = -10000;
                  _1864 = -10000;
                  _1865 = -10000;
                }
              }
              __loop_exit_1798 = 1;
              break;
              break;
            }
            if (__loop_exit_1798 == 0) {
              _1862 = (_1839 & 127);
              _1863 = (_1840 & 63);
              _1864 = (_1841 & 127);
              _1865 = _1799;
            }
            if (!((uint)_1865 > (uint)5)) {
              if (_1785 == 0) {
                _1871 = 0;
                _1872 = _1793;
                _1873 = _1792;
                _1874 = _1791;
                _1875 = _1790;
                while(true) {
                  _1884 = 0;
                  _1885 = _1872;
                  _1886 = _1873;
                  _1887 = _1874;
                  _1888 = _1875;
                  while(true) {
                    _1895 = 0;
                    while(true) {
                      _1896 = (int)(_1895) + (int)(_1862);
                      _1897 = (int)(_1884) + (int)(_1863);
                      _1898 = (int)(_1871) + (int)(_1864);
                      bool __branch_chain_1894;
                      if (or(((uint)_1897 > (uint)63), ((uint)((int)(_1896) | (int)(_1898)) > (uint)127))) {
                        _1916 = 0;
                        __branch_chain_1894 = true;
                      } else {
                        _1910 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1896, _1897, ((int)((uint)((uint)(_1898)) + (uint)((uint)((int)((int)((uint)((uint)(_1865)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                        if (!and((_1910 != 0), ((uint)((int)(_1910) + (int)(4)) < (uint)3145729))) {
                          _1916 = _1910;
                          __branch_chain_1894 = true;
                        } else {
                          _1922 = _1896;
                          _1923 = _1897;
                          _1924 = _1898;
                          _1925 = _1865;
                          _1926 = _1910;
                          __branch_chain_1894 = false;
                        }
                      }
                      if (__branch_chain_1894) {
                        _1917 = (int)(_1895) + (int)(1);
                        if (and(((int)_1917 < (int)2), (_1916 == 0))) {
                          _1895 = _1917;
                          continue;
                        } else {
                          _1922 = _1888;
                          _1923 = _1887;
                          _1924 = _1886;
                          _1925 = _1885;
                          _1926 = _1916;
                        }
                      }
                      break;
                      break;
                    }
                    _1927 = (int)(_1884) + (int)(1);
                    if (and(((int)_1927 < (int)2), (_1926 == 0))) {
                      _1884 = _1927;
                      _1885 = _1925;
                      _1886 = _1924;
                      _1887 = _1923;
                      _1888 = _1922;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1890 = (int)(_1871) + (int)(1);
                  if (and(((int)_1890 < (int)2), (_1926 == 0))) {
                    _1871 = _1890;
                    _1872 = _1925;
                    _1873 = _1924;
                    _1874 = _1923;
                    _1875 = _1922;
                    continue;
                  }
                  _1878 = _1925;
                  _1879 = _1924;
                  _1880 = _1923;
                  _1881 = _1922;
                  break;
                }
              } else {
                _1878 = _1793;
                _1879 = _1792;
                _1880 = _1791;
                _1881 = _1790;
              }
              if ((uint)_1878 < (uint)6) {
                _1932 = (uint)((uint)(_1878)) * (uint)(130);
                _1938 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1881, _1880, ((int)((uint)((uint)((int)(_1932) | (int)(1))) + (uint)((uint)(_1879)))), 0)))).x) & 4194303;
                if (and((_1938 != 0), ((uint)((int)(_1938) + (int)(4)) < (uint)3145729))) {
                  _1945 = (uint)(1) << (_1878 & 31);
                  _1947 = ((float)((int)(_1945))) * _1273;
                  _1949 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1878)) + (uint)(20)))];
                  _1950 = _1949.x;
                  _1951 = _1949.y;
                  _1952 = _1949.z;
                  _1978 = _viewPos.x;
                  _1979 = _viewPos.y;
                  _1980 = _viewPos.z;
                  _1985 = 0.0f;
                  _1986 = 0.0f;
                  _1987 = 0.0f;
                  _1988 = 0.0f;
                  _1989 = 0;
                  while(true) {
                    _1991 = (int)((int)(_1938) + (int)(-1)) + (int)(_1989);
                    _1994 = __3__37__0__0__g_surfelDataBuffer[_1991]._baseColor;
                    _1996 = __3__37__0__0__g_surfelDataBuffer[_1991]._normal;
                    _1999 = __3__37__0__0__g_surfelDataBuffer[_1991]._radius;
                    if (!(_1994 == 0)) {
                      _2002 = __3__37__0__0__g_surfelDataBuffer[_1991]._radiance.z;
                      _2003 = __3__37__0__0__g_surfelDataBuffer[_1991]._radiance.y;
                      _2004 = __3__37__0__0__g_surfelDataBuffer[_1991]._radiance.x;
                      _2010 = (float)((uint)((uint)(_1994 & 255)));
                      _2011 = (float)((uint)((uint)(((uint)((uint)(_1994)) >> 8) & 255)));
                      _2012 = (float)((uint)((uint)(((uint)((uint)(_1994)) >> 16) & 255)));
                      _2037 = select(((_2010 * 0.003921569f) < 0.04045f), (_2010 * 0.000303527f), exp2(log2((_2010 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2038 = select(((_2011 * 0.003921569f) < 0.04045f), (_2011 * 0.000303527f), exp2(log2((_2011 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2039 = select(((_2012 * 0.003921569f) < 0.04045f), (_2012 * 0.000303527f), exp2(log2((_2012 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2051 = (((float)((uint)((uint)(_1996 & 255)))) * 0.007874016f) + -1.0f;
                      _2052 = (((float)((uint)((uint)(((uint)((uint)(_1996)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                      _2053 = (((float)((uint)((uint)(((uint)((uint)(_1996)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                      _2055 = rsqrt(dot(float3(_2051, _2052, _2053), float3(_2051, _2052, _2053)));  // [sem: invLength]
                      _2057 = ((_1996 & 16777215) == 0);
                      _2061 = (_1947 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_1999 & 255))));
                      _2077 = (((((float)((uint)((uint)((uint)((uint)(_1994)) >> 24)))) * 0.003937008f) + -0.5f) * _1947) + ((((_1950 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1881)) + (uint)(64)) - (uint)((uint)((int)(_1950))))) & 127)))) * _1947) - _1978);
                      _2078 = (((((float)((uint)((uint)((uint)((uint)(_1996)) >> 24)))) * 0.003937008f) + -0.5f) * _1947) + ((((_1951 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1880)) + (uint)(32)) - (uint)((uint)((int)(_1951))))) & 63)))) * _1947) - _1979);
                      _2079 = (((((float)((uint16_t)((int16_t)((uint16_t)(_1999) >> 8)))) * 0.003937008f) + -0.5f) * _1947) + ((((_1952 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1879)) + (uint)(64)) - (uint)((uint)((int)(_1952))))) & 127)))) * _1947) - _1980);
                      if (!or(or(or((_2004 < 0.0h), or((_2037 > 1.1f), (_2037 < 0.0f))), or((_2003 < 0.0h), or((_2038 > 1.1f), (_2038 < 0.0f)))), or((_2002 < 0.0h), or((_2039 > 1.1f), (_2039 < 0.0f))))) {
                        _2101 = -0.0f - _201;
                        _2104 = -0.0f - _200;
                        _2107 = -0.0f - _199;
                        _2116 = -0.0f - min(0.0f, (-0.0f - float(_2004)));
                        _2117 = -0.0f - min(0.0f, (-0.0f - float(_2003)));
                        _2118 = -0.0f - min(0.0f, (-0.0f - float(_2002)));
                        _2138 = ((-0.0f - _1332) - (_1685 * _199)) + _2077;
                        _2141 = ((-0.0f - _1333) - (_1685 * _200)) + _2078;
                        _2144 = ((-0.0f - _1334) - (_1685 * _201)) + _2079;
                        _2145 = dot(float3(_2138, _2141, _2144), float3(_2107, _2104, _2101));
                        _2149 = _2138 - (_2145 * _2107);
                        _2150 = _2141 - (_2145 * _2104);
                        _2151 = _2144 - (_2145 * _2101);
                        _2163 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2164 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2165 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2170 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2171 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2172 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2177 = 1.0f / ((float)((uint)((uint)(_1945))));
                        _2181 = frac(((_2165 * _2079) + _2172) * _2177);
                        _2196 = _exposure3.w;
                        _2206 = select(((int)_1878 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2107, _2104, _2101), float3(select(_2057, _2107, (_2055 * _2051)), select(_2057, _2104, (_2055 * _2052)), select(_2057, _2101, (_2055 * _2053))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2149, _2150, _2151), float3(_2149, _2150, _2151)) < ((_2061 * _2061) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2163 * _2077) + _2170) * _2177), (((_2164 * _2078) + _2171) * _2177), (((((float)((uint)((uint)(_1932)))) + 1.0f) + ((select((_2181 < 0.0f), 1.0f, 0.0f) + _2181) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1947 * 0.25f) * (saturate((dot(float3(_2116, _2117, _2118), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2196) + 1.0f)))))));
                        _2213 = (((((_2038 * 0.33951f) + (_2037 * 0.61312f)) + (_2039 * 0.04737f)) * _2116) * _2206) + _1985;
                        _2214 = (((((_2038 * 0.91636f) + (_2037 * 0.0702f)) + (_2039 * 0.01345f)) * _2117) * _2206) + _1986;
                        _2215 = (((((_2038 * 0.10958f) + (_2037 * 0.02062f)) + (_2039 * 0.8698f)) * _2118) * _2206) + _1987;
                        _2216 = _2206 + _1988;
                        _2217 = (int)(_1989) + (int)(1);
                        if ((uint)_2217 < (uint)4) {
                          _1985 = _2213;
                          _1986 = _2214;
                          _1987 = _2215;
                          _1988 = _2216;
                          _1989 = _2217;
                          continue;
                        } else {
                          _2220 = _2213;
                          _2221 = _2214;
                          _2222 = _2215;
                          _2223 = _2216;
                        }
                      } else {
                        _2220 = _1985;
                        _2221 = _1986;
                        _2222 = _1987;
                        _2223 = _1988;
                      }
                    } else {
                      _2220 = _1985;
                      _2221 = _1986;
                      _2222 = _1987;
                      _2223 = _1988;
                    }
                    break;
                    break;
                  }
                  if (_2223 > 0.0f) {
                    _2226 = 1.0f / _2223;
                    _2240 = 1.0f;
                    _2241 = (-0.0f - min(0.0f, (-0.0f - (_2220 * _2226))));
                    _2242 = (-0.0f - min(0.0f, (-0.0f - (_2221 * _2226))));
                    _2243 = (-0.0f - min(0.0f, (-0.0f - (_2222 * _2226))));
                  } else {
                    _2240 = 0.0f;
                    _2241 = _2220;
                    _2242 = _2221;
                    _2243 = _2222;
                  }
                } else {
                  _2240 = 0.0f;
                  _2241 = 0.0f;
                  _2242 = 0.0f;
                  _2243 = 0.0f;
                }
              } else {
                _2240 = 0.0f;
                _2241 = 0.0f;
                _2242 = 0.0f;
                _2243 = 0.0f;
              }
            } else {
              _2240 = 1.0f;
              _2241 = 0.0f;
              _2242 = 0.0f;
              _2243 = 0.0f;
            }
          } else {
            _2240 = 1.0f;
            _2241 = 0.0f;
            _2242 = 0.0f;
            _2243 = 0.0f;
          }
        } else {
          _2240 = 1.0f;
          _2241 = 0.0f;
          _2242 = 0.0f;
          _2243 = 0.0f;
        }
        _2251 = saturate((_1685 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1398 & 31))))) * _1273)) * _2240;
        _2261 = -0.0f - min(0.0f, (-0.0f - (_2241 * _2251)));
        _2262 = -0.0f - min(0.0f, (-0.0f - (_2242 * _2251)));
        _2263 = -0.0f - min(0.0f, (-0.0f - (_2243 * _2251)));
        _2265 = select(((int)_1691 > (int)-1), 1.0f, 0.0f);
        _2266 = max(1e-06f, _1685);
        if (_2266 > 0.0f) {
          _2271 = (_2266 + _1331);
          _2272 = _2261;
          _2273 = _2262;
          _2274 = _2263;
          _2275 = _2265;
        } else {
          _2271 = _2266;
          _2272 = _2261;
          _2273 = _2262;
          _2274 = _2263;
          _2275 = _2265;
        }
      } else {
        _2271 = 0.0f;
        _2272 = 0.0f;
        _2273 = 0.0f;
        _2274 = 0.0f;
        _2275 = _1689;
      }
    } else {
      _2271 = 0.0f;
      _2272 = 0.0f;
      _2273 = 0.0f;
      _2274 = 0.0f;
      _2275 = 0.0f;
    }
  } else {
    _2271 = _1002;
    _2272 = _998;
    _2273 = _999;
    _2274 = _1000;
    _2275 = _1001;
  }
  _2278 = saturate(5.0000005f - (_169 * 0.019531252f));  // [sem: expr_sat]
  _2279 = (_1200 != 0);
  if (and((_1199 > 0.0f), and((_1191 > 0.0f), _2279))) {
    if (!(_1191 < _2271)) {
      _2289 = (_2271 <= 0.0f);
    } else {
      _2289 = true;
    }
  } else {
    _2289 = false;
  }
  _2293 = saturate(max(select(_2289, 1.0f, 0.0f), (1.0f - _2278)));  // [sem: expr_sat]
  _2294 = _2293 * _1199;
  _2297 = min(_2278, saturate(1.0f - _2294));
  if (!(_2275 == 0.0f)) {
    _2312 = ((_2297 * _2272) + (_2293 * _1196));
    _2313 = ((_2297 * _2273) + (_2293 * _1197));
    _2314 = ((_2297 * _2274) + (_2293 * _1198));
    _2315 = ((_2297 * _2275) + _2294);
  } else {
    _2312 = _1196;
    _2313 = _1197;
    _2314 = _1198;
    _2315 = _1199;
  }
  _2318 = 1.0f / max(1e-06f, (_2297 + _2293));
  _2322 = _2318 * ((_2297 * _2271) + (_2293 * _1191));
  _2324 = _2318 * _2293;
  _2328 = (_2322 * _199) + _164;
  _2329 = (_2322 * _200) + _165;
  _2330 = (_2322 * _201) + _166;
  [branch]
  if (!(_2322 <= 0.0f)) {
    _2334 = _viewProjRelative[0].x;
    _2335 = _viewProjRelative[1].x;
    _2336 = _viewProjRelative[3].x;
    _2338 = _viewProjRelative[0].y;
    _2339 = _viewProjRelative[1].y;
    _2340 = _viewProjRelative[3].y;
    _2342 = _viewProjRelative[0].z;
    _2343 = _viewProjRelative[1].z;
    _2344 = _viewProjRelative[3].z;
    _2346 = _viewProjRelative[0].w;
    _2347 = _viewProjRelative[1].w;
    _2348 = _viewProjRelative[3].w;
    _2360 = mad(_2344, _2330, mad(_2340, _2329, (_2336 * _2328))) + _2348;
    _2365 = (((mad(_2342, _2330, mad(_2338, _2329, (_2334 * _2328))) + _2346) / _2360) * 0.5f) + 0.5f;
    _2366 = 0.5f - (((mad(_2343, _2330, mad(_2339, _2329, (_2335 * _2328))) + _2347) / _2360) * 0.5f);
    if (and(and((_2365 >= 0.0f), (_2365 <= 1.0f)), and((_2366 >= 0.0f), (_2366 <= 1.0f)))) {
      _2375 = _viewProjRelative[2].w;
      _2376 = _viewProjRelative[2].z;
      _2377 = _viewProjRelative[2].y;
      _2378 = _viewProjRelative[2].x;
      if (and(_2279, (((mad(_2376, _2330, mad(_2377, _2329, (_2378 * _2328))) + _2375) / _2360) > 0.0f))) {
        _2388 = _renderParams.x;
        if (_2388 == 0.0f) {
          _2393 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2365, _2366), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
          _2401 = float(_2393.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2402 = float(_2393.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2403 = float(_2393.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        } else {
          _2401 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2401 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
    } else {
      _2401 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
    }
    _2407 = _viewPos.x;
    _2408 = _viewPos.y;
    _2409 = -0.0f - _2408;
    _2410 = _viewPos.z;
    _2411 = _2407 + _2328;
    _2412 = _2408 + _2329;
    _2413 = _2410 + _2330;
    _2415 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2416 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2417 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2418 = _2411 - _2415;
    _2419 = _2412 - _2416;
    _2420 = _2413 - _2417;
    _2422 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2423 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2424 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2426 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2430 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2440 = mad(_2430, _2420, mad(_2426, _2419, (_2422 * _2418))) + _2434;
    _2444 = mad(_2431, _2420, mad(_2427, _2419, (_2423 * _2418))) + _2435;
    _2450 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2451 = 2.0f / _2450;
    _2452 = 1.0f - _2451;
    _2459 = or(or(or((!(_2440 <= _2452)), (!(_2440 >= _2451))), (!(_2444 <= _2452))), (!(_2444 >= _2451)));
    _2465 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2466 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2467 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2468 = _2411 - _2465;
    _2469 = _2412 - _2466;
    _2470 = _2413 - _2467;
    _2472 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2473 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2474 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2476 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2480 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2490 = mad(_2480, _2470, mad(_2476, _2469, (_2472 * _2468))) + _2484;
    _2494 = mad(_2481, _2470, mad(_2477, _2469, (_2473 * _2468))) + _2485;
    _2505 = or(or(or((!(_2490 <= _2452)), (!(_2490 >= _2451))), (!(_2494 <= _2452))), (!(_2494 >= _2451)));
    _2506 = select(_2505, select(_2459, 0.0f, _2440), _2490);
    _2507 = select(_2505, select(_2459, 0.0f, _2444), _2494);
    _2508 = select(_2505, select(_2459, 0.0f, (mad(_2432, _2420, mad(_2428, _2419, (_2424 * _2418))) + _2436)), (mad(_2482, _2470, mad(_2478, _2469, (_2474 * _2468))) + _2486));
    _2509 = select(_2505, select(_2459, -1, 1), 0);
    [branch]
    if (!(_2509 == -1)) {
      _2512 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2515 = (_2506 * _2512) + -0.5f;
      _2516 = (_2507 * _2450) + -0.5f;
      _2519 = (int)(floor(_2515));
      _2520 = (int)(floor(_2516));
      _2523 = (uint)((uint)(_2519)) + (uint)(1);
      _2524 = (uint)((uint)(_2520)) + (uint)(1);
      if (!or(((uint)_2519 > (uint)((int)((uint)(_2512)))), ((uint)_2520 > (uint)((int)((uint)(_2450)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2541 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2506, _2507, ((float)((uint)((uint)(_2509))))), 0.0f);
        _2547 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2519, _2520, _2509, 0)))).x);
        _2548 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2523, _2520, _2509, 0)))).x);
        _2549 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2519, _2524, _2509, 0)))).x);
        _2550 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2523, _2524, _2509, 0)))).x);
        _2551 = (half)(_2541.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2552 = (half)(_2541.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2553 = (half)(_2541.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2554 = (half)(_2541.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      } else {
        _2547 = 0.0f;
        _2548 = 0.0f;
        _2549 = 0.0f;
        _2550 = 0.0f;
        _2551 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2552 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2553 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2554 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      }
      _2555 = (int)(_2509) << 2;
      _2557 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2555) + (int)(111)))];
      _2558 = _2557.x;
      _2559 = _2557.y;
      _2560 = _2557.z;
      _2561 = _2557.w;
      _2563 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2555) + (int)(112)))];
      _2564 = _2563.x;
      _2565 = _2563.y;
      _2566 = _2563.z;
      _2567 = _2563.w;
      _2569 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2555) + (int)(113)))];
      _2570 = _2569.x;
      _2571 = _2569.y;
      _2572 = _2569.z;
      _2573 = _2569.w;
      _2575 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2555) + (int)(114)))];
      _2576 = _2575.x;
      _2577 = _2575.y;
      _2578 = _2575.z;
      _2579 = _2575.w;
      _2580 = _2558 * _2506;
      _2584 = _2559 * _2506;
      _2588 = _2560 * _2506;
      _2592 = _2561 * _2506;
      _2595 = mad(_2573, _2547, mad(_2567, _2507, _2592)) + _2579;
      _2596 = (mad(_2570, _2547, mad(_2564, _2507, _2580)) + _2576) / _2595;
      _2597 = (mad(_2571, _2547, mad(_2565, _2507, _2584)) + _2577) / _2595;
      _2598 = (mad(_2572, _2547, mad(_2566, _2507, _2588)) + _2578) / _2595;
      _2599 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2601 = _2506 + (_2599 * 4.0f);
      _2617 = mad(_2573, _2548, mad(_2567, _2507, (_2561 * _2601))) + _2579;
      _2621 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2623 = _2507 - (_2621 * 2.0f);
      _2635 = mad(_2573, _2549, mad(_2567, _2623, _2592)) + _2579;
      _2639 = ((mad(_2570, _2549, mad(_2564, _2623, _2580)) + _2576) / _2635) - _2596;
      _2640 = ((mad(_2571, _2549, mad(_2565, _2623, _2584)) + _2577) / _2635) - _2597;
      _2641 = ((mad(_2572, _2549, mad(_2566, _2623, _2588)) + _2578) / _2635) - _2598;
      _2642 = ((mad(_2570, _2548, mad(_2564, _2507, (_2558 * _2601))) + _2576) / _2617) - _2596;
      _2643 = ((mad(_2571, _2548, mad(_2565, _2507, (_2559 * _2601))) + _2577) / _2617) - _2597;
      _2644 = ((mad(_2572, _2548, mad(_2566, _2507, (_2560 * _2601))) + _2578) / _2617) - _2598;
      _2647 = (_2641 * _2643) - (_2640 * _2644);
      _2650 = (_2639 * _2644) - (_2641 * _2642);
      _2653 = (_2640 * _2642) - (_2639 * _2643);
      _2655 = rsqrt(dot(float3(_2647, _2650, _2653), float3(_2647, _2650, _2653)));  // [sem: invLength]
      _2656 = _2647 * _2655;
      _2657 = _2650 * _2655;
      _2658 = _2653 * _2655;
      _2659 = frac(_2515);
      _2664 = (saturate(dot(float3(_199, _200, _201), float3(_2656, _2657, _2658))) * 0.002f) + _2508;
      _2677 = saturate(exp2((_2547 - _2664) * 1.442695e+06f));  // [sem: expr_sat]
      _2679 = saturate(exp2((_2549 - _2664) * 1.442695e+06f));  // [sem: expr_sat]
      _2685 = ((saturate(exp2((_2548 - _2664) * 1.442695e+06f)) - _2677) * _2659) + _2677;
      _2692 = _2656;
      _2693 = _2657;
      _2694 = _2658;
      // [sem: expr_sat]
      _2695 = saturate((((_2679 - _2685) + ((saturate(exp2((_2550 - _2664) * 1.442695e+06f)) - _2679) * _2659)) * frac(_2516)) + _2685);
      _2696 = _2547;
      _2697 = _2548;
      _2698 = _2549;
      _2699 = _2550;
      _2700 = _2551;
      _2701 = _2552;
      _2702 = _2553;
      _2703 = _2554;
    } else {
      _2692 = 0.0f;
      _2693 = 0.0f;
      _2694 = 0.0f;
      _2695 = 0.0f;  // [sem: expr_sat]
      _2696 = 0.0f;
      _2697 = 0.0f;
      _2698 = 0.0f;
      _2699 = 0.0f;
      _2700 = 0.0h;
      _2701 = 0.0h;
      _2702 = 0.0h;
      _2703 = 0.0h;
    }
    _2705 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2706 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2707 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2709 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2711 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2713 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2715 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2717 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2723 = mad(_2713, _2330, mad(_2709, _2329, (_2705 * _2328))) + _2717;
    _2727 = mad(_2714, _2330, mad(_2710, _2329, (_2706 * _2328))) + _2718;
    _2731 = mad(_2715, _2330, mad(_2711, _2329, (_2707 * _2328))) + _2719;
    _2733 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2734 = 4.0f / _2733;
    _2735 = 1.0f - _2734;
    if (!or(or((!(_2723 <= _2735)), (!(_2723 >= _2734))), (!(_2727 <= _2735)))) {
      _2746 = and((_2731 >= -1.0f), and((_2731 <= 1.0f), (_2727 >= _2734)));
      _2754 = select(_2746, 1e-05f, -0.0001f);
      _2755 = select(_2746, _2723, _2506);
      _2756 = select(_2746, _2727, _2507);
      _2757 = select(_2746, _2731, _2508);
      _2758 = select(_2746, 1, _2509);
      _2759 = ((int)(uint)(_2746));
    } else {
      _2754 = -0.0001f;
      _2755 = _2506;
      _2756 = _2507;
      _2757 = _2508;
      _2758 = _2509;
      _2759 = 0;
    }
    _2761 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2762 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2763 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2765 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2766 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2767 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2769 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2770 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2771 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2773 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2779 = mad(_2769, _2330, mad(_2765, _2329, (_2761 * _2328))) + _2773;
    _2783 = mad(_2770, _2330, mad(_2766, _2329, (_2762 * _2328))) + _2774;
    _2787 = mad(_2771, _2330, mad(_2767, _2329, (_2763 * _2328))) + _2775;
    if (!or(or((!(_2779 <= _2735)), (!(_2779 >= _2734))), (!(_2783 <= _2735)))) {
      _2798 = and((_2787 >= -1.0f), and((_2783 >= _2734), (_2787 <= 1.0f)));
      _2806 = select(_2798, 1e-05f, _2754);
      _2807 = select(_2798, _2779, _2755);
      _2808 = select(_2798, _2783, _2756);
      _2809 = select(_2798, _2787, _2757);
      _2810 = select(_2798, 0, _2758);
      _2811 = select(_2798, 1, _2759);
    } else {
      _2806 = _2754;
      _2807 = _2755;
      _2808 = _2756;
      _2809 = _2757;
      _2810 = _2758;
      _2811 = _2759;
    }
    [branch]
    if (!(_2811 == 0)) {
      _2814 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2821 = (int)(floor((_2807 * _2814) + -0.5f));
      _2822 = (int)(floor((_2808 * _2733) + -0.5f));
      _2825 = (uint)((uint)(_2821)) + (uint)(1);
      _2826 = (uint)((uint)(_2822)) + (uint)(1);
      if (!or(((uint)_2821 > (uint)((int)((uint)(_2814)))), ((uint)_2822 > (uint)((int)((uint)(_2733)))))) {
        _2841 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2821, _2822, _2810, 0)))).x);
        _2842 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2825, _2822, _2810, 0)))).x);
        _2843 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2821, _2826, _2810, 0)))).x);
        _2844 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2825, _2826, _2810, 0)))).x);
      } else {
        _2841 = _2696;
        _2842 = _2697;
        _2843 = _2698;
        _2844 = _2699;
      }
      _2845 = (uint)((uint)(_2810)) << 2;
      _2847 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2845)) + (uint)(58)))];
      _2848 = _2847.x;
      _2849 = _2847.y;
      _2850 = _2847.z;
      _2851 = _2847.w;
      _2853 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2845)) + (uint)(59)))];
      _2854 = _2853.x;
      _2855 = _2853.y;
      _2856 = _2853.z;
      _2857 = _2853.w;
      _2859 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2845)) + (uint)(60)))];
      _2860 = _2859.x;
      _2861 = _2859.y;
      _2862 = _2859.z;
      _2863 = _2859.w;
      _2865 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2845)) + (uint)(61)))];
      _2866 = _2865.x;
      _2867 = _2865.y;
      _2868 = _2865.z;
      _2869 = _2865.w;
      _2870 = _2848 * _2807;
      _2874 = _2849 * _2807;
      _2878 = _2850 * _2807;
      _2882 = _2851 * _2807;
      _2885 = mad(_2863, _2841, mad(_2857, _2808, _2882)) + _2869;
      _2886 = (mad(_2860, _2841, mad(_2854, _2808, _2870)) + _2866) / _2885;
      _2887 = (mad(_2861, _2841, mad(_2855, _2808, _2874)) + _2867) / _2885;
      _2888 = (mad(_2862, _2841, mad(_2856, _2808, _2878)) + _2868) / _2885;
      _2889 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2891 = _2807 + (_2889 * 8.0f);
      _2907 = mad(_2863, _2842, mad(_2857, _2808, (_2851 * _2891))) + _2869;
      _2911 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2913 = _2808 - (_2911 * 4.0f);
      _2925 = mad(_2863, _2843, mad(_2857, _2913, _2882)) + _2869;
      _2929 = ((mad(_2860, _2843, mad(_2854, _2913, _2870)) + _2866) / _2925) - _2886;
      _2930 = ((mad(_2861, _2843, mad(_2855, _2913, _2874)) + _2867) / _2925) - _2887;
      _2931 = ((mad(_2862, _2843, mad(_2856, _2913, _2878)) + _2868) / _2925) - _2888;
      _2932 = ((mad(_2860, _2842, mad(_2854, _2808, (_2848 * _2891))) + _2866) / _2907) - _2886;
      _2933 = ((mad(_2861, _2842, mad(_2855, _2808, (_2849 * _2891))) + _2867) / _2907) - _2887;
      _2934 = ((mad(_2862, _2842, mad(_2856, _2808, (_2850 * _2891))) + _2868) / _2907) - _2888;
      _2937 = (_2931 * _2933) - (_2930 * _2934);
      _2940 = (_2929 * _2934) - (_2931 * _2932);
      _2943 = (_2930 * _2932) - (_2929 * _2933);
      _2945 = rsqrt(dot(float3(_2937, _2940, _2943), float3(_2937, _2940, _2943)));  // [sem: invLength]
      _2950 = _sunDirection.y;
      bool __branch_chain_2840;
      if (_2950 > 0.0f) {
        __branch_chain_2840 = true;
      } else {
        _2954 = _moonDirection.y;
        if (_2950 > _2954) {
          __branch_chain_2840 = true;
        } else {
          __branch_chain_2840 = false;
        }
      }
      if (__branch_chain_2840) {
        _2957 = _sunDirection.x;
        _2958 = _sunDirection.z;
        _2963 = _2957;
        _2964 = _2950;
        _2965 = _2958;
      } else {
        _2960 = _moonDirection.x;
        _2961 = _moonDirection.z;
        _2963 = _2960;
        _2964 = _2954;
        _2965 = _2961;
      }
      _2971 = (_2806 - (saturate(-0.0f - dot(float3(_2963, _2964, _2965), float3(_199, _200, _201))) * 0.0001f)) + _2809;
      _2984 = (_2937 * _2945);
      _2985 = (_2940 * _2945);
      _2986 = (_2943 * _2945);
      _2987 = min(((float)((bool)(_2841 > _2971))), min(min(((float)((bool)(_2842 > _2971))), ((float)((bool)(_2843 > _2971)))), ((float)((bool)(_2844 > _2971)))));
    } else {
      _2984 = _2692;
      _2985 = _2693;
      _2986 = _2694;
      _2987 = _2695;
    }
    _2989 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _2990 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _2991 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _2992 = _2407 - _2989;
    _2993 = _2408 - _2990;
    _2994 = _2410 - _2991;
    _2995 = _2992 + _2328;
    _2996 = _2993 + _2329;
    _2997 = _2994 + _2330;
    _2999 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3000 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3001 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3003 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3004 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3005 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3007 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3008 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3009 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3011 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3017 = mad(_3007, _2997, mad(_3003, _2996, (_2995 * _2999))) + _3011;
    _3021 = mad(_3008, _2997, mad(_3004, _2996, (_2995 * _3000))) + _3012;
    _3025 = mad(_3009, _2997, mad(_3005, _2996, (_2995 * _3001))) + _3013;
    if (saturate(_3017) == _3017) {
      if (and((_3025 >= 0.0001f), and((_3025 <= 1.0f), (saturate(_3021) == _3021)))) {
        _3040 = frac((_3017 * 1024.0f) + -0.5f);
        _3044 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3017, _3021));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _3049 = _3025 + -0.005f;
        _3054 = select((_3044.w > _3049), 1.0f, 0.0f);
        _3056 = select((_3044.x > _3049), 1.0f, 0.0f);
        _3063 = ((select((_3044.z > _3049), 1.0f, 0.0f) - _3054) * _3040) + _3054;
        // [sem: expr_sat]
        _3069 = saturate((((((select((_3044.y > _3049), 1.0f, 0.0f) - _3056) * _3040) + _3056) - _3063) * frac((_3021 * 1024.0f) + -0.5f)) + _3063);
      } else {
        _3069 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3069 = 1.0f;  // [sem: expr_sat]
    }
    _3071 = saturate(_2700);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3072 = saturate(_2701);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3073 = saturate(_2702);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3087 = ((half)(((half)(_3072 * 0.3395996h)) + ((half)(_3071 * 0.61328125h)))) + ((half)(_3073 * 0.04736328h));
    _3088 = ((half)(((half)(_3072 * 0.9165039h)) + ((half)(_3071 * 0.07019043h)))) + ((half)(_3073 * 0.013450623h));
    _3089 = ((half)(((half)(_3072 * 0.109558105h)) + ((half)(_3071 * 0.020614624h)))) + ((half)(_3073 * 0.8696289h));
    _3091 = _sunDirection.y;
    _3092 = (_3091 > 0.0f);
    bool __branch_chain_3068;
    if (_3092) {
      __branch_chain_3068 = true;
    } else {
      _3095 = _moonDirection.y;
      if (_3091 > _3095) {
        __branch_chain_3068 = true;
      } else {
        __branch_chain_3068 = false;
      }
    }
    if (__branch_chain_3068) {
      _3098 = _sunDirection.x;
      _3099 = _sunDirection.z;
      _3104 = _3098;
      _3105 = _3091;
      _3106 = _3099;
    } else {
      _3101 = _moonDirection.x;
      _3102 = _moonDirection.z;
      _3104 = _3101;
      _3105 = _3095;
      _3106 = _3102;
    }
    bool __defer_3103_3111 = false;
    if (_3092) {
      __defer_3103_3111 = true;
    } else {
      _3109 = _moonDirection.y;
      if (_3091 > _3109) {
        __defer_3103_3111 = true;
      } else {
        _3145 = _precomputedAmbient7.w;
        _3147 = _underwaterLightExtinction;
        if (!(_3147 == 0.0f)) {
          _3151 = _atmosphereSeaBaseline;
          _3152 = _underwaterExtinctionStartDepth;
          _3155 = _underwaterExtinctionEndDepth;
          _3160 = saturate(((_2409 - _3152) + _3151) / (_3155 - _3152));  // [sem: expr_sat]
        } else {
          _3160 = 0.0f;  // [sem: expr_sat]
        }
        _3162 = _underwatertExtinctionScale.x;
        _3167 = _exposure0.x;
        _3169 = _inverseExposureBoostMax;
        _3175 = _moonDirection.x;
        _3176 = _moonDirection.z;
        _3177 = _sunDirection.x;
        _3178 = _sunDirection.z;
        _3184 = ((exp2(((-0.0f - ((_3147 * _3160) * _3162)) / min(_3169, max(1.0f, _3167))) * 1.442695f) * _3145) * (0.5f - (dot(float3(_3177, _3091, _3178), float3(_3175, _3109, _3176)) * 0.5f)));
      }
    }
    if (__defer_3103_3111) {
      _3113 = _precomputedAmbient7.y;
      _3115 = _underwaterLightExtinction;
      if (!(_3115 == 0.0f)) {
        _3119 = _atmosphereSeaBaseline;
        _3120 = _underwaterExtinctionStartDepth;
        _3123 = _underwaterExtinctionEndDepth;
        _3128 = saturate(((_2409 - _3120) + _3119) / (_3123 - _3120));  // [sem: expr_sat]
      } else {
        _3128 = 0.0f;  // [sem: expr_sat]
      }
      _3130 = _underwatertExtinctionScale.x;
      _3135 = _exposure0.x;
      _3137 = _inverseExposureBoostMax;
      _3184 = (exp2(((-0.0f - ((_3115 * _3128) * _3130)) / min(_3137, max(1.0f, _3135))) * 1.442695f) * _3113);
    }
    _3186 = _earthRadius;
    _3187 = _2412 + _3186;
    _3193 = sqrt(((_2413 * _2413) + (_2411 * _2411)) + (_3187 * _3187));
    _3198 = dot(float3((_2411 / _3193), (_3187 / _3193), (_2413 / _3193)), float3(_3104, _3105, _3106));
    _3200 = _atmosphereThickness;
    _3202 = _3200 + -16.0f;
    _3204 = min(max(((_3193 - _3186) / _3200), 16.0f), _3202);
    _3206 = _3200 + -32.0f;
    _3212 = max(_3204, 0.0f);
    _3213 = _3186 * 2.0f;
    _3219 = (-0.0f - sqrt((_3212 + _3213) * _3212)) / (_3212 + _3186);
    if (_3198 > _3219) {
      _3242 = ((exp2(log2(saturate((_3198 - _3219) / (1.0f - _3219))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3242 = ((exp2(log2(saturate((_3219 - _3198) / (_3219 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3247 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3204 + -16.0f) / _3206)) * 0.5f) * 0.96875f) + 0.015625f), _3242), 0.0f);
    _3251 = _rayleighScatteringColor;
    _3264 = _mieAerosolDensity;
    _3265 = _mieAerosolAbsorption;
    _3266 = _3265 + 1.0f;
    _3267 = _3264 * 2e-05f;
    _3269 = (_3267 * _3247.y) * _3266;
    _3271 = _ozoneRatio;
    _3275 = (((float)((uint)((uint)(((uint)((uint)(_3251)) >> 16) & 255)))) * 1.9607843e-07f) + (_3271 * 2.0556001e-06f);
    _3278 = (((float)((uint)((uint)(((uint)((uint)(_3251)) >> 8) & 255)))) * 1.9607843e-07f) + (_3271 * 4.9788005e-06f);
    _3281 = (_3271 * 2.1360002e-07f) + (((float)((uint)((uint)(_3251 & 255)))) * 1.9607843e-07f);
    _3287 = exp2(((_3275 * _3247.x) + _3269) * -1.442695f);
    _3288 = exp2(((_3278 * _3247.x) + _3269) * -1.442695f);
    _3289 = exp2(((_3281 * _3247.x) + _3269) * -1.442695f);
    _3308 = sqrt((_2328 * _2328) + (_2330 * _2330));
    _3310 = _cloudAltitude;
    _3316 = (_3310 - (max(((_3308 * _3308) + -400000.0f), 0.0f) * 1e-06f)) - _2408;
    _3324 = _cloudThickness;
    _3328 = (_3324 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3105 > 0.0f))) - (int)((int)(uint)((int)(_3105 < 0.0f)))))) * 0.5f))) + _3316;
    if (_2329 < _3316) {
      _3331 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3104, _3105, _3106));
      _3337 = select((abs(_3331) < 1e-08f), 1e+08f, ((_3328 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2328, _2329, _2330))) / _3331));
      _3343 = ((_3337 * _3104) + _2328);
      _3344 = _3328;
      _3345 = ((_3337 * _3106) + _2330);
    } else {
      _3343 = _2328;
      _3344 = _2329;
      _3345 = _2330;
    }
    _3356 = _cloudScatteringCoefficient;
    _3357 = _distanceScale;
    _3358 = _3356 / _3357;
    _3359 = _3357 * -1.442695f;
    _3365 = saturate(abs(_3105) * 4.0f);  // [sem: expr_sat]
    _3367 = (_3365 * _3365) * exp2((_3359 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3343 * 5e-05f) + 0.5f), ((_3344 - _3316) / _3324), ((_3345 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3358);
    _3374 = ((1.0f - _3367) * saturate(((_2329 - _3324) - _3316) * 0.1f)) + _3367;
    _3375 = _3374 * (((_3288 * 0.33951f) + (_3287 * 0.61312f)) + (_3289 * 0.04737f));
    _3376 = _3374 * (((_3288 * 0.91636f) + (_3287 * 0.0702f)) + (_3289 * 0.01345f));
    _3377 = _3374 * (((_3288 * 0.10958f) + (_3287 * 0.02062f)) + (_3289 * 0.8698f));
    _3393 = float(saturate(_2703));
    if (and((_997 != 0), (!_1017))) {
      _3395 = (_1195 > 0.0f);
      if (_996 > 0.0f) {
        _3406 = (half)(half(_993));
        _3407 = (half)(half(_994));
        _3408 = (half)(half(_995));
        _3409 = dot(float3(select(_3395, _1192, _2984), select(_3395, _1193, _2985), select(_3395, _1194, _2986)), float3(_3104, _3105, _3106));
      } else {
        _3406 = _3087;
        _3407 = _3088;
        _3408 = _3089;
        _3409 = _3393;
      }
    } else {
      _3406 = _3087;
      _3407 = _3088;
      _3408 = _3089;
      _3409 = _3393;
    }
    _3419 = float(half(saturate(_3409) * 0.31830987f)) * ((min(_2987, _3069) * 0.5f) * _3184);
  // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
  // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
  _3421 = (_3419 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3375 : (((_3375 * 0.61312f) + (_3376 * 0.33951f)) + (_3377 * 0.04737f)))) * float(_3406);
  _3423 = (_3419 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3376 : (((_3375 * 0.0702f) + (_3376 * 0.91636f)) + (_3377 * 0.01345f)))) * float(_3407);
  _3425 = (_3419 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3377 : (((_3375 * 0.02062f) + (_3376 * 0.10958f)) + (_3377 * 0.8698f)))) * float(_3408);
  // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3427 = _exposure3.w;
    _3430 = dot(float3(_3421, _3423, _3425), float3(0.212671f, 0.71516f, 0.072169f));
    _3431 = min((max(0.0005f, _3427) * 4096.0f), _3430);
    _3435 = max(1e-09f, _3430);
    _3436 = (_3431 * _3421) / _3435;
    _3437 = (_3431 * _3423) / _3435;
    _3438 = (_3431 * _3425) / _3435;
    _3440 = _renderParams2.z;
    if (or((_104 == 33), (_104 == 53))) {
      bool __branch_chain_3447;
      if (_3092) {
        __branch_chain_3447 = true;
      } else {
        _3450 = _moonDirection.y;
        if (_3091 > _3450) {
          __branch_chain_3447 = true;
        } else {
          __branch_chain_3447 = false;
        }
      }
      if (__branch_chain_3447) {
        _3453 = _sunDirection.x;
        _3454 = _sunDirection.z;
        _3459 = _3453;
        _3460 = _3091;
        _3461 = _3454;
      } else {
        _3456 = _moonDirection.x;
        _3457 = _moonDirection.z;
        _3459 = _3456;
        _3460 = _3450;
        _3461 = _3457;
      }
      _3466 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
      _3467 = _3466 * _164;
      _3468 = _3466 * _165;
      _3469 = _3466 * _166;
      _3473 = _164 - (_124 * 0.04f);
      _3474 = _165 - (_125 * 0.04f);
      _3475 = _166 - (_126 * 0.04f);
      _3479 = (_2407 - _2415) + _3473;
      _3480 = (_2408 - _2416) + _3474;
      _3481 = (_2410 - _2417) + _3475;
      _3485 = mad(_2430, _3481, mad(_2426, _3480, (_3479 * _2422))) + _2434;
      _3489 = mad(_2431, _3481, mad(_2427, _3480, (_3479 * _2423))) + _2435;
      _3500 = or(or(or((!(_3485 <= _2452)), (!(_3485 >= _2451))), (!(_3489 <= _2452))), (!(_3489 >= _2451)));
      _3508 = (_2407 - _2465) + _3473;
      _3509 = (_2408 - _2466) + _3474;
      _3510 = (_2410 - _2467) + _3475;
      _3514 = mad(_2480, _3510, mad(_2476, _3509, (_3508 * _2472))) + _2484;
      _3518 = mad(_2481, _3510, mad(_2477, _3509, (_3508 * _2473))) + _2485;
      _3529 = or(or(or((!(_3514 <= _2452)), (!(_3514 >= _2451))), (!(_3518 <= _2452))), (!(_3518 >= _2451)));
      _3531 = select(and(_3529, _3500), 0.0f, 0.001f);
      _3532 = select(_3529, select(_3500, 0.0f, _3485), _3514);
      _3533 = select(_3529, select(_3500, 0.0f, _3489), _3518);
      _3534 = select(_3529, select(_3500, 0.0f, (mad(_2432, _3481, mad(_2428, _3480, (_3479 * _2424))) + _2436)), (mad(_2482, _3510, mad(_2478, _3509, (_3508 * _2474))) + _2486));
      _3535 = select(_3529, select(_3500, -1, 1), 0);
      [branch]
      if (!(_3535 == -1)) {
        _3538 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3541 = (_3532 * _3538) + -0.5f;
        _3542 = (_3533 * _2450) + -0.5f;
        _3545 = (int)(floor(_3541));
        _3546 = (int)(floor(_3542));
        _3549 = (uint)((uint)(_3545)) + (uint)(1);
        _3550 = (uint)((uint)(_3546)) + (uint)(1);
        if (!or(((uint)_3545 > (uint)((int)((uint)(_3538)))), ((uint)_3546 > (uint)((int)((uint)(_2450)))))) {
          _3565 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3545, _3546, _3535, 0)))).x);
          _3566 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3549, _3546, _3535, 0)))).x);
          _3567 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3545, _3550, _3535, 0)))).x);
          _3568 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3549, _3550, _3535, 0)))).x);
        } else {
          _3565 = 0.0f;
          _3566 = 0.0f;
          _3567 = 0.0f;
          _3568 = 0.0f;
        }
        _3569 = (int)(_3535) << 2;
        _3571 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3569) + (int)(111)))];
        _3572 = _3571.x;
        _3573 = _3571.y;
        _3574 = _3571.z;
        _3575 = _3571.w;
        _3577 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3569) + (int)(112)))];
        _3578 = _3577.x;
        _3579 = _3577.y;
        _3580 = _3577.z;
        _3581 = _3577.w;
        _3583 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3569) + (int)(113)))];
        _3584 = _3583.x;
        _3585 = _3583.y;
        _3586 = _3583.z;
        _3587 = _3583.w;
        _3589 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3569) + (int)(114)))];
        _3590 = _3589.x;
        _3591 = _3589.y;
        _3592 = _3589.z;
        _3593 = _3589.w;
        _3594 = _3572 * _3532;
        _3598 = _3573 * _3532;
        _3602 = _3574 * _3532;
        _3606 = _3575 * _3532;
        _3609 = mad(_3587, _3565, mad(_3581, _3533, _3606)) + _3593;
        _3610 = (mad(_3584, _3565, mad(_3578, _3533, _3594)) + _3590) / _3609;
        _3611 = (mad(_3585, _3565, mad(_3579, _3533, _3598)) + _3591) / _3609;
        _3612 = (mad(_3586, _3565, mad(_3580, _3533, _3602)) + _3592) / _3609;
        _3613 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3615 = _3532 + (_3613 * 4.0f);
        _3631 = mad(_3587, _3566, mad(_3581, _3533, (_3575 * _3615))) + _3593;
        _3635 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3637 = _3533 - (_3635 * 2.0f);
        _3649 = mad(_3587, _3567, mad(_3581, _3637, _3606)) + _3593;
        _3653 = ((mad(_3584, _3567, mad(_3578, _3637, _3594)) + _3590) / _3649) - _3610;
        _3654 = ((mad(_3585, _3567, mad(_3579, _3637, _3598)) + _3591) / _3649) - _3611;
        _3655 = ((mad(_3586, _3567, mad(_3580, _3637, _3602)) + _3592) / _3649) - _3612;
        _3656 = ((mad(_3584, _3566, mad(_3578, _3533, (_3572 * _3615))) + _3590) / _3631) - _3610;
        _3657 = ((mad(_3585, _3566, mad(_3579, _3533, (_3573 * _3615))) + _3591) / _3631) - _3611;
        _3658 = ((mad(_3586, _3566, mad(_3580, _3533, (_3574 * _3615))) + _3592) / _3631) - _3612;
        _3661 = (_3655 * _3657) - (_3654 * _3658);
        _3664 = (_3653 * _3658) - (_3655 * _3656);
        _3667 = (_3654 * _3656) - (_3653 * _3657);
        _3669 = rsqrt(dot(float3(_3661, _3664, _3667), float3(_3661, _3664, _3667)));  // [sem: invLength]
        _3673 = frac(_3541);
        _3678 = (saturate(dot(float3(_3467, _3468, _3469), float3((_3661 * _3669), (_3664 * _3669), (_3667 * _3669)))) * 0.002f) + _3534;
        _3691 = saturate(exp2((_3565 - _3678) * 1.442695e+06f));  // [sem: expr_sat]
        _3693 = saturate(exp2((_3567 - _3678) * 1.442695e+06f));  // [sem: expr_sat]
        _3699 = ((saturate(exp2((_3566 - _3678) * 1.442695e+06f)) - _3691) * _3673) + _3691;
        // [sem: expr_sat]
        _3706 = saturate((((_3693 - _3699) + ((saturate(exp2((_3568 - _3678) * 1.442695e+06f)) - _3693) * _3673)) * frac(_3542)) + _3699);
        _3707 = _3565;
        _3708 = _3566;
        _3709 = _3567;
        _3710 = _3568;
      } else {
        _3706 = 1.0f;  // [sem: expr_sat]
        _3707 = 0.0f;
        _3708 = 0.0f;
        _3709 = 0.0f;
        _3710 = 0.0f;
      }
      _3714 = mad(_2713, _3475, mad(_2709, _3474, (_2705 * _3473))) + _2717;
      _3718 = mad(_2714, _3475, mad(_2710, _3474, (_2706 * _3473))) + _2718;
      _3722 = mad(_2715, _3475, mad(_2711, _3474, (_2707 * _3473))) + _2719;
      if (!or(or((!(_3714 <= _2735)), (!(_3714 >= _2734))), (!(_3718 <= _2735)))) {
        _3733 = and((_3722 >= -1.0f), and((_3718 >= _2734), (_3722 <= 1.0f)));
        _3741 = select(_3733, 1e-05f, _3531);
        _3742 = select(_3733, _3714, _3532);
        _3743 = select(_3733, _3718, _3533);
        _3744 = select(_3733, _3722, _3534);
        _3745 = select(_3733, 1, _3535);
        _3746 = ((int)(uint)(_3733));
      } else {
        _3741 = _3531;
        _3742 = _3532;
        _3743 = _3533;
        _3744 = _3534;
        _3745 = _3535;
        _3746 = 0;
      }
      _3750 = mad(_2769, _3475, mad(_2765, _3474, (_2761 * _3473))) + _2773;
      _3754 = mad(_2770, _3475, mad(_2766, _3474, (_2762 * _3473))) + _2774;
      _3758 = mad(_2771, _3475, mad(_2767, _3474, (_2763 * _3473))) + _2775;
      if (!or(or((!(_3750 <= _2735)), (!(_3750 >= _2734))), (!(_3754 <= _2735)))) {
        _3769 = and((_3758 >= -1.0f), and((_3754 >= _2734), (_3758 <= 1.0f)));
        _3777 = select(_3769, 1e-05f, _3741);
        _3778 = select(_3769, _3750, _3742);
        _3779 = select(_3769, _3754, _3743);
        _3780 = select(_3769, _3758, _3744);
        _3781 = select(_3769, 0, _3745);
        _3782 = select(_3769, 1, _3746);
      } else {
        _3777 = _3741;
        _3778 = _3742;
        _3779 = _3743;
        _3780 = _3744;
        _3781 = _3745;
        _3782 = _3746;
      }
      [branch]
      if (!(_3782 == 0)) {
        _3785 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3792 = (int)(floor((_3778 * _3785) + -0.5f));
        _3793 = (int)(floor((_3779 * _2733) + -0.5f));
        _3796 = (uint)((uint)(_3792)) + (uint)(1);
        _3797 = (uint)((uint)(_3793)) + (uint)(1);
        if (!or(((uint)_3792 > (uint)((int)((uint)(_3785)))), ((uint)_3793 > (uint)((int)((uint)(_2733)))))) {
          _3812 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3792, _3793, _3781, 0)))).x);
          _3813 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3796, _3793, _3781, 0)))).x);
          _3814 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3792, _3797, _3781, 0)))).x);
          _3815 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3796, _3797, _3781, 0)))).x);
        } else {
          _3812 = _3707;
          _3813 = _3708;
          _3814 = _3709;
          _3815 = _3710;
        }
        bool __branch_chain_3811;
        if (_3092) {
          __branch_chain_3811 = true;
        } else {
          _3818 = _moonDirection.y;
          if (_3091 > _3818) {
            __branch_chain_3811 = true;
          } else {
            __branch_chain_3811 = false;
          }
        }
        if (__branch_chain_3811) {
          _3821 = _sunDirection.x;
          _3822 = _sunDirection.z;
          _3827 = _3821;
          _3828 = _3091;
          _3829 = _3822;
        } else {
          _3824 = _moonDirection.x;
          _3825 = _moonDirection.z;
          _3827 = _3824;
          _3828 = _3818;
          _3829 = _3825;
        }
        _3835 = (_3777 - (saturate(-0.0f - dot(float3(_3827, _3828, _3829), float3(_3467, _3468, _3469))) * 0.0001f)) + _3780;
        _3848 = min(((float)((bool)(_3812 > _3835))), min(min(((float)((bool)(_3813 > _3835))), ((float)((bool)(_3814 > _3835)))), ((float)((bool)(_3815 > _3835)))));
      } else {
        _3848 = _3706;
      }
      _3849 = _2992 + _3473;
      _3850 = _2993 + _3474;
      _3851 = _2994 + _3475;
      _3855 = mad(_3007, _3851, mad(_3003, _3850, (_3849 * _2999))) + _3011;
      _3859 = mad(_3008, _3851, mad(_3004, _3850, (_3849 * _3000))) + _3012;
      _3863 = mad(_3009, _3851, mad(_3005, _3850, (_3849 * _3001))) + _3013;
      if (saturate(_3855) == _3855) {
        if (and((_3863 >= 0.0001f), and((_3863 <= 1.0f), (saturate(_3859) == _3859)))) {
          _3878 = frac((_3855 * 1024.0f) + -0.5f);
          _3882 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3855, _3859));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3887 = _3863 + -0.005f;
          _3892 = select((_3882.w > _3887), 1.0f, 0.0f);
          _3894 = select((_3882.x > _3887), 1.0f, 0.0f);
          _3901 = ((select((_3882.z > _3887), 1.0f, 0.0f) - _3892) * _3878) + _3892;
          // [sem: expr_sat]
          _3907 = saturate((((((select((_3882.y > _3887), 1.0f, 0.0f) - _3894) * _3878) + _3894) - _3901) * frac((_3859 * 1024.0f) + -0.5f)) + _3901);
        } else {
          _3907 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3907 = 1.0f;  // [sem: expr_sat]
      }
      // [sem: _3__36__0__0__g_baseColor_load]
      _3913 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_72)) << 1)) | (int)(_84 & 1)), ((int)((int)((uint)((uint)(_73)) << 1)) | (int)(((uint)((uint)(_84)) >> 1) & 1)), 0));
      _3919 = ((float)((uint)((uint)(((uint)((uint)(_3913.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3922 = ((float)((uint)((uint)(_3913.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3926 = ((float)((uint)((uint)(((uint)((uint)(_3913.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3927 = _3919 * _3919;
      _3928 = _3922 * _3922;
      _3929 = _3926 * _3926;
      bool __defer_3906_3949 = false;
      if (_3092) {
        __defer_3906_3949 = true;
      } else {
        _3947 = _moonDirection.y;
        if (_3091 > _3947) {
          __defer_3906_3949 = true;
        } else {
          _3982 = _precomputedAmbient7.w;
          _3984 = _underwaterLightExtinction;
          if (!(_3984 == 0.0f)) {
            _3987 = _atmosphereSeaBaseline;
            _3989 = _underwaterExtinctionStartDepth;
            _3991 = _underwaterExtinctionEndDepth;
            _3997 = (-0.0f - saturate(((_3987 - _2408) - _3989) / (_3991 - _3989)));
          } else {
            _3997 = -0.0f;
          }
          _3999 = _underwatertExtinctionScale.x;
          _4003 = _exposure0.x;
          _4005 = _inverseExposureBoostMax;
          _4011 = _moonDirection.x;
          _4012 = _moonDirection.z;
          _4013 = _sunDirection.x;
          _4014 = _sunDirection.z;
          _4020 = ((exp2((((_3997 * _3984) * _3999) / min(_4005, max(1.0f, _4003))) * 1.442695f) * _3982) * (0.5f - (dot(float3(_4013, _3091, _4014), float3(_4011, _3947, _4012)) * 0.5f)));
        }
      }
      if (__defer_3906_3949) {
        _3951 = _precomputedAmbient7.y;
        _3953 = _underwaterLightExtinction;
        if (!(_3953 == 0.0f)) {
          _3956 = _atmosphereSeaBaseline;
          _3958 = _underwaterExtinctionStartDepth;
          _3960 = _underwaterExtinctionEndDepth;
          _3966 = (-0.0f - saturate(((_3956 - _2408) - _3958) / (_3960 - _3958)));
        } else {
          _3966 = -0.0f;
        }
        _3968 = _underwatertExtinctionScale.x;
        _3972 = _exposure0.x;
        _3974 = _inverseExposureBoostMax;
        _4020 = (exp2((((_3966 * _3953) * _3968) / min(_3974, max(1.0f, _3972))) * 1.442695f) * _3951);
      }
      _4021 = _2407 + _164;
      _4023 = (_3186 + _2408) + _165;
      _4024 = _2410 + _166;
      _4030 = sqrt(((_4024 * _4024) + (_4021 * _4021)) + (_4023 * _4023));
      _4035 = dot(float3((_4021 / _4030), (_4023 / _4030), (_4024 / _4030)), float3(_3459, _3460, _3461));
      _4038 = min(max(((_4030 - _3186) / _3200), 16.0f), _3202);
      _4045 = max(_4038, 0.0f);
      _4051 = (-0.0f - sqrt((_4045 + _3213) * _4045)) / (_4045 + _3186);
      if (_4035 > _4051) {
        _4074 = ((exp2(log2(saturate((_4035 - _4051) / (1.0f - _4051))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _4074 = ((exp2(log2(saturate((_4051 - _4035) / (_4051 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _4077 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4038 + -16.0f) / _3206)) * 0.5f) * 0.96875f) + 0.015625f), _4074), 0.0f);
      _4081 = (_3267 * _3266) * _4077.y;
      _4091 = exp2((_4081 + (_4077.x * _3275)) * -1.442695f);
      _4092 = exp2((_4081 + (_4077.x * _3278)) * -1.442695f);
      _4093 = exp2((_4081 + (_4077.x * _3281)) * -1.442695f);
      _4112 = sqrt((_166 * _166) + (_164 * _164));
      _4118 = (_3310 - (max(((_4112 * _4112) + -400000.0f), 0.0f) * 1e-06f)) - _2408;
      _4128 = _4118 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3460 > 0.0f))) - (int)((int)(uint)((int)(_3460 < 0.0f)))))) * 0.5f)) * _3324);
      if (_165 < _4118) {
        _4131 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3459, _3460, _3461));
        _4137 = select((abs(_4131) < 1e-08f), 1e+08f, ((_4128 - dot(float3(0.0f, 1.0f, 0.0f), float3(_164, _165, _166))) / _4131));
        _4143 = ((_4137 * _3459) + _164);
        _4144 = _4128;
        _4145 = ((_4137 * _3461) + _166);
      } else {
        _4143 = _164;
        _4144 = _165;
        _4145 = _166;
      }
      _4159 = saturate(abs(_3460) * 4.0f);  // [sem: expr_sat]
      _4161 = (_4159 * _4159) * exp2((_3359 * _3358) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4143 * 5e-05f) + 0.5f), ((_4144 - _4118) / _3324), ((_4145 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4168 = ((1.0f - _4161) * saturate(((_165 - _3324) - _4118) * 0.1f)) + _4161;
      _4169 = _4168 * (((_4092 * 0.33951f) + (_4091 * 0.61312f)) + (_4093 * 0.04737f));
      _4170 = _4168 * (((_4092 * 0.91636f) + (_4091 * 0.0702f)) + (_4093 * 0.01345f));
      _4171 = _4168 * (((_4092 * 0.10958f) + (_4091 * 0.02062f)) + (_4093 * 0.8698f));
      _4187 = ((max(0.0f, (0.3f - dot(float3(_124, _125, _126), float3(_3459, _3460, _3461)))) * 0.15734209f) * saturate(min(_3848, _3907))) * _4020;
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
      _4198 = (((_4187 * (((_3927 * 0.61312f) + (_3928 * 0.33951f)) + (_3929 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4169 : (((_4169 * 0.61312f) + (_4170 * 0.33951f)) + (_4171 * 0.04737f)))) + _3436);
      _4199 = (((_4187 * (((_3927 * 0.0702f) + (_3928 * 0.91636f)) + (_3929 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4170 : (((_4169 * 0.0702f) + (_4170 * 0.91636f)) + (_4171 * 0.01345f)))) + _3437);
      _4200 = (((_4187 * (((_3927 * 0.02062f) + (_3928 * 0.10958f)) + (_3929 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4171 : (((_4169 * 0.02062f) + (_4170 * 0.10958f)) + (_4171 * 0.8698f)))) + _3438);
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _4198 = _3436;
      _4199 = _3437;
      _4200 = _3438;
    }
    _4201 = (_3440 * _2401) * _4198;
    _4202 = (_3440 * _2402) * _4199;
    _4203 = (_3440 * _2403) * _4200;
    _4207 = _4201 + _2312;
    _4208 = _4202 + _2313;
    _4209 = _4203 + _2314;
    _4220 = _2322;
    _4221 = (((max(_2312, _4201) - _4207) * _2324) + _4207);
    _4222 = (((max(_2313, _4202) - _4208) * _2324) + _4208);
    _4223 = (((max(_2314, _4203) - _4209) * _2324) + _4209);
  } else {
    _4220 = 1000.0f;
    _4221 = _2312;
    _4222 = _2313;
    _4223 = _2314;
  }
  if (!_1004) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)] = float4(_193, _194, _195, select((_4220 <= 0.0f), 1000.0f, _4220));
  }
  if (and((_4220 > 128.0f), (dot(float3(_4221, _4222, _4223), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f))) {
    _4234 = 1;
    while(true) {
      _4236 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4234) + (int)(20)))];
      _4237 = _4236.x;
      _4238 = _4236.y;
      _4239 = _4236.z;
      _4240 = _4236.w;
      _4254 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4255 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4256 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4264 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4234) + (int)(36)))];
      _4265 = _4264.x;
      _4266 = _4264.y;
      _4267 = _4264.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4264 = RenoDXSurfelVoxelJitter(float3(((_4254 + _2328) * _4240) + _4265, ((_4255 + _2329) * _4240) + _4266, ((_4256 + _2330) * _4240) + _4267), float2(_74, _75), _173, _frameNumber.x);
      _4274 = (int)(floor(_rndx_surfel_jitter_4264.x));
      _4275 = (int)(floor(_rndx_surfel_jitter_4264.y));
      _4276 = (int)(floor(_rndx_surfel_jitter_4264.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4274 >= (int)((int)(_4237 + -63.0f))), ((int)_4274 < (int)((int)(_4237 + 63.0f)))), and(((int)_4275 >= (int)((int)(_4238 + -31.0f))), ((int)_4275 < (int)((int)(_4238 + 31.0f))))), and(((int)_4276 >= (int)((int)(_4239 + -63.0f))), ((int)_4276 < (int)((int)(_4239 + 63.0f)))))) {
        _4289 = (int)(_4234) + (int)(1);
        if ((uint)_4289 < (uint)8) {
          _4234 = _4289;
          continue;
        } else {
          _4292 = -10000;
        }
      } else {
        _4292 = _4234;
      }
      break;
      break;
    }
    if (!((uint)_4292 > (uint)3)) {
      _4296 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4297 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4298 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4303 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4304 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4305 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4312 = 1.0f / ((float)((uint)((uint)(1) << (_4292 & 31))));
      _4316 = frac(((_4298 * _2330) + _4305) * _4312);
      // [sem: expr_sat]
      _4333 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4296 * _2328) + _4303) * _4312), (((_4297 * _2329) + _4304) * _4312), (((((float)((uint)((uint)((uint)(_4292)) * (uint)(66)))) + 1.0f) + ((select((_4316 < 0.0f), 1.0f, 0.0f) + _4316) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4333 = 1.0f;  // [sem: expr_sat]
    }
    _4335 = _renderParams.w;
    _4336 = _4335 * _4333;
    _4337 = (_996 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4345 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4337, (-0.0f - _199), _1192), select(_4337, _200, _1193), select(_4337, (-0.0f - _201), _1194)), 4.0f);
    _4359 = ((_4336 * select(_4337, 0.03125f, _993)) * _4345.x);
    _4360 = ((_4336 * select(_4337, 0.03125f, _994)) * _4345.y);
    _4361 = ((_4336 * select(_4337, 0.03125f, _995)) * _4345.z);
  } else {
    _4359 = _4221;
    _4360 = _4222;
    _4361 = _4223;
  }
  _4363 = _renderParams2.y;
  _4368 = saturate(1.0f - saturate(_2315));  // [sem: expr_sat]
  _4369 = _renderParams2.w;
  _4372 = (_4368 - (_4369 * _4368)) + _4369;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4376 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_199, _200, _201), 4.0f);
  _4381 = _renderParams.w;
  _4382 = _4381 * _4372;
  _4383 = _4382 * _4376.x;
  _4384 = _4382 * _4376.y;
  _4385 = _4382 * _4376.z;
  _4387 = _exposure3.w;
  _4390 = dot(float3(_4383, _4384, _4385), float3(0.212671f, 0.71516f, 0.072169f));
  _4391 = min((max(0.01f, _4387) * 2048.0f), _4390);
  _4395 = max(1e-09f, _4390);
  _4405 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_72, _73, 0))).x) * 2.0f;
  _4406 = _4405 * (((_4391 * _4383) / _4395) + (_4363 * _4359));
  _4407 = _4405 * (((_4391 * _4384) / _4395) + (_4363 * _4360));
  _4408 = _4405 * (((_4391 * _4385) / _4395) + (_4363 * _4361));
  _4409 = _renderParams.y;
  if (!(_4409 == 0.0f)) {
    _4413 = saturate(dot(float3(_124, _125, _126), float3(_199, _200, _201)));  // [sem: expr_sat]
    _4418 = (_4413 * _4406);
    _4419 = (_4413 * _4407);
    _4420 = (_4413 * _4408);
  } else {
    _4418 = _4406;
    _4419 = _4407;
    _4420 = _4408;
  }
  _4422 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_72, _73)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4422 * _4418)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4422 * _4419)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4422 * _4420)))))))), (half)(half(1.0f - _4372)));
}
