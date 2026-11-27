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
  int _173;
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
  float _1181;
  float _1182;
  float _1183;
  float _1184;
  float _1192;
  float _1193;
  float _1194;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1199;
  float _1200;
  int _1201;
  int _1203;
  int _1264;
  int _1265;
  float _1272;
  float _1332;
  float _1333;
  float _1334;
  float _1335;
  int _1341;
  int _1399;
  int _1434;
  float _1435;
  float _1436;
  float _1437;
  float _1438;
  float _1439;
  int _1441;
  float _1660;
  float _1661;
  float _1680;
  float _1681;
  float _1682;
  float _1683;
  float _1684;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  float _1691;
  int _1708;
  int _1771;
  int _1772;
  int _1773;
  int _1774;
  int _1800;
  int _1863;
  int _1864;
  int _1865;
  int _1866;
  int _1872;
  int _1873;
  int _1874;
  int _1875;
  int _1876;
  int _1879;
  int _1880;
  int _1881;
  int _1882;
  int _1885;
  int _1886;
  int _1887;
  int _1888;
  int _1889;
  int _1896;
  int _1917;
  int _1923;
  int _1924;
  int _1925;
  int _1926;
  int _1927;
  float _1986;
  float _1987;
  float _1988;
  float _1989;
  int _1990;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  float _2241;
  float _2242;
  float _2243;
  float _2244;
  float _2272;
  float _2273;
  float _2274;
  float _2275;
  float _2276;
  bool _2290;
  float _2313;
  float _2314;
  float _2315;
  float _2316;
  float _2402;
  float _2403;
  float _2404;
  float _2548;
  float _2549;
  float _2550;
  float _2551;
  half _2552;
  half _2553;
  half _2554;
  half _2555;
  float _2693;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2699;
  float _2700;
  half _2701;
  half _2702;
  half _2703;
  half _2704;
  float _2755;
  float _2756;
  float _2757;
  float _2758;
  int _2759;
  int _2760;
  float _2807;
  float _2808;
  float _2809;
  float _2810;
  int _2811;
  int _2812;
  float _2842;
  float _2843;
  float _2844;
  float _2845;
  float _2964;
  float _2965;
  float _2966;
  float _2985;
  float _2986;
  float _2987;
  float _2988;
  float _3070;
  float _3105;
  float _3106;
  float _3107;
  float _3129;
  float _3161;
  float _3185;
  float _3243;
  float _3344;
  float _3345;
  float _3346;
  half _3407;
  half _3408;
  half _3409;
  float _3410;
  float _3460;
  float _3461;
  float _3462;
  float _3566;
  float _3567;
  float _3568;
  float _3569;
  float _3707;
  float _3708;
  float _3709;
  float _3710;
  float _3711;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  int _3746;
  int _3747;
  float _3778;
  float _3779;
  float _3780;
  float _3781;
  int _3782;
  int _3783;
  float _3813;
  float _3814;
  float _3815;
  float _3816;
  float _3828;
  float _3829;
  float _3830;
  float _3849;
  float _3908;
  float _3967;
  float _3998;
  float _4021;
  float _4075;
  float _4144;
  float _4145;
  float _4146;
  float _4199;
  float _4200;
  float _4201;
  float _4221;
  float _4222;
  float _4223;
  float _4224;
  int _4235;
  int _4293;
  float _4334;
  float _4360;
  float _4361;
  float _4362;
  float _4419;
  float _4420;
  float _4421;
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
  float _1073;
  float _1076;
  float _1077;
  float _1091;
  float _1092;
  int _1095;
  int _1096;
  float _1104;
  float _1116;
  float _1117;
  float _1118;
  float4 _1131;
  uint _1142;
  float _1158;
  float _1159;
  float _1160;
  float _1162;
  float _1163;
  float _1164;
  float _1165;
  float _1171;
  float _1173;
  float _1178;
  float _1185;
  float _1186;
  float4 _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1223;
  float _1224;
  float _1225;
  float4 _1233;
  float _1234;
  float _1235;
  float _1236;
  int _1243;
  int _1244;
  int _1245;
  int _1258;
  float _1274;
  float _1278;
  float _1280;
  float _1281;
  float _1294;
  float _1295;
  float _1296;
  float _1300;
  float _1301;
  float _1302;
  float _1306;
  float _1307;
  float _1308;
  float _1318;
  float _1339;
  float4 _1343;
  float _1344;
  float _1345;
  float _1346;
  float _1347;
  float _1361;
  float _1362;
  float _1363;
  float4 _1371;
  float _1372;
  float _1373;
  float _1374;
  int _1381;
  int _1382;
  int _1383;
  int _1396;
  float _1404;
  float _1409;
  float _1410;
  float _1411;
  bool _1415;
  bool _1416;
  bool _1417;
  float _1418;
  float _1419;
  float _1420;
  bool _1421;
  bool _1422;
  bool _1423;
  float _1428;
  float _1429;
  float _1430;
  float4 _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1452;
  float _1453;
  float _1454;
  float4 _1462;
  float _1463;
  float _1464;
  float _1465;
  float _1466;
  float _1467;
  float _1468;
  int _1484;
  float _1491;
  float _1492;
  float _1493;
  float _1494;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  float _1508;
  int _1512;
  int _1513;
  int _1514;
  uint4 _1521;
  float _1538;
  float _1561;
  float _1562;
  float _1563;
  float _1594;
  float _1596;
  float _1603;
  float _1615;
  float _1620;
  float _1621;
  float _1637;
  float _1640;
  float _1643;
  float _1666;
  float _1667;
  float _1671;
  float _1672;
  float _1673;
  int _1674;
  int _1692;
  float _1695;
  float _1699;
  float _1700;
  float _1701;
  float4 _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1728;
  float _1729;
  float _1730;
  float4 _1738;
  float _1739;
  float _1740;
  float _1741;
  int _1748;
  int _1749;
  int _1750;
  int _1763;
  int _1786;
  bool _1790;
  int _1791;
  int _1792;
  int _1793;
  int _1794;
  float _1795;
  float4 _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1806;
  float _1820;
  float _1821;
  float _1822;
  float4 _1830;
  float _1831;
  float _1832;
  float _1833;
  int _1840;
  int _1841;
  int _1842;
  int _1855;
  int _1891;
  int _1897;
  int _1898;
  int _1899;
  int _1911;
  int _1918;
  int _1928;
  uint _1933;
  int _1939;
  uint _1946;
  float _1948;
  float4 _1950;
  float _1951;
  float _1952;
  float _1953;
  float _1979;
  float _1980;
  float _1981;
  int _1992;
  int _1995;
  int _1997;
  int16_t _2000;
  half _2003;
  half _2004;
  half _2005;
  float _2011;
  float _2012;
  float _2013;
  float _2038;
  float _2039;
  float _2040;
  float _2052;
  float _2053;
  float _2054;
  float _2056;
  bool _2058;
  float _2062;
  float _2078;
  float _2079;
  float _2080;
  float _2102;
  float _2105;
  float _2108;
  float _2117;
  float _2118;
  float _2119;
  float _2139;
  float _2142;
  float _2145;
  float _2146;
  float _2150;
  float _2151;
  float _2152;
  float _2164;
  float _2165;
  float _2166;
  float _2171;
  float _2172;
  float _2173;
  float _2178;
  float _2182;
  float _2197;
  float _2207;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  int _2218;
  float _2227;
  float _2252;
  float _2262;
  float _2263;
  float _2264;
  float _2266;
  float _2267;
  float _2279;
  bool _2280;
  float _2294;
  float _2295;
  float _2298;
  float _2319;
  float _2323;
  float _2325;
  float _2329;
  float _2330;
  float _2331;
  float _2335;
  float _2336;
  float _2337;
  float _2339;
  float _2340;
  float _2341;
  float _2343;
  float _2344;
  float _2345;
  float _2347;
  float _2348;
  float _2349;
  float _2361;
  float _2366;
  float _2367;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2389;
  half4 _2394;
  float _2408;
  float _2409;
  float _2410;
  float _2411;
  float _2412;
  float _2413;
  float _2414;
  float _2416;
  float _2417;
  float _2418;
  float _2419;
  float _2420;
  float _2421;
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
  float _2441;
  float _2445;
  float _2451;
  float _2452;
  float _2453;
  bool _2460;
  float _2466;
  float _2467;
  float _2468;
  float _2469;
  float _2470;
  float _2471;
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
  float _2491;
  float _2495;
  bool _2506;
  float _2507;
  float _2508;
  float _2509;
  int _2510;
  float _2513;
  float _2516;
  float _2517;
  int _2520;
  int _2521;
  uint _2524;
  uint _2525;
  half4 _2542;
  int _2556;
  float4 _2558;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float4 _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2568;
  float4 _2570;
  float _2571;
  float _2572;
  float _2573;
  float _2574;
  float4 _2576;
  float _2577;
  float _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2585;
  float _2589;
  float _2593;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2600;
  float _2602;
  float _2618;
  float _2622;
  float _2624;
  float _2636;
  float _2640;
  float _2641;
  float _2642;
  float _2643;
  float _2644;
  float _2645;
  float _2648;
  float _2651;
  float _2654;
  float _2656;
  float _2657;
  float _2658;
  float _2659;
  float _2660;
  float _2665;
  float _2678;
  float _2680;
  float _2686;
  float _2706;
  float _2707;
  float _2708;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2724;
  float _2728;
  float _2732;
  float _2734;
  float _2735;
  float _2736;
  bool _2747;
  float _2762;
  float _2763;
  float _2764;
  float _2766;
  float _2767;
  float _2768;
  float _2770;
  float _2771;
  float _2772;
  float _2774;
  float _2775;
  float _2776;
  float _2780;
  float _2784;
  float _2788;
  bool _2799;
  float _2815;
  int _2822;
  int _2823;
  uint _2826;
  uint _2827;
  uint _2846;
  float4 _2848;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  float4 _2854;
  float _2855;
  float _2856;
  float _2857;
  float _2858;
  float4 _2860;
  float _2861;
  float _2862;
  float _2863;
  float _2864;
  float4 _2866;
  float _2867;
  float _2868;
  float _2869;
  float _2870;
  float _2871;
  float _2875;
  float _2879;
  float _2883;
  float _2886;
  float _2887;
  float _2888;
  float _2889;
  float _2890;
  float _2892;
  float _2908;
  float _2912;
  float _2914;
  float _2926;
  float _2930;
  float _2931;
  float _2932;
  float _2933;
  float _2934;
  float _2935;
  float _2938;
  float _2941;
  float _2944;
  float _2946;
  float _2951;
  float _2955;
  float _2958;
  float _2959;
  float _2961;
  float _2962;
  float _2972;
  float _2990;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  float _2998;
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
  float _3018;
  float _3022;
  float _3026;
  float _3041;
  float4 _3045;
  float _3050;
  float _3055;
  float _3057;
  float _3064;
  half _3072;
  half _3073;
  half _3074;
  half _3088;
  half _3089;
  half _3090;
  float _3092;
  bool _3093;
  float _3096;
  float _3099;
  float _3100;
  float _3102;
  float _3103;
  float _3110;
  float _3114;
  float _3116;
  float _3120;
  float _3121;
  float _3124;
  float _3131;
  float _3136;
  float _3138;
  float _3146;
  float _3148;
  float _3152;
  float _3153;
  float _3156;
  float _3163;
  float _3168;
  float _3170;
  float _3176;
  float _3177;
  float _3178;
  float _3179;
  float _3187;
  float _3188;
  float _3194;
  float _3199;
  float _3201;
  float _3203;
  float _3205;
  float _3207;
  float _3213;
  float _3214;
  float _3220;
  float2 _3248;
  int _3252;
  float _3265;
  float _3266;
  float _3267;
  float _3268;
  float _3270;
  float _3272;
  float _3276;
  float _3279;
  float _3282;
  float _3288;
  float _3289;
  float _3290;
  float _3309;
  float _3311;
  float _3317;
  float _3325;
  float _3329;
  float _3332;
  float _3338;
  float _3357;
  float _3358;
  float _3359;
  float _3360;
  float _3366;
  float _3368;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3394;
  bool _3396;
  float _3420;
  float _3422;
  float _3424;
  float _3426;
  float _3428;
  float _3431;
  float _3432;
  float _3436;
  float _3437;
  float _3438;
  float _3439;
  float _3441;
  float _3451;
  float _3454;
  float _3455;
  float _3457;
  float _3458;
  float _3467;
  float _3468;
  float _3469;
  float _3470;
  float _3474;
  float _3475;
  float _3476;
  float _3480;
  float _3481;
  float _3482;
  float _3486;
  float _3490;
  bool _3501;
  float _3509;
  float _3510;
  float _3511;
  float _3515;
  float _3519;
  bool _3530;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  int _3536;
  float _3539;
  float _3542;
  float _3543;
  int _3546;
  int _3547;
  uint _3550;
  uint _3551;
  int _3570;
  float4 _3572;
  float _3573;
  float _3574;
  float _3575;
  float _3576;
  float4 _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3582;
  float4 _3584;
  float _3585;
  float _3586;
  float _3587;
  float _3588;
  float4 _3590;
  float _3591;
  float _3592;
  float _3593;
  float _3594;
  float _3595;
  float _3599;
  float _3603;
  float _3607;
  float _3610;
  float _3611;
  float _3612;
  float _3613;
  float _3614;
  float _3616;
  float _3632;
  float _3636;
  float _3638;
  float _3650;
  float _3654;
  float _3655;
  float _3656;
  float _3657;
  float _3658;
  float _3659;
  float _3662;
  float _3665;
  float _3668;
  float _3670;
  float _3674;
  float _3679;
  float _3692;
  float _3694;
  float _3700;
  float _3715;
  float _3719;
  float _3723;
  bool _3734;
  float _3751;
  float _3755;
  float _3759;
  bool _3770;
  float _3786;
  int _3793;
  int _3794;
  uint _3797;
  uint _3798;
  float _3819;
  float _3822;
  float _3823;
  float _3825;
  float _3826;
  float _3836;
  float _3850;
  float _3851;
  float _3852;
  float _3856;
  float _3860;
  float _3864;
  float _3879;
  float4 _3883;
  float _3888;
  float _3893;
  float _3895;
  float _3902;
  uint4 _3914;
  float _3920;
  float _3923;
  float _3927;
  float _3928;
  float _3929;
  float _3930;
  float _3948;
  float _3952;
  float _3954;
  float _3957;
  float _3959;
  float _3961;
  float _3969;
  float _3973;
  float _3975;
  float _3983;
  float _3985;
  float _3988;
  float _3990;
  float _3992;
  float _4000;
  float _4004;
  float _4006;
  float _4012;
  float _4013;
  float _4014;
  float _4015;
  float _4022;
  float _4024;
  float _4025;
  float _4031;
  float _4036;
  float _4039;
  float _4046;
  float _4052;
  float2 _4078;
  float _4082;
  float _4092;
  float _4093;
  float _4094;
  float _4113;
  float _4119;
  float _4129;
  float _4132;
  float _4138;
  float _4160;
  float _4162;
  float _4169;
  float _4170;
  float _4171;
  float _4172;
  float _4188;
  float _4202;
  float _4203;
  float _4204;
  float _4208;
  float _4209;
  float _4210;
  float4 _4237;
  float _4238;
  float _4239;
  float _4240;
  float _4241;
  float _4255;
  float _4256;
  float _4257;
  float4 _4265;
  float _4266;
  float _4267;
  float _4268;
  int _4275;
  int _4276;
  int _4277;
  int _4290;
  float _4297;
  float _4298;
  float _4299;
  float _4304;
  float _4305;
  float _4306;
  float _4313;
  float _4317;
  float _4336;
  float _4337;
  bool _4338;
  float4 _4346;
  float _4364;
  float _4369;
  float _4370;
  float _4373;
  float4 _4377;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4388;
  float _4391;
  float _4392;
  float _4396;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4414;
  float _4423;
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
  _173 = _frameNumber.x;
  _177 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_173)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_103 > (uint)11) || !(or(((uint)_103 < (uint)21), (_103 == 107)))) {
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
  if (and((_207 > 0.0f), (_207 < 10000.0f))) {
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
      float3 _rndx_surfel_jitter_298 = RenoDXSurfelVoxelJitter(float3(((_267 + _243) * _253) + _278, ((_268 + _244) * _253) + _279, ((_269 + _245) * _253) + _280), float2(_83, _84), _177, _frameNumber.x);
      _287 = (int)(floor(_rndx_surfel_jitter_298.x));
      _288 = (int)(floor(_rndx_surfel_jitter_298.y));
      _289 = (int)(floor(_rndx_surfel_jitter_298.z));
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
      float3 _rndx_surfel_jitter_377 = RenoDXSurfelVoxelJitter(float3(((_346 + _322) * _332) + _357, ((_347 + _323) * _332) + _358, ((_348 + _324) * _332) + _359), float2(_83, _84), _177, _frameNumber.x);
      _366 = (int)(floor(_rndx_surfel_jitter_377.x));
      _367 = (int)(floor(_rndx_surfel_jitter_377.y));
      _368 = (int)(floor(_rndx_surfel_jitter_377.z));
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
          float3 _rndx_surfel_jitter_443 = RenoDXSurfelVoxelJitterInPlane(float3(((_412 + _322) * _398) + _423, ((_413 + _323) * _398) + _424, ((_414 + _324) * _398) + _425), float2(_83, _84), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
          _432 = (int)(floor(_rndx_surfel_jitter_443.x));
          _433 = (int)(floor(_rndx_surfel_jitter_443.y));
          _434 = (int)(floor(_rndx_surfel_jitter_443.z));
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
            float3 _rndx_surfel_jitter_536 = RenoDXSurfelVoxelJitterInPlane(float3((((_322 - _480) + _505) * _491) + _516, (((_323 - _480) + _506) * _491) + _517, (((_324 - _480) + _507) * _491) + _518), float2(_83, _84), _177, _frameNumber.x, float3(select(_206, _312, _232), select(_206, _313, _233), select(_206, _314, _234)));
            _525 = (int)(floor(_rndx_surfel_jitter_536.x));
            _526 = (int)(floor(_rndx_surfel_jitter_536.y));
            _527 = (int)(floor(_rndx_surfel_jitter_536.z));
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
                      _828 = ((-0.0f - _166) - _240) + _766;
                      _831 = ((-0.0f - _167) - _241) + _767;
                      _834 = ((-0.0f - _168) - _242) + _768;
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
  if (and((_171 > (_1010 * 0.875f)), (!_1008))) {
    _1017 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1021 = (_171 < (_1017 * 11585.126f));
  } else {
    _1021 = false;
  }
  _1029 = _diffViewPosAccurate.x;
  _1030 = _diffViewPosAccurate.y;
  _1031 = _diffViewPosAccurate.z;
  _1032 = ((_1006 * _203) + _166) + _1029;
  _1033 = ((_1006 * _204) + _167) + _1030;
  _1034 = ((_1006 * _205) + _168) + _1031;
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
  _1073 = (mad(_1048, _1034, mad(_1043, _1033, (_1038 * _1032))) + _1053) / _1070;
  _1076 = (((mad(_1046, _1034, mad(_1041, _1033, (_1036 * _1032))) + _1051) / _1070) * 0.5f) + 0.5f;
  _1077 = 0.5f - (((mad(_1047, _1034, mad(_1042, _1033, (_1037 * _1032))) + _1052) / _1070) * 0.5f);
  bool __defer_1020_1090 = false;
  if (_206) {
    if (_1008) {
      __defer_1020_1090 = true;
    } else {
      _1192 = _1006;
      _1193 = _993;
      _1194 = _994;
      _1195 = _995;
      _1196 = _996;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0.0f;
      _1201 = 0;
    }
  } else {
    if (and(_1008, and((_1073 > 0.0f), and(and((_1076 >= 0.0f), (_1076 <= 1.0f)), and((_1077 >= 0.0f), (_1077 <= 1.0f)))))) {
      __defer_1020_1090 = true;
    } else {
      _1192 = _1006;
      _1193 = _993;
      _1194 = _994;
      _1195 = _995;
      _1196 = _996;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0.0f;
      _1201 = 0;
    }
  }
  if (__defer_1020_1090) {
    _1091 = _bufferSizeAndInvSize.x;
    _1092 = _bufferSizeAndInvSize.y;
    _1095 = (int)(_1076 * _1091);
    _1096 = (int)(_1077 * _1092);
    _1104 = _170 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1095, _1096, 0)))).x) & 16777215)))) * 5.960465e-08f));
    if (and((_1073 > 0.0f), and(and((_1076 >= 0.0f), (_1076 <= 1.0f)), and((_1077 >= 0.0f), (_1077 <= 1.0f))))) {
      _1116 = _viewDir.x;
      _1117 = _viewDir.y;
      _1118 = _viewDir.z;
      if (and(((_1104 - dot(float3(_1116, _1117, _1118), float3(_1029, _1030, _1031))) > 0.0f), (abs(_1104 - _1070) < max(0.5f, (_1070 * 0.05f))))) {
        _1131 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1076, _1077), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1131.w >= 0.0f))) {
          _1142 = __3__36__0__0__g_sceneNormal.Load(int3(_1095, _1096, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
          _1158 = min(1.0f, ((((float)((uint)((uint)(_1142.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1142.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1160 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1142.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1162 = rsqrt(dot(float3(_1158, _1159, _1160), float3(_1158, _1159, _1160)));  // [sem: invLength]
          _1163 = _1162 * _1158;
          _1164 = _1162 * _1159;
          _1165 = _1162 * _1160;
          _1171 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1163, _1164, _1165)) > 0.2f), 1.0f, 0.0f);
          _1173 = saturate(_171 * 0.01f);  // [sem: expr_sat]
          _1178 = _renderParams2.x;
          if (_206) {
            _1181 = _1163;
            _1182 = _1164;
            _1183 = _1165;
            _1184 = 0.8f;
          } else {
            _1181 = _993;
            _1182 = _994;
            _1183 = _995;
            _1184 = _996;
          }
          _1185 = _1178 * _1178;
          _1186 = ((_1171 - (_1171 * _1173)) + _1173) * _1185;
          _1192 = ((_1006 * 0.9999f) * _1178);
          _1193 = _1181;
          _1194 = _1182;
          _1195 = _1183;
          _1196 = _1184;
          _1197 = (_1186 * min(10000.0f, _1131.x));
          _1198 = (_1186 * min(10000.0f, _1131.y));
          _1199 = (_1186 * min(10000.0f, _1131.z));
          _1200 = _1185;
          _1201 = 1;
        } else {
          _1192 = _1006;
          _1193 = _993;
          _1194 = _994;
          _1195 = _995;
          _1196 = _996;
          _1197 = 0.0f;
          _1198 = 0.0f;
          _1199 = 0.0f;
          _1200 = 0.0f;
          _1201 = 0;
        }
      } else {
        _1192 = _1006;
        _1193 = _993;
        _1194 = _994;
        _1195 = _995;
        _1196 = _996;
        _1197 = 0.0f;
        _1198 = 0.0f;
        _1199 = 0.0f;
        _1200 = 0.0f;
        _1201 = 0;
      }
    } else {
      _1192 = _1006;
      _1193 = _993;
      _1194 = _994;
      _1195 = _995;
      _1196 = _996;
      _1197 = 0.0f;
      _1198 = 0.0f;
      _1199 = 0.0f;
      _1200 = 0.0f;
      _1201 = 0;
    }
  }
  _1203 = 0;
  int __loop_exit_1202 = -1;
  while(true) {
    _1205 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1203) + (int)(20)))];
    _1206 = _1205.x;
    _1207 = _1205.y;
    _1208 = _1205.z;
    _1209 = _1205.w;
    _1223 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1224 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1225 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1233 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1203) + (int)(36)))];
    _1234 = _1233.x;
    _1235 = _1233.y;
    _1236 = _1233.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1258 = RenoDXSurfelVoxelJitter(float3(((_1223 + _166) * _1209) + _1234, ((_1224 + _167) * _1209) + _1235, ((_1225 + _168) * _1209) + _1236), float2(_83, _84), _177, _frameNumber.x);
    _1243 = (int)(floor(_rndx_surfel_jitter_1258.x));
    _1244 = (int)(floor(_rndx_surfel_jitter_1258.y));
    _1245 = (int)(floor(_rndx_surfel_jitter_1258.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (and(and(and(((int)_1243 >= (int)((int)(_1206 + -63.0f))), ((int)_1243 < (int)((int)(_1206 + 63.0f)))), and(((int)_1244 >= (int)((int)(_1207 + -31.0f))), ((int)_1244 < (int)((int)(_1207 + 31.0f))))), and(((int)_1245 >= (int)((int)(_1208 + -63.0f))), ((int)_1245 < (int)((int)(_1208 + 63.0f)))))) {
      __loop_exit_1202 = 0;
      break;
    } else {
      _1258 = (int)(_1203) + (int)(1);
      if ((uint)_1258 < (uint)8) {
        _1203 = _1258;
        continue;
      } else {
        _1264 = -10000;
        _1265 = -10000;
      }
    }
    __loop_exit_1202 = 1;
    break;
    break;
  }
  if (__loop_exit_1202 == 0) {
    _1264 = (_1243 & 127);
    _1265 = _1203;
  }
  if (!(_1264 == -10000)) {
    _1272 = ((float)((int)((int)((uint)(1) << (_1265 & 31)))));
  } else {
    _1272 = 1.0f;
  }
  _1274 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1278 = select(_194, (((frac(frac(dot(float2(((_177 * 32.665f) + _83), ((_177 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1272) * _1274), 0.0f);
  if (_1021) {
    _1280 = _1010 * 1.3434899f;
    _1281 = -0.0f - _1280;
    if (and(and((_168 > _1281), (_168 < _1280)), and(and((_166 > _1281), (_166 < _1280)), and((_167 > _1281), (_167 < _1280))))) {
      _1294 = 1.0f / _203;
      _1295 = 1.0f / _204;
      _1296 = 1.0f / _205;
      _1300 = _1294 * (_1281 - _166);
      _1301 = _1295 * (_1281 - _167);
      _1302 = _1296 * (_1281 - _168);
      _1306 = _1294 * (_1280 - _166);
      _1307 = _1295 * (_1280 - _167);
      _1308 = _1296 * (_1280 - _168);
      _1318 = min(min(max(_1300, _1306), max(_1301, _1307)), max(_1302, _1308));
      if (and((_1318 > 0.0f), and((_1318 >= 0.0f), (max(max(min(_1300, _1306), min(_1301, _1307)), min(_1302, _1308)) <= _1318)))) {
        _1332 = _1318;
        _1333 = ((_1318 * _203) + _166);
        _1334 = ((_1318 * _204) + _167);
        _1335 = ((_1318 * _205) + _168);
      } else {
        _1332 = 0.0f;
        _1333 = _166;
        _1334 = _167;
        _1335 = _168;
      }
    } else {
      _1332 = 0.0f;
      _1333 = _166;
      _1334 = _167;
      _1335 = _168;
    }
    _1339 = select(and((_1192 > 0.0f), (_1200 >= 1.0f)), _1192, 256.0f);
    _1341 = 0;
    while(true) {
      _1343 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1341) + (int)(20)))];
      _1344 = _1343.x;
      _1345 = _1343.y;
      _1346 = _1343.z;
      _1347 = _1343.w;
      _1361 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1362 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1363 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1371 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1341) + (int)(36)))];
      _1372 = _1371.x;
      _1373 = _1371.y;
      _1374 = _1371.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1396 = RenoDXSurfelVoxelJitter(float3(((_1361 + _1333) * _1347) + _1372, ((_1362 + _1334) * _1347) + _1373, ((_1363 + _1335) * _1347) + _1374), float2(_83, _84), _177, _frameNumber.x);
      _1381 = (int)(floor(_rndx_surfel_jitter_1396.x));
      _1382 = (int)(floor(_rndx_surfel_jitter_1396.y));
      _1383 = (int)(floor(_rndx_surfel_jitter_1396.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_1381 >= (int)((int)(_1344 + -63.0f))), ((int)_1381 < (int)((int)(_1344 + 63.0f)))), and(((int)_1382 >= (int)((int)(_1345 + -31.0f))), ((int)_1382 < (int)((int)(_1345 + 31.0f))))), and(((int)_1383 >= (int)((int)(_1346 + -63.0f))), ((int)_1383 < (int)((int)(_1346 + 63.0f)))))) {
        _1396 = (int)(_1341) + (int)(1);
        if ((uint)_1396 < (uint)8) {
          _1341 = _1396;
          continue;
        } else {
          _1399 = -10000;
        }
      } else {
        _1399 = _1341;
      }
      break;
      break;
    }
    if (!or((_1399 == -10000), ((int)_1399 > (int)4))) {
      _1404 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
      _1409 = _1333 + (_1278 * _203);
      _1410 = _1334 + (_1278 * _204);
      _1411 = _1335 + (_1278 * _205);
      _1415 = (_203 == 0.0f);
      _1416 = (_204 == 0.0f);
      _1417 = (_205 == 0.0f);
      _1418 = select(_1415, 0.0f, (1.0f / _203));
      _1419 = select(_1416, 0.0f, (1.0f / _204));
      _1420 = select(_1417, 0.0f, (1.0f / _205));
      _1421 = (_203 > 0.0f);
      _1422 = (_204 > 0.0f);
      _1423 = (_205 > 0.0f);
      _1428 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1429 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1430 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1339 > 0.0f) {
        _1434 = 0;
        _1435 = 0.0f;
        _1436 = 0.0f;
        _1437 = _1411;
        _1438 = _1410;
        _1439 = _1409;
        int __loop_exit_1433 = -1;
        [loop]
        do {
          _1441 = 0;
          int __loop_exit_1440 = -1;
          while(true) {
            _1443 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1441) + (int)(20)))];
            _1444 = _1443.x;
            _1445 = _1443.y;
            _1446 = _1443.z;
            _1447 = _1443.w;
            _1452 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1453 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1454 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1462 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1441) + (int)(36)))];
            _1463 = _1462.x;
            _1464 = _1462.y;
            _1465 = _1462.z;
            _1466 = ((_1452 + _1439) * _1447) + _1463;
            _1467 = ((_1453 + _1438) * _1447) + _1464;
            _1468 = ((_1454 + _1437) * _1447) + _1465;
            bool __defer_1440_1483 = false;
            if (!(and((_1468 >= (_1446 + -63.0f)), and((_1466 >= (_1444 + -63.0f)), (_1467 >= (_1445 + -31.0f))))) || ((and((_1468 >= (_1446 + -63.0f)), and((_1466 >= (_1444 + -63.0f)), (_1467 >= (_1445 + -31.0f))))) && (!(and((_1468 < (_1446 + 63.0f)), and((_1466 < (_1444 + 63.0f)), (_1467 < (_1445 + 31.0f)))))))) {
              __defer_1440_1483 = true;
            } else {
              __loop_exit_1440 = 0;
              break;
            }
            if (__defer_1440_1483) {
              _1484 = (int)(_1441) + (int)(1);
              if ((int)_1484 < (int)8) {
                _1441 = _1484;
                continue;
              } else {
                _1686 = _1436;
                _1687 = _1437;
                _1688 = _1438;
                _1689 = _1439;
                _1690 = _1435;
                _1691 = -10000.0f;
              }
            }
            break;
          }
          if (__loop_exit_1440 == 0) {
            if (_1441 == -10000) {
              _1680 = _1436;
              _1681 = _1437;
              _1682 = _1438;
              _1683 = _1439;
              _1684 = _1435;
              _1686 = _1680;
              _1687 = _1681;
              _1688 = _1682;
              _1689 = _1683;
              _1690 = _1684;
              _1691 = -10000.0f;
            } else {
              _1491 = (float)((int)((int)((uint)(1) << (_1441 & 31))));
              _1492 = _1491 * _1274;
              _1493 = 1.0f / _1491;
              _1494 = _1404 * 0.0078125f;
              _1503 = _1493 * ((_1439 * _1494) + _1428);
              _1504 = _1493 * (((_1404 * 0.015625f) * _1438) + _1429);
              _1505 = _1493 * ((_1437 * _1494) + _1430);
              _1506 = _1503 * 64.0f;
              _1507 = _1504 * 32.0f;
              _1508 = _1505 * 64.0f;
              _1512 = (int)(floor(_1506));
              _1513 = (int)(floor(_1507));
              _1514 = (int)(floor(_1508));
              // [sem: _3__36__0__0__g_axisAlignedDistance_load]
              _1521 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1512 & 63), (_1513 & 31), ((int)(_1514 & 63) | (int)((int)(_1441) << 6)), 0));
              _1538 = saturate(((float)((uint)((uint)((uint)((uint)(_1521.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
              _1561 = _1506 - ((float)((int)(_1512)));
              _1562 = _1507 - ((float)((int)(_1513)));
              _1563 = _1508 - ((float)((int)(_1514)));
              _1594 = max(((_1492 * 0.5f) * min(min(select(_1415, 999999.0f, ((select(_1421, 1.0f, 0.0f) - frac(_1503 * 256.0f)) * _1418)), select(_1416, 999999.0f, ((select(_1422, 1.0f, 0.0f) - frac(_1504 * 128.0f)) * _1419))), select(_1417, 999999.0f, ((select(_1423, 1.0f, 0.0f) - frac(_1505 * 256.0f)) * _1420)))), ((_1492 * 2.0f) * min(min(select(_1415, 999999.0f, (select(_1421, ((0.01f - _1561) + ((float)((uint)((uint)(((uint)((uint)(_1521.x)) >> 4) & 15))))), ((0.99f - _1561) - ((float)((uint)((uint)(_1521.x & 15)))))) * _1418)), select(_1416, 999999.0f, (select(_1422, ((0.01f - _1562) + ((float)((uint)((uint)(((uint)((uint)(_1521.y)) >> 4) & 15))))), ((0.99f - _1562) - ((float)((uint)((uint)(_1521.y & 15)))))) * _1419))), select(_1417, 999999.0f, (select(_1423, ((0.01f - _1563) + ((float)((uint)((uint)(((uint)((uint)(_1521.z)) >> 4) & 15))))), ((0.99f - _1563) - ((float)((uint)((uint)(_1521.z & 15)))))) * _1420)))));
              _1596 = (float)((bool)(_1538 > 0.0f));
              if (or(((uint)_1434 < (uint)16), (_1436 < min(32.0f, (_1492 * 32.0f))))) {
                _1603 = frac(_1505);
                // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                _1615 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1503, _1504, (((((float)((uint)((uint)((uint)(_1441)) * (uint)(130)))) + 1.0f) + ((select((_1603 < 0.0f), 1.0f, 0.0f) + _1603) * 128.0f)) * 0.00096153846f)), 0.0f);
                _1620 = _1436 * 0.01f;
                _1621 = 1.0f / _1492;
                _1637 = _1615.x / (((max(((_1492 * 0.53033f) * saturate((_1436 * 0.5f) + 0.5f)), _1620) - _1620) * saturate(((max(1.0f, (_1621 * 0.5f)) * _1621) * min(_1436, max(0.0f, (_1339 - _1436)))) + -1.0f)) + _1620);
                _1640 = saturate(1.0f - (_1637 * _1637));  // [sem: expr_sat]
                _1643 = saturate((_1640 * _1596) + _1435);  // [sem: expr_sat]
                if (!or(((int)_1441 > (int)2), (_1615.x > _1492))) {
                  _1660 = _1643;  // [sem: expr_sat]
                  _1661 = min(_1594, (select((_1640 > 0.0f), 0.125f, 1.0f) * _1615.x));
                } else {
                  _1660 = _1643;  // [sem: expr_sat]
                  _1661 = _1594;
                }
              } else {
                if (!((_1521.w & 1) == 0)) {
                  _1660 = saturate((_1596 * 0.5f) + _1435);  // [sem: expr_sat]
                  _1661 = _1594;
                } else {
                  _1660 = _1435;  // [sem: expr_sat]
                  _1661 = _1594;
                }
              }
              if (!(_1660 >= 0.5f)) {
                _1666 = max(_1661, (_1274 * 0.05f));
                _1667 = _1666 + _1436;
                _1671 = (_1666 * _203) + _1439;
                _1672 = (_1666 * _204) + _1438;
                _1673 = (_1666 * _205) + _1437;
                _1674 = (int)(_1434) + (int)(1);
                if (and(((uint)_1674 < (uint)192), (_1667 < _1339))) {
                  _1434 = _1674;
                  _1435 = _1660;
                  _1436 = _1667;
                  _1437 = _1673;
                  _1438 = _1672;
                  _1439 = _1671;
                  continue;
                } else {
                  _1680 = _1667;
                  _1681 = _1673;
                  _1682 = _1672;
                  _1683 = _1671;
                  _1684 = _1660;
                  _1686 = _1680;
                  _1687 = _1681;
                  _1688 = _1682;
                  _1689 = _1683;
                  _1690 = _1684;
                  _1691 = -10000.0f;
                }
              } else {
                __loop_exit_1433 = 0;
                break;
              }
            }
          }
          break;
        } while (true);
        if (__loop_exit_1433 == 0) {
          _1686 = _1436;
          _1687 = _1437;
          _1688 = _1438;
          _1689 = _1439;
          _1690 = _1538;
          _1691 = ((float)((int)(_1441)));
        }
      } else {
        _1686 = 0.0f;
        _1687 = _1411;
        _1688 = _1410;
        _1689 = _1409;
        _1690 = 0.0f;
        _1691 = -10000.0f;
      }
      _1692 = (int)(_1691);
      if ((uint)_1692 < (uint)8) {
        _1695 = _1274 * 0.5f;
        _1699 = _1689 - (_1695 * _203);
        _1700 = _1688 - (_1695 * _204);
        _1701 = _1687 - (_1695 * _205);
        if ((int)_1692 < (int)6) {
          _1708 = 0;
          int __loop_exit_1707 = -1;
          while(true) {
            _1710 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1708) + (int)(20)))];
            _1711 = _1710.x;
            _1712 = _1710.y;
            _1713 = _1710.z;
            _1714 = _1710.w;
            _1728 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1729 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1730 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1738 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1708) + (int)(36)))];
            _1739 = _1738.x;
            _1740 = _1738.y;
            _1741 = _1738.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1763 = RenoDXSurfelVoxelJitterInPlane(float3(((_1728 + _1699) * _1714) + _1739, ((_1729 + _1700) * _1714) + _1740, ((_1730 + _1701) * _1714) + _1741), float2(_83, _84), _177, _frameNumber.x, float3(_203, _204, _205));
            _1748 = (int)(floor(_rndx_surfel_jitter_1763.x));
            _1749 = (int)(floor(_rndx_surfel_jitter_1763.y));
            _1750 = (int)(floor(_rndx_surfel_jitter_1763.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_1748 >= (int)((int)(_1711 + -63.0f))), ((int)_1748 < (int)((int)(_1711 + 63.0f)))), and(((int)_1749 >= (int)((int)(_1712 + -31.0f))), ((int)_1749 < (int)((int)(_1712 + 31.0f))))), and(((int)_1750 >= (int)((int)(_1713 + -63.0f))), ((int)_1750 < (int)((int)(_1713 + 63.0f)))))) {
              __loop_exit_1707 = 0;
              break;
            } else {
              _1763 = (int)(_1708) + (int)(1);
              if ((uint)_1763 < (uint)8) {
                _1708 = _1763;
                continue;
              } else {
                _1771 = -10000;
                _1772 = -10000;
                _1773 = -10000;
                _1774 = -10000;
              }
            }
            __loop_exit_1707 = 1;
            break;
            break;
          }
          if (__loop_exit_1707 == 0) {
            _1771 = (_1748 & 127);
            _1772 = (_1749 & 63);
            _1773 = (_1750 & 127);
            _1774 = _1708;
          }
          if (!((uint)_1774 > (uint)5)) {
            _1786 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1771, _1772, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1774)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1773)))), 0)))).x) & 4194303;
            _1790 = and((_1786 != 0), ((uint)((int)(_1786) + (int)(4)) < (uint)3145729));
            _1791 = select(_1790, _1771, -10000);
            _1792 = select(_1790, _1772, -10000);
            _1793 = select(_1790, _1773, -10000);
            _1794 = select(_1790, _1774, -10000);
            _1795 = _1695 * ((float)((int)((int)((uint)(1) << (_1774 & 31)))));
            _1800 = 0;
            int __loop_exit_1799 = -1;
            while(true) {
              _1802 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1800) + (int)(20)))];
              _1803 = _1802.x;
              _1804 = _1802.y;
              _1805 = _1802.z;
              _1806 = _1802.w;
              _1820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1822 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1800) + (int)(36)))];
              _1831 = _1830.x;
              _1832 = _1830.y;
              _1833 = _1830.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1855 = RenoDXSurfelVoxelJitterInPlane(float3((((_1699 - _1795) + _1820) * _1806) + _1831, (((_1700 - _1795) + _1821) * _1806) + _1832, (((_1701 - _1795) + _1822) * _1806) + _1833), float2(_83, _84), _177, _frameNumber.x, float3(_203, _204, _205));
              _1840 = (int)(floor(_rndx_surfel_jitter_1855.x));
              _1841 = (int)(floor(_rndx_surfel_jitter_1855.y));
              _1842 = (int)(floor(_rndx_surfel_jitter_1855.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_1840 >= (int)((int)(_1803 + -63.0f))), ((int)_1840 < (int)((int)(_1803 + 63.0f)))), and(((int)_1841 >= (int)((int)(_1804 + -31.0f))), ((int)_1841 < (int)((int)(_1804 + 31.0f))))), and(((int)_1842 >= (int)((int)(_1805 + -63.0f))), ((int)_1842 < (int)((int)(_1805 + 63.0f)))))) {
                __loop_exit_1799 = 0;
                break;
              } else {
                _1855 = (int)(_1800) + (int)(1);
                if ((uint)_1855 < (uint)8) {
                  _1800 = _1855;
                  continue;
                } else {
                  _1863 = -10000;
                  _1864 = -10000;
                  _1865 = -10000;
                  _1866 = -10000;
                }
              }
              __loop_exit_1799 = 1;
              break;
              break;
            }
            if (__loop_exit_1799 == 0) {
              _1863 = (_1840 & 127);
              _1864 = (_1841 & 63);
              _1865 = (_1842 & 127);
              _1866 = _1800;
            }
            if (!((uint)_1866 > (uint)5)) {
              if (_1786 == 0) {
                _1872 = 0;
                _1873 = _1794;
                _1874 = _1793;
                _1875 = _1792;
                _1876 = _1791;
                while(true) {
                  _1885 = 0;
                  _1886 = _1873;
                  _1887 = _1874;
                  _1888 = _1875;
                  _1889 = _1876;
                  while(true) {
                    _1896 = 0;
                    while(true) {
                      _1897 = (int)(_1896) + (int)(_1863);
                      _1898 = (int)(_1885) + (int)(_1864);
                      _1899 = (int)(_1872) + (int)(_1865);
                      bool __branch_chain_1895;
                      if (or(((uint)_1898 > (uint)63), ((uint)((int)(_1897) | (int)(_1899)) > (uint)127))) {
                        _1917 = 0;
                        __branch_chain_1895 = true;
                      } else {
                        _1911 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1897, _1898, ((int)((uint)((uint)(_1899)) + (uint)((uint)((int)((int)((uint)((uint)(_1866)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                        if (!and((_1911 != 0), ((uint)((int)(_1911) + (int)(4)) < (uint)3145729))) {
                          _1917 = _1911;
                          __branch_chain_1895 = true;
                        } else {
                          _1923 = _1897;
                          _1924 = _1898;
                          _1925 = _1899;
                          _1926 = _1866;
                          _1927 = _1911;
                          __branch_chain_1895 = false;
                        }
                      }
                      if (__branch_chain_1895) {
                        _1918 = (int)(_1896) + (int)(1);
                        if (and(((int)_1918 < (int)2), (_1917 == 0))) {
                          _1896 = _1918;
                          continue;
                        } else {
                          _1923 = _1889;
                          _1924 = _1888;
                          _1925 = _1887;
                          _1926 = _1886;
                          _1927 = _1917;
                        }
                      }
                      break;
                      break;
                    }
                    _1928 = (int)(_1885) + (int)(1);
                    if (and(((int)_1928 < (int)2), (_1927 == 0))) {
                      _1885 = _1928;
                      _1886 = _1926;
                      _1887 = _1925;
                      _1888 = _1924;
                      _1889 = _1923;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1891 = (int)(_1872) + (int)(1);
                  if (and(((int)_1891 < (int)2), (_1927 == 0))) {
                    _1872 = _1891;
                    _1873 = _1926;
                    _1874 = _1925;
                    _1875 = _1924;
                    _1876 = _1923;
                    continue;
                  }
                  _1879 = _1926;
                  _1880 = _1925;
                  _1881 = _1924;
                  _1882 = _1923;
                  break;
                }
              } else {
                _1879 = _1794;
                _1880 = _1793;
                _1881 = _1792;
                _1882 = _1791;
              }
              if ((uint)_1879 < (uint)6) {
                _1933 = (uint)((uint)(_1879)) * (uint)(130);
                _1939 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1882, _1881, ((int)((uint)((uint)((int)(_1933) | (int)(1))) + (uint)((uint)(_1880)))), 0)))).x) & 4194303;
                if (and((_1939 != 0), ((uint)((int)(_1939) + (int)(4)) < (uint)3145729))) {
                  _1946 = (uint)(1) << (_1879 & 31);
                  _1948 = ((float)((int)(_1946))) * _1274;
                  _1950 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1879)) + (uint)(20)))];
                  _1951 = _1950.x;
                  _1952 = _1950.y;
                  _1953 = _1950.z;
                  _1979 = _viewPos.x;
                  _1980 = _viewPos.y;
                  _1981 = _viewPos.z;
                  _1986 = 0.0f;
                  _1987 = 0.0f;
                  _1988 = 0.0f;
                  _1989 = 0.0f;
                  _1990 = 0;
                  while(true) {
                    _1992 = (int)((int)(_1939) + (int)(-1)) + (int)(_1990);
                    _1995 = __3__37__0__0__g_surfelDataBuffer[_1992]._baseColor;
                    _1997 = __3__37__0__0__g_surfelDataBuffer[_1992]._normal;
                    _2000 = __3__37__0__0__g_surfelDataBuffer[_1992]._radius;
                    if (!(_1995 == 0)) {
                      _2003 = __3__37__0__0__g_surfelDataBuffer[_1992]._radiance.z;
                      _2004 = __3__37__0__0__g_surfelDataBuffer[_1992]._radiance.y;
                      _2005 = __3__37__0__0__g_surfelDataBuffer[_1992]._radiance.x;
                      _2011 = (float)((uint)((uint)(_1995 & 255)));
                      _2012 = (float)((uint)((uint)(((uint)((uint)(_1995)) >> 8) & 255)));
                      _2013 = (float)((uint)((uint)(((uint)((uint)(_1995)) >> 16) & 255)));
                      _2038 = select(((_2011 * 0.003921569f) < 0.04045f), (_2011 * 0.000303527f), exp2(log2((_2011 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2039 = select(((_2012 * 0.003921569f) < 0.04045f), (_2012 * 0.000303527f), exp2(log2((_2012 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2040 = select(((_2013 * 0.003921569f) < 0.04045f), (_2013 * 0.000303527f), exp2(log2((_2013 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2052 = (((float)((uint)((uint)(_1997 & 255)))) * 0.007874016f) + -1.0f;
                      _2053 = (((float)((uint)((uint)(((uint)((uint)(_1997)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                      _2054 = (((float)((uint)((uint)(((uint)((uint)(_1997)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                      _2056 = rsqrt(dot(float3(_2052, _2053, _2054), float3(_2052, _2053, _2054)));  // [sem: invLength]
                      _2058 = ((_1997 & 16777215) == 0);
                      _2062 = (_1948 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2000 & 255))));
                      _2078 = (((((float)((uint)((uint)((uint)((uint)(_1995)) >> 24)))) * 0.003937008f) + -0.5f) * _1948) + ((((_1951 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1882)) + (uint)(64)) - (uint)((uint)((int)(_1951))))) & 127)))) * _1948) - _1979);
                      _2079 = (((((float)((uint)((uint)((uint)((uint)(_1997)) >> 24)))) * 0.003937008f) + -0.5f) * _1948) + ((((_1952 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1881)) + (uint)(32)) - (uint)((uint)((int)(_1952))))) & 63)))) * _1948) - _1980);
                      _2080 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2000) >> 8)))) * 0.003937008f) + -0.5f) * _1948) + ((((_1953 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1880)) + (uint)(64)) - (uint)((uint)((int)(_1953))))) & 127)))) * _1948) - _1981);
                      if (!or(or(or((_2005 < 0.0h), or((_2038 > 1.1f), (_2038 < 0.0f))), or((_2004 < 0.0h), or((_2039 > 1.1f), (_2039 < 0.0f)))), or((_2003 < 0.0h), or((_2040 > 1.1f), (_2040 < 0.0f))))) {
                        _2102 = -0.0f - _205;
                        _2105 = -0.0f - _204;
                        _2108 = -0.0f - _203;
                        _2117 = -0.0f - min(0.0f, (-0.0f - float(_2005)));
                        _2118 = -0.0f - min(0.0f, (-0.0f - float(_2004)));
                        _2119 = -0.0f - min(0.0f, (-0.0f - float(_2003)));
                        _2139 = ((-0.0f - _1333) - (_1686 * _203)) + _2078;
                        _2142 = ((-0.0f - _1334) - (_1686 * _204)) + _2079;
                        _2145 = ((-0.0f - _1335) - (_1686 * _205)) + _2080;
                        _2146 = dot(float3(_2139, _2142, _2145), float3(_2108, _2105, _2102));
                        _2150 = _2139 - (_2146 * _2108);
                        _2151 = _2142 - (_2146 * _2105);
                        _2152 = _2145 - (_2146 * _2102);
                        _2164 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2165 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2166 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2171 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2172 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2173 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2178 = 1.0f / ((float)((uint)((uint)(_1946))));
                        _2182 = frac(((_2166 * _2080) + _2173) * _2178);
                        _2197 = _exposure3.w;
                        _2207 = select(((int)_1879 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2108, _2105, _2102), float3(select(_2058, _2108, (_2056 * _2052)), select(_2058, _2105, (_2056 * _2053)), select(_2058, _2102, (_2056 * _2054))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2150, _2151, _2152), float3(_2150, _2151, _2152)) < ((_2062 * _2062) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2164 * _2078) + _2171) * _2178), (((_2165 * _2079) + _2172) * _2178), (((((float)((uint)((uint)(_1933)))) + 1.0f) + ((select((_2182 < 0.0f), 1.0f, 0.0f) + _2182) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1948 * 0.25f) * (saturate((dot(float3(_2117, _2118, _2119), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2197) + 1.0f)))))));
                        _2214 = (((((_2039 * 0.33951f) + (_2038 * 0.61312f)) + (_2040 * 0.04737f)) * _2117) * _2207) + _1986;
                        _2215 = (((((_2039 * 0.91636f) + (_2038 * 0.0702f)) + (_2040 * 0.01345f)) * _2118) * _2207) + _1987;
                        _2216 = (((((_2039 * 0.10958f) + (_2038 * 0.02062f)) + (_2040 * 0.8698f)) * _2119) * _2207) + _1988;
                        _2217 = _2207 + _1989;
                        _2218 = (int)(_1990) + (int)(1);
                        if ((uint)_2218 < (uint)4) {
                          _1986 = _2214;
                          _1987 = _2215;
                          _1988 = _2216;
                          _1989 = _2217;
                          _1990 = _2218;
                          continue;
                        } else {
                          _2221 = _2214;
                          _2222 = _2215;
                          _2223 = _2216;
                          _2224 = _2217;
                        }
                      } else {
                        _2221 = _1986;
                        _2222 = _1987;
                        _2223 = _1988;
                        _2224 = _1989;
                      }
                    } else {
                      _2221 = _1986;
                      _2222 = _1987;
                      _2223 = _1988;
                      _2224 = _1989;
                    }
                    break;
                    break;
                  }
                  if (_2224 > 0.0f) {
                    _2227 = 1.0f / _2224;
                    _2241 = 1.0f;
                    _2242 = (-0.0f - min(0.0f, (-0.0f - (_2221 * _2227))));
                    _2243 = (-0.0f - min(0.0f, (-0.0f - (_2222 * _2227))));
                    _2244 = (-0.0f - min(0.0f, (-0.0f - (_2223 * _2227))));
                  } else {
                    _2241 = 0.0f;
                    _2242 = _2221;
                    _2243 = _2222;
                    _2244 = _2223;
                  }
                } else {
                  _2241 = 0.0f;
                  _2242 = 0.0f;
                  _2243 = 0.0f;
                  _2244 = 0.0f;
                }
              } else {
                _2241 = 0.0f;
                _2242 = 0.0f;
                _2243 = 0.0f;
                _2244 = 0.0f;
              }
            } else {
              _2241 = 1.0f;
              _2242 = 0.0f;
              _2243 = 0.0f;
              _2244 = 0.0f;
            }
          } else {
            _2241 = 1.0f;
            _2242 = 0.0f;
            _2243 = 0.0f;
            _2244 = 0.0f;
          }
        } else {
          _2241 = 1.0f;
          _2242 = 0.0f;
          _2243 = 0.0f;
          _2244 = 0.0f;
        }
        _2252 = saturate((_1686 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1399 & 31))))) * _1274)) * _2241;
        _2262 = -0.0f - min(0.0f, (-0.0f - (_2242 * _2252)));
        _2263 = -0.0f - min(0.0f, (-0.0f - (_2243 * _2252)));
        _2264 = -0.0f - min(0.0f, (-0.0f - (_2244 * _2252)));
        _2266 = select(((int)_1692 > (int)-1), 1.0f, 0.0f);
        _2267 = max(1e-06f, _1686);
        if (_2267 > 0.0f) {
          _2272 = (_2267 + _1332);
          _2273 = _2262;
          _2274 = _2263;
          _2275 = _2264;
          _2276 = _2266;
        } else {
          _2272 = _2267;
          _2273 = _2262;
          _2274 = _2263;
          _2275 = _2264;
          _2276 = _2266;
        }
      } else {
        _2272 = 0.0f;
        _2273 = 0.0f;
        _2274 = 0.0f;
        _2275 = 0.0f;
        _2276 = _1690;
      }
    } else {
      _2272 = 0.0f;
      _2273 = 0.0f;
      _2274 = 0.0f;
      _2275 = 0.0f;
      _2276 = 0.0f;
    }
  } else {
    _2272 = _1006;
    _2273 = _1002;
    _2274 = _1003;
    _2275 = _1004;
    _2276 = _1005;
  }
  _2279 = saturate(5.0000005f - (_171 * 0.019531252f));  // [sem: expr_sat]
  _2280 = (_1201 != 0);
  if (and((_1200 > 0.0f), and((_1192 > 0.0f), _2280))) {
    if (!(_1192 < _2272)) {
      _2290 = (_2272 <= 0.0f);
    } else {
      _2290 = true;
    }
  } else {
    _2290 = false;
  }
  _2294 = saturate(max(select(_2290, 1.0f, 0.0f), (1.0f - _2279)));  // [sem: expr_sat]
  _2295 = _2294 * _1200;
  _2298 = min(_2279, saturate(1.0f - _2295));
  if (!(_2276 == 0.0f)) {
    _2313 = ((_2298 * _2273) + (_2294 * _1197));
    _2314 = ((_2298 * _2274) + (_2294 * _1198));
    _2315 = ((_2298 * _2275) + (_2294 * _1199));
    _2316 = ((_2298 * _2276) + _2295);
  } else {
    _2313 = _1197;
    _2314 = _1198;
    _2315 = _1199;
    _2316 = _1200;
  }
  _2319 = 1.0f / max(1e-06f, (_2298 + _2294));
  _2323 = _2319 * ((_2298 * _2272) + (_2294 * _1192));
  _2325 = _2319 * _2294;
  _2329 = (_2323 * _203) + _166;
  _2330 = (_2323 * _204) + _167;
  _2331 = (_2323 * _205) + _168;
  [branch]
  if (!(_2323 <= 0.0f)) {
    _2335 = _viewProjRelative[0].x;
    _2336 = _viewProjRelative[1].x;
    _2337 = _viewProjRelative[3].x;
    _2339 = _viewProjRelative[0].y;
    _2340 = _viewProjRelative[1].y;
    _2341 = _viewProjRelative[3].y;
    _2343 = _viewProjRelative[0].z;
    _2344 = _viewProjRelative[1].z;
    _2345 = _viewProjRelative[3].z;
    _2347 = _viewProjRelative[0].w;
    _2348 = _viewProjRelative[1].w;
    _2349 = _viewProjRelative[3].w;
    _2361 = mad(_2345, _2331, mad(_2341, _2330, (_2337 * _2329))) + _2349;
    _2366 = (((mad(_2343, _2331, mad(_2339, _2330, (_2335 * _2329))) + _2347) / _2361) * 0.5f) + 0.5f;
    _2367 = 0.5f - (((mad(_2344, _2331, mad(_2340, _2330, (_2336 * _2329))) + _2348) / _2361) * 0.5f);
    if (and(and((_2366 >= 0.0f), (_2366 <= 1.0f)), and((_2367 >= 0.0f), (_2367 <= 1.0f)))) {
      _2376 = _viewProjRelative[2].w;
      _2377 = _viewProjRelative[2].z;
      _2378 = _viewProjRelative[2].y;
      _2379 = _viewProjRelative[2].x;
      if (and(_2280, (((mad(_2377, _2331, mad(_2378, _2330, (_2379 * _2329))) + _2376) / _2361) > 0.0f))) {
        _2389 = _renderParams.x;
        if (_2389 == 0.0f) {
          _2394 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2366, _2367), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
          _2402 = float(_2394.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2403 = float(_2394.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2404 = float(_2394.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        } else {
          _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2404 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2404 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
    } else {
      _2402 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2403 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2404 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
    }
    _2408 = _viewPos.x;
    _2409 = _viewPos.y;
    _2410 = -0.0f - _2409;
    _2411 = _viewPos.z;
    _2412 = _2408 + _2329;
    _2413 = _2409 + _2330;
    _2414 = _2411 + _2331;
    _2416 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2417 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2418 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2419 = _2412 - _2416;
    _2420 = _2413 - _2417;
    _2421 = _2414 - _2418;
    _2423 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2424 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2425 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2429 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2441 = mad(_2431, _2421, mad(_2427, _2420, (_2423 * _2419))) + _2435;
    _2445 = mad(_2432, _2421, mad(_2428, _2420, (_2424 * _2419))) + _2436;
    _2451 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2452 = 2.0f / _2451;
    _2453 = 1.0f - _2452;
    _2460 = or(or(or((!(_2441 <= _2453)), (!(_2441 >= _2452))), (!(_2445 <= _2453))), (!(_2445 >= _2452)));
    _2466 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2467 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2468 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2469 = _2412 - _2466;
    _2470 = _2413 - _2467;
    _2471 = _2414 - _2468;
    _2473 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2474 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2475 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2479 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2483 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2487 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2491 = mad(_2481, _2471, mad(_2477, _2470, (_2473 * _2469))) + _2485;
    _2495 = mad(_2482, _2471, mad(_2478, _2470, (_2474 * _2469))) + _2486;
    _2506 = or(or(or((!(_2491 <= _2453)), (!(_2491 >= _2452))), (!(_2495 <= _2453))), (!(_2495 >= _2452)));
    _2507 = select(_2506, select(_2460, 0.0f, _2441), _2491);
    _2508 = select(_2506, select(_2460, 0.0f, _2445), _2495);
    _2509 = select(_2506, select(_2460, 0.0f, (mad(_2433, _2421, mad(_2429, _2420, (_2425 * _2419))) + _2437)), (mad(_2483, _2471, mad(_2479, _2470, (_2475 * _2469))) + _2487));
    _2510 = select(_2506, select(_2460, -1, 1), 0);
    [branch]
    if (!(_2510 == -1)) {
      _2513 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2516 = (_2507 * _2513) + -0.5f;
      _2517 = (_2508 * _2451) + -0.5f;
      _2520 = (int)(floor(_2516));
      _2521 = (int)(floor(_2517));
      _2524 = (uint)((uint)(_2520)) + (uint)(1);
      _2525 = (uint)((uint)(_2521)) + (uint)(1);
      if (!or(((uint)_2520 > (uint)((int)((uint)(_2513)))), ((uint)_2521 > (uint)((int)((uint)(_2451)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2542 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2507, _2508, ((float)((uint)((uint)(_2510))))), 0.0f);
        _2548 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2520, _2521, _2510, 0)))).x);
        _2549 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2524, _2521, _2510, 0)))).x);
        _2550 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2520, _2525, _2510, 0)))).x);
        _2551 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2524, _2525, _2510, 0)))).x);
        _2552 = (half)(_2542.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2553 = (half)(_2542.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2554 = (half)(_2542.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2555 = (half)(_2542.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      } else {
        _2548 = 0.0f;
        _2549 = 0.0f;
        _2550 = 0.0f;
        _2551 = 0.0f;
        _2552 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2553 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2554 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2555 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      }
      _2556 = (int)(_2510) << 2;
      _2558 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2556) + (int)(111)))];
      _2559 = _2558.x;
      _2560 = _2558.y;
      _2561 = _2558.z;
      _2562 = _2558.w;
      _2564 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2556) + (int)(112)))];
      _2565 = _2564.x;
      _2566 = _2564.y;
      _2567 = _2564.z;
      _2568 = _2564.w;
      _2570 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2556) + (int)(113)))];
      _2571 = _2570.x;
      _2572 = _2570.y;
      _2573 = _2570.z;
      _2574 = _2570.w;
      _2576 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2556) + (int)(114)))];
      _2577 = _2576.x;
      _2578 = _2576.y;
      _2579 = _2576.z;
      _2580 = _2576.w;
      _2581 = _2559 * _2507;
      _2585 = _2560 * _2507;
      _2589 = _2561 * _2507;
      _2593 = _2562 * _2507;
      _2596 = mad(_2574, _2548, mad(_2568, _2508, _2593)) + _2580;
      _2597 = (mad(_2571, _2548, mad(_2565, _2508, _2581)) + _2577) / _2596;
      _2598 = (mad(_2572, _2548, mad(_2566, _2508, _2585)) + _2578) / _2596;
      _2599 = (mad(_2573, _2548, mad(_2567, _2508, _2589)) + _2579) / _2596;
      _2600 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2602 = _2507 + (_2600 * 4.0f);
      _2618 = mad(_2574, _2549, mad(_2568, _2508, (_2562 * _2602))) + _2580;
      _2622 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2624 = _2508 - (_2622 * 2.0f);
      _2636 = mad(_2574, _2550, mad(_2568, _2624, _2593)) + _2580;
      _2640 = ((mad(_2571, _2550, mad(_2565, _2624, _2581)) + _2577) / _2636) - _2597;
      _2641 = ((mad(_2572, _2550, mad(_2566, _2624, _2585)) + _2578) / _2636) - _2598;
      _2642 = ((mad(_2573, _2550, mad(_2567, _2624, _2589)) + _2579) / _2636) - _2599;
      _2643 = ((mad(_2571, _2549, mad(_2565, _2508, (_2559 * _2602))) + _2577) / _2618) - _2597;
      _2644 = ((mad(_2572, _2549, mad(_2566, _2508, (_2560 * _2602))) + _2578) / _2618) - _2598;
      _2645 = ((mad(_2573, _2549, mad(_2567, _2508, (_2561 * _2602))) + _2579) / _2618) - _2599;
      _2648 = (_2642 * _2644) - (_2641 * _2645);
      _2651 = (_2640 * _2645) - (_2642 * _2643);
      _2654 = (_2641 * _2643) - (_2640 * _2644);
      _2656 = rsqrt(dot(float3(_2648, _2651, _2654), float3(_2648, _2651, _2654)));  // [sem: invLength]
      _2657 = _2648 * _2656;
      _2658 = _2651 * _2656;
      _2659 = _2654 * _2656;
      _2660 = frac(_2516);
      _2665 = (saturate(dot(float3(_203, _204, _205), float3(_2657, _2658, _2659))) * 0.002f) + _2509;
      _2678 = saturate(exp2((_2548 - _2665) * 1.442695e+06f));  // [sem: expr_sat]
      _2680 = saturate(exp2((_2550 - _2665) * 1.442695e+06f));  // [sem: expr_sat]
      _2686 = ((saturate(exp2((_2549 - _2665) * 1.442695e+06f)) - _2678) * _2660) + _2678;
      _2693 = _2657;
      _2694 = _2658;
      _2695 = _2659;
      // [sem: expr_sat]
      _2696 = saturate((((_2680 - _2686) + ((saturate(exp2((_2551 - _2665) * 1.442695e+06f)) - _2680) * _2660)) * frac(_2517)) + _2686);
      _2697 = _2548;
      _2698 = _2549;
      _2699 = _2550;
      _2700 = _2551;
      _2701 = _2552;
      _2702 = _2553;
      _2703 = _2554;
      _2704 = _2555;
    } else {
      _2693 = 0.0f;
      _2694 = 0.0f;
      _2695 = 0.0f;
      _2696 = 0.0f;  // [sem: expr_sat]
      _2697 = 0.0f;
      _2698 = 0.0f;
      _2699 = 0.0f;
      _2700 = 0.0f;
      _2701 = 0.0h;
      _2702 = 0.0h;
      _2703 = 0.0h;
      _2704 = 0.0h;
    }
    _2706 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2707 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2708 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2711 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2712 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2715 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2716 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2720 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2724 = mad(_2714, _2331, mad(_2710, _2330, (_2706 * _2329))) + _2718;
    _2728 = mad(_2715, _2331, mad(_2711, _2330, (_2707 * _2329))) + _2719;
    _2732 = mad(_2716, _2331, mad(_2712, _2330, (_2708 * _2329))) + _2720;
    _2734 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2735 = 4.0f / _2734;
    _2736 = 1.0f - _2735;
    if (!or(or((!(_2724 <= _2736)), (!(_2724 >= _2735))), (!(_2728 <= _2736)))) {
      _2747 = and((_2732 >= -1.0f), and((_2732 <= 1.0f), (_2728 >= _2735)));
      _2755 = select(_2747, 1e-05f, -0.0001f);
      _2756 = select(_2747, _2724, _2507);
      _2757 = select(_2747, _2728, _2508);
      _2758 = select(_2747, _2732, _2509);
      _2759 = select(_2747, 1, _2510);
      _2760 = ((int)(uint)(_2747));
    } else {
      _2755 = -0.0001f;
      _2756 = _2507;
      _2757 = _2508;
      _2758 = _2509;
      _2759 = _2510;
      _2760 = 0;
    }
    _2762 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2763 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2764 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2766 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2767 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2768 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2770 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2771 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2772 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2776 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2780 = mad(_2770, _2331, mad(_2766, _2330, (_2762 * _2329))) + _2774;
    _2784 = mad(_2771, _2331, mad(_2767, _2330, (_2763 * _2329))) + _2775;
    _2788 = mad(_2772, _2331, mad(_2768, _2330, (_2764 * _2329))) + _2776;
    if (!or(or((!(_2780 <= _2736)), (!(_2780 >= _2735))), (!(_2784 <= _2736)))) {
      _2799 = and((_2788 >= -1.0f), and((_2784 >= _2735), (_2788 <= 1.0f)));
      _2807 = select(_2799, 1e-05f, _2755);
      _2808 = select(_2799, _2780, _2756);
      _2809 = select(_2799, _2784, _2757);
      _2810 = select(_2799, _2788, _2758);
      _2811 = select(_2799, 0, _2759);
      _2812 = select(_2799, 1, _2760);
    } else {
      _2807 = _2755;
      _2808 = _2756;
      _2809 = _2757;
      _2810 = _2758;
      _2811 = _2759;
      _2812 = _2760;
    }
    [branch]
    if (!(_2812 == 0)) {
      _2815 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2822 = (int)(floor((_2808 * _2815) + -0.5f));
      _2823 = (int)(floor((_2809 * _2734) + -0.5f));
      _2826 = (uint)((uint)(_2822)) + (uint)(1);
      _2827 = (uint)((uint)(_2823)) + (uint)(1);
      if (!or(((uint)_2822 > (uint)((int)((uint)(_2815)))), ((uint)_2823 > (uint)((int)((uint)(_2734)))))) {
        _2842 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2822, _2823, _2811, 0)))).x);
        _2843 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2826, _2823, _2811, 0)))).x);
        _2844 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2822, _2827, _2811, 0)))).x);
        _2845 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2826, _2827, _2811, 0)))).x);
      } else {
        _2842 = _2697;
        _2843 = _2698;
        _2844 = _2699;
        _2845 = _2700;
      }
      _2846 = (uint)((uint)(_2811)) << 2;
      _2848 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2846)) + (uint)(58)))];
      _2849 = _2848.x;
      _2850 = _2848.y;
      _2851 = _2848.z;
      _2852 = _2848.w;
      _2854 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2846)) + (uint)(59)))];
      _2855 = _2854.x;
      _2856 = _2854.y;
      _2857 = _2854.z;
      _2858 = _2854.w;
      _2860 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2846)) + (uint)(60)))];
      _2861 = _2860.x;
      _2862 = _2860.y;
      _2863 = _2860.z;
      _2864 = _2860.w;
      _2866 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2846)) + (uint)(61)))];
      _2867 = _2866.x;
      _2868 = _2866.y;
      _2869 = _2866.z;
      _2870 = _2866.w;
      _2871 = _2849 * _2808;
      _2875 = _2850 * _2808;
      _2879 = _2851 * _2808;
      _2883 = _2852 * _2808;
      _2886 = mad(_2864, _2842, mad(_2858, _2809, _2883)) + _2870;
      _2887 = (mad(_2861, _2842, mad(_2855, _2809, _2871)) + _2867) / _2886;
      _2888 = (mad(_2862, _2842, mad(_2856, _2809, _2875)) + _2868) / _2886;
      _2889 = (mad(_2863, _2842, mad(_2857, _2809, _2879)) + _2869) / _2886;
      _2890 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2892 = _2808 + (_2890 * 8.0f);
      _2908 = mad(_2864, _2843, mad(_2858, _2809, (_2852 * _2892))) + _2870;
      _2912 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2914 = _2809 - (_2912 * 4.0f);
      _2926 = mad(_2864, _2844, mad(_2858, _2914, _2883)) + _2870;
      _2930 = ((mad(_2861, _2844, mad(_2855, _2914, _2871)) + _2867) / _2926) - _2887;
      _2931 = ((mad(_2862, _2844, mad(_2856, _2914, _2875)) + _2868) / _2926) - _2888;
      _2932 = ((mad(_2863, _2844, mad(_2857, _2914, _2879)) + _2869) / _2926) - _2889;
      _2933 = ((mad(_2861, _2843, mad(_2855, _2809, (_2849 * _2892))) + _2867) / _2908) - _2887;
      _2934 = ((mad(_2862, _2843, mad(_2856, _2809, (_2850 * _2892))) + _2868) / _2908) - _2888;
      _2935 = ((mad(_2863, _2843, mad(_2857, _2809, (_2851 * _2892))) + _2869) / _2908) - _2889;
      _2938 = (_2932 * _2934) - (_2931 * _2935);
      _2941 = (_2930 * _2935) - (_2932 * _2933);
      _2944 = (_2931 * _2933) - (_2930 * _2934);
      _2946 = rsqrt(dot(float3(_2938, _2941, _2944), float3(_2938, _2941, _2944)));  // [sem: invLength]
      _2951 = _sunDirection.y;
      bool __branch_chain_2841;
      if (_2951 > 0.0f) {
        __branch_chain_2841 = true;
      } else {
        _2955 = _moonDirection.y;
        if (_2951 > _2955) {
          __branch_chain_2841 = true;
        } else {
          __branch_chain_2841 = false;
        }
      }
      if (__branch_chain_2841) {
        _2958 = _sunDirection.x;
        _2959 = _sunDirection.z;
        _2964 = _2958;
        _2965 = _2951;
        _2966 = _2959;
      } else {
        _2961 = _moonDirection.x;
        _2962 = _moonDirection.z;
        _2964 = _2961;
        _2965 = _2955;
        _2966 = _2962;
      }
      _2972 = (_2807 - (saturate(-0.0f - dot(float3(_2964, _2965, _2966), float3(_203, _204, _205))) * 0.0001f)) + _2810;
      _2985 = (_2938 * _2946);
      _2986 = (_2941 * _2946);
      _2987 = (_2944 * _2946);
      _2988 = min(((float)((bool)(_2842 > _2972))), min(min(((float)((bool)(_2843 > _2972))), ((float)((bool)(_2844 > _2972)))), ((float)((bool)(_2845 > _2972)))));
    } else {
      _2985 = _2693;
      _2986 = _2694;
      _2987 = _2695;
      _2988 = _2696;
    }
    _2990 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _2991 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _2992 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _2993 = _2408 - _2990;
    _2994 = _2409 - _2991;
    _2995 = _2411 - _2992;
    _2996 = _2993 + _2329;
    _2997 = _2994 + _2330;
    _2998 = _2995 + _2331;
    _3000 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3001 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3002 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3004 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3005 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3006 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3008 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3009 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3010 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3014 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3018 = mad(_3008, _2998, mad(_3004, _2997, (_2996 * _3000))) + _3012;
    _3022 = mad(_3009, _2998, mad(_3005, _2997, (_2996 * _3001))) + _3013;
    _3026 = mad(_3010, _2998, mad(_3006, _2997, (_2996 * _3002))) + _3014;
    if (saturate(_3018) == _3018) {
      if (and((_3026 >= 0.0001f), and((_3026 <= 1.0f), (saturate(_3022) == _3022)))) {
        _3041 = frac((_3018 * 1024.0f) + -0.5f);
        _3045 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3018, _3022));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _3050 = _3026 + -0.005f;
        _3055 = select((_3045.w > _3050), 1.0f, 0.0f);
        _3057 = select((_3045.x > _3050), 1.0f, 0.0f);
        _3064 = ((select((_3045.z > _3050), 1.0f, 0.0f) - _3055) * _3041) + _3055;
        // [sem: expr_sat]
        _3070 = saturate((((((select((_3045.y > _3050), 1.0f, 0.0f) - _3057) * _3041) + _3057) - _3064) * frac((_3022 * 1024.0f) + -0.5f)) + _3064);
      } else {
        _3070 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3070 = 1.0f;  // [sem: expr_sat]
    }
    _3072 = saturate(_2701);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3073 = saturate(_2702);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3074 = saturate(_2703);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3088 = ((half)(((half)(_3073 * 0.3395996h)) + ((half)(_3072 * 0.61328125h)))) + ((half)(_3074 * 0.04736328h));
    _3089 = ((half)(((half)(_3073 * 0.9165039h)) + ((half)(_3072 * 0.07019043h)))) + ((half)(_3074 * 0.013450623h));
    _3090 = ((half)(((half)(_3073 * 0.109558105h)) + ((half)(_3072 * 0.020614624h)))) + ((half)(_3074 * 0.8696289h));
    _3092 = _sunDirection.y;
    _3093 = (_3092 > 0.0f);
    bool __branch_chain_3069;
    if (_3093) {
      __branch_chain_3069 = true;
    } else {
      _3096 = _moonDirection.y;
      if (_3092 > _3096) {
        __branch_chain_3069 = true;
      } else {
        __branch_chain_3069 = false;
      }
    }
    if (__branch_chain_3069) {
      _3099 = _sunDirection.x;
      _3100 = _sunDirection.z;
      _3105 = _3099;
      _3106 = _3092;
      _3107 = _3100;
    } else {
      _3102 = _moonDirection.x;
      _3103 = _moonDirection.z;
      _3105 = _3102;
      _3106 = _3096;
      _3107 = _3103;
    }
    bool __defer_3104_3112 = false;
    if (_3093) {
      __defer_3104_3112 = true;
    } else {
      _3110 = _moonDirection.y;
      if (_3092 > _3110) {
        __defer_3104_3112 = true;
      } else {
        _3146 = _precomputedAmbient7.w;
        _3148 = _underwaterLightExtinction;
        if (!(_3148 == 0.0f)) {
          _3152 = _atmosphereSeaBaseline;
          _3153 = _underwaterExtinctionStartDepth;
          _3156 = _underwaterExtinctionEndDepth;
          _3161 = saturate(((_2410 - _3153) + _3152) / (_3156 - _3153));  // [sem: expr_sat]
        } else {
          _3161 = 0.0f;  // [sem: expr_sat]
        }
        _3163 = _underwatertExtinctionScale.x;
        _3168 = _exposure0.x;
        _3170 = _inverseExposureBoostMax;
        _3176 = _moonDirection.x;
        _3177 = _moonDirection.z;
        _3178 = _sunDirection.x;
        _3179 = _sunDirection.z;
        _3185 = ((exp2(((-0.0f - ((_3148 * _3161) * _3163)) / min(_3170, max(1.0f, _3168))) * 1.442695f) * _3146) * (0.5f - (dot(float3(_3178, _3092, _3179), float3(_3176, _3110, _3177)) * 0.5f)));
      }
    }
    if (__defer_3104_3112) {
      _3114 = _precomputedAmbient7.y;
      _3116 = _underwaterLightExtinction;
      if (!(_3116 == 0.0f)) {
        _3120 = _atmosphereSeaBaseline;
        _3121 = _underwaterExtinctionStartDepth;
        _3124 = _underwaterExtinctionEndDepth;
        _3129 = saturate(((_2410 - _3121) + _3120) / (_3124 - _3121));  // [sem: expr_sat]
      } else {
        _3129 = 0.0f;  // [sem: expr_sat]
      }
      _3131 = _underwatertExtinctionScale.x;
      _3136 = _exposure0.x;
      _3138 = _inverseExposureBoostMax;
      _3185 = (exp2(((-0.0f - ((_3116 * _3129) * _3131)) / min(_3138, max(1.0f, _3136))) * 1.442695f) * _3114);
    }
    _3187 = _earthRadius;
    _3188 = _2413 + _3187;
    _3194 = sqrt(((_2414 * _2414) + (_2412 * _2412)) + (_3188 * _3188));
    _3199 = dot(float3((_2412 / _3194), (_3188 / _3194), (_2414 / _3194)), float3(_3105, _3106, _3107));
    _3201 = _atmosphereThickness;
    _3203 = _3201 + -16.0f;
    _3205 = min(max(((_3194 - _3187) / _3201), 16.0f), _3203);
    _3207 = _3201 + -32.0f;
    _3213 = max(_3205, 0.0f);
    _3214 = _3187 * 2.0f;
    _3220 = (-0.0f - sqrt((_3213 + _3214) * _3213)) / (_3213 + _3187);
    if (_3199 > _3220) {
      _3243 = ((exp2(log2(saturate((_3199 - _3220) / (1.0f - _3220))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3243 = ((exp2(log2(saturate((_3220 - _3199) / (_3220 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3248 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3205 + -16.0f) / _3207)) * 0.5f) * 0.96875f) + 0.015625f), _3243), 0.0f);
    _3252 = _rayleighScatteringColor;
    _3265 = _mieAerosolDensity;
    _3266 = _mieAerosolAbsorption;
    _3267 = _3266 + 1.0f;
    _3268 = _3265 * 2e-05f;
    _3270 = (_3268 * _3248.y) * _3267;
    _3272 = _ozoneRatio;
    _3276 = (((float)((uint)((uint)(((uint)((uint)(_3252)) >> 16) & 255)))) * 1.9607843e-07f) + (_3272 * 2.0556001e-06f);
    _3279 = (((float)((uint)((uint)(((uint)((uint)(_3252)) >> 8) & 255)))) * 1.9607843e-07f) + (_3272 * 4.9788005e-06f);
    _3282 = (_3272 * 2.1360002e-07f) + (((float)((uint)((uint)(_3252 & 255)))) * 1.9607843e-07f);
    _3288 = exp2(((_3276 * _3248.x) + _3270) * -1.442695f);
    _3289 = exp2(((_3279 * _3248.x) + _3270) * -1.442695f);
    _3290 = exp2(((_3282 * _3248.x) + _3270) * -1.442695f);
    _3309 = sqrt((_2329 * _2329) + (_2331 * _2331));
    _3311 = _cloudAltitude;
    _3317 = (_3311 - (max(((_3309 * _3309) + -400000.0f), 0.0f) * 1e-06f)) - _2409;
    _3325 = _cloudThickness;
    _3329 = (_3325 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3106 > 0.0f))) - (int)((int)(uint)((int)(_3106 < 0.0f)))))) * 0.5f))) + _3317;
    if (_2330 < _3317) {
      _3332 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3105, _3106, _3107));
      _3338 = select((abs(_3332) < 1e-08f), 1e+08f, ((_3329 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2329, _2330, _2331))) / _3332));
      _3344 = ((_3338 * _3105) + _2329);
      _3345 = _3329;
      _3346 = ((_3338 * _3107) + _2331);
    } else {
      _3344 = _2329;
      _3345 = _2330;
      _3346 = _2331;
    }
    _3357 = _cloudScatteringCoefficient;
    _3358 = _distanceScale;
    _3359 = _3357 / _3358;
    _3360 = _3358 * -1.442695f;
    _3366 = saturate(abs(_3106) * 4.0f);  // [sem: expr_sat]
    _3368 = (_3366 * _3366) * exp2((_3360 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3344 * 5e-05f) + 0.5f), ((_3345 - _3317) / _3325), ((_3346 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3359);
    _3375 = ((1.0f - _3368) * saturate(((_2330 - _3325) - _3317) * 0.1f)) + _3368;
    _3376 = _3375 * (((_3289 * 0.33951f) + (_3288 * 0.61312f)) + (_3290 * 0.04737f));
    _3377 = _3375 * (((_3289 * 0.91636f) + (_3288 * 0.0702f)) + (_3290 * 0.01345f));
    _3378 = _3375 * (((_3289 * 0.10958f) + (_3288 * 0.02062f)) + (_3290 * 0.8698f));
    _3394 = float(saturate(_2704));
    if (and((_1001 != 0), (!_1021))) {
      _3396 = (_1196 > 0.0f);
      if (_1000 > 0.0f) {
        _3407 = (half)(half(_997));
        _3408 = (half)(half(_998));
        _3409 = (half)(half(_999));
        _3410 = dot(float3(select(_3396, _1193, _2985), select(_3396, _1194, _2986), select(_3396, _1195, _2987)), float3(_3105, _3106, _3107));
      } else {
        _3407 = _3088;
        _3408 = _3089;
        _3409 = _3090;
        _3410 = _3394;
      }
    } else {
      _3407 = _3088;
      _3408 = _3089;
      _3409 = _3090;
      _3410 = _3394;
    }
    _3420 = float(half(saturate(_3410) * 0.31830987f)) * ((min(_2988, _3070) * 0.5f) * _3185);
  // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
  // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
  if (PURKINJE_EFFECT == 1.f) {
    float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
        float3(_3376, _3377, _3378), _sunDirection.y,
        (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
        DIRECT_LIGHT_MATRIX_FIX != 0.f);
    _3376 = _rndx_purkinje_light.x;
    _3377 = _rndx_purkinje_light.y;
    _3378 = _rndx_purkinje_light.z;
  }
  // RenoDX: <<< [Patch: PurkinjeDirectLight]
  // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
  // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
  _3422 = (_3420 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3376 : (((_3376 * 0.61312f) + (_3377 * 0.33951f)) + (_3378 * 0.04737f)))) * float(_3407);
  _3424 = (_3420 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3377 : (((_3376 * 0.0702f) + (_3377 * 0.91636f)) + (_3378 * 0.01345f)))) * float(_3408);
  _3426 = (_3420 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3378 : (((_3376 * 0.02062f) + (_3377 * 0.10958f)) + (_3378 * 0.8698f)))) * float(_3409);
  // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3428 = _exposure3.w;
    _3431 = dot(float3(_3422, _3424, _3426), float3(0.212671f, 0.71516f, 0.072169f));
    _3432 = min((max(0.0005f, _3428) * 4096.0f), _3431);
    _3436 = max(1e-09f, _3431);
    _3437 = (_3432 * _3422) / _3436;
    _3438 = (_3432 * _3424) / _3436;
    _3439 = (_3432 * _3426) / _3436;
    _3441 = _renderParams2.z;
    if (or((_103 == 33), (_103 == 53))) {
      bool __branch_chain_3448;
      if (_3093) {
        __branch_chain_3448 = true;
      } else {
        _3451 = _moonDirection.y;
        if (_3092 > _3451) {
          __branch_chain_3448 = true;
        } else {
          __branch_chain_3448 = false;
        }
      }
      if (__branch_chain_3448) {
        _3454 = _sunDirection.x;
        _3455 = _sunDirection.z;
        _3460 = _3454;
        _3461 = _3092;
        _3462 = _3455;
      } else {
        _3457 = _moonDirection.x;
        _3458 = _moonDirection.z;
        _3460 = _3457;
        _3461 = _3451;
        _3462 = _3458;
      }
      _3467 = rsqrt(dot(float3(_166, _167, _168), float3(_166, _167, _168)));  // [sem: invLength]
      _3468 = _3467 * _166;
      _3469 = _3467 * _167;
      _3470 = _3467 * _168;
      _3474 = _166 - (_126 * 0.04f);
      _3475 = _167 - (_127 * 0.04f);
      _3476 = _168 - (_128 * 0.04f);
      _3480 = (_2408 - _2416) + _3474;
      _3481 = (_2409 - _2417) + _3475;
      _3482 = (_2411 - _2418) + _3476;
      _3486 = mad(_2431, _3482, mad(_2427, _3481, (_3480 * _2423))) + _2435;
      _3490 = mad(_2432, _3482, mad(_2428, _3481, (_3480 * _2424))) + _2436;
      _3501 = or(or(or((!(_3486 <= _2453)), (!(_3486 >= _2452))), (!(_3490 <= _2453))), (!(_3490 >= _2452)));
      _3509 = (_2408 - _2466) + _3474;
      _3510 = (_2409 - _2467) + _3475;
      _3511 = (_2411 - _2468) + _3476;
      _3515 = mad(_2481, _3511, mad(_2477, _3510, (_3509 * _2473))) + _2485;
      _3519 = mad(_2482, _3511, mad(_2478, _3510, (_3509 * _2474))) + _2486;
      _3530 = or(or(or((!(_3515 <= _2453)), (!(_3515 >= _2452))), (!(_3519 <= _2453))), (!(_3519 >= _2452)));
      _3532 = select(and(_3530, _3501), 0.0f, 0.001f);
      _3533 = select(_3530, select(_3501, 0.0f, _3486), _3515);
      _3534 = select(_3530, select(_3501, 0.0f, _3490), _3519);
      _3535 = select(_3530, select(_3501, 0.0f, (mad(_2433, _3482, mad(_2429, _3481, (_3480 * _2425))) + _2437)), (mad(_2483, _3511, mad(_2479, _3510, (_3509 * _2475))) + _2487));
      _3536 = select(_3530, select(_3501, -1, 1), 0);
      [branch]
      if (!(_3536 == -1)) {
        _3539 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3542 = (_3533 * _3539) + -0.5f;
        _3543 = (_3534 * _2451) + -0.5f;
        _3546 = (int)(floor(_3542));
        _3547 = (int)(floor(_3543));
        _3550 = (uint)((uint)(_3546)) + (uint)(1);
        _3551 = (uint)((uint)(_3547)) + (uint)(1);
        if (!or(((uint)_3546 > (uint)((int)((uint)(_3539)))), ((uint)_3547 > (uint)((int)((uint)(_2451)))))) {
          _3566 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3546, _3547, _3536, 0)))).x);
          _3567 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3550, _3547, _3536, 0)))).x);
          _3568 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3546, _3551, _3536, 0)))).x);
          _3569 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3550, _3551, _3536, 0)))).x);
        } else {
          _3566 = 0.0f;
          _3567 = 0.0f;
          _3568 = 0.0f;
          _3569 = 0.0f;
        }
        _3570 = (int)(_3536) << 2;
        _3572 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3570) + (int)(111)))];
        _3573 = _3572.x;
        _3574 = _3572.y;
        _3575 = _3572.z;
        _3576 = _3572.w;
        _3578 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3570) + (int)(112)))];
        _3579 = _3578.x;
        _3580 = _3578.y;
        _3581 = _3578.z;
        _3582 = _3578.w;
        _3584 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3570) + (int)(113)))];
        _3585 = _3584.x;
        _3586 = _3584.y;
        _3587 = _3584.z;
        _3588 = _3584.w;
        _3590 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3570) + (int)(114)))];
        _3591 = _3590.x;
        _3592 = _3590.y;
        _3593 = _3590.z;
        _3594 = _3590.w;
        _3595 = _3573 * _3533;
        _3599 = _3574 * _3533;
        _3603 = _3575 * _3533;
        _3607 = _3576 * _3533;
        _3610 = mad(_3588, _3566, mad(_3582, _3534, _3607)) + _3594;
        _3611 = (mad(_3585, _3566, mad(_3579, _3534, _3595)) + _3591) / _3610;
        _3612 = (mad(_3586, _3566, mad(_3580, _3534, _3599)) + _3592) / _3610;
        _3613 = (mad(_3587, _3566, mad(_3581, _3534, _3603)) + _3593) / _3610;
        _3614 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3616 = _3533 + (_3614 * 4.0f);
        _3632 = mad(_3588, _3567, mad(_3582, _3534, (_3576 * _3616))) + _3594;
        _3636 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3638 = _3534 - (_3636 * 2.0f);
        _3650 = mad(_3588, _3568, mad(_3582, _3638, _3607)) + _3594;
        _3654 = ((mad(_3585, _3568, mad(_3579, _3638, _3595)) + _3591) / _3650) - _3611;
        _3655 = ((mad(_3586, _3568, mad(_3580, _3638, _3599)) + _3592) / _3650) - _3612;
        _3656 = ((mad(_3587, _3568, mad(_3581, _3638, _3603)) + _3593) / _3650) - _3613;
        _3657 = ((mad(_3585, _3567, mad(_3579, _3534, (_3573 * _3616))) + _3591) / _3632) - _3611;
        _3658 = ((mad(_3586, _3567, mad(_3580, _3534, (_3574 * _3616))) + _3592) / _3632) - _3612;
        _3659 = ((mad(_3587, _3567, mad(_3581, _3534, (_3575 * _3616))) + _3593) / _3632) - _3613;
        _3662 = (_3656 * _3658) - (_3655 * _3659);
        _3665 = (_3654 * _3659) - (_3656 * _3657);
        _3668 = (_3655 * _3657) - (_3654 * _3658);
        _3670 = rsqrt(dot(float3(_3662, _3665, _3668), float3(_3662, _3665, _3668)));  // [sem: invLength]
        _3674 = frac(_3542);
        _3679 = (saturate(dot(float3(_3468, _3469, _3470), float3((_3662 * _3670), (_3665 * _3670), (_3668 * _3670)))) * 0.002f) + _3535;
        _3692 = saturate(exp2((_3566 - _3679) * 1.442695e+06f));  // [sem: expr_sat]
        _3694 = saturate(exp2((_3568 - _3679) * 1.442695e+06f));  // [sem: expr_sat]
        _3700 = ((saturate(exp2((_3567 - _3679) * 1.442695e+06f)) - _3692) * _3674) + _3692;
        // [sem: expr_sat]
        _3707 = saturate((((_3694 - _3700) + ((saturate(exp2((_3569 - _3679) * 1.442695e+06f)) - _3694) * _3674)) * frac(_3543)) + _3700);
        _3708 = _3566;
        _3709 = _3567;
        _3710 = _3568;
        _3711 = _3569;
      } else {
        _3707 = 1.0f;  // [sem: expr_sat]
        _3708 = 0.0f;
        _3709 = 0.0f;
        _3710 = 0.0f;
        _3711 = 0.0f;
      }
      _3715 = mad(_2714, _3476, mad(_2710, _3475, (_2706 * _3474))) + _2718;
      _3719 = mad(_2715, _3476, mad(_2711, _3475, (_2707 * _3474))) + _2719;
      _3723 = mad(_2716, _3476, mad(_2712, _3475, (_2708 * _3474))) + _2720;
      if (!or(or((!(_3715 <= _2736)), (!(_3715 >= _2735))), (!(_3719 <= _2736)))) {
        _3734 = and((_3723 >= -1.0f), and((_3719 >= _2735), (_3723 <= 1.0f)));
        _3742 = select(_3734, 1e-05f, _3532);
        _3743 = select(_3734, _3715, _3533);
        _3744 = select(_3734, _3719, _3534);
        _3745 = select(_3734, _3723, _3535);
        _3746 = select(_3734, 1, _3536);
        _3747 = ((int)(uint)(_3734));
      } else {
        _3742 = _3532;
        _3743 = _3533;
        _3744 = _3534;
        _3745 = _3535;
        _3746 = _3536;
        _3747 = 0;
      }
      _3751 = mad(_2770, _3476, mad(_2766, _3475, (_2762 * _3474))) + _2774;
      _3755 = mad(_2771, _3476, mad(_2767, _3475, (_2763 * _3474))) + _2775;
      _3759 = mad(_2772, _3476, mad(_2768, _3475, (_2764 * _3474))) + _2776;
      if (!or(or((!(_3751 <= _2736)), (!(_3751 >= _2735))), (!(_3755 <= _2736)))) {
        _3770 = and((_3759 >= -1.0f), and((_3755 >= _2735), (_3759 <= 1.0f)));
        _3778 = select(_3770, 1e-05f, _3742);
        _3779 = select(_3770, _3751, _3743);
        _3780 = select(_3770, _3755, _3744);
        _3781 = select(_3770, _3759, _3745);
        _3782 = select(_3770, 0, _3746);
        _3783 = select(_3770, 1, _3747);
      } else {
        _3778 = _3742;
        _3779 = _3743;
        _3780 = _3744;
        _3781 = _3745;
        _3782 = _3746;
        _3783 = _3747;
      }
      [branch]
      if (!(_3783 == 0)) {
        _3786 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3793 = (int)(floor((_3779 * _3786) + -0.5f));
        _3794 = (int)(floor((_3780 * _2734) + -0.5f));
        _3797 = (uint)((uint)(_3793)) + (uint)(1);
        _3798 = (uint)((uint)(_3794)) + (uint)(1);
        if (!or(((uint)_3793 > (uint)((int)((uint)(_3786)))), ((uint)_3794 > (uint)((int)((uint)(_2734)))))) {
          _3813 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3793, _3794, _3782, 0)))).x);
          _3814 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3797, _3794, _3782, 0)))).x);
          _3815 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3793, _3798, _3782, 0)))).x);
          _3816 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3797, _3798, _3782, 0)))).x);
        } else {
          _3813 = _3708;
          _3814 = _3709;
          _3815 = _3710;
          _3816 = _3711;
        }
        bool __branch_chain_3812;
        if (_3093) {
          __branch_chain_3812 = true;
        } else {
          _3819 = _moonDirection.y;
          if (_3092 > _3819) {
            __branch_chain_3812 = true;
          } else {
            __branch_chain_3812 = false;
          }
        }
        if (__branch_chain_3812) {
          _3822 = _sunDirection.x;
          _3823 = _sunDirection.z;
          _3828 = _3822;
          _3829 = _3092;
          _3830 = _3823;
        } else {
          _3825 = _moonDirection.x;
          _3826 = _moonDirection.z;
          _3828 = _3825;
          _3829 = _3819;
          _3830 = _3826;
        }
        _3836 = (_3778 - (saturate(-0.0f - dot(float3(_3828, _3829, _3830), float3(_3468, _3469, _3470))) * 0.0001f)) + _3781;
        _3849 = min(((float)((bool)(_3813 > _3836))), min(min(((float)((bool)(_3814 > _3836))), ((float)((bool)(_3815 > _3836)))), ((float)((bool)(_3816 > _3836)))));
      } else {
        _3849 = _3707;
      }
      _3850 = _2993 + _3474;
      _3851 = _2994 + _3475;
      _3852 = _2995 + _3476;
      _3856 = mad(_3008, _3852, mad(_3004, _3851, (_3850 * _3000))) + _3012;
      _3860 = mad(_3009, _3852, mad(_3005, _3851, (_3850 * _3001))) + _3013;
      _3864 = mad(_3010, _3852, mad(_3006, _3851, (_3850 * _3002))) + _3014;
      if (saturate(_3856) == _3856) {
        if (and((_3864 >= 0.0001f), and((_3864 <= 1.0f), (saturate(_3860) == _3860)))) {
          _3879 = frac((_3856 * 1024.0f) + -0.5f);
          _3883 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3856, _3860));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3888 = _3864 + -0.005f;
          _3893 = select((_3883.w > _3888), 1.0f, 0.0f);
          _3895 = select((_3883.x > _3888), 1.0f, 0.0f);
          _3902 = ((select((_3883.z > _3888), 1.0f, 0.0f) - _3893) * _3879) + _3893;
          // [sem: expr_sat]
          _3908 = saturate((((((select((_3883.y > _3888), 1.0f, 0.0f) - _3895) * _3879) + _3895) - _3902) * frac((_3860 * 1024.0f) + -0.5f)) + _3902);
        } else {
          _3908 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3908 = 1.0f;  // [sem: expr_sat]
      }
      _3914 = __3__36__0__0__g_baseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3920 = ((float)((uint)((uint)(((uint)((uint)(_3914.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3923 = ((float)((uint)((uint)(_3914.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3927 = ((float)((uint)((uint)(((uint)((uint)(_3914.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3928 = _3920 * _3920;
      _3929 = _3923 * _3923;
      _3930 = _3927 * _3927;
      bool __defer_3907_3950 = false;
      if (_3093) {
        __defer_3907_3950 = true;
      } else {
        _3948 = _moonDirection.y;
        if (_3092 > _3948) {
          __defer_3907_3950 = true;
        } else {
          _3983 = _precomputedAmbient7.w;
          _3985 = _underwaterLightExtinction;
          if (!(_3985 == 0.0f)) {
            _3988 = _atmosphereSeaBaseline;
            _3990 = _underwaterExtinctionStartDepth;
            _3992 = _underwaterExtinctionEndDepth;
            _3998 = (-0.0f - saturate(((_3988 - _2409) - _3990) / (_3992 - _3990)));
          } else {
            _3998 = -0.0f;
          }
          _4000 = _underwatertExtinctionScale.x;
          _4004 = _exposure0.x;
          _4006 = _inverseExposureBoostMax;
          _4012 = _moonDirection.x;
          _4013 = _moonDirection.z;
          _4014 = _sunDirection.x;
          _4015 = _sunDirection.z;
          _4021 = ((exp2((((_3998 * _3985) * _4000) / min(_4006, max(1.0f, _4004))) * 1.442695f) * _3983) * (0.5f - (dot(float3(_4014, _3092, _4015), float3(_4012, _3948, _4013)) * 0.5f)));
        }
      }
      if (__defer_3907_3950) {
        _3952 = _precomputedAmbient7.y;
        _3954 = _underwaterLightExtinction;
        if (!(_3954 == 0.0f)) {
          _3957 = _atmosphereSeaBaseline;
          _3959 = _underwaterExtinctionStartDepth;
          _3961 = _underwaterExtinctionEndDepth;
          _3967 = (-0.0f - saturate(((_3957 - _2409) - _3959) / (_3961 - _3959)));
        } else {
          _3967 = -0.0f;
        }
        _3969 = _underwatertExtinctionScale.x;
        _3973 = _exposure0.x;
        _3975 = _inverseExposureBoostMax;
        _4021 = (exp2((((_3967 * _3954) * _3969) / min(_3975, max(1.0f, _3973))) * 1.442695f) * _3952);
      }
      _4022 = _2408 + _166;
      _4024 = (_3187 + _2409) + _167;
      _4025 = _2411 + _168;
      _4031 = sqrt(((_4025 * _4025) + (_4022 * _4022)) + (_4024 * _4024));
      _4036 = dot(float3((_4022 / _4031), (_4024 / _4031), (_4025 / _4031)), float3(_3460, _3461, _3462));
      _4039 = min(max(((_4031 - _3187) / _3201), 16.0f), _3203);
      _4046 = max(_4039, 0.0f);
      _4052 = (-0.0f - sqrt((_4046 + _3214) * _4046)) / (_4046 + _3187);
      if (_4036 > _4052) {
        _4075 = ((exp2(log2(saturate((_4036 - _4052) / (1.0f - _4052))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _4075 = ((exp2(log2(saturate((_4052 - _4036) / (_4052 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _4078 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4039 + -16.0f) / _3207)) * 0.5f) * 0.96875f) + 0.015625f), _4075), 0.0f);
      _4082 = (_3268 * _3267) * _4078.y;
      _4092 = exp2((_4082 + (_4078.x * _3276)) * -1.442695f);
      _4093 = exp2((_4082 + (_4078.x * _3279)) * -1.442695f);
      _4094 = exp2((_4082 + (_4078.x * _3282)) * -1.442695f);
      _4113 = sqrt((_168 * _168) + (_166 * _166));
      _4119 = (_3311 - (max(((_4113 * _4113) + -400000.0f), 0.0f) * 1e-06f)) - _2409;
      _4129 = _4119 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3461 > 0.0f))) - (int)((int)(uint)((int)(_3461 < 0.0f)))))) * 0.5f)) * _3325);
      if (_167 < _4119) {
        _4132 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3460, _3461, _3462));
        _4138 = select((abs(_4132) < 1e-08f), 1e+08f, ((_4129 - dot(float3(0.0f, 1.0f, 0.0f), float3(_166, _167, _168))) / _4132));
        _4144 = ((_4138 * _3460) + _166);
        _4145 = _4129;
        _4146 = ((_4138 * _3462) + _168);
      } else {
        _4144 = _166;
        _4145 = _167;
        _4146 = _168;
      }
      _4160 = saturate(abs(_3461) * 4.0f);  // [sem: expr_sat]
      _4162 = (_4160 * _4160) * exp2((_3360 * _3359) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4144 * 5e-05f) + 0.5f), ((_4145 - _4119) / _3325), ((_4146 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4169 = ((1.0f - _4162) * saturate(((_167 - _3325) - _4119) * 0.1f)) + _4162;
      _4170 = _4169 * (((_4093 * 0.33951f) + (_4092 * 0.61312f)) + (_4094 * 0.04737f));
      _4171 = _4169 * (((_4093 * 0.91636f) + (_4092 * 0.0702f)) + (_4094 * 0.01345f));
      _4172 = _4169 * (((_4093 * 0.10958f) + (_4092 * 0.02062f)) + (_4094 * 0.8698f));
      _4188 = ((max(0.0f, (0.3f - dot(float3(_126, _127, _128), float3(_3460, _3461, _3462)))) * 0.15734209f) * saturate(min(_3849, _3908))) * _4021;
      // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
      // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
      if (PURKINJE_EFFECT == 1.f) {
        float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
            float3(_4170, _4171, _4172), _sunDirection.y,
            (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
            DIRECT_LIGHT_MATRIX_FIX != 0.f);
        _4170 = _rndx_purkinje_light.x;
        _4171 = _rndx_purkinje_light.y;
        _4172 = _rndx_purkinje_light.z;
      }
      // RenoDX: <<< [Patch: PurkinjeDirectLight]
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
      _4199 = (((_4188 * (((_3928 * 0.61312f) + (_3929 * 0.33951f)) + (_3930 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4170 : (((_4170 * 0.61312f) + (_4171 * 0.33951f)) + (_4172 * 0.04737f)))) + _3437);
      _4200 = (((_4188 * (((_3928 * 0.0702f) + (_3929 * 0.91636f)) + (_3930 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4171 : (((_4170 * 0.0702f) + (_4171 * 0.91636f)) + (_4172 * 0.01345f)))) + _3438);
      _4201 = (((_4188 * (((_3928 * 0.02062f) + (_3929 * 0.10958f)) + (_3930 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4172 : (((_4170 * 0.02062f) + (_4171 * 0.10958f)) + (_4172 * 0.8698f)))) + _3439);
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _4199 = _3437;
      _4200 = _3438;
      _4201 = _3439;
    }
    _4202 = (_3441 * _2402) * _4199;
    _4203 = (_3441 * _2403) * _4200;
    _4204 = (_3441 * _2404) * _4201;
    _4208 = _4202 + _2313;
    _4209 = _4203 + _2314;
    _4210 = _4204 + _2315;
    _4221 = _2323;
    _4222 = (((max(_2313, _4202) - _4208) * _2325) + _4208);
    _4223 = (((max(_2314, _4203) - _4209) * _2325) + _4209);
    _4224 = (((max(_2315, _4204) - _4210) * _2325) + _4210);
  } else {
    _4221 = 1000.0f;
    _4222 = _2313;
    _4223 = _2314;
    _4224 = _2315;
  }
  if (!_1008) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)] = float4(_197, _198, _199, select((_4221 <= 0.0f), 1000.0f, _4221));
  }
  if (and((_4221 > 128.0f), (dot(float3(_4222, _4223, _4224), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f))) {
    _4235 = 1;
    while(true) {
      _4237 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4235) + (int)(20)))];
      _4238 = _4237.x;
      _4239 = _4237.y;
      _4240 = _4237.z;
      _4241 = _4237.w;
      _4255 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4256 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4257 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4265 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4235) + (int)(36)))];
      _4266 = _4265.x;
      _4267 = _4265.y;
      _4268 = _4265.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4272 = RenoDXSurfelVoxelJitter(float3(((_4255 + _2329) * _4241) + _4266, ((_4256 + _2330) * _4241) + _4267, ((_4257 + _2331) * _4241) + _4268), float2(_83, _84), _177, _frameNumber.x);
      _4275 = (int)(floor(_rndx_surfel_jitter_4272.x));
      _4276 = (int)(floor(_rndx_surfel_jitter_4272.y));
      _4277 = (int)(floor(_rndx_surfel_jitter_4272.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4275 >= (int)((int)(_4238 + -63.0f))), ((int)_4275 < (int)((int)(_4238 + 63.0f)))), and(((int)_4276 >= (int)((int)(_4239 + -31.0f))), ((int)_4276 < (int)((int)(_4239 + 31.0f))))), and(((int)_4277 >= (int)((int)(_4240 + -63.0f))), ((int)_4277 < (int)((int)(_4240 + 63.0f)))))) {
        _4290 = (int)(_4235) + (int)(1);
        if ((uint)_4290 < (uint)8) {
          _4235 = _4290;
          continue;
        } else {
          _4293 = -10000;
        }
      } else {
        _4293 = _4235;
      }
      break;
      break;
    }
    if (!((uint)_4293 > (uint)3)) {
      _4297 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4298 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4299 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4304 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4305 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4306 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4313 = 1.0f / ((float)((uint)((uint)(1) << (_4293 & 31))));
      _4317 = frac(((_4299 * _2331) + _4306) * _4313);
      // [sem: expr_sat]
      _4334 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4297 * _2329) + _4304) * _4313), (((_4298 * _2330) + _4305) * _4313), (((((float)((uint)((uint)((uint)(_4293)) * (uint)(66)))) + 1.0f) + ((select((_4317 < 0.0f), 1.0f, 0.0f) + _4317) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4334 = 1.0f;  // [sem: expr_sat]
    }
    _4336 = _renderParams.w;
    _4337 = _4336 * _4334;
    _4338 = (_1000 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4346 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4338, (-0.0f - _203), _1193), select(_4338, _204, _1194), select(_4338, (-0.0f - _205), _1195)), 4.0f);
    _4360 = ((_4337 * select(_4338, 0.03125f, _997)) * _4346.x);
    _4361 = ((_4337 * select(_4338, 0.03125f, _998)) * _4346.y);
    _4362 = ((_4337 * select(_4338, 0.03125f, _999)) * _4346.z);
  } else {
    _4360 = _4222;
    _4361 = _4223;
    _4362 = _4224;
  }
  _4364 = _renderParams2.y;
  _4369 = saturate(1.0f - saturate(_2316));  // [sem: expr_sat]
  _4370 = _renderParams2.w;
  _4373 = (_4369 - (_4370 * _4369)) + _4370;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4377 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_203, _204, _205), 4.0f);
  _4382 = _renderParams.w;
  _4383 = _4382 * _4373;
  _4384 = _4383 * _4377.x;
  _4385 = _4383 * _4377.y;
  _4386 = _4383 * _4377.z;
  _4388 = _exposure3.w;
  _4391 = dot(float3(_4384, _4385, _4386), float3(0.212671f, 0.71516f, 0.072169f));
  _4392 = min((max(0.01f, _4388) * 2048.0f), _4391);
  _4396 = max(1e-09f, _4391);
  // RenoDX: >>> [Patch: BounceLightFlashClamp] [Version: 2.05.00]
  // Description: Bounce Light Flash Clamp row: a single very bright bounce hit is limited in luminance to the cap
  // the sky term already has (max(0.01, exposure) x 2048) before the inverse-PDF weight, so one lucky ray does not
  // light a dark room for a frame. Off (Vanilla) performs no work.
  if (BOUNCE_FLASH_CLAMP == 1.f) {
    const float rndx_cap = max(0.01f, _4388) * 2048.0f;
    const float rndx_l = dot(float3(_4360, _4361, _4362), float3(0.212671f, 0.71516f, 0.072169f));
    const float rndx_k = min(1.0f, rndx_cap / max(1e-9f, rndx_l));
    _4360 *= rndx_k;
    _4361 *= rndx_k;
    _4362 *= rndx_k;
  }
  // RenoDX: <<< [Patch: BounceLightFlashClamp]
  _4406 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_80, _82, 0))).x) * 2.0f;
  _4407 = _4406 * (((_4392 * _4384) / _4396) + (_4364 * _4360));
  _4408 = _4406 * (((_4392 * _4385) / _4396) + (_4364 * _4361));
  _4409 = _4406 * (((_4392 * _4386) / _4396) + (_4364 * _4362));
  _4410 = _renderParams.y;
  if (!(_4410 == 0.0f)) {
    _4414 = saturate(dot(float3(_126, _127, _128), float3(_203, _204, _205)));  // [sem: expr_sat]
    _4419 = (_4414 * _4407);
    _4420 = (_4414 * _4408);
    _4421 = (_4414 * _4409);
  } else {
    _4419 = _4407;
    _4420 = _4408;
    _4421 = _4409;
  }
  _4423 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_80, _82)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4423 * _4419)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4423 * _4420)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_4423 * _4421)))))))), (half)(half(1.0f - _4373)));
}
