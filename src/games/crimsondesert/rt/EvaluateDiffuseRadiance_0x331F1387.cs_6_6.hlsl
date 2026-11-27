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

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t71, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthPrev : register(t72, space36);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t61, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

cbuffer __1__3__0__0__PipelineProperty : register(b0, space3) {
  float2 g_screenSpaceScale : packoffset(c000.x);
  float2 __padding : packoffset(c000.z);
};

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

[numthreads(16, 16, 1)]
[WaveSize(32)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int4 _55;
  int _56;
  int _57;
  int _58;
  int _59;
  int _65;
  int _69;
  uint _74;
  uint _75;
  float _76;
  float _77;
  float _81;
  float _82;
  int _86;
  float _92;
  float _94;
  float _98;
  float _101;
  uint2 _103;
  int _110;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _132;
  float _133;
  float _135;
  float _136;
  float _137;
  float _138;
  float _140;
  float _141;
  float _142;
  float _143;
  float _145;
  float _146;
  float _147;
  float _148;
  float _150;
  float _151;
  float _152;
  float _153;
  float _169;
  float _170;
  float _171;
  float _172;
  float _174;
  float _175;
  float _179;
  bool _196;
  int _249;
  int _307;
  int _328;
  int _386;
  int _394;
  int _457;
  int _458;
  int _459;
  int _460;
  int _487;
  int _550;
  int _551;
  int _552;
  int _553;
  int _559;
  int _560;
  int _561;
  int _562;
  int _563;
  int _566;
  int _567;
  int _568;
  int _569;
  int _572;
  int _573;
  int _574;
  int _575;
  int _576;
  int _583;
  int _604;
  int _610;
  int _611;
  int _612;
  int _613;
  int _614;
  float _673;
  float _674;
  float _675;
  float _676;
  float _677;
  float _678;
  float _679;
  int _680;
  float _919;
  float _920;
  float _921;
  float _922;
  float _939;
  float _940;
  float _941;
  float _962;
  float _963;
  float _964;
  float _986;
  float _987;
  float _988;
  float _995;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  int _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1007;
  float _1008;
  bool _1023;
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
  float _3971;
  float _4002;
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
  float _4422;
  float _4423;
  float _4424;
  int _4598;
  float _199;
  float _200;
  float _201;
  float _202;
  float _204;
  float _205;
  float _206;
  float _207;
  bool _208;
  float _209;
  float4 _215;
  float4 _221;
  float _229;
  float _230;
  float _231;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  int _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float _246;
  float _247;
  float4 _251;
  float _252;
  float _253;
  float _254;
  float _255;
  float _269;
  float _270;
  float _271;
  float4 _279;
  float _280;
  float _281;
  float _282;
  int _289;
  int _290;
  int _291;
  int _304;
  float _309;
  float _313;
  float _314;
  float _315;
  float _316;
  float _320;
  float _324;
  float _325;
  float _326;
  float4 _330;
  float _331;
  float _332;
  float _333;
  float _334;
  float _348;
  float _349;
  float _350;
  float4 _358;
  float _359;
  float _360;
  float _361;
  int _368;
  int _369;
  int _370;
  int _383;
  float4 _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _414;
  float _415;
  float _416;
  float4 _424;
  float _425;
  float _426;
  float _427;
  int _434;
  int _435;
  int _436;
  int _449;
  int _472;
  bool _476;
  int _477;
  int _478;
  int _479;
  int _480;
  float _482;
  float4 _489;
  float _490;
  float _491;
  float _492;
  float _493;
  float _507;
  float _508;
  float _509;
  float4 _517;
  float _518;
  float _519;
  float _520;
  int _527;
  int _528;
  int _529;
  int _542;
  int _578;
  int _584;
  int _585;
  int _586;
  int _598;
  int _605;
  int _615;
  uint _620;
  int _626;
  uint _633;
  float _635;
  float4 _637;
  float _638;
  float _639;
  float _640;
  float _666;
  float _667;
  float _668;
  int _682;
  int _685;
  int _687;
  int16_t _690;
  half _693;
  half _694;
  half _695;
  float _701;
  float _702;
  float _703;
  float _728;
  float _729;
  float _730;
  float _742;
  float _743;
  float _744;
  float _746;
  bool _748;
  float _752;
  float _768;
  float _769;
  float _770;
  float _804;
  float _805;
  float _806;
  bool _824;
  float _825;
  float _826;
  float _827;
  float _830;
  float _833;
  float _836;
  float _837;
  float _841;
  float _842;
  float _843;
  float _855;
  float _856;
  float _857;
  float _862;
  float _863;
  float _864;
  float _869;
  float _873;
  float _888;
  float _898;
  bool _902;
  float _912;
  float _913;
  float _914;
  float _915;
  int _916;
  float _925;
  float _944;
  float _945;
  float _946;
  float _947;
  float _949;
  float _952;
  float _953;
  float _957;
  float _978;
  float _990;
  bool _1010;
  float _1012;
  float _1019;
  float _1031;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1048;
  float _1049;
  float _1050;
  float _1051;
  float _1053;
  float _1054;
  float _1055;
  float _1056;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1078;
  float _1079;
  float _1093;
  uint2 _1103;
  float _1110;
  float _1122;
  float _1123;
  float _1124;
  float4 _1137;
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
  float _3973;
  float _3977;
  float _3979;
  float _3987;
  float _3989;
  float _3992;
  float _3994;
  float _3996;
  float _4004;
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
  float _4426;
  float _4439;
  float _4440;
  float _4441;
  half _4444;
  half _4445;
  half _4446;
  half _4447;
  float _4448;
  float _4449;
  float _4450;
  int _4454;
  uint _4465;
  uint _4473;
  uint _4481;
  uint _4489;
  uint _4497;
  uint _4505;
  uint _4513;
  uint _4521;
  uint _4529;
  uint _4537;
  uint _4545;
  uint _4553;
  uint _4561;
  uint _4569;
  uint _4577;
  uint _4585;
  float _4601;
  bool _4613;
  int __loop_jump_target = -1;
  int _39[4];
  _55 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 3))]);
  _56 = _55.x;
  _57 = _55.y;
  _58 = _55.z;
  _59 = _55.w;
  _39[0] = _56;
  _39[1] = _57;
  _39[2] = _58;
  _39[3] = _59;
  _65 = _39[(((uint)(SV_GroupID.x) >> 1) & 3)];
  _69 = select((((int)(SV_GroupID.x) & 1) == 0), _65, ((uint)((uint)(_65)) >> 16));
  _74 = (uint)((uint)(((int)((uint)((uint)(_69)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x);
  _75 = (uint)((uint)(((uint)((uint)(_69)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y);
  _76 = (float)((uint)((uint)(_74)));
  _77 = (float)((uint)((uint)(_75)));
  _81 = _bufferSizeAndInvSize.z;
  _82 = _bufferSizeAndInvSize.w;
  _86 = _frameNumber.x;
  _92 = _bufferSizeAndInvSize.x;
  _94 = g_screenSpaceScale.x;
  _98 = ((_81 * 4.0f) * (_76 + 0.5f)) + -1.0f;
  _101 = 1.0f - ((_82 * 4.0f) * (_77 + 0.5f));
  _103 = __3__36__0__0__g_normalDepth.Load(int3(_74, _75, 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _110 = ((uint)((uint)(_103.y)) >> 24) & 127;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _125 = min(1.0f, ((((float)((uint)((uint)(_103.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _126 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_103.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _127 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_103.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _129 = rsqrt(dot(float3(_125, _126, _127), float3(_125, _126, _127)));  // [sem: invLength]
  _130 = _129 * _125;
  _131 = _129 * _126;
  _132 = _129 * _127;
  _133 = max(1e-07f, (((float)((uint)((uint)(_103.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _135 = _invViewProjRelative[0].x;
  _136 = _invViewProjRelative[1].x;
  _137 = _invViewProjRelative[2].x;
  _138 = _invViewProjRelative[3].x;
  _140 = _invViewProjRelative[0].y;
  _141 = _invViewProjRelative[1].y;
  _142 = _invViewProjRelative[2].y;
  _143 = _invViewProjRelative[3].y;
  _145 = _invViewProjRelative[0].z;
  _146 = _invViewProjRelative[1].z;
  _147 = _invViewProjRelative[2].z;
  _148 = _invViewProjRelative[3].z;
  _150 = _invViewProjRelative[0].w;
  _151 = _invViewProjRelative[1].w;
  _152 = _invViewProjRelative[2].w;
  _153 = _invViewProjRelative[3].w;
  _169 = mad(_148, _133, mad(_143, _101, (_138 * _98))) + _153;
  _170 = (mad(_145, _133, mad(_140, _101, (_135 * _98))) + _150) / _169;
  _171 = (mad(_146, _133, mad(_141, _101, (_136 * _98))) + _151) / _169;
  _172 = (mad(_147, _133, mad(_142, _101, (_137 * _98))) + _152) / _169;
  _174 = _nearFarProj.x;
  _175 = _174 / _133;
  _179 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_86)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_110 > (uint)11) || !(or(((uint)_110 < (uint)21), (_110 == 107)))) {
    _196 = (_110 == 40);
  } else {
    _196 = true;
  }
  _199 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].x;
  _200 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].y;
  _201 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].z;
  _202 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].w;
  _204 = rsqrt(dot(float3(_199, _200, _201), float3(_199, _200, _201)));  // [sem: invLength]
  _205 = _204 * _199;
  _206 = _204 * _200;
  _207 = _204 * _201;
  _208 = (_202 < 0.0f);
  _209 = abs(_202);
  if (and((_209 > 0.0f), (_209 < 10000.0f))) {
    _215 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_74, _75, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _221 = __3__36__0__0__g_raytracingNormal.Load(int3(_74, _75, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _229 = (_221.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _230 = (_221.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _231 = (_221.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _233 = rsqrt(dot(float3(_229, _230, _231), float3(_229, _230, _231)));  // [sem: invLength]
    _234 = _229 * _233;
    _235 = _230 * _233;
    _236 = _231 * _233;
    _237 = select(_208, 0.0f, _234);
    _238 = select(_208, 0.0f, _235);
    _239 = select(_208, 0.0f, _236);
    _241 = (int)(uint)((int)(_215.w > 0.0f));  // [sem: _3__36__0__0__g_raytracingBaseColor_load_derived]
    _242 = _205 * _209;
    _243 = _206 * _209;
    _244 = _207 * _209;
    _245 = _242 + _170;
    _246 = _243 + _171;
    _247 = _244 + _172;
    _249 = 0;
    while(true) {
      _251 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_249) + (int)(20)))];
      _252 = _251.x;
      _253 = _251.y;
      _254 = _251.z;
      _255 = _251.w;
      _269 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _270 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _271 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _279 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_249) + (int)(36)))];
      _280 = _279.x;
      _281 = _279.y;
      _282 = _279.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_298 = RenoDXSurfelVoxelJitter(float3(((_269 + _245) * _255) + _280, ((_270 + _246) * _255) + _281, ((_271 + _247) * _255) + _282), float2(_76, _77), _179, _frameNumber.x);
      _289 = (int)(floor(_rndx_surfel_jitter_298.x));
      _290 = (int)(floor(_rndx_surfel_jitter_298.y));
      _291 = (int)(floor(_rndx_surfel_jitter_298.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_289 >= (int)((int)(_252 + -63.0f))), ((int)_289 < (int)((int)(_252 + 63.0f)))), and(((int)_290 >= (int)((int)(_253 + -31.0f))), ((int)_290 < (int)((int)(_253 + 31.0f))))), and(((int)_291 >= (int)((int)(_254 + -63.0f))), ((int)_291 < (int)((int)(_254 + 63.0f)))))) {
        _304 = (int)(_249) + (int)(1);
        if ((uint)_304 < (uint)8) {
          _249 = _304;
          continue;
        } else {
          _307 = -10000;
        }
      } else {
        _307 = _249;
      }
      break;
      break;
    }
    _309 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _313 = ((float)((int)((int)((uint)(1) << (_307 & 31))))) * _309;
    _314 = -0.0f - _205;
    _315 = -0.0f - _206;
    _316 = -0.0f - _207;
    _320 = min(_209, _313);
    _324 = (_320 * select(_208, _314, _234)) + _245;
    _325 = (_320 * select(_208, _315, _235)) + _246;
    _326 = (_320 * select(_208, _316, _236)) + _247;
    _328 = 0;
    while(true) {
      _330 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_328) + (int)(20)))];
      _331 = _330.x;
      _332 = _330.y;
      _333 = _330.z;
      _334 = _330.w;
      _348 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _349 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _350 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _358 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_328) + (int)(36)))];
      _359 = _358.x;
      _360 = _358.y;
      _361 = _358.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_377 = RenoDXSurfelVoxelJitter(float3(((_348 + _324) * _334) + _359, ((_349 + _325) * _334) + _360, ((_350 + _326) * _334) + _361), float2(_76, _77), _179, _frameNumber.x);
      _368 = (int)(floor(_rndx_surfel_jitter_377.x));
      _369 = (int)(floor(_rndx_surfel_jitter_377.y));
      _370 = (int)(floor(_rndx_surfel_jitter_377.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_368 >= (int)((int)(_331 + -63.0f))), ((int)_368 < (int)((int)(_331 + 63.0f)))), and(((int)_369 >= (int)((int)(_332 + -31.0f))), ((int)_369 < (int)((int)(_332 + 31.0f))))), and(((int)_370 >= (int)((int)(_333 + -63.0f))), ((int)_370 < (int)((int)(_333 + 63.0f)))))) {
        _383 = (int)(_328) + (int)(1);
        if ((uint)_383 < (uint)8) {
          _328 = _383;
          continue;
        } else {
          _386 = -10000;
        }
      } else {
        _386 = _328;
      }
      break;
      break;
    }
    if (and((_386 != -10000), ((int)_386 < (int)4))) {
      if ((int)_386 < (int)6) {
        _394 = 0;
        int __loop_exit_393 = -1;
        while(true) {
          _396 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_394) + (int)(20)))];
          _397 = _396.x;
          _398 = _396.y;
          _399 = _396.z;
          _400 = _396.w;
          _414 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _415 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _416 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _424 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_394) + (int)(36)))];
          _425 = _424.x;
          _426 = _424.y;
          _427 = _424.z;
          // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
          // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
          // before rounding to a grid cell. This preserves its depth along the lookup direction.
          float3 _rndx_surfel_jitter_443 = RenoDXSurfelVoxelJitterInPlane(float3(((_414 + _324) * _400) + _425, ((_415 + _325) * _400) + _426, ((_416 + _326) * _400) + _427), float2(_76, _77), _179, _frameNumber.x, float3(select(_208, _314, _234), select(_208, _315, _235), select(_208, _316, _236)));
          _434 = (int)(floor(_rndx_surfel_jitter_443.x));
          _435 = (int)(floor(_rndx_surfel_jitter_443.y));
          _436 = (int)(floor(_rndx_surfel_jitter_443.z));
          // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
          if (and(and(and(((int)_434 >= (int)((int)(_397 + -63.0f))), ((int)_434 < (int)((int)(_397 + 63.0f)))), and(((int)_435 >= (int)((int)(_398 + -31.0f))), ((int)_435 < (int)((int)(_398 + 31.0f))))), and(((int)_436 >= (int)((int)(_399 + -63.0f))), ((int)_436 < (int)((int)(_399 + 63.0f)))))) {
            __loop_exit_393 = 0;
            break;
          } else {
            _449 = (int)(_394) + (int)(1);
            if ((uint)_449 < (uint)8) {
              _394 = _449;
              continue;
            } else {
              _457 = -10000;
              _458 = -10000;
              _459 = -10000;
              _460 = -10000;
            }
          }
          __loop_exit_393 = 1;
          break;
          break;
        }
        if (__loop_exit_393 == 0) {
          _457 = (_434 & 127);
          _458 = (_435 & 63);
          _459 = (_436 & 127);
          _460 = _394;
        }
        if (!((uint)_460 > (uint)5)) {
          _472 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_457, _458, ((int)((uint)((uint)((int)((int)((uint)((uint)(_460)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_459)))), 0)))).x) & 4194303;
          _476 = and((_472 != 0), ((uint)((int)(_472) + (int)(4)) < (uint)3145729));
          _477 = select(_476, _457, -10000);
          _478 = select(_476, _458, -10000);
          _479 = select(_476, _459, -10000);
          _480 = select(_476, _460, -10000);
          _482 = (_309 * 0.5f) * ((float)((int)((int)((uint)(1) << (_460 & 31)))));
          _487 = 0;
          int __loop_exit_486 = -1;
          while(true) {
            _489 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_487) + (int)(20)))];
            _490 = _489.x;
            _491 = _489.y;
            _492 = _489.z;
            _493 = _489.w;
            _507 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _508 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _509 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _517 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_487) + (int)(36)))];
            _518 = _517.x;
            _519 = _517.y;
            _520 = _517.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_536 = RenoDXSurfelVoxelJitterInPlane(float3((((_324 - _482) + _507) * _493) + _518, (((_325 - _482) + _508) * _493) + _519, (((_326 - _482) + _509) * _493) + _520), float2(_76, _77), _179, _frameNumber.x, float3(select(_208, _314, _234), select(_208, _315, _235), select(_208, _316, _236)));
            _527 = (int)(floor(_rndx_surfel_jitter_536.x));
            _528 = (int)(floor(_rndx_surfel_jitter_536.y));
            _529 = (int)(floor(_rndx_surfel_jitter_536.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_527 >= (int)((int)(_490 + -63.0f))), ((int)_527 < (int)((int)(_490 + 63.0f)))), and(((int)_528 >= (int)((int)(_491 + -31.0f))), ((int)_528 < (int)((int)(_491 + 31.0f))))), and(((int)_529 >= (int)((int)(_492 + -63.0f))), ((int)_529 < (int)((int)(_492 + 63.0f)))))) {
              __loop_exit_486 = 0;
              break;
            } else {
              _542 = (int)(_487) + (int)(1);
              if ((uint)_542 < (uint)8) {
                _487 = _542;
                continue;
              } else {
                _550 = -10000;
                _551 = -10000;
                _552 = -10000;
                _553 = -10000;
              }
            }
            __loop_exit_486 = 1;
            break;
            break;
          }
          if (__loop_exit_486 == 0) {
            _550 = (_527 & 127);
            _551 = (_528 & 63);
            _552 = (_529 & 127);
            _553 = _487;
          }
          if (!((uint)_553 > (uint)5)) {
            if (_472 == 0) {
              _559 = 0;
              _560 = _480;
              _561 = _479;
              _562 = _478;
              _563 = _477;
              while(true) {
                _572 = 0;
                _573 = _560;
                _574 = _561;
                _575 = _562;
                _576 = _563;
                while(true) {
                  _583 = 0;
                  while(true) {
                    _584 = (int)(_583) + (int)(_550);
                    _585 = (int)(_572) + (int)(_551);
                    _586 = (int)(_559) + (int)(_552);
                    bool __branch_chain_582;
                    if (or(((uint)_585 > (uint)63), ((uint)((int)(_584) | (int)(_586)) > (uint)127))) {
                      _604 = 0;
                      __branch_chain_582 = true;
                    } else {
                      _598 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_584, _585, ((int)((uint)((uint)(_586)) + (uint)((uint)((int)((int)((uint)((uint)(_553)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                      if (!and((_598 != 0), ((uint)((int)(_598) + (int)(4)) < (uint)3145729))) {
                        _604 = _598;
                        __branch_chain_582 = true;
                      } else {
                        _610 = _584;
                        _611 = _585;
                        _612 = _586;
                        _613 = _553;
                        _614 = _598;
                        __branch_chain_582 = false;
                      }
                    }
                    if (__branch_chain_582) {
                      _605 = (int)(_583) + (int)(1);
                      if (and(((int)_605 < (int)2), (_604 == 0))) {
                        _583 = _605;
                        continue;
                      } else {
                        _610 = _576;
                        _611 = _575;
                        _612 = _574;
                        _613 = _573;
                        _614 = _604;
                      }
                    }
                    break;
                    break;
                  }
                  _615 = (int)(_572) + (int)(1);
                  if (and(((int)_615 < (int)2), (_614 == 0))) {
                    _572 = _615;
                    _573 = _613;
                    _574 = _612;
                    _575 = _611;
                    _576 = _610;
                    continue;
                  }
                  break;
                  break;
                }
                _578 = (int)(_559) + (int)(1);
                if (and(((int)_578 < (int)2), (_614 == 0))) {
                  _559 = _578;
                  _560 = _613;
                  _561 = _612;
                  _562 = _611;
                  _563 = _610;
                  continue;
                }
                _566 = _613;
                _567 = _612;
                _568 = _611;
                _569 = _610;
                break;
              }
            } else {
              _566 = _480;
              _567 = _479;
              _568 = _478;
              _569 = _477;
            }
            if ((uint)_566 < (uint)6) {
              _620 = (uint)((uint)(_566)) * (uint)(130);
              _626 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_569, _568, ((int)((uint)((uint)((int)(_620) | (int)(1))) + (uint)((uint)(_567)))), 0)))).x) & 4194303;
              if (and((_626 != 0), ((uint)((int)(_626) + (int)(4)) < (uint)3145729))) {
                _633 = (uint)(1) << (_566 & 31);
                _635 = ((float)((int)(_633))) * _309;
                _637 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_566)) + (uint)(20)))];
                _638 = _637.x;
                _639 = _637.y;
                _640 = _637.z;
                _666 = _viewPos.x;
                _667 = _viewPos.y;
                _668 = _viewPos.z;
                _673 = 0.0f;
                _674 = 0.0f;
                _675 = 0.0f;
                _676 = _237;
                _677 = _238;
                _678 = _239;
                _679 = 0.0f;
                _680 = 0;
                while(true) {
                  _682 = (int)((int)(_626) + (int)(-1)) + (int)(_680);
                  _685 = __3__37__0__0__g_surfelDataBuffer[_682]._baseColor;
                  _687 = __3__37__0__0__g_surfelDataBuffer[_682]._normal;
                  _690 = __3__37__0__0__g_surfelDataBuffer[_682]._radius;
                  if (!(_685 == 0)) {
                    _693 = __3__37__0__0__g_surfelDataBuffer[_682]._radiance.z;
                    _694 = __3__37__0__0__g_surfelDataBuffer[_682]._radiance.y;
                    _695 = __3__37__0__0__g_surfelDataBuffer[_682]._radiance.x;
                    _701 = (float)((uint)((uint)(_685 & 255)));
                    _702 = (float)((uint)((uint)(((uint)((uint)(_685)) >> 8) & 255)));
                    _703 = (float)((uint)((uint)(((uint)((uint)(_685)) >> 16) & 255)));
                    _728 = select(((_701 * 0.003921569f) < 0.04045f), (_701 * 0.000303527f), exp2(log2((_701 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _729 = select(((_702 * 0.003921569f) < 0.04045f), (_702 * 0.000303527f), exp2(log2((_702 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _730 = select(((_703 * 0.003921569f) < 0.04045f), (_703 * 0.000303527f), exp2(log2((_703 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _742 = (((float)((uint)((uint)(_687 & 255)))) * 0.007874016f) + -1.0f;
                    _743 = (((float)((uint)((uint)(((uint)((uint)(_687)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _744 = (((float)((uint)((uint)(((uint)((uint)(_687)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _746 = rsqrt(dot(float3(_742, _743, _744), float3(_742, _743, _744)));  // [sem: invLength]
                    _748 = ((_687 & 16777215) == 0);
                    _752 = (_635 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_690 & 255))));
                    _768 = (((((float)((uint)((uint)((uint)((uint)(_685)) >> 24)))) * 0.003937008f) + -0.5f) * _635) + ((((_638 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_569)) + (uint)(64)) - (uint)((uint)((int)(_638))))) & 127)))) * _635) - _666);
                    _769 = (((((float)((uint)((uint)((uint)((uint)(_687)) >> 24)))) * 0.003937008f) + -0.5f) * _635) + ((((_639 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_568)) + (uint)(32)) - (uint)((uint)((int)(_639))))) & 63)))) * _635) - _667);
                    _770 = (((((float)((uint16_t)((int16_t)((uint16_t)(_690) >> 8)))) * 0.003937008f) + -0.5f) * _635) + ((((_640 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_567)) + (uint)(64)) - (uint)((uint)((int)(_640))))) & 127)))) * _635) - _668);
                    if (!or(or(or((_695 < 0.0h), or((_728 > 1.1f), (_728 < 0.0f))), or((_694 < 0.0h), or((_729 > 1.1f), (_729 < 0.0f)))), or((_693 < 0.0h), or((_730 > 1.1f), (_730 < 0.0f))))) {
                      _804 = -0.0f - min(0.0f, (-0.0f - float(_695)));
                      _805 = -0.0f - min(0.0f, (-0.0f - float(_694)));
                      _806 = -0.0f - min(0.0f, (-0.0f - float(_693)));
                      _824 = (_221.w == 0.0f);  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
                      _825 = select(_824, _314, _676);
                      _826 = select(_824, _315, _677);
                      _827 = select(_824, _316, _678);
                      _830 = ((-0.0f - _170) - _242) + _768;
                      _833 = ((-0.0f - _171) - _243) + _769;
                      _836 = ((-0.0f - _172) - _244) + _770;
                      _837 = dot(float3(_830, _833, _836), float3(_825, _826, _827));
                      _841 = _830 - (_837 * _825);
                      _842 = _833 - (_837 * _826);
                      _843 = _836 - (_837 * _827);
                      _855 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                      _856 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                      _857 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                      _862 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                      _863 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                      _864 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                      _869 = 1.0f / ((float)((uint)((uint)(_633))));
                      _873 = frac(((_857 * _770) + _864) * _869);
                      _888 = _exposure3.w;
                      _898 = select(((int)_566 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_314, _315, _316), float3(select(_748, _314, (_746 * _742)), select(_748, _315, (_746 * _743)), select(_748, _316, (_746 * _744))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_841, _842, _843), float3(_841, _842, _843)) < ((_752 * _752) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_855 * _768) + _862) * _869), (((_856 * _769) + _863) * _869), (((((float)((uint)((uint)(_620)))) + 1.0f) + ((select((_873 < 0.0f), 1.0f, 0.0f) + _873) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_635 * 0.25f) * (saturate((dot(float3(_804, _805, _806), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _888) + 1.0f)))))));
                      _902 = or((!(_215.w > 0.0f)), ((_685 & 16777215) == 16777215));
                      _912 = ((select(_902, (((_729 * 0.33951f) + (_728 * 0.61312f)) + (_730 * 0.04737f)), _215.x) * _804) * _898) + _673;
                      _913 = ((select(_902, (((_729 * 0.91636f) + (_728 * 0.0702f)) + (_730 * 0.01345f)), _215.y) * _805) * _898) + _674;
                      _914 = ((select(_902, (((_729 * 0.10958f) + (_728 * 0.02062f)) + (_730 * 0.8698f)), _215.z) * _806) * _898) + _675;
                      _915 = _898 + _679;
                      _916 = (int)(_680) + (int)(1);
                      if ((uint)_916 < (uint)4) {
                        _673 = _912;
                        _674 = _913;
                        _675 = _914;
                        _676 = _825;
                        _677 = _826;
                        _678 = _827;
                        _679 = _915;
                        _680 = _916;
                        continue;
                      } else {
                        _919 = _912;
                        _920 = _913;
                        _921 = _914;
                        _922 = _915;
                      }
                    } else {
                      _919 = _673;
                      _920 = _674;
                      _921 = _675;
                      _922 = _679;
                    }
                  } else {
                    _919 = _673;
                    _920 = _674;
                    _921 = _675;
                    _922 = _679;
                  }
                  break;
                  break;
                }
                if (_922 > 0.0f) {
                  _925 = 1.0f / _922;
                  _939 = (-0.0f - min(0.0f, (-0.0f - (_919 * _925))));
                  _940 = (-0.0f - min(0.0f, (-0.0f - (_920 * _925))));
                  _941 = (-0.0f - min(0.0f, (-0.0f - (_921 * _925))));
                } else {
                  _939 = _919;
                  _940 = _920;
                  _941 = _921;
                }
              } else {
                _939 = 0.0f;
                _940 = 0.0f;
                _941 = 0.0f;
              }
            } else {
              _939 = 0.0f;
              _940 = 0.0f;
              _941 = 0.0f;
            }
          } else {
            _939 = 0.0f;
            _940 = 0.0f;
            _941 = 0.0f;
          }
        } else {
          _939 = 0.0f;
          _940 = 0.0f;
          _941 = 0.0f;
        }
        _944 = saturate((_209 * 2.0f) / _313);  // [sem: expr_sat]
        _945 = _944 * _939;
        _946 = _944 * _940;
        _947 = _944 * _941;
        _949 = _exposure3.w;
        _952 = dot(float3(_945, _946, _947), float3(0.212671f, 0.71516f, 0.072169f));
        _953 = min((max(0.0005f, _949) * 512.0f), _952);
        _957 = max(1e-09f, _952);
        _962 = ((_953 * _945) / _957);
        _963 = ((_953 * _946) / _957);
        _964 = ((_953 * _947) / _957);
      } else {
        _962 = 0.0f;
        _963 = 0.0f;
        _964 = 0.0f;
      }
      if (saturate(_221.w) == 0.0f) {
        _978 = (exp2((saturate(saturate(_215.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_209 * _209) * 0.1f) + 1.0f));
        _986 = ((_978 * _215.x) + _962);
        _987 = ((_978 * _215.y) + _963);
        _988 = ((_978 * _215.z) + _964);
      } else {
        _986 = _962;
        _987 = _963;
        _988 = _964;
      }
      _990 = _renderParams2.y;
      _995 = _237;
      _996 = _238;
      _997 = _239;
      _998 = _221.w;
      _999 = _215.x;
      _1000 = _215.y;
      _1001 = _215.z;
      _1002 = _215.w;
      _1003 = _241;
      _1004 = (_990 * _986);
      _1005 = (_990 * _987);
      _1006 = (_990 * _988);
      _1007 = 1.0f;
      _1008 = _209;
    } else {
      _995 = _237;
      _996 = _238;
      _997 = _239;
      _998 = _221.w;
      _999 = _215.x;
      _1000 = _215.y;
      _1001 = _215.z;
      _1002 = _215.w;
      _1003 = _241;
      _1004 = 0.0f;
      _1005 = 0.0f;
      _1006 = 0.0f;
      _1007 = 1.0f;
      _1008 = _209;
    }
  } else {
    _995 = 0.0f;
    _996 = 0.0f;
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
    _1002 = 0.0f;
    _1003 = 0;
    _1004 = 0.0f;
    _1005 = 0.0f;
    _1006 = 0.0f;
    _1007 = 0.0f;
    _1008 = 0.0f;
  }
  _1010 = (_1008 > 0.0f);
  _1012 = _lightingParams.z;
  if (and((_175 > (_1012 * 0.875f)), (!_1010))) {
    _1019 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1023 = (_175 < (_1019 * 11585.126f));
  } else {
    _1023 = false;
  }
  _1031 = _diffViewPosAccurate.x;
  _1032 = _diffViewPosAccurate.y;
  _1033 = _diffViewPosAccurate.z;
  _1034 = ((_1008 * _205) + _170) + _1031;
  _1035 = ((_1008 * _206) + _171) + _1032;
  _1036 = ((_1008 * _207) + _172) + _1033;
  _1038 = _viewProjRelativePrev[0].x;
  _1039 = _viewProjRelativePrev[1].x;
  _1040 = _viewProjRelativePrev[2].x;
  _1041 = _viewProjRelativePrev[3].x;
  _1043 = _viewProjRelativePrev[0].y;
  _1044 = _viewProjRelativePrev[1].y;
  _1045 = _viewProjRelativePrev[2].y;
  _1046 = _viewProjRelativePrev[3].y;
  _1048 = _viewProjRelativePrev[0].z;
  _1049 = _viewProjRelativePrev[1].z;
  _1050 = _viewProjRelativePrev[2].z;
  _1051 = _viewProjRelativePrev[3].z;
  _1053 = _viewProjRelativePrev[0].w;
  _1054 = _viewProjRelativePrev[1].w;
  _1055 = _viewProjRelativePrev[2].w;
  _1056 = _viewProjRelativePrev[3].w;
  _1072 = mad(_1051, _1036, mad(_1046, _1035, (_1041 * _1034))) + _1056;
  _1073 = (mad(_1048, _1036, mad(_1043, _1035, (_1038 * _1034))) + _1053) / _1072;
  _1074 = (mad(_1049, _1036, mad(_1044, _1035, (_1039 * _1034))) + _1054) / _1072;
  _1075 = (mad(_1050, _1036, mad(_1045, _1035, (_1040 * _1034))) + _1055) / _1072;
  _1078 = (_1073 * 0.5f) + 0.5f;
  _1079 = 0.5f - (_1074 * 0.5f);
  bool __defer_1022_1092 = false;
  if (_208) {
    if (_1010) {
      __defer_1022_1092 = true;
    } else {
      _1196 = _1008;
      _1197 = _995;
      _1198 = _996;
      _1199 = _997;
      _1200 = _998;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0;
    }
  } else {
    if (and(_1010, and((_1075 > 0.0f), and(and((_1078 >= 0.0f), (_1078 <= 1.0f)), and((_1079 >= 0.0f), (_1079 <= 1.0f)))))) {
      __defer_1022_1092 = true;
    } else {
      _1196 = _1008;
      _1197 = _995;
      _1198 = _996;
      _1199 = _997;
      _1200 = _998;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0;
    }
  }
  if (__defer_1022_1092) {
    _1093 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_normalDepthPrev_load]
    _1103 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1073 * 0.25f) + 0.25f) * _92)), ((int)((0.25f - (_1074 * 0.25f)) * _1093)), 0));
    _1110 = _174 / max(1e-07f, (((float)((uint)((uint)(_1103.y & 16777215)))) * 5.960465e-08f));
    if (and((_1075 > 0.0f), and(and((_1078 >= 0.0f), (_1078 <= 1.0f)), and((_1079 >= 0.0f), (_1079 <= 1.0f))))) {
      _1122 = _viewDir.x;
      _1123 = _viewDir.y;
      _1124 = _viewDir.z;
      if (and(((_1110 - dot(float3(_1122, _1123, _1124), float3(_1031, _1032, _1033))) > 0.0f), (abs(_1110 - _1072) < max(0.5f, (_1072 * 0.05f))))) {
        _1137 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1078, _1079), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1137.w >= 0.0f))) {
          _1162 = min(1.0f, ((((float)((uint)((uint)(_1103.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1103.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1164 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1103.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1166 = rsqrt(dot(float3(_1162, _1163, _1164), float3(_1162, _1163, _1164)));  // [sem: invLength]
          _1167 = _1166 * _1162;
          _1168 = _1166 * _1163;
          _1169 = _1166 * _1164;
          _1175 = select((dot(float3((-0.0f - _205), (-0.0f - _206), (-0.0f - _207)), float3(_1167, _1168, _1169)) > 0.2f), 1.0f, 0.0f);
          _1177 = saturate(_175 * 0.01f);  // [sem: expr_sat]
          _1182 = _renderParams2.x;
          if (_208) {
            _1185 = _1167;
            _1186 = _1168;
            _1187 = _1169;
            _1188 = 0.8f;
          } else {
            _1185 = _995;
            _1186 = _996;
            _1187 = _997;
            _1188 = _998;
          }
          _1189 = _1182 * _1182;
          _1190 = ((_1175 - (_1175 * _1177)) + _1177) * _1189;
          _1196 = ((_1008 * 0.9999f) * _1182);
          _1197 = _1185;
          _1198 = _1186;
          _1199 = _1187;
          _1200 = _1188;
          _1201 = (_1190 * min(10000.0f, _1137.x));
          _1202 = (_1190 * min(10000.0f, _1137.y));
          _1203 = (_1190 * min(10000.0f, _1137.z));
          _1204 = _1189;
          _1205 = 1;
        } else {
          _1196 = _1008;
          _1197 = _995;
          _1198 = _996;
          _1199 = _997;
          _1200 = _998;
          _1201 = 0.0f;
          _1202 = 0.0f;
          _1203 = 0.0f;
          _1204 = 0.0f;
          _1205 = 0;
        }
      } else {
        _1196 = _1008;
        _1197 = _995;
        _1198 = _996;
        _1199 = _997;
        _1200 = _998;
        _1201 = 0.0f;
        _1202 = 0.0f;
        _1203 = 0.0f;
        _1204 = 0.0f;
        _1205 = 0;
      }
    } else {
      _1196 = _1008;
      _1197 = _995;
      _1198 = _996;
      _1199 = _997;
      _1200 = _998;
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
    float3 _rndx_surfel_jitter_1258 = RenoDXSurfelVoxelJitter(float3(((_1227 + _170) * _1213) + _1238, ((_1228 + _171) * _1213) + _1239, ((_1229 + _172) * _1213) + _1240), float2(_76, _77), _179, _frameNumber.x);
    _1247 = (int)(floor(_rndx_surfel_jitter_1258.x));
    _1248 = (int)(floor(_rndx_surfel_jitter_1258.y));
    _1249 = (int)(floor(_rndx_surfel_jitter_1258.z));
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
  _1282 = select(_196, (((frac(frac(dot(float2(((_179 * 32.665f) + _76), ((_179 * 11.815f) + _77)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1276) * _1278), 0.0f);
  if (_1023) {
    _1284 = _1012 * 1.3434899f;
    _1285 = -0.0f - _1284;
    if (and(and((_172 > _1285), (_172 < _1284)), and(and((_170 > _1285), (_170 < _1284)), and((_171 > _1285), (_171 < _1284))))) {
      _1298 = 1.0f / _205;
      _1299 = 1.0f / _206;
      _1300 = 1.0f / _207;
      _1304 = _1298 * (_1285 - _170);
      _1305 = _1299 * (_1285 - _171);
      _1306 = _1300 * (_1285 - _172);
      _1310 = _1298 * (_1284 - _170);
      _1311 = _1299 * (_1284 - _171);
      _1312 = _1300 * (_1284 - _172);
      _1322 = min(min(max(_1304, _1310), max(_1305, _1311)), max(_1306, _1312));
      if (and((_1322 > 0.0f), and((_1322 >= 0.0f), (max(max(min(_1304, _1310), min(_1305, _1311)), min(_1306, _1312)) <= _1322)))) {
        _1336 = _1322;
        _1337 = ((_1322 * _205) + _170);
        _1338 = ((_1322 * _206) + _171);
        _1339 = ((_1322 * _207) + _172);
      } else {
        _1336 = 0.0f;
        _1337 = _170;
        _1338 = _171;
        _1339 = _172;
      }
    } else {
      _1336 = 0.0f;
      _1337 = _170;
      _1338 = _171;
      _1339 = _172;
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
      float3 _rndx_surfel_jitter_1396 = RenoDXSurfelVoxelJitter(float3(((_1365 + _1337) * _1351) + _1376, ((_1366 + _1338) * _1351) + _1377, ((_1367 + _1339) * _1351) + _1378), float2(_76, _77), _179, _frameNumber.x);
      _1385 = (int)(floor(_rndx_surfel_jitter_1396.x));
      _1386 = (int)(floor(_rndx_surfel_jitter_1396.y));
      _1387 = (int)(floor(_rndx_surfel_jitter_1396.z));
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
      _1413 = _1337 + (_1282 * _205);
      _1414 = _1338 + (_1282 * _206);
      _1415 = _1339 + (_1282 * _207);
      _1419 = (_205 == 0.0f);
      _1420 = (_206 == 0.0f);
      _1421 = (_207 == 0.0f);
      _1422 = select(_1419, 0.0f, (1.0f / _205));
      _1423 = select(_1420, 0.0f, (1.0f / _206));
      _1424 = select(_1421, 0.0f, (1.0f / _207));
      _1425 = (_205 > 0.0f);
      _1426 = (_206 > 0.0f);
      _1427 = (_207 > 0.0f);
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
                _1675 = (_1670 * _205) + _1443;
                _1676 = (_1670 * _206) + _1442;
                _1677 = (_1670 * _207) + _1441;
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
        _1703 = _1693 - (_1699 * _205);
        _1704 = _1692 - (_1699 * _206);
        _1705 = _1691 - (_1699 * _207);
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
            float3 _rndx_surfel_jitter_1763 = RenoDXSurfelVoxelJitterInPlane(float3(((_1732 + _1703) * _1718) + _1743, ((_1733 + _1704) * _1718) + _1744, ((_1734 + _1705) * _1718) + _1745), float2(_76, _77), _179, _frameNumber.x, float3(_205, _206, _207));
            _1752 = (int)(floor(_rndx_surfel_jitter_1763.x));
            _1753 = (int)(floor(_rndx_surfel_jitter_1763.y));
            _1754 = (int)(floor(_rndx_surfel_jitter_1763.z));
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
              float3 _rndx_surfel_jitter_1855 = RenoDXSurfelVoxelJitterInPlane(float3((((_1703 - _1799) + _1824) * _1810) + _1835, (((_1704 - _1799) + _1825) * _1810) + _1836, (((_1705 - _1799) + _1826) * _1810) + _1837), float2(_76, _77), _179, _frameNumber.x, float3(_205, _206, _207));
              _1844 = (int)(floor(_rndx_surfel_jitter_1855.x));
              _1845 = (int)(floor(_rndx_surfel_jitter_1855.y));
              _1846 = (int)(floor(_rndx_surfel_jitter_1855.z));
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
                        _2106 = -0.0f - _207;
                        _2109 = -0.0f - _206;
                        _2112 = -0.0f - _205;
                        _2121 = -0.0f - min(0.0f, (-0.0f - float(_2009)));
                        _2122 = -0.0f - min(0.0f, (-0.0f - float(_2008)));
                        _2123 = -0.0f - min(0.0f, (-0.0f - float(_2007)));
                        _2143 = ((-0.0f - _1337) - (_1690 * _205)) + _2082;
                        _2146 = ((-0.0f - _1338) - (_1690 * _206)) + _2083;
                        _2149 = ((-0.0f - _1339) - (_1690 * _207)) + _2084;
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
    _2276 = _1008;
    _2277 = _1004;
    _2278 = _1005;
    _2279 = _1006;
    _2280 = _1007;
  }
  _2283 = saturate(5.0000005f - (_175 * 0.019531252f));  // [sem: expr_sat]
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
  _2333 = (_2327 * _205) + _170;
  _2334 = (_2327 * _206) + _171;
  _2335 = (_2327 * _207) + _172;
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
      _2669 = (saturate(dot(float3(_205, _206, _207), float3(_2661, _2662, _2663))) * 0.002f) + _2513;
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
      _2976 = (_2811 - (saturate(-0.0f - dot(float3(_2968, _2969, _2970), float3(_205, _206, _207))) * 0.0001f)) + _2814;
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
    if (and((_1003 != 0), (!_1023))) {
      _3400 = (_1200 > 0.0f);
      if (_1002 > 0.0f) {
        _3411 = (half)(half(_999));
        _3412 = (half)(half(_1000));
        _3413 = (half)(half(_1001));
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
    if (or((_110 == 33), (_110 == 53))) {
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
      _3471 = rsqrt(dot(float3(_170, _171, _172), float3(_170, _171, _172)));  // [sem: invLength]
      _3472 = _3471 * _170;
      _3473 = _3471 * _171;
      _3474 = _3471 * _172;
      _3478 = _170 - (_130 * 0.04f);
      _3479 = _171 - (_131 * 0.04f);
      _3480 = _172 - (_132 * 0.04f);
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
      // [sem: _3__36__0__0__g_baseColor_load]
      _3918 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_74)) << 1)) | (int)(_86 & 1)), ((int)((int)((uint)((uint)(_75)) << 1)) | (int)(((uint)((uint)(_86)) >> 1) & 1)), 0));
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
            _4002 = (-0.0f - saturate(((_3992 - _2413) - _3994) / (_3996 - _3994)));
          } else {
            _4002 = -0.0f;
          }
          _4004 = _underwatertExtinctionScale.x;
          _4008 = _exposure0.x;
          _4010 = _inverseExposureBoostMax;
          _4016 = _moonDirection.x;
          _4017 = _moonDirection.z;
          _4018 = _sunDirection.x;
          _4019 = _sunDirection.z;
          _4025 = ((exp2((((_4002 * _3989) * _4004) / min(_4010, max(1.0f, _4008))) * 1.442695f) * _3987) * (0.5f - (dot(float3(_4018, _3096, _4019), float3(_4016, _3952, _4017)) * 0.5f)));
        }
      }
      if (__defer_3911_3954) {
        _3956 = _precomputedAmbient7.y;
        _3958 = _underwaterLightExtinction;
        if (!(_3958 == 0.0f)) {
          _3961 = _atmosphereSeaBaseline;
          _3963 = _underwaterExtinctionStartDepth;
          _3965 = _underwaterExtinctionEndDepth;
          _3971 = (-0.0f - saturate(((_3961 - _2413) - _3963) / (_3965 - _3963)));
        } else {
          _3971 = -0.0f;
        }
        _3973 = _underwatertExtinctionScale.x;
        _3977 = _exposure0.x;
        _3979 = _inverseExposureBoostMax;
        _4025 = (exp2((((_3971 * _3958) * _3973) / min(_3979, max(1.0f, _3977))) * 1.442695f) * _3956);
      }
      _4026 = _2412 + _170;
      _4028 = (_3191 + _2413) + _171;
      _4029 = _2415 + _172;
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
      _4117 = sqrt((_172 * _172) + (_170 * _170));
      _4123 = (_3315 - (max(((_4117 * _4117) + -400000.0f), 0.0f) * 1e-06f)) - _2413;
      _4133 = _4123 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3465 > 0.0f))) - (int)((int)(uint)((int)(_3465 < 0.0f)))))) * 0.5f)) * _3329);
      if (_171 < _4123) {
        _4136 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3464, _3465, _3466));
        _4142 = select((abs(_4136) < 1e-08f), 1e+08f, ((_4133 - dot(float3(0.0f, 1.0f, 0.0f), float3(_170, _171, _172))) / _4136));
        _4148 = ((_4142 * _3464) + _170);
        _4149 = _4133;
        _4150 = ((_4142 * _3466) + _172);
      } else {
        _4148 = _170;
        _4149 = _171;
        _4150 = _172;
      }
      _4164 = saturate(abs(_3465) * 4.0f);  // [sem: expr_sat]
      _4166 = (_4164 * _4164) * exp2((_3364 * _3363) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4148 * 5e-05f) + 0.5f), ((_4149 - _4123) / _3329), ((_4150 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4173 = ((1.0f - _4166) * saturate(((_171 - _3329) - _4123) * 0.1f)) + _4166;
      _4174 = _4173 * (((_4097 * 0.33951f) + (_4096 * 0.61312f)) + (_4098 * 0.04737f));
      _4175 = _4173 * (((_4097 * 0.91636f) + (_4096 * 0.0702f)) + (_4098 * 0.01345f));
      _4176 = _4173 * (((_4097 * 0.10958f) + (_4096 * 0.02062f)) + (_4098 * 0.8698f));
      _4192 = ((max(0.0f, (0.3f - dot(float3(_130, _131, _132), float3(_3464, _3465, _3466)))) * 0.15734209f) * saturate(min(_3853, _3912))) * _4025;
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
  if (!_1010) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)] = float4(_199, _200, _201, select((_4225 <= 0.0f), 1000.0f, _4225));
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
      float3 _rndx_surfel_jitter_4272 = RenoDXSurfelVoxelJitter(float3(((_4259 + _2333) * _4245) + _4270, ((_4260 + _2334) * _4245) + _4271, ((_4261 + _2335) * _4245) + _4272), float2(_76, _77), _179, _frameNumber.x);
      _4279 = (int)(floor(_rndx_surfel_jitter_4272.x));
      _4280 = (int)(floor(_rndx_surfel_jitter_4272.y));
      _4281 = (int)(floor(_rndx_surfel_jitter_4272.z));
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
    _4342 = (_1002 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4350 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4342, (-0.0f - _205), _1197), select(_4342, _206, _1198), select(_4342, (-0.0f - _207), _1199)), 4.0f);
    _4364 = ((_4341 * select(_4342, 0.03125f, _999)) * _4350.x);
    _4365 = ((_4341 * select(_4342, 0.03125f, _1000)) * _4350.y);
    _4366 = ((_4341 * select(_4342, 0.03125f, _1001)) * _4350.z);
  } else {
    _4364 = _4226;
    _4365 = _4227;
    _4366 = _4228;
  }
  _4368 = _renderParams2.y;
  _4373 = saturate(1.0f - saturate(_2320));  // [sem: expr_sat]
  _4374 = _renderParams2.w;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4380 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_205, _206, _207), 4.0f);
  _4385 = _renderParams.w;
  _4386 = _4385 * ((_4374 + _4373) - (_4374 * _4373));
  _4387 = _4386 * _4380.x;
  _4388 = _4386 * _4380.y;
  _4389 = _4386 * _4380.z;
  _4391 = _exposure3.w;
  _4394 = dot(float3(_4387, _4388, _4389), float3(0.212671f, 0.71516f, 0.072169f));
  _4395 = min((max(0.01f, _4391) * 2048.0f), _4394);
  _4399 = max(1e-09f, _4394);
  // RenoDX: >>> [Patch: BounceLightFlashClamp] [Version: 2.05.00]
  // Description: Bounce Light Flash Clamp row: a single very bright bounce hit is limited in luminance to the cap
  // the sky term already has (max(0.01, exposure) x 2048) before the inverse-PDF weight, so one lucky ray does not
  // light a dark room for a frame. Off (Vanilla) performs no work.
  if (BOUNCE_FLASH_CLAMP == 1.f) {
    const float rndx_cap = max(0.01f, _4391) * 2048.0f;
    const float rndx_l = dot(float3(_4364, _4365, _4366), float3(0.212671f, 0.71516f, 0.072169f));
    const float rndx_k = min(1.0f, rndx_cap / max(1e-9f, rndx_l));
    _4364 *= rndx_k;
    _4365 *= rndx_k;
    _4366 *= rndx_k;
  }
  // RenoDX: <<< [Patch: BounceLightFlashClamp]
  _4409 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_74, _75, 0))).x) * 2.0f;
  _4410 = _4409 * (((_4395 * _4387) / _4399) + (_4368 * _4364));
  _4411 = _4409 * (((_4395 * _4388) / _4399) + (_4368 * _4365));
  _4412 = _4409 * (((_4395 * _4389) / _4399) + (_4368 * _4366));
  _4413 = _renderParams.y;
  if (!(_4413 == 0.0f)) {
    _4417 = saturate(dot(float3(_130, _131, _132), float3(_205, _206, _207)));  // [sem: expr_sat]
    _4422 = (_4417 * _4410);
    _4423 = (_4417 * _4411);
    _4424 = (_4417 * _4412);
  } else {
    _4422 = _4410;
    _4423 = _4411;
    _4424 = _4412;
  }
  _4426 = _exposure4.x;
  _4439 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_4426 * _4422))));
  _4440 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_4426 * _4423))));
  _4441 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_4426 * _4424))));
  _4444 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].x;
  _4445 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].y;
  _4446 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].z;
  _4447 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].w;
  _4448 = float(_4444);
  _4449 = float(_4445);
  _4450 = float(_4446);
  _4454 = _frameNumber.x;
  _4465 = (uint)((uint)((((int)((uint)((uint)((uint)(_4454)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4454)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_4454)) >> 5) + (int)(-939442524)))) + (uint)((uint)(((_94 * _92) * _77) + _76));
  _4473 = (uint)((uint)((((int)((uint)((uint)((uint)(_4465)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4465)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_4465)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4454));
  _4481 = (uint)((uint)((((int)((uint)((uint)((uint)(_4473)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4473)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_4473)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4465));
  _4489 = (uint)((uint)((((int)((uint)((uint)((uint)(_4481)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4481)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_4481)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4473));
  _4497 = (uint)((uint)((((int)((uint)((uint)((uint)(_4489)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4489)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_4489)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4481));
  _4505 = (uint)((uint)((((int)((uint)((uint)((uint)(_4497)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4497)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_4497)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4489));
  _4513 = (uint)((uint)((((int)((uint)((uint)((uint)(_4505)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4505)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_4505)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4497));
  _4521 = (uint)((uint)((((int)((uint)((uint)((uint)(_4513)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4513)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_4513)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4505));
  _4529 = (uint)((uint)((((int)((uint)((uint)((uint)(_4521)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4521)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_4521)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4513));
  _4537 = (uint)((uint)((((int)((uint)((uint)((uint)(_4529)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4529)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_4529)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4521));
  _4545 = (uint)((uint)((((int)((uint)((uint)((uint)(_4537)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4537)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_4537)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4529));
  _4553 = (uint)((uint)((((int)((uint)((uint)((uint)(_4545)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4545)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_4545)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4537));
  _4561 = (uint)((uint)((((int)((uint)((uint)((uint)(_4553)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4553)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_4553)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4545));
  _4569 = (uint)((uint)((((int)((uint)((uint)((uint)(_4561)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4561)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_4561)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4553));
  _4577 = (uint)((uint)((((int)((uint)((uint)((uint)(_4569)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4569)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_4569)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4561));
  _4585 = (uint)((uint)((((int)((uint)((uint)((uint)(_4577)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_4577)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_4577)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_4569));
  if ((_4577 & 16777215) == 0) {
    _4598 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_4585)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_4585)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_4585)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_4577))));
  } else {
    _4598 = _4577;
  }
  _4601 = dot(float3(_4439, _4440, _4441), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0625f;
  _4613 = and(and((abs(float(_4447)) < (_4225 * 1.2f)), (!(_4447 < 0.0h))), (((((float)((uint)((uint)(((int)((uint)((uint)(_4598)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * (_4601 + dot(float3(_4448, _4449, _4450), float3(0.212671f, 0.71516f, 0.072169f)))) >= _4601));
  __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)] = float4((half)(half(select(_4613, _4448, _4439))), (half)(half(select(_4613, _4449, _4440))), (half)(half(select(_4613, _4450, _4441))), (half)(select((_4447 < 0.0h), 10.0f, 0.0f)));
}
