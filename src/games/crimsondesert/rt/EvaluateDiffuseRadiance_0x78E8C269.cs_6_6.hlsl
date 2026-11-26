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
  float _960;
  float _961;
  float _962;
  float _984;
  float _985;
  float _986;
  float _993;
  float _994;
  float _995;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  int _1001;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  bool _1021;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  int _1204;
  int _1206;
  int _1267;
  int _1268;
  float _1275;
  float _1335;
  float _1336;
  float _1337;
  float _1338;
  int _1344;
  int _1402;
  int _1437;
  float _1438;
  float _1439;
  float _1440;
  float _1441;
  float _1442;
  int _1444;
  float _1663;
  float _1664;
  float _1683;
  float _1684;
  float _1685;
  float _1686;
  float _1687;
  float _1689;
  float _1690;
  float _1691;
  float _1692;
  float _1693;
  float _1694;
  int _1711;
  int _1774;
  int _1775;
  int _1776;
  int _1777;
  int _1803;
  int _1866;
  int _1867;
  int _1868;
  int _1869;
  int _1875;
  int _1876;
  int _1877;
  int _1878;
  int _1879;
  int _1882;
  int _1883;
  int _1884;
  int _1885;
  int _1888;
  int _1889;
  int _1890;
  int _1891;
  int _1892;
  int _1899;
  int _1920;
  int _1926;
  int _1927;
  int _1928;
  int _1929;
  int _1930;
  float _1989;
  float _1990;
  float _1991;
  float _1992;
  int _1993;
  float _2224;
  float _2225;
  float _2226;
  float _2227;
  float _2244;
  float _2245;
  float _2246;
  float _2247;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  bool _2293;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2405;
  float _2406;
  float _2407;
  float _2551;
  float _2552;
  float _2553;
  float _2554;
  half _2555;
  half _2556;
  half _2557;
  half _2558;
  float _2696;
  float _2697;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  half _2704;
  half _2705;
  half _2706;
  half _2707;
  float _2758;
  float _2759;
  float _2760;
  float _2761;
  int _2762;
  int _2763;
  float _2810;
  float _2811;
  float _2812;
  float _2813;
  int _2814;
  int _2815;
  float _2845;
  float _2846;
  float _2847;
  float _2848;
  float _2967;
  float _2968;
  float _2969;
  float _2988;
  float _2989;
  float _2990;
  float _2991;
  float _3073;
  float _3108;
  float _3109;
  float _3110;
  float _3132;
  float _3164;
  float _3188;
  float _3246;
  float _3347;
  float _3348;
  float _3349;
  half _3410;
  half _3411;
  half _3412;
  float _3413;
  float _3463;
  float _3464;
  float _3465;
  float _3569;
  float _3570;
  float _3571;
  float _3572;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3745;
  float _3746;
  float _3747;
  float _3748;
  int _3749;
  int _3750;
  float _3781;
  float _3782;
  float _3783;
  float _3784;
  int _3785;
  int _3786;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3831;
  float _3832;
  float _3833;
  float _3852;
  float _3911;
  float _3969;
  float _4000;
  float _4024;
  float _4078;
  float _4147;
  float _4148;
  float _4149;
  float _4202;
  float _4203;
  float _4204;
  float _4224;
  float _4225;
  float _4226;
  float _4227;
  int _4238;
  int _4296;
  float _4337;
  float _4363;
  float _4364;
  float _4365;
  float _4422;
  float _4423;
  float _4424;
  int _4527;
  int _4585;
  int _4599;
  float _4600;
  float _4601;
  float _4602;
  float _4603;
  float _4604;
  float _4605;
  float _4606;
  float _4607;
  int _4609;
  int _4658;
  int _4721;
  int _4722;
  int _4723;
  int _4724;
  float _4779;
  float _4780;
  float _4781;
  float _4790;
  float _4791;
  float _4792;
  float _4793;
  int _4794;
  float _4975;
  float _4976;
  float _4977;
  float _4978;
  float _4995;
  float _4996;
  float _4997;
  float _5023;
  float _5024;
  float _5025;
  float _5026;
  float _5028;
  float _5029;
  float _5030;
  float _5031;
  float _5060;
  float _5061;
  float _5062;
  float _5086;
  float _5120;
  float _5144;
  float _5209;
  float _5310;
  float _5311;
  float _5312;
  float _5493;
  float _5494;
  float _5495;
  float _5496;
  float _5634;
  float _5635;
  float _5636;
  float _5637;
  float _5638;
  int _5689;
  int _5690;
  float _5691;
  float _5692;
  float _5693;
  float _5694;
  int _5741;
  int _5742;
  float _5743;
  float _5744;
  float _5745;
  float _5746;
  float _5776;
  float _5777;
  float _5778;
  float _5779;
  float _5791;
  float _5792;
  float _5793;
  float _5812;
  float _5894;
  float _5912;
  float _5913;
  float _5914;
  float _5928;
  float _5929;
  float _5930;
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
  float _311;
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
  float _942;
  float _943;
  float _944;
  float _945;
  float _947;
  float _950;
  float _951;
  float _955;
  float _976;
  float _988;
  bool _1008;
  float _1010;
  float _1017;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
  float _1034;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1046;
  float _1047;
  float _1048;
  float _1049;
  float _1051;
  float _1052;
  float _1053;
  float _1054;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float _1076;
  float _1077;
  float _1091;
  float _1092;
  uint2 _1102;
  float _1109;
  float _1121;
  float _1122;
  float _1123;
  float4 _1136;
  float _1161;
  float _1162;
  float _1163;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  float _1174;
  float _1176;
  float _1181;
  float _1188;
  float _1189;
  float4 _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1212;
  float _1226;
  float _1227;
  float _1228;
  float4 _1236;
  float _1237;
  float _1238;
  float _1239;
  int _1246;
  int _1247;
  int _1248;
  int _1261;
  float _1277;
  float _1281;
  float _1283;
  float _1284;
  float _1297;
  float _1298;
  float _1299;
  float _1303;
  float _1304;
  float _1305;
  float _1309;
  float _1310;
  float _1311;
  float _1321;
  float _1342;
  float4 _1346;
  float _1347;
  float _1348;
  float _1349;
  float _1350;
  float _1364;
  float _1365;
  float _1366;
  float4 _1374;
  float _1375;
  float _1376;
  float _1377;
  int _1384;
  int _1385;
  int _1386;
  int _1399;
  float _1407;
  float _1412;
  float _1413;
  float _1414;
  bool _1418;
  bool _1419;
  bool _1420;
  float _1421;
  float _1422;
  float _1423;
  bool _1424;
  bool _1425;
  bool _1426;
  float _1431;
  float _1432;
  float _1433;
  float4 _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1455;
  float _1456;
  float _1457;
  float4 _1465;
  float _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1470;
  float _1471;
  int _1487;
  float _1494;
  float _1495;
  float _1496;
  float _1497;
  float _1506;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1511;
  int _1515;
  int _1516;
  int _1517;
  uint4 _1524;
  float _1541;
  float _1564;
  float _1565;
  float _1566;
  float _1597;
  float _1599;
  float _1606;
  float _1618;
  float _1623;
  float _1624;
  float _1640;
  float _1643;
  float _1646;
  float _1669;
  float _1670;
  float _1674;
  float _1675;
  float _1676;
  int _1677;
  int _1695;
  float _1698;
  float _1702;
  float _1703;
  float _1704;
  float4 _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1731;
  float _1732;
  float _1733;
  float4 _1741;
  float _1742;
  float _1743;
  float _1744;
  int _1751;
  int _1752;
  int _1753;
  int _1766;
  int _1789;
  bool _1793;
  int _1794;
  int _1795;
  int _1796;
  int _1797;
  float _1798;
  float4 _1805;
  float _1806;
  float _1807;
  float _1808;
  float _1809;
  float _1823;
  float _1824;
  float _1825;
  float4 _1833;
  float _1834;
  float _1835;
  float _1836;
  int _1843;
  int _1844;
  int _1845;
  int _1858;
  int _1894;
  int _1900;
  int _1901;
  int _1902;
  int _1914;
  int _1921;
  int _1931;
  uint _1936;
  int _1942;
  uint _1949;
  float _1951;
  float4 _1953;
  float _1954;
  float _1955;
  float _1956;
  float _1982;
  float _1983;
  float _1984;
  int _1995;
  int _1998;
  int _2000;
  int16_t _2003;
  half _2006;
  half _2007;
  half _2008;
  float _2014;
  float _2015;
  float _2016;
  float _2041;
  float _2042;
  float _2043;
  float _2055;
  float _2056;
  float _2057;
  float _2059;
  bool _2061;
  float _2065;
  float _2081;
  float _2082;
  float _2083;
  float _2105;
  float _2108;
  float _2111;
  float _2120;
  float _2121;
  float _2122;
  float _2142;
  float _2145;
  float _2148;
  float _2149;
  float _2153;
  float _2154;
  float _2155;
  float _2167;
  float _2168;
  float _2169;
  float _2174;
  float _2175;
  float _2176;
  float _2181;
  float _2185;
  float _2200;
  float _2210;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  int _2221;
  float _2230;
  float _2255;
  float _2265;
  float _2266;
  float _2267;
  float _2269;
  float _2270;
  float _2282;
  bool _2283;
  float _2297;
  float _2298;
  float _2301;
  float _2322;
  float _2326;
  float _2328;
  float _2332;
  float _2333;
  float _2334;
  float _2338;
  float _2339;
  float _2340;
  float _2342;
  float _2343;
  float _2344;
  float _2346;
  float _2347;
  float _2348;
  float _2350;
  float _2351;
  float _2352;
  float _2364;
  float _2369;
  float _2370;
  float _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2392;
  half4 _2397;
  float _2411;
  float _2412;
  float _2413;
  float _2414;
  float _2415;
  float _2416;
  float _2417;
  float _2419;
  float _2420;
  float _2421;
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
  float _2438;
  float _2439;
  float _2440;
  float _2444;
  float _2448;
  float _2454;
  float _2455;
  float _2456;
  bool _2463;
  float _2469;
  float _2470;
  float _2471;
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
  float _2488;
  float _2489;
  float _2490;
  float _2494;
  float _2498;
  bool _2509;
  float _2510;
  float _2511;
  float _2512;
  int _2513;
  float _2516;
  float _2519;
  float _2520;
  int _2523;
  int _2524;
  uint _2527;
  uint _2528;
  half4 _2545;
  int _2559;
  float4 _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float4 _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2571;
  float4 _2573;
  float _2574;
  float _2575;
  float _2576;
  float _2577;
  float4 _2579;
  float _2580;
  float _2581;
  float _2582;
  float _2583;
  float _2584;
  float _2588;
  float _2592;
  float _2596;
  float _2599;
  float _2600;
  float _2601;
  float _2602;
  float _2603;
  float _2605;
  float _2621;
  float _2625;
  float _2627;
  float _2639;
  float _2643;
  float _2644;
  float _2645;
  float _2646;
  float _2647;
  float _2648;
  float _2651;
  float _2654;
  float _2657;
  float _2659;
  float _2660;
  float _2661;
  float _2662;
  float _2663;
  float _2668;
  float _2681;
  float _2683;
  float _2689;
  float _2709;
  float _2710;
  float _2711;
  float _2713;
  float _2714;
  float _2715;
  float _2717;
  float _2718;
  float _2719;
  float _2721;
  float _2722;
  float _2723;
  float _2727;
  float _2731;
  float _2735;
  float _2737;
  float _2738;
  float _2739;
  bool _2750;
  float _2765;
  float _2766;
  float _2767;
  float _2769;
  float _2770;
  float _2771;
  float _2773;
  float _2774;
  float _2775;
  float _2777;
  float _2778;
  float _2779;
  float _2783;
  float _2787;
  float _2791;
  bool _2802;
  float _2818;
  int _2825;
  int _2826;
  uint _2829;
  uint _2830;
  uint _2849;
  float4 _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float4 _2857;
  float _2858;
  float _2859;
  float _2860;
  float _2861;
  float4 _2863;
  float _2864;
  float _2865;
  float _2866;
  float _2867;
  float4 _2869;
  float _2870;
  float _2871;
  float _2872;
  float _2873;
  float _2874;
  float _2878;
  float _2882;
  float _2886;
  float _2889;
  float _2890;
  float _2891;
  float _2892;
  float _2893;
  float _2895;
  float _2911;
  float _2915;
  float _2917;
  float _2929;
  float _2933;
  float _2934;
  float _2935;
  float _2936;
  float _2937;
  float _2938;
  float _2941;
  float _2944;
  float _2947;
  float _2949;
  float _2954;
  float _2958;
  float _2961;
  float _2962;
  float _2964;
  float _2965;
  float _2975;
  float _2993;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  float _2998;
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
  float _3015;
  float _3016;
  float _3017;
  float _3021;
  float _3025;
  float _3029;
  float _3044;
  float4 _3048;
  float _3053;
  float _3058;
  float _3060;
  float _3067;
  half _3075;
  half _3076;
  half _3077;
  half _3091;
  half _3092;
  half _3093;
  float _3095;
  bool _3096;
  float _3099;
  float _3102;
  float _3103;
  float _3105;
  float _3106;
  float _3113;
  float _3117;
  float _3119;
  float _3123;
  float _3124;
  float _3127;
  float _3134;
  float _3139;
  float _3141;
  float _3149;
  float _3151;
  float _3155;
  float _3156;
  float _3159;
  float _3166;
  float _3171;
  float _3173;
  float _3179;
  float _3180;
  float _3181;
  float _3182;
  float _3190;
  float _3191;
  float _3197;
  float _3202;
  float _3204;
  float _3206;
  float _3208;
  float _3210;
  float _3216;
  float _3217;
  float _3223;
  float2 _3251;
  int _3255;
  float _3268;
  float _3269;
  float _3270;
  float _3271;
  float _3273;
  float _3275;
  float _3279;
  float _3282;
  float _3285;
  float _3291;
  float _3292;
  float _3293;
  float _3312;
  float _3314;
  float _3320;
  float _3328;
  float _3332;
  float _3335;
  float _3341;
  float _3360;
  float _3361;
  float _3362;
  float _3363;
  float _3369;
  float _3371;
  float _3378;
  float _3379;
  float _3380;
  float _3381;
  float _3397;
  bool _3399;
  float _3423;
  float _3425;
  float _3427;
  float _3429;
  float _3431;
  float _3434;
  float _3435;
  float _3439;
  float _3440;
  float _3441;
  float _3442;
  float _3444;
  float _3454;
  float _3457;
  float _3458;
  float _3460;
  float _3461;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3477;
  float _3478;
  float _3479;
  float _3483;
  float _3484;
  float _3485;
  float _3489;
  float _3493;
  bool _3504;
  float _3512;
  float _3513;
  float _3514;
  float _3518;
  float _3522;
  bool _3533;
  float _3535;
  float _3536;
  float _3537;
  float _3538;
  int _3539;
  float _3542;
  float _3545;
  float _3546;
  int _3549;
  int _3550;
  uint _3553;
  uint _3554;
  int _3573;
  float4 _3575;
  float _3576;
  float _3577;
  float _3578;
  float _3579;
  float4 _3581;
  float _3582;
  float _3583;
  float _3584;
  float _3585;
  float4 _3587;
  float _3588;
  float _3589;
  float _3590;
  float _3591;
  float4 _3593;
  float _3594;
  float _3595;
  float _3596;
  float _3597;
  float _3598;
  float _3602;
  float _3606;
  float _3610;
  float _3613;
  float _3614;
  float _3615;
  float _3616;
  float _3617;
  float _3619;
  float _3635;
  float _3639;
  float _3641;
  float _3653;
  float _3657;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3665;
  float _3668;
  float _3671;
  float _3673;
  float _3677;
  float _3682;
  float _3695;
  float _3697;
  float _3703;
  float _3718;
  float _3722;
  float _3726;
  bool _3737;
  float _3754;
  float _3758;
  float _3762;
  bool _3773;
  float _3789;
  int _3796;
  int _3797;
  uint _3800;
  uint _3801;
  float _3822;
  float _3825;
  float _3826;
  float _3828;
  float _3829;
  float _3839;
  float _3853;
  float _3854;
  float _3855;
  float _3859;
  float _3863;
  float _3867;
  float _3882;
  float4 _3886;
  float _3891;
  float _3896;
  float _3898;
  float _3905;
  uint4 _3917;
  float _3923;
  float _3926;
  float _3930;
  float _3931;
  float _3932;
  float _3933;
  float _3951;
  float _3955;
  float _3957;
  float _3960;
  float _3962;
  float _3964;
  float _3971;
  float _3976;
  float _3978;
  float _3986;
  float _3988;
  float _3991;
  float _3993;
  float _3995;
  float _4002;
  float _4007;
  float _4009;
  float _4015;
  float _4016;
  float _4017;
  float _4018;
  float _4025;
  float _4027;
  float _4028;
  float _4034;
  float _4039;
  float _4042;
  float _4049;
  float _4055;
  float2 _4081;
  float _4085;
  float _4095;
  float _4096;
  float _4097;
  float _4116;
  float _4122;
  float _4132;
  float _4135;
  float _4141;
  float _4163;
  float _4165;
  float _4172;
  float _4173;
  float _4174;
  float _4175;
  float _4191;
  float _4205;
  float _4206;
  float _4207;
  float _4211;
  float _4212;
  float _4213;
  float4 _4240;
  float _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4258;
  float _4259;
  float _4260;
  float4 _4268;
  float _4269;
  float _4270;
  float _4271;
  int _4278;
  int _4279;
  int _4280;
  int _4293;
  float _4300;
  float _4301;
  float _4302;
  float _4307;
  float _4308;
  float _4309;
  float _4316;
  float _4320;
  float _4339;
  float _4340;
  bool _4341;
  float4 _4349;
  float _4367;
  float _4372;
  float _4373;
  float _4376;
  float4 _4380;
  float _4385;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4391;
  float _4394;
  float _4395;
  float _4399;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4417;
  int _4433;
  float _4434;
  float _4445;
  float _4446;
  float _4451;
  float _4458;
  int _4469;
  float _4482;
  float _4483;
  float _4486;
  float _4489;
  float _4492;
  float _4493;
  float _4495;
  float _4498;
  float _4500;
  float _4501;
  float _4503;
  float _4504;
  float _4513;
  float _4517;
  float _4520;
  float _4522;
  float _4525;
  float4 _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4533;
  float _4547;
  float _4548;
  float _4549;
  float4 _4557;
  float _4558;
  float _4559;
  float _4560;
  int _4567;
  int _4568;
  int _4569;
  int _4582;
  float _4597;
  float4 _4611;
  float _4612;
  float _4613;
  float _4614;
  float _4615;
  float _4620;
  float _4621;
  float _4622;
  float4 _4630;
  float _4631;
  float _4632;
  float _4633;
  float _4634;
  float _4635;
  float _4636;
  int _4652;
  float4 _4660;
  float _4661;
  float _4662;
  float _4663;
  float _4664;
  float _4678;
  float _4679;
  float _4680;
  float4 _4688;
  float _4689;
  float _4690;
  float _4691;
  int _4698;
  int _4699;
  int _4700;
  int _4713;
  int _4735;
  float _4744;
  float _4747;
  float _4748;
  float4 _4750;
  float _4751;
  float _4752;
  float _4753;
  float _4783;
  float _4784;
  float _4785;
  float _4787;
  float _4788;
  int _4796;
  int _4799;
  int _4801;
  int16_t _4804;
  half _4807;
  half _4808;
  half _4809;
  float _4815;
  float _4816;
  float _4817;
  float _4842;
  float _4843;
  float _4844;
  float _4856;
  float _4857;
  float _4858;
  float _4860;
  bool _4862;
  float _4866;
  float _4903;
  float _4906;
  float _4909;
  float _4937;
  float _4940;
  float _4943;
  float _4944;
  float _4948;
  float _4949;
  float _4950;
  float _4961;
  float _4968;
  float _4969;
  float _4970;
  float _4971;
  int _4972;
  float _4981;
  float _4998;
  float _5002;
  float _5003;
  float _5004;
  float _5007;
  float _5010;
  float _5014;
  float _5015;
  float _5016;
  int _5017;
  float _5043;
  float _5044;
  float _5045;
  float _5047;
  bool _5048;
  float _5051;
  float _5054;
  float _5055;
  float _5057;
  float _5058;
  float _5065;
  float _5069;
  float _5071;
  float _5075;
  float _5077;
  float _5078;
  float _5081;
  float _5088;
  float _5093;
  float _5095;
  float _5103;
  float _5105;
  float _5109;
  float _5111;
  float _5112;
  float _5115;
  float _5122;
  float _5127;
  float _5129;
  float _5135;
  float _5136;
  float _5137;
  float _5138;
  float _5146;
  float _5148;
  float _5149;
  float _5150;
  float _5151;
  float _5153;
  float _5154;
  float _5160;
  float _5165;
  float _5167;
  float _5171;
  float _5179;
  float _5186;
  float2 _5214;
  int _5218;
  float _5231;
  float _5232;
  float _5236;
  float _5238;
  float _5254;
  float _5255;
  float _5256;
  float _5275;
  float _5277;
  float _5283;
  float _5291;
  float _5295;
  float _5298;
  float _5304;
  float _5323;
  float _5324;
  float _5332;
  float _5334;
  float _5341;
  float _5342;
  float _5343;
  float _5344;
  float _5361;
  float _5362;
  float _5363;
  float _5367;
  float _5368;
  float _5369;
  float _5371;
  float _5372;
  float _5373;
  float _5375;
  float _5376;
  float _5377;
  float _5379;
  float _5380;
  float _5381;
  float _5383;
  float _5384;
  float _5385;
  float _5389;
  float _5393;
  float _5399;
  float _5400;
  float _5401;
  bool _5408;
  float _5414;
  float _5415;
  float _5416;
  float _5420;
  float _5421;
  float _5422;
  float _5424;
  float _5425;
  float _5426;
  float _5428;
  float _5429;
  float _5430;
  float _5432;
  float _5433;
  float _5434;
  float _5436;
  float _5437;
  float _5438;
  float _5442;
  float _5446;
  bool _5457;
  int _5458;
  float _5459;
  float _5460;
  float _5461;
  float _5463;
  float _5466;
  float _5469;
  float _5470;
  int _5473;
  int _5474;
  uint _5477;
  uint _5478;
  int _5497;
  float4 _5499;
  float _5500;
  float _5501;
  float _5502;
  float _5503;
  float4 _5505;
  float _5506;
  float _5507;
  float _5508;
  float _5509;
  float4 _5511;
  float _5512;
  float _5513;
  float _5514;
  float _5515;
  float4 _5517;
  float _5518;
  float _5519;
  float _5520;
  float _5521;
  float _5522;
  float _5526;
  float _5530;
  float _5534;
  float _5537;
  float _5538;
  float _5539;
  float _5540;
  float _5541;
  float _5543;
  float _5559;
  float _5563;
  float _5565;
  float _5577;
  float _5581;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5589;
  float _5592;
  float _5595;
  float _5597;
  float _5601;
  float _5606;
  float _5619;
  float _5621;
  float _5627;
  float _5640;
  float _5641;
  float _5642;
  float _5644;
  float _5645;
  float _5646;
  float _5648;
  float _5649;
  float _5650;
  float _5652;
  float _5653;
  float _5654;
  float _5658;
  float _5662;
  float _5666;
  float _5668;
  float _5669;
  float _5670;
  bool _5681;
  float _5696;
  float _5697;
  float _5698;
  float _5700;
  float _5701;
  float _5702;
  float _5704;
  float _5705;
  float _5706;
  float _5708;
  float _5709;
  float _5710;
  float _5714;
  float _5718;
  float _5722;
  bool _5733;
  float _5749;
  int _5756;
  int _5757;
  uint _5760;
  uint _5761;
  float _5782;
  float _5785;
  float _5786;
  float _5788;
  float _5789;
  float _5799;
  float _5814;
  float _5815;
  float _5816;
  float _5820;
  float _5821;
  float _5822;
  float _5824;
  float _5825;
  float _5826;
  float _5828;
  float _5829;
  float _5830;
  float _5832;
  float _5833;
  float _5834;
  float _5836;
  float _5837;
  float _5838;
  float _5842;
  float _5846;
  float _5850;
  float _5865;
  float4 _5869;
  float _5874;
  float _5879;
  float _5881;
  float _5888;
  float _5897;
  float _5898;
  float _5907;
  float _5920;
  float _5932;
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
  if (!((uint)_104 > (uint)11) || !(or(((uint)_104 < (uint)21), (_104 == 107)))) {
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
  if (and((_207 > 0.0f), (_207 < 10000.0f))) {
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
      if (!and(and(and(((int)_287 >= (int)((int)(_250 + -63.0f))), ((int)_287 < (int)((int)(_250 + 63.0f)))), and(((int)_288 >= (int)((int)(_251 + -31.0f))), ((int)_288 < (int)((int)(_251 + 31.0f))))), and(((int)_289 >= (int)((int)(_252 + -63.0f))), ((int)_289 < (int)((int)(_252 + 63.0f)))))) {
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
    _311 = ((float)((int)((int)((uint)(1) << (_305 & 31))))) * _307;
    _312 = -0.0f - _203;
    _313 = -0.0f - _204;
    _314 = -0.0f - _205;
    _318 = min(_207, _311);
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
      if (!and(and(and(((int)_366 >= (int)((int)(_329 + -63.0f))), ((int)_366 < (int)((int)(_329 + 63.0f)))), and(((int)_367 >= (int)((int)(_330 + -31.0f))), ((int)_367 < (int)((int)(_330 + 31.0f))))), and(((int)_368 >= (int)((int)(_331 + -63.0f))), ((int)_368 < (int)((int)(_331 + 63.0f)))))) {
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
    if (and((_384 != -10000), ((int)_384 < (int)4))) {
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
          if (and(and(and(((int)_432 >= (int)((int)(_395 + -63.0f))), ((int)_432 < (int)((int)(_395 + 63.0f)))), and(((int)_433 >= (int)((int)(_396 + -31.0f))), ((int)_433 < (int)((int)(_396 + 31.0f))))), and(((int)_434 >= (int)((int)(_397 + -63.0f))), ((int)_434 < (int)((int)(_397 + 63.0f)))))) {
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
          _474 = and((_470 != 0), ((uint)((int)(_470) + (int)(4)) < (uint)3145729));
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
            if (and(and(and(((int)_525 >= (int)((int)(_488 + -63.0f))), ((int)_525 < (int)((int)(_488 + 63.0f)))), and(((int)_526 >= (int)((int)(_489 + -31.0f))), ((int)_526 < (int)((int)(_489 + 31.0f))))), and(((int)_527 >= (int)((int)(_490 + -63.0f))), ((int)_527 < (int)((int)(_490 + 63.0f)))))) {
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
                    if (or(((uint)_583 > (uint)63), ((uint)((int)(_582) | (int)(_584)) > (uint)127))) {
                      _602 = 0;
                      __branch_chain_580 = true;
                    } else {
                      _596 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_582, _583, ((int)((uint)((uint)(_584)) + (uint)((uint)((int)((int)((uint)((uint)(_551)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                      if (!and((_596 != 0), ((uint)((int)(_596) + (int)(4)) < (uint)3145729))) {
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
                      if (and(((int)_603 < (int)2), (_602 == 0))) {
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
                  if (and(((int)_613 < (int)2), (_612 == 0))) {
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
                if (and(((int)_576 < (int)2), (_612 == 0))) {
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
              if (and((_624 != 0), ((uint)((int)(_624) + (int)(4)) < (uint)3145729))) {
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
                    if (!or(or(or((_693 < 0.0h), or((_726 > 1.1f), (_726 < 0.0f))), or((_692 < 0.0h), or((_727 > 1.1f), (_727 < 0.0f)))), or((_691 < 0.0h), or((_728 > 1.1f), (_728 < 0.0f))))) {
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
                      _900 = or((!(_213.w > 0.0f)), ((_683 & 16777215) == 16777215));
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
        _942 = saturate((_207 * 2.0f) / _311);  // [sem: expr_sat]
        _943 = _942 * _937;
        _944 = _942 * _938;
        _945 = _942 * _939;
        _947 = _exposure3.w;
        _950 = dot(float3(_943, _944, _945), float3(0.212671f, 0.71516f, 0.072169f));
        _951 = min((max(0.0005f, _947) * 512.0f), _950);
        _955 = max(1e-09f, _950);
        _960 = ((_951 * _943) / _955);
        _961 = ((_951 * _944) / _955);
        _962 = ((_951 * _945) / _955);
      } else {
        _960 = 0.0f;
        _961 = 0.0f;
        _962 = 0.0f;
      }
      if (saturate(_219.w) == 0.0f) {
        _976 = (exp2((saturate(saturate(_213.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_207 * _207) * 0.1f) + 1.0f));
        _984 = ((_976 * _213.x) + _960);
        _985 = ((_976 * _213.y) + _961);
        _986 = ((_976 * _213.z) + _962);
      } else {
        _984 = _960;
        _985 = _961;
        _986 = _962;
      }
      _988 = _renderParams2.y;
      _993 = _235;
      _994 = _236;
      _995 = _237;
      _996 = _219.w;
      _997 = _213.x;
      _998 = _213.y;
      _999 = _213.z;
      _1000 = _213.w;
      _1001 = _239;
      _1002 = (_988 * _984);
      _1003 = (_988 * _985);
      _1004 = (_988 * _986);
      _1005 = 1.0f;
      _1006 = _207;
    } else {
      _993 = _235;
      _994 = _236;
      _995 = _237;
      _996 = _219.w;
      _997 = _213.x;
      _998 = _213.y;
      _999 = _213.z;
      _1000 = _213.w;
      _1001 = _239;
      _1002 = 0.0f;
      _1003 = 0.0f;
      _1004 = 0.0f;
      _1005 = 1.0f;
      _1006 = _207;
    }
  } else {
    _993 = 0.0f;
    _994 = 0.0f;
    _995 = 0.0f;
    _996 = 0.0f;
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0;
    _1002 = 0.0f;
    _1003 = 0.0f;
    _1004 = 0.0f;
    _1005 = 0.0f;
    _1006 = 0.0f;
  }
  _1008 = (_1006 > 0.0f);
  _1010 = _lightingParams.z;
  if (and((_169 > (_1010 * 0.875f)), (!_1008))) {
    _1017 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1021 = (_169 < (_1017 * 11585.126f));
  } else {
    _1021 = false;
  }
  _1029 = _diffViewPosAccurate.x;
  _1030 = _diffViewPosAccurate.y;
  _1031 = _diffViewPosAccurate.z;
  _1032 = ((_1006 * _203) + _164) + _1029;
  _1033 = ((_1006 * _204) + _165) + _1030;
  _1034 = ((_1006 * _205) + _166) + _1031;
  _1036 = _viewProjRelativePrev[0].x;
  _1037 = _viewProjRelativePrev[1].x;
  _1038 = _viewProjRelativePrev[2].x;
  _1039 = _viewProjRelativePrev[3].x;
  _1041 = _viewProjRelativePrev[0].y;
  _1042 = _viewProjRelativePrev[1].y;
  _1043 = _viewProjRelativePrev[2].y;
  _1044 = _viewProjRelativePrev[3].y;
  _1046 = _viewProjRelativePrev[0].z;
  _1047 = _viewProjRelativePrev[1].z;
  _1048 = _viewProjRelativePrev[2].z;
  _1049 = _viewProjRelativePrev[3].z;
  _1051 = _viewProjRelativePrev[0].w;
  _1052 = _viewProjRelativePrev[1].w;
  _1053 = _viewProjRelativePrev[2].w;
  _1054 = _viewProjRelativePrev[3].w;
  _1070 = mad(_1049, _1034, mad(_1044, _1033, (_1039 * _1032))) + _1054;
  _1071 = (mad(_1046, _1034, mad(_1041, _1033, (_1036 * _1032))) + _1051) / _1070;
  _1072 = (mad(_1047, _1034, mad(_1042, _1033, (_1037 * _1032))) + _1052) / _1070;
  _1073 = (mad(_1048, _1034, mad(_1043, _1033, (_1038 * _1032))) + _1053) / _1070;
  _1076 = (_1071 * 0.5f) + 0.5f;
  _1077 = 0.5f - (_1072 * 0.5f);
  bool __defer_1020_1090 = false;
  if (_206) {
    if (_1008) {
      __defer_1020_1090 = true;
    } else {
      _1195 = _1006;
      _1196 = _993;
      _1197 = _994;
      _1198 = _995;
      _1199 = _996;
      _1200 = 0.0f;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0;
    }
  } else {
    if (and(_1008, and((_1073 > 0.0f), and(and((_1076 >= 0.0f), (_1076 <= 1.0f)), and((_1077 >= 0.0f), (_1077 <= 1.0f)))))) {
      __defer_1020_1090 = true;
    } else {
      _1195 = _1006;
      _1196 = _993;
      _1197 = _994;
      _1198 = _995;
      _1199 = _996;
      _1200 = 0.0f;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0;
    }
  }
  if (__defer_1020_1090) {
    _1091 = _bufferSizeAndInvSize.x;
    _1092 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_normalDepthPrev_load]
    _1102 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1071 * 0.25f) + 0.25f) * _1091)), ((int)((0.25f - (_1072 * 0.25f)) * _1092)), 0));
    _1109 = _168 / max(1e-07f, (((float)((uint)((uint)(_1102.y & 16777215)))) * 5.960465e-08f));
    if (and((_1073 > 0.0f), and(and((_1076 >= 0.0f), (_1076 <= 1.0f)), and((_1077 >= 0.0f), (_1077 <= 1.0f))))) {
      _1121 = _viewDir.x;
      _1122 = _viewDir.y;
      _1123 = _viewDir.z;
      if (and(((_1109 - dot(float3(_1121, _1122, _1123), float3(_1029, _1030, _1031))) > 0.0f), (abs(_1109 - _1070) < max(0.5f, (_1070 * 0.05f))))) {
        _1136 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1076, _1077), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1136.w >= 0.0f))) {
          _1161 = min(1.0f, ((((float)((uint)((uint)(_1102.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1102.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1102.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1165 = rsqrt(dot(float3(_1161, _1162, _1163), float3(_1161, _1162, _1163)));  // [sem: invLength]
          _1166 = _1165 * _1161;
          _1167 = _1165 * _1162;
          _1168 = _1165 * _1163;
          _1174 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1166, _1167, _1168)) > 0.2f), 1.0f, 0.0f);
          _1176 = saturate(_169 * 0.01f);  // [sem: expr_sat]
          _1181 = _renderParams2.x;
          if (_206) {
            _1184 = _1166;
            _1185 = _1167;
            _1186 = _1168;
            _1187 = 0.8f;
          } else {
            _1184 = _993;
            _1185 = _994;
            _1186 = _995;
            _1187 = _996;
          }
          _1188 = _1181 * _1181;
          _1189 = ((_1174 - (_1174 * _1176)) + _1176) * _1188;
          _1195 = ((_1006 * 0.9999f) * _1181);
          _1196 = _1184;
          _1197 = _1185;
          _1198 = _1186;
          _1199 = _1187;
          _1200 = (_1189 * min(10000.0f, _1136.x));
          _1201 = (_1189 * min(10000.0f, _1136.y));
          _1202 = (_1189 * min(10000.0f, _1136.z));
          _1203 = _1188;
          _1204 = 1;
        } else {
          _1195 = _1006;
          _1196 = _993;
          _1197 = _994;
          _1198 = _995;
          _1199 = _996;
          _1200 = 0.0f;
          _1201 = 0.0f;
          _1202 = 0.0f;
          _1203 = 0.0f;
          _1204 = 0;
        }
      } else {
        _1195 = _1006;
        _1196 = _993;
        _1197 = _994;
        _1198 = _995;
        _1199 = _996;
        _1200 = 0.0f;
        _1201 = 0.0f;
        _1202 = 0.0f;
        _1203 = 0.0f;
        _1204 = 0;
      }
    } else {
      _1195 = _1006;
      _1196 = _993;
      _1197 = _994;
      _1198 = _995;
      _1199 = _996;
      _1200 = 0.0f;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0;
    }
  }
  _1206 = 0;
  int __loop_exit_1205 = -1;
  while(true) {
    _1208 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1206) + (int)(20)))];
    _1209 = _1208.x;
    _1210 = _1208.y;
    _1211 = _1208.z;
    _1212 = _1208.w;
    _1226 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1227 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1228 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1236 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1206) + (int)(36)))];
    _1237 = _1236.x;
    _1238 = _1236.y;
    _1239 = _1236.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1254 = RenoDXSurfelVoxelJitter(float3(((_1226 + _164) * _1212) + _1237, ((_1227 + _165) * _1212) + _1238, ((_1228 + _166) * _1212) + _1239), float2(_74, _75), _177, _frameNumber.x);
    _1246 = (int)(floor(_rndx_surfel_jitter_1254.x));
    _1247 = (int)(floor(_rndx_surfel_jitter_1254.y));
    _1248 = (int)(floor(_rndx_surfel_jitter_1254.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (and(and(and(((int)_1246 >= (int)((int)(_1209 + -63.0f))), ((int)_1246 < (int)((int)(_1209 + 63.0f)))), and(((int)_1247 >= (int)((int)(_1210 + -31.0f))), ((int)_1247 < (int)((int)(_1210 + 31.0f))))), and(((int)_1248 >= (int)((int)(_1211 + -63.0f))), ((int)_1248 < (int)((int)(_1211 + 63.0f)))))) {
      __loop_exit_1205 = 0;
      break;
    } else {
      _1261 = (int)(_1206) + (int)(1);
      if ((uint)_1261 < (uint)8) {
        _1206 = _1261;
        continue;
      } else {
        _1267 = -10000;
        _1268 = -10000;
      }
    }
    __loop_exit_1205 = 1;
    break;
    break;
  }
  if (__loop_exit_1205 == 0) {
    _1267 = (_1246 & 127);
    _1268 = _1206;
  }
  if (!(_1267 == -10000)) {
    _1275 = ((float)((int)((int)((uint)(1) << (_1268 & 31)))));
  } else {
    _1275 = 1.0f;
  }
  _1277 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1281 = select(_194, (((frac(frac(dot(float2(((_177 * 32.665f) + _74), ((_177 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1275) * _1277), 0.0f);
  if (_1021) {
    _1283 = _1010 * 1.3434899f;
    _1284 = -0.0f - _1283;
    if (and(and((_166 > _1284), (_166 < _1283)), and(and((_164 > _1284), (_164 < _1283)), and((_165 > _1284), (_165 < _1283))))) {
      _1297 = 1.0f / _203;
      _1298 = 1.0f / _204;
      _1299 = 1.0f / _205;
      _1303 = _1297 * (_1284 - _164);
      _1304 = _1298 * (_1284 - _165);
      _1305 = _1299 * (_1284 - _166);
      _1309 = _1297 * (_1283 - _164);
      _1310 = _1298 * (_1283 - _165);
      _1311 = _1299 * (_1283 - _166);
      _1321 = min(min(max(_1303, _1309), max(_1304, _1310)), max(_1305, _1311));
      if (and((_1321 > 0.0f), and((_1321 >= 0.0f), (max(max(min(_1303, _1309), min(_1304, _1310)), min(_1305, _1311)) <= _1321)))) {
        _1335 = _1321;
        _1336 = ((_1321 * _203) + _164);
        _1337 = ((_1321 * _204) + _165);
        _1338 = ((_1321 * _205) + _166);
      } else {
        _1335 = 0.0f;
        _1336 = _164;
        _1337 = _165;
        _1338 = _166;
      }
    } else {
      _1335 = 0.0f;
      _1336 = _164;
      _1337 = _165;
      _1338 = _166;
    }
    _1342 = select(and((_1195 > 0.0f), (_1203 >= 1.0f)), _1195, 256.0f);
    _1344 = 0;
    while(true) {
      _1346 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1344) + (int)(20)))];
      _1347 = _1346.x;
      _1348 = _1346.y;
      _1349 = _1346.z;
      _1350 = _1346.w;
      _1364 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1365 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1366 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1374 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1344) + (int)(36)))];
      _1375 = _1374.x;
      _1376 = _1374.y;
      _1377 = _1374.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1392 = RenoDXSurfelVoxelJitter(float3(((_1364 + _1336) * _1350) + _1375, ((_1365 + _1337) * _1350) + _1376, ((_1366 + _1338) * _1350) + _1377), float2(_74, _75), _177, _frameNumber.x);
      _1384 = (int)(floor(_rndx_surfel_jitter_1392.x));
      _1385 = (int)(floor(_rndx_surfel_jitter_1392.y));
      _1386 = (int)(floor(_rndx_surfel_jitter_1392.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_1384 >= (int)((int)(_1347 + -63.0f))), ((int)_1384 < (int)((int)(_1347 + 63.0f)))), and(((int)_1385 >= (int)((int)(_1348 + -31.0f))), ((int)_1385 < (int)((int)(_1348 + 31.0f))))), and(((int)_1386 >= (int)((int)(_1349 + -63.0f))), ((int)_1386 < (int)((int)(_1349 + 63.0f)))))) {
        _1399 = (int)(_1344) + (int)(1);
        if ((uint)_1399 < (uint)8) {
          _1344 = _1399;
          continue;
        } else {
          _1402 = -10000;
        }
      } else {
        _1402 = _1344;
      }
      break;
      break;
    }
    if (!or((_1402 == -10000), ((int)_1402 > (int)4))) {
      _1407 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
      _1412 = _1336 + (_1281 * _203);
      _1413 = _1337 + (_1281 * _204);
      _1414 = _1338 + (_1281 * _205);
      _1418 = (_203 == 0.0f);
      _1419 = (_204 == 0.0f);
      _1420 = (_205 == 0.0f);
      _1421 = select(_1418, 0.0f, (1.0f / _203));
      _1422 = select(_1419, 0.0f, (1.0f / _204));
      _1423 = select(_1420, 0.0f, (1.0f / _205));
      _1424 = (_203 > 0.0f);
      _1425 = (_204 > 0.0f);
      _1426 = (_205 > 0.0f);
      _1431 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1432 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1433 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1342 > 0.0f) {
        _1437 = 0;
        _1438 = 0.0f;
        _1439 = 0.0f;
        _1440 = _1414;
        _1441 = _1413;
        _1442 = _1412;
        int __loop_exit_1436 = -1;
        [loop]
        do {
          _1444 = 0;
          int __loop_exit_1443 = -1;
          while(true) {
            _1446 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1444) + (int)(20)))];
            _1447 = _1446.x;
            _1448 = _1446.y;
            _1449 = _1446.z;
            _1450 = _1446.w;
            _1455 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1456 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1457 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1465 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1444) + (int)(36)))];
            _1466 = _1465.x;
            _1467 = _1465.y;
            _1468 = _1465.z;
            _1469 = ((_1455 + _1442) * _1450) + _1466;
            _1470 = ((_1456 + _1441) * _1450) + _1467;
            _1471 = ((_1457 + _1440) * _1450) + _1468;
            bool __defer_1443_1486 = false;
            if (!(and((_1471 >= (_1449 + -63.0f)), and((_1469 >= (_1447 + -63.0f)), (_1470 >= (_1448 + -31.0f))))) || ((and((_1471 >= (_1449 + -63.0f)), and((_1469 >= (_1447 + -63.0f)), (_1470 >= (_1448 + -31.0f))))) && (!(and((_1471 < (_1449 + 63.0f)), and((_1469 < (_1447 + 63.0f)), (_1470 < (_1448 + 31.0f)))))))) {
              __defer_1443_1486 = true;
            } else {
              __loop_exit_1443 = 0;
              break;
            }
            if (__defer_1443_1486) {
              _1487 = (int)(_1444) + (int)(1);
              if ((int)_1487 < (int)8) {
                _1444 = _1487;
                continue;
              } else {
                _1689 = _1439;
                _1690 = _1440;
                _1691 = _1441;
                _1692 = _1442;
                _1693 = _1438;
                _1694 = -10000.0f;
              }
            }
            break;
          }
          if (__loop_exit_1443 == 0) {
            if (_1444 == -10000) {
              _1683 = _1439;
              _1684 = _1440;
              _1685 = _1441;
              _1686 = _1442;
              _1687 = _1438;
              _1689 = _1683;
              _1690 = _1684;
              _1691 = _1685;
              _1692 = _1686;
              _1693 = _1687;
              _1694 = -10000.0f;
            } else {
              _1494 = (float)((int)((int)((uint)(1) << (_1444 & 31))));
              _1495 = _1494 * _1277;
              _1496 = 1.0f / _1494;
              _1497 = _1407 * 0.0078125f;
              _1506 = _1496 * ((_1442 * _1497) + _1431);
              _1507 = _1496 * (((_1407 * 0.015625f) * _1441) + _1432);
              _1508 = _1496 * ((_1440 * _1497) + _1433);
              _1509 = _1506 * 64.0f;
              _1510 = _1507 * 32.0f;
              _1511 = _1508 * 64.0f;
              _1515 = (int)(floor(_1509));
              _1516 = (int)(floor(_1510));
              _1517 = (int)(floor(_1511));
              // [sem: _3__36__0__0__g_axisAlignedDistance_load]
              _1524 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1515 & 63), (_1516 & 31), ((int)(_1517 & 63) | (int)((int)(_1444) << 6)), 0));
              _1541 = saturate(((float)((uint)((uint)((uint)((uint)(_1524.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
              _1564 = _1509 - ((float)((int)(_1515)));
              _1565 = _1510 - ((float)((int)(_1516)));
              _1566 = _1511 - ((float)((int)(_1517)));
              _1597 = max(((_1495 * 0.5f) * min(min(select(_1418, 999999.0f, ((select(_1424, 1.0f, 0.0f) - frac(_1506 * 256.0f)) * _1421)), select(_1419, 999999.0f, ((select(_1425, 1.0f, 0.0f) - frac(_1507 * 128.0f)) * _1422))), select(_1420, 999999.0f, ((select(_1426, 1.0f, 0.0f) - frac(_1508 * 256.0f)) * _1423)))), ((_1495 * 2.0f) * min(min(select(_1418, 999999.0f, (select(_1424, ((0.01f - _1564) + ((float)((uint)((uint)(((uint)((uint)(_1524.x)) >> 4) & 15))))), ((0.99f - _1564) - ((float)((uint)((uint)(_1524.x & 15)))))) * _1421)), select(_1419, 999999.0f, (select(_1425, ((0.01f - _1565) + ((float)((uint)((uint)(((uint)((uint)(_1524.y)) >> 4) & 15))))), ((0.99f - _1565) - ((float)((uint)((uint)(_1524.y & 15)))))) * _1422))), select(_1420, 999999.0f, (select(_1426, ((0.01f - _1566) + ((float)((uint)((uint)(((uint)((uint)(_1524.z)) >> 4) & 15))))), ((0.99f - _1566) - ((float)((uint)((uint)(_1524.z & 15)))))) * _1423)))));
              _1599 = (float)((bool)(_1541 > 0.0f));
              if (or(((uint)_1437 < (uint)16), (_1439 < min(32.0f, (_1495 * 32.0f))))) {
                _1606 = frac(_1508);
                // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                _1618 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1506, _1507, (((((float)((uint)((uint)((uint)(_1444)) * (uint)(130)))) + 1.0f) + ((select((_1606 < 0.0f), 1.0f, 0.0f) + _1606) * 128.0f)) * 0.00096153846f)), 0.0f);
                _1623 = _1439 * 0.01f;
                _1624 = 1.0f / _1495;
                _1640 = _1618.x / (((max(((_1495 * 0.53033f) * saturate((_1439 * 0.5f) + 0.5f)), _1623) - _1623) * saturate(((max(1.0f, (_1624 * 0.5f)) * _1624) * min(_1439, max(0.0f, (_1342 - _1439)))) + -1.0f)) + _1623);
                _1643 = saturate(1.0f - (_1640 * _1640));  // [sem: expr_sat]
                _1646 = saturate((_1643 * _1599) + _1438);  // [sem: expr_sat]
                if (!or(((int)_1444 > (int)2), (_1618.x > _1495))) {
                  _1663 = _1646;  // [sem: expr_sat]
                  _1664 = min(_1597, (select((_1643 > 0.0f), 0.125f, 1.0f) * _1618.x));
                } else {
                  _1663 = _1646;  // [sem: expr_sat]
                  _1664 = _1597;
                }
              } else {
                if (!((_1524.w & 1) == 0)) {
                  _1663 = saturate((_1599 * 0.5f) + _1438);  // [sem: expr_sat]
                  _1664 = _1597;
                } else {
                  _1663 = _1438;  // [sem: expr_sat]
                  _1664 = _1597;
                }
              }
              if (!(_1663 >= 0.5f)) {
                _1669 = max(_1664, (_1277 * 0.05f));
                _1670 = _1669 + _1439;
                _1674 = (_1669 * _203) + _1442;
                _1675 = (_1669 * _204) + _1441;
                _1676 = (_1669 * _205) + _1440;
                _1677 = (int)(_1437) + (int)(1);
                if (and(((uint)_1677 < (uint)192), (_1670 < _1342))) {
                  _1437 = _1677;
                  _1438 = _1663;
                  _1439 = _1670;
                  _1440 = _1676;
                  _1441 = _1675;
                  _1442 = _1674;
                  continue;
                } else {
                  _1683 = _1670;
                  _1684 = _1676;
                  _1685 = _1675;
                  _1686 = _1674;
                  _1687 = _1663;
                  _1689 = _1683;
                  _1690 = _1684;
                  _1691 = _1685;
                  _1692 = _1686;
                  _1693 = _1687;
                  _1694 = -10000.0f;
                }
              } else {
                __loop_exit_1436 = 0;
                break;
              }
            }
          }
          break;
        } while (true);
        if (__loop_exit_1436 == 0) {
          _1689 = _1439;
          _1690 = _1440;
          _1691 = _1441;
          _1692 = _1442;
          _1693 = _1541;
          _1694 = ((float)((int)(_1444)));
        }
      } else {
        _1689 = 0.0f;
        _1690 = _1414;
        _1691 = _1413;
        _1692 = _1412;
        _1693 = 0.0f;
        _1694 = -10000.0f;
      }
      _1695 = (int)(_1694);
      if ((uint)_1695 < (uint)8) {
        _1698 = _1277 * 0.5f;
        _1702 = _1692 - (_1698 * _203);
        _1703 = _1691 - (_1698 * _204);
        _1704 = _1690 - (_1698 * _205);
        if ((int)_1695 < (int)6) {
          _1711 = 0;
          int __loop_exit_1710 = -1;
          while(true) {
            _1713 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1711) + (int)(20)))];
            _1714 = _1713.x;
            _1715 = _1713.y;
            _1716 = _1713.z;
            _1717 = _1713.w;
            _1731 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1732 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1741 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1711) + (int)(36)))];
            _1742 = _1741.x;
            _1743 = _1741.y;
            _1744 = _1741.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1759 = RenoDXSurfelVoxelJitterInPlane(float3(((_1731 + _1702) * _1717) + _1742, ((_1732 + _1703) * _1717) + _1743, ((_1733 + _1704) * _1717) + _1744), float2(_74, _75), _177, _frameNumber.x, float3(_203, _204, _205));
            _1751 = (int)(floor(_rndx_surfel_jitter_1759.x));
            _1752 = (int)(floor(_rndx_surfel_jitter_1759.y));
            _1753 = (int)(floor(_rndx_surfel_jitter_1759.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_1751 >= (int)((int)(_1714 + -63.0f))), ((int)_1751 < (int)((int)(_1714 + 63.0f)))), and(((int)_1752 >= (int)((int)(_1715 + -31.0f))), ((int)_1752 < (int)((int)(_1715 + 31.0f))))), and(((int)_1753 >= (int)((int)(_1716 + -63.0f))), ((int)_1753 < (int)((int)(_1716 + 63.0f)))))) {
              __loop_exit_1710 = 0;
              break;
            } else {
              _1766 = (int)(_1711) + (int)(1);
              if ((uint)_1766 < (uint)8) {
                _1711 = _1766;
                continue;
              } else {
                _1774 = -10000;
                _1775 = -10000;
                _1776 = -10000;
                _1777 = -10000;
              }
            }
            __loop_exit_1710 = 1;
            break;
            break;
          }
          if (__loop_exit_1710 == 0) {
            _1774 = (_1751 & 127);
            _1775 = (_1752 & 63);
            _1776 = (_1753 & 127);
            _1777 = _1711;
          }
          if (!((uint)_1777 > (uint)5)) {
            _1789 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1774, _1775, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1777)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1776)))), 0)))).x) & 4194303;
            _1793 = and((_1789 != 0), ((uint)((int)(_1789) + (int)(4)) < (uint)3145729));
            _1794 = select(_1793, _1774, -10000);
            _1795 = select(_1793, _1775, -10000);
            _1796 = select(_1793, _1776, -10000);
            _1797 = select(_1793, _1777, -10000);
            _1798 = _1698 * ((float)((int)((int)((uint)(1) << (_1777 & 31)))));
            _1803 = 0;
            int __loop_exit_1802 = -1;
            while(true) {
              _1805 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1803) + (int)(20)))];
              _1806 = _1805.x;
              _1807 = _1805.y;
              _1808 = _1805.z;
              _1809 = _1805.w;
              _1823 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1824 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1825 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1833 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1803) + (int)(36)))];
              _1834 = _1833.x;
              _1835 = _1833.y;
              _1836 = _1833.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1851 = RenoDXSurfelVoxelJitterInPlane(float3((((_1702 - _1798) + _1823) * _1809) + _1834, (((_1703 - _1798) + _1824) * _1809) + _1835, (((_1704 - _1798) + _1825) * _1809) + _1836), float2(_74, _75), _177, _frameNumber.x, float3(_203, _204, _205));
              _1843 = (int)(floor(_rndx_surfel_jitter_1851.x));
              _1844 = (int)(floor(_rndx_surfel_jitter_1851.y));
              _1845 = (int)(floor(_rndx_surfel_jitter_1851.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_1843 >= (int)((int)(_1806 + -63.0f))), ((int)_1843 < (int)((int)(_1806 + 63.0f)))), and(((int)_1844 >= (int)((int)(_1807 + -31.0f))), ((int)_1844 < (int)((int)(_1807 + 31.0f))))), and(((int)_1845 >= (int)((int)(_1808 + -63.0f))), ((int)_1845 < (int)((int)(_1808 + 63.0f)))))) {
                __loop_exit_1802 = 0;
                break;
              } else {
                _1858 = (int)(_1803) + (int)(1);
                if ((uint)_1858 < (uint)8) {
                  _1803 = _1858;
                  continue;
                } else {
                  _1866 = -10000;
                  _1867 = -10000;
                  _1868 = -10000;
                  _1869 = -10000;
                }
              }
              __loop_exit_1802 = 1;
              break;
              break;
            }
            if (__loop_exit_1802 == 0) {
              _1866 = (_1843 & 127);
              _1867 = (_1844 & 63);
              _1868 = (_1845 & 127);
              _1869 = _1803;
            }
            if (!((uint)_1869 > (uint)5)) {
              if (_1789 == 0) {
                _1875 = 0;
                _1876 = _1797;
                _1877 = _1796;
                _1878 = _1795;
                _1879 = _1794;
                while(true) {
                  _1888 = 0;
                  _1889 = _1876;
                  _1890 = _1877;
                  _1891 = _1878;
                  _1892 = _1879;
                  while(true) {
                    _1899 = 0;
                    while(true) {
                      _1900 = (int)(_1899) + (int)(_1866);
                      _1901 = (int)(_1888) + (int)(_1867);
                      _1902 = (int)(_1875) + (int)(_1868);
                      bool __branch_chain_1898;
                      if (or(((uint)_1901 > (uint)63), ((uint)((int)(_1900) | (int)(_1902)) > (uint)127))) {
                        _1920 = 0;
                        __branch_chain_1898 = true;
                      } else {
                        _1914 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1900, _1901, ((int)((uint)((uint)(_1902)) + (uint)((uint)((int)((int)((uint)((uint)(_1869)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                        if (!and((_1914 != 0), ((uint)((int)(_1914) + (int)(4)) < (uint)3145729))) {
                          _1920 = _1914;
                          __branch_chain_1898 = true;
                        } else {
                          _1926 = _1900;
                          _1927 = _1901;
                          _1928 = _1902;
                          _1929 = _1869;
                          _1930 = _1914;
                          __branch_chain_1898 = false;
                        }
                      }
                      if (__branch_chain_1898) {
                        _1921 = (int)(_1899) + (int)(1);
                        if (and(((int)_1921 < (int)2), (_1920 == 0))) {
                          _1899 = _1921;
                          continue;
                        } else {
                          _1926 = _1892;
                          _1927 = _1891;
                          _1928 = _1890;
                          _1929 = _1889;
                          _1930 = _1920;
                        }
                      }
                      break;
                      break;
                    }
                    _1931 = (int)(_1888) + (int)(1);
                    if (and(((int)_1931 < (int)2), (_1930 == 0))) {
                      _1888 = _1931;
                      _1889 = _1929;
                      _1890 = _1928;
                      _1891 = _1927;
                      _1892 = _1926;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1894 = (int)(_1875) + (int)(1);
                  if (and(((int)_1894 < (int)2), (_1930 == 0))) {
                    _1875 = _1894;
                    _1876 = _1929;
                    _1877 = _1928;
                    _1878 = _1927;
                    _1879 = _1926;
                    continue;
                  }
                  _1882 = _1929;
                  _1883 = _1928;
                  _1884 = _1927;
                  _1885 = _1926;
                  break;
                }
              } else {
                _1882 = _1797;
                _1883 = _1796;
                _1884 = _1795;
                _1885 = _1794;
              }
              if ((uint)_1882 < (uint)6) {
                _1936 = (uint)((uint)(_1882)) * (uint)(130);
                _1942 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1885, _1884, ((int)((uint)((uint)((int)(_1936) | (int)(1))) + (uint)((uint)(_1883)))), 0)))).x) & 4194303;
                if (and((_1942 != 0), ((uint)((int)(_1942) + (int)(4)) < (uint)3145729))) {
                  _1949 = (uint)(1) << (_1882 & 31);
                  _1951 = ((float)((int)(_1949))) * _1277;
                  _1953 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1882)) + (uint)(20)))];
                  _1954 = _1953.x;
                  _1955 = _1953.y;
                  _1956 = _1953.z;
                  _1982 = _viewPos.x;
                  _1983 = _viewPos.y;
                  _1984 = _viewPos.z;
                  _1989 = 0.0f;
                  _1990 = 0.0f;
                  _1991 = 0.0f;
                  _1992 = 0.0f;
                  _1993 = 0;
                  while(true) {
                    _1995 = (int)((int)(_1942) + (int)(-1)) + (int)(_1993);
                    _1998 = __3__37__0__0__g_surfelDataBuffer[_1995]._baseColor;
                    _2000 = __3__37__0__0__g_surfelDataBuffer[_1995]._normal;
                    _2003 = __3__37__0__0__g_surfelDataBuffer[_1995]._radius;
                    if (!(_1998 == 0)) {
                      _2006 = __3__37__0__0__g_surfelDataBuffer[_1995]._radiance.z;
                      _2007 = __3__37__0__0__g_surfelDataBuffer[_1995]._radiance.y;
                      _2008 = __3__37__0__0__g_surfelDataBuffer[_1995]._radiance.x;
                      _2014 = (float)((uint)((uint)(_1998 & 255)));
                      _2015 = (float)((uint)((uint)(((uint)((uint)(_1998)) >> 8) & 255)));
                      _2016 = (float)((uint)((uint)(((uint)((uint)(_1998)) >> 16) & 255)));
                      _2041 = select(((_2014 * 0.003921569f) < 0.04045f), (_2014 * 0.000303527f), exp2(log2((_2014 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2042 = select(((_2015 * 0.003921569f) < 0.04045f), (_2015 * 0.000303527f), exp2(log2((_2015 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2043 = select(((_2016 * 0.003921569f) < 0.04045f), (_2016 * 0.000303527f), exp2(log2((_2016 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2055 = (((float)((uint)((uint)(_2000 & 255)))) * 0.007874016f) + -1.0f;
                      _2056 = (((float)((uint)((uint)(((uint)((uint)(_2000)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                      _2057 = (((float)((uint)((uint)(((uint)((uint)(_2000)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                      _2059 = rsqrt(dot(float3(_2055, _2056, _2057), float3(_2055, _2056, _2057)));  // [sem: invLength]
                      _2061 = ((_2000 & 16777215) == 0);
                      _2065 = (_1951 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2003 & 255))));
                      _2081 = (((((float)((uint)((uint)((uint)((uint)(_1998)) >> 24)))) * 0.003937008f) + -0.5f) * _1951) + ((((_1954 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1885)) + (uint)(64)) - (uint)((uint)((int)(_1954))))) & 127)))) * _1951) - _1982);
                      _2082 = (((((float)((uint)((uint)((uint)((uint)(_2000)) >> 24)))) * 0.003937008f) + -0.5f) * _1951) + ((((_1955 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1884)) + (uint)(32)) - (uint)((uint)((int)(_1955))))) & 63)))) * _1951) - _1983);
                      _2083 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2003) >> 8)))) * 0.003937008f) + -0.5f) * _1951) + ((((_1956 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1883)) + (uint)(64)) - (uint)((uint)((int)(_1956))))) & 127)))) * _1951) - _1984);
                      if (!or(or(or((_2008 < 0.0h), or((_2041 > 1.1f), (_2041 < 0.0f))), or((_2007 < 0.0h), or((_2042 > 1.1f), (_2042 < 0.0f)))), or((_2006 < 0.0h), or((_2043 > 1.1f), (_2043 < 0.0f))))) {
                        _2105 = -0.0f - _205;
                        _2108 = -0.0f - _204;
                        _2111 = -0.0f - _203;
                        _2120 = -0.0f - min(0.0f, (-0.0f - float(_2008)));
                        _2121 = -0.0f - min(0.0f, (-0.0f - float(_2007)));
                        _2122 = -0.0f - min(0.0f, (-0.0f - float(_2006)));
                        _2142 = ((-0.0f - _1336) - (_1689 * _203)) + _2081;
                        _2145 = ((-0.0f - _1337) - (_1689 * _204)) + _2082;
                        _2148 = ((-0.0f - _1338) - (_1689 * _205)) + _2083;
                        _2149 = dot(float3(_2142, _2145, _2148), float3(_2111, _2108, _2105));
                        _2153 = _2142 - (_2149 * _2111);
                        _2154 = _2145 - (_2149 * _2108);
                        _2155 = _2148 - (_2149 * _2105);
                        _2167 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2168 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2169 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2174 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2175 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2176 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2181 = 1.0f / ((float)((uint)((uint)(_1949))));
                        _2185 = frac(((_2169 * _2083) + _2176) * _2181);
                        _2200 = _exposure3.w;
                        _2210 = select(((int)_1882 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2111, _2108, _2105), float3(select(_2061, _2111, (_2059 * _2055)), select(_2061, _2108, (_2059 * _2056)), select(_2061, _2105, (_2059 * _2057))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2153, _2154, _2155), float3(_2153, _2154, _2155)) < ((_2065 * _2065) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2167 * _2081) + _2174) * _2181), (((_2168 * _2082) + _2175) * _2181), (((((float)((uint)((uint)(_1936)))) + 1.0f) + ((select((_2185 < 0.0f), 1.0f, 0.0f) + _2185) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1951 * 0.25f) * (saturate((dot(float3(_2120, _2121, _2122), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2200) + 1.0f)))))));
                        _2217 = (((((_2042 * 0.33951f) + (_2041 * 0.61312f)) + (_2043 * 0.04737f)) * _2120) * _2210) + _1989;
                        _2218 = (((((_2042 * 0.91636f) + (_2041 * 0.0702f)) + (_2043 * 0.01345f)) * _2121) * _2210) + _1990;
                        _2219 = (((((_2042 * 0.10958f) + (_2041 * 0.02062f)) + (_2043 * 0.8698f)) * _2122) * _2210) + _1991;
                        _2220 = _2210 + _1992;
                        _2221 = (int)(_1993) + (int)(1);
                        if ((uint)_2221 < (uint)4) {
                          _1989 = _2217;
                          _1990 = _2218;
                          _1991 = _2219;
                          _1992 = _2220;
                          _1993 = _2221;
                          continue;
                        } else {
                          _2224 = _2217;
                          _2225 = _2218;
                          _2226 = _2219;
                          _2227 = _2220;
                        }
                      } else {
                        _2224 = _1989;
                        _2225 = _1990;
                        _2226 = _1991;
                        _2227 = _1992;
                      }
                    } else {
                      _2224 = _1989;
                      _2225 = _1990;
                      _2226 = _1991;
                      _2227 = _1992;
                    }
                    break;
                    break;
                  }
                  if (_2227 > 0.0f) {
                    _2230 = 1.0f / _2227;
                    _2244 = 1.0f;
                    _2245 = (-0.0f - min(0.0f, (-0.0f - (_2224 * _2230))));
                    _2246 = (-0.0f - min(0.0f, (-0.0f - (_2225 * _2230))));
                    _2247 = (-0.0f - min(0.0f, (-0.0f - (_2226 * _2230))));
                  } else {
                    _2244 = 0.0f;
                    _2245 = _2224;
                    _2246 = _2225;
                    _2247 = _2226;
                  }
                } else {
                  _2244 = 0.0f;
                  _2245 = 0.0f;
                  _2246 = 0.0f;
                  _2247 = 0.0f;
                }
              } else {
                _2244 = 0.0f;
                _2245 = 0.0f;
                _2246 = 0.0f;
                _2247 = 0.0f;
              }
            } else {
              _2244 = 1.0f;
              _2245 = 0.0f;
              _2246 = 0.0f;
              _2247 = 0.0f;
            }
          } else {
            _2244 = 1.0f;
            _2245 = 0.0f;
            _2246 = 0.0f;
            _2247 = 0.0f;
          }
        } else {
          _2244 = 1.0f;
          _2245 = 0.0f;
          _2246 = 0.0f;
          _2247 = 0.0f;
        }
        _2255 = saturate((_1689 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1402 & 31))))) * _1277)) * _2244;
        _2265 = -0.0f - min(0.0f, (-0.0f - (_2245 * _2255)));
        _2266 = -0.0f - min(0.0f, (-0.0f - (_2246 * _2255)));
        _2267 = -0.0f - min(0.0f, (-0.0f - (_2247 * _2255)));
        _2269 = select(((int)_1695 > (int)-1), 1.0f, 0.0f);
        _2270 = max(1e-06f, _1689);
        if (_2270 > 0.0f) {
          _2275 = (_2270 + _1335);
          _2276 = _2265;
          _2277 = _2266;
          _2278 = _2267;
          _2279 = _2269;
        } else {
          _2275 = _2270;
          _2276 = _2265;
          _2277 = _2266;
          _2278 = _2267;
          _2279 = _2269;
        }
      } else {
        _2275 = 0.0f;
        _2276 = 0.0f;
        _2277 = 0.0f;
        _2278 = 0.0f;
        _2279 = _1693;
      }
    } else {
      _2275 = 0.0f;
      _2276 = 0.0f;
      _2277 = 0.0f;
      _2278 = 0.0f;
      _2279 = 0.0f;
    }
  } else {
    _2275 = _1006;
    _2276 = _1002;
    _2277 = _1003;
    _2278 = _1004;
    _2279 = _1005;
  }
  _2282 = saturate(5.0000005f - (_169 * 0.019531252f));  // [sem: expr_sat]
  _2283 = (_1204 != 0);
  if (and((_1203 > 0.0f), and((_1195 > 0.0f), _2283))) {
    if (!(_1195 < _2275)) {
      _2293 = (_2275 <= 0.0f);
    } else {
      _2293 = true;
    }
  } else {
    _2293 = false;
  }
  _2297 = saturate(max(select(_2293, 1.0f, 0.0f), (1.0f - _2282)));  // [sem: expr_sat]
  _2298 = _2297 * _1203;
  _2301 = min(_2282, saturate(1.0f - _2298));
  if (!(_2279 == 0.0f)) {
    _2316 = ((_2301 * _2276) + (_2297 * _1200));
    _2317 = ((_2301 * _2277) + (_2297 * _1201));
    _2318 = ((_2301 * _2278) + (_2297 * _1202));
    _2319 = ((_2301 * _2279) + _2298);
  } else {
    _2316 = _1200;
    _2317 = _1201;
    _2318 = _1202;
    _2319 = _1203;
  }
  _2322 = 1.0f / max(1e-06f, (_2301 + _2297));
  _2326 = _2322 * ((_2301 * _2275) + (_2297 * _1195));
  _2328 = _2322 * _2297;
  _2332 = (_2326 * _203) + _164;
  _2333 = (_2326 * _204) + _165;
  _2334 = (_2326 * _205) + _166;
  [branch]
  if (!(_2326 <= 0.0f)) {
    _2338 = _viewProjRelative[0].x;
    _2339 = _viewProjRelative[1].x;
    _2340 = _viewProjRelative[3].x;
    _2342 = _viewProjRelative[0].y;
    _2343 = _viewProjRelative[1].y;
    _2344 = _viewProjRelative[3].y;
    _2346 = _viewProjRelative[0].z;
    _2347 = _viewProjRelative[1].z;
    _2348 = _viewProjRelative[3].z;
    _2350 = _viewProjRelative[0].w;
    _2351 = _viewProjRelative[1].w;
    _2352 = _viewProjRelative[3].w;
    _2364 = mad(_2348, _2334, mad(_2344, _2333, (_2340 * _2332))) + _2352;
    _2369 = (((mad(_2346, _2334, mad(_2342, _2333, (_2338 * _2332))) + _2350) / _2364) * 0.5f) + 0.5f;
    _2370 = 0.5f - (((mad(_2347, _2334, mad(_2343, _2333, (_2339 * _2332))) + _2351) / _2364) * 0.5f);
    if (and(and((_2369 >= 0.0f), (_2369 <= 1.0f)), and((_2370 >= 0.0f), (_2370 <= 1.0f)))) {
      _2379 = _viewProjRelative[2].w;
      _2380 = _viewProjRelative[2].z;
      _2381 = _viewProjRelative[2].y;
      _2382 = _viewProjRelative[2].x;
      if (and(_2283, (((mad(_2380, _2334, mad(_2381, _2333, (_2382 * _2332))) + _2379) / _2364) > 0.0f))) {
        _2392 = _renderParams.x;
        if (_2392 == 0.0f) {
          _2397 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2369, _2370), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
          _2405 = float(_2397.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2406 = float(_2397.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2407 = float(_2397.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        } else {
          _2405 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2405 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
    } else {
      _2405 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
    }
    _2411 = _viewPos.x;
    _2412 = _viewPos.y;
    _2413 = -0.0f - _2412;
    _2414 = _viewPos.z;
    _2415 = _2411 + _2332;
    _2416 = _2412 + _2333;
    _2417 = _2414 + _2334;
    _2419 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2420 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2421 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2422 = _2415 - _2419;
    _2423 = _2416 - _2420;
    _2424 = _2417 - _2421;
    _2426 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2430 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2440 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2444 = mad(_2434, _2424, mad(_2430, _2423, (_2426 * _2422))) + _2438;
    _2448 = mad(_2435, _2424, mad(_2431, _2423, (_2427 * _2422))) + _2439;
    _2454 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2455 = 2.0f / _2454;
    _2456 = 1.0f - _2455;
    _2463 = or(or(or((!(_2444 <= _2456)), (!(_2444 >= _2455))), (!(_2448 <= _2456))), (!(_2448 >= _2455)));
    _2469 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2470 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2471 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2472 = _2415 - _2469;
    _2473 = _2416 - _2470;
    _2474 = _2417 - _2471;
    _2476 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2480 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2488 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2490 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2494 = mad(_2484, _2474, mad(_2480, _2473, (_2476 * _2472))) + _2488;
    _2498 = mad(_2485, _2474, mad(_2481, _2473, (_2477 * _2472))) + _2489;
    _2509 = or(or(or((!(_2494 <= _2456)), (!(_2494 >= _2455))), (!(_2498 <= _2456))), (!(_2498 >= _2455)));
    _2510 = select(_2509, select(_2463, 0.0f, _2444), _2494);
    _2511 = select(_2509, select(_2463, 0.0f, _2448), _2498);
    _2512 = select(_2509, select(_2463, 0.0f, (mad(_2436, _2424, mad(_2432, _2423, (_2428 * _2422))) + _2440)), (mad(_2486, _2474, mad(_2482, _2473, (_2478 * _2472))) + _2490));
    _2513 = select(_2509, select(_2463, -1, 1), 0);
    [branch]
    if (!(_2513 == -1)) {
      _2516 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2519 = (_2510 * _2516) + -0.5f;
      _2520 = (_2511 * _2454) + -0.5f;
      _2523 = (int)(floor(_2519));
      _2524 = (int)(floor(_2520));
      _2527 = (uint)((uint)(_2523)) + (uint)(1);
      _2528 = (uint)((uint)(_2524)) + (uint)(1);
      if (!or(((uint)_2523 > (uint)((int)((uint)(_2516)))), ((uint)_2524 > (uint)((int)((uint)(_2454)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2545 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2510, _2511, ((float)((uint)((uint)(_2513))))), 0.0f);
        _2551 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2523, _2524, _2513, 0)))).x);
        _2552 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2527, _2524, _2513, 0)))).x);
        _2553 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2523, _2528, _2513, 0)))).x);
        _2554 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2527, _2528, _2513, 0)))).x);
        _2555 = (half)(_2545.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2556 = (half)(_2545.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2557 = (half)(_2545.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2558 = (half)(_2545.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      } else {
        _2551 = 0.0f;
        _2552 = 0.0f;
        _2553 = 0.0f;
        _2554 = 0.0f;
        _2555 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2556 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2557 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2558 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      }
      _2559 = (int)(_2513) << 2;
      _2561 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2559) + (int)(111)))];
      _2562 = _2561.x;
      _2563 = _2561.y;
      _2564 = _2561.z;
      _2565 = _2561.w;
      _2567 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2559) + (int)(112)))];
      _2568 = _2567.x;
      _2569 = _2567.y;
      _2570 = _2567.z;
      _2571 = _2567.w;
      _2573 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2559) + (int)(113)))];
      _2574 = _2573.x;
      _2575 = _2573.y;
      _2576 = _2573.z;
      _2577 = _2573.w;
      _2579 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2559) + (int)(114)))];
      _2580 = _2579.x;
      _2581 = _2579.y;
      _2582 = _2579.z;
      _2583 = _2579.w;
      _2584 = _2562 * _2510;
      _2588 = _2563 * _2510;
      _2592 = _2564 * _2510;
      _2596 = _2565 * _2510;
      _2599 = mad(_2577, _2551, mad(_2571, _2511, _2596)) + _2583;
      _2600 = (mad(_2574, _2551, mad(_2568, _2511, _2584)) + _2580) / _2599;
      _2601 = (mad(_2575, _2551, mad(_2569, _2511, _2588)) + _2581) / _2599;
      _2602 = (mad(_2576, _2551, mad(_2570, _2511, _2592)) + _2582) / _2599;
      _2603 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2605 = _2510 + (_2603 * 4.0f);
      _2621 = mad(_2577, _2552, mad(_2571, _2511, (_2565 * _2605))) + _2583;
      _2625 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2627 = _2511 - (_2625 * 2.0f);
      _2639 = mad(_2577, _2553, mad(_2571, _2627, _2596)) + _2583;
      _2643 = ((mad(_2574, _2553, mad(_2568, _2627, _2584)) + _2580) / _2639) - _2600;
      _2644 = ((mad(_2575, _2553, mad(_2569, _2627, _2588)) + _2581) / _2639) - _2601;
      _2645 = ((mad(_2576, _2553, mad(_2570, _2627, _2592)) + _2582) / _2639) - _2602;
      _2646 = ((mad(_2574, _2552, mad(_2568, _2511, (_2562 * _2605))) + _2580) / _2621) - _2600;
      _2647 = ((mad(_2575, _2552, mad(_2569, _2511, (_2563 * _2605))) + _2581) / _2621) - _2601;
      _2648 = ((mad(_2576, _2552, mad(_2570, _2511, (_2564 * _2605))) + _2582) / _2621) - _2602;
      _2651 = (_2645 * _2647) - (_2644 * _2648);
      _2654 = (_2643 * _2648) - (_2645 * _2646);
      _2657 = (_2644 * _2646) - (_2643 * _2647);
      _2659 = rsqrt(dot(float3(_2651, _2654, _2657), float3(_2651, _2654, _2657)));  // [sem: invLength]
      _2660 = _2651 * _2659;
      _2661 = _2654 * _2659;
      _2662 = _2657 * _2659;
      _2663 = frac(_2519);
      _2668 = (saturate(dot(float3(_203, _204, _205), float3(_2660, _2661, _2662))) * 0.002f) + _2512;
      _2681 = saturate(exp2((_2551 - _2668) * 1.442695e+06f));  // [sem: expr_sat]
      _2683 = saturate(exp2((_2553 - _2668) * 1.442695e+06f));  // [sem: expr_sat]
      _2689 = ((saturate(exp2((_2552 - _2668) * 1.442695e+06f)) - _2681) * _2663) + _2681;
      _2696 = _2660;
      _2697 = _2661;
      _2698 = _2662;
      // [sem: expr_sat]
      _2699 = saturate((((_2683 - _2689) + ((saturate(exp2((_2554 - _2668) * 1.442695e+06f)) - _2683) * _2663)) * frac(_2520)) + _2689);
      _2700 = _2551;
      _2701 = _2552;
      _2702 = _2553;
      _2703 = _2554;
      _2704 = _2555;
      _2705 = _2556;
      _2706 = _2557;
      _2707 = _2558;
    } else {
      _2696 = 0.0f;
      _2697 = 0.0f;
      _2698 = 0.0f;
      _2699 = 0.0f;  // [sem: expr_sat]
      _2700 = 0.0f;
      _2701 = 0.0f;
      _2702 = 0.0f;
      _2703 = 0.0f;
      _2704 = 0.0h;
      _2705 = 0.0h;
      _2706 = 0.0h;
      _2707 = 0.0h;
    }
    _2709 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2711 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2713 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2715 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2717 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2721 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2722 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2723 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2727 = mad(_2717, _2334, mad(_2713, _2333, (_2709 * _2332))) + _2721;
    _2731 = mad(_2718, _2334, mad(_2714, _2333, (_2710 * _2332))) + _2722;
    _2735 = mad(_2719, _2334, mad(_2715, _2333, (_2711 * _2332))) + _2723;
    _2737 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2738 = 4.0f / _2737;
    _2739 = 1.0f - _2738;
    if (!or(or((!(_2727 <= _2739)), (!(_2727 >= _2738))), (!(_2731 <= _2739)))) {
      _2750 = and((_2735 >= -1.0f), and((_2735 <= 1.0f), (_2731 >= _2738)));
      _2758 = select(_2750, 1e-05f, -0.0001f);
      _2759 = select(_2750, _2727, _2510);
      _2760 = select(_2750, _2731, _2511);
      _2761 = select(_2750, _2735, _2512);
      _2762 = select(_2750, 1, _2513);
      _2763 = ((int)(uint)(_2750));
    } else {
      _2758 = -0.0001f;
      _2759 = _2510;
      _2760 = _2511;
      _2761 = _2512;
      _2762 = _2513;
      _2763 = 0;
    }
    _2765 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2766 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2767 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2769 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2770 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2771 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2773 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2777 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2778 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2779 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2783 = mad(_2773, _2334, mad(_2769, _2333, (_2765 * _2332))) + _2777;
    _2787 = mad(_2774, _2334, mad(_2770, _2333, (_2766 * _2332))) + _2778;
    _2791 = mad(_2775, _2334, mad(_2771, _2333, (_2767 * _2332))) + _2779;
    if (!or(or((!(_2783 <= _2739)), (!(_2783 >= _2738))), (!(_2787 <= _2739)))) {
      _2802 = and((_2791 >= -1.0f), and((_2787 >= _2738), (_2791 <= 1.0f)));
      _2810 = select(_2802, 1e-05f, _2758);
      _2811 = select(_2802, _2783, _2759);
      _2812 = select(_2802, _2787, _2760);
      _2813 = select(_2802, _2791, _2761);
      _2814 = select(_2802, 0, _2762);
      _2815 = select(_2802, 1, _2763);
    } else {
      _2810 = _2758;
      _2811 = _2759;
      _2812 = _2760;
      _2813 = _2761;
      _2814 = _2762;
      _2815 = _2763;
    }
    [branch]
    if (!(_2815 == 0)) {
      _2818 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2825 = (int)(floor((_2811 * _2818) + -0.5f));
      _2826 = (int)(floor((_2812 * _2737) + -0.5f));
      _2829 = (uint)((uint)(_2825)) + (uint)(1);
      _2830 = (uint)((uint)(_2826)) + (uint)(1);
      if (!or(((uint)_2825 > (uint)((int)((uint)(_2818)))), ((uint)_2826 > (uint)((int)((uint)(_2737)))))) {
        _2845 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2825, _2826, _2814, 0)))).x);
        _2846 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2829, _2826, _2814, 0)))).x);
        _2847 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2825, _2830, _2814, 0)))).x);
        _2848 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2829, _2830, _2814, 0)))).x);
      } else {
        _2845 = _2700;
        _2846 = _2701;
        _2847 = _2702;
        _2848 = _2703;
      }
      _2849 = (uint)((uint)(_2814)) << 2;
      _2851 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2849)) + (uint)(58)))];
      _2852 = _2851.x;
      _2853 = _2851.y;
      _2854 = _2851.z;
      _2855 = _2851.w;
      _2857 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2849)) + (uint)(59)))];
      _2858 = _2857.x;
      _2859 = _2857.y;
      _2860 = _2857.z;
      _2861 = _2857.w;
      _2863 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2849)) + (uint)(60)))];
      _2864 = _2863.x;
      _2865 = _2863.y;
      _2866 = _2863.z;
      _2867 = _2863.w;
      _2869 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2849)) + (uint)(61)))];
      _2870 = _2869.x;
      _2871 = _2869.y;
      _2872 = _2869.z;
      _2873 = _2869.w;
      _2874 = _2852 * _2811;
      _2878 = _2853 * _2811;
      _2882 = _2854 * _2811;
      _2886 = _2855 * _2811;
      _2889 = mad(_2867, _2845, mad(_2861, _2812, _2886)) + _2873;
      _2890 = (mad(_2864, _2845, mad(_2858, _2812, _2874)) + _2870) / _2889;
      _2891 = (mad(_2865, _2845, mad(_2859, _2812, _2878)) + _2871) / _2889;
      _2892 = (mad(_2866, _2845, mad(_2860, _2812, _2882)) + _2872) / _2889;
      _2893 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2895 = _2811 + (_2893 * 8.0f);
      _2911 = mad(_2867, _2846, mad(_2861, _2812, (_2855 * _2895))) + _2873;
      _2915 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2917 = _2812 - (_2915 * 4.0f);
      _2929 = mad(_2867, _2847, mad(_2861, _2917, _2886)) + _2873;
      _2933 = ((mad(_2864, _2847, mad(_2858, _2917, _2874)) + _2870) / _2929) - _2890;
      _2934 = ((mad(_2865, _2847, mad(_2859, _2917, _2878)) + _2871) / _2929) - _2891;
      _2935 = ((mad(_2866, _2847, mad(_2860, _2917, _2882)) + _2872) / _2929) - _2892;
      _2936 = ((mad(_2864, _2846, mad(_2858, _2812, (_2852 * _2895))) + _2870) / _2911) - _2890;
      _2937 = ((mad(_2865, _2846, mad(_2859, _2812, (_2853 * _2895))) + _2871) / _2911) - _2891;
      _2938 = ((mad(_2866, _2846, mad(_2860, _2812, (_2854 * _2895))) + _2872) / _2911) - _2892;
      _2941 = (_2935 * _2937) - (_2934 * _2938);
      _2944 = (_2933 * _2938) - (_2935 * _2936);
      _2947 = (_2934 * _2936) - (_2933 * _2937);
      _2949 = rsqrt(dot(float3(_2941, _2944, _2947), float3(_2941, _2944, _2947)));  // [sem: invLength]
      _2954 = _sunDirection.y;
      bool __branch_chain_2844;
      if (_2954 > 0.0f) {
        __branch_chain_2844 = true;
      } else {
        _2958 = _moonDirection.y;
        if (_2954 > _2958) {
          __branch_chain_2844 = true;
        } else {
          __branch_chain_2844 = false;
        }
      }
      if (__branch_chain_2844) {
        _2961 = _sunDirection.x;
        _2962 = _sunDirection.z;
        _2967 = _2961;
        _2968 = _2954;
        _2969 = _2962;
      } else {
        _2964 = _moonDirection.x;
        _2965 = _moonDirection.z;
        _2967 = _2964;
        _2968 = _2958;
        _2969 = _2965;
      }
      _2975 = (_2810 - (saturate(-0.0f - dot(float3(_2967, _2968, _2969), float3(_203, _204, _205))) * 0.0001f)) + _2813;
      _2988 = (_2941 * _2949);
      _2989 = (_2944 * _2949);
      _2990 = (_2947 * _2949);
      _2991 = min(((float)((bool)(_2845 > _2975))), min(min(((float)((bool)(_2846 > _2975))), ((float)((bool)(_2847 > _2975)))), ((float)((bool)(_2848 > _2975)))));
    } else {
      _2988 = _2696;
      _2989 = _2697;
      _2990 = _2698;
      _2991 = _2699;
    }
    _2993 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _2994 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _2995 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _2996 = _2411 - _2993;
    _2997 = _2412 - _2994;
    _2998 = _2414 - _2995;
    _2999 = _2996 + _2332;
    _3000 = _2997 + _2333;
    _3001 = _2998 + _2334;
    _3003 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3004 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3005 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3007 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3008 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3009 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3011 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3015 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3016 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3017 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3021 = mad(_3011, _3001, mad(_3007, _3000, (_2999 * _3003))) + _3015;
    _3025 = mad(_3012, _3001, mad(_3008, _3000, (_2999 * _3004))) + _3016;
    _3029 = mad(_3013, _3001, mad(_3009, _3000, (_2999 * _3005))) + _3017;
    if (saturate(_3021) == _3021) {
      if (and((_3029 >= 0.0001f), and((_3029 <= 1.0f), (saturate(_3025) == _3025)))) {
        _3044 = frac((_3021 * 1024.0f) + -0.5f);
        _3048 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3021, _3025));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _3053 = _3029 + -0.005f;
        _3058 = select((_3048.w > _3053), 1.0f, 0.0f);
        _3060 = select((_3048.x > _3053), 1.0f, 0.0f);
        _3067 = ((select((_3048.z > _3053), 1.0f, 0.0f) - _3058) * _3044) + _3058;
        // [sem: expr_sat]
        _3073 = saturate((((((select((_3048.y > _3053), 1.0f, 0.0f) - _3060) * _3044) + _3060) - _3067) * frac((_3025 * 1024.0f) + -0.5f)) + _3067);
      } else {
        _3073 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3073 = 1.0f;  // [sem: expr_sat]
    }
    _3075 = saturate(_2704);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3076 = saturate(_2705);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3077 = saturate(_2706);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3091 = ((half)(((half)(_3076 * 0.3395996h)) + ((half)(_3075 * 0.61328125h)))) + ((half)(_3077 * 0.04736328h));
    _3092 = ((half)(((half)(_3076 * 0.9165039h)) + ((half)(_3075 * 0.07019043h)))) + ((half)(_3077 * 0.013450623h));
    _3093 = ((half)(((half)(_3076 * 0.109558105h)) + ((half)(_3075 * 0.020614624h)))) + ((half)(_3077 * 0.8696289h));
    _3095 = _sunDirection.y;
    _3096 = (_3095 > 0.0f);
    bool __branch_chain_3072;
    if (_3096) {
      __branch_chain_3072 = true;
    } else {
      _3099 = _moonDirection.y;
      if (_3095 > _3099) {
        __branch_chain_3072 = true;
      } else {
        __branch_chain_3072 = false;
      }
    }
    if (__branch_chain_3072) {
      _3102 = _sunDirection.x;
      _3103 = _sunDirection.z;
      _3108 = _3102;
      _3109 = _3095;
      _3110 = _3103;
    } else {
      _3105 = _moonDirection.x;
      _3106 = _moonDirection.z;
      _3108 = _3105;
      _3109 = _3099;
      _3110 = _3106;
    }
    bool __defer_3107_3115 = false;
    if (_3096) {
      __defer_3107_3115 = true;
    } else {
      _3113 = _moonDirection.y;
      if (_3095 > _3113) {
        __defer_3107_3115 = true;
      } else {
        _3149 = _precomputedAmbient7.w;
        _3151 = _underwaterLightExtinction;
        if (!(_3151 == 0.0f)) {
          _3155 = _atmosphereSeaBaseline;
          _3156 = _underwaterExtinctionStartDepth;
          _3159 = _underwaterExtinctionEndDepth;
          _3164 = saturate(((_2413 - _3156) + _3155) / (_3159 - _3156));  // [sem: expr_sat]
        } else {
          _3164 = 0.0f;  // [sem: expr_sat]
        }
        _3166 = _underwatertExtinctionScale.x;
        _3171 = _exposure0.x;
        _3173 = _inverseExposureBoostMax;
        _3179 = _moonDirection.x;
        _3180 = _moonDirection.z;
        _3181 = _sunDirection.x;
        _3182 = _sunDirection.z;
        _3188 = ((exp2(((-0.0f - ((_3151 * _3164) * _3166)) / min(_3173, max(1.0f, _3171))) * 1.442695f) * _3149) * (0.5f - (dot(float3(_3181, _3095, _3182), float3(_3179, _3113, _3180)) * 0.5f)));
      }
    }
    if (__defer_3107_3115) {
      _3117 = _precomputedAmbient7.y;
      _3119 = _underwaterLightExtinction;
      if (!(_3119 == 0.0f)) {
        _3123 = _atmosphereSeaBaseline;
        _3124 = _underwaterExtinctionStartDepth;
        _3127 = _underwaterExtinctionEndDepth;
        _3132 = saturate(((_2413 - _3124) + _3123) / (_3127 - _3124));  // [sem: expr_sat]
      } else {
        _3132 = 0.0f;  // [sem: expr_sat]
      }
      _3134 = _underwatertExtinctionScale.x;
      _3139 = _exposure0.x;
      _3141 = _inverseExposureBoostMax;
      _3188 = (exp2(((-0.0f - ((_3119 * _3132) * _3134)) / min(_3141, max(1.0f, _3139))) * 1.442695f) * _3117);
    }
    _3190 = _earthRadius;
    _3191 = _2416 + _3190;
    _3197 = sqrt(((_2417 * _2417) + (_2415 * _2415)) + (_3191 * _3191));
    _3202 = dot(float3((_2415 / _3197), (_3191 / _3197), (_2417 / _3197)), float3(_3108, _3109, _3110));
    _3204 = _atmosphereThickness;
    _3206 = _3204 + -16.0f;
    _3208 = min(max(((_3197 - _3190) / _3204), 16.0f), _3206);
    _3210 = _3204 + -32.0f;
    _3216 = max(_3208, 0.0f);
    _3217 = _3190 * 2.0f;
    _3223 = (-0.0f - sqrt((_3216 + _3217) * _3216)) / (_3216 + _3190);
    if (_3202 > _3223) {
      _3246 = ((exp2(log2(saturate((_3202 - _3223) / (1.0f - _3223))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3246 = ((exp2(log2(saturate((_3223 - _3202) / (_3223 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3251 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3208 + -16.0f) / _3210)) * 0.5f) * 0.96875f) + 0.015625f), _3246), 0.0f);
    _3255 = _rayleighScatteringColor;
    _3268 = _mieAerosolDensity;
    _3269 = _mieAerosolAbsorption;
    _3270 = _3269 + 1.0f;
    _3271 = _3268 * 2e-05f;
    _3273 = (_3271 * _3251.y) * _3270;
    _3275 = _ozoneRatio;
    _3279 = (((float)((uint)((uint)(((uint)((uint)(_3255)) >> 16) & 255)))) * 1.9607843e-07f) + (_3275 * 2.0556001e-06f);
    _3282 = (((float)((uint)((uint)(((uint)((uint)(_3255)) >> 8) & 255)))) * 1.9607843e-07f) + (_3275 * 4.9788005e-06f);
    _3285 = (_3275 * 2.1360002e-07f) + (((float)((uint)((uint)(_3255 & 255)))) * 1.9607843e-07f);
    _3291 = exp2(((_3279 * _3251.x) + _3273) * -1.442695f);
    _3292 = exp2(((_3282 * _3251.x) + _3273) * -1.442695f);
    _3293 = exp2(((_3285 * _3251.x) + _3273) * -1.442695f);
    _3312 = sqrt((_2332 * _2332) + (_2334 * _2334));
    _3314 = _cloudAltitude;
    _3320 = (_3314 - (max(((_3312 * _3312) + -400000.0f), 0.0f) * 1e-06f)) - _2412;
    _3328 = _cloudThickness;
    _3332 = (_3328 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3109 > 0.0f))) - (int)((int)(uint)((int)(_3109 < 0.0f)))))) * 0.5f))) + _3320;
    if (_2333 < _3320) {
      _3335 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3108, _3109, _3110));
      _3341 = select((abs(_3335) < 1e-08f), 1e+08f, ((_3332 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2332, _2333, _2334))) / _3335));
      _3347 = ((_3341 * _3108) + _2332);
      _3348 = _3332;
      _3349 = ((_3341 * _3110) + _2334);
    } else {
      _3347 = _2332;
      _3348 = _2333;
      _3349 = _2334;
    }
    _3360 = _cloudScatteringCoefficient;
    _3361 = _distanceScale;
    _3362 = _3360 / _3361;
    _3363 = _3361 * -1.442695f;
    _3369 = saturate(abs(_3109) * 4.0f);  // [sem: expr_sat]
    _3371 = (_3369 * _3369) * exp2((_3363 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3347 * 5e-05f) + 0.5f), ((_3348 - _3320) / _3328), ((_3349 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3362);
    _3378 = ((1.0f - _3371) * saturate(((_2333 - _3328) - _3320) * 0.1f)) + _3371;
    _3379 = _3378 * (((_3292 * 0.33951f) + (_3291 * 0.61312f)) + (_3293 * 0.04737f));
    _3380 = _3378 * (((_3292 * 0.91636f) + (_3291 * 0.0702f)) + (_3293 * 0.01345f));
    _3381 = _3378 * (((_3292 * 0.10958f) + (_3291 * 0.02062f)) + (_3293 * 0.8698f));
    _3397 = float(saturate(_2707));
    if (and((_1001 != 0), (!_1021))) {
      _3399 = (_1199 > 0.0f);
      if (_1000 > 0.0f) {
        _3410 = (half)(half(_997));
        _3411 = (half)(half(_998));
        _3412 = (half)(half(_999));
        _3413 = dot(float3(select(_3399, _1196, _2988), select(_3399, _1197, _2989), select(_3399, _1198, _2990)), float3(_3108, _3109, _3110));
      } else {
        _3410 = _3091;
        _3411 = _3092;
        _3412 = _3093;
        _3413 = _3397;
      }
    } else {
      _3410 = _3091;
      _3411 = _3092;
      _3412 = _3093;
      _3413 = _3397;
    }
    _3423 = float(half(saturate(_3413) * 0.31830987f)) * ((min(_2991, _3073) * 0.5f) * _3188);
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
    _3425 = (_3423 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3379 : (((_3379 * 0.61312f) + (_3380 * 0.33951f)) + (_3381 * 0.04737f)))) * float(_3410);
    _3427 = (_3423 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3380 : (((_3379 * 0.0702f) + (_3380 * 0.91636f)) + (_3381 * 0.01345f)))) * float(_3411);
    _3429 = (_3423 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3381 : (((_3379 * 0.02062f) + (_3380 * 0.10958f)) + (_3381 * 0.8698f)))) * float(_3412);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3431 = _exposure3.w;
    _3434 = dot(float3(_3425, _3427, _3429), float3(0.212671f, 0.71516f, 0.072169f));
    _3435 = min((max(0.0005f, _3431) * 4096.0f), _3434);
    _3439 = max(1e-09f, _3434);
    _3440 = (_3435 * _3425) / _3439;
    _3441 = (_3435 * _3427) / _3439;
    _3442 = (_3435 * _3429) / _3439;
    _3444 = _renderParams2.z;
    if (or((_104 == 33), (_104 == 53))) {
      bool __branch_chain_3451;
      if (_3096) {
        __branch_chain_3451 = true;
      } else {
        _3454 = _moonDirection.y;
        if (_3095 > _3454) {
          __branch_chain_3451 = true;
        } else {
          __branch_chain_3451 = false;
        }
      }
      if (__branch_chain_3451) {
        _3457 = _sunDirection.x;
        _3458 = _sunDirection.z;
        _3463 = _3457;
        _3464 = _3095;
        _3465 = _3458;
      } else {
        _3460 = _moonDirection.x;
        _3461 = _moonDirection.z;
        _3463 = _3460;
        _3464 = _3454;
        _3465 = _3461;
      }
      _3470 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
      _3471 = _3470 * _164;
      _3472 = _3470 * _165;
      _3473 = _3470 * _166;
      _3477 = _164 - (_124 * 0.04f);
      _3478 = _165 - (_125 * 0.04f);
      _3479 = _166 - (_126 * 0.04f);
      _3483 = (_2411 - _2419) + _3477;
      _3484 = (_2412 - _2420) + _3478;
      _3485 = (_2414 - _2421) + _3479;
      _3489 = mad(_2434, _3485, mad(_2430, _3484, (_3483 * _2426))) + _2438;
      _3493 = mad(_2435, _3485, mad(_2431, _3484, (_3483 * _2427))) + _2439;
      _3504 = or(or(or((!(_3489 <= _2456)), (!(_3489 >= _2455))), (!(_3493 <= _2456))), (!(_3493 >= _2455)));
      _3512 = (_2411 - _2469) + _3477;
      _3513 = (_2412 - _2470) + _3478;
      _3514 = (_2414 - _2471) + _3479;
      _3518 = mad(_2484, _3514, mad(_2480, _3513, (_3512 * _2476))) + _2488;
      _3522 = mad(_2485, _3514, mad(_2481, _3513, (_3512 * _2477))) + _2489;
      _3533 = or(or(or((!(_3518 <= _2456)), (!(_3518 >= _2455))), (!(_3522 <= _2456))), (!(_3522 >= _2455)));
      _3535 = select(and(_3533, _3504), 0.0f, 0.001f);
      _3536 = select(_3533, select(_3504, 0.0f, _3489), _3518);
      _3537 = select(_3533, select(_3504, 0.0f, _3493), _3522);
      _3538 = select(_3533, select(_3504, 0.0f, (mad(_2436, _3485, mad(_2432, _3484, (_3483 * _2428))) + _2440)), (mad(_2486, _3514, mad(_2482, _3513, (_3512 * _2478))) + _2490));
      _3539 = select(_3533, select(_3504, -1, 1), 0);
      [branch]
      if (!(_3539 == -1)) {
        _3542 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3545 = (_3536 * _3542) + -0.5f;
        _3546 = (_3537 * _2454) + -0.5f;
        _3549 = (int)(floor(_3545));
        _3550 = (int)(floor(_3546));
        _3553 = (uint)((uint)(_3549)) + (uint)(1);
        _3554 = (uint)((uint)(_3550)) + (uint)(1);
        if (!or(((uint)_3549 > (uint)((int)((uint)(_3542)))), ((uint)_3550 > (uint)((int)((uint)(_2454)))))) {
          _3569 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3549, _3550, _3539, 0)))).x);
          _3570 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3553, _3550, _3539, 0)))).x);
          _3571 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3549, _3554, _3539, 0)))).x);
          _3572 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3553, _3554, _3539, 0)))).x);
        } else {
          _3569 = 0.0f;
          _3570 = 0.0f;
          _3571 = 0.0f;
          _3572 = 0.0f;
        }
        _3573 = (int)(_3539) << 2;
        _3575 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3573) + (int)(111)))];
        _3576 = _3575.x;
        _3577 = _3575.y;
        _3578 = _3575.z;
        _3579 = _3575.w;
        _3581 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3573) + (int)(112)))];
        _3582 = _3581.x;
        _3583 = _3581.y;
        _3584 = _3581.z;
        _3585 = _3581.w;
        _3587 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3573) + (int)(113)))];
        _3588 = _3587.x;
        _3589 = _3587.y;
        _3590 = _3587.z;
        _3591 = _3587.w;
        _3593 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3573) + (int)(114)))];
        _3594 = _3593.x;
        _3595 = _3593.y;
        _3596 = _3593.z;
        _3597 = _3593.w;
        _3598 = _3576 * _3536;
        _3602 = _3577 * _3536;
        _3606 = _3578 * _3536;
        _3610 = _3579 * _3536;
        _3613 = mad(_3591, _3569, mad(_3585, _3537, _3610)) + _3597;
        _3614 = (mad(_3588, _3569, mad(_3582, _3537, _3598)) + _3594) / _3613;
        _3615 = (mad(_3589, _3569, mad(_3583, _3537, _3602)) + _3595) / _3613;
        _3616 = (mad(_3590, _3569, mad(_3584, _3537, _3606)) + _3596) / _3613;
        _3617 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3619 = _3536 + (_3617 * 4.0f);
        _3635 = mad(_3591, _3570, mad(_3585, _3537, (_3579 * _3619))) + _3597;
        _3639 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3641 = _3537 - (_3639 * 2.0f);
        _3653 = mad(_3591, _3571, mad(_3585, _3641, _3610)) + _3597;
        _3657 = ((mad(_3588, _3571, mad(_3582, _3641, _3598)) + _3594) / _3653) - _3614;
        _3658 = ((mad(_3589, _3571, mad(_3583, _3641, _3602)) + _3595) / _3653) - _3615;
        _3659 = ((mad(_3590, _3571, mad(_3584, _3641, _3606)) + _3596) / _3653) - _3616;
        _3660 = ((mad(_3588, _3570, mad(_3582, _3537, (_3576 * _3619))) + _3594) / _3635) - _3614;
        _3661 = ((mad(_3589, _3570, mad(_3583, _3537, (_3577 * _3619))) + _3595) / _3635) - _3615;
        _3662 = ((mad(_3590, _3570, mad(_3584, _3537, (_3578 * _3619))) + _3596) / _3635) - _3616;
        _3665 = (_3659 * _3661) - (_3658 * _3662);
        _3668 = (_3657 * _3662) - (_3659 * _3660);
        _3671 = (_3658 * _3660) - (_3657 * _3661);
        _3673 = rsqrt(dot(float3(_3665, _3668, _3671), float3(_3665, _3668, _3671)));  // [sem: invLength]
        _3677 = frac(_3545);
        _3682 = (saturate(dot(float3(_3471, _3472, _3473), float3((_3665 * _3673), (_3668 * _3673), (_3671 * _3673)))) * 0.002f) + _3538;
        _3695 = saturate(exp2((_3569 - _3682) * 1.442695e+06f));  // [sem: expr_sat]
        _3697 = saturate(exp2((_3571 - _3682) * 1.442695e+06f));  // [sem: expr_sat]
        _3703 = ((saturate(exp2((_3570 - _3682) * 1.442695e+06f)) - _3695) * _3677) + _3695;
        // [sem: expr_sat]
        _3710 = saturate((((_3697 - _3703) + ((saturate(exp2((_3572 - _3682) * 1.442695e+06f)) - _3697) * _3677)) * frac(_3546)) + _3703);
        _3711 = _3569;
        _3712 = _3570;
        _3713 = _3571;
        _3714 = _3572;
      } else {
        _3710 = 1.0f;  // [sem: expr_sat]
        _3711 = 0.0f;
        _3712 = 0.0f;
        _3713 = 0.0f;
        _3714 = 0.0f;
      }
      _3718 = mad(_2717, _3479, mad(_2713, _3478, (_2709 * _3477))) + _2721;
      _3722 = mad(_2718, _3479, mad(_2714, _3478, (_2710 * _3477))) + _2722;
      _3726 = mad(_2719, _3479, mad(_2715, _3478, (_2711 * _3477))) + _2723;
      if (!or(or((!(_3718 <= _2739)), (!(_3718 >= _2738))), (!(_3722 <= _2739)))) {
        _3737 = and((_3726 >= -1.0f), and((_3722 >= _2738), (_3726 <= 1.0f)));
        _3745 = select(_3737, 1e-05f, _3535);
        _3746 = select(_3737, _3718, _3536);
        _3747 = select(_3737, _3722, _3537);
        _3748 = select(_3737, _3726, _3538);
        _3749 = select(_3737, 1, _3539);
        _3750 = ((int)(uint)(_3737));
      } else {
        _3745 = _3535;
        _3746 = _3536;
        _3747 = _3537;
        _3748 = _3538;
        _3749 = _3539;
        _3750 = 0;
      }
      _3754 = mad(_2773, _3479, mad(_2769, _3478, (_2765 * _3477))) + _2777;
      _3758 = mad(_2774, _3479, mad(_2770, _3478, (_2766 * _3477))) + _2778;
      _3762 = mad(_2775, _3479, mad(_2771, _3478, (_2767 * _3477))) + _2779;
      if (!or(or((!(_3754 <= _2739)), (!(_3754 >= _2738))), (!(_3758 <= _2739)))) {
        _3773 = and((_3762 >= -1.0f), and((_3758 >= _2738), (_3762 <= 1.0f)));
        _3781 = select(_3773, 1e-05f, _3745);
        _3782 = select(_3773, _3754, _3746);
        _3783 = select(_3773, _3758, _3747);
        _3784 = select(_3773, _3762, _3748);
        _3785 = select(_3773, 0, _3749);
        _3786 = select(_3773, 1, _3750);
      } else {
        _3781 = _3745;
        _3782 = _3746;
        _3783 = _3747;
        _3784 = _3748;
        _3785 = _3749;
        _3786 = _3750;
      }
      [branch]
      if (!(_3786 == 0)) {
        _3789 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3796 = (int)(floor((_3782 * _3789) + -0.5f));
        _3797 = (int)(floor((_3783 * _2737) + -0.5f));
        _3800 = (uint)((uint)(_3796)) + (uint)(1);
        _3801 = (uint)((uint)(_3797)) + (uint)(1);
        if (!or(((uint)_3796 > (uint)((int)((uint)(_3789)))), ((uint)_3797 > (uint)((int)((uint)(_2737)))))) {
          _3816 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3796, _3797, _3785, 0)))).x);
          _3817 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3800, _3797, _3785, 0)))).x);
          _3818 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3796, _3801, _3785, 0)))).x);
          _3819 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3800, _3801, _3785, 0)))).x);
        } else {
          _3816 = _3711;
          _3817 = _3712;
          _3818 = _3713;
          _3819 = _3714;
        }
        bool __branch_chain_3815;
        if (_3096) {
          __branch_chain_3815 = true;
        } else {
          _3822 = _moonDirection.y;
          if (_3095 > _3822) {
            __branch_chain_3815 = true;
          } else {
            __branch_chain_3815 = false;
          }
        }
        if (__branch_chain_3815) {
          _3825 = _sunDirection.x;
          _3826 = _sunDirection.z;
          _3831 = _3825;
          _3832 = _3095;
          _3833 = _3826;
        } else {
          _3828 = _moonDirection.x;
          _3829 = _moonDirection.z;
          _3831 = _3828;
          _3832 = _3822;
          _3833 = _3829;
        }
        _3839 = (_3781 - (saturate(-0.0f - dot(float3(_3831, _3832, _3833), float3(_3471, _3472, _3473))) * 0.0001f)) + _3784;
        _3852 = min(((float)((bool)(_3816 > _3839))), min(min(((float)((bool)(_3817 > _3839))), ((float)((bool)(_3818 > _3839)))), ((float)((bool)(_3819 > _3839)))));
      } else {
        _3852 = _3710;
      }
      _3853 = _2996 + _3477;
      _3854 = _2997 + _3478;
      _3855 = _2998 + _3479;
      _3859 = mad(_3011, _3855, mad(_3007, _3854, (_3853 * _3003))) + _3015;
      _3863 = mad(_3012, _3855, mad(_3008, _3854, (_3853 * _3004))) + _3016;
      _3867 = mad(_3013, _3855, mad(_3009, _3854, (_3853 * _3005))) + _3017;
      if (saturate(_3859) == _3859) {
        if (and((_3867 >= 0.0001f), and((_3867 <= 1.0f), (saturate(_3863) == _3863)))) {
          _3882 = frac((_3859 * 1024.0f) + -0.5f);
          _3886 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3859, _3863));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3891 = _3867 + -0.005f;
          _3896 = select((_3886.w > _3891), 1.0f, 0.0f);
          _3898 = select((_3886.x > _3891), 1.0f, 0.0f);
          _3905 = ((select((_3886.z > _3891), 1.0f, 0.0f) - _3896) * _3882) + _3896;
          // [sem: expr_sat]
          _3911 = saturate((((((select((_3886.y > _3891), 1.0f, 0.0f) - _3898) * _3882) + _3898) - _3905) * frac((_3863 * 1024.0f) + -0.5f)) + _3905);
        } else {
          _3911 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3911 = 1.0f;  // [sem: expr_sat]
      }
      // [sem: _3__36__0__0__g_baseColor_load]
      _3917 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_72)) << 1)) | (int)(_84 & 1)), ((int)((int)((uint)((uint)(_73)) << 1)) | (int)(((uint)((uint)(_84)) >> 1) & 1)), 0));
      _3923 = ((float)((uint)((uint)(((uint)((uint)(_3917.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3926 = ((float)((uint)((uint)(_3917.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3930 = ((float)((uint)((uint)(((uint)((uint)(_3917.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3931 = _3923 * _3923;
      _3932 = _3926 * _3926;
      _3933 = _3930 * _3930;
      bool __defer_3910_3953 = false;
      if (_3096) {
        __defer_3910_3953 = true;
      } else {
        _3951 = _moonDirection.y;
        if (_3095 > _3951) {
          __defer_3910_3953 = true;
        } else {
          _3986 = _precomputedAmbient7.w;
          _3988 = _underwaterLightExtinction;
          if (!(_3988 == 0.0f)) {
            _3991 = _atmosphereSeaBaseline;
            _3993 = _underwaterExtinctionStartDepth;
            _3995 = _underwaterExtinctionEndDepth;
            _4000 = saturate(((_3991 - _2412) - _3993) / (_3995 - _3993));  // [sem: expr_sat]
          } else {
            _4000 = 0.0f;  // [sem: expr_sat]
          }
          _4002 = _underwatertExtinctionScale.x;
          _4007 = _exposure0.x;
          _4009 = _inverseExposureBoostMax;
          _4015 = _moonDirection.x;
          _4016 = _moonDirection.z;
          _4017 = _sunDirection.x;
          _4018 = _sunDirection.z;
          _4024 = ((exp2(((-0.0f - ((_3988 * _4000) * _4002)) / min(_4009, max(1.0f, _4007))) * 1.442695f) * _3986) * (0.5f - (dot(float3(_4017, _3095, _4018), float3(_4015, _3951, _4016)) * 0.5f)));
        }
      }
      if (__defer_3910_3953) {
        _3955 = _precomputedAmbient7.y;
        _3957 = _underwaterLightExtinction;
        if (!(_3957 == 0.0f)) {
          _3960 = _atmosphereSeaBaseline;
          _3962 = _underwaterExtinctionStartDepth;
          _3964 = _underwaterExtinctionEndDepth;
          _3969 = saturate(((_3960 - _2412) - _3962) / (_3964 - _3962));  // [sem: expr_sat]
        } else {
          _3969 = 0.0f;  // [sem: expr_sat]
        }
        _3971 = _underwatertExtinctionScale.x;
        _3976 = _exposure0.x;
        _3978 = _inverseExposureBoostMax;
        _4024 = (exp2(((-0.0f - ((_3957 * _3969) * _3971)) / min(_3978, max(1.0f, _3976))) * 1.442695f) * _3955);
      }
      _4025 = _2411 + _164;
      _4027 = (_3190 + _2412) + _165;
      _4028 = _2414 + _166;
      _4034 = sqrt(((_4028 * _4028) + (_4025 * _4025)) + (_4027 * _4027));
      _4039 = dot(float3((_4025 / _4034), (_4027 / _4034), (_4028 / _4034)), float3(_3463, _3464, _3465));
      _4042 = min(max(((_4034 - _3190) / _3204), 16.0f), _3206);
      _4049 = max(_4042, 0.0f);
      _4055 = (-0.0f - sqrt((_4049 + _3217) * _4049)) / (_4049 + _3190);
      if (_4039 > _4055) {
        _4078 = ((exp2(log2(saturate((_4039 - _4055) / (1.0f - _4055))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _4078 = ((exp2(log2(saturate((_4055 - _4039) / (_4055 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _4081 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4042 + -16.0f) / _3210)) * 0.5f) * 0.96875f) + 0.015625f), _4078), 0.0f);
      _4085 = (_3271 * _3270) * _4081.y;
      _4095 = exp2((_4085 + (_4081.x * _3279)) * -1.442695f);
      _4096 = exp2((_4085 + (_4081.x * _3282)) * -1.442695f);
      _4097 = exp2((_4085 + (_4081.x * _3285)) * -1.442695f);
      _4116 = sqrt((_166 * _166) + (_164 * _164));
      _4122 = (_3314 - (max(((_4116 * _4116) + -400000.0f), 0.0f) * 1e-06f)) - _2412;
      _4132 = _4122 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3464 > 0.0f))) - (int)((int)(uint)((int)(_3464 < 0.0f)))))) * 0.5f)) * _3328);
      if (_165 < _4122) {
        _4135 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3463, _3464, _3465));
        _4141 = select((abs(_4135) < 1e-08f), 1e+08f, ((_4132 - dot(float3(0.0f, 1.0f, 0.0f), float3(_164, _165, _166))) / _4135));
        _4147 = ((_4141 * _3463) + _164);
        _4148 = _4132;
        _4149 = ((_4141 * _3465) + _166);
      } else {
        _4147 = _164;
        _4148 = _165;
        _4149 = _166;
      }
      _4163 = saturate(abs(_3464) * 4.0f);  // [sem: expr_sat]
      _4165 = (_4163 * _4163) * exp2((_3363 * _3362) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4147 * 5e-05f) + 0.5f), ((_4148 - _4122) / _3328), ((_4149 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4172 = ((1.0f - _4165) * saturate(((_165 - _3328) - _4122) * 0.1f)) + _4165;
      _4173 = _4172 * (((_4096 * 0.33951f) + (_4095 * 0.61312f)) + (_4097 * 0.04737f));
      _4174 = _4172 * (((_4096 * 0.91636f) + (_4095 * 0.0702f)) + (_4097 * 0.01345f));
      _4175 = _4172 * (((_4096 * 0.10958f) + (_4095 * 0.02062f)) + (_4097 * 0.8698f));
      _4191 = ((max(0.0f, (0.3f - dot(float3(_124, _125, _126), float3(_3463, _3464, _3465)))) * 0.15734209f) * saturate(min(_3852, _3911))) * _4024;
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
      _4202 = (((_4191 * (((_3931 * 0.61312f) + (_3932 * 0.33951f)) + (_3933 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4173 : (((_4173 * 0.61312f) + (_4174 * 0.33951f)) + (_4175 * 0.04737f)))) + _3440);
      _4203 = (((_4191 * (((_3931 * 0.0702f) + (_3932 * 0.91636f)) + (_3933 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4174 : (((_4173 * 0.0702f) + (_4174 * 0.91636f)) + (_4175 * 0.01345f)))) + _3441);
      _4204 = (((_4191 * (((_3931 * 0.02062f) + (_3932 * 0.10958f)) + (_3933 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4175 : (((_4173 * 0.02062f) + (_4174 * 0.10958f)) + (_4175 * 0.8698f)))) + _3442);
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _4202 = _3440;
      _4203 = _3441;
      _4204 = _3442;
    }
    _4205 = (_3444 * _2405) * _4202;
    _4206 = (_3444 * _2406) * _4203;
    _4207 = (_3444 * _2407) * _4204;
    _4211 = _4205 + _2316;
    _4212 = _4206 + _2317;
    _4213 = _4207 + _2318;
    _4224 = _2326;
    _4225 = (((max(_2316, _4205) - _4211) * _2328) + _4211);
    _4226 = (((max(_2317, _4206) - _4212) * _2328) + _4212);
    _4227 = (((max(_2318, _4207) - _4213) * _2328) + _4213);
  } else {
    _4224 = 1000.0f;
    _4225 = _2316;
    _4226 = _2317;
    _4227 = _2318;
  }
  if (!_1008) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)] = float4(_197, _198, _199, select((_4224 <= 0.0f), 1000.0f, _4224));
  }
  if (and((_4224 > 128.0f), (dot(float3(_4225, _4226, _4227), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f))) {
    _4238 = 1;
    while(true) {
      _4240 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4238) + (int)(20)))];
      _4241 = _4240.x;
      _4242 = _4240.y;
      _4243 = _4240.z;
      _4244 = _4240.w;
      _4258 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4259 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4260 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4268 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4238) + (int)(36)))];
      _4269 = _4268.x;
      _4270 = _4268.y;
      _4271 = _4268.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4268 = RenoDXSurfelVoxelJitter(float3(((_4258 + _2332) * _4244) + _4269, ((_4259 + _2333) * _4244) + _4270, ((_4260 + _2334) * _4244) + _4271), float2(_74, _75), _177, _frameNumber.x);
      _4278 = (int)(floor(_rndx_surfel_jitter_4268.x));
      _4279 = (int)(floor(_rndx_surfel_jitter_4268.y));
      _4280 = (int)(floor(_rndx_surfel_jitter_4268.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4278 >= (int)((int)(_4241 + -63.0f))), ((int)_4278 < (int)((int)(_4241 + 63.0f)))), and(((int)_4279 >= (int)((int)(_4242 + -31.0f))), ((int)_4279 < (int)((int)(_4242 + 31.0f))))), and(((int)_4280 >= (int)((int)(_4243 + -63.0f))), ((int)_4280 < (int)((int)(_4243 + 63.0f)))))) {
        _4293 = (int)(_4238) + (int)(1);
        if ((uint)_4293 < (uint)8) {
          _4238 = _4293;
          continue;
        } else {
          _4296 = -10000;
        }
      } else {
        _4296 = _4238;
      }
      break;
      break;
    }
    if (!((uint)_4296 > (uint)3)) {
      _4300 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4301 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4302 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4307 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4308 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4309 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4316 = 1.0f / ((float)((uint)((uint)(1) << (_4296 & 31))));
      _4320 = frac(((_4302 * _2334) + _4309) * _4316);
      // [sem: expr_sat]
      _4337 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4300 * _2332) + _4307) * _4316), (((_4301 * _2333) + _4308) * _4316), (((((float)((uint)((uint)((uint)(_4296)) * (uint)(66)))) + 1.0f) + ((select((_4320 < 0.0f), 1.0f, 0.0f) + _4320) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4337 = 1.0f;  // [sem: expr_sat]
    }
    _4339 = _renderParams.w;
    _4340 = _4339 * _4337;
    _4341 = (_1000 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4349 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4341, (-0.0f - _203), _1196), select(_4341, _204, _1197), select(_4341, (-0.0f - _205), _1198)), 4.0f);
    _4363 = ((_4340 * select(_4341, 0.03125f, _997)) * _4349.x);
    _4364 = ((_4340 * select(_4341, 0.03125f, _998)) * _4349.y);
    _4365 = ((_4340 * select(_4341, 0.03125f, _999)) * _4349.z);
  } else {
    _4363 = _4225;
    _4364 = _4226;
    _4365 = _4227;
  }
  _4367 = _renderParams2.y;
  _4372 = saturate(1.0f - saturate(_2319));  // [sem: expr_sat]
  _4373 = _renderParams2.w;
  _4376 = (_4372 - (_4373 * _4372)) + _4373;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4380 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_203, _204, _205), 4.0f);
  _4385 = _renderParams.w;
  _4386 = _4385 * _4376;
  _4387 = _4386 * _4380.x;
  _4388 = _4386 * _4380.y;
  _4389 = _4386 * _4380.z;
  _4391 = _exposure3.w;
  _4394 = dot(float3(_4387, _4388, _4389), float3(0.212671f, 0.71516f, 0.072169f));
  _4395 = min((max(0.01f, _4391) * 2048.0f), _4394);
  _4399 = max(1e-09f, _4394);
  _4409 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_72, _73, 0))).x) * 2.0f;
  _4410 = _4409 * (((_4395 * _4387) / _4399) + (_4367 * _4363));
  _4411 = _4409 * (((_4395 * _4388) / _4399) + (_4367 * _4364));
  _4412 = _4409 * (((_4395 * _4389) / _4399) + (_4367 * _4365));
  _4413 = _renderParams.y;
  if (!(_4413 == 0.0f)) {
    _4417 = saturate(dot(float3(_124, _125, _126), float3(_203, _204, _205)));  // [sem: expr_sat]
    _4422 = (_4417 * _4410);
    _4423 = (_4417 * _4411);
    _4424 = (_4417 * _4412);
  } else {
    _4422 = _4410;
    _4423 = _4411;
    _4424 = _4412;
  }
  if (and(or(((_100 & 126) == 96), (_104 == 98)), (_169 < 1000.0f))) {
    _4433 = _frameNumber.x;
    _4434 = (float)((uint)((uint)(_4433)));
    _4445 = (frac(((_4434 * 92.0f) + _74) * 0.0078125f) * 128.0f) + -64.34062f;
    _4446 = (frac(((_4434 * 71.0f) + _75) * 0.0078125f) * 128.0f) + -72.46562f;
    _4451 = frac(dot(float3((_4445 * _4445), (_4446 * _4446), (_4446 * _4445)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _4458 = (float)((uint)((uint)(((int)((uint)((uint)(_4433)) * (uint)(91))) & 15)));
    _4469 = (int)min((uint)(15), (uint)(((int)((uint)(frac(frac(dot(float2(((_4458 * 32.665f) + _74), ((_4458 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 16.0f)))));
    _4482 = 0.27749997f / ((((float)((uint)((uint)(reversebits(_4469) ^ ((int)((uint)(_4451 * 2.8747837e+08f))))))) * 3.958121e-10f) + 0.14999998f);
    _4483 = frac((((float)((uint)((uint)(_4469)))) * 0.0625f) + (((float)((uint)((uint)(((int)((uint)(_4451 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
    _4486 = saturate((_4482 * _4482) * -0.58823526f);  // [sem: expr_sat]
    _4489 = sqrt(1.0f - (_4486 * _4486));
    _4492 = cos(_4483) * _4489;
    _4493 = sin(_4483) * _4489;
    _4495 = -0.0f - _125;
    _4498 = select((_126 <= -0.0f), 1.0f, -1.0f);
    _4500 = 1.0f / (_4498 - _126);
    _4501 = -0.0f - _4500;
    _4503 = (_124 * _4501) * _125;
    _4504 = _4498 * _124;
    _4513 = mad(_4486, (-0.0f - _124), mad(_4493, _4503, ((((_4504 * _124) * _4501) + 1.0f) * _4492)));
    _4517 = mad(_4486, _4495, mad(_4493, (((_125 * _4495) * _4500) + _4498), ((_4492 * _4498) * _4503)));
    _4520 = mad(_4486, (-0.0f - _126), mad(_4493, _125, (_4504 * _4492)));
    _4522 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _4525 = ((frac(frac(dot(float2(_74, _75), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * _4522;
    _4527 = 0;
    while(true) {
      _4529 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4527) + (int)(20)))];
      _4530 = _4529.x;
      _4531 = _4529.y;
      _4532 = _4529.z;
      _4533 = _4529.w;
      _4547 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4548 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4549 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4557 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4527) + (int)(36)))];
      _4558 = _4557.x;
      _4559 = _4557.y;
      _4560 = _4557.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4557 = RenoDXSurfelVoxelJitter(float3(((_4547 + _164) * _4533) + _4558, ((_4548 + _165) * _4533) + _4559, ((_4549 + _166) * _4533) + _4560), float2(_74, _75), _177, _frameNumber.x);
      _4567 = (int)(floor(_rndx_surfel_jitter_4557.x));
      _4568 = (int)(floor(_rndx_surfel_jitter_4557.y));
      _4569 = (int)(floor(_rndx_surfel_jitter_4557.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4567 >= (int)((int)(_4530 + -63.0f))), ((int)_4567 < (int)((int)(_4530 + 63.0f)))), and(((int)_4568 >= (int)((int)(_4531 + -31.0f))), ((int)_4568 < (int)((int)(_4531 + 31.0f))))), and(((int)_4569 >= (int)((int)(_4532 + -63.0f))), ((int)_4569 < (int)((int)(_4532 + 63.0f)))))) {
        _4582 = (int)(_4527) + (int)(1);
        if ((uint)_4582 < (uint)8) {
          _4527 = _4582;
          continue;
        } else {
          _4585 = -10000;
        }
      } else {
        _4585 = _4527;
      }
      break;
      break;
    }
    if (!or((_4585 == -10000), ((int)_4585 > (int)4))) {
      _4597 = max(0.05f, (_4522 * 0.05f));
      _4599 = 0;
      _4600 = 1.0f;
      _4601 = 0.0f;
      _4602 = 0.0f;
      _4603 = 0.0f;
      _4604 = 0.05f;
      _4605 = ((_4525 * _4520) + _166);
      _4606 = ((_4525 * _4517) + _165);
      _4607 = ((_4525 * _4513) + _164);
      [loop]
      do {
        _4609 = 0;
        int __loop_exit_4608 = -1;
        while(true) {
          _4611 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4609) + (int)(20)))];
          _4612 = _4611.x;
          _4613 = _4611.y;
          _4614 = _4611.z;
          _4615 = _4611.w;
          _4620 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _4621 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _4622 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _4630 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4609) + (int)(36)))];
          _4631 = _4630.x;
          _4632 = _4630.y;
          _4633 = _4630.z;
          _4634 = ((_4620 + _4607) * _4615) + _4631;
          _4635 = ((_4621 + _4606) * _4615) + _4632;
          _4636 = ((_4622 + _4605) * _4615) + _4633;
          bool __defer_4608_4651 = false;
          if (!(and((_4636 >= (_4614 + -63.0f)), and((_4634 >= (_4612 + -63.0f)), (_4635 >= (_4613 + -31.0f))))) || ((and((_4636 >= (_4614 + -63.0f)), and((_4634 >= (_4612 + -63.0f)), (_4635 >= (_4613 + -31.0f))))) && (!(and((_4636 < (_4614 + 63.0f)), and((_4634 < (_4612 + 63.0f)), (_4635 < (_4613 + 31.0f)))))))) {
            __defer_4608_4651 = true;
          } else {
            __loop_exit_4608 = 0;
            break;
          }
          if (__defer_4608_4651) {
            _4652 = (int)(_4609) + (int)(1);
            if ((int)_4652 < (int)8) {
              _4609 = _4652;
              continue;
            } else {
              _5028 = _4603;
              _5029 = _4602;
              _5030 = _4601;
              _5031 = 0.0f;
            }
          }
          break;
        }
        if (__loop_exit_4608 == 0) {
          if ((uint)_4609 > (uint)3) {
            _5023 = _4603;
            _5024 = _4602;
            _5025 = _4601;
            _5026 = 0.0f;
            _5028 = _5023;
            _5029 = _5024;
            _5030 = _5025;
            _5031 = _5026;
          } else {
            _4658 = 0;
            int __loop_exit_4657 = -1;
            while(true) {
              _4660 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4658) + (int)(20)))];
              _4661 = _4660.x;
              _4662 = _4660.y;
              _4663 = _4660.z;
              _4664 = _4660.w;
              _4678 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4679 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4680 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4688 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4658) + (int)(36)))];
              _4689 = _4688.x;
              _4690 = _4688.y;
              _4691 = _4688.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_4688 = RenoDXSurfelVoxelJitterInPlane(float3(((_4678 + _4607) * _4664) + _4689, ((_4679 + _4606) * _4664) + _4690, ((_4680 + _4605) * _4664) + _4691), float2(_74, _75), _177, _frameNumber.x, float3(_4513, _4517, _4520));
              _4698 = (int)(floor(_rndx_surfel_jitter_4688.x));
              _4699 = (int)(floor(_rndx_surfel_jitter_4688.y));
              _4700 = (int)(floor(_rndx_surfel_jitter_4688.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_4698 >= (int)((int)(_4661 + -63.0f))), ((int)_4698 < (int)((int)(_4661 + 63.0f)))), and(((int)_4699 >= (int)((int)(_4662 + -31.0f))), ((int)_4699 < (int)((int)(_4662 + 31.0f))))), and(((int)_4700 >= (int)((int)(_4663 + -63.0f))), ((int)_4700 < (int)((int)(_4663 + 63.0f)))))) {
                __loop_exit_4657 = 0;
                break;
              } else {
                _4713 = (int)(_4658) + (int)(1);
                if ((uint)_4713 < (uint)8) {
                  _4658 = _4713;
                  continue;
                } else {
                  _4721 = -10000;
                  _4722 = -10000;
                  _4723 = -10000;
                  _4724 = -10000;
                }
              }
              __loop_exit_4657 = 1;
              break;
              break;
            }
            if (__loop_exit_4657 == 0) {
              _4721 = (_4698 & 127);
              _4722 = (_4699 & 63);
              _4723 = (_4700 & 127);
              _4724 = _4658;
            }
            if (and(((uint)_4724 < (uint)6), ((int)_4724 < (int)6))) {
              _4735 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4721, _4722, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4724)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4723)))), 0)))).x) & 4194303;
              if (and((_4735 != 0), ((uint)((int)(_4735) + (int)(4)) < (uint)3145729))) {
                _4744 = (float)((int)((int)((uint)(1) << (_4724 & 31))));
                if (!((uint)_4724 > (uint)7)) {
                  _4747 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                  _4748 = _4747 * _4744;
                  _4750 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4724)) + (uint)(20)))];
                  _4751 = _4750.x;
                  _4752 = _4750.y;
                  _4753 = _4750.z;
                  _4779 = (((_4751 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4721) + (int)(64))) - (uint)((uint)((int)(_4751))))) & 127)))) * _4748);
                  _4780 = (((_4752 + -31.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4722) + (int)(32))) - (uint)((uint)((int)(_4752))))) & 63)))) * _4748);
                  _4781 = (((_4753 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4723) + (int)(64))) - (uint)((uint)((int)(_4753))))) & 127)))) * _4748);
                } else {
                  _4779 = 0.0f;
                  _4780 = 0.0f;
                  _4781 = 0.0f;
                }
                _4783 = _viewPos.x;
                _4784 = _viewPos.y;
                _4785 = _viewPos.z;
                _4787 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _4788 = _4787 * _4744;
                _4790 = 0.0f;
                _4791 = 0.0f;
                _4792 = 0.0f;
                _4793 = 0.0f;
                _4794 = 0;
                while(true) {
                  _4796 = (int)((int)(_4735) + (int)(-1)) + (int)(_4794);
                  _4799 = __3__37__0__0__g_surfelDataBuffer[_4796]._baseColor;
                  _4801 = __3__37__0__0__g_surfelDataBuffer[_4796]._normal;
                  _4804 = __3__37__0__0__g_surfelDataBuffer[_4796]._radius;
                  if (!(_4799 == 0)) {
                    _4807 = __3__37__0__0__g_surfelDataBuffer[_4796]._radiance.z;
                    _4808 = __3__37__0__0__g_surfelDataBuffer[_4796]._radiance.y;
                    _4809 = __3__37__0__0__g_surfelDataBuffer[_4796]._radiance.x;
                    _4815 = (float)((uint)((uint)(_4799 & 255)));
                    _4816 = (float)((uint)((uint)(((uint)((uint)(_4799)) >> 8) & 255)));
                    _4817 = (float)((uint)((uint)(((uint)((uint)(_4799)) >> 16) & 255)));
                    _4842 = select(((_4815 * 0.003921569f) < 0.04045f), (_4815 * 0.000303527f), exp2(log2((_4815 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4843 = select(((_4816 * 0.003921569f) < 0.04045f), (_4816 * 0.000303527f), exp2(log2((_4816 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4844 = select(((_4817 * 0.003921569f) < 0.04045f), (_4817 * 0.000303527f), exp2(log2((_4817 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4856 = (((float)((uint)((uint)(_4801 & 255)))) * 0.007874016f) + -1.0f;
                    _4857 = (((float)((uint)((uint)(((uint)((uint)(_4801)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _4858 = (((float)((uint)((uint)(((uint)((uint)(_4801)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _4860 = rsqrt(dot(float3(_4856, _4857, _4858), float3(_4856, _4857, _4858)));  // [sem: invLength]
                    _4862 = ((_4801 & 16777215) == 0);
                    _4866 = (_4788 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_4804 & 255))));
                    if (!or(or(or((_4809 < 0.0h), or((_4842 > 1.1f), (_4842 < 0.0f))), or((_4808 < 0.0h), or((_4843 > 1.1f), (_4843 < 0.0f)))), or((_4807 < 0.0h), or((_4844 > 1.1f), (_4844 < 0.0f))))) {
                      _4903 = -0.0f - _4520;
                      _4906 = -0.0f - _4517;
                      _4909 = -0.0f - _4513;
                      _4937 = ((_4779 - _4607) - _4783) + (((((float)((uint)((uint)((uint)((uint)(_4799)) >> 24)))) * 0.003937008f) + -0.5f) * _4788);
                      _4940 = ((_4780 - _4606) - _4784) + (((((float)((uint)((uint)((uint)((uint)(_4801)) >> 24)))) * 0.003937008f) + -0.5f) * _4788);
                      _4943 = ((_4781 - _4605) - _4785) + (((((float)((uint16_t)((int16_t)((uint16_t)(_4804) >> 8)))) * 0.003937008f) + -0.5f) * _4788);
                      _4944 = dot(float3(_4937, _4940, _4943), float3(_4909, _4906, _4903));
                      _4948 = _4937 - (_4944 * _4909);
                      _4949 = _4940 - (_4944 * _4906);
                      _4950 = _4943 - (_4944 * _4903);
                      _4961 = select(((int)_4724 > (int)5), 1.0f, (((float)((bool)(dot(float3(_4948, _4949, _4950), float3(_4948, _4949, _4950)) < ((_4866 * _4866) * 64.0f)))) * saturate((saturate(dot(float3(_4909, _4906, _4903), float3(select(_4862, _4909, (_4860 * _4856)), select(_4862, _4906, (_4860 * _4857)), select(_4862, _4903, (_4860 * _4858))))) + -0.03125f) * 1.032258f)));
                      _4968 = _4790 - ((min(0.0f, (-0.0f - float(_4809))) * (((_4843 * 0.33951f) + (_4842 * 0.61312f)) + (_4844 * 0.04737f))) * _4961);
                      _4969 = _4791 - ((min(0.0f, (-0.0f - float(_4808))) * (((_4843 * 0.91636f) + (_4842 * 0.0702f)) + (_4844 * 0.01345f))) * _4961);
                      _4970 = _4792 - ((min(0.0f, (-0.0f - float(_4807))) * (((_4843 * 0.10958f) + (_4842 * 0.02062f)) + (_4844 * 0.8698f))) * _4961);
                      _4971 = _4961 + _4793;
                      _4972 = (int)(_4794) + (int)(1);
                      if ((uint)_4972 < (uint)4) {
                        _4790 = _4968;
                        _4791 = _4969;
                        _4792 = _4970;
                        _4793 = _4971;
                        _4794 = _4972;
                        continue;
                      } else {
                        _4975 = _4968;
                        _4976 = _4969;
                        _4977 = _4970;
                        _4978 = _4971;
                      }
                    } else {
                      _4975 = _4790;
                      _4976 = _4791;
                      _4977 = _4792;
                      _4978 = _4793;
                    }
                  } else {
                    _4975 = _4790;
                    _4976 = _4791;
                    _4977 = _4792;
                    _4978 = _4793;
                  }
                  break;
                  break;
                }
                if (_4978 > 0.0f) {
                  _4981 = 1.0f / _4978;
                  _4995 = (-0.0f - min(0.0f, (-0.0f - (_4975 * _4981))));
                  _4996 = (-0.0f - min(0.0f, (-0.0f - (_4976 * _4981))));
                  _4997 = (-0.0f - min(0.0f, (-0.0f - (_4977 * _4981))));
                } else {
                  _4995 = _4975;
                  _4996 = _4976;
                  _4997 = _4977;
                }
              } else {
                _4995 = 0.0f;
                _4996 = 0.0f;
                _4997 = 0.0f;
              }
            } else {
              _4995 = 0.0f;
              _4996 = 0.0f;
              _4997 = 0.0f;
            }
            _4998 = _4600 * 0.31830987f;
            _5002 = (_4995 * _4998) + _4603;
            _5003 = (_4996 * _4998) + _4602;
            _5004 = (_4997 * _4998) + _4601;
            _5007 = exp2(_4597 * -28.8539f) * _4600;
            if (_5007 < 0.050000012f) {
              _5023 = _5002;
              _5024 = _5003;
              _5025 = _5004;
              _5026 = _4604;
              _5028 = _5023;
              _5029 = _5024;
              _5030 = _5025;
              _5031 = _5026;
            } else {
              _5010 = _4604 + _4597;
              _5014 = _4607 + (_4597 * _4513);
              _5015 = _4606 + (_4597 * _4517);
              _5016 = _4605 + (_4597 * _4520);
              _5017 = (int)(_4599) + (int)(1);
              if (and(((uint)_5017 < (uint)32), (_5010 < 32.0f))) {
                _4599 = _5017;
                _4600 = _5007;
                _4601 = _5004;
                _4602 = _5003;
                _4603 = _5002;
                _4604 = _5010;
                _4605 = _5016;
                _4606 = _5015;
                _4607 = _5014;
                continue;
              } else {
                _5023 = _5002;
                _5024 = _5003;
                _5025 = _5004;
                _5026 = 0.0f;
                _5028 = _5023;
                _5029 = _5024;
                _5030 = _5025;
                _5031 = _5026;
              }
            }
          }
        }
        break;
      } while (true);
    } else {
      _5028 = 0.0f;
      _5029 = 0.0f;
      _5030 = 0.0f;
      _5031 = 0.0f;
    }
    if (_5031 > 0.0f) {
      _5043 = (_5031 * _4513) + _164;
      _5044 = (_5031 * _4517) + _165;
      _5045 = (_5031 * _4520) + _166;
      _5047 = _sunDirection.y;
      _5048 = (_5047 > 0.0f);
      bool __branch_chain_5039;
      if (_5048) {
        __branch_chain_5039 = true;
      } else {
        _5051 = _moonDirection.y;
        if (_5047 > _5051) {
          __branch_chain_5039 = true;
        } else {
          __branch_chain_5039 = false;
        }
      }
      if (__branch_chain_5039) {
        _5054 = _sunDirection.x;
        _5055 = _sunDirection.z;
        _5060 = _5054;
        _5061 = _5047;
        _5062 = _5055;
      } else {
        _5057 = _moonDirection.x;
        _5058 = _moonDirection.z;
        _5060 = _5057;
        _5061 = _5051;
        _5062 = _5058;
      }
      bool __defer_5059_5067 = false;
      if (_5048) {
        __defer_5059_5067 = true;
      } else {
        _5065 = _moonDirection.y;
        if (_5047 > _5065) {
          __defer_5059_5067 = true;
        } else {
          _5103 = _precomputedAmbient7.w;
          _5105 = _underwaterLightExtinction;
          if (!(_5105 == 0.0f)) {
            _5109 = _atmosphereSeaBaseline;
            _5111 = _viewPos.y;
            _5112 = _underwaterExtinctionStartDepth;
            _5115 = _underwaterExtinctionEndDepth;
            _5120 = saturate(((_5109 - _5112) - _5111) / (_5115 - _5112));  // [sem: expr_sat]
          } else {
            _5120 = 0.0f;  // [sem: expr_sat]
          }
          _5122 = _underwatertExtinctionScale.x;
          _5127 = _exposure0.x;
          _5129 = _inverseExposureBoostMax;
          _5135 = _moonDirection.x;
          _5136 = _moonDirection.z;
          _5137 = _sunDirection.x;
          _5138 = _sunDirection.z;
          _5144 = ((exp2(((-0.0f - ((_5105 * _5120) * _5122)) / min(_5129, max(1.0f, _5127))) * 1.442695f) * _5103) * (0.5f - (dot(float3(_5137, _5047, _5138), float3(_5135, _5065, _5136)) * 0.5f)));
        }
      }
      if (__defer_5059_5067) {
        _5069 = _precomputedAmbient7.y;
        _5071 = _underwaterLightExtinction;
        if (!(_5071 == 0.0f)) {
          _5075 = _atmosphereSeaBaseline;
          _5077 = _viewPos.y;
          _5078 = _underwaterExtinctionStartDepth;
          _5081 = _underwaterExtinctionEndDepth;
          _5086 = saturate(((_5075 - _5078) - _5077) / (_5081 - _5078));  // [sem: expr_sat]
        } else {
          _5086 = 0.0f;  // [sem: expr_sat]
        }
        _5088 = _underwatertExtinctionScale.x;
        _5093 = _exposure0.x;
        _5095 = _inverseExposureBoostMax;
        _5144 = (exp2(((-0.0f - ((_5071 * _5086) * _5088)) / min(_5095, max(1.0f, _5093))) * 1.442695f) * _5069);
      }
      _5146 = _earthRadius;
      _5148 = _viewPos.x;
      _5149 = _viewPos.y;
      _5150 = _viewPos.z;
      _5151 = _5148 + _5043;
      _5153 = (_5146 + _5044) + _5149;
      _5154 = _5150 + _5045;
      _5160 = sqrt(((_5151 * _5151) + (_5153 * _5153)) + (_5154 * _5154));
      _5165 = dot(float3((_5151 / _5160), (_5153 / _5160), (_5154 / _5160)), float3(_5060, _5061, _5062));
      _5167 = _atmosphereThickness;
      _5171 = min(max(((_5160 - _5146) / _5167), 16.0f), (_5167 + -16.0f));
      _5179 = max(_5171, 0.0f);
      _5186 = (-0.0f - sqrt((_5179 + (_5146 * 2.0f)) * _5179)) / (_5179 + _5146);
      if (_5165 > _5186) {
        _5209 = ((exp2(log2(saturate((_5165 - _5186) / (1.0f - _5186))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _5209 = ((exp2(log2(saturate((_5186 - _5165) / (_5186 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _5214 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5171 + -16.0f) / (_5167 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5209), 0.0f);
      _5218 = _rayleighScatteringColor;
      _5231 = _mieAerosolDensity;
      _5232 = _mieAerosolAbsorption;
      _5236 = ((_5214.y * 2e-05f) * _5231) * (_5232 + 1.0f);
      _5238 = _ozoneRatio;
      _5254 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5218)) >> 16) & 255)))) * 1.9607843e-07f) + (_5238 * 2.0556001e-06f)) * _5214.x) + _5236) * -1.442695f);
      _5255 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5218)) >> 8) & 255)))) * 1.9607843e-07f) + (_5238 * 4.9788005e-06f)) * _5214.x) + _5236) * -1.442695f);
      _5256 = exp2(((((_5238 * 2.1360002e-07f) + (((float)((uint)((uint)(_5218 & 255)))) * 1.9607843e-07f)) * _5214.x) + _5236) * -1.442695f);
      _5275 = sqrt((_5043 * _5043) + (_5045 * _5045));
      _5277 = _cloudAltitude;
      _5283 = (_5277 - (max(((_5275 * _5275) + -400000.0f), 0.0f) * 1e-06f)) - _5149;
      _5291 = _cloudThickness;
      _5295 = (_5291 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5061 > 0.0f))) - (int)((int)(uint)((int)(_5061 < 0.0f)))))) * 0.5f))) + _5283;
      if (_5044 < _5283) {
        _5298 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5060, _5061, _5062));
        _5304 = select((abs(_5298) < 1e-08f), 1e+08f, ((_5295 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5043, _5044, _5045))) / _5298));
        _5310 = ((_5304 * _5060) + _5043);
        _5311 = _5295;
        _5312 = ((_5304 * _5062) + _5045);
      } else {
        _5310 = _5043;
        _5311 = _5044;
        _5312 = _5045;
      }
      _5323 = _cloudScatteringCoefficient;
      _5324 = _distanceScale;
      _5332 = saturate(abs(_5061) * 4.0f);  // [sem: expr_sat]
      _5334 = (_5332 * _5332) * exp2(((_5324 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5310 * 5e-05f) + 0.5f), ((_5311 - _5283) / _5291), ((_5312 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_5323 / _5324));
      _5341 = ((1.0f - _5334) * saturate(((_5044 - _5291) - _5283) * 0.1f)) + _5334;
      _5342 = _5341 * (((_5255 * 0.33951f) + (_5254 * 0.61312f)) + (_5256 * 0.04737f));
      _5343 = _5341 * (((_5255 * 0.91636f) + (_5254 * 0.0702f)) + (_5256 * 0.01345f));
      _5344 = _5341 * (((_5255 * 0.10958f) + (_5254 * 0.02062f)) + (_5256 * 0.8698f));
      _5361 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _5362 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _5363 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _5367 = (_5148 - _5361) + _5043;
      _5368 = (_5149 - _5362) + _5044;
      _5369 = (_5150 - _5363) + _5045;
      _5371 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _5372 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _5373 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _5375 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _5376 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _5377 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _5379 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _5380 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _5381 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _5383 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _5384 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _5385 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _5389 = mad(_5379, _5369, mad(_5375, _5368, (_5367 * _5371))) + _5383;
      _5393 = mad(_5380, _5369, mad(_5376, _5368, (_5367 * _5372))) + _5384;
      _5399 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _5400 = 2.0f / _5399;
      _5401 = 1.0f - _5400;
      _5408 = or(or(or((!(_5389 <= _5401)), (!(_5389 >= _5400))), (!(_5393 <= _5401))), (!(_5393 >= _5400)));
      _5414 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _5415 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _5416 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _5420 = (_5148 - _5414) + _5043;
      _5421 = (_5149 - _5415) + _5044;
      _5422 = (_5150 - _5416) + _5045;
      _5424 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _5425 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _5426 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _5428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _5429 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _5430 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _5432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _5433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _5434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _5436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _5437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _5438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _5442 = mad(_5432, _5422, mad(_5428, _5421, (_5420 * _5424))) + _5436;
      _5446 = mad(_5433, _5422, mad(_5429, _5421, (_5420 * _5425))) + _5437;
      _5457 = or(or(or((!(_5442 <= _5401)), (!(_5442 >= _5400))), (!(_5446 <= _5401))), (!(_5446 >= _5400)));
      _5458 = select(_5457, select(_5408, -1, 1), 0);
      _5459 = select(_5457, select(_5408, 0.0f, _5389), _5442);
      _5460 = select(_5457, select(_5408, 0.0f, _5393), _5446);
      _5461 = select(_5457, select(_5408, 0.0f, (mad(_5381, _5369, mad(_5377, _5368, (_5367 * _5373))) + _5385)), (mad(_5434, _5422, mad(_5430, _5421, (_5420 * _5426))) + _5438));
      _5463 = select(and(_5457, _5408), 0.0f, 0.001f);
      [branch]
      if (!(_5458 == -1)) {
        _5466 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _5469 = (_5459 * _5466) + -0.5f;
        _5470 = (_5460 * _5399) + -0.5f;
        _5473 = (int)(floor(_5469));
        _5474 = (int)(floor(_5470));
        _5477 = (uint)((uint)(_5473)) + (uint)(1);
        _5478 = (uint)((uint)(_5474)) + (uint)(1);
        if (!or(((uint)_5473 > (uint)((int)((uint)(_5466)))), ((uint)_5474 > (uint)((int)((uint)(_5399)))))) {
          _5493 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5473, _5474, _5458, 0)))).x);
          _5494 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5477, _5474, _5458, 0)))).x);
          _5495 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5473, _5478, _5458, 0)))).x);
          _5496 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5477, _5478, _5458, 0)))).x);
        } else {
          _5493 = 0.0f;
          _5494 = 0.0f;
          _5495 = 0.0f;
          _5496 = 0.0f;
        }
        _5497 = (int)(_5458) << 2;
        _5499 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5497) + (int)(111)))];
        _5500 = _5499.x;
        _5501 = _5499.y;
        _5502 = _5499.z;
        _5503 = _5499.w;
        _5505 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5497) + (int)(112)))];
        _5506 = _5505.x;
        _5507 = _5505.y;
        _5508 = _5505.z;
        _5509 = _5505.w;
        _5511 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5497) + (int)(113)))];
        _5512 = _5511.x;
        _5513 = _5511.y;
        _5514 = _5511.z;
        _5515 = _5511.w;
        _5517 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5497) + (int)(114)))];
        _5518 = _5517.x;
        _5519 = _5517.y;
        _5520 = _5517.z;
        _5521 = _5517.w;
        _5522 = _5500 * _5459;
        _5526 = _5501 * _5459;
        _5530 = _5502 * _5459;
        _5534 = _5503 * _5459;
        _5537 = mad(_5515, _5493, mad(_5509, _5460, _5534)) + _5521;
        _5538 = (mad(_5512, _5493, mad(_5506, _5460, _5522)) + _5518) / _5537;
        _5539 = (mad(_5513, _5493, mad(_5507, _5460, _5526)) + _5519) / _5537;
        _5540 = (mad(_5514, _5493, mad(_5508, _5460, _5530)) + _5520) / _5537;
        _5541 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _5543 = _5459 + (_5541 * 4.0f);
        _5559 = mad(_5515, _5494, mad(_5509, _5460, (_5503 * _5543))) + _5521;
        _5563 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _5565 = _5460 - (_5563 * 2.0f);
        _5577 = mad(_5515, _5495, mad(_5509, _5565, _5534)) + _5521;
        _5581 = ((mad(_5512, _5495, mad(_5506, _5565, _5522)) + _5518) / _5577) - _5538;
        _5582 = ((mad(_5513, _5495, mad(_5507, _5565, _5526)) + _5519) / _5577) - _5539;
        _5583 = ((mad(_5514, _5495, mad(_5508, _5565, _5530)) + _5520) / _5577) - _5540;
        _5584 = ((mad(_5512, _5494, mad(_5506, _5460, (_5500 * _5543))) + _5518) / _5559) - _5538;
        _5585 = ((mad(_5513, _5494, mad(_5507, _5460, (_5501 * _5543))) + _5519) / _5559) - _5539;
        _5586 = ((mad(_5514, _5494, mad(_5508, _5460, (_5502 * _5543))) + _5520) / _5559) - _5540;
        _5589 = (_5583 * _5585) - (_5582 * _5586);
        _5592 = (_5581 * _5586) - (_5583 * _5584);
        _5595 = (_5582 * _5584) - (_5581 * _5585);
        _5597 = rsqrt(dot(float3(_5589, _5592, _5595), float3(_5589, _5592, _5595)));  // [sem: invLength]
        _5601 = frac(_5469);
        _5606 = (saturate(dot(float3(_4513, _4517, _4520), float3((_5589 * _5597), (_5592 * _5597), (_5595 * _5597)))) * 0.002f) + _5461;
        _5619 = saturate(exp2((_5493 - _5606) * 1.442695e+06f));  // [sem: expr_sat]
        _5621 = saturate(exp2((_5495 - _5606) * 1.442695e+06f));  // [sem: expr_sat]
        _5627 = ((saturate(exp2((_5494 - _5606) * 1.442695e+06f)) - _5619) * _5601) + _5619;
        _5634 = _5493;
        _5635 = _5494;
        _5636 = _5495;
        _5637 = _5496;
        // [sem: expr_sat]
        _5638 = saturate((((_5621 - _5627) + ((saturate(exp2((_5496 - _5606) * 1.442695e+06f)) - _5621) * _5601)) * frac(_5470)) + _5627);
      } else {
        _5634 = 0.0f;
        _5635 = 0.0f;
        _5636 = 0.0f;
        _5637 = 0.0f;
        _5638 = 1.0f;  // [sem: expr_sat]
      }
      _5640 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
      _5641 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
      _5642 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
      _5644 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
      _5645 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
      _5646 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
      _5648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
      _5649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
      _5650 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
      _5652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
      _5653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
      _5654 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
      _5658 = mad(_5648, _5045, mad(_5644, _5044, (_5640 * _5043))) + _5652;
      _5662 = mad(_5649, _5045, mad(_5645, _5044, (_5641 * _5043))) + _5653;
      _5666 = mad(_5650, _5045, mad(_5646, _5044, (_5642 * _5043))) + _5654;
      _5668 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _5669 = 4.0f / _5668;
      _5670 = 1.0f - _5669;
      if (!or(or((!(_5658 <= _5670)), (!(_5658 >= _5669))), (!(_5662 <= _5670)))) {
        _5681 = and((_5666 >= -1.0f), and((_5666 <= 1.0f), (_5662 >= _5669)));
        _5689 = ((int)(uint)(_5681));
        _5690 = select(_5681, 1, _5458);
        _5691 = select(_5681, _5658, _5459);
        _5692 = select(_5681, _5662, _5460);
        _5693 = select(_5681, _5666, _5461);
        _5694 = select(_5681, 1e-05f, _5463);
      } else {
        _5689 = 0;
        _5690 = _5458;
        _5691 = _5459;
        _5692 = _5460;
        _5693 = _5461;
        _5694 = _5463;
      }
      _5696 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
      _5697 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
      _5698 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
      _5700 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
      _5701 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
      _5702 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
      _5704 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
      _5705 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
      _5706 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
      _5708 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
      _5709 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
      _5710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
      _5714 = mad(_5704, _5045, mad(_5700, _5044, (_5696 * _5043))) + _5708;
      _5718 = mad(_5705, _5045, mad(_5701, _5044, (_5697 * _5043))) + _5709;
      _5722 = mad(_5706, _5045, mad(_5702, _5044, (_5698 * _5043))) + _5710;
      if (!or(or((!(_5714 <= _5670)), (!(_5714 >= _5669))), (!(_5718 <= _5670)))) {
        _5733 = and((_5722 >= -1.0f), and((_5718 >= _5669), (_5722 <= 1.0f)));
        _5741 = select(_5733, 1, _5689);
        _5742 = select(_5733, 0, _5690);
        _5743 = select(_5733, _5714, _5691);
        _5744 = select(_5733, _5718, _5692);
        _5745 = select(_5733, _5722, _5693);
        _5746 = select(_5733, 1e-05f, _5694);
      } else {
        _5741 = _5689;
        _5742 = _5690;
        _5743 = _5691;
        _5744 = _5692;
        _5745 = _5693;
        _5746 = _5694;
      }
      [branch]
      if (!(_5741 == 0)) {
        _5749 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _5756 = (int)(floor((_5743 * _5749) + -0.5f));
        _5757 = (int)(floor((_5744 * _5668) + -0.5f));
        _5760 = (uint)((uint)(_5756)) + (uint)(1);
        _5761 = (uint)((uint)(_5757)) + (uint)(1);
        if (!or(((uint)_5756 > (uint)((int)((uint)(_5749)))), ((uint)_5757 > (uint)((int)((uint)(_5668)))))) {
          _5776 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5756, _5757, _5742, 0)))).x);
          _5777 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5760, _5757, _5742, 0)))).x);
          _5778 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5756, _5761, _5742, 0)))).x);
          _5779 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5760, _5761, _5742, 0)))).x);
        } else {
          _5776 = _5634;
          _5777 = _5635;
          _5778 = _5636;
          _5779 = _5637;
        }
        bool __branch_chain_5775;
        if (_5048) {
          __branch_chain_5775 = true;
        } else {
          _5782 = _moonDirection.y;
          if (_5047 > _5782) {
            __branch_chain_5775 = true;
          } else {
            __branch_chain_5775 = false;
          }
        }
        if (__branch_chain_5775) {
          _5785 = _sunDirection.x;
          _5786 = _sunDirection.z;
          _5791 = _5785;
          _5792 = _5047;
          _5793 = _5786;
        } else {
          _5788 = _moonDirection.x;
          _5789 = _moonDirection.z;
          _5791 = _5788;
          _5792 = _5782;
          _5793 = _5789;
        }
        _5799 = (_5746 - (saturate(-0.0f - dot(float3(_5791, _5792, _5793), float3(_4513, _4517, _4520))) * 0.0001f)) + _5745;
        _5812 = min(((float)((bool)(_5776 > _5799))), min(min(((float)((bool)(_5777 > _5799))), ((float)((bool)(_5778 > _5799)))), ((float)((bool)(_5779 > _5799)))));
      } else {
        _5812 = _5638;
      }
      _5814 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _5815 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _5816 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _5820 = (_5148 - _5814) + _5043;
      _5821 = (_5149 - _5815) + _5044;
      _5822 = (_5150 - _5816) + _5045;
      _5824 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
      _5825 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
      _5826 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
      _5828 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
      _5829 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
      _5830 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
      _5832 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
      _5833 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
      _5834 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
      _5836 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
      _5837 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
      _5838 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
      _5842 = mad(_5832, _5822, mad(_5828, _5821, (_5820 * _5824))) + _5836;
      _5846 = mad(_5833, _5822, mad(_5829, _5821, (_5820 * _5825))) + _5837;
      _5850 = mad(_5834, _5822, mad(_5830, _5821, (_5820 * _5826))) + _5838;
      if (saturate(_5842) == _5842) {
        if (and((_5850 >= 0.0001f), and((_5850 <= 1.0f), (saturate(_5846) == _5846)))) {
          _5865 = frac((_5842 * 1024.0f) + -0.5f);
          _5869 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_5842, _5846));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _5874 = _5850 + -0.005f;
          _5879 = select((_5869.w > _5874), 1.0f, 0.0f);
          _5881 = select((_5869.x > _5874), 1.0f, 0.0f);
          _5888 = ((select((_5869.z > _5874), 1.0f, 0.0f) - _5879) * _5865) + _5879;
          // [sem: expr_sat]
          _5894 = saturate((((((select((_5869.y > _5874), 1.0f, 0.0f) - _5881) * _5865) + _5881) - _5888) * frac((_5846 * 1024.0f) + -0.5f)) + _5888);
        } else {
          _5894 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _5894 = 1.0f;  // [sem: expr_sat]
      }
      _5897 = _5031 * 20.0f;
      _5898 = _5897 * _5897;
      _5907 = (((exp2(_5898 * -0.48089835f) * 3.0f) + exp2(_5898 * -1.442695f)) * 0.25f) * (saturate(min(_5812, _5894)) * _5144);
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _5912 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5907 * _5342) : (_5907 * (((_5342 * 0.61312f) + (_5343 * 0.33951f)) + (_5344 * 0.04737f))));
      _5913 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5907 * _5343) : (_5907 * (((_5342 * 0.0702f) + (_5343 * 0.91636f)) + (_5344 * 0.01345f))));
      _5914 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5907 * _5344) : (_5907 * (((_5342 * 0.02062f) + (_5343 * 0.10958f)) + (_5344 * 0.8698f))));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _5912 = -0.0f;
      _5913 = -0.0f;
      _5914 = -0.0f;
    }
    _5920 = saturate(1.0f - (_169 * 0.001f));  // [sem: expr_sat]
    _5928 = ((_5920 * (_5912 - min(0.0f, (-0.0f - _5028)))) + _4422);
    _5929 = ((_5920 * (_5913 - min(0.0f, (-0.0f - _5029)))) + _4423);
    _5930 = (((_5914 - min(0.0f, (-0.0f - _5030))) * _5920) + _4424);
  } else {
    _5928 = _4422;
    _5929 = _4423;
    _5930 = _4424;
  }
  _5932 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_72, _73)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5932 * _5928)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5932 * _5929)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5932 * _5930)))))))), (half)(half(1.0f - _4376)));
}
