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
  int _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4709;
  float _4710;
  float _4711;
  float _4712;
  int _4714;
  int _4763;
  int _4826;
  int _4827;
  int _4828;
  int _4829;
  float _4884;
  float _4885;
  float _4886;
  float _4895;
  float _4896;
  float _4897;
  float _4898;
  int _4899;
  float _5080;
  float _5081;
  float _5082;
  float _5083;
  float _5100;
  float _5101;
  float _5102;
  float _5128;
  float _5129;
  float _5130;
  float _5131;
  float _5133;
  float _5134;
  float _5135;
  float _5136;
  float _5165;
  float _5166;
  float _5167;
  float _5191;
  float _5225;
  float _5249;
  float _5314;
  float _5415;
  float _5416;
  float _5417;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  int _5794;
  int _5795;
  float _5796;
  float _5797;
  float _5798;
  float _5799;
  int _5846;
  int _5847;
  float _5848;
  float _5849;
  float _5850;
  float _5851;
  float _5881;
  float _5882;
  float _5883;
  float _5884;
  float _5896;
  float _5897;
  float _5898;
  float _5917;
  float _5999;
  float _6017;
  float _6018;
  float _6019;
  float _6033;
  float _6034;
  float _6035;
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
  float _945;
  float _947;
  float _948;
  float _949;
  float _950;
  float _953;
  float _954;
  float _958;
  float _979;
  float _991;
  bool _1011;
  float _1013;
  float _1020;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1044;
  float _1045;
  float _1046;
  float _1047;
  float _1049;
  float _1050;
  float _1051;
  float _1052;
  float _1054;
  float _1055;
  float _1056;
  float _1057;
  float _1073;
  float _1076;
  float _1079;
  float _1080;
  float _1094;
  float _1095;
  int _1098;
  int _1099;
  float _1107;
  float _1119;
  float _1120;
  float _1121;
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
  float _1186;
  float _1193;
  float _1194;
  float4 _1216;
  float _1217;
  float _1218;
  float _1219;
  float _1220;
  float _1234;
  float _1235;
  float _1236;
  float4 _1244;
  float _1245;
  float _1246;
  float _1247;
  int _1254;
  int _1255;
  int _1256;
  int _1269;
  float _1285;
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
  float _1355;
  float _1356;
  float _1357;
  float _1358;
  float _1372;
  float _1373;
  float _1374;
  float4 _1382;
  float _1383;
  float _1384;
  float _1385;
  int _1392;
  int _1393;
  int _1394;
  int _1407;
  float _1415;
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
  float _1441;
  float _1442;
  float _1443;
  float4 _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  float _1465;
  float _1466;
  float _1467;
  float4 _1475;
  float _1476;
  float _1477;
  float _1478;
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
  float _1722;
  float _1723;
  float _1724;
  float _1725;
  float _1739;
  float _1740;
  float _1741;
  float4 _1749;
  float _1750;
  float _1751;
  float _1752;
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
  float _1814;
  float _1815;
  float _1816;
  float _1817;
  float _1831;
  float _1832;
  float _1833;
  float4 _1841;
  float _1842;
  float _1843;
  float _1844;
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
  float _1962;
  float _1963;
  float _1964;
  float _1990;
  float _1991;
  float _1992;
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
  float _2175;
  float _2176;
  float _2177;
  float _2182;
  float _2183;
  float _2184;
  float _2189;
  float _2193;
  float _2208;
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
  float _2346;
  float _2347;
  float _2348;
  float _2350;
  float _2351;
  float _2352;
  float _2354;
  float _2355;
  float _2356;
  float _2358;
  float _2359;
  float _2360;
  float _2372;
  float _2377;
  float _2378;
  float _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2400;
  half4 _2405;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2424;
  float _2425;
  float _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2434;
  float _2435;
  float _2436;
  float _2438;
  float _2439;
  float _2440;
  float _2442;
  float _2443;
  float _2444;
  float _2446;
  float _2447;
  float _2448;
  float _2452;
  float _2456;
  float _2462;
  float _2463;
  float _2464;
  bool _2471;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
  float _2481;
  float _2482;
  float _2484;
  float _2485;
  float _2486;
  float _2488;
  float _2489;
  float _2490;
  float _2492;
  float _2493;
  float _2494;
  float _2496;
  float _2497;
  float _2498;
  float _2502;
  float _2506;
  bool _2517;
  float _2518;
  float _2519;
  float _2520;
  int _2521;
  float _2524;
  float _2527;
  float _2528;
  int _2531;
  int _2532;
  uint _2535;
  uint _2536;
  half4 _2553;
  int _2567;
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
  float4 _2581;
  float _2582;
  float _2583;
  float _2584;
  float _2585;
  float4 _2587;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2592;
  float _2596;
  float _2600;
  float _2604;
  float _2607;
  float _2608;
  float _2609;
  float _2610;
  float _2611;
  float _2613;
  float _2629;
  float _2633;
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
  float _2717;
  float _2718;
  float _2719;
  float _2721;
  float _2722;
  float _2723;
  float _2725;
  float _2726;
  float _2727;
  float _2729;
  float _2730;
  float _2731;
  float _2735;
  float _2739;
  float _2743;
  float _2745;
  float _2746;
  float _2747;
  bool _2758;
  float _2773;
  float _2774;
  float _2775;
  float _2777;
  float _2778;
  float _2779;
  float _2781;
  float _2782;
  float _2783;
  float _2785;
  float _2786;
  float _2787;
  float _2791;
  float _2795;
  float _2799;
  bool _2810;
  float _2826;
  int _2833;
  int _2834;
  uint _2837;
  uint _2838;
  uint _2857;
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
  float4 _2871;
  float _2872;
  float _2873;
  float _2874;
  float _2875;
  float4 _2877;
  float _2878;
  float _2879;
  float _2880;
  float _2881;
  float _2882;
  float _2886;
  float _2890;
  float _2894;
  float _2897;
  float _2898;
  float _2899;
  float _2900;
  float _2901;
  float _2903;
  float _2919;
  float _2923;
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
  float _2962;
  float _2966;
  float _2969;
  float _2970;
  float _2972;
  float _2973;
  float _2983;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3008;
  float _3009;
  float _3011;
  float _3012;
  float _3013;
  float _3015;
  float _3016;
  float _3017;
  float _3019;
  float _3020;
  float _3021;
  float _3023;
  float _3024;
  float _3025;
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
  float _3103;
  bool _3104;
  float _3107;
  float _3110;
  float _3111;
  float _3113;
  float _3114;
  float _3121;
  float _3125;
  float _3127;
  float _3131;
  float _3132;
  float _3135;
  float _3142;
  float _3147;
  float _3149;
  float _3157;
  float _3159;
  float _3163;
  float _3164;
  float _3167;
  float _3174;
  float _3179;
  float _3181;
  float _3187;
  float _3188;
  float _3189;
  float _3190;
  float _3198;
  float _3199;
  float _3205;
  float _3210;
  float _3212;
  float _3214;
  float _3216;
  float _3218;
  float _3224;
  float _3225;
  float _3231;
  float2 _3259;
  int _3263;
  float _3276;
  float _3277;
  float _3278;
  float _3279;
  float _3281;
  float _3283;
  float _3287;
  float _3290;
  float _3293;
  float _3299;
  float _3300;
  float _3301;
  float _3320;
  float _3322;
  float _3328;
  float _3336;
  float _3340;
  float _3343;
  float _3349;
  float _3368;
  float _3369;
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
  float _3536;
  float _3539;
  float _3540;
  float _3544;
  float _3545;
  float _3546;
  float _3547;
  float _3549;
  float _3559;
  float _3562;
  float _3563;
  float _3565;
  float _3566;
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
  float _3647;
  float _3650;
  float _3651;
  int _3654;
  int _3655;
  uint _3658;
  uint _3659;
  int _3678;
  float4 _3680;
  float _3681;
  float _3682;
  float _3683;
  float _3684;
  float4 _3686;
  float _3687;
  float _3688;
  float _3689;
  float _3690;
  float4 _3692;
  float _3693;
  float _3694;
  float _3695;
  float _3696;
  float4 _3698;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  float _3703;
  float _3707;
  float _3711;
  float _3715;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3722;
  float _3724;
  float _3740;
  float _3744;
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
  float _3894;
  int _3901;
  int _3902;
  uint _3905;
  uint _3906;
  float _3927;
  float _3930;
  float _3931;
  float _3933;
  float _3934;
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
  float _4056;
  float _4060;
  float _4062;
  float _4065;
  float _4067;
  float _4069;
  float _4076;
  float _4081;
  float _4083;
  float _4091;
  float _4093;
  float _4096;
  float _4098;
  float _4100;
  float _4107;
  float _4112;
  float _4114;
  float _4120;
  float _4121;
  float _4122;
  float _4123;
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
  float _4346;
  float _4347;
  float _4348;
  float _4349;
  float _4363;
  float _4364;
  float _4365;
  float4 _4373;
  float _4374;
  float _4375;
  float _4376;
  int _4383;
  int _4384;
  int _4385;
  int _4398;
  float _4405;
  float _4406;
  float _4407;
  float _4412;
  float _4413;
  float _4414;
  float _4421;
  float _4425;
  float _4444;
  float _4445;
  bool _4446;
  float4 _4454;
  float _4472;
  float _4477;
  float _4478;
  float _4481;
  float4 _4485;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4494;
  float _4496;
  float _4499;
  float _4500;
  float _4504;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4522;
  int _4538;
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
  float _4627;
  float _4630;
  float4 _4634;
  float _4635;
  float _4636;
  float _4637;
  float _4638;
  float _4652;
  float _4653;
  float _4654;
  float4 _4662;
  float _4663;
  float _4664;
  float _4665;
  int _4672;
  int _4673;
  int _4674;
  int _4687;
  float _4702;
  float4 _4716;
  float _4717;
  float _4718;
  float _4719;
  float _4720;
  float _4725;
  float _4726;
  float _4727;
  float4 _4735;
  float _4736;
  float _4737;
  float _4738;
  float _4739;
  float _4740;
  float _4741;
  int _4757;
  float4 _4765;
  float _4766;
  float _4767;
  float _4768;
  float _4769;
  float _4783;
  float _4784;
  float _4785;
  float4 _4793;
  float _4794;
  float _4795;
  float _4796;
  int _4803;
  int _4804;
  int _4805;
  int _4818;
  int _4840;
  float _4849;
  float _4852;
  float _4853;
  float4 _4855;
  float _4856;
  float _4857;
  float _4858;
  float _4888;
  float _4889;
  float _4890;
  float _4892;
  float _4893;
  int _4901;
  int _4904;
  int _4906;
  int16_t _4909;
  half _4912;
  half _4913;
  half _4914;
  float _4920;
  float _4921;
  float _4922;
  float _4947;
  float _4948;
  float _4949;
  float _4961;
  float _4962;
  float _4963;
  float _4965;
  bool _4967;
  float _4971;
  float _5008;
  float _5011;
  float _5014;
  float _5042;
  float _5045;
  float _5048;
  float _5049;
  float _5053;
  float _5054;
  float _5055;
  float _5066;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  int _5077;
  float _5086;
  float _5103;
  float _5107;
  float _5108;
  float _5109;
  float _5112;
  float _5115;
  float _5119;
  float _5120;
  float _5121;
  int _5122;
  float _5148;
  float _5149;
  float _5150;
  float _5152;
  bool _5153;
  float _5156;
  float _5159;
  float _5160;
  float _5162;
  float _5163;
  float _5170;
  float _5174;
  float _5176;
  float _5180;
  float _5182;
  float _5183;
  float _5186;
  float _5193;
  float _5198;
  float _5200;
  float _5208;
  float _5210;
  float _5214;
  float _5216;
  float _5217;
  float _5220;
  float _5227;
  float _5232;
  float _5234;
  float _5240;
  float _5241;
  float _5242;
  float _5243;
  float _5251;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5258;
  float _5259;
  float _5265;
  float _5270;
  float _5272;
  float _5276;
  float _5284;
  float _5291;
  float2 _5319;
  int _5323;
  float _5336;
  float _5337;
  float _5341;
  float _5343;
  float _5359;
  float _5360;
  float _5361;
  float _5380;
  float _5382;
  float _5388;
  float _5396;
  float _5400;
  float _5403;
  float _5409;
  float _5428;
  float _5429;
  float _5437;
  float _5439;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5466;
  float _5467;
  float _5468;
  float _5472;
  float _5473;
  float _5474;
  float _5476;
  float _5477;
  float _5478;
  float _5480;
  float _5481;
  float _5482;
  float _5484;
  float _5485;
  float _5486;
  float _5488;
  float _5489;
  float _5490;
  float _5494;
  float _5498;
  float _5504;
  float _5505;
  float _5506;
  bool _5513;
  float _5519;
  float _5520;
  float _5521;
  float _5525;
  float _5526;
  float _5527;
  float _5529;
  float _5530;
  float _5531;
  float _5533;
  float _5534;
  float _5535;
  float _5537;
  float _5538;
  float _5539;
  float _5541;
  float _5542;
  float _5543;
  float _5547;
  float _5551;
  bool _5562;
  int _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5568;
  float _5571;
  float _5574;
  float _5575;
  int _5578;
  int _5579;
  uint _5582;
  uint _5583;
  int _5602;
  float4 _5604;
  float _5605;
  float _5606;
  float _5607;
  float _5608;
  float4 _5610;
  float _5611;
  float _5612;
  float _5613;
  float _5614;
  float4 _5616;
  float _5617;
  float _5618;
  float _5619;
  float _5620;
  float4 _5622;
  float _5623;
  float _5624;
  float _5625;
  float _5626;
  float _5627;
  float _5631;
  float _5635;
  float _5639;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5648;
  float _5664;
  float _5668;
  float _5670;
  float _5682;
  float _5686;
  float _5687;
  float _5688;
  float _5689;
  float _5690;
  float _5691;
  float _5694;
  float _5697;
  float _5700;
  float _5702;
  float _5706;
  float _5711;
  float _5724;
  float _5726;
  float _5732;
  float _5745;
  float _5746;
  float _5747;
  float _5749;
  float _5750;
  float _5751;
  float _5753;
  float _5754;
  float _5755;
  float _5757;
  float _5758;
  float _5759;
  float _5763;
  float _5767;
  float _5771;
  float _5773;
  float _5774;
  float _5775;
  bool _5786;
  float _5801;
  float _5802;
  float _5803;
  float _5805;
  float _5806;
  float _5807;
  float _5809;
  float _5810;
  float _5811;
  float _5813;
  float _5814;
  float _5815;
  float _5819;
  float _5823;
  float _5827;
  bool _5838;
  float _5854;
  int _5861;
  int _5862;
  uint _5865;
  uint _5866;
  float _5887;
  float _5890;
  float _5891;
  float _5893;
  float _5894;
  float _5904;
  float _5919;
  float _5920;
  float _5921;
  float _5925;
  float _5926;
  float _5927;
  float _5929;
  float _5930;
  float _5931;
  float _5933;
  float _5934;
  float _5935;
  float _5937;
  float _5938;
  float _5939;
  float _5941;
  float _5942;
  float _5943;
  float _5947;
  float _5951;
  float _5955;
  float _5970;
  float4 _5974;
  float _5979;
  float _5984;
  float _5986;
  float _5993;
  float _6002;
  float _6003;
  float _6012;
  float _6025;
  float _6037;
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
      if (!(((((int)_291 >= (int)((int)(_254 + -63.0f))) && ((int)_291 < (int)((int)(_254 + 63.0f)))) && (((int)_292 >= (int)((int)(_255 + -31.0f))) && ((int)_292 < (int)((int)(_255 + 31.0f))))) && (((int)_293 >= (int)((int)(_256 + -63.0f))) && ((int)_293 < (int)((int)(_256 + 63.0f)))))) {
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
    _316 = -0.0f - _207;
    _317 = -0.0f - _208;
    _318 = -0.0f - _209;
    _322 = min(_211, (((float)((int)((int)((uint)(1) << (_309 & 31))))) * _311));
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
      if (!(((((int)_370 >= (int)((int)(_333 + -63.0f))) && ((int)_370 < (int)((int)(_333 + 63.0f)))) && (((int)_371 >= (int)((int)(_334 + -31.0f))) && ((int)_371 < (int)((int)(_334 + 31.0f))))) && (((int)_372 >= (int)((int)(_335 + -63.0f))) && ((int)_372 < (int)((int)(_335 + 63.0f)))))) {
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
    if ((_388 != -10000) && ((int)_388 < (int)4)) {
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
          if (((((int)_436 >= (int)((int)(_399 + -63.0f))) && ((int)_436 < (int)((int)(_399 + 63.0f)))) && (((int)_437 >= (int)((int)(_400 + -31.0f))) && ((int)_437 < (int)((int)(_400 + 31.0f))))) && (((int)_438 >= (int)((int)(_401 + -63.0f))) && ((int)_438 < (int)((int)(_401 + 63.0f))))) {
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
          _478 = (_474 != 0) && ((uint)((int)(_474) + (int)(4)) < (uint)3145729);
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
            if (((((int)_529 >= (int)((int)(_492 + -63.0f))) && ((int)_529 < (int)((int)(_492 + 63.0f)))) && (((int)_530 >= (int)((int)(_493 + -31.0f))) && ((int)_530 < (int)((int)(_493 + 31.0f))))) && (((int)_531 >= (int)((int)(_494 + -63.0f))) && ((int)_531 < (int)((int)(_494 + 63.0f))))) {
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
                    break;
                    break;
                  }
                  _617 = (int)(_574) + (int)(1);
                  if (((int)_617 < (int)2) && (_616 == 0)) {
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
                if (((int)_580 < (int)2) && (_616 == 0)) {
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
              if ((_628 != 0) && ((uint)((int)(_628) + (int)(4)) < (uint)3145729)) {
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
        _945 = _exposure3.w;
        _947 = max(1e-06f, (_945 * 0.001f));
        _948 = max(_947, _941);
        _949 = max(_947, _942);
        _950 = max(_947, _943);
        _953 = dot(float3(_948, _949, _950), float3(0.212671f, 0.71516f, 0.072169f));
        _954 = min((max(0.0005f, _945) * 512.0f), _953);
        _958 = max(1e-09f, _953);
        _963 = ((_954 * _948) / _958);
        _964 = ((_954 * _949) / _958);
        _965 = ((_954 * _950) / _958);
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
      _991 = _renderParams2.y;
      _996 = _239;
      _997 = _240;
      _998 = _241;
      _999 = _223.w;
      _1000 = _217.x;
      _1001 = _217.y;
      _1002 = _217.z;
      _1003 = _217.w;
      _1004 = _243;
      _1005 = (_991 * _987);
      _1006 = (_991 * _988);
      _1007 = (_991 * _989);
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
  _1013 = _lightingParams.z;
  if ((_171 > (_1013 * 0.875f)) && (!_1011)) {
    _1020 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1024 = (_171 < (_1020 * 11585.126f));
  } else {
    _1024 = false;
  }
  _1032 = _diffViewPosAccurate.x;
  _1033 = _diffViewPosAccurate.y;
  _1034 = _diffViewPosAccurate.z;
  _1035 = ((_1009 * _207) + _166) + _1032;
  _1036 = ((_1009 * _208) + _167) + _1033;
  _1037 = ((_1009 * _209) + _168) + _1034;
  _1039 = _viewProjRelativePrev[0].x;
  _1040 = _viewProjRelativePrev[1].x;
  _1041 = _viewProjRelativePrev[2].x;
  _1042 = _viewProjRelativePrev[3].x;
  _1044 = _viewProjRelativePrev[0].y;
  _1045 = _viewProjRelativePrev[1].y;
  _1046 = _viewProjRelativePrev[2].y;
  _1047 = _viewProjRelativePrev[3].y;
  _1049 = _viewProjRelativePrev[0].z;
  _1050 = _viewProjRelativePrev[1].z;
  _1051 = _viewProjRelativePrev[2].z;
  _1052 = _viewProjRelativePrev[3].z;
  _1054 = _viewProjRelativePrev[0].w;
  _1055 = _viewProjRelativePrev[1].w;
  _1056 = _viewProjRelativePrev[2].w;
  _1057 = _viewProjRelativePrev[3].w;
  _1073 = mad(_1052, _1037, mad(_1047, _1036, (_1042 * _1035))) + _1057;
  _1076 = (mad(_1051, _1037, mad(_1046, _1036, (_1041 * _1035))) + _1056) / _1073;
  _1079 = (((mad(_1049, _1037, mad(_1044, _1036, (_1039 * _1035))) + _1054) / _1073) * 0.5f) + 0.5f;
  _1080 = 0.5f - (((mad(_1050, _1037, mad(_1045, _1036, (_1040 * _1035))) + _1055) / _1073) * 0.5f);
  bool __defer_1023_1093 = false;
  if (_210) {
    if (_1011) {
      __defer_1023_1093 = true;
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
      __defer_1023_1093 = true;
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
  if (__defer_1023_1093) {
    _1094 = _bufferSizeAndInvSize.x;
    _1095 = _bufferSizeAndInvSize.y;
    _1098 = (int)(_1079 * _1094);
    _1099 = (int)(_1080 * _1095);
    _1107 = _170 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1098, _1099, 0)))).x) & 16777215)))) * 5.960465e-08f));
    if ((_1076 > 0.0f) && (((_1079 >= 0.0f) && (_1079 <= 1.0f)) && ((_1080 >= 0.0f) && (_1080 <= 1.0f)))) {
      _1119 = _viewDir.x;
      _1120 = _viewDir.y;
      _1121 = _viewDir.z;
      if (((_1107 - dot(float3(_1119, _1120, _1121), float3(_1032, _1033, _1034))) > 0.0f) && (abs(_1107 - _1073) < max(0.5f, (_1073 * 0.05f)))) {
        _1134 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1079, _1080), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1134.w >= 0.0f))) {
          _1145 = __3__36__0__0__g_sceneNormal.Load(int3(_1098, _1099, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
          _1161 = min(1.0f, ((((float)((uint)((uint)(_1145.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1165 = rsqrt(dot(float3(_1161, _1162, _1163), float3(_1161, _1162, _1163)));  // [sem: invLength]
          _1166 = _1165 * _1161;
          _1167 = _1165 * _1162;
          _1168 = _1165 * _1163;
          _1174 = select((dot(float3((-0.0f - _207), (-0.0f - _208), (-0.0f - _209)), float3(_1166, _1167, _1168)) > 0.2f), 1.0f, 0.0f);
          _1176 = saturate(_171 * 0.01f);  // [sem: expr_sat]
          _1184 = (float)((bool)(abs(_170 - _1107) < (_1107 * 0.5f)));
          _1186 = _renderParams2.x;
          if (_210) {
            _1189 = _1166;
            _1190 = _1167;
            _1191 = _1168;
            _1192 = 0.8f;
          } else {
            _1189 = _996;
            _1190 = _997;
            _1191 = _998;
            _1192 = _999;
          }
          _1193 = _1186 * _1186;
          _1194 = ((_1174 - (_1174 * _1176)) + _1176) * _1193;
          _1203 = ((_1009 * 0.9999f) * _1186);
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
  }
  _1214 = 0;
  int __loop_exit_1213 = -1;
  while(true) {
    _1216 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1214) + (int)(20)))];
    _1217 = _1216.x;
    _1218 = _1216.y;
    _1219 = _1216.z;
    _1220 = _1216.w;
    _1234 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1235 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1236 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1244 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1214) + (int)(36)))];
    _1245 = _1244.x;
    _1246 = _1244.y;
    _1247 = _1244.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1262 = RenoDXSurfelVoxelJitter(float3(((_1234 + _166) * _1220) + _1245, ((_1235 + _167) * _1220) + _1246, ((_1236 + _168) * _1220) + _1247), float2(_83, _84), _181, _frameNumber.x);
    _1254 = (int)(floor(_rndx_surfel_jitter_1262.x));
    _1255 = (int)(floor(_rndx_surfel_jitter_1262.y));
    _1256 = (int)(floor(_rndx_surfel_jitter_1262.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1254 >= (int)((int)(_1217 + -63.0f))) && ((int)_1254 < (int)((int)(_1217 + 63.0f)))) && (((int)_1255 >= (int)((int)(_1218 + -31.0f))) && ((int)_1255 < (int)((int)(_1218 + 31.0f))))) && (((int)_1256 >= (int)((int)(_1219 + -63.0f))) && ((int)_1256 < (int)((int)(_1219 + 63.0f))))) {
      __loop_exit_1213 = 0;
      break;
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
    __loop_exit_1213 = 1;
    break;
    break;
  }
  if (__loop_exit_1213 == 0) {
    _1275 = (_1254 & 127);
    _1276 = _1214;
  }
  if (!(_1275 == -10000)) {
    _1283 = ((float)((int)((int)((uint)(1) << (_1276 & 31)))));
  } else {
    _1283 = 1.0f;
  }
  _1285 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1289 = select(_198, (((frac(frac(dot(float2(((_181 * 32.665f) + _83), ((_181 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1283) * _1285), 0.0f);
  if (_1024) {
    _1291 = _1013 * 1.3434899f;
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
      _1355 = _1354.x;
      _1356 = _1354.y;
      _1357 = _1354.z;
      _1358 = _1354.w;
      _1372 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1373 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1374 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1382 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1352) + (int)(36)))];
      _1383 = _1382.x;
      _1384 = _1382.y;
      _1385 = _1382.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1400 = RenoDXSurfelVoxelJitter(float3(((_1372 + _1344) * _1358) + _1383, ((_1373 + _1345) * _1358) + _1384, ((_1374 + _1346) * _1358) + _1385), float2(_83, _84), _181, _frameNumber.x);
      _1392 = (int)(floor(_rndx_surfel_jitter_1400.x));
      _1393 = (int)(floor(_rndx_surfel_jitter_1400.y));
      _1394 = (int)(floor(_rndx_surfel_jitter_1400.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_1392 >= (int)((int)(_1355 + -63.0f))) && ((int)_1392 < (int)((int)(_1355 + 63.0f)))) && (((int)_1393 >= (int)((int)(_1356 + -31.0f))) && ((int)_1393 < (int)((int)(_1356 + 31.0f))))) && (((int)_1394 >= (int)((int)(_1357 + -63.0f))) && ((int)_1394 < (int)((int)(_1357 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((_1410 == -10000) || ((int)_1410 > (int)4))) {
      _1415 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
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
      _1441 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1442 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1443 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1350 > 0.0f) {
        _1447 = 0;
        _1448 = 0.0f;
        _1449 = 0.0f;
        _1450 = _1422;
        _1451 = _1421;
        _1452 = _1420;
        int __loop_exit_1446 = -1;
        while(true) {
          _1454 = 0;
          int __loop_exit_1453 = -1;
          while(true) {
            _1456 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1454) + (int)(20)))];
            _1457 = _1456.x;
            _1458 = _1456.y;
            _1459 = _1456.z;
            _1460 = _1456.w;
            _1465 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1466 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1467 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1475 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1454) + (int)(36)))];
            _1476 = _1475.x;
            _1477 = _1475.y;
            _1478 = _1475.z;
            _1479 = ((_1465 + _1452) * _1460) + _1476;
            _1480 = ((_1466 + _1451) * _1460) + _1477;
            _1481 = ((_1467 + _1450) * _1460) + _1478;
            bool __defer_1453_1496 = false;
            if (!((_1481 >= (_1459 + -63.0f)) && ((_1479 >= (_1457 + -63.0f)) && (_1480 >= (_1458 + -31.0f)))) || (((_1481 >= (_1459 + -63.0f)) && ((_1479 >= (_1457 + -63.0f)) && (_1480 >= (_1458 + -31.0f)))) && (!((_1481 < (_1459 + 63.0f)) && ((_1479 < (_1457 + 63.0f)) && (_1480 < (_1458 + 31.0f))))))) {
              __defer_1453_1496 = true;
            } else {
              __loop_exit_1453 = 0;
              break;
            }
            if (__defer_1453_1496) {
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
            }
            break;
          }
          if (__loop_exit_1453 == 0) {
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
              _1505 = _1504 * _1285;
              _1506 = 1.0f / _1504;
              _1507 = _1415 * 0.0078125f;
              _1516 = _1506 * ((_1452 * _1507) + _1441);
              _1517 = _1506 * (((_1415 * 0.015625f) * _1451) + _1442);
              _1518 = _1506 * ((_1450 * _1507) + _1443);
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
                _1677 = max(_1672, (_1285 * 0.05f));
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
                  continue;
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
                __loop_exit_1446 = 0;
                break;
              }
            }
          }
          break;
        }
        if (__loop_exit_1446 == 0) {
          _1697 = _1449;
          _1698 = _1450;
          _1699 = _1451;
          _1700 = _1452;
          _1701 = _1551;
          _1702 = ((float)((int)(_1454)));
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
        _1706 = _1285 * 0.5f;
        _1710 = _1700 - (_1706 * _207);
        _1711 = _1699 - (_1706 * _208);
        _1712 = _1698 - (_1706 * _209);
        if ((int)_1703 < (int)6) {
          _1719 = 0;
          int __loop_exit_1718 = -1;
          while(true) {
            _1721 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1719) + (int)(20)))];
            _1722 = _1721.x;
            _1723 = _1721.y;
            _1724 = _1721.z;
            _1725 = _1721.w;
            _1739 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1740 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1741 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1749 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1719) + (int)(36)))];
            _1750 = _1749.x;
            _1751 = _1749.y;
            _1752 = _1749.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1767 = RenoDXSurfelVoxelJitterInPlane(float3(((_1739 + _1710) * _1725) + _1750, ((_1740 + _1711) * _1725) + _1751, ((_1741 + _1712) * _1725) + _1752), float2(_83, _84), _181, _frameNumber.x, float3(_207, _208, _209));
            _1759 = (int)(floor(_rndx_surfel_jitter_1767.x));
            _1760 = (int)(floor(_rndx_surfel_jitter_1767.y));
            _1761 = (int)(floor(_rndx_surfel_jitter_1767.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (((((int)_1759 >= (int)((int)(_1722 + -63.0f))) && ((int)_1759 < (int)((int)(_1722 + 63.0f)))) && (((int)_1760 >= (int)((int)(_1723 + -31.0f))) && ((int)_1760 < (int)((int)(_1723 + 31.0f))))) && (((int)_1761 >= (int)((int)(_1724 + -63.0f))) && ((int)_1761 < (int)((int)(_1724 + 63.0f))))) {
              __loop_exit_1718 = 0;
              break;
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
            __loop_exit_1718 = 1;
            break;
            break;
          }
          if (__loop_exit_1718 == 0) {
            _1782 = (_1759 & 127);
            _1783 = (_1760 & 63);
            _1784 = (_1761 & 127);
            _1785 = _1719;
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
            int __loop_exit_1810 = -1;
            while(true) {
              _1813 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1811) + (int)(20)))];
              _1814 = _1813.x;
              _1815 = _1813.y;
              _1816 = _1813.z;
              _1817 = _1813.w;
              _1831 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1832 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1833 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1841 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1811) + (int)(36)))];
              _1842 = _1841.x;
              _1843 = _1841.y;
              _1844 = _1841.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1859 = RenoDXSurfelVoxelJitterInPlane(float3((((_1710 - _1806) + _1831) * _1817) + _1842, (((_1711 - _1806) + _1832) * _1817) + _1843, (((_1712 - _1806) + _1833) * _1817) + _1844), float2(_83, _84), _181, _frameNumber.x, float3(_207, _208, _209));
              _1851 = (int)(floor(_rndx_surfel_jitter_1859.x));
              _1852 = (int)(floor(_rndx_surfel_jitter_1859.y));
              _1853 = (int)(floor(_rndx_surfel_jitter_1859.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_1851 >= (int)((int)(_1814 + -63.0f))) && ((int)_1851 < (int)((int)(_1814 + 63.0f)))) && (((int)_1852 >= (int)((int)(_1815 + -31.0f))) && ((int)_1852 < (int)((int)(_1815 + 31.0f))))) && (((int)_1853 >= (int)((int)(_1816 + -63.0f))) && ((int)_1853 < (int)((int)(_1816 + 63.0f))))) {
                __loop_exit_1810 = 0;
                break;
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
              __loop_exit_1810 = 1;
              break;
              break;
            }
            if (__loop_exit_1810 == 0) {
              _1874 = (_1851 & 127);
              _1875 = (_1852 & 63);
              _1876 = (_1853 & 127);
              _1877 = _1811;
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
                      break;
                      break;
                    }
                    _1939 = (int)(_1896) + (int)(1);
                    if (((int)_1939 < (int)2) && (_1938 == 0)) {
                      _1896 = _1939;
                      _1897 = _1937;
                      _1898 = _1936;
                      _1899 = _1935;
                      _1900 = _1934;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1902 = (int)(_1883) + (int)(1);
                  if (((int)_1902 < (int)2) && (_1938 == 0)) {
                    _1883 = _1902;
                    _1884 = _1937;
                    _1885 = _1936;
                    _1886 = _1935;
                    _1887 = _1934;
                    continue;
                  }
                  _1890 = _1937;
                  _1891 = _1936;
                  _1892 = _1935;
                  _1893 = _1934;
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
                  _1959 = ((float)((int)(_1957))) * _1285;
                  _1961 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1890)) + (uint)(20)))];
                  _1962 = _1961.x;
                  _1963 = _1961.y;
                  _1964 = _1961.z;
                  _1990 = _viewPos.x;
                  _1991 = _viewPos.y;
                  _1992 = _viewPos.z;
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
                      _2089 = (((((float)((uint)((uint)((uint)((uint)(_2006)) >> 24)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1962 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1893)) + (uint)(64)) - (uint)((uint)((int)(_1962))))) & 127)))) * _1959) - _1990);
                      _2090 = (((((float)((uint)((uint)((uint)((uint)(_2008)) >> 24)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1963 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1892)) + (uint)(32)) - (uint)((uint)((int)(_1963))))) & 63)))) * _1959) - _1991);
                      _2091 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2011) >> 8)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1964 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1891)) + (uint)(64)) - (uint)((uint)((int)(_1964))))) & 127)))) * _1959) - _1992);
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
                        _2175 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2176 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2177 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2182 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2183 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2184 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2189 = 1.0f / ((float)((uint)((uint)(_1957))));
                        _2193 = frac(((_2177 * _2091) + _2184) * _2189);
                        _2208 = _exposure3.w;
                        _2218 = select(((int)_1890 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2119, _2116, _2113), float3(select(_2069, _2119, (_2067 * _2063)), select(_2069, _2116, (_2067 * _2064)), select(_2069, _2113, (_2067 * _2065))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2161, _2162, _2163), float3(_2161, _2162, _2163)) < ((_2073 * _2073) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2175 * _2089) + _2182) * _2189), (((_2176 * _2090) + _2183) * _2189), (((((float)((uint)((uint)(_1944)))) + 1.0f) + ((select((_2193 < 0.0f), 1.0f, 0.0f) + _2193) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1959 * 0.25f) * (saturate((dot(float3(_2128, _2129, _2130), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2208) + 1.0f)))))));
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
                    break;
                    break;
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
          } else {
            _2252 = 1.0f;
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
        _2263 = saturate((_1697 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1410 & 31))))) * _1285)) * _2252;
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
    _2346 = _viewProjRelative[0].x;
    _2347 = _viewProjRelative[1].x;
    _2348 = _viewProjRelative[3].x;
    _2350 = _viewProjRelative[0].y;
    _2351 = _viewProjRelative[1].y;
    _2352 = _viewProjRelative[3].y;
    _2354 = _viewProjRelative[0].z;
    _2355 = _viewProjRelative[1].z;
    _2356 = _viewProjRelative[3].z;
    _2358 = _viewProjRelative[0].w;
    _2359 = _viewProjRelative[1].w;
    _2360 = _viewProjRelative[3].w;
    _2372 = mad(_2356, _2342, mad(_2352, _2341, (_2348 * _2340))) + _2360;
    _2377 = (((mad(_2354, _2342, mad(_2350, _2341, (_2346 * _2340))) + _2358) / _2372) * 0.5f) + 0.5f;
    _2378 = 0.5f - (((mad(_2355, _2342, mad(_2351, _2341, (_2347 * _2340))) + _2359) / _2372) * 0.5f);
    if (((_2377 >= 0.0f) && (_2377 <= 1.0f)) && ((_2378 >= 0.0f) && (_2378 <= 1.0f))) {
      _2387 = _viewProjRelative[2].w;
      _2388 = _viewProjRelative[2].z;
      _2389 = _viewProjRelative[2].y;
      _2390 = _viewProjRelative[2].x;
      if (_2291 && (((mad(_2388, _2342, mad(_2389, _2341, (_2390 * _2340))) + _2387) / _2372) > 0.0f)) {
        _2400 = _renderParams.x;
        if (_2400 == 0.0f) {
          _2405 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2377, _2378), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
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
    _2419 = _viewPos.x;
    _2420 = _viewPos.y;
    _2421 = -0.0f - _2420;
    _2422 = _viewPos.z;
    _2423 = _2419 + _2340;
    _2424 = _2420 + _2341;
    _2425 = _2422 + _2342;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2429 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2430 = _2423 - _2427;
    _2431 = _2424 - _2428;
    _2432 = _2425 - _2429;
    _2434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2440 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2442 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2443 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2444 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2446 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2447 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2448 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2452 = mad(_2442, _2432, mad(_2438, _2431, (_2434 * _2430))) + _2446;
    _2456 = mad(_2443, _2432, mad(_2439, _2431, (_2435 * _2430))) + _2447;
    _2462 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2463 = 2.0f / _2462;
    _2464 = 1.0f - _2463;
    _2471 = (((!(_2452 <= _2464)) || (!(_2452 >= _2463))) || (!(_2456 <= _2464))) || (!(_2456 >= _2463));
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2479 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2480 = _2423 - _2477;
    _2481 = _2424 - _2478;
    _2482 = _2425 - _2479;
    _2484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2488 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2490 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2492 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2493 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2494 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2496 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2497 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2498 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2502 = mad(_2492, _2482, mad(_2488, _2481, (_2484 * _2480))) + _2496;
    _2506 = mad(_2493, _2482, mad(_2489, _2481, (_2485 * _2480))) + _2497;
    _2517 = (((!(_2502 <= _2464)) || (!(_2502 >= _2463))) || (!(_2506 <= _2464))) || (!(_2506 >= _2463));
    _2518 = select(_2517, select(_2471, 0.0f, _2452), _2502);
    _2519 = select(_2517, select(_2471, 0.0f, _2456), _2506);
    _2520 = select(_2517, select(_2471, 0.0f, (mad(_2444, _2432, mad(_2440, _2431, (_2436 * _2430))) + _2448)), (mad(_2494, _2482, mad(_2490, _2481, (_2486 * _2480))) + _2498));
    _2521 = select(_2517, select(_2471, -1, 1), 0);
    [branch]
    if (!(_2521 == -1)) {
      _2524 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2527 = (_2518 * _2524) + -0.5f;
      _2528 = (_2519 * _2462) + -0.5f;
      _2531 = (int)(floor(_2527));
      _2532 = (int)(floor(_2528));
      _2535 = (uint)((uint)(_2531)) + (uint)(1);
      _2536 = (uint)((uint)(_2532)) + (uint)(1);
      if (!(((uint)_2531 > (uint)((int)((uint)(_2524)))) || ((uint)_2532 > (uint)((int)((uint)(_2462)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2553 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2518, _2519, ((float)((uint)((uint)(_2521))))), 0.0f);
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
      _2570 = _2569.x;
      _2571 = _2569.y;
      _2572 = _2569.z;
      _2573 = _2569.w;
      _2575 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(112)))];
      _2576 = _2575.x;
      _2577 = _2575.y;
      _2578 = _2575.z;
      _2579 = _2575.w;
      _2581 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(113)))];
      _2582 = _2581.x;
      _2583 = _2581.y;
      _2584 = _2581.z;
      _2585 = _2581.w;
      _2587 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(114)))];
      _2588 = _2587.x;
      _2589 = _2587.y;
      _2590 = _2587.z;
      _2591 = _2587.w;
      _2592 = _2570 * _2518;
      _2596 = _2571 * _2518;
      _2600 = _2572 * _2518;
      _2604 = _2573 * _2518;
      _2607 = mad(_2585, _2559, mad(_2579, _2519, _2604)) + _2591;
      _2608 = (mad(_2582, _2559, mad(_2576, _2519, _2592)) + _2588) / _2607;
      _2609 = (mad(_2583, _2559, mad(_2577, _2519, _2596)) + _2589) / _2607;
      _2610 = (mad(_2584, _2559, mad(_2578, _2519, _2600)) + _2590) / _2607;
      _2611 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2613 = _2518 + (_2611 * 4.0f);
      _2629 = mad(_2585, _2560, mad(_2579, _2519, (_2573 * _2613))) + _2591;
      _2633 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2635 = _2519 - (_2633 * 2.0f);
      _2647 = mad(_2585, _2561, mad(_2579, _2635, _2604)) + _2591;
      _2651 = ((mad(_2582, _2561, mad(_2576, _2635, _2592)) + _2588) / _2647) - _2608;
      _2652 = ((mad(_2583, _2561, mad(_2577, _2635, _2596)) + _2589) / _2647) - _2609;
      _2653 = ((mad(_2584, _2561, mad(_2578, _2635, _2600)) + _2590) / _2647) - _2610;
      _2654 = ((mad(_2582, _2560, mad(_2576, _2519, (_2570 * _2613))) + _2588) / _2629) - _2608;
      _2655 = ((mad(_2583, _2560, mad(_2577, _2519, (_2571 * _2613))) + _2589) / _2629) - _2609;
      _2656 = ((mad(_2584, _2560, mad(_2578, _2519, (_2572 * _2613))) + _2590) / _2629) - _2610;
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
    _2717 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2721 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2722 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2723 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2725 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2726 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2727 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2729 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2730 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2731 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2735 = mad(_2725, _2342, mad(_2721, _2341, (_2717 * _2340))) + _2729;
    _2739 = mad(_2726, _2342, mad(_2722, _2341, (_2718 * _2340))) + _2730;
    _2743 = mad(_2727, _2342, mad(_2723, _2341, (_2719 * _2340))) + _2731;
    _2745 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2746 = 4.0f / _2745;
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
    _2773 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2777 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2778 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2779 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2781 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2782 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2783 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2785 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2786 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2787 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2791 = mad(_2781, _2342, mad(_2777, _2341, (_2773 * _2340))) + _2785;
    _2795 = mad(_2782, _2342, mad(_2778, _2341, (_2774 * _2340))) + _2786;
    _2799 = mad(_2783, _2342, mad(_2779, _2341, (_2775 * _2340))) + _2787;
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
      _2826 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2833 = (int)(floor((_2819 * _2826) + -0.5f));
      _2834 = (int)(floor((_2820 * _2745) + -0.5f));
      _2837 = (uint)((uint)(_2833)) + (uint)(1);
      _2838 = (uint)((uint)(_2834)) + (uint)(1);
      if (!(((uint)_2833 > (uint)((int)((uint)(_2826)))) || ((uint)_2834 > (uint)((int)((uint)(_2745)))))) {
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
      _2860 = _2859.x;
      _2861 = _2859.y;
      _2862 = _2859.z;
      _2863 = _2859.w;
      _2865 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(59)))];
      _2866 = _2865.x;
      _2867 = _2865.y;
      _2868 = _2865.z;
      _2869 = _2865.w;
      _2871 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(60)))];
      _2872 = _2871.x;
      _2873 = _2871.y;
      _2874 = _2871.z;
      _2875 = _2871.w;
      _2877 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(61)))];
      _2878 = _2877.x;
      _2879 = _2877.y;
      _2880 = _2877.z;
      _2881 = _2877.w;
      _2882 = _2860 * _2819;
      _2886 = _2861 * _2819;
      _2890 = _2862 * _2819;
      _2894 = _2863 * _2819;
      _2897 = mad(_2875, _2853, mad(_2869, _2820, _2894)) + _2881;
      _2898 = (mad(_2872, _2853, mad(_2866, _2820, _2882)) + _2878) / _2897;
      _2899 = (mad(_2873, _2853, mad(_2867, _2820, _2886)) + _2879) / _2897;
      _2900 = (mad(_2874, _2853, mad(_2868, _2820, _2890)) + _2880) / _2897;
      _2901 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2903 = _2819 + (_2901 * 8.0f);
      _2919 = mad(_2875, _2854, mad(_2869, _2820, (_2863 * _2903))) + _2881;
      _2923 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2925 = _2820 - (_2923 * 4.0f);
      _2937 = mad(_2875, _2855, mad(_2869, _2925, _2894)) + _2881;
      _2941 = ((mad(_2872, _2855, mad(_2866, _2925, _2882)) + _2878) / _2937) - _2898;
      _2942 = ((mad(_2873, _2855, mad(_2867, _2925, _2886)) + _2879) / _2937) - _2899;
      _2943 = ((mad(_2874, _2855, mad(_2868, _2925, _2890)) + _2880) / _2937) - _2900;
      _2944 = ((mad(_2872, _2854, mad(_2866, _2820, (_2860 * _2903))) + _2878) / _2919) - _2898;
      _2945 = ((mad(_2873, _2854, mad(_2867, _2820, (_2861 * _2903))) + _2879) / _2919) - _2899;
      _2946 = ((mad(_2874, _2854, mad(_2868, _2820, (_2862 * _2903))) + _2880) / _2919) - _2900;
      _2949 = (_2943 * _2945) - (_2942 * _2946);
      _2952 = (_2941 * _2946) - (_2943 * _2944);
      _2955 = (_2942 * _2944) - (_2941 * _2945);
      _2957 = rsqrt(dot(float3(_2949, _2952, _2955), float3(_2949, _2952, _2955)));  // [sem: invLength]
      _2962 = _sunDirection.y;
      bool __branch_chain_2852;
      if (_2962 > 0.0f) {
        __branch_chain_2852 = true;
      } else {
        _2966 = _moonDirection.y;
        if (_2962 > _2966) {
          __branch_chain_2852 = true;
        } else {
          __branch_chain_2852 = false;
        }
      }
      if (__branch_chain_2852) {
        _2969 = _sunDirection.x;
        _2970 = _sunDirection.z;
        _2975 = _2969;
        _2976 = _2962;
        _2977 = _2970;
      } else {
        _2972 = _moonDirection.x;
        _2973 = _moonDirection.z;
        _2975 = _2972;
        _2976 = _2966;
        _2977 = _2973;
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
    _3001 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _3002 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _3003 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _3004 = _2419 - _3001;
    _3005 = _2420 - _3002;
    _3006 = _2422 - _3003;
    _3007 = _3004 + _2340;
    _3008 = _3005 + _2341;
    _3009 = _3006 + _2342;
    _3011 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3015 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3016 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3017 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3019 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3020 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3021 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3023 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3024 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3025 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3029 = mad(_3019, _3009, mad(_3015, _3008, (_3007 * _3011))) + _3023;
    _3033 = mad(_3020, _3009, mad(_3016, _3008, (_3007 * _3012))) + _3024;
    _3037 = mad(_3021, _3009, mad(_3017, _3008, (_3007 * _3013))) + _3025;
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
    _3103 = _sunDirection.y;
    _3104 = (_3103 > 0.0f);
    bool __branch_chain_3080;
    if (_3104) {
      __branch_chain_3080 = true;
    } else {
      _3107 = _moonDirection.y;
      if (_3103 > _3107) {
        __branch_chain_3080 = true;
      } else {
        __branch_chain_3080 = false;
      }
    }
    if (__branch_chain_3080) {
      _3110 = _sunDirection.x;
      _3111 = _sunDirection.z;
      _3116 = _3110;
      _3117 = _3103;
      _3118 = _3111;
    } else {
      _3113 = _moonDirection.x;
      _3114 = _moonDirection.z;
      _3116 = _3113;
      _3117 = _3107;
      _3118 = _3114;
    }
    bool __defer_3115_3123 = false;
    if (_3104) {
      __defer_3115_3123 = true;
    } else {
      _3121 = _moonDirection.y;
      if (_3103 > _3121) {
        __defer_3115_3123 = true;
      } else {
        _3157 = _precomputedAmbient7.w;
        _3159 = _underwaterLightExtinction;
        if (!(_3159 == 0.0f)) {
          _3163 = _atmosphereSeaBaseline;
          _3164 = _underwaterExtinctionStartDepth;
          _3167 = _underwaterExtinctionEndDepth;
          _3172 = saturate(((_2421 - _3164) + _3163) / (_3167 - _3164));  // [sem: expr_sat]
        } else {
          _3172 = 0.0f;  // [sem: expr_sat]
        }
        _3174 = _underwatertExtinctionScale.x;
        _3179 = _exposure0.x;
        _3181 = _inverseExposureBoostMax;
        _3187 = _moonDirection.x;
        _3188 = _moonDirection.z;
        _3189 = _sunDirection.x;
        _3190 = _sunDirection.z;
        _3196 = ((exp2(((-0.0f - ((_3159 * _3172) * _3174)) / min(_3181, max(1.0f, _3179))) * 1.442695f) * _3157) * (0.5f - (dot(float3(_3189, _3103, _3190), float3(_3187, _3121, _3188)) * 0.5f)));
      }
    }
    if (__defer_3115_3123) {
      _3125 = _precomputedAmbient7.y;
      _3127 = _underwaterLightExtinction;
      if (!(_3127 == 0.0f)) {
        _3131 = _atmosphereSeaBaseline;
        _3132 = _underwaterExtinctionStartDepth;
        _3135 = _underwaterExtinctionEndDepth;
        _3140 = saturate(((_2421 - _3132) + _3131) / (_3135 - _3132));  // [sem: expr_sat]
      } else {
        _3140 = 0.0f;  // [sem: expr_sat]
      }
      _3142 = _underwatertExtinctionScale.x;
      _3147 = _exposure0.x;
      _3149 = _inverseExposureBoostMax;
      _3196 = (exp2(((-0.0f - ((_3127 * _3140) * _3142)) / min(_3149, max(1.0f, _3147))) * 1.442695f) * _3125);
    }
    _3198 = _earthRadius;
    _3199 = _2424 + _3198;
    _3205 = sqrt(((_2425 * _2425) + (_2423 * _2423)) + (_3199 * _3199));
    _3210 = dot(float3((_2423 / _3205), (_3199 / _3205), (_2425 / _3205)), float3(_3116, _3117, _3118));
    _3212 = _atmosphereThickness;
    _3214 = _3212 + -16.0f;
    _3216 = min(max(((_3205 - _3198) / _3212), 16.0f), _3214);
    _3218 = _3212 + -32.0f;
    _3224 = max(_3216, 0.0f);
    _3225 = _3198 * 2.0f;
    _3231 = (-0.0f - sqrt((_3224 + _3225) * _3224)) / (_3224 + _3198);
    if (_3210 > _3231) {
      _3254 = ((exp2(log2(saturate((_3210 - _3231) / (1.0f - _3231))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3254 = ((exp2(log2(saturate((_3231 - _3210) / (_3231 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3259 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3216 + -16.0f) / _3218)) * 0.5f) * 0.96875f) + 0.015625f), _3254), 0.0f);
    _3263 = _rayleighScatteringColor;
    _3276 = _mieAerosolDensity;
    _3277 = _mieAerosolAbsorption;
    _3278 = _3277 + 1.0f;
    _3279 = _3276 * 2e-05f;
    _3281 = (_3279 * _3259.y) * _3278;
    _3283 = _ozoneRatio;
    _3287 = (((float)((uint)((uint)(((uint)((uint)(_3263)) >> 16) & 255)))) * 1.9607843e-07f) + (_3283 * 2.0556001e-06f);
    _3290 = (((float)((uint)((uint)(((uint)((uint)(_3263)) >> 8) & 255)))) * 1.9607843e-07f) + (_3283 * 4.9788005e-06f);
    _3293 = (_3283 * 2.1360002e-07f) + (((float)((uint)((uint)(_3263 & 255)))) * 1.9607843e-07f);
    _3299 = exp2(((_3287 * _3259.x) + _3281) * -1.442695f);
    _3300 = exp2(((_3290 * _3259.x) + _3281) * -1.442695f);
    _3301 = exp2(((_3293 * _3259.x) + _3281) * -1.442695f);
    _3320 = sqrt((_2340 * _2340) + (_2342 * _2342));
    _3322 = _cloudAltitude;
    _3328 = (_3322 - (max(((_3320 * _3320) + -400000.0f), 0.0f) * 1e-06f)) - _2420;
    _3336 = _cloudThickness;
    _3340 = (_3336 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3117 > 0.0f))) - (int)((int)(uint)((int)(_3117 < 0.0f)))))) * 0.5f))) + _3328;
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
    _3368 = _cloudScatteringCoefficient;
    _3369 = _distanceScale;
    _3370 = _3368 / _3369;
    _3371 = _3369 * -1.442695f;
    _3377 = saturate(abs(_3117) * 4.0f);  // [sem: expr_sat]
    _3379 = (_3377 * _3377) * exp2((_3371 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3355 * 5e-05f) + 0.5f), ((_3356 - _3328) / _3336), ((_3357 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3370);
    _3386 = ((1.0f - _3379) * saturate(((_2341 - _3336) - _3328) * 0.1f)) + _3379;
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
    _3536 = _exposure3.w;
    _3539 = dot(float3(_3530, _3532, _3534), float3(0.212671f, 0.71516f, 0.072169f));
    _3540 = min((max(0.0005f, _3536) * 4096.0f), _3539);
    _3544 = max(1e-09f, _3539);
    _3545 = (_3540 * _3530) / _3544;
    _3546 = (_3540 * _3532) / _3544;
    _3547 = (_3540 * _3534) / _3544;
    _3549 = _renderParams2.z;
    if ((_103 == 33) || (_103 == 54)) {
      bool __branch_chain_3556;
      if (_3104) {
        __branch_chain_3556 = true;
      } else {
        _3559 = _moonDirection.y;
        if (_3103 > _3559) {
          __branch_chain_3556 = true;
        } else {
          __branch_chain_3556 = false;
        }
      }
      if (__branch_chain_3556) {
        _3562 = _sunDirection.x;
        _3563 = _sunDirection.z;
        _3568 = _3562;
        _3569 = _3103;
        _3570 = _3563;
      } else {
        _3565 = _moonDirection.x;
        _3566 = _moonDirection.z;
        _3568 = _3565;
        _3569 = _3559;
        _3570 = _3566;
      }
      _3575 = rsqrt(dot(float3(_166, _167, _168), float3(_166, _167, _168)));  // [sem: invLength]
      _3576 = _3575 * _166;
      _3577 = _3575 * _167;
      _3578 = _3575 * _168;
      _3582 = _166 - (_126 * 0.04f);
      _3583 = _167 - (_127 * 0.04f);
      _3584 = _168 - (_128 * 0.04f);
      _3588 = (_2419 - _2427) + _3582;
      _3589 = (_2420 - _2428) + _3583;
      _3590 = (_2422 - _2429) + _3584;
      _3594 = mad(_2442, _3590, mad(_2438, _3589, (_3588 * _2434))) + _2446;
      _3598 = mad(_2443, _3590, mad(_2439, _3589, (_3588 * _2435))) + _2447;
      _3609 = (((!(_3594 <= _2464)) || (!(_3594 >= _2463))) || (!(_3598 <= _2464))) || (!(_3598 >= _2463));
      _3617 = (_2419 - _2477) + _3582;
      _3618 = (_2420 - _2478) + _3583;
      _3619 = (_2422 - _2479) + _3584;
      _3623 = mad(_2492, _3619, mad(_2488, _3618, (_3617 * _2484))) + _2496;
      _3627 = mad(_2493, _3619, mad(_2489, _3618, (_3617 * _2485))) + _2497;
      _3638 = (((!(_3623 <= _2464)) || (!(_3623 >= _2463))) || (!(_3627 <= _2464))) || (!(_3627 >= _2463));
      _3640 = select((_3638 && _3609), 0.0f, 0.001f);
      _3641 = select(_3638, select(_3609, 0.0f, _3594), _3623);
      _3642 = select(_3638, select(_3609, 0.0f, _3598), _3627);
      _3643 = select(_3638, select(_3609, 0.0f, (mad(_2444, _3590, mad(_2440, _3589, (_3588 * _2436))) + _2448)), (mad(_2494, _3619, mad(_2490, _3618, (_3617 * _2486))) + _2498));
      _3644 = select(_3638, select(_3609, -1, 1), 0);
      [branch]
      if (!(_3644 == -1)) {
        _3647 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3650 = (_3641 * _3647) + -0.5f;
        _3651 = (_3642 * _2462) + -0.5f;
        _3654 = (int)(floor(_3650));
        _3655 = (int)(floor(_3651));
        _3658 = (uint)((uint)(_3654)) + (uint)(1);
        _3659 = (uint)((uint)(_3655)) + (uint)(1);
        if (!(((uint)_3654 > (uint)((int)((uint)(_3647)))) || ((uint)_3655 > (uint)((int)((uint)(_2462)))))) {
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
        _3681 = _3680.x;
        _3682 = _3680.y;
        _3683 = _3680.z;
        _3684 = _3680.w;
        _3686 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(112)))];
        _3687 = _3686.x;
        _3688 = _3686.y;
        _3689 = _3686.z;
        _3690 = _3686.w;
        _3692 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(113)))];
        _3693 = _3692.x;
        _3694 = _3692.y;
        _3695 = _3692.z;
        _3696 = _3692.w;
        _3698 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(114)))];
        _3699 = _3698.x;
        _3700 = _3698.y;
        _3701 = _3698.z;
        _3702 = _3698.w;
        _3703 = _3681 * _3641;
        _3707 = _3682 * _3641;
        _3711 = _3683 * _3641;
        _3715 = _3684 * _3641;
        _3718 = mad(_3696, _3674, mad(_3690, _3642, _3715)) + _3702;
        _3719 = (mad(_3693, _3674, mad(_3687, _3642, _3703)) + _3699) / _3718;
        _3720 = (mad(_3694, _3674, mad(_3688, _3642, _3707)) + _3700) / _3718;
        _3721 = (mad(_3695, _3674, mad(_3689, _3642, _3711)) + _3701) / _3718;
        _3722 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3724 = _3641 + (_3722 * 4.0f);
        _3740 = mad(_3696, _3675, mad(_3690, _3642, (_3684 * _3724))) + _3702;
        _3744 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3746 = _3642 - (_3744 * 2.0f);
        _3758 = mad(_3696, _3676, mad(_3690, _3746, _3715)) + _3702;
        _3762 = ((mad(_3693, _3676, mad(_3687, _3746, _3703)) + _3699) / _3758) - _3719;
        _3763 = ((mad(_3694, _3676, mad(_3688, _3746, _3707)) + _3700) / _3758) - _3720;
        _3764 = ((mad(_3695, _3676, mad(_3689, _3746, _3711)) + _3701) / _3758) - _3721;
        _3765 = ((mad(_3693, _3675, mad(_3687, _3642, (_3681 * _3724))) + _3699) / _3740) - _3719;
        _3766 = ((mad(_3694, _3675, mad(_3688, _3642, (_3682 * _3724))) + _3700) / _3740) - _3720;
        _3767 = ((mad(_3695, _3675, mad(_3689, _3642, (_3683 * _3724))) + _3701) / _3740) - _3721;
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
      _3823 = mad(_2725, _3584, mad(_2721, _3583, (_2717 * _3582))) + _2729;
      _3827 = mad(_2726, _3584, mad(_2722, _3583, (_2718 * _3582))) + _2730;
      _3831 = mad(_2727, _3584, mad(_2723, _3583, (_2719 * _3582))) + _2731;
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
      _3859 = mad(_2781, _3584, mad(_2777, _3583, (_2773 * _3582))) + _2785;
      _3863 = mad(_2782, _3584, mad(_2778, _3583, (_2774 * _3582))) + _2786;
      _3867 = mad(_2783, _3584, mad(_2779, _3583, (_2775 * _3582))) + _2787;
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
        _3894 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3901 = (int)(floor((_3887 * _3894) + -0.5f));
        _3902 = (int)(floor((_3888 * _2745) + -0.5f));
        _3905 = (uint)((uint)(_3901)) + (uint)(1);
        _3906 = (uint)((uint)(_3902)) + (uint)(1);
        if (!(((uint)_3901 > (uint)((int)((uint)(_3894)))) || ((uint)_3902 > (uint)((int)((uint)(_2745)))))) {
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
        bool __branch_chain_3920;
        if (_3104) {
          __branch_chain_3920 = true;
        } else {
          _3927 = _moonDirection.y;
          if (_3103 > _3927) {
            __branch_chain_3920 = true;
          } else {
            __branch_chain_3920 = false;
          }
        }
        if (__branch_chain_3920) {
          _3930 = _sunDirection.x;
          _3931 = _sunDirection.z;
          _3936 = _3930;
          _3937 = _3103;
          _3938 = _3931;
        } else {
          _3933 = _moonDirection.x;
          _3934 = _moonDirection.z;
          _3936 = _3933;
          _3937 = _3927;
          _3938 = _3934;
        }
        _3944 = (_3886 - (saturate(-0.0f - dot(float3(_3936, _3937, _3938), float3(_3576, _3577, _3578))) * 0.0001f)) + _3889;
        _3957 = min(((float)((bool)(_3921 > _3944))), min(min(((float)((bool)(_3922 > _3944))), ((float)((bool)(_3923 > _3944)))), ((float)((bool)(_3924 > _3944)))));
      } else {
        _3957 = _3815;
      }
      _3958 = _3004 + _3582;
      _3959 = _3005 + _3583;
      _3960 = _3006 + _3584;
      _3964 = mad(_3019, _3960, mad(_3015, _3959, (_3958 * _3011))) + _3023;
      _3968 = mad(_3020, _3960, mad(_3016, _3959, (_3958 * _3012))) + _3024;
      _3972 = mad(_3021, _3960, mad(_3017, _3959, (_3958 * _3013))) + _3025;
      if (saturate(_3964) == _3964) {
        if ((_3972 >= 0.0001f) && ((_3972 <= 1.0f) && (saturate(_3968) == _3968))) {
          _3987 = frac((_3964 * 1024.0f) + -0.5f);
          _3991 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3964, _3968));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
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
      bool __defer_4015_4058 = false;
      if (_3104) {
        __defer_4015_4058 = true;
      } else {
        _4056 = _moonDirection.y;
        if (_3103 > _4056) {
          __defer_4015_4058 = true;
        } else {
          _4091 = _precomputedAmbient7.w;
          _4093 = _underwaterLightExtinction;
          if (!(_4093 == 0.0f)) {
            _4096 = _atmosphereSeaBaseline;
            _4098 = _underwaterExtinctionStartDepth;
            _4100 = _underwaterExtinctionEndDepth;
            _4105 = saturate(((_4096 - _2420) - _4098) / (_4100 - _4098));  // [sem: expr_sat]
          } else {
            _4105 = 0.0f;  // [sem: expr_sat]
          }
          _4107 = _underwatertExtinctionScale.x;
          _4112 = _exposure0.x;
          _4114 = _inverseExposureBoostMax;
          _4120 = _moonDirection.x;
          _4121 = _moonDirection.z;
          _4122 = _sunDirection.x;
          _4123 = _sunDirection.z;
          _4129 = ((exp2(((-0.0f - ((_4093 * _4105) * _4107)) / min(_4114, max(1.0f, _4112))) * 1.442695f) * _4091) * (0.5f - (dot(float3(_4122, _3103, _4123), float3(_4120, _4056, _4121)) * 0.5f)));
        }
      }
      if (__defer_4015_4058) {
        _4060 = _precomputedAmbient7.y;
        _4062 = _underwaterLightExtinction;
        if (!(_4062 == 0.0f)) {
          _4065 = _atmosphereSeaBaseline;
          _4067 = _underwaterExtinctionStartDepth;
          _4069 = _underwaterExtinctionEndDepth;
          _4074 = saturate(((_4065 - _2420) - _4067) / (_4069 - _4067));  // [sem: expr_sat]
        } else {
          _4074 = 0.0f;  // [sem: expr_sat]
        }
        _4076 = _underwatertExtinctionScale.x;
        _4081 = _exposure0.x;
        _4083 = _inverseExposureBoostMax;
        _4129 = (exp2(((-0.0f - ((_4062 * _4074) * _4076)) / min(_4083, max(1.0f, _4081))) * 1.442695f) * _4060);
      }
      _4130 = _2419 + _166;
      _4132 = (_3198 + _2420) + _167;
      _4133 = _2422 + _168;
      _4139 = sqrt(((_4133 * _4133) + (_4130 * _4130)) + (_4132 * _4132));
      _4144 = dot(float3((_4130 / _4139), (_4132 / _4139), (_4133 / _4139)), float3(_3568, _3569, _3570));
      _4147 = min(max(((_4139 - _3198) / _3212), 16.0f), _3214);
      _4154 = max(_4147, 0.0f);
      _4160 = (-0.0f - sqrt((_4154 + _3225) * _4154)) / (_4154 + _3198);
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
      _4227 = (_3322 - (max(((_4221 * _4221) + -400000.0f), 0.0f) * 1e-06f)) - _2420;
      _4237 = _4227 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3569 > 0.0f))) - (int)((int)(uint)((int)(_3569 < 0.0f)))))) * 0.5f)) * _3336);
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
      _4270 = (_4268 * _4268) * exp2((_3371 * _3370) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4252 * 5e-05f) + 0.5f), ((_4253 - _4227) / _3336), ((_4254 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4277 = ((1.0f - _4270) * saturate(((_167 - _3336) - _4227) * 0.1f)) + _4270;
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
    _4310 = (_3549 * _2413) * _4307;
    _4311 = (_3549 * _2414) * _4308;
    _4312 = (_3549 * _2415) * _4309;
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
      _4346 = _4345.x;
      _4347 = _4345.y;
      _4348 = _4345.z;
      _4349 = _4345.w;
      _4363 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4364 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4365 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4373 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4343) + (int)(36)))];
      _4374 = _4373.x;
      _4375 = _4373.y;
      _4376 = _4373.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4276 = RenoDXSurfelVoxelJitter(float3(((_4363 + _2340) * _4349) + _4374, ((_4364 + _2341) * _4349) + _4375, ((_4365 + _2342) * _4349) + _4376), float2(_83, _84), _181, _frameNumber.x);
      _4383 = (int)(floor(_rndx_surfel_jitter_4276.x));
      _4384 = (int)(floor(_rndx_surfel_jitter_4276.y));
      _4385 = (int)(floor(_rndx_surfel_jitter_4276.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_4383 >= (int)((int)(_4346 + -63.0f))) && ((int)_4383 < (int)((int)(_4346 + 63.0f)))) && (((int)_4384 >= (int)((int)(_4347 + -31.0f))) && ((int)_4384 < (int)((int)(_4347 + 31.0f))))) && (((int)_4385 >= (int)((int)(_4348 + -63.0f))) && ((int)_4385 < (int)((int)(_4348 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((uint)_4401 > (uint)3)) {
      _4405 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4406 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4407 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4412 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4413 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4414 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4421 = 1.0f / ((float)((uint)((uint)(1) << (_4401 & 31))));
      _4425 = frac(((_4407 * _2342) + _4414) * _4421);
      // [sem: expr_sat]
      _4442 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4405 * _2340) + _4412) * _4421), (((_4406 * _2341) + _4413) * _4421), (((((float)((uint)((uint)((uint)(_4401)) * (uint)(66)))) + 1.0f) + ((select((_4425 < 0.0f), 1.0f, 0.0f) + _4425) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4442 = 1.0f;  // [sem: expr_sat]
    }
    _4444 = _renderParams.w;
    _4445 = _4444 * _4442;
    _4446 = (_1003 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4454 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4446, (-0.0f - _207), _1204), select(_4446, _208, _1205), select(_4446, (-0.0f - _209), _1206)), 4.0f);
    _4468 = ((_4445 * select(_4446, 0.03125f, _1000)) * _4454.x);
    _4469 = ((_4445 * select(_4446, 0.03125f, _1001)) * _4454.y);
    _4470 = ((_4445 * select(_4446, 0.03125f, _1002)) * _4454.z);
  } else {
    _4468 = _4330;
    _4469 = _4331;
    _4470 = _4332;
  }
  _4472 = _renderParams2.y;
  _4477 = saturate(1.0f - saturate(_2327));  // [sem: expr_sat]
  _4478 = _renderParams2.w;
  _4481 = (_4477 - (_4478 * _4477)) + _4478;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4485 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_207, _208, _209), 4.0f);
  _4490 = _renderParams.w;
  _4491 = _4490 * _4481;
  _4492 = _4491 * _4485.x;
  _4493 = _4491 * _4485.y;
  _4494 = _4491 * _4485.z;
  _4496 = _exposure3.w;
  _4499 = dot(float3(_4492, _4493, _4494), float3(0.212671f, 0.71516f, 0.072169f));
  _4500 = min((max(0.01f, _4496) * 2048.0f), _4499);
  _4504 = max(1e-09f, _4499);
  _4514 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_80, _82, 0))).x) * 2.0f;
  _4515 = _4514 * (((_4500 * _4492) / _4504) + (_4472 * _4468));
  _4516 = _4514 * (((_4500 * _4493) / _4504) + (_4472 * _4469));
  _4517 = _4514 * (((_4500 * _4494) / _4504) + (_4472 * _4470));
  _4518 = _renderParams.y;
  if (!(_4518 == 0.0f)) {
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
    _4538 = _frameNumber.x;
    _4539 = (float)((uint)((uint)(_4538)));
    _4550 = (frac(((_4539 * 92.0f) + _83) * 0.0078125f) * 128.0f) + -64.34062f;
    _4551 = (frac(((_4539 * 71.0f) + _84) * 0.0078125f) * 128.0f) + -72.46562f;
    _4556 = frac(dot(float3((_4550 * _4550), (_4551 * _4551), (_4551 * _4550)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _4563 = (float)((uint)((uint)(((int)((uint)((uint)(_4538)) * (uint)(91))) & 15)));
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
    _4627 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _4630 = ((frac(frac(dot(float2(_83, _84), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * _4627;
    _4632 = 0;
    while(true) {
      _4634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4632) + (int)(20)))];
      _4635 = _4634.x;
      _4636 = _4634.y;
      _4637 = _4634.z;
      _4638 = _4634.w;
      _4652 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4653 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4654 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4662 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4632) + (int)(36)))];
      _4663 = _4662.x;
      _4664 = _4662.y;
      _4665 = _4662.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4565 = RenoDXSurfelVoxelJitter(float3(((_4652 + _166) * _4638) + _4663, ((_4653 + _167) * _4638) + _4664, ((_4654 + _168) * _4638) + _4665), float2(_83, _84), _181, _frameNumber.x);
      _4672 = (int)(floor(_rndx_surfel_jitter_4565.x));
      _4673 = (int)(floor(_rndx_surfel_jitter_4565.y));
      _4674 = (int)(floor(_rndx_surfel_jitter_4565.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_4672 >= (int)((int)(_4635 + -63.0f))) && ((int)_4672 < (int)((int)(_4635 + 63.0f)))) && (((int)_4673 >= (int)((int)(_4636 + -31.0f))) && ((int)_4673 < (int)((int)(_4636 + 31.0f))))) && (((int)_4674 >= (int)((int)(_4637 + -63.0f))) && ((int)_4674 < (int)((int)(_4637 + 63.0f)))))) {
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
      break;
      break;
    }
    if (!((_4690 == -10000) || ((int)_4690 > (int)4))) {
      _4702 = max(0.05f, (_4627 * 0.05f));
      _4704 = 0;
      _4705 = 1.0f;
      _4706 = 0.0f;
      _4707 = 0.0f;
      _4708 = 0.0f;
      _4709 = 0.05f;
      _4710 = ((_4630 * _4625) + _168);
      _4711 = ((_4630 * _4622) + _167);
      _4712 = ((_4630 * _4618) + _166);
      while(true) {
        _4714 = 0;
        int __loop_exit_4713 = -1;
        while(true) {
          _4716 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4714) + (int)(20)))];
          _4717 = _4716.x;
          _4718 = _4716.y;
          _4719 = _4716.z;
          _4720 = _4716.w;
          _4725 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _4726 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _4727 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _4735 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4714) + (int)(36)))];
          _4736 = _4735.x;
          _4737 = _4735.y;
          _4738 = _4735.z;
          _4739 = ((_4725 + _4712) * _4720) + _4736;
          _4740 = ((_4726 + _4711) * _4720) + _4737;
          _4741 = ((_4727 + _4710) * _4720) + _4738;
          bool __defer_4713_4756 = false;
          if (!((_4741 >= (_4719 + -63.0f)) && ((_4739 >= (_4717 + -63.0f)) && (_4740 >= (_4718 + -31.0f)))) || (((_4741 >= (_4719 + -63.0f)) && ((_4739 >= (_4717 + -63.0f)) && (_4740 >= (_4718 + -31.0f)))) && (!((_4741 < (_4719 + 63.0f)) && ((_4739 < (_4717 + 63.0f)) && (_4740 < (_4718 + 31.0f))))))) {
            __defer_4713_4756 = true;
          } else {
            __loop_exit_4713 = 0;
            break;
          }
          if (__defer_4713_4756) {
            _4757 = (int)(_4714) + (int)(1);
            if ((int)_4757 < (int)8) {
              _4714 = _4757;
              continue;
            } else {
              _5133 = _4708;
              _5134 = _4707;
              _5135 = _4706;
              _5136 = 0.0f;
            }
          }
          break;
        }
        if (__loop_exit_4713 == 0) {
          if ((uint)_4714 > (uint)3) {
            _5128 = _4708;
            _5129 = _4707;
            _5130 = _4706;
            _5131 = 0.0f;
            _5133 = _5128;
            _5134 = _5129;
            _5135 = _5130;
            _5136 = _5131;
          } else {
            _4763 = 0;
            int __loop_exit_4762 = -1;
            while(true) {
              _4765 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4763) + (int)(20)))];
              _4766 = _4765.x;
              _4767 = _4765.y;
              _4768 = _4765.z;
              _4769 = _4765.w;
              _4783 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4784 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4785 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4793 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4763) + (int)(36)))];
              _4794 = _4793.x;
              _4795 = _4793.y;
              _4796 = _4793.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_4696 = RenoDXSurfelVoxelJitterInPlane(float3(((_4783 + _4712) * _4769) + _4794, ((_4784 + _4711) * _4769) + _4795, ((_4785 + _4710) * _4769) + _4796), float2(_83, _84), _181, _frameNumber.x, float3(_4618, _4622, _4625));
              _4803 = (int)(floor(_rndx_surfel_jitter_4696.x));
              _4804 = (int)(floor(_rndx_surfel_jitter_4696.y));
              _4805 = (int)(floor(_rndx_surfel_jitter_4696.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_4803 >= (int)((int)(_4766 + -63.0f))) && ((int)_4803 < (int)((int)(_4766 + 63.0f)))) && (((int)_4804 >= (int)((int)(_4767 + -31.0f))) && ((int)_4804 < (int)((int)(_4767 + 31.0f))))) && (((int)_4805 >= (int)((int)(_4768 + -63.0f))) && ((int)_4805 < (int)((int)(_4768 + 63.0f))))) {
                __loop_exit_4762 = 0;
                break;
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
              __loop_exit_4762 = 1;
              break;
              break;
            }
            if (__loop_exit_4762 == 0) {
              _4826 = (_4803 & 127);
              _4827 = (_4804 & 63);
              _4828 = (_4805 & 127);
              _4829 = _4763;
            }
            if (((uint)_4829 < (uint)6) && ((int)_4829 < (int)6)) {
              _4840 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4826, _4827, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4829)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4828)))), 0)))).x) & 4194303;
              if ((_4840 != 0) && ((uint)((int)(_4840) + (int)(4)) < (uint)3145729)) {
                _4849 = (float)((int)((int)((uint)(1) << (_4829 & 31))));
                if (!((uint)_4829 > (uint)7)) {
                  _4852 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                  _4853 = _4852 * _4849;
                  _4855 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4829)) + (uint)(20)))];
                  _4856 = _4855.x;
                  _4857 = _4855.y;
                  _4858 = _4855.z;
                  _4884 = (((_4856 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4826) + (int)(64))) - (uint)((uint)((int)(_4856))))) & 127)))) * _4853);
                  _4885 = (((_4857 + -31.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4827) + (int)(32))) - (uint)((uint)((int)(_4857))))) & 63)))) * _4853);
                  _4886 = (((_4858 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4828) + (int)(64))) - (uint)((uint)((int)(_4858))))) & 127)))) * _4853);
                } else {
                  _4884 = 0.0f;
                  _4885 = 0.0f;
                  _4886 = 0.0f;
                }
                _4888 = _viewPos.x;
                _4889 = _viewPos.y;
                _4890 = _viewPos.z;
                _4892 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _4893 = _4892 * _4849;
                _4895 = 0.0f;
                _4896 = 0.0f;
                _4897 = 0.0f;
                _4898 = 0.0f;
                _4899 = 0;
                while(true) {
                  _4901 = (int)((int)(_4840) + (int)(-1)) + (int)(_4899);
                  _4904 = __3__37__0__0__g_surfelDataBuffer[_4901]._baseColor;
                  _4906 = __3__37__0__0__g_surfelDataBuffer[_4901]._normal;
                  _4909 = __3__37__0__0__g_surfelDataBuffer[_4901]._radius;
                  if (!(_4904 == 0)) {
                    _4912 = __3__37__0__0__g_surfelDataBuffer[_4901]._radiance.z;
                    _4913 = __3__37__0__0__g_surfelDataBuffer[_4901]._radiance.y;
                    _4914 = __3__37__0__0__g_surfelDataBuffer[_4901]._radiance.x;
                    _4920 = (float)((uint)((uint)(_4904 & 255)));
                    _4921 = (float)((uint)((uint)(((uint)((uint)(_4904)) >> 8) & 255)));
                    _4922 = (float)((uint)((uint)(((uint)((uint)(_4904)) >> 16) & 255)));
                    _4947 = select(((_4920 * 0.003921569f) < 0.04045f), (_4920 * 0.000303527f), exp2(log2((_4920 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4948 = select(((_4921 * 0.003921569f) < 0.04045f), (_4921 * 0.000303527f), exp2(log2((_4921 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4949 = select(((_4922 * 0.003921569f) < 0.04045f), (_4922 * 0.000303527f), exp2(log2((_4922 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4961 = (((float)((uint)((uint)(_4906 & 255)))) * 0.007874016f) + -1.0f;
                    _4962 = (((float)((uint)((uint)(((uint)((uint)(_4906)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _4963 = (((float)((uint)((uint)(((uint)((uint)(_4906)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _4965 = rsqrt(dot(float3(_4961, _4962, _4963), float3(_4961, _4962, _4963)));  // [sem: invLength]
                    _4967 = ((_4906 & 16777215) == 0);
                    _4971 = (_4893 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_4909 & 255))));
                    if (!((((_4914 < 0.0h) || ((_4947 > 1.1f) || (_4947 < 0.0f))) || ((_4913 < 0.0h) || ((_4948 > 1.1f) || (_4948 < 0.0f)))) || ((_4912 < 0.0h) || ((_4949 > 1.1f) || (_4949 < 0.0f))))) {
                      _5008 = -0.0f - _4625;
                      _5011 = -0.0f - _4622;
                      _5014 = -0.0f - _4618;
                      _5042 = ((_4884 - _4712) - _4888) + (((((float)((uint)((uint)((uint)((uint)(_4904)) >> 24)))) * 0.003937008f) + -0.5f) * _4893);
                      _5045 = ((_4885 - _4711) - _4889) + (((((float)((uint)((uint)((uint)((uint)(_4906)) >> 24)))) * 0.003937008f) + -0.5f) * _4893);
                      _5048 = ((_4886 - _4710) - _4890) + (((((float)((uint16_t)((int16_t)((uint16_t)(_4909) >> 8)))) * 0.003937008f) + -0.5f) * _4893);
                      _5049 = dot(float3(_5042, _5045, _5048), float3(_5014, _5011, _5008));
                      _5053 = _5042 - (_5049 * _5014);
                      _5054 = _5045 - (_5049 * _5011);
                      _5055 = _5048 - (_5049 * _5008);
                      _5066 = select(((int)_4829 > (int)5), 1.0f, (((float)((bool)(dot(float3(_5053, _5054, _5055), float3(_5053, _5054, _5055)) < ((_4971 * _4971) * 64.0f)))) * saturate((saturate(dot(float3(_5014, _5011, _5008), float3(select(_4967, _5014, (_4965 * _4961)), select(_4967, _5011, (_4965 * _4962)), select(_4967, _5008, (_4965 * _4963))))) + -0.03125f) * 1.032258f)));
                      _5073 = _4895 - ((min(0.0f, (-0.0f - float(_4914))) * (((_4948 * 0.33951f) + (_4947 * 0.61312f)) + (_4949 * 0.04737f))) * _5066);
                      _5074 = _4896 - ((min(0.0f, (-0.0f - float(_4913))) * (((_4948 * 0.91636f) + (_4947 * 0.0702f)) + (_4949 * 0.01345f))) * _5066);
                      _5075 = _4897 - ((min(0.0f, (-0.0f - float(_4912))) * (((_4948 * 0.10958f) + (_4947 * 0.02062f)) + (_4949 * 0.8698f))) * _5066);
                      _5076 = _5066 + _4898;
                      _5077 = (int)(_4899) + (int)(1);
                      if ((uint)_5077 < (uint)4) {
                        _4895 = _5073;
                        _4896 = _5074;
                        _4897 = _5075;
                        _4898 = _5076;
                        _4899 = _5077;
                        continue;
                      } else {
                        _5080 = _5073;
                        _5081 = _5074;
                        _5082 = _5075;
                        _5083 = _5076;
                      }
                    } else {
                      _5080 = _4895;
                      _5081 = _4896;
                      _5082 = _4897;
                      _5083 = _4898;
                    }
                  } else {
                    _5080 = _4895;
                    _5081 = _4896;
                    _5082 = _4897;
                    _5083 = _4898;
                  }
                  break;
                  break;
                }
                if (_5083 > 0.0f) {
                  _5086 = 1.0f / _5083;
                  _5100 = (-0.0f - min(0.0f, (-0.0f - (_5080 * _5086))));
                  _5101 = (-0.0f - min(0.0f, (-0.0f - (_5081 * _5086))));
                  _5102 = (-0.0f - min(0.0f, (-0.0f - (_5082 * _5086))));
                } else {
                  _5100 = _5080;
                  _5101 = _5081;
                  _5102 = _5082;
                }
              } else {
                _5100 = 0.0f;
                _5101 = 0.0f;
                _5102 = 0.0f;
              }
            } else {
              _5100 = 0.0f;
              _5101 = 0.0f;
              _5102 = 0.0f;
            }
            _5103 = _4705 * 0.31830987f;
            _5107 = (_5100 * _5103) + _4708;
            _5108 = (_5101 * _5103) + _4707;
            _5109 = (_5102 * _5103) + _4706;
            _5112 = exp2(_4702 * -28.8539f) * _4705;
            if (_5112 < 0.050000012f) {
              _5128 = _5107;
              _5129 = _5108;
              _5130 = _5109;
              _5131 = _4709;
              _5133 = _5128;
              _5134 = _5129;
              _5135 = _5130;
              _5136 = _5131;
            } else {
              _5115 = _4709 + _4702;
              _5119 = _4712 + (_4702 * _4618);
              _5120 = _4711 + (_4702 * _4622);
              _5121 = _4710 + (_4702 * _4625);
              _5122 = (int)(_4704) + (int)(1);
              if (((uint)_5122 < (uint)32) && (_5115 < 32.0f)) {
                _4704 = _5122;
                _4705 = _5112;
                _4706 = _5109;
                _4707 = _5108;
                _4708 = _5107;
                _4709 = _5115;
                _4710 = _5121;
                _4711 = _5120;
                _4712 = _5119;
                continue;
              } else {
                _5128 = _5107;
                _5129 = _5108;
                _5130 = _5109;
                _5131 = 0.0f;
                _5133 = _5128;
                _5134 = _5129;
                _5135 = _5130;
                _5136 = _5131;
              }
            }
          }
        }
        break;
      }
    } else {
      _5133 = 0.0f;
      _5134 = 0.0f;
      _5135 = 0.0f;
      _5136 = 0.0f;
    }
    if (_5136 > 0.0f) {
      _5148 = (_5136 * _4618) + _166;
      _5149 = (_5136 * _4622) + _167;
      _5150 = (_5136 * _4625) + _168;
      _5152 = _sunDirection.y;
      _5153 = (_5152 > 0.0f);
      bool __branch_chain_5144;
      if (_5153) {
        __branch_chain_5144 = true;
      } else {
        _5156 = _moonDirection.y;
        if (_5152 > _5156) {
          __branch_chain_5144 = true;
        } else {
          __branch_chain_5144 = false;
        }
      }
      if (__branch_chain_5144) {
        _5159 = _sunDirection.x;
        _5160 = _sunDirection.z;
        _5165 = _5159;
        _5166 = _5152;
        _5167 = _5160;
      } else {
        _5162 = _moonDirection.x;
        _5163 = _moonDirection.z;
        _5165 = _5162;
        _5166 = _5156;
        _5167 = _5163;
      }
      bool __defer_5164_5172 = false;
      if (_5153) {
        __defer_5164_5172 = true;
      } else {
        _5170 = _moonDirection.y;
        if (_5152 > _5170) {
          __defer_5164_5172 = true;
        } else {
          _5208 = _precomputedAmbient7.w;
          _5210 = _underwaterLightExtinction;
          if (!(_5210 == 0.0f)) {
            _5214 = _atmosphereSeaBaseline;
            _5216 = _viewPos.y;
            _5217 = _underwaterExtinctionStartDepth;
            _5220 = _underwaterExtinctionEndDepth;
            _5225 = saturate(((_5214 - _5217) - _5216) / (_5220 - _5217));  // [sem: expr_sat]
          } else {
            _5225 = 0.0f;  // [sem: expr_sat]
          }
          _5227 = _underwatertExtinctionScale.x;
          _5232 = _exposure0.x;
          _5234 = _inverseExposureBoostMax;
          _5240 = _moonDirection.x;
          _5241 = _moonDirection.z;
          _5242 = _sunDirection.x;
          _5243 = _sunDirection.z;
          _5249 = ((exp2(((-0.0f - ((_5210 * _5225) * _5227)) / min(_5234, max(1.0f, _5232))) * 1.442695f) * _5208) * (0.5f - (dot(float3(_5242, _5152, _5243), float3(_5240, _5170, _5241)) * 0.5f)));
        }
      }
      if (__defer_5164_5172) {
        _5174 = _precomputedAmbient7.y;
        _5176 = _underwaterLightExtinction;
        if (!(_5176 == 0.0f)) {
          _5180 = _atmosphereSeaBaseline;
          _5182 = _viewPos.y;
          _5183 = _underwaterExtinctionStartDepth;
          _5186 = _underwaterExtinctionEndDepth;
          _5191 = saturate(((_5180 - _5183) - _5182) / (_5186 - _5183));  // [sem: expr_sat]
        } else {
          _5191 = 0.0f;  // [sem: expr_sat]
        }
        _5193 = _underwatertExtinctionScale.x;
        _5198 = _exposure0.x;
        _5200 = _inverseExposureBoostMax;
        _5249 = (exp2(((-0.0f - ((_5176 * _5191) * _5193)) / min(_5200, max(1.0f, _5198))) * 1.442695f) * _5174);
      }
      _5251 = _earthRadius;
      _5253 = _viewPos.x;
      _5254 = _viewPos.y;
      _5255 = _viewPos.z;
      _5256 = _5253 + _5148;
      _5258 = (_5251 + _5149) + _5254;
      _5259 = _5255 + _5150;
      _5265 = sqrt(((_5256 * _5256) + (_5258 * _5258)) + (_5259 * _5259));
      _5270 = dot(float3((_5256 / _5265), (_5258 / _5265), (_5259 / _5265)), float3(_5165, _5166, _5167));
      _5272 = _atmosphereThickness;
      _5276 = min(max(((_5265 - _5251) / _5272), 16.0f), (_5272 + -16.0f));
      _5284 = max(_5276, 0.0f);
      _5291 = (-0.0f - sqrt((_5284 + (_5251 * 2.0f)) * _5284)) / (_5284 + _5251);
      if (_5270 > _5291) {
        _5314 = ((exp2(log2(saturate((_5270 - _5291) / (1.0f - _5291))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _5314 = ((exp2(log2(saturate((_5291 - _5270) / (_5291 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _5319 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5276 + -16.0f) / (_5272 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5314), 0.0f);
      _5323 = _rayleighScatteringColor;
      _5336 = _mieAerosolDensity;
      _5337 = _mieAerosolAbsorption;
      _5341 = ((_5319.y * 2e-05f) * _5336) * (_5337 + 1.0f);
      _5343 = _ozoneRatio;
      _5359 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5323)) >> 16) & 255)))) * 1.9607843e-07f) + (_5343 * 2.0556001e-06f)) * _5319.x) + _5341) * -1.442695f);
      _5360 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5323)) >> 8) & 255)))) * 1.9607843e-07f) + (_5343 * 4.9788005e-06f)) * _5319.x) + _5341) * -1.442695f);
      _5361 = exp2(((((_5343 * 2.1360002e-07f) + (((float)((uint)((uint)(_5323 & 255)))) * 1.9607843e-07f)) * _5319.x) + _5341) * -1.442695f);
      _5380 = sqrt((_5148 * _5148) + (_5150 * _5150));
      _5382 = _cloudAltitude;
      _5388 = (_5382 - (max(((_5380 * _5380) + -400000.0f), 0.0f) * 1e-06f)) - _5254;
      _5396 = _cloudThickness;
      _5400 = (_5396 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5166 > 0.0f))) - (int)((int)(uint)((int)(_5166 < 0.0f)))))) * 0.5f))) + _5388;
      if (_5149 < _5388) {
        _5403 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5165, _5166, _5167));
        _5409 = select((abs(_5403) < 1e-08f), 1e+08f, ((_5400 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5148, _5149, _5150))) / _5403));
        _5415 = ((_5409 * _5165) + _5148);
        _5416 = _5400;
        _5417 = ((_5409 * _5167) + _5150);
      } else {
        _5415 = _5148;
        _5416 = _5149;
        _5417 = _5150;
      }
      _5428 = _cloudScatteringCoefficient;
      _5429 = _distanceScale;
      _5437 = saturate(abs(_5166) * 4.0f);  // [sem: expr_sat]
      _5439 = (_5437 * _5437) * exp2(((_5429 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5415 * 5e-05f) + 0.5f), ((_5416 - _5388) / _5396), ((_5417 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_5428 / _5429));
      _5446 = ((1.0f - _5439) * saturate(((_5149 - _5396) - _5388) * 0.1f)) + _5439;
      _5447 = _5446 * (((_5360 * 0.33951f) + (_5359 * 0.61312f)) + (_5361 * 0.04737f));
      _5448 = _5446 * (((_5360 * 0.91636f) + (_5359 * 0.0702f)) + (_5361 * 0.01345f));
      _5449 = _5446 * (((_5360 * 0.10958f) + (_5359 * 0.02062f)) + (_5361 * 0.8698f));
      _5466 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _5467 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _5468 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _5472 = (_5253 - _5466) + _5148;
      _5473 = (_5254 - _5467) + _5149;
      _5474 = (_5255 - _5468) + _5150;
      _5476 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _5477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _5478 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _5480 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _5481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _5482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _5484 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _5485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _5486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _5488 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _5489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _5490 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _5494 = mad(_5484, _5474, mad(_5480, _5473, (_5472 * _5476))) + _5488;
      _5498 = mad(_5485, _5474, mad(_5481, _5473, (_5472 * _5477))) + _5489;
      _5504 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _5505 = 2.0f / _5504;
      _5506 = 1.0f - _5505;
      _5513 = (((!(_5494 <= _5506)) || (!(_5494 >= _5505))) || (!(_5498 <= _5506))) || (!(_5498 >= _5505));
      _5519 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _5520 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _5521 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _5525 = (_5253 - _5519) + _5148;
      _5526 = (_5254 - _5520) + _5149;
      _5527 = (_5255 - _5521) + _5150;
      _5529 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _5530 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _5531 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _5533 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _5534 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _5535 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _5537 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _5538 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _5539 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _5541 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _5542 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _5543 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _5547 = mad(_5537, _5527, mad(_5533, _5526, (_5525 * _5529))) + _5541;
      _5551 = mad(_5538, _5527, mad(_5534, _5526, (_5525 * _5530))) + _5542;
      _5562 = (((!(_5547 <= _5506)) || (!(_5547 >= _5505))) || (!(_5551 <= _5506))) || (!(_5551 >= _5505));
      _5563 = select(_5562, select(_5513, -1, 1), 0);
      _5564 = select(_5562, select(_5513, 0.0f, _5494), _5547);
      _5565 = select(_5562, select(_5513, 0.0f, _5498), _5551);
      _5566 = select(_5562, select(_5513, 0.0f, (mad(_5486, _5474, mad(_5482, _5473, (_5472 * _5478))) + _5490)), (mad(_5539, _5527, mad(_5535, _5526, (_5525 * _5531))) + _5543));
      _5568 = select((_5562 && _5513), 0.0f, 0.001f);
      [branch]
      if (!(_5563 == -1)) {
        _5571 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _5574 = (_5564 * _5571) + -0.5f;
        _5575 = (_5565 * _5504) + -0.5f;
        _5578 = (int)(floor(_5574));
        _5579 = (int)(floor(_5575));
        _5582 = (uint)((uint)(_5578)) + (uint)(1);
        _5583 = (uint)((uint)(_5579)) + (uint)(1);
        if (!(((uint)_5578 > (uint)((int)((uint)(_5571)))) || ((uint)_5579 > (uint)((int)((uint)(_5504)))))) {
          _5598 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5578, _5579, _5563, 0)))).x);
          _5599 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5582, _5579, _5563, 0)))).x);
          _5600 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5578, _5583, _5563, 0)))).x);
          _5601 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5582, _5583, _5563, 0)))).x);
        } else {
          _5598 = 0.0f;
          _5599 = 0.0f;
          _5600 = 0.0f;
          _5601 = 0.0f;
        }
        _5602 = (int)(_5563) << 2;
        _5604 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5602) + (int)(111)))];
        _5605 = _5604.x;
        _5606 = _5604.y;
        _5607 = _5604.z;
        _5608 = _5604.w;
        _5610 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5602) + (int)(112)))];
        _5611 = _5610.x;
        _5612 = _5610.y;
        _5613 = _5610.z;
        _5614 = _5610.w;
        _5616 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5602) + (int)(113)))];
        _5617 = _5616.x;
        _5618 = _5616.y;
        _5619 = _5616.z;
        _5620 = _5616.w;
        _5622 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5602) + (int)(114)))];
        _5623 = _5622.x;
        _5624 = _5622.y;
        _5625 = _5622.z;
        _5626 = _5622.w;
        _5627 = _5605 * _5564;
        _5631 = _5606 * _5564;
        _5635 = _5607 * _5564;
        _5639 = _5608 * _5564;
        _5642 = mad(_5620, _5598, mad(_5614, _5565, _5639)) + _5626;
        _5643 = (mad(_5617, _5598, mad(_5611, _5565, _5627)) + _5623) / _5642;
        _5644 = (mad(_5618, _5598, mad(_5612, _5565, _5631)) + _5624) / _5642;
        _5645 = (mad(_5619, _5598, mad(_5613, _5565, _5635)) + _5625) / _5642;
        _5646 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _5648 = _5564 + (_5646 * 4.0f);
        _5664 = mad(_5620, _5599, mad(_5614, _5565, (_5608 * _5648))) + _5626;
        _5668 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _5670 = _5565 - (_5668 * 2.0f);
        _5682 = mad(_5620, _5600, mad(_5614, _5670, _5639)) + _5626;
        _5686 = ((mad(_5617, _5600, mad(_5611, _5670, _5627)) + _5623) / _5682) - _5643;
        _5687 = ((mad(_5618, _5600, mad(_5612, _5670, _5631)) + _5624) / _5682) - _5644;
        _5688 = ((mad(_5619, _5600, mad(_5613, _5670, _5635)) + _5625) / _5682) - _5645;
        _5689 = ((mad(_5617, _5599, mad(_5611, _5565, (_5605 * _5648))) + _5623) / _5664) - _5643;
        _5690 = ((mad(_5618, _5599, mad(_5612, _5565, (_5606 * _5648))) + _5624) / _5664) - _5644;
        _5691 = ((mad(_5619, _5599, mad(_5613, _5565, (_5607 * _5648))) + _5625) / _5664) - _5645;
        _5694 = (_5688 * _5690) - (_5687 * _5691);
        _5697 = (_5686 * _5691) - (_5688 * _5689);
        _5700 = (_5687 * _5689) - (_5686 * _5690);
        _5702 = rsqrt(dot(float3(_5694, _5697, _5700), float3(_5694, _5697, _5700)));  // [sem: invLength]
        _5706 = frac(_5574);
        _5711 = (saturate(dot(float3(_4618, _4622, _4625), float3((_5694 * _5702), (_5697 * _5702), (_5700 * _5702)))) * 0.002f) + _5566;
        _5724 = saturate(exp2((_5598 - _5711) * 1.442695e+06f));  // [sem: expr_sat]
        _5726 = saturate(exp2((_5600 - _5711) * 1.442695e+06f));  // [sem: expr_sat]
        _5732 = ((saturate(exp2((_5599 - _5711) * 1.442695e+06f)) - _5724) * _5706) + _5724;
        _5739 = _5598;
        _5740 = _5599;
        _5741 = _5600;
        _5742 = _5601;
        // [sem: expr_sat]
        _5743 = saturate((((_5726 - _5732) + ((saturate(exp2((_5601 - _5711) * 1.442695e+06f)) - _5726) * _5706)) * frac(_5575)) + _5732);
      } else {
        _5739 = 0.0f;
        _5740 = 0.0f;
        _5741 = 0.0f;
        _5742 = 0.0f;
        _5743 = 1.0f;  // [sem: expr_sat]
      }
      _5745 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
      _5746 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
      _5747 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
      _5749 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
      _5750 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
      _5751 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
      _5753 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
      _5754 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
      _5755 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
      _5757 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
      _5758 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
      _5759 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
      _5763 = mad(_5753, _5150, mad(_5749, _5149, (_5745 * _5148))) + _5757;
      _5767 = mad(_5754, _5150, mad(_5750, _5149, (_5746 * _5148))) + _5758;
      _5771 = mad(_5755, _5150, mad(_5751, _5149, (_5747 * _5148))) + _5759;
      _5773 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _5774 = 4.0f / _5773;
      _5775 = 1.0f - _5774;
      if (!(((!(_5763 <= _5775)) || (!(_5763 >= _5774))) || (!(_5767 <= _5775)))) {
        _5786 = (_5771 >= -1.0f) && ((_5771 <= 1.0f) && (_5767 >= _5774));
        _5794 = ((int)(uint)(_5786));
        _5795 = select(_5786, 1, _5563);
        _5796 = select(_5786, _5763, _5564);
        _5797 = select(_5786, _5767, _5565);
        _5798 = select(_5786, _5771, _5566);
        _5799 = select(_5786, 1e-05f, _5568);
      } else {
        _5794 = 0;
        _5795 = _5563;
        _5796 = _5564;
        _5797 = _5565;
        _5798 = _5566;
        _5799 = _5568;
      }
      _5801 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
      _5802 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
      _5803 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
      _5805 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
      _5806 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
      _5807 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
      _5809 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
      _5810 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
      _5811 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
      _5813 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
      _5814 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
      _5815 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
      _5819 = mad(_5809, _5150, mad(_5805, _5149, (_5801 * _5148))) + _5813;
      _5823 = mad(_5810, _5150, mad(_5806, _5149, (_5802 * _5148))) + _5814;
      _5827 = mad(_5811, _5150, mad(_5807, _5149, (_5803 * _5148))) + _5815;
      if (!(((!(_5819 <= _5775)) || (!(_5819 >= _5774))) || (!(_5823 <= _5775)))) {
        _5838 = (_5827 >= -1.0f) && ((_5823 >= _5774) && (_5827 <= 1.0f));
        _5846 = select(_5838, 1, _5794);
        _5847 = select(_5838, 0, _5795);
        _5848 = select(_5838, _5819, _5796);
        _5849 = select(_5838, _5823, _5797);
        _5850 = select(_5838, _5827, _5798);
        _5851 = select(_5838, 1e-05f, _5799);
      } else {
        _5846 = _5794;
        _5847 = _5795;
        _5848 = _5796;
        _5849 = _5797;
        _5850 = _5798;
        _5851 = _5799;
      }
      [branch]
      if (!(_5846 == 0)) {
        _5854 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _5861 = (int)(floor((_5848 * _5854) + -0.5f));
        _5862 = (int)(floor((_5849 * _5773) + -0.5f));
        _5865 = (uint)((uint)(_5861)) + (uint)(1);
        _5866 = (uint)((uint)(_5862)) + (uint)(1);
        if (!(((uint)_5861 > (uint)((int)((uint)(_5854)))) || ((uint)_5862 > (uint)((int)((uint)(_5773)))))) {
          _5881 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5861, _5862, _5847, 0)))).x);
          _5882 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5865, _5862, _5847, 0)))).x);
          _5883 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5861, _5866, _5847, 0)))).x);
          _5884 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5865, _5866, _5847, 0)))).x);
        } else {
          _5881 = _5739;
          _5882 = _5740;
          _5883 = _5741;
          _5884 = _5742;
        }
        bool __branch_chain_5880;
        if (_5153) {
          __branch_chain_5880 = true;
        } else {
          _5887 = _moonDirection.y;
          if (_5152 > _5887) {
            __branch_chain_5880 = true;
          } else {
            __branch_chain_5880 = false;
          }
        }
        if (__branch_chain_5880) {
          _5890 = _sunDirection.x;
          _5891 = _sunDirection.z;
          _5896 = _5890;
          _5897 = _5152;
          _5898 = _5891;
        } else {
          _5893 = _moonDirection.x;
          _5894 = _moonDirection.z;
          _5896 = _5893;
          _5897 = _5887;
          _5898 = _5894;
        }
        _5904 = (_5851 - (saturate(-0.0f - dot(float3(_5896, _5897, _5898), float3(_4618, _4622, _4625))) * 0.0001f)) + _5850;
        _5917 = min(((float)((bool)(_5881 > _5904))), min(min(((float)((bool)(_5882 > _5904))), ((float)((bool)(_5883 > _5904)))), ((float)((bool)(_5884 > _5904)))));
      } else {
        _5917 = _5743;
      }
      _5919 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _5920 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _5921 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _5925 = (_5253 - _5919) + _5148;
      _5926 = (_5254 - _5920) + _5149;
      _5927 = (_5255 - _5921) + _5150;
      _5929 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
      _5930 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
      _5931 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
      _5933 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
      _5934 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
      _5935 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
      _5937 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
      _5938 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
      _5939 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
      _5941 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
      _5942 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
      _5943 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
      _5947 = mad(_5937, _5927, mad(_5933, _5926, (_5925 * _5929))) + _5941;
      _5951 = mad(_5938, _5927, mad(_5934, _5926, (_5925 * _5930))) + _5942;
      _5955 = mad(_5939, _5927, mad(_5935, _5926, (_5925 * _5931))) + _5943;
      if (saturate(_5947) == _5947) {
        if ((_5955 >= 0.0001f) && ((_5955 <= 1.0f) && (saturate(_5951) == _5951))) {
          _5970 = frac((_5947 * 1024.0f) + -0.5f);
          _5974 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_5947, _5951));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _5979 = _5955 + -0.005f;
          _5984 = select((_5974.w > _5979), 1.0f, 0.0f);
          _5986 = select((_5974.x > _5979), 1.0f, 0.0f);
          _5993 = ((select((_5974.z > _5979), 1.0f, 0.0f) - _5984) * _5970) + _5984;
          // [sem: expr_sat]
          _5999 = saturate((((((select((_5974.y > _5979), 1.0f, 0.0f) - _5986) * _5970) + _5986) - _5993) * frac((_5951 * 1024.0f) + -0.5f)) + _5993);
        } else {
          _5999 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _5999 = 1.0f;  // [sem: expr_sat]
      }
      _6002 = _5136 * 20.0f;
      _6003 = _6002 * _6002;
      _6012 = (((exp2(_6003 * -0.48089835f) * 3.0f) + exp2(_6003 * -1.442695f)) * 0.25f) * (saturate(min(_5917, _5999)) * _5249);
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _6017 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6012 * _5447) : (_6012 * (((_5447 * 0.61312f) + (_5448 * 0.33951f)) + (_5449 * 0.04737f))));
      _6018 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6012 * _5448) : (_6012 * (((_5447 * 0.0702f) + (_5448 * 0.91636f)) + (_5449 * 0.01345f))));
      _6019 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6012 * _5449) : (_6012 * (((_5447 * 0.02062f) + (_5448 * 0.10958f)) + (_5449 * 0.8698f))));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _6017 = -0.0f;
      _6018 = -0.0f;
      _6019 = -0.0f;
    }
    _6025 = saturate(1.0f - (_171 * 0.001f));  // [sem: expr_sat]
    _6033 = ((_6025 * (_6017 - min(0.0f, (-0.0f - _5133)))) + _4527);
    _6034 = ((_6025 * (_6018 - min(0.0f, (-0.0f - _5134)))) + _4528);
    _6035 = (((_6019 - min(0.0f, (-0.0f - _5135))) * _6025) + _4529);
  } else {
    _6033 = _4527;
    _6034 = _4528;
    _6035 = _4529;
  }
  _6037 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_80, _82)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6037 * _6033)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6037 * _6034)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_6037 * _6035)))))))), (half)(half(1.0f - _4481)));
}
