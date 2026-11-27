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
  int _106;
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
  float _183;
  bool _200;
  int _253;
  int _311;
  int _332;
  int _390;
  int _398;
  int _461;
  int _462;
  int _463;
  int _464;
  int _491;
  int _554;
  int _555;
  int _556;
  int _557;
  int _563;
  int _564;
  int _565;
  int _566;
  int _567;
  int _570;
  int _571;
  int _572;
  int _573;
  int _576;
  int _577;
  int _578;
  int _579;
  int _580;
  int _587;
  int _608;
  int _614;
  int _615;
  int _616;
  int _617;
  int _618;
  float _677;
  float _678;
  float _679;
  float _680;
  float _681;
  float _682;
  float _683;
  int _684;
  float _923;
  float _924;
  float _925;
  float _926;
  float _943;
  float _944;
  float _945;
  float _966;
  float _967;
  float _968;
  float _990;
  float _991;
  float _992;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  int _1007;
  float _1008;
  float _1009;
  float _1010;
  float _1011;
  float _1012;
  bool _1027;
  float _1189;
  float _1190;
  float _1191;
  float _1192;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  int _1209;
  int _1211;
  int _1272;
  int _1273;
  float _1280;
  float _1340;
  float _1341;
  float _1342;
  float _1343;
  int _1349;
  int _1407;
  int _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  int _1449;
  float _1668;
  float _1669;
  float _1688;
  float _1689;
  float _1690;
  float _1691;
  float _1692;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  float _1699;
  int _1716;
  int _1779;
  int _1780;
  int _1781;
  int _1782;
  int _1808;
  int _1871;
  int _1872;
  int _1873;
  int _1874;
  int _1880;
  int _1881;
  int _1882;
  int _1883;
  int _1884;
  int _1887;
  int _1888;
  int _1889;
  int _1890;
  int _1893;
  int _1894;
  int _1895;
  int _1896;
  int _1897;
  int _1904;
  int _1925;
  int _1931;
  int _1932;
  int _1933;
  int _1934;
  int _1935;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  int _1998;
  float _2229;
  float _2230;
  float _2231;
  float _2232;
  float _2249;
  float _2250;
  float _2251;
  float _2252;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  bool _2298;
  float _2321;
  float _2322;
  float _2323;
  float _2324;
  float _2410;
  float _2411;
  float _2412;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  half _2560;
  half _2561;
  half _2562;
  half _2563;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  half _2709;
  half _2710;
  half _2711;
  half _2712;
  float _2763;
  float _2764;
  float _2765;
  float _2766;
  int _2767;
  int _2768;
  float _2815;
  float _2816;
  float _2817;
  float _2818;
  int _2819;
  int _2820;
  float _2850;
  float _2851;
  float _2852;
  float _2853;
  float _2972;
  float _2973;
  float _2974;
  float _2993;
  float _2994;
  float _2995;
  float _2996;
  float _3078;
  float _3113;
  float _3114;
  float _3115;
  float _3137;
  float _3169;
  float _3193;
  float _3251;
  float _3352;
  float _3353;
  float _3354;
  half _3415;
  half _3416;
  half _3417;
  float _3418;
  float _3468;
  float _3469;
  float _3470;
  float _3574;
  float _3575;
  float _3576;
  float _3577;
  float _3715;
  float _3716;
  float _3717;
  float _3718;
  float _3719;
  float _3750;
  float _3751;
  float _3752;
  float _3753;
  int _3754;
  int _3755;
  float _3786;
  float _3787;
  float _3788;
  float _3789;
  int _3790;
  int _3791;
  float _3821;
  float _3822;
  float _3823;
  float _3824;
  float _3836;
  float _3837;
  float _3838;
  float _3857;
  float _3916;
  float _3974;
  float _4005;
  float _4029;
  float _4083;
  float _4152;
  float _4153;
  float _4154;
  float _4207;
  float _4208;
  float _4209;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  int _4243;
  int _4301;
  float _4342;
  float _4368;
  float _4369;
  float _4370;
  float _4426;
  float _4427;
  float _4428;
  int _4531;
  int _4589;
  int _4603;
  float _4604;
  float _4605;
  float _4606;
  float _4607;
  float _4608;
  float _4609;
  float _4610;
  float _4611;
  int _4613;
  int _4662;
  int _4725;
  int _4726;
  int _4727;
  int _4728;
  float _4783;
  float _4784;
  float _4785;
  float _4794;
  float _4795;
  float _4796;
  float _4797;
  int _4798;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _4999;
  float _5000;
  float _5001;
  float _5027;
  float _5028;
  float _5029;
  float _5030;
  float _5032;
  float _5033;
  float _5034;
  float _5035;
  float _5064;
  float _5065;
  float _5066;
  float _5090;
  float _5124;
  float _5148;
  float _5213;
  float _5314;
  float _5315;
  float _5316;
  float _5497;
  float _5498;
  float _5499;
  float _5500;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  int _5693;
  int _5694;
  float _5695;
  float _5696;
  float _5697;
  float _5698;
  int _5745;
  int _5746;
  float _5747;
  float _5748;
  float _5749;
  float _5750;
  float _5780;
  float _5781;
  float _5782;
  float _5783;
  float _5795;
  float _5796;
  float _5797;
  float _5816;
  float _5898;
  float _5916;
  float _5917;
  float _5918;
  float _5932;
  float _5933;
  float _5934;
  int _6108;
  float _203;
  float _204;
  float _205;
  float _206;
  float _208;
  float _209;
  float _210;
  float _211;
  bool _212;
  float _213;
  float4 _219;
  float4 _225;
  float _233;
  float _234;
  float _235;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float _242;
  float _243;
  int _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float _250;
  float _251;
  float4 _255;
  float _256;
  float _257;
  float _258;
  float _259;
  float _273;
  float _274;
  float _275;
  float4 _283;
  float _284;
  float _285;
  float _286;
  int _293;
  int _294;
  int _295;
  int _308;
  float _313;
  float _317;
  float _318;
  float _319;
  float _320;
  float _324;
  float _328;
  float _329;
  float _330;
  float4 _334;
  float _335;
  float _336;
  float _337;
  float _338;
  float _352;
  float _353;
  float _354;
  float4 _362;
  float _363;
  float _364;
  float _365;
  int _372;
  int _373;
  int _374;
  int _387;
  float4 _400;
  float _401;
  float _402;
  float _403;
  float _404;
  float _418;
  float _419;
  float _420;
  float4 _428;
  float _429;
  float _430;
  float _431;
  int _438;
  int _439;
  int _440;
  int _453;
  int _476;
  bool _480;
  int _481;
  int _482;
  int _483;
  int _484;
  float _486;
  float4 _493;
  float _494;
  float _495;
  float _496;
  float _497;
  float _511;
  float _512;
  float _513;
  float4 _521;
  float _522;
  float _523;
  float _524;
  int _531;
  int _532;
  int _533;
  int _546;
  int _582;
  int _588;
  int _589;
  int _590;
  int _602;
  int _609;
  int _619;
  uint _624;
  int _630;
  uint _637;
  float _639;
  float4 _641;
  float _642;
  float _643;
  float _644;
  float _670;
  float _671;
  float _672;
  int _686;
  int _689;
  int _691;
  int16_t _694;
  half _697;
  half _698;
  half _699;
  float _705;
  float _706;
  float _707;
  float _732;
  float _733;
  float _734;
  float _746;
  float _747;
  float _748;
  float _750;
  bool _752;
  float _756;
  float _772;
  float _773;
  float _774;
  float _808;
  float _809;
  float _810;
  bool _828;
  float _829;
  float _830;
  float _831;
  float _834;
  float _837;
  float _840;
  float _841;
  float _845;
  float _846;
  float _847;
  float _859;
  float _860;
  float _861;
  float _866;
  float _867;
  float _868;
  float _873;
  float _877;
  float _892;
  float _902;
  bool _906;
  float _916;
  float _917;
  float _918;
  float _919;
  int _920;
  float _929;
  float _948;
  float _949;
  float _950;
  float _951;
  float _953;
  float _956;
  float _957;
  float _961;
  float _982;
  float _994;
  bool _1014;
  float _1016;
  float _1023;
  float _1035;
  float _1036;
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
  float _1052;
  float _1053;
  float _1054;
  float _1055;
  float _1057;
  float _1058;
  float _1059;
  float _1060;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1082;
  float _1083;
  float _1097;
  uint2 _1107;
  float _1114;
  float _1126;
  float _1127;
  float _1128;
  float4 _1141;
  float _1166;
  float _1167;
  float _1168;
  float _1170;
  float _1171;
  float _1172;
  float _1173;
  float _1179;
  float _1181;
  float _1186;
  float _1193;
  float _1194;
  float4 _1213;
  float _1214;
  float _1215;
  float _1216;
  float _1217;
  float _1231;
  float _1232;
  float _1233;
  float4 _1241;
  float _1242;
  float _1243;
  float _1244;
  int _1251;
  int _1252;
  int _1253;
  int _1266;
  float _1282;
  float _1286;
  float _1288;
  float _1289;
  float _1302;
  float _1303;
  float _1304;
  float _1308;
  float _1309;
  float _1310;
  float _1314;
  float _1315;
  float _1316;
  float _1326;
  float _1347;
  float4 _1351;
  float _1352;
  float _1353;
  float _1354;
  float _1355;
  float _1369;
  float _1370;
  float _1371;
  float4 _1379;
  float _1380;
  float _1381;
  float _1382;
  int _1389;
  int _1390;
  int _1391;
  int _1404;
  float _1412;
  float _1417;
  float _1418;
  float _1419;
  bool _1423;
  bool _1424;
  bool _1425;
  float _1426;
  float _1427;
  float _1428;
  bool _1429;
  bool _1430;
  bool _1431;
  float _1436;
  float _1437;
  float _1438;
  float4 _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1460;
  float _1461;
  float _1462;
  float4 _1470;
  float _1471;
  float _1472;
  float _1473;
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
  float _1628;
  float _1629;
  float _1645;
  float _1648;
  float _1651;
  float _1674;
  float _1675;
  float _1679;
  float _1680;
  float _1681;
  int _1682;
  int _1700;
  float _1703;
  float _1707;
  float _1708;
  float _1709;
  float4 _1718;
  float _1719;
  float _1720;
  float _1721;
  float _1722;
  float _1736;
  float _1737;
  float _1738;
  float4 _1746;
  float _1747;
  float _1748;
  float _1749;
  int _1756;
  int _1757;
  int _1758;
  int _1771;
  int _1794;
  bool _1798;
  int _1799;
  int _1800;
  int _1801;
  int _1802;
  float _1803;
  float4 _1810;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1828;
  float _1829;
  float _1830;
  float4 _1838;
  float _1839;
  float _1840;
  float _1841;
  int _1848;
  int _1849;
  int _1850;
  int _1863;
  int _1899;
  int _1905;
  int _1906;
  int _1907;
  int _1919;
  int _1926;
  int _1936;
  uint _1941;
  int _1947;
  uint _1954;
  float _1956;
  float4 _1958;
  float _1959;
  float _1960;
  float _1961;
  float _1987;
  float _1988;
  float _1989;
  int _2000;
  int _2003;
  int _2005;
  int16_t _2008;
  half _2011;
  half _2012;
  half _2013;
  float _2019;
  float _2020;
  float _2021;
  float _2046;
  float _2047;
  float _2048;
  float _2060;
  float _2061;
  float _2062;
  float _2064;
  bool _2066;
  float _2070;
  float _2086;
  float _2087;
  float _2088;
  float _2110;
  float _2113;
  float _2116;
  float _2125;
  float _2126;
  float _2127;
  float _2147;
  float _2150;
  float _2153;
  float _2154;
  float _2158;
  float _2159;
  float _2160;
  float _2172;
  float _2173;
  float _2174;
  float _2179;
  float _2180;
  float _2181;
  float _2186;
  float _2190;
  float _2205;
  float _2215;
  float _2222;
  float _2223;
  float _2224;
  float _2225;
  int _2226;
  float _2235;
  float _2260;
  float _2270;
  float _2271;
  float _2272;
  float _2274;
  float _2275;
  float _2287;
  bool _2288;
  float _2302;
  float _2303;
  float _2306;
  float _2327;
  float _2331;
  float _2333;
  float _2337;
  float _2338;
  float _2339;
  float _2343;
  float _2344;
  float _2345;
  float _2347;
  float _2348;
  float _2349;
  float _2351;
  float _2352;
  float _2353;
  float _2355;
  float _2356;
  float _2357;
  float _2369;
  float _2374;
  float _2375;
  float _2384;
  float _2385;
  float _2386;
  float _2387;
  float _2397;
  half4 _2402;
  float _2416;
  float _2417;
  float _2418;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2424;
  float _2425;
  float _2426;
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
  float _2443;
  float _2444;
  float _2445;
  float _2449;
  float _2453;
  float _2459;
  float _2460;
  float _2461;
  bool _2468;
  float _2474;
  float _2475;
  float _2476;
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
  float _2493;
  float _2494;
  float _2495;
  float _2499;
  float _2503;
  bool _2514;
  float _2515;
  float _2516;
  float _2517;
  int _2518;
  float _2521;
  float _2524;
  float _2525;
  int _2528;
  int _2529;
  uint _2532;
  uint _2533;
  half4 _2550;
  int _2564;
  float4 _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float4 _2572;
  float _2573;
  float _2574;
  float _2575;
  float _2576;
  float4 _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2582;
  float4 _2584;
  float _2585;
  float _2586;
  float _2587;
  float _2588;
  float _2589;
  float _2593;
  float _2597;
  float _2601;
  float _2604;
  float _2605;
  float _2606;
  float _2607;
  float _2608;
  float _2610;
  float _2626;
  float _2630;
  float _2632;
  float _2644;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  float _2652;
  float _2653;
  float _2656;
  float _2659;
  float _2662;
  float _2664;
  float _2665;
  float _2666;
  float _2667;
  float _2668;
  float _2673;
  float _2686;
  float _2688;
  float _2694;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2723;
  float _2724;
  float _2726;
  float _2727;
  float _2728;
  float _2732;
  float _2736;
  float _2740;
  float _2742;
  float _2743;
  float _2744;
  bool _2755;
  float _2770;
  float _2771;
  float _2772;
  float _2774;
  float _2775;
  float _2776;
  float _2778;
  float _2779;
  float _2780;
  float _2782;
  float _2783;
  float _2784;
  float _2788;
  float _2792;
  float _2796;
  bool _2807;
  float _2823;
  int _2830;
  int _2831;
  uint _2834;
  uint _2835;
  uint _2854;
  float4 _2856;
  float _2857;
  float _2858;
  float _2859;
  float _2860;
  float4 _2862;
  float _2863;
  float _2864;
  float _2865;
  float _2866;
  float4 _2868;
  float _2869;
  float _2870;
  float _2871;
  float _2872;
  float4 _2874;
  float _2875;
  float _2876;
  float _2877;
  float _2878;
  float _2879;
  float _2883;
  float _2887;
  float _2891;
  float _2894;
  float _2895;
  float _2896;
  float _2897;
  float _2898;
  float _2900;
  float _2916;
  float _2920;
  float _2922;
  float _2934;
  float _2938;
  float _2939;
  float _2940;
  float _2941;
  float _2942;
  float _2943;
  float _2946;
  float _2949;
  float _2952;
  float _2954;
  float _2959;
  float _2963;
  float _2966;
  float _2967;
  float _2969;
  float _2970;
  float _2980;
  float _2998;
  float _2999;
  float _3000;
  float _3001;
  float _3002;
  float _3003;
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
  float _3020;
  float _3021;
  float _3022;
  float _3026;
  float _3030;
  float _3034;
  float _3049;
  float4 _3053;
  float _3058;
  float _3063;
  float _3065;
  float _3072;
  half _3080;
  half _3081;
  half _3082;
  half _3096;
  half _3097;
  half _3098;
  float _3100;
  bool _3101;
  float _3104;
  float _3107;
  float _3108;
  float _3110;
  float _3111;
  float _3118;
  float _3122;
  float _3124;
  float _3128;
  float _3129;
  float _3132;
  float _3139;
  float _3144;
  float _3146;
  float _3154;
  float _3156;
  float _3160;
  float _3161;
  float _3164;
  float _3171;
  float _3176;
  float _3178;
  float _3184;
  float _3185;
  float _3186;
  float _3187;
  float _3195;
  float _3196;
  float _3202;
  float _3207;
  float _3209;
  float _3211;
  float _3213;
  float _3215;
  float _3221;
  float _3222;
  float _3228;
  float2 _3256;
  int _3260;
  float _3273;
  float _3274;
  float _3275;
  float _3276;
  float _3278;
  float _3280;
  float _3284;
  float _3287;
  float _3290;
  float _3296;
  float _3297;
  float _3298;
  float _3317;
  float _3319;
  float _3325;
  float _3333;
  float _3337;
  float _3340;
  float _3346;
  float _3365;
  float _3366;
  float _3367;
  float _3368;
  float _3374;
  float _3376;
  float _3383;
  float _3384;
  float _3385;
  float _3386;
  float _3402;
  bool _3404;
  float _3428;
  float _3430;
  float _3432;
  float _3434;
  float _3436;
  float _3439;
  float _3440;
  float _3444;
  float _3445;
  float _3446;
  float _3447;
  float _3449;
  float _3459;
  float _3462;
  float _3463;
  float _3465;
  float _3466;
  float _3475;
  float _3476;
  float _3477;
  float _3478;
  float _3482;
  float _3483;
  float _3484;
  float _3488;
  float _3489;
  float _3490;
  float _3494;
  float _3498;
  bool _3509;
  float _3517;
  float _3518;
  float _3519;
  float _3523;
  float _3527;
  bool _3538;
  float _3540;
  float _3541;
  float _3542;
  float _3543;
  int _3544;
  float _3547;
  float _3550;
  float _3551;
  int _3554;
  int _3555;
  uint _3558;
  uint _3559;
  int _3578;
  float4 _3580;
  float _3581;
  float _3582;
  float _3583;
  float _3584;
  float4 _3586;
  float _3587;
  float _3588;
  float _3589;
  float _3590;
  float4 _3592;
  float _3593;
  float _3594;
  float _3595;
  float _3596;
  float4 _3598;
  float _3599;
  float _3600;
  float _3601;
  float _3602;
  float _3603;
  float _3607;
  float _3611;
  float _3615;
  float _3618;
  float _3619;
  float _3620;
  float _3621;
  float _3622;
  float _3624;
  float _3640;
  float _3644;
  float _3646;
  float _3658;
  float _3662;
  float _3663;
  float _3664;
  float _3665;
  float _3666;
  float _3667;
  float _3670;
  float _3673;
  float _3676;
  float _3678;
  float _3682;
  float _3687;
  float _3700;
  float _3702;
  float _3708;
  float _3723;
  float _3727;
  float _3731;
  bool _3742;
  float _3759;
  float _3763;
  float _3767;
  bool _3778;
  float _3794;
  int _3801;
  int _3802;
  uint _3805;
  uint _3806;
  float _3827;
  float _3830;
  float _3831;
  float _3833;
  float _3834;
  float _3844;
  float _3858;
  float _3859;
  float _3860;
  float _3864;
  float _3868;
  float _3872;
  float _3887;
  float4 _3891;
  float _3896;
  float _3901;
  float _3903;
  float _3910;
  uint4 _3922;
  float _3928;
  float _3931;
  float _3935;
  float _3936;
  float _3937;
  float _3938;
  float _3956;
  float _3960;
  float _3962;
  float _3965;
  float _3967;
  float _3969;
  float _3976;
  float _3981;
  float _3983;
  float _3991;
  float _3993;
  float _3996;
  float _3998;
  float _4000;
  float _4007;
  float _4012;
  float _4014;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4030;
  float _4032;
  float _4033;
  float _4039;
  float _4044;
  float _4047;
  float _4054;
  float _4060;
  float2 _4086;
  float _4090;
  float _4100;
  float _4101;
  float _4102;
  float _4121;
  float _4127;
  float _4137;
  float _4140;
  float _4146;
  float _4168;
  float _4170;
  float _4177;
  float _4178;
  float _4179;
  float _4180;
  float _4196;
  float _4210;
  float _4211;
  float _4212;
  float _4216;
  float _4217;
  float _4218;
  float4 _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4263;
  float _4264;
  float _4265;
  float4 _4273;
  float _4274;
  float _4275;
  float _4276;
  int _4283;
  int _4284;
  int _4285;
  int _4298;
  float _4305;
  float _4306;
  float _4307;
  float _4312;
  float _4313;
  float _4314;
  float _4321;
  float _4325;
  float _4344;
  float _4345;
  bool _4346;
  float4 _4354;
  float _4372;
  float _4377;
  float _4378;
  float4 _4384;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4395;
  float _4398;
  float _4399;
  float _4403;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4421;
  int _4437;
  float _4438;
  float _4449;
  float _4450;
  float _4455;
  float _4462;
  int _4473;
  float _4486;
  float _4487;
  float _4490;
  float _4493;
  float _4496;
  float _4497;
  float _4499;
  float _4502;
  float _4504;
  float _4505;
  float _4507;
  float _4508;
  float _4517;
  float _4521;
  float _4524;
  float _4526;
  float _4529;
  float4 _4533;
  float _4534;
  float _4535;
  float _4536;
  float _4537;
  float _4551;
  float _4552;
  float _4553;
  float4 _4561;
  float _4562;
  float _4563;
  float _4564;
  int _4571;
  int _4572;
  int _4573;
  int _4586;
  float _4601;
  float4 _4615;
  float _4616;
  float _4617;
  float _4618;
  float _4619;
  float _4624;
  float _4625;
  float _4626;
  float4 _4634;
  float _4635;
  float _4636;
  float _4637;
  float _4638;
  float _4639;
  float _4640;
  int _4656;
  float4 _4664;
  float _4665;
  float _4666;
  float _4667;
  float _4668;
  float _4682;
  float _4683;
  float _4684;
  float4 _4692;
  float _4693;
  float _4694;
  float _4695;
  int _4702;
  int _4703;
  int _4704;
  int _4717;
  int _4739;
  float _4748;
  float _4751;
  float _4752;
  float4 _4754;
  float _4755;
  float _4756;
  float _4757;
  float _4787;
  float _4788;
  float _4789;
  float _4791;
  float _4792;
  int _4800;
  int _4803;
  int _4805;
  int16_t _4808;
  half _4811;
  half _4812;
  half _4813;
  float _4819;
  float _4820;
  float _4821;
  float _4846;
  float _4847;
  float _4848;
  float _4860;
  float _4861;
  float _4862;
  float _4864;
  bool _4866;
  float _4870;
  float _4907;
  float _4910;
  float _4913;
  float _4941;
  float _4944;
  float _4947;
  float _4948;
  float _4952;
  float _4953;
  float _4954;
  float _4965;
  float _4972;
  float _4973;
  float _4974;
  float _4975;
  int _4976;
  float _4985;
  float _5002;
  float _5006;
  float _5007;
  float _5008;
  float _5011;
  float _5014;
  float _5018;
  float _5019;
  float _5020;
  int _5021;
  float _5047;
  float _5048;
  float _5049;
  float _5051;
  bool _5052;
  float _5055;
  float _5058;
  float _5059;
  float _5061;
  float _5062;
  float _5069;
  float _5073;
  float _5075;
  float _5079;
  float _5081;
  float _5082;
  float _5085;
  float _5092;
  float _5097;
  float _5099;
  float _5107;
  float _5109;
  float _5113;
  float _5115;
  float _5116;
  float _5119;
  float _5126;
  float _5131;
  float _5133;
  float _5139;
  float _5140;
  float _5141;
  float _5142;
  float _5150;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5157;
  float _5158;
  float _5164;
  float _5169;
  float _5171;
  float _5175;
  float _5183;
  float _5190;
  float2 _5218;
  int _5222;
  float _5235;
  float _5236;
  float _5240;
  float _5242;
  float _5258;
  float _5259;
  float _5260;
  float _5279;
  float _5281;
  float _5287;
  float _5295;
  float _5299;
  float _5302;
  float _5308;
  float _5327;
  float _5328;
  float _5336;
  float _5338;
  float _5345;
  float _5346;
  float _5347;
  float _5348;
  float _5365;
  float _5366;
  float _5367;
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
  float _5387;
  float _5388;
  float _5389;
  float _5393;
  float _5397;
  float _5403;
  float _5404;
  float _5405;
  bool _5412;
  float _5418;
  float _5419;
  float _5420;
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
  float _5440;
  float _5441;
  float _5442;
  float _5446;
  float _5450;
  bool _5461;
  int _5462;
  float _5463;
  float _5464;
  float _5465;
  float _5467;
  float _5470;
  float _5473;
  float _5474;
  int _5477;
  int _5478;
  uint _5481;
  uint _5482;
  int _5501;
  float4 _5503;
  float _5504;
  float _5505;
  float _5506;
  float _5507;
  float4 _5509;
  float _5510;
  float _5511;
  float _5512;
  float _5513;
  float4 _5515;
  float _5516;
  float _5517;
  float _5518;
  float _5519;
  float4 _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5525;
  float _5526;
  float _5530;
  float _5534;
  float _5538;
  float _5541;
  float _5542;
  float _5543;
  float _5544;
  float _5545;
  float _5547;
  float _5563;
  float _5567;
  float _5569;
  float _5581;
  float _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5589;
  float _5590;
  float _5593;
  float _5596;
  float _5599;
  float _5601;
  float _5605;
  float _5610;
  float _5623;
  float _5625;
  float _5631;
  float _5644;
  float _5645;
  float _5646;
  float _5648;
  float _5649;
  float _5650;
  float _5652;
  float _5653;
  float _5654;
  float _5656;
  float _5657;
  float _5658;
  float _5662;
  float _5666;
  float _5670;
  float _5672;
  float _5673;
  float _5674;
  bool _5685;
  float _5700;
  float _5701;
  float _5702;
  float _5704;
  float _5705;
  float _5706;
  float _5708;
  float _5709;
  float _5710;
  float _5712;
  float _5713;
  float _5714;
  float _5718;
  float _5722;
  float _5726;
  bool _5737;
  float _5753;
  int _5760;
  int _5761;
  uint _5764;
  uint _5765;
  float _5786;
  float _5789;
  float _5790;
  float _5792;
  float _5793;
  float _5803;
  float _5818;
  float _5819;
  float _5820;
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
  float _5840;
  float _5841;
  float _5842;
  float _5846;
  float _5850;
  float _5854;
  float _5869;
  float4 _5873;
  float _5878;
  float _5883;
  float _5885;
  float _5892;
  float _5901;
  float _5902;
  float _5911;
  float _5924;
  float _5936;
  float _5949;
  float _5950;
  float _5951;
  half _5954;
  half _5955;
  half _5956;
  half _5957;
  float _5958;
  float _5959;
  float _5960;
  int _5964;
  uint _5975;
  uint _5983;
  uint _5991;
  uint _5999;
  uint _6007;
  uint _6015;
  uint _6023;
  uint _6031;
  uint _6039;
  uint _6047;
  uint _6055;
  uint _6063;
  uint _6071;
  uint _6079;
  uint _6087;
  uint _6095;
  float _6111;
  bool _6123;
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
  _106 = (uint)((uint)(_103.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _110 = _106 & 127;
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
  _183 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_86)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_110 > (uint)11) || !(or(((uint)_110 < (uint)21), (_110 == 107)))) {
    _200 = (_110 == 40);
  } else {
    _200 = true;
  }
  _203 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].x;
  _204 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].y;
  _205 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].z;
  _206 = __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)].w;
  _208 = rsqrt(dot(float3(_203, _204, _205), float3(_203, _204, _205)));  // [sem: invLength]
  _209 = _208 * _203;
  _210 = _208 * _204;
  _211 = _208 * _205;
  _212 = (_206 < 0.0f);
  _213 = abs(_206);
  if (and((_213 > 0.0f), (_213 < 10000.0f))) {
    _219 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_74, _75, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _225 = __3__36__0__0__g_raytracingNormal.Load(int3(_74, _75, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _233 = (_225.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _234 = (_225.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _235 = (_225.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _237 = rsqrt(dot(float3(_233, _234, _235), float3(_233, _234, _235)));  // [sem: invLength]
    _238 = _233 * _237;
    _239 = _234 * _237;
    _240 = _235 * _237;
    _241 = select(_212, 0.0f, _238);
    _242 = select(_212, 0.0f, _239);
    _243 = select(_212, 0.0f, _240);
    _245 = (int)(uint)((int)(_219.w > 0.0f));  // [sem: _3__36__0__0__g_raytracingBaseColor_load_derived]
    _246 = _209 * _213;
    _247 = _210 * _213;
    _248 = _211 * _213;
    _249 = _246 + _170;
    _250 = _247 + _171;
    _251 = _248 + _172;
    _253 = 0;
    while(true) {
      _255 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_253) + (int)(20)))];
      _256 = _255.x;
      _257 = _255.y;
      _258 = _255.z;
      _259 = _255.w;
      _273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _274 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _275 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _283 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_253) + (int)(36)))];
      _284 = _283.x;
      _285 = _283.y;
      _286 = _283.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_302 = RenoDXSurfelVoxelJitter(float3(((_273 + _249) * _259) + _284, ((_274 + _250) * _259) + _285, ((_275 + _251) * _259) + _286), float2(_76, _77), _183, _frameNumber.x);
      _293 = (int)(floor(_rndx_surfel_jitter_302.x));
      _294 = (int)(floor(_rndx_surfel_jitter_302.y));
      _295 = (int)(floor(_rndx_surfel_jitter_302.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_293 >= (int)((int)(_256 + -63.0f))), ((int)_293 < (int)((int)(_256 + 63.0f)))), and(((int)_294 >= (int)((int)(_257 + -31.0f))), ((int)_294 < (int)((int)(_257 + 31.0f))))), and(((int)_295 >= (int)((int)(_258 + -63.0f))), ((int)_295 < (int)((int)(_258 + 63.0f)))))) {
        _308 = (int)(_253) + (int)(1);
        if ((uint)_308 < (uint)8) {
          _253 = _308;
          continue;
        } else {
          _311 = -10000;
        }
      } else {
        _311 = _253;
      }
      break;
      break;
    }
    _313 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _317 = ((float)((int)((int)((uint)(1) << (_311 & 31))))) * _313;
    _318 = -0.0f - _209;
    _319 = -0.0f - _210;
    _320 = -0.0f - _211;
    _324 = min(_213, _317);
    _328 = (_324 * select(_212, _318, _238)) + _249;
    _329 = (_324 * select(_212, _319, _239)) + _250;
    _330 = (_324 * select(_212, _320, _240)) + _251;
    _332 = 0;
    while(true) {
      _334 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_332) + (int)(20)))];
      _335 = _334.x;
      _336 = _334.y;
      _337 = _334.z;
      _338 = _334.w;
      _352 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _353 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _354 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _362 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_332) + (int)(36)))];
      _363 = _362.x;
      _364 = _362.y;
      _365 = _362.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_381 = RenoDXSurfelVoxelJitter(float3(((_352 + _328) * _338) + _363, ((_353 + _329) * _338) + _364, ((_354 + _330) * _338) + _365), float2(_76, _77), _183, _frameNumber.x);
      _372 = (int)(floor(_rndx_surfel_jitter_381.x));
      _373 = (int)(floor(_rndx_surfel_jitter_381.y));
      _374 = (int)(floor(_rndx_surfel_jitter_381.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_372 >= (int)((int)(_335 + -63.0f))), ((int)_372 < (int)((int)(_335 + 63.0f)))), and(((int)_373 >= (int)((int)(_336 + -31.0f))), ((int)_373 < (int)((int)(_336 + 31.0f))))), and(((int)_374 >= (int)((int)(_337 + -63.0f))), ((int)_374 < (int)((int)(_337 + 63.0f)))))) {
        _387 = (int)(_332) + (int)(1);
        if ((uint)_387 < (uint)8) {
          _332 = _387;
          continue;
        } else {
          _390 = -10000;
        }
      } else {
        _390 = _332;
      }
      break;
      break;
    }
    if (and((_390 != -10000), ((int)_390 < (int)4))) {
      if ((int)_390 < (int)6) {
        _398 = 0;
        int __loop_exit_397 = -1;
        while(true) {
          _400 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_398) + (int)(20)))];
          _401 = _400.x;
          _402 = _400.y;
          _403 = _400.z;
          _404 = _400.w;
          _418 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _419 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _420 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _428 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_398) + (int)(36)))];
          _429 = _428.x;
          _430 = _428.y;
          _431 = _428.z;
          // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
          // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
          // before rounding to a grid cell. This preserves its depth along the lookup direction.
          float3 _rndx_surfel_jitter_447 = RenoDXSurfelVoxelJitterInPlane(float3(((_418 + _328) * _404) + _429, ((_419 + _329) * _404) + _430, ((_420 + _330) * _404) + _431), float2(_76, _77), _183, _frameNumber.x, float3(select(_212, _318, _238), select(_212, _319, _239), select(_212, _320, _240)));
          _438 = (int)(floor(_rndx_surfel_jitter_447.x));
          _439 = (int)(floor(_rndx_surfel_jitter_447.y));
          _440 = (int)(floor(_rndx_surfel_jitter_447.z));
          // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
          if (and(and(and(((int)_438 >= (int)((int)(_401 + -63.0f))), ((int)_438 < (int)((int)(_401 + 63.0f)))), and(((int)_439 >= (int)((int)(_402 + -31.0f))), ((int)_439 < (int)((int)(_402 + 31.0f))))), and(((int)_440 >= (int)((int)(_403 + -63.0f))), ((int)_440 < (int)((int)(_403 + 63.0f)))))) {
            __loop_exit_397 = 0;
            break;
          } else {
            _453 = (int)(_398) + (int)(1);
            if ((uint)_453 < (uint)8) {
              _398 = _453;
              continue;
            } else {
              _461 = -10000;
              _462 = -10000;
              _463 = -10000;
              _464 = -10000;
            }
          }
          __loop_exit_397 = 1;
          break;
          break;
        }
        if (__loop_exit_397 == 0) {
          _461 = (_438 & 127);
          _462 = (_439 & 63);
          _463 = (_440 & 127);
          _464 = _398;
        }
        if (!((uint)_464 > (uint)5)) {
          _476 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_461, _462, ((int)((uint)((uint)((int)((int)((uint)((uint)(_464)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_463)))), 0)))).x) & 4194303;
          _480 = and((_476 != 0), ((uint)((int)(_476) + (int)(4)) < (uint)3145729));
          _481 = select(_480, _461, -10000);
          _482 = select(_480, _462, -10000);
          _483 = select(_480, _463, -10000);
          _484 = select(_480, _464, -10000);
          _486 = (_313 * 0.5f) * ((float)((int)((int)((uint)(1) << (_464 & 31)))));
          _491 = 0;
          int __loop_exit_490 = -1;
          while(true) {
            _493 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_491) + (int)(20)))];
            _494 = _493.x;
            _495 = _493.y;
            _496 = _493.z;
            _497 = _493.w;
            _511 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _512 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _513 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _521 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_491) + (int)(36)))];
            _522 = _521.x;
            _523 = _521.y;
            _524 = _521.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_540 = RenoDXSurfelVoxelJitterInPlane(float3((((_328 - _486) + _511) * _497) + _522, (((_329 - _486) + _512) * _497) + _523, (((_330 - _486) + _513) * _497) + _524), float2(_76, _77), _183, _frameNumber.x, float3(select(_212, _318, _238), select(_212, _319, _239), select(_212, _320, _240)));
            _531 = (int)(floor(_rndx_surfel_jitter_540.x));
            _532 = (int)(floor(_rndx_surfel_jitter_540.y));
            _533 = (int)(floor(_rndx_surfel_jitter_540.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_531 >= (int)((int)(_494 + -63.0f))), ((int)_531 < (int)((int)(_494 + 63.0f)))), and(((int)_532 >= (int)((int)(_495 + -31.0f))), ((int)_532 < (int)((int)(_495 + 31.0f))))), and(((int)_533 >= (int)((int)(_496 + -63.0f))), ((int)_533 < (int)((int)(_496 + 63.0f)))))) {
              __loop_exit_490 = 0;
              break;
            } else {
              _546 = (int)(_491) + (int)(1);
              if ((uint)_546 < (uint)8) {
                _491 = _546;
                continue;
              } else {
                _554 = -10000;
                _555 = -10000;
                _556 = -10000;
                _557 = -10000;
              }
            }
            __loop_exit_490 = 1;
            break;
            break;
          }
          if (__loop_exit_490 == 0) {
            _554 = (_531 & 127);
            _555 = (_532 & 63);
            _556 = (_533 & 127);
            _557 = _491;
          }
          if (!((uint)_557 > (uint)5)) {
            if (_476 == 0) {
              _563 = 0;
              _564 = _484;
              _565 = _483;
              _566 = _482;
              _567 = _481;
              while(true) {
                _576 = 0;
                _577 = _564;
                _578 = _565;
                _579 = _566;
                _580 = _567;
                while(true) {
                  _587 = 0;
                  while(true) {
                    _588 = (int)(_587) + (int)(_554);
                    _589 = (int)(_576) + (int)(_555);
                    _590 = (int)(_563) + (int)(_556);
                    bool __branch_chain_586;
                    if (or(((uint)_589 > (uint)63), ((uint)((int)(_588) | (int)(_590)) > (uint)127))) {
                      _608 = 0;
                      __branch_chain_586 = true;
                    } else {
                      _602 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_588, _589, ((int)((uint)((uint)(_590)) + (uint)((uint)((int)((int)((uint)((uint)(_557)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                      if (!and((_602 != 0), ((uint)((int)(_602) + (int)(4)) < (uint)3145729))) {
                        _608 = _602;
                        __branch_chain_586 = true;
                      } else {
                        _614 = _588;
                        _615 = _589;
                        _616 = _590;
                        _617 = _557;
                        _618 = _602;
                        __branch_chain_586 = false;
                      }
                    }
                    if (__branch_chain_586) {
                      _609 = (int)(_587) + (int)(1);
                      if (and(((int)_609 < (int)2), (_608 == 0))) {
                        _587 = _609;
                        continue;
                      } else {
                        _614 = _580;
                        _615 = _579;
                        _616 = _578;
                        _617 = _577;
                        _618 = _608;
                      }
                    }
                    break;
                    break;
                  }
                  _619 = (int)(_576) + (int)(1);
                  if (and(((int)_619 < (int)2), (_618 == 0))) {
                    _576 = _619;
                    _577 = _617;
                    _578 = _616;
                    _579 = _615;
                    _580 = _614;
                    continue;
                  }
                  break;
                  break;
                }
                _582 = (int)(_563) + (int)(1);
                if (and(((int)_582 < (int)2), (_618 == 0))) {
                  _563 = _582;
                  _564 = _617;
                  _565 = _616;
                  _566 = _615;
                  _567 = _614;
                  continue;
                }
                _570 = _617;
                _571 = _616;
                _572 = _615;
                _573 = _614;
                break;
              }
            } else {
              _570 = _484;
              _571 = _483;
              _572 = _482;
              _573 = _481;
            }
            if ((uint)_570 < (uint)6) {
              _624 = (uint)((uint)(_570)) * (uint)(130);
              _630 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_573, _572, ((int)((uint)((uint)((int)(_624) | (int)(1))) + (uint)((uint)(_571)))), 0)))).x) & 4194303;
              if (and((_630 != 0), ((uint)((int)(_630) + (int)(4)) < (uint)3145729))) {
                _637 = (uint)(1) << (_570 & 31);
                _639 = ((float)((int)(_637))) * _313;
                _641 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_570)) + (uint)(20)))];
                _642 = _641.x;
                _643 = _641.y;
                _644 = _641.z;
                _670 = _viewPos.x;
                _671 = _viewPos.y;
                _672 = _viewPos.z;
                _677 = 0.0f;
                _678 = 0.0f;
                _679 = 0.0f;
                _680 = _241;
                _681 = _242;
                _682 = _243;
                _683 = 0.0f;
                _684 = 0;
                while(true) {
                  _686 = (int)((int)(_630) + (int)(-1)) + (int)(_684);
                  _689 = __3__37__0__0__g_surfelDataBuffer[_686]._baseColor;
                  _691 = __3__37__0__0__g_surfelDataBuffer[_686]._normal;
                  _694 = __3__37__0__0__g_surfelDataBuffer[_686]._radius;
                  if (!(_689 == 0)) {
                    _697 = __3__37__0__0__g_surfelDataBuffer[_686]._radiance.z;
                    _698 = __3__37__0__0__g_surfelDataBuffer[_686]._radiance.y;
                    _699 = __3__37__0__0__g_surfelDataBuffer[_686]._radiance.x;
                    _705 = (float)((uint)((uint)(_689 & 255)));
                    _706 = (float)((uint)((uint)(((uint)((uint)(_689)) >> 8) & 255)));
                    _707 = (float)((uint)((uint)(((uint)((uint)(_689)) >> 16) & 255)));
                    _732 = select(((_705 * 0.003921569f) < 0.04045f), (_705 * 0.000303527f), exp2(log2((_705 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _733 = select(((_706 * 0.003921569f) < 0.04045f), (_706 * 0.000303527f), exp2(log2((_706 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _734 = select(((_707 * 0.003921569f) < 0.04045f), (_707 * 0.000303527f), exp2(log2((_707 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _746 = (((float)((uint)((uint)(_691 & 255)))) * 0.007874016f) + -1.0f;
                    _747 = (((float)((uint)((uint)(((uint)((uint)(_691)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _748 = (((float)((uint)((uint)(((uint)((uint)(_691)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _750 = rsqrt(dot(float3(_746, _747, _748), float3(_746, _747, _748)));  // [sem: invLength]
                    _752 = ((_691 & 16777215) == 0);
                    _756 = (_639 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_694 & 255))));
                    _772 = (((((float)((uint)((uint)((uint)((uint)(_689)) >> 24)))) * 0.003937008f) + -0.5f) * _639) + ((((_642 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_573)) + (uint)(64)) - (uint)((uint)((int)(_642))))) & 127)))) * _639) - _670);
                    _773 = (((((float)((uint)((uint)((uint)((uint)(_691)) >> 24)))) * 0.003937008f) + -0.5f) * _639) + ((((_643 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_572)) + (uint)(32)) - (uint)((uint)((int)(_643))))) & 63)))) * _639) - _671);
                    _774 = (((((float)((uint16_t)((int16_t)((uint16_t)(_694) >> 8)))) * 0.003937008f) + -0.5f) * _639) + ((((_644 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_571)) + (uint)(64)) - (uint)((uint)((int)(_644))))) & 127)))) * _639) - _672);
                    if (!or(or(or((_699 < 0.0h), or((_732 > 1.1f), (_732 < 0.0f))), or((_698 < 0.0h), or((_733 > 1.1f), (_733 < 0.0f)))), or((_697 < 0.0h), or((_734 > 1.1f), (_734 < 0.0f))))) {
                      _808 = -0.0f - min(0.0f, (-0.0f - float(_699)));
                      _809 = -0.0f - min(0.0f, (-0.0f - float(_698)));
                      _810 = -0.0f - min(0.0f, (-0.0f - float(_697)));
                      _828 = (_225.w == 0.0f);  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
                      _829 = select(_828, _318, _680);
                      _830 = select(_828, _319, _681);
                      _831 = select(_828, _320, _682);
                      _834 = ((-0.0f - _170) - _246) + _772;
                      _837 = ((-0.0f - _171) - _247) + _773;
                      _840 = ((-0.0f - _172) - _248) + _774;
                      _841 = dot(float3(_834, _837, _840), float3(_829, _830, _831));
                      _845 = _834 - (_841 * _829);
                      _846 = _837 - (_841 * _830);
                      _847 = _840 - (_841 * _831);
                      _859 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                      _860 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                      _861 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                      _866 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                      _867 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                      _868 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                      _873 = 1.0f / ((float)((uint)((uint)(_637))));
                      _877 = frac(((_861 * _774) + _868) * _873);
                      _892 = _exposure3.w;
                      _902 = select(((int)_570 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_318, _319, _320), float3(select(_752, _318, (_750 * _746)), select(_752, _319, (_750 * _747)), select(_752, _320, (_750 * _748))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_845, _846, _847), float3(_845, _846, _847)) < ((_756 * _756) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_859 * _772) + _866) * _873), (((_860 * _773) + _867) * _873), (((((float)((uint)((uint)(_624)))) + 1.0f) + ((select((_877 < 0.0f), 1.0f, 0.0f) + _877) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_639 * 0.25f) * (saturate((dot(float3(_808, _809, _810), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _892) + 1.0f)))))));
                      _906 = or((!(_219.w > 0.0f)), ((_689 & 16777215) == 16777215));
                      _916 = ((select(_906, (((_733 * 0.33951f) + (_732 * 0.61312f)) + (_734 * 0.04737f)), _219.x) * _808) * _902) + _677;
                      _917 = ((select(_906, (((_733 * 0.91636f) + (_732 * 0.0702f)) + (_734 * 0.01345f)), _219.y) * _809) * _902) + _678;
                      _918 = ((select(_906, (((_733 * 0.10958f) + (_732 * 0.02062f)) + (_734 * 0.8698f)), _219.z) * _810) * _902) + _679;
                      _919 = _902 + _683;
                      _920 = (int)(_684) + (int)(1);
                      if ((uint)_920 < (uint)4) {
                        _677 = _916;
                        _678 = _917;
                        _679 = _918;
                        _680 = _829;
                        _681 = _830;
                        _682 = _831;
                        _683 = _919;
                        _684 = _920;
                        continue;
                      } else {
                        _923 = _916;
                        _924 = _917;
                        _925 = _918;
                        _926 = _919;
                      }
                    } else {
                      _923 = _677;
                      _924 = _678;
                      _925 = _679;
                      _926 = _683;
                    }
                  } else {
                    _923 = _677;
                    _924 = _678;
                    _925 = _679;
                    _926 = _683;
                  }
                  break;
                  break;
                }
                if (_926 > 0.0f) {
                  _929 = 1.0f / _926;
                  _943 = (-0.0f - min(0.0f, (-0.0f - (_923 * _929))));
                  _944 = (-0.0f - min(0.0f, (-0.0f - (_924 * _929))));
                  _945 = (-0.0f - min(0.0f, (-0.0f - (_925 * _929))));
                } else {
                  _943 = _923;
                  _944 = _924;
                  _945 = _925;
                }
              } else {
                _943 = 0.0f;
                _944 = 0.0f;
                _945 = 0.0f;
              }
            } else {
              _943 = 0.0f;
              _944 = 0.0f;
              _945 = 0.0f;
            }
          } else {
            _943 = 0.0f;
            _944 = 0.0f;
            _945 = 0.0f;
          }
        } else {
          _943 = 0.0f;
          _944 = 0.0f;
          _945 = 0.0f;
        }
        _948 = saturate((_213 * 2.0f) / _317);  // [sem: expr_sat]
        _949 = _948 * _943;
        _950 = _948 * _944;
        _951 = _948 * _945;
        _953 = _exposure3.w;
        _956 = dot(float3(_949, _950, _951), float3(0.212671f, 0.71516f, 0.072169f));
        _957 = min((max(0.0005f, _953) * 512.0f), _956);
        _961 = max(1e-09f, _956);
        _966 = ((_957 * _949) / _961);
        _967 = ((_957 * _950) / _961);
        _968 = ((_957 * _951) / _961);
      } else {
        _966 = 0.0f;
        _967 = 0.0f;
        _968 = 0.0f;
      }
      if (saturate(_225.w) == 0.0f) {
        _982 = (exp2((saturate(saturate(_219.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_213 * _213) * 0.1f) + 1.0f));
        _990 = ((_982 * _219.x) + _966);
        _991 = ((_982 * _219.y) + _967);
        _992 = ((_982 * _219.z) + _968);
      } else {
        _990 = _966;
        _991 = _967;
        _992 = _968;
      }
      _994 = _renderParams2.y;
      _999 = _241;
      _1000 = _242;
      _1001 = _243;
      _1002 = _225.w;
      _1003 = _219.x;
      _1004 = _219.y;
      _1005 = _219.z;
      _1006 = _219.w;
      _1007 = _245;
      _1008 = (_994 * _990);
      _1009 = (_994 * _991);
      _1010 = (_994 * _992);
      _1011 = 1.0f;
      _1012 = _213;
    } else {
      _999 = _241;
      _1000 = _242;
      _1001 = _243;
      _1002 = _225.w;
      _1003 = _219.x;
      _1004 = _219.y;
      _1005 = _219.z;
      _1006 = _219.w;
      _1007 = _245;
      _1008 = 0.0f;
      _1009 = 0.0f;
      _1010 = 0.0f;
      _1011 = 1.0f;
      _1012 = _213;
    }
  } else {
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
    _1002 = 0.0f;
    _1003 = 0.0f;
    _1004 = 0.0f;
    _1005 = 0.0f;
    _1006 = 0.0f;
    _1007 = 0;
    _1008 = 0.0f;
    _1009 = 0.0f;
    _1010 = 0.0f;
    _1011 = 0.0f;
    _1012 = 0.0f;
  }
  _1014 = (_1012 > 0.0f);
  _1016 = _lightingParams.z;
  if (and((_175 > (_1016 * 0.875f)), (!_1014))) {
    _1023 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1027 = (_175 < (_1023 * 11585.126f));
  } else {
    _1027 = false;
  }
  _1035 = _diffViewPosAccurate.x;
  _1036 = _diffViewPosAccurate.y;
  _1037 = _diffViewPosAccurate.z;
  _1038 = ((_1012 * _209) + _170) + _1035;
  _1039 = ((_1012 * _210) + _171) + _1036;
  _1040 = ((_1012 * _211) + _172) + _1037;
  _1042 = _viewProjRelativePrev[0].x;
  _1043 = _viewProjRelativePrev[1].x;
  _1044 = _viewProjRelativePrev[2].x;
  _1045 = _viewProjRelativePrev[3].x;
  _1047 = _viewProjRelativePrev[0].y;
  _1048 = _viewProjRelativePrev[1].y;
  _1049 = _viewProjRelativePrev[2].y;
  _1050 = _viewProjRelativePrev[3].y;
  _1052 = _viewProjRelativePrev[0].z;
  _1053 = _viewProjRelativePrev[1].z;
  _1054 = _viewProjRelativePrev[2].z;
  _1055 = _viewProjRelativePrev[3].z;
  _1057 = _viewProjRelativePrev[0].w;
  _1058 = _viewProjRelativePrev[1].w;
  _1059 = _viewProjRelativePrev[2].w;
  _1060 = _viewProjRelativePrev[3].w;
  _1076 = mad(_1055, _1040, mad(_1050, _1039, (_1045 * _1038))) + _1060;
  _1077 = (mad(_1052, _1040, mad(_1047, _1039, (_1042 * _1038))) + _1057) / _1076;
  _1078 = (mad(_1053, _1040, mad(_1048, _1039, (_1043 * _1038))) + _1058) / _1076;
  _1079 = (mad(_1054, _1040, mad(_1049, _1039, (_1044 * _1038))) + _1059) / _1076;
  _1082 = (_1077 * 0.5f) + 0.5f;
  _1083 = 0.5f - (_1078 * 0.5f);
  bool __defer_1026_1096 = false;
  if (_212) {
    if (_1014) {
      __defer_1026_1096 = true;
    } else {
      _1200 = _1012;
      _1201 = _999;
      _1202 = _1000;
      _1203 = _1001;
      _1204 = _1002;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0.0f;
      _1208 = 0.0f;
      _1209 = 0;
    }
  } else {
    if (and(_1014, and((_1079 > 0.0f), and(and((_1082 >= 0.0f), (_1082 <= 1.0f)), and((_1083 >= 0.0f), (_1083 <= 1.0f)))))) {
      __defer_1026_1096 = true;
    } else {
      _1200 = _1012;
      _1201 = _999;
      _1202 = _1000;
      _1203 = _1001;
      _1204 = _1002;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0.0f;
      _1208 = 0.0f;
      _1209 = 0;
    }
  }
  if (__defer_1026_1096) {
    _1097 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_normalDepthPrev_load]
    _1107 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1077 * 0.25f) + 0.25f) * _92)), ((int)((0.25f - (_1078 * 0.25f)) * _1097)), 0));
    _1114 = _174 / max(1e-07f, (((float)((uint)((uint)(_1107.y & 16777215)))) * 5.960465e-08f));
    if (and((_1079 > 0.0f), and(and((_1082 >= 0.0f), (_1082 <= 1.0f)), and((_1083 >= 0.0f), (_1083 <= 1.0f))))) {
      _1126 = _viewDir.x;
      _1127 = _viewDir.y;
      _1128 = _viewDir.z;
      if (and(((_1114 - dot(float3(_1126, _1127, _1128), float3(_1035, _1036, _1037))) > 0.0f), (abs(_1114 - _1076) < max(0.5f, (_1076 * 0.05f))))) {
        _1141 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1082, _1083), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1141.w >= 0.0f))) {
          _1166 = min(1.0f, ((((float)((uint)((uint)(_1107.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1167 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1107.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_normalDepthPrev_load_derived]
          _1168 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1107.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1170 = rsqrt(dot(float3(_1166, _1167, _1168), float3(_1166, _1167, _1168)));  // [sem: invLength]
          _1171 = _1170 * _1166;
          _1172 = _1170 * _1167;
          _1173 = _1170 * _1168;
          _1179 = select((dot(float3((-0.0f - _209), (-0.0f - _210), (-0.0f - _211)), float3(_1171, _1172, _1173)) > 0.2f), 1.0f, 0.0f);
          _1181 = saturate(_175 * 0.01f);  // [sem: expr_sat]
          _1186 = _renderParams2.x;
          if (_212) {
            _1189 = _1171;
            _1190 = _1172;
            _1191 = _1173;
            _1192 = 0.8f;
          } else {
            _1189 = _999;
            _1190 = _1000;
            _1191 = _1001;
            _1192 = _1002;
          }
          _1193 = _1186 * _1186;
          _1194 = ((_1179 - (_1179 * _1181)) + _1181) * _1193;
          _1200 = ((_1012 * 0.9999f) * _1186);
          _1201 = _1189;
          _1202 = _1190;
          _1203 = _1191;
          _1204 = _1192;
          _1205 = (_1194 * min(10000.0f, _1141.x));
          _1206 = (_1194 * min(10000.0f, _1141.y));
          _1207 = (_1194 * min(10000.0f, _1141.z));
          _1208 = _1193;
          _1209 = 1;
        } else {
          _1200 = _1012;
          _1201 = _999;
          _1202 = _1000;
          _1203 = _1001;
          _1204 = _1002;
          _1205 = 0.0f;
          _1206 = 0.0f;
          _1207 = 0.0f;
          _1208 = 0.0f;
          _1209 = 0;
        }
      } else {
        _1200 = _1012;
        _1201 = _999;
        _1202 = _1000;
        _1203 = _1001;
        _1204 = _1002;
        _1205 = 0.0f;
        _1206 = 0.0f;
        _1207 = 0.0f;
        _1208 = 0.0f;
        _1209 = 0;
      }
    } else {
      _1200 = _1012;
      _1201 = _999;
      _1202 = _1000;
      _1203 = _1001;
      _1204 = _1002;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0.0f;
      _1208 = 0.0f;
      _1209 = 0;
    }
  }
  _1211 = 0;
  int __loop_exit_1210 = -1;
  while(true) {
    _1213 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1211) + (int)(20)))];
    _1214 = _1213.x;
    _1215 = _1213.y;
    _1216 = _1213.z;
    _1217 = _1213.w;
    _1231 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1232 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1233 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1241 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1211) + (int)(36)))];
    _1242 = _1241.x;
    _1243 = _1241.y;
    _1244 = _1241.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1262 = RenoDXSurfelVoxelJitter(float3(((_1231 + _170) * _1217) + _1242, ((_1232 + _171) * _1217) + _1243, ((_1233 + _172) * _1217) + _1244), float2(_76, _77), _183, _frameNumber.x);
    _1251 = (int)(floor(_rndx_surfel_jitter_1262.x));
    _1252 = (int)(floor(_rndx_surfel_jitter_1262.y));
    _1253 = (int)(floor(_rndx_surfel_jitter_1262.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (and(and(and(((int)_1251 >= (int)((int)(_1214 + -63.0f))), ((int)_1251 < (int)((int)(_1214 + 63.0f)))), and(((int)_1252 >= (int)((int)(_1215 + -31.0f))), ((int)_1252 < (int)((int)(_1215 + 31.0f))))), and(((int)_1253 >= (int)((int)(_1216 + -63.0f))), ((int)_1253 < (int)((int)(_1216 + 63.0f)))))) {
      __loop_exit_1210 = 0;
      break;
    } else {
      _1266 = (int)(_1211) + (int)(1);
      if ((uint)_1266 < (uint)8) {
        _1211 = _1266;
        continue;
      } else {
        _1272 = -10000;
        _1273 = -10000;
      }
    }
    __loop_exit_1210 = 1;
    break;
    break;
  }
  if (__loop_exit_1210 == 0) {
    _1272 = (_1251 & 127);
    _1273 = _1211;
  }
  if (!(_1272 == -10000)) {
    _1280 = ((float)((int)((int)((uint)(1) << (_1273 & 31)))));
  } else {
    _1280 = 1.0f;
  }
  _1282 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1286 = select(_200, (((frac(frac(dot(float2(((_183 * 32.665f) + _76), ((_183 * 11.815f) + _77)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1280) * _1282), 0.0f);
  if (_1027) {
    _1288 = _1016 * 1.3434899f;
    _1289 = -0.0f - _1288;
    if (and(and((_172 > _1289), (_172 < _1288)), and(and((_170 > _1289), (_170 < _1288)), and((_171 > _1289), (_171 < _1288))))) {
      _1302 = 1.0f / _209;
      _1303 = 1.0f / _210;
      _1304 = 1.0f / _211;
      _1308 = _1302 * (_1289 - _170);
      _1309 = _1303 * (_1289 - _171);
      _1310 = _1304 * (_1289 - _172);
      _1314 = _1302 * (_1288 - _170);
      _1315 = _1303 * (_1288 - _171);
      _1316 = _1304 * (_1288 - _172);
      _1326 = min(min(max(_1308, _1314), max(_1309, _1315)), max(_1310, _1316));
      if (and((_1326 > 0.0f), and((_1326 >= 0.0f), (max(max(min(_1308, _1314), min(_1309, _1315)), min(_1310, _1316)) <= _1326)))) {
        _1340 = _1326;
        _1341 = ((_1326 * _209) + _170);
        _1342 = ((_1326 * _210) + _171);
        _1343 = ((_1326 * _211) + _172);
      } else {
        _1340 = 0.0f;
        _1341 = _170;
        _1342 = _171;
        _1343 = _172;
      }
    } else {
      _1340 = 0.0f;
      _1341 = _170;
      _1342 = _171;
      _1343 = _172;
    }
    _1347 = select(and((_1200 > 0.0f), (_1208 >= 1.0f)), _1200, 256.0f);
    _1349 = 0;
    while(true) {
      _1351 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1349) + (int)(20)))];
      _1352 = _1351.x;
      _1353 = _1351.y;
      _1354 = _1351.z;
      _1355 = _1351.w;
      _1369 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1370 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1371 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1379 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1349) + (int)(36)))];
      _1380 = _1379.x;
      _1381 = _1379.y;
      _1382 = _1379.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1400 = RenoDXSurfelVoxelJitter(float3(((_1369 + _1341) * _1355) + _1380, ((_1370 + _1342) * _1355) + _1381, ((_1371 + _1343) * _1355) + _1382), float2(_76, _77), _183, _frameNumber.x);
      _1389 = (int)(floor(_rndx_surfel_jitter_1400.x));
      _1390 = (int)(floor(_rndx_surfel_jitter_1400.y));
      _1391 = (int)(floor(_rndx_surfel_jitter_1400.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_1389 >= (int)((int)(_1352 + -63.0f))), ((int)_1389 < (int)((int)(_1352 + 63.0f)))), and(((int)_1390 >= (int)((int)(_1353 + -31.0f))), ((int)_1390 < (int)((int)(_1353 + 31.0f))))), and(((int)_1391 >= (int)((int)(_1354 + -63.0f))), ((int)_1391 < (int)((int)(_1354 + 63.0f)))))) {
        _1404 = (int)(_1349) + (int)(1);
        if ((uint)_1404 < (uint)8) {
          _1349 = _1404;
          continue;
        } else {
          _1407 = -10000;
        }
      } else {
        _1407 = _1349;
      }
      break;
      break;
    }
    if (!or((_1407 == -10000), ((int)_1407 > (int)4))) {
      _1412 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
      _1417 = _1341 + (_1286 * _209);
      _1418 = _1342 + (_1286 * _210);
      _1419 = _1343 + (_1286 * _211);
      _1423 = (_209 == 0.0f);
      _1424 = (_210 == 0.0f);
      _1425 = (_211 == 0.0f);
      _1426 = select(_1423, 0.0f, (1.0f / _209));
      _1427 = select(_1424, 0.0f, (1.0f / _210));
      _1428 = select(_1425, 0.0f, (1.0f / _211));
      _1429 = (_209 > 0.0f);
      _1430 = (_210 > 0.0f);
      _1431 = (_211 > 0.0f);
      _1436 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1437 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1438 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1347 > 0.0f) {
        _1442 = 0;
        _1443 = 0.0f;
        _1444 = 0.0f;
        _1445 = _1419;
        _1446 = _1418;
        _1447 = _1417;
        int __loop_exit_1441 = -1;
        [loop]
        do {
          _1449 = 0;
          int __loop_exit_1448 = -1;
          while(true) {
            _1451 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1449) + (int)(20)))];
            _1452 = _1451.x;
            _1453 = _1451.y;
            _1454 = _1451.z;
            _1455 = _1451.w;
            _1460 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1461 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1462 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1470 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1449) + (int)(36)))];
            _1471 = _1470.x;
            _1472 = _1470.y;
            _1473 = _1470.z;
            _1474 = ((_1460 + _1447) * _1455) + _1471;
            _1475 = ((_1461 + _1446) * _1455) + _1472;
            _1476 = ((_1462 + _1445) * _1455) + _1473;
            bool __defer_1448_1491 = false;
            if (!(and((_1476 >= (_1454 + -63.0f)), and((_1474 >= (_1452 + -63.0f)), (_1475 >= (_1453 + -31.0f))))) || ((and((_1476 >= (_1454 + -63.0f)), and((_1474 >= (_1452 + -63.0f)), (_1475 >= (_1453 + -31.0f))))) && (!(and((_1476 < (_1454 + 63.0f)), and((_1474 < (_1452 + 63.0f)), (_1475 < (_1453 + 31.0f)))))))) {
              __defer_1448_1491 = true;
            } else {
              __loop_exit_1448 = 0;
              break;
            }
            if (__defer_1448_1491) {
              _1492 = (int)(_1449) + (int)(1);
              if ((int)_1492 < (int)8) {
                _1449 = _1492;
                continue;
              } else {
                _1694 = _1444;
                _1695 = _1445;
                _1696 = _1446;
                _1697 = _1447;
                _1698 = _1443;
                _1699 = -10000.0f;
              }
            }
            break;
          }
          if (__loop_exit_1448 == 0) {
            if (_1449 == -10000) {
              _1688 = _1444;
              _1689 = _1445;
              _1690 = _1446;
              _1691 = _1447;
              _1692 = _1443;
              _1694 = _1688;
              _1695 = _1689;
              _1696 = _1690;
              _1697 = _1691;
              _1698 = _1692;
              _1699 = -10000.0f;
            } else {
              _1499 = (float)((int)((int)((uint)(1) << (_1449 & 31))));
              _1500 = _1499 * _1282;
              _1501 = 1.0f / _1499;
              _1502 = _1412 * 0.0078125f;
              _1511 = _1501 * ((_1447 * _1502) + _1436);
              _1512 = _1501 * (((_1412 * 0.015625f) * _1446) + _1437);
              _1513 = _1501 * ((_1445 * _1502) + _1438);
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
              _1602 = max(((_1500 * 0.5f) * min(min(select(_1423, 999999.0f, ((select(_1429, 1.0f, 0.0f) - frac(_1511 * 256.0f)) * _1426)), select(_1424, 999999.0f, ((select(_1430, 1.0f, 0.0f) - frac(_1512 * 128.0f)) * _1427))), select(_1425, 999999.0f, ((select(_1431, 1.0f, 0.0f) - frac(_1513 * 256.0f)) * _1428)))), ((_1500 * 2.0f) * min(min(select(_1423, 999999.0f, (select(_1429, ((0.01f - _1569) + ((float)((uint)((uint)(((uint)((uint)(_1529.x)) >> 4) & 15))))), ((0.99f - _1569) - ((float)((uint)((uint)(_1529.x & 15)))))) * _1426)), select(_1424, 999999.0f, (select(_1430, ((0.01f - _1570) + ((float)((uint)((uint)(((uint)((uint)(_1529.y)) >> 4) & 15))))), ((0.99f - _1570) - ((float)((uint)((uint)(_1529.y & 15)))))) * _1427))), select(_1425, 999999.0f, (select(_1431, ((0.01f - _1571) + ((float)((uint)((uint)(((uint)((uint)(_1529.z)) >> 4) & 15))))), ((0.99f - _1571) - ((float)((uint)((uint)(_1529.z & 15)))))) * _1428)))));
              _1604 = (float)((bool)(_1546 > 0.0f));
              if (or(((uint)_1442 < (uint)16), (_1444 < min(32.0f, (_1500 * 32.0f))))) {
                _1611 = frac(_1513);
                // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                _1623 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1511, _1512, (((((float)((uint)((uint)((uint)(_1449)) * (uint)(130)))) + 1.0f) + ((select((_1611 < 0.0f), 1.0f, 0.0f) + _1611) * 128.0f)) * 0.00096153846f)), 0.0f);
                _1628 = _1444 * 0.01f;
                _1629 = 1.0f / _1500;
                _1645 = _1623.x / (((max(((_1500 * 0.53033f) * saturate((_1444 * 0.5f) + 0.5f)), _1628) - _1628) * saturate(((max(1.0f, (_1629 * 0.5f)) * _1629) * min(_1444, max(0.0f, (_1347 - _1444)))) + -1.0f)) + _1628);
                _1648 = saturate(1.0f - (_1645 * _1645));  // [sem: expr_sat]
                _1651 = saturate((_1648 * _1604) + _1443);  // [sem: expr_sat]
                if (!or(((int)_1449 > (int)2), (_1623.x > _1500))) {
                  _1668 = _1651;  // [sem: expr_sat]
                  _1669 = min(_1602, (select((_1648 > 0.0f), 0.125f, 1.0f) * _1623.x));
                } else {
                  _1668 = _1651;  // [sem: expr_sat]
                  _1669 = _1602;
                }
              } else {
                if (!((_1529.w & 1) == 0)) {
                  _1668 = saturate((_1604 * 0.5f) + _1443);  // [sem: expr_sat]
                  _1669 = _1602;
                } else {
                  _1668 = _1443;  // [sem: expr_sat]
                  _1669 = _1602;
                }
              }
              if (!(_1668 >= 0.5f)) {
                _1674 = max(_1669, (_1282 * 0.05f));
                _1675 = _1674 + _1444;
                _1679 = (_1674 * _209) + _1447;
                _1680 = (_1674 * _210) + _1446;
                _1681 = (_1674 * _211) + _1445;
                _1682 = (int)(_1442) + (int)(1);
                if (and(((uint)_1682 < (uint)192), (_1675 < _1347))) {
                  _1442 = _1682;
                  _1443 = _1668;
                  _1444 = _1675;
                  _1445 = _1681;
                  _1446 = _1680;
                  _1447 = _1679;
                  continue;
                } else {
                  _1688 = _1675;
                  _1689 = _1681;
                  _1690 = _1680;
                  _1691 = _1679;
                  _1692 = _1668;
                  _1694 = _1688;
                  _1695 = _1689;
                  _1696 = _1690;
                  _1697 = _1691;
                  _1698 = _1692;
                  _1699 = -10000.0f;
                }
              } else {
                __loop_exit_1441 = 0;
                break;
              }
            }
          }
          break;
        } while (true);
        if (__loop_exit_1441 == 0) {
          _1694 = _1444;
          _1695 = _1445;
          _1696 = _1446;
          _1697 = _1447;
          _1698 = _1546;
          _1699 = ((float)((int)(_1449)));
        }
      } else {
        _1694 = 0.0f;
        _1695 = _1419;
        _1696 = _1418;
        _1697 = _1417;
        _1698 = 0.0f;
        _1699 = -10000.0f;
      }
      _1700 = (int)(_1699);
      if ((uint)_1700 < (uint)8) {
        _1703 = _1282 * 0.5f;
        _1707 = _1697 - (_1703 * _209);
        _1708 = _1696 - (_1703 * _210);
        _1709 = _1695 - (_1703 * _211);
        if ((int)_1700 < (int)6) {
          _1716 = 0;
          int __loop_exit_1715 = -1;
          while(true) {
            _1718 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1716) + (int)(20)))];
            _1719 = _1718.x;
            _1720 = _1718.y;
            _1721 = _1718.z;
            _1722 = _1718.w;
            _1736 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1737 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1738 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1746 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1716) + (int)(36)))];
            _1747 = _1746.x;
            _1748 = _1746.y;
            _1749 = _1746.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1767 = RenoDXSurfelVoxelJitterInPlane(float3(((_1736 + _1707) * _1722) + _1747, ((_1737 + _1708) * _1722) + _1748, ((_1738 + _1709) * _1722) + _1749), float2(_76, _77), _183, _frameNumber.x, float3(_209, _210, _211));
            _1756 = (int)(floor(_rndx_surfel_jitter_1767.x));
            _1757 = (int)(floor(_rndx_surfel_jitter_1767.y));
            _1758 = (int)(floor(_rndx_surfel_jitter_1767.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_1756 >= (int)((int)(_1719 + -63.0f))), ((int)_1756 < (int)((int)(_1719 + 63.0f)))), and(((int)_1757 >= (int)((int)(_1720 + -31.0f))), ((int)_1757 < (int)((int)(_1720 + 31.0f))))), and(((int)_1758 >= (int)((int)(_1721 + -63.0f))), ((int)_1758 < (int)((int)(_1721 + 63.0f)))))) {
              __loop_exit_1715 = 0;
              break;
            } else {
              _1771 = (int)(_1716) + (int)(1);
              if ((uint)_1771 < (uint)8) {
                _1716 = _1771;
                continue;
              } else {
                _1779 = -10000;
                _1780 = -10000;
                _1781 = -10000;
                _1782 = -10000;
              }
            }
            __loop_exit_1715 = 1;
            break;
            break;
          }
          if (__loop_exit_1715 == 0) {
            _1779 = (_1756 & 127);
            _1780 = (_1757 & 63);
            _1781 = (_1758 & 127);
            _1782 = _1716;
          }
          if (!((uint)_1782 > (uint)5)) {
            _1794 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1779, _1780, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1782)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1781)))), 0)))).x) & 4194303;
            _1798 = and((_1794 != 0), ((uint)((int)(_1794) + (int)(4)) < (uint)3145729));
            _1799 = select(_1798, _1779, -10000);
            _1800 = select(_1798, _1780, -10000);
            _1801 = select(_1798, _1781, -10000);
            _1802 = select(_1798, _1782, -10000);
            _1803 = _1703 * ((float)((int)((int)((uint)(1) << (_1782 & 31)))));
            _1808 = 0;
            int __loop_exit_1807 = -1;
            while(true) {
              _1810 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1808) + (int)(20)))];
              _1811 = _1810.x;
              _1812 = _1810.y;
              _1813 = _1810.z;
              _1814 = _1810.w;
              _1828 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1829 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1838 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1808) + (int)(36)))];
              _1839 = _1838.x;
              _1840 = _1838.y;
              _1841 = _1838.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1859 = RenoDXSurfelVoxelJitterInPlane(float3((((_1707 - _1803) + _1828) * _1814) + _1839, (((_1708 - _1803) + _1829) * _1814) + _1840, (((_1709 - _1803) + _1830) * _1814) + _1841), float2(_76, _77), _183, _frameNumber.x, float3(_209, _210, _211));
              _1848 = (int)(floor(_rndx_surfel_jitter_1859.x));
              _1849 = (int)(floor(_rndx_surfel_jitter_1859.y));
              _1850 = (int)(floor(_rndx_surfel_jitter_1859.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_1848 >= (int)((int)(_1811 + -63.0f))), ((int)_1848 < (int)((int)(_1811 + 63.0f)))), and(((int)_1849 >= (int)((int)(_1812 + -31.0f))), ((int)_1849 < (int)((int)(_1812 + 31.0f))))), and(((int)_1850 >= (int)((int)(_1813 + -63.0f))), ((int)_1850 < (int)((int)(_1813 + 63.0f)))))) {
                __loop_exit_1807 = 0;
                break;
              } else {
                _1863 = (int)(_1808) + (int)(1);
                if ((uint)_1863 < (uint)8) {
                  _1808 = _1863;
                  continue;
                } else {
                  _1871 = -10000;
                  _1872 = -10000;
                  _1873 = -10000;
                  _1874 = -10000;
                }
              }
              __loop_exit_1807 = 1;
              break;
              break;
            }
            if (__loop_exit_1807 == 0) {
              _1871 = (_1848 & 127);
              _1872 = (_1849 & 63);
              _1873 = (_1850 & 127);
              _1874 = _1808;
            }
            if (!((uint)_1874 > (uint)5)) {
              if (_1794 == 0) {
                _1880 = 0;
                _1881 = _1802;
                _1882 = _1801;
                _1883 = _1800;
                _1884 = _1799;
                while(true) {
                  _1893 = 0;
                  _1894 = _1881;
                  _1895 = _1882;
                  _1896 = _1883;
                  _1897 = _1884;
                  while(true) {
                    _1904 = 0;
                    while(true) {
                      _1905 = (int)(_1904) + (int)(_1871);
                      _1906 = (int)(_1893) + (int)(_1872);
                      _1907 = (int)(_1880) + (int)(_1873);
                      bool __branch_chain_1903;
                      if (or(((uint)_1906 > (uint)63), ((uint)((int)(_1905) | (int)(_1907)) > (uint)127))) {
                        _1925 = 0;
                        __branch_chain_1903 = true;
                      } else {
                        _1919 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1905, _1906, ((int)((uint)((uint)(_1907)) + (uint)((uint)((int)((int)((uint)((uint)(_1874)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                        if (!and((_1919 != 0), ((uint)((int)(_1919) + (int)(4)) < (uint)3145729))) {
                          _1925 = _1919;
                          __branch_chain_1903 = true;
                        } else {
                          _1931 = _1905;
                          _1932 = _1906;
                          _1933 = _1907;
                          _1934 = _1874;
                          _1935 = _1919;
                          __branch_chain_1903 = false;
                        }
                      }
                      if (__branch_chain_1903) {
                        _1926 = (int)(_1904) + (int)(1);
                        if (and(((int)_1926 < (int)2), (_1925 == 0))) {
                          _1904 = _1926;
                          continue;
                        } else {
                          _1931 = _1897;
                          _1932 = _1896;
                          _1933 = _1895;
                          _1934 = _1894;
                          _1935 = _1925;
                        }
                      }
                      break;
                      break;
                    }
                    _1936 = (int)(_1893) + (int)(1);
                    if (and(((int)_1936 < (int)2), (_1935 == 0))) {
                      _1893 = _1936;
                      _1894 = _1934;
                      _1895 = _1933;
                      _1896 = _1932;
                      _1897 = _1931;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1899 = (int)(_1880) + (int)(1);
                  if (and(((int)_1899 < (int)2), (_1935 == 0))) {
                    _1880 = _1899;
                    _1881 = _1934;
                    _1882 = _1933;
                    _1883 = _1932;
                    _1884 = _1931;
                    continue;
                  }
                  _1887 = _1934;
                  _1888 = _1933;
                  _1889 = _1932;
                  _1890 = _1931;
                  break;
                }
              } else {
                _1887 = _1802;
                _1888 = _1801;
                _1889 = _1800;
                _1890 = _1799;
              }
              if ((uint)_1887 < (uint)6) {
                _1941 = (uint)((uint)(_1887)) * (uint)(130);
                _1947 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1890, _1889, ((int)((uint)((uint)((int)(_1941) | (int)(1))) + (uint)((uint)(_1888)))), 0)))).x) & 4194303;
                if (and((_1947 != 0), ((uint)((int)(_1947) + (int)(4)) < (uint)3145729))) {
                  _1954 = (uint)(1) << (_1887 & 31);
                  _1956 = ((float)((int)(_1954))) * _1282;
                  _1958 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1887)) + (uint)(20)))];
                  _1959 = _1958.x;
                  _1960 = _1958.y;
                  _1961 = _1958.z;
                  _1987 = _viewPos.x;
                  _1988 = _viewPos.y;
                  _1989 = _viewPos.z;
                  _1994 = 0.0f;
                  _1995 = 0.0f;
                  _1996 = 0.0f;
                  _1997 = 0.0f;
                  _1998 = 0;
                  while(true) {
                    _2000 = (int)((int)(_1947) + (int)(-1)) + (int)(_1998);
                    _2003 = __3__37__0__0__g_surfelDataBuffer[_2000]._baseColor;
                    _2005 = __3__37__0__0__g_surfelDataBuffer[_2000]._normal;
                    _2008 = __3__37__0__0__g_surfelDataBuffer[_2000]._radius;
                    if (!(_2003 == 0)) {
                      _2011 = __3__37__0__0__g_surfelDataBuffer[_2000]._radiance.z;
                      _2012 = __3__37__0__0__g_surfelDataBuffer[_2000]._radiance.y;
                      _2013 = __3__37__0__0__g_surfelDataBuffer[_2000]._radiance.x;
                      _2019 = (float)((uint)((uint)(_2003 & 255)));
                      _2020 = (float)((uint)((uint)(((uint)((uint)(_2003)) >> 8) & 255)));
                      _2021 = (float)((uint)((uint)(((uint)((uint)(_2003)) >> 16) & 255)));
                      _2046 = select(((_2019 * 0.003921569f) < 0.04045f), (_2019 * 0.000303527f), exp2(log2((_2019 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2047 = select(((_2020 * 0.003921569f) < 0.04045f), (_2020 * 0.000303527f), exp2(log2((_2020 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2048 = select(((_2021 * 0.003921569f) < 0.04045f), (_2021 * 0.000303527f), exp2(log2((_2021 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2060 = (((float)((uint)((uint)(_2005 & 255)))) * 0.007874016f) + -1.0f;
                      _2061 = (((float)((uint)((uint)(((uint)((uint)(_2005)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                      _2062 = (((float)((uint)((uint)(((uint)((uint)(_2005)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                      _2064 = rsqrt(dot(float3(_2060, _2061, _2062), float3(_2060, _2061, _2062)));  // [sem: invLength]
                      _2066 = ((_2005 & 16777215) == 0);
                      _2070 = (_1956 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2008 & 255))));
                      _2086 = (((((float)((uint)((uint)((uint)((uint)(_2003)) >> 24)))) * 0.003937008f) + -0.5f) * _1956) + ((((_1959 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1890)) + (uint)(64)) - (uint)((uint)((int)(_1959))))) & 127)))) * _1956) - _1987);
                      _2087 = (((((float)((uint)((uint)((uint)((uint)(_2005)) >> 24)))) * 0.003937008f) + -0.5f) * _1956) + ((((_1960 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1889)) + (uint)(32)) - (uint)((uint)((int)(_1960))))) & 63)))) * _1956) - _1988);
                      _2088 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2008) >> 8)))) * 0.003937008f) + -0.5f) * _1956) + ((((_1961 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1888)) + (uint)(64)) - (uint)((uint)((int)(_1961))))) & 127)))) * _1956) - _1989);
                      if (!or(or(or((_2013 < 0.0h), or((_2046 > 1.1f), (_2046 < 0.0f))), or((_2012 < 0.0h), or((_2047 > 1.1f), (_2047 < 0.0f)))), or((_2011 < 0.0h), or((_2048 > 1.1f), (_2048 < 0.0f))))) {
                        _2110 = -0.0f - _211;
                        _2113 = -0.0f - _210;
                        _2116 = -0.0f - _209;
                        _2125 = -0.0f - min(0.0f, (-0.0f - float(_2013)));
                        _2126 = -0.0f - min(0.0f, (-0.0f - float(_2012)));
                        _2127 = -0.0f - min(0.0f, (-0.0f - float(_2011)));
                        _2147 = ((-0.0f - _1341) - (_1694 * _209)) + _2086;
                        _2150 = ((-0.0f - _1342) - (_1694 * _210)) + _2087;
                        _2153 = ((-0.0f - _1343) - (_1694 * _211)) + _2088;
                        _2154 = dot(float3(_2147, _2150, _2153), float3(_2116, _2113, _2110));
                        _2158 = _2147 - (_2154 * _2116);
                        _2159 = _2150 - (_2154 * _2113);
                        _2160 = _2153 - (_2154 * _2110);
                        _2172 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2173 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2174 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2179 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2180 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2181 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2186 = 1.0f / ((float)((uint)((uint)(_1954))));
                        _2190 = frac(((_2174 * _2088) + _2181) * _2186);
                        _2205 = _exposure3.w;
                        _2215 = select(((int)_1887 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2116, _2113, _2110), float3(select(_2066, _2116, (_2064 * _2060)), select(_2066, _2113, (_2064 * _2061)), select(_2066, _2110, (_2064 * _2062))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2158, _2159, _2160), float3(_2158, _2159, _2160)) < ((_2070 * _2070) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2172 * _2086) + _2179) * _2186), (((_2173 * _2087) + _2180) * _2186), (((((float)((uint)((uint)(_1941)))) + 1.0f) + ((select((_2190 < 0.0f), 1.0f, 0.0f) + _2190) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1956 * 0.25f) * (saturate((dot(float3(_2125, _2126, _2127), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2205) + 1.0f)))))));
                        _2222 = (((((_2047 * 0.33951f) + (_2046 * 0.61312f)) + (_2048 * 0.04737f)) * _2125) * _2215) + _1994;
                        _2223 = (((((_2047 * 0.91636f) + (_2046 * 0.0702f)) + (_2048 * 0.01345f)) * _2126) * _2215) + _1995;
                        _2224 = (((((_2047 * 0.10958f) + (_2046 * 0.02062f)) + (_2048 * 0.8698f)) * _2127) * _2215) + _1996;
                        _2225 = _2215 + _1997;
                        _2226 = (int)(_1998) + (int)(1);
                        if ((uint)_2226 < (uint)4) {
                          _1994 = _2222;
                          _1995 = _2223;
                          _1996 = _2224;
                          _1997 = _2225;
                          _1998 = _2226;
                          continue;
                        } else {
                          _2229 = _2222;
                          _2230 = _2223;
                          _2231 = _2224;
                          _2232 = _2225;
                        }
                      } else {
                        _2229 = _1994;
                        _2230 = _1995;
                        _2231 = _1996;
                        _2232 = _1997;
                      }
                    } else {
                      _2229 = _1994;
                      _2230 = _1995;
                      _2231 = _1996;
                      _2232 = _1997;
                    }
                    break;
                    break;
                  }
                  if (_2232 > 0.0f) {
                    _2235 = 1.0f / _2232;
                    _2249 = 1.0f;
                    _2250 = (-0.0f - min(0.0f, (-0.0f - (_2229 * _2235))));
                    _2251 = (-0.0f - min(0.0f, (-0.0f - (_2230 * _2235))));
                    _2252 = (-0.0f - min(0.0f, (-0.0f - (_2231 * _2235))));
                  } else {
                    _2249 = 0.0f;
                    _2250 = _2229;
                    _2251 = _2230;
                    _2252 = _2231;
                  }
                } else {
                  _2249 = 0.0f;
                  _2250 = 0.0f;
                  _2251 = 0.0f;
                  _2252 = 0.0f;
                }
              } else {
                _2249 = 0.0f;
                _2250 = 0.0f;
                _2251 = 0.0f;
                _2252 = 0.0f;
              }
            } else {
              _2249 = 1.0f;
              _2250 = 0.0f;
              _2251 = 0.0f;
              _2252 = 0.0f;
            }
          } else {
            _2249 = 1.0f;
            _2250 = 0.0f;
            _2251 = 0.0f;
            _2252 = 0.0f;
          }
        } else {
          _2249 = 1.0f;
          _2250 = 0.0f;
          _2251 = 0.0f;
          _2252 = 0.0f;
        }
        _2260 = saturate((_1694 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1407 & 31))))) * _1282)) * _2249;
        _2270 = -0.0f - min(0.0f, (-0.0f - (_2250 * _2260)));
        _2271 = -0.0f - min(0.0f, (-0.0f - (_2251 * _2260)));
        _2272 = -0.0f - min(0.0f, (-0.0f - (_2252 * _2260)));
        _2274 = select(((int)_1700 > (int)-1), 1.0f, 0.0f);
        _2275 = max(1e-06f, _1694);
        if (_2275 > 0.0f) {
          _2280 = (_2275 + _1340);
          _2281 = _2270;
          _2282 = _2271;
          _2283 = _2272;
          _2284 = _2274;
        } else {
          _2280 = _2275;
          _2281 = _2270;
          _2282 = _2271;
          _2283 = _2272;
          _2284 = _2274;
        }
      } else {
        _2280 = 0.0f;
        _2281 = 0.0f;
        _2282 = 0.0f;
        _2283 = 0.0f;
        _2284 = _1698;
      }
    } else {
      _2280 = 0.0f;
      _2281 = 0.0f;
      _2282 = 0.0f;
      _2283 = 0.0f;
      _2284 = 0.0f;
    }
  } else {
    _2280 = _1012;
    _2281 = _1008;
    _2282 = _1009;
    _2283 = _1010;
    _2284 = _1011;
  }
  _2287 = saturate(5.0000005f - (_175 * 0.019531252f));  // [sem: expr_sat]
  _2288 = (_1209 != 0);
  if (and((_1208 > 0.0f), and((_1200 > 0.0f), _2288))) {
    if (!(_1200 < _2280)) {
      _2298 = (_2280 <= 0.0f);
    } else {
      _2298 = true;
    }
  } else {
    _2298 = false;
  }
  _2302 = saturate(max(select(_2298, 1.0f, 0.0f), (1.0f - _2287)));  // [sem: expr_sat]
  _2303 = _2302 * _1208;
  _2306 = min(_2287, saturate(1.0f - _2303));
  if (!(_2284 == 0.0f)) {
    _2321 = ((_2306 * _2281) + (_2302 * _1205));
    _2322 = ((_2306 * _2282) + (_2302 * _1206));
    _2323 = ((_2306 * _2283) + (_2302 * _1207));
    _2324 = ((_2306 * _2284) + _2303);
  } else {
    _2321 = _1205;
    _2322 = _1206;
    _2323 = _1207;
    _2324 = _1208;
  }
  _2327 = 1.0f / max(1e-06f, (_2306 + _2302));
  _2331 = _2327 * ((_2306 * _2280) + (_2302 * _1200));
  _2333 = _2327 * _2302;
  _2337 = (_2331 * _209) + _170;
  _2338 = (_2331 * _210) + _171;
  _2339 = (_2331 * _211) + _172;
  [branch]
  if (!(_2331 <= 0.0f)) {
    _2343 = _viewProjRelative[0].x;
    _2344 = _viewProjRelative[1].x;
    _2345 = _viewProjRelative[3].x;
    _2347 = _viewProjRelative[0].y;
    _2348 = _viewProjRelative[1].y;
    _2349 = _viewProjRelative[3].y;
    _2351 = _viewProjRelative[0].z;
    _2352 = _viewProjRelative[1].z;
    _2353 = _viewProjRelative[3].z;
    _2355 = _viewProjRelative[0].w;
    _2356 = _viewProjRelative[1].w;
    _2357 = _viewProjRelative[3].w;
    _2369 = mad(_2353, _2339, mad(_2349, _2338, (_2345 * _2337))) + _2357;
    _2374 = (((mad(_2351, _2339, mad(_2347, _2338, (_2343 * _2337))) + _2355) / _2369) * 0.5f) + 0.5f;
    _2375 = 0.5f - (((mad(_2352, _2339, mad(_2348, _2338, (_2344 * _2337))) + _2356) / _2369) * 0.5f);
    if (and(and((_2374 >= 0.0f), (_2374 <= 1.0f)), and((_2375 >= 0.0f), (_2375 <= 1.0f)))) {
      _2384 = _viewProjRelative[2].w;
      _2385 = _viewProjRelative[2].z;
      _2386 = _viewProjRelative[2].y;
      _2387 = _viewProjRelative[2].x;
      if (and(_2288, (((mad(_2385, _2339, mad(_2386, _2338, (_2387 * _2337))) + _2384) / _2369) > 0.0f))) {
        _2397 = _renderParams.x;
        if (_2397 == 0.0f) {
          _2402 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2374, _2375), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
          _2410 = float(_2402.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2411 = float(_2402.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2412 = float(_2402.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        } else {
          _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
    } else {
      _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2411 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
    }
    _2416 = _viewPos.x;
    _2417 = _viewPos.y;
    _2418 = -0.0f - _2417;
    _2419 = _viewPos.z;
    _2420 = _2416 + _2337;
    _2421 = _2417 + _2338;
    _2422 = _2419 + _2339;
    _2424 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2425 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2426 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2427 = _2420 - _2424;
    _2428 = _2421 - _2425;
    _2429 = _2422 - _2426;
    _2431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2440 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2441 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2443 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2444 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2445 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2449 = mad(_2439, _2429, mad(_2435, _2428, (_2431 * _2427))) + _2443;
    _2453 = mad(_2440, _2429, mad(_2436, _2428, (_2432 * _2427))) + _2444;
    _2459 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2460 = 2.0f / _2459;
    _2461 = 1.0f - _2460;
    _2468 = or(or(or((!(_2449 <= _2461)), (!(_2449 >= _2460))), (!(_2453 <= _2461))), (!(_2453 >= _2460)));
    _2474 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2475 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2476 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2477 = _2420 - _2474;
    _2478 = _2421 - _2475;
    _2479 = _2422 - _2476;
    _2481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2483 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2487 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2490 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2491 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2493 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2494 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2495 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2499 = mad(_2489, _2479, mad(_2485, _2478, (_2481 * _2477))) + _2493;
    _2503 = mad(_2490, _2479, mad(_2486, _2478, (_2482 * _2477))) + _2494;
    _2514 = or(or(or((!(_2499 <= _2461)), (!(_2499 >= _2460))), (!(_2503 <= _2461))), (!(_2503 >= _2460)));
    _2515 = select(_2514, select(_2468, 0.0f, _2449), _2499);
    _2516 = select(_2514, select(_2468, 0.0f, _2453), _2503);
    _2517 = select(_2514, select(_2468, 0.0f, (mad(_2441, _2429, mad(_2437, _2428, (_2433 * _2427))) + _2445)), (mad(_2491, _2479, mad(_2487, _2478, (_2483 * _2477))) + _2495));
    _2518 = select(_2514, select(_2468, -1, 1), 0);
    [branch]
    if (!(_2518 == -1)) {
      _2521 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2524 = (_2515 * _2521) + -0.5f;
      _2525 = (_2516 * _2459) + -0.5f;
      _2528 = (int)(floor(_2524));
      _2529 = (int)(floor(_2525));
      _2532 = (uint)((uint)(_2528)) + (uint)(1);
      _2533 = (uint)((uint)(_2529)) + (uint)(1);
      if (!or(((uint)_2528 > (uint)((int)((uint)(_2521)))), ((uint)_2529 > (uint)((int)((uint)(_2459)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2550 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2515, _2516, ((float)((uint)((uint)(_2518))))), 0.0f);
        _2556 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2528, _2529, _2518, 0)))).x);
        _2557 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2532, _2529, _2518, 0)))).x);
        _2558 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2528, _2533, _2518, 0)))).x);
        _2559 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2532, _2533, _2518, 0)))).x);
        _2560 = (half)(_2550.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2561 = (half)(_2550.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2562 = (half)(_2550.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2563 = (half)(_2550.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      } else {
        _2556 = 0.0f;
        _2557 = 0.0f;
        _2558 = 0.0f;
        _2559 = 0.0f;
        _2560 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2561 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2562 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2563 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      }
      _2564 = (int)(_2518) << 2;
      _2566 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2564) + (int)(111)))];
      _2567 = _2566.x;
      _2568 = _2566.y;
      _2569 = _2566.z;
      _2570 = _2566.w;
      _2572 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2564) + (int)(112)))];
      _2573 = _2572.x;
      _2574 = _2572.y;
      _2575 = _2572.z;
      _2576 = _2572.w;
      _2578 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2564) + (int)(113)))];
      _2579 = _2578.x;
      _2580 = _2578.y;
      _2581 = _2578.z;
      _2582 = _2578.w;
      _2584 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2564) + (int)(114)))];
      _2585 = _2584.x;
      _2586 = _2584.y;
      _2587 = _2584.z;
      _2588 = _2584.w;
      _2589 = _2567 * _2515;
      _2593 = _2568 * _2515;
      _2597 = _2569 * _2515;
      _2601 = _2570 * _2515;
      _2604 = mad(_2582, _2556, mad(_2576, _2516, _2601)) + _2588;
      _2605 = (mad(_2579, _2556, mad(_2573, _2516, _2589)) + _2585) / _2604;
      _2606 = (mad(_2580, _2556, mad(_2574, _2516, _2593)) + _2586) / _2604;
      _2607 = (mad(_2581, _2556, mad(_2575, _2516, _2597)) + _2587) / _2604;
      _2608 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2610 = _2515 + (_2608 * 4.0f);
      _2626 = mad(_2582, _2557, mad(_2576, _2516, (_2570 * _2610))) + _2588;
      _2630 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2632 = _2516 - (_2630 * 2.0f);
      _2644 = mad(_2582, _2558, mad(_2576, _2632, _2601)) + _2588;
      _2648 = ((mad(_2579, _2558, mad(_2573, _2632, _2589)) + _2585) / _2644) - _2605;
      _2649 = ((mad(_2580, _2558, mad(_2574, _2632, _2593)) + _2586) / _2644) - _2606;
      _2650 = ((mad(_2581, _2558, mad(_2575, _2632, _2597)) + _2587) / _2644) - _2607;
      _2651 = ((mad(_2579, _2557, mad(_2573, _2516, (_2567 * _2610))) + _2585) / _2626) - _2605;
      _2652 = ((mad(_2580, _2557, mad(_2574, _2516, (_2568 * _2610))) + _2586) / _2626) - _2606;
      _2653 = ((mad(_2581, _2557, mad(_2575, _2516, (_2569 * _2610))) + _2587) / _2626) - _2607;
      _2656 = (_2650 * _2652) - (_2649 * _2653);
      _2659 = (_2648 * _2653) - (_2650 * _2651);
      _2662 = (_2649 * _2651) - (_2648 * _2652);
      _2664 = rsqrt(dot(float3(_2656, _2659, _2662), float3(_2656, _2659, _2662)));  // [sem: invLength]
      _2665 = _2656 * _2664;
      _2666 = _2659 * _2664;
      _2667 = _2662 * _2664;
      _2668 = frac(_2524);
      _2673 = (saturate(dot(float3(_209, _210, _211), float3(_2665, _2666, _2667))) * 0.002f) + _2517;
      _2686 = saturate(exp2((_2556 - _2673) * 1.442695e+06f));  // [sem: expr_sat]
      _2688 = saturate(exp2((_2558 - _2673) * 1.442695e+06f));  // [sem: expr_sat]
      _2694 = ((saturate(exp2((_2557 - _2673) * 1.442695e+06f)) - _2686) * _2668) + _2686;
      _2701 = _2665;
      _2702 = _2666;
      _2703 = _2667;
      // [sem: expr_sat]
      _2704 = saturate((((_2688 - _2694) + ((saturate(exp2((_2559 - _2673) * 1.442695e+06f)) - _2688) * _2668)) * frac(_2525)) + _2694);
      _2705 = _2556;
      _2706 = _2557;
      _2707 = _2558;
      _2708 = _2559;
      _2709 = _2560;
      _2710 = _2561;
      _2711 = _2562;
      _2712 = _2563;
    } else {
      _2701 = 0.0f;
      _2702 = 0.0f;
      _2703 = 0.0f;
      _2704 = 0.0f;  // [sem: expr_sat]
      _2705 = 0.0f;
      _2706 = 0.0f;
      _2707 = 0.0f;
      _2708 = 0.0f;
      _2709 = 0.0h;
      _2710 = 0.0h;
      _2711 = 0.0h;
      _2712 = 0.0h;
    }
    _2714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2715 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2716 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2720 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2722 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2723 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2724 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2726 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2727 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2728 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2732 = mad(_2722, _2339, mad(_2718, _2338, (_2714 * _2337))) + _2726;
    _2736 = mad(_2723, _2339, mad(_2719, _2338, (_2715 * _2337))) + _2727;
    _2740 = mad(_2724, _2339, mad(_2720, _2338, (_2716 * _2337))) + _2728;
    _2742 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2743 = 4.0f / _2742;
    _2744 = 1.0f - _2743;
    if (!or(or((!(_2732 <= _2744)), (!(_2732 >= _2743))), (!(_2736 <= _2744)))) {
      _2755 = and((_2740 >= -1.0f), and((_2740 <= 1.0f), (_2736 >= _2743)));
      _2763 = select(_2755, 1e-05f, -0.0001f);
      _2764 = select(_2755, _2732, _2515);
      _2765 = select(_2755, _2736, _2516);
      _2766 = select(_2755, _2740, _2517);
      _2767 = select(_2755, 1, _2518);
      _2768 = ((int)(uint)(_2755));
    } else {
      _2763 = -0.0001f;
      _2764 = _2515;
      _2765 = _2516;
      _2766 = _2517;
      _2767 = _2518;
      _2768 = 0;
    }
    _2770 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2771 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2772 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2776 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2778 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2779 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2780 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2782 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2783 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2784 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2788 = mad(_2778, _2339, mad(_2774, _2338, (_2770 * _2337))) + _2782;
    _2792 = mad(_2779, _2339, mad(_2775, _2338, (_2771 * _2337))) + _2783;
    _2796 = mad(_2780, _2339, mad(_2776, _2338, (_2772 * _2337))) + _2784;
    if (!or(or((!(_2788 <= _2744)), (!(_2788 >= _2743))), (!(_2792 <= _2744)))) {
      _2807 = and((_2796 >= -1.0f), and((_2792 >= _2743), (_2796 <= 1.0f)));
      _2815 = select(_2807, 1e-05f, _2763);
      _2816 = select(_2807, _2788, _2764);
      _2817 = select(_2807, _2792, _2765);
      _2818 = select(_2807, _2796, _2766);
      _2819 = select(_2807, 0, _2767);
      _2820 = select(_2807, 1, _2768);
    } else {
      _2815 = _2763;
      _2816 = _2764;
      _2817 = _2765;
      _2818 = _2766;
      _2819 = _2767;
      _2820 = _2768;
    }
    [branch]
    if (!(_2820 == 0)) {
      _2823 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2830 = (int)(floor((_2816 * _2823) + -0.5f));
      _2831 = (int)(floor((_2817 * _2742) + -0.5f));
      _2834 = (uint)((uint)(_2830)) + (uint)(1);
      _2835 = (uint)((uint)(_2831)) + (uint)(1);
      if (!or(((uint)_2830 > (uint)((int)((uint)(_2823)))), ((uint)_2831 > (uint)((int)((uint)(_2742)))))) {
        _2850 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2830, _2831, _2819, 0)))).x);
        _2851 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2834, _2831, _2819, 0)))).x);
        _2852 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2830, _2835, _2819, 0)))).x);
        _2853 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2834, _2835, _2819, 0)))).x);
      } else {
        _2850 = _2705;
        _2851 = _2706;
        _2852 = _2707;
        _2853 = _2708;
      }
      _2854 = (uint)((uint)(_2819)) << 2;
      _2856 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2854)) + (uint)(58)))];
      _2857 = _2856.x;
      _2858 = _2856.y;
      _2859 = _2856.z;
      _2860 = _2856.w;
      _2862 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2854)) + (uint)(59)))];
      _2863 = _2862.x;
      _2864 = _2862.y;
      _2865 = _2862.z;
      _2866 = _2862.w;
      _2868 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2854)) + (uint)(60)))];
      _2869 = _2868.x;
      _2870 = _2868.y;
      _2871 = _2868.z;
      _2872 = _2868.w;
      _2874 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2854)) + (uint)(61)))];
      _2875 = _2874.x;
      _2876 = _2874.y;
      _2877 = _2874.z;
      _2878 = _2874.w;
      _2879 = _2857 * _2816;
      _2883 = _2858 * _2816;
      _2887 = _2859 * _2816;
      _2891 = _2860 * _2816;
      _2894 = mad(_2872, _2850, mad(_2866, _2817, _2891)) + _2878;
      _2895 = (mad(_2869, _2850, mad(_2863, _2817, _2879)) + _2875) / _2894;
      _2896 = (mad(_2870, _2850, mad(_2864, _2817, _2883)) + _2876) / _2894;
      _2897 = (mad(_2871, _2850, mad(_2865, _2817, _2887)) + _2877) / _2894;
      _2898 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2900 = _2816 + (_2898 * 8.0f);
      _2916 = mad(_2872, _2851, mad(_2866, _2817, (_2860 * _2900))) + _2878;
      _2920 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2922 = _2817 - (_2920 * 4.0f);
      _2934 = mad(_2872, _2852, mad(_2866, _2922, _2891)) + _2878;
      _2938 = ((mad(_2869, _2852, mad(_2863, _2922, _2879)) + _2875) / _2934) - _2895;
      _2939 = ((mad(_2870, _2852, mad(_2864, _2922, _2883)) + _2876) / _2934) - _2896;
      _2940 = ((mad(_2871, _2852, mad(_2865, _2922, _2887)) + _2877) / _2934) - _2897;
      _2941 = ((mad(_2869, _2851, mad(_2863, _2817, (_2857 * _2900))) + _2875) / _2916) - _2895;
      _2942 = ((mad(_2870, _2851, mad(_2864, _2817, (_2858 * _2900))) + _2876) / _2916) - _2896;
      _2943 = ((mad(_2871, _2851, mad(_2865, _2817, (_2859 * _2900))) + _2877) / _2916) - _2897;
      _2946 = (_2940 * _2942) - (_2939 * _2943);
      _2949 = (_2938 * _2943) - (_2940 * _2941);
      _2952 = (_2939 * _2941) - (_2938 * _2942);
      _2954 = rsqrt(dot(float3(_2946, _2949, _2952), float3(_2946, _2949, _2952)));  // [sem: invLength]
      _2959 = _sunDirection.y;
      bool __branch_chain_2849;
      if (_2959 > 0.0f) {
        __branch_chain_2849 = true;
      } else {
        _2963 = _moonDirection.y;
        if (_2959 > _2963) {
          __branch_chain_2849 = true;
        } else {
          __branch_chain_2849 = false;
        }
      }
      if (__branch_chain_2849) {
        _2966 = _sunDirection.x;
        _2967 = _sunDirection.z;
        _2972 = _2966;
        _2973 = _2959;
        _2974 = _2967;
      } else {
        _2969 = _moonDirection.x;
        _2970 = _moonDirection.z;
        _2972 = _2969;
        _2973 = _2963;
        _2974 = _2970;
      }
      _2980 = (_2815 - (saturate(-0.0f - dot(float3(_2972, _2973, _2974), float3(_209, _210, _211))) * 0.0001f)) + _2818;
      _2993 = (_2946 * _2954);
      _2994 = (_2949 * _2954);
      _2995 = (_2952 * _2954);
      _2996 = min(((float)((bool)(_2850 > _2980))), min(min(((float)((bool)(_2851 > _2980))), ((float)((bool)(_2852 > _2980)))), ((float)((bool)(_2853 > _2980)))));
    } else {
      _2993 = _2701;
      _2994 = _2702;
      _2995 = _2703;
      _2996 = _2704;
    }
    _2998 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _2999 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _3000 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _3001 = _2416 - _2998;
    _3002 = _2417 - _2999;
    _3003 = _2419 - _3000;
    _3004 = _3001 + _2337;
    _3005 = _3002 + _2338;
    _3006 = _3003 + _2339;
    _3008 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3009 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3010 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3014 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3016 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3017 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3018 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3020 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3021 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3022 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3026 = mad(_3016, _3006, mad(_3012, _3005, (_3004 * _3008))) + _3020;
    _3030 = mad(_3017, _3006, mad(_3013, _3005, (_3004 * _3009))) + _3021;
    _3034 = mad(_3018, _3006, mad(_3014, _3005, (_3004 * _3010))) + _3022;
    if (saturate(_3026) == _3026) {
      if (and((_3034 >= 0.0001f), and((_3034 <= 1.0f), (saturate(_3030) == _3030)))) {
        _3049 = frac((_3026 * 1024.0f) + -0.5f);
        _3053 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3026, _3030));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _3058 = _3034 + -0.005f;
        _3063 = select((_3053.w > _3058), 1.0f, 0.0f);
        _3065 = select((_3053.x > _3058), 1.0f, 0.0f);
        _3072 = ((select((_3053.z > _3058), 1.0f, 0.0f) - _3063) * _3049) + _3063;
        // [sem: expr_sat]
        _3078 = saturate((((((select((_3053.y > _3058), 1.0f, 0.0f) - _3065) * _3049) + _3065) - _3072) * frac((_3030 * 1024.0f) + -0.5f)) + _3072);
      } else {
        _3078 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3078 = 1.0f;  // [sem: expr_sat]
    }
    _3080 = saturate(_2709);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3081 = saturate(_2710);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3082 = saturate(_2711);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3096 = ((half)(((half)(_3081 * 0.3395996h)) + ((half)(_3080 * 0.61328125h)))) + ((half)(_3082 * 0.04736328h));
    _3097 = ((half)(((half)(_3081 * 0.9165039h)) + ((half)(_3080 * 0.07019043h)))) + ((half)(_3082 * 0.013450623h));
    _3098 = ((half)(((half)(_3081 * 0.109558105h)) + ((half)(_3080 * 0.020614624h)))) + ((half)(_3082 * 0.8696289h));
    _3100 = _sunDirection.y;
    _3101 = (_3100 > 0.0f);
    bool __branch_chain_3077;
    if (_3101) {
      __branch_chain_3077 = true;
    } else {
      _3104 = _moonDirection.y;
      if (_3100 > _3104) {
        __branch_chain_3077 = true;
      } else {
        __branch_chain_3077 = false;
      }
    }
    if (__branch_chain_3077) {
      _3107 = _sunDirection.x;
      _3108 = _sunDirection.z;
      _3113 = _3107;
      _3114 = _3100;
      _3115 = _3108;
    } else {
      _3110 = _moonDirection.x;
      _3111 = _moonDirection.z;
      _3113 = _3110;
      _3114 = _3104;
      _3115 = _3111;
    }
    bool __defer_3112_3120 = false;
    if (_3101) {
      __defer_3112_3120 = true;
    } else {
      _3118 = _moonDirection.y;
      if (_3100 > _3118) {
        __defer_3112_3120 = true;
      } else {
        _3154 = _precomputedAmbient7.w;
        _3156 = _underwaterLightExtinction;
        if (!(_3156 == 0.0f)) {
          _3160 = _atmosphereSeaBaseline;
          _3161 = _underwaterExtinctionStartDepth;
          _3164 = _underwaterExtinctionEndDepth;
          _3169 = saturate(((_2418 - _3161) + _3160) / (_3164 - _3161));  // [sem: expr_sat]
        } else {
          _3169 = 0.0f;  // [sem: expr_sat]
        }
        _3171 = _underwatertExtinctionScale.x;
        _3176 = _exposure0.x;
        _3178 = _inverseExposureBoostMax;
        _3184 = _moonDirection.x;
        _3185 = _moonDirection.z;
        _3186 = _sunDirection.x;
        _3187 = _sunDirection.z;
        _3193 = ((exp2(((-0.0f - ((_3156 * _3169) * _3171)) / min(_3178, max(1.0f, _3176))) * 1.442695f) * _3154) * (0.5f - (dot(float3(_3186, _3100, _3187), float3(_3184, _3118, _3185)) * 0.5f)));
      }
    }
    if (__defer_3112_3120) {
      _3122 = _precomputedAmbient7.y;
      _3124 = _underwaterLightExtinction;
      if (!(_3124 == 0.0f)) {
        _3128 = _atmosphereSeaBaseline;
        _3129 = _underwaterExtinctionStartDepth;
        _3132 = _underwaterExtinctionEndDepth;
        _3137 = saturate(((_2418 - _3129) + _3128) / (_3132 - _3129));  // [sem: expr_sat]
      } else {
        _3137 = 0.0f;  // [sem: expr_sat]
      }
      _3139 = _underwatertExtinctionScale.x;
      _3144 = _exposure0.x;
      _3146 = _inverseExposureBoostMax;
      _3193 = (exp2(((-0.0f - ((_3124 * _3137) * _3139)) / min(_3146, max(1.0f, _3144))) * 1.442695f) * _3122);
    }
    _3195 = _earthRadius;
    _3196 = _2421 + _3195;
    _3202 = sqrt(((_2422 * _2422) + (_2420 * _2420)) + (_3196 * _3196));
    _3207 = dot(float3((_2420 / _3202), (_3196 / _3202), (_2422 / _3202)), float3(_3113, _3114, _3115));
    _3209 = _atmosphereThickness;
    _3211 = _3209 + -16.0f;
    _3213 = min(max(((_3202 - _3195) / _3209), 16.0f), _3211);
    _3215 = _3209 + -32.0f;
    _3221 = max(_3213, 0.0f);
    _3222 = _3195 * 2.0f;
    _3228 = (-0.0f - sqrt((_3221 + _3222) * _3221)) / (_3221 + _3195);
    if (_3207 > _3228) {
      _3251 = ((exp2(log2(saturate((_3207 - _3228) / (1.0f - _3228))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3251 = ((exp2(log2(saturate((_3228 - _3207) / (_3228 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3256 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3213 + -16.0f) / _3215)) * 0.5f) * 0.96875f) + 0.015625f), _3251), 0.0f);
    _3260 = _rayleighScatteringColor;
    _3273 = _mieAerosolDensity;
    _3274 = _mieAerosolAbsorption;
    _3275 = _3274 + 1.0f;
    _3276 = _3273 * 2e-05f;
    _3278 = (_3276 * _3256.y) * _3275;
    _3280 = _ozoneRatio;
    _3284 = (((float)((uint)((uint)(((uint)((uint)(_3260)) >> 16) & 255)))) * 1.9607843e-07f) + (_3280 * 2.0556001e-06f);
    _3287 = (((float)((uint)((uint)(((uint)((uint)(_3260)) >> 8) & 255)))) * 1.9607843e-07f) + (_3280 * 4.9788005e-06f);
    _3290 = (_3280 * 2.1360002e-07f) + (((float)((uint)((uint)(_3260 & 255)))) * 1.9607843e-07f);
    _3296 = exp2(((_3284 * _3256.x) + _3278) * -1.442695f);
    _3297 = exp2(((_3287 * _3256.x) + _3278) * -1.442695f);
    _3298 = exp2(((_3290 * _3256.x) + _3278) * -1.442695f);
    _3317 = sqrt((_2337 * _2337) + (_2339 * _2339));
    _3319 = _cloudAltitude;
    _3325 = (_3319 - (max(((_3317 * _3317) + -400000.0f), 0.0f) * 1e-06f)) - _2417;
    _3333 = _cloudThickness;
    _3337 = (_3333 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3114 > 0.0f))) - (int)((int)(uint)((int)(_3114 < 0.0f)))))) * 0.5f))) + _3325;
    if (_2338 < _3325) {
      _3340 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3113, _3114, _3115));
      _3346 = select((abs(_3340) < 1e-08f), 1e+08f, ((_3337 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2337, _2338, _2339))) / _3340));
      _3352 = ((_3346 * _3113) + _2337);
      _3353 = _3337;
      _3354 = ((_3346 * _3115) + _2339);
    } else {
      _3352 = _2337;
      _3353 = _2338;
      _3354 = _2339;
    }
    _3365 = _cloudScatteringCoefficient;
    _3366 = _distanceScale;
    _3367 = _3365 / _3366;
    _3368 = _3366 * -1.442695f;
    _3374 = saturate(abs(_3114) * 4.0f);  // [sem: expr_sat]
    _3376 = (_3374 * _3374) * exp2((_3368 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3352 * 5e-05f) + 0.5f), ((_3353 - _3325) / _3333), ((_3354 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3367);
    _3383 = ((1.0f - _3376) * saturate(((_2338 - _3333) - _3325) * 0.1f)) + _3376;
    _3384 = _3383 * (((_3297 * 0.33951f) + (_3296 * 0.61312f)) + (_3298 * 0.04737f));
    _3385 = _3383 * (((_3297 * 0.91636f) + (_3296 * 0.0702f)) + (_3298 * 0.01345f));
    _3386 = _3383 * (((_3297 * 0.10958f) + (_3296 * 0.02062f)) + (_3298 * 0.8698f));
    _3402 = float(saturate(_2712));
    if (and((_1007 != 0), (!_1027))) {
      _3404 = (_1204 > 0.0f);
      if (_1006 > 0.0f) {
        _3415 = (half)(half(_1003));
        _3416 = (half)(half(_1004));
        _3417 = (half)(half(_1005));
        _3418 = dot(float3(select(_3404, _1201, _2993), select(_3404, _1202, _2994), select(_3404, _1203, _2995)), float3(_3113, _3114, _3115));
      } else {
        _3415 = _3096;
        _3416 = _3097;
        _3417 = _3098;
        _3418 = _3402;
      }
    } else {
      _3415 = _3096;
      _3416 = _3097;
      _3417 = _3098;
      _3418 = _3402;
    }
    _3428 = float(half(saturate(_3418) * 0.31830987f)) * ((min(_2996, _3078) * 0.5f) * _3193);
    // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
    // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
    if (PURKINJE_EFFECT == 1.f) {
      float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
          float3(_3384, _3385, _3386), _sunDirection.y,
          (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
          DIRECT_LIGHT_MATRIX_FIX != 0.f);
      _3384 = _rndx_purkinje_light.x;
      _3385 = _rndx_purkinje_light.y;
      _3386 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
    _3430 = (_3428 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3384 : (((_3384 * 0.61312f) + (_3385 * 0.33951f)) + (_3386 * 0.04737f)))) * float(_3415);
    _3432 = (_3428 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3385 : (((_3384 * 0.0702f) + (_3385 * 0.91636f)) + (_3386 * 0.01345f)))) * float(_3416);
    _3434 = (_3428 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3386 : (((_3384 * 0.02062f) + (_3385 * 0.10958f)) + (_3386 * 0.8698f)))) * float(_3417);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3436 = _exposure3.w;
    _3439 = dot(float3(_3430, _3432, _3434), float3(0.212671f, 0.71516f, 0.072169f));
    _3440 = min((max(0.0005f, _3436) * 4096.0f), _3439);
    _3444 = max(1e-09f, _3439);
    _3445 = (_3440 * _3430) / _3444;
    _3446 = (_3440 * _3432) / _3444;
    _3447 = (_3440 * _3434) / _3444;
    _3449 = _renderParams2.z;
    if (or((_110 == 33), (_110 == 53))) {
      bool __branch_chain_3456;
      if (_3101) {
        __branch_chain_3456 = true;
      } else {
        _3459 = _moonDirection.y;
        if (_3100 > _3459) {
          __branch_chain_3456 = true;
        } else {
          __branch_chain_3456 = false;
        }
      }
      if (__branch_chain_3456) {
        _3462 = _sunDirection.x;
        _3463 = _sunDirection.z;
        _3468 = _3462;
        _3469 = _3100;
        _3470 = _3463;
      } else {
        _3465 = _moonDirection.x;
        _3466 = _moonDirection.z;
        _3468 = _3465;
        _3469 = _3459;
        _3470 = _3466;
      }
      _3475 = rsqrt(dot(float3(_170, _171, _172), float3(_170, _171, _172)));  // [sem: invLength]
      _3476 = _3475 * _170;
      _3477 = _3475 * _171;
      _3478 = _3475 * _172;
      _3482 = _170 - (_130 * 0.04f);
      _3483 = _171 - (_131 * 0.04f);
      _3484 = _172 - (_132 * 0.04f);
      _3488 = (_2416 - _2424) + _3482;
      _3489 = (_2417 - _2425) + _3483;
      _3490 = (_2419 - _2426) + _3484;
      _3494 = mad(_2439, _3490, mad(_2435, _3489, (_3488 * _2431))) + _2443;
      _3498 = mad(_2440, _3490, mad(_2436, _3489, (_3488 * _2432))) + _2444;
      _3509 = or(or(or((!(_3494 <= _2461)), (!(_3494 >= _2460))), (!(_3498 <= _2461))), (!(_3498 >= _2460)));
      _3517 = (_2416 - _2474) + _3482;
      _3518 = (_2417 - _2475) + _3483;
      _3519 = (_2419 - _2476) + _3484;
      _3523 = mad(_2489, _3519, mad(_2485, _3518, (_3517 * _2481))) + _2493;
      _3527 = mad(_2490, _3519, mad(_2486, _3518, (_3517 * _2482))) + _2494;
      _3538 = or(or(or((!(_3523 <= _2461)), (!(_3523 >= _2460))), (!(_3527 <= _2461))), (!(_3527 >= _2460)));
      _3540 = select(and(_3538, _3509), 0.0f, 0.001f);
      _3541 = select(_3538, select(_3509, 0.0f, _3494), _3523);
      _3542 = select(_3538, select(_3509, 0.0f, _3498), _3527);
      _3543 = select(_3538, select(_3509, 0.0f, (mad(_2441, _3490, mad(_2437, _3489, (_3488 * _2433))) + _2445)), (mad(_2491, _3519, mad(_2487, _3518, (_3517 * _2483))) + _2495));
      _3544 = select(_3538, select(_3509, -1, 1), 0);
      [branch]
      if (!(_3544 == -1)) {
        _3547 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3550 = (_3541 * _3547) + -0.5f;
        _3551 = (_3542 * _2459) + -0.5f;
        _3554 = (int)(floor(_3550));
        _3555 = (int)(floor(_3551));
        _3558 = (uint)((uint)(_3554)) + (uint)(1);
        _3559 = (uint)((uint)(_3555)) + (uint)(1);
        if (!or(((uint)_3554 > (uint)((int)((uint)(_3547)))), ((uint)_3555 > (uint)((int)((uint)(_2459)))))) {
          _3574 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3554, _3555, _3544, 0)))).x);
          _3575 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3558, _3555, _3544, 0)))).x);
          _3576 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3554, _3559, _3544, 0)))).x);
          _3577 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3558, _3559, _3544, 0)))).x);
        } else {
          _3574 = 0.0f;
          _3575 = 0.0f;
          _3576 = 0.0f;
          _3577 = 0.0f;
        }
        _3578 = (int)(_3544) << 2;
        _3580 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3578) + (int)(111)))];
        _3581 = _3580.x;
        _3582 = _3580.y;
        _3583 = _3580.z;
        _3584 = _3580.w;
        _3586 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3578) + (int)(112)))];
        _3587 = _3586.x;
        _3588 = _3586.y;
        _3589 = _3586.z;
        _3590 = _3586.w;
        _3592 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3578) + (int)(113)))];
        _3593 = _3592.x;
        _3594 = _3592.y;
        _3595 = _3592.z;
        _3596 = _3592.w;
        _3598 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3578) + (int)(114)))];
        _3599 = _3598.x;
        _3600 = _3598.y;
        _3601 = _3598.z;
        _3602 = _3598.w;
        _3603 = _3581 * _3541;
        _3607 = _3582 * _3541;
        _3611 = _3583 * _3541;
        _3615 = _3584 * _3541;
        _3618 = mad(_3596, _3574, mad(_3590, _3542, _3615)) + _3602;
        _3619 = (mad(_3593, _3574, mad(_3587, _3542, _3603)) + _3599) / _3618;
        _3620 = (mad(_3594, _3574, mad(_3588, _3542, _3607)) + _3600) / _3618;
        _3621 = (mad(_3595, _3574, mad(_3589, _3542, _3611)) + _3601) / _3618;
        _3622 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3624 = _3541 + (_3622 * 4.0f);
        _3640 = mad(_3596, _3575, mad(_3590, _3542, (_3584 * _3624))) + _3602;
        _3644 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3646 = _3542 - (_3644 * 2.0f);
        _3658 = mad(_3596, _3576, mad(_3590, _3646, _3615)) + _3602;
        _3662 = ((mad(_3593, _3576, mad(_3587, _3646, _3603)) + _3599) / _3658) - _3619;
        _3663 = ((mad(_3594, _3576, mad(_3588, _3646, _3607)) + _3600) / _3658) - _3620;
        _3664 = ((mad(_3595, _3576, mad(_3589, _3646, _3611)) + _3601) / _3658) - _3621;
        _3665 = ((mad(_3593, _3575, mad(_3587, _3542, (_3581 * _3624))) + _3599) / _3640) - _3619;
        _3666 = ((mad(_3594, _3575, mad(_3588, _3542, (_3582 * _3624))) + _3600) / _3640) - _3620;
        _3667 = ((mad(_3595, _3575, mad(_3589, _3542, (_3583 * _3624))) + _3601) / _3640) - _3621;
        _3670 = (_3664 * _3666) - (_3663 * _3667);
        _3673 = (_3662 * _3667) - (_3664 * _3665);
        _3676 = (_3663 * _3665) - (_3662 * _3666);
        _3678 = rsqrt(dot(float3(_3670, _3673, _3676), float3(_3670, _3673, _3676)));  // [sem: invLength]
        _3682 = frac(_3550);
        _3687 = (saturate(dot(float3(_3476, _3477, _3478), float3((_3670 * _3678), (_3673 * _3678), (_3676 * _3678)))) * 0.002f) + _3543;
        _3700 = saturate(exp2((_3574 - _3687) * 1.442695e+06f));  // [sem: expr_sat]
        _3702 = saturate(exp2((_3576 - _3687) * 1.442695e+06f));  // [sem: expr_sat]
        _3708 = ((saturate(exp2((_3575 - _3687) * 1.442695e+06f)) - _3700) * _3682) + _3700;
        // [sem: expr_sat]
        _3715 = saturate((((_3702 - _3708) + ((saturate(exp2((_3577 - _3687) * 1.442695e+06f)) - _3702) * _3682)) * frac(_3551)) + _3708);
        _3716 = _3574;
        _3717 = _3575;
        _3718 = _3576;
        _3719 = _3577;
      } else {
        _3715 = 1.0f;  // [sem: expr_sat]
        _3716 = 0.0f;
        _3717 = 0.0f;
        _3718 = 0.0f;
        _3719 = 0.0f;
      }
      _3723 = mad(_2722, _3484, mad(_2718, _3483, (_2714 * _3482))) + _2726;
      _3727 = mad(_2723, _3484, mad(_2719, _3483, (_2715 * _3482))) + _2727;
      _3731 = mad(_2724, _3484, mad(_2720, _3483, (_2716 * _3482))) + _2728;
      if (!or(or((!(_3723 <= _2744)), (!(_3723 >= _2743))), (!(_3727 <= _2744)))) {
        _3742 = and((_3731 >= -1.0f), and((_3727 >= _2743), (_3731 <= 1.0f)));
        _3750 = select(_3742, 1e-05f, _3540);
        _3751 = select(_3742, _3723, _3541);
        _3752 = select(_3742, _3727, _3542);
        _3753 = select(_3742, _3731, _3543);
        _3754 = select(_3742, 1, _3544);
        _3755 = ((int)(uint)(_3742));
      } else {
        _3750 = _3540;
        _3751 = _3541;
        _3752 = _3542;
        _3753 = _3543;
        _3754 = _3544;
        _3755 = 0;
      }
      _3759 = mad(_2778, _3484, mad(_2774, _3483, (_2770 * _3482))) + _2782;
      _3763 = mad(_2779, _3484, mad(_2775, _3483, (_2771 * _3482))) + _2783;
      _3767 = mad(_2780, _3484, mad(_2776, _3483, (_2772 * _3482))) + _2784;
      if (!or(or((!(_3759 <= _2744)), (!(_3759 >= _2743))), (!(_3763 <= _2744)))) {
        _3778 = and((_3767 >= -1.0f), and((_3763 >= _2743), (_3767 <= 1.0f)));
        _3786 = select(_3778, 1e-05f, _3750);
        _3787 = select(_3778, _3759, _3751);
        _3788 = select(_3778, _3763, _3752);
        _3789 = select(_3778, _3767, _3753);
        _3790 = select(_3778, 0, _3754);
        _3791 = select(_3778, 1, _3755);
      } else {
        _3786 = _3750;
        _3787 = _3751;
        _3788 = _3752;
        _3789 = _3753;
        _3790 = _3754;
        _3791 = _3755;
      }
      [branch]
      if (!(_3791 == 0)) {
        _3794 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3801 = (int)(floor((_3787 * _3794) + -0.5f));
        _3802 = (int)(floor((_3788 * _2742) + -0.5f));
        _3805 = (uint)((uint)(_3801)) + (uint)(1);
        _3806 = (uint)((uint)(_3802)) + (uint)(1);
        if (!or(((uint)_3801 > (uint)((int)((uint)(_3794)))), ((uint)_3802 > (uint)((int)((uint)(_2742)))))) {
          _3821 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3801, _3802, _3790, 0)))).x);
          _3822 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3805, _3802, _3790, 0)))).x);
          _3823 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3801, _3806, _3790, 0)))).x);
          _3824 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3805, _3806, _3790, 0)))).x);
        } else {
          _3821 = _3716;
          _3822 = _3717;
          _3823 = _3718;
          _3824 = _3719;
        }
        bool __branch_chain_3820;
        if (_3101) {
          __branch_chain_3820 = true;
        } else {
          _3827 = _moonDirection.y;
          if (_3100 > _3827) {
            __branch_chain_3820 = true;
          } else {
            __branch_chain_3820 = false;
          }
        }
        if (__branch_chain_3820) {
          _3830 = _sunDirection.x;
          _3831 = _sunDirection.z;
          _3836 = _3830;
          _3837 = _3100;
          _3838 = _3831;
        } else {
          _3833 = _moonDirection.x;
          _3834 = _moonDirection.z;
          _3836 = _3833;
          _3837 = _3827;
          _3838 = _3834;
        }
        _3844 = (_3786 - (saturate(-0.0f - dot(float3(_3836, _3837, _3838), float3(_3476, _3477, _3478))) * 0.0001f)) + _3789;
        _3857 = min(((float)((bool)(_3821 > _3844))), min(min(((float)((bool)(_3822 > _3844))), ((float)((bool)(_3823 > _3844)))), ((float)((bool)(_3824 > _3844)))));
      } else {
        _3857 = _3715;
      }
      _3858 = _3001 + _3482;
      _3859 = _3002 + _3483;
      _3860 = _3003 + _3484;
      _3864 = mad(_3016, _3860, mad(_3012, _3859, (_3858 * _3008))) + _3020;
      _3868 = mad(_3017, _3860, mad(_3013, _3859, (_3858 * _3009))) + _3021;
      _3872 = mad(_3018, _3860, mad(_3014, _3859, (_3858 * _3010))) + _3022;
      if (saturate(_3864) == _3864) {
        if (and((_3872 >= 0.0001f), and((_3872 <= 1.0f), (saturate(_3868) == _3868)))) {
          _3887 = frac((_3864 * 1024.0f) + -0.5f);
          _3891 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3864, _3868));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3896 = _3872 + -0.005f;
          _3901 = select((_3891.w > _3896), 1.0f, 0.0f);
          _3903 = select((_3891.x > _3896), 1.0f, 0.0f);
          _3910 = ((select((_3891.z > _3896), 1.0f, 0.0f) - _3901) * _3887) + _3901;
          // [sem: expr_sat]
          _3916 = saturate((((((select((_3891.y > _3896), 1.0f, 0.0f) - _3903) * _3887) + _3903) - _3910) * frac((_3868 * 1024.0f) + -0.5f)) + _3910);
        } else {
          _3916 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3916 = 1.0f;  // [sem: expr_sat]
      }
      // [sem: _3__36__0__0__g_baseColor_load]
      _3922 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_74)) << 1)) | (int)(_86 & 1)), ((int)((int)((uint)((uint)(_75)) << 1)) | (int)(((uint)((uint)(_86)) >> 1) & 1)), 0));
      _3928 = ((float)((uint)((uint)(((uint)((uint)(_3922.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3931 = ((float)((uint)((uint)(_3922.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3935 = ((float)((uint)((uint)(((uint)((uint)(_3922.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3936 = _3928 * _3928;
      _3937 = _3931 * _3931;
      _3938 = _3935 * _3935;
      bool __defer_3915_3958 = false;
      if (_3101) {
        __defer_3915_3958 = true;
      } else {
        _3956 = _moonDirection.y;
        if (_3100 > _3956) {
          __defer_3915_3958 = true;
        } else {
          _3991 = _precomputedAmbient7.w;
          _3993 = _underwaterLightExtinction;
          if (!(_3993 == 0.0f)) {
            _3996 = _atmosphereSeaBaseline;
            _3998 = _underwaterExtinctionStartDepth;
            _4000 = _underwaterExtinctionEndDepth;
            _4005 = saturate(((_3996 - _2417) - _3998) / (_4000 - _3998));  // [sem: expr_sat]
          } else {
            _4005 = 0.0f;  // [sem: expr_sat]
          }
          _4007 = _underwatertExtinctionScale.x;
          _4012 = _exposure0.x;
          _4014 = _inverseExposureBoostMax;
          _4020 = _moonDirection.x;
          _4021 = _moonDirection.z;
          _4022 = _sunDirection.x;
          _4023 = _sunDirection.z;
          _4029 = ((exp2(((-0.0f - ((_3993 * _4005) * _4007)) / min(_4014, max(1.0f, _4012))) * 1.442695f) * _3991) * (0.5f - (dot(float3(_4022, _3100, _4023), float3(_4020, _3956, _4021)) * 0.5f)));
        }
      }
      if (__defer_3915_3958) {
        _3960 = _precomputedAmbient7.y;
        _3962 = _underwaterLightExtinction;
        if (!(_3962 == 0.0f)) {
          _3965 = _atmosphereSeaBaseline;
          _3967 = _underwaterExtinctionStartDepth;
          _3969 = _underwaterExtinctionEndDepth;
          _3974 = saturate(((_3965 - _2417) - _3967) / (_3969 - _3967));  // [sem: expr_sat]
        } else {
          _3974 = 0.0f;  // [sem: expr_sat]
        }
        _3976 = _underwatertExtinctionScale.x;
        _3981 = _exposure0.x;
        _3983 = _inverseExposureBoostMax;
        _4029 = (exp2(((-0.0f - ((_3962 * _3974) * _3976)) / min(_3983, max(1.0f, _3981))) * 1.442695f) * _3960);
      }
      _4030 = _2416 + _170;
      _4032 = (_3195 + _2417) + _171;
      _4033 = _2419 + _172;
      _4039 = sqrt(((_4033 * _4033) + (_4030 * _4030)) + (_4032 * _4032));
      _4044 = dot(float3((_4030 / _4039), (_4032 / _4039), (_4033 / _4039)), float3(_3468, _3469, _3470));
      _4047 = min(max(((_4039 - _3195) / _3209), 16.0f), _3211);
      _4054 = max(_4047, 0.0f);
      _4060 = (-0.0f - sqrt((_4054 + _3222) * _4054)) / (_4054 + _3195);
      if (_4044 > _4060) {
        _4083 = ((exp2(log2(saturate((_4044 - _4060) / (1.0f - _4060))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _4083 = ((exp2(log2(saturate((_4060 - _4044) / (_4060 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _4086 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4047 + -16.0f) / _3215)) * 0.5f) * 0.96875f) + 0.015625f), _4083), 0.0f);
      _4090 = (_3276 * _3275) * _4086.y;
      _4100 = exp2((_4090 + (_4086.x * _3284)) * -1.442695f);
      _4101 = exp2((_4090 + (_4086.x * _3287)) * -1.442695f);
      _4102 = exp2((_4090 + (_4086.x * _3290)) * -1.442695f);
      _4121 = sqrt((_172 * _172) + (_170 * _170));
      _4127 = (_3319 - (max(((_4121 * _4121) + -400000.0f), 0.0f) * 1e-06f)) - _2417;
      _4137 = _4127 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3469 > 0.0f))) - (int)((int)(uint)((int)(_3469 < 0.0f)))))) * 0.5f)) * _3333);
      if (_171 < _4127) {
        _4140 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3468, _3469, _3470));
        _4146 = select((abs(_4140) < 1e-08f), 1e+08f, ((_4137 - dot(float3(0.0f, 1.0f, 0.0f), float3(_170, _171, _172))) / _4140));
        _4152 = ((_4146 * _3468) + _170);
        _4153 = _4137;
        _4154 = ((_4146 * _3470) + _172);
      } else {
        _4152 = _170;
        _4153 = _171;
        _4154 = _172;
      }
      _4168 = saturate(abs(_3469) * 4.0f);  // [sem: expr_sat]
      _4170 = (_4168 * _4168) * exp2((_3368 * _3367) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4152 * 5e-05f) + 0.5f), ((_4153 - _4127) / _3333), ((_4154 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4177 = ((1.0f - _4170) * saturate(((_171 - _3333) - _4127) * 0.1f)) + _4170;
      _4178 = _4177 * (((_4101 * 0.33951f) + (_4100 * 0.61312f)) + (_4102 * 0.04737f));
      _4179 = _4177 * (((_4101 * 0.91636f) + (_4100 * 0.0702f)) + (_4102 * 0.01345f));
      _4180 = _4177 * (((_4101 * 0.10958f) + (_4100 * 0.02062f)) + (_4102 * 0.8698f));
      _4196 = ((max(0.0f, (0.3f - dot(float3(_130, _131, _132), float3(_3468, _3469, _3470)))) * 0.15734209f) * saturate(min(_3857, _3916))) * _4029;
      // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
      // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
      if (PURKINJE_EFFECT == 1.f) {
        float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
            float3(_4178, _4179, _4180), _sunDirection.y,
            (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
            DIRECT_LIGHT_MATRIX_FIX != 0.f);
        _4178 = _rndx_purkinje_light.x;
        _4179 = _rndx_purkinje_light.y;
        _4180 = _rndx_purkinje_light.z;
      }
      // RenoDX: <<< [Patch: PurkinjeDirectLight]
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
      _4207 = (((_4196 * (((_3936 * 0.61312f) + (_3937 * 0.33951f)) + (_3938 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4178 : (((_4178 * 0.61312f) + (_4179 * 0.33951f)) + (_4180 * 0.04737f)))) + _3445);
      _4208 = (((_4196 * (((_3936 * 0.0702f) + (_3937 * 0.91636f)) + (_3938 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4179 : (((_4178 * 0.0702f) + (_4179 * 0.91636f)) + (_4180 * 0.01345f)))) + _3446);
      _4209 = (((_4196 * (((_3936 * 0.02062f) + (_3937 * 0.10958f)) + (_3938 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4180 : (((_4178 * 0.02062f) + (_4179 * 0.10958f)) + (_4180 * 0.8698f)))) + _3447);
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _4207 = _3445;
      _4208 = _3446;
      _4209 = _3447;
    }
    _4210 = (_3449 * _2410) * _4207;
    _4211 = (_3449 * _2411) * _4208;
    _4212 = (_3449 * _2412) * _4209;
    _4216 = _4210 + _2321;
    _4217 = _4211 + _2322;
    _4218 = _4212 + _2323;
    _4229 = _2331;
    _4230 = (((max(_2321, _4210) - _4216) * _2333) + _4216);
    _4231 = (((max(_2322, _4211) - _4217) * _2333) + _4217);
    _4232 = (((max(_2323, _4212) - _4218) * _2333) + _4218);
  } else {
    _4229 = 1000.0f;
    _4230 = _2321;
    _4231 = _2322;
    _4232 = _2323;
  }
  if (!_1014) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_74, _75)] = float4(_203, _204, _205, select((_4229 <= 0.0f), 1000.0f, _4229));
  }
  if (and((_4229 > 128.0f), (dot(float3(_4230, _4231, _4232), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f))) {
    _4243 = 1;
    while(true) {
      _4245 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4243) + (int)(20)))];
      _4246 = _4245.x;
      _4247 = _4245.y;
      _4248 = _4245.z;
      _4249 = _4245.w;
      _4263 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4264 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4265 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4243) + (int)(36)))];
      _4274 = _4273.x;
      _4275 = _4273.y;
      _4276 = _4273.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4276 = RenoDXSurfelVoxelJitter(float3(((_4263 + _2337) * _4249) + _4274, ((_4264 + _2338) * _4249) + _4275, ((_4265 + _2339) * _4249) + _4276), float2(_76, _77), _183, _frameNumber.x);
      _4283 = (int)(floor(_rndx_surfel_jitter_4276.x));
      _4284 = (int)(floor(_rndx_surfel_jitter_4276.y));
      _4285 = (int)(floor(_rndx_surfel_jitter_4276.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4283 >= (int)((int)(_4246 + -63.0f))), ((int)_4283 < (int)((int)(_4246 + 63.0f)))), and(((int)_4284 >= (int)((int)(_4247 + -31.0f))), ((int)_4284 < (int)((int)(_4247 + 31.0f))))), and(((int)_4285 >= (int)((int)(_4248 + -63.0f))), ((int)_4285 < (int)((int)(_4248 + 63.0f)))))) {
        _4298 = (int)(_4243) + (int)(1);
        if ((uint)_4298 < (uint)8) {
          _4243 = _4298;
          continue;
        } else {
          _4301 = -10000;
        }
      } else {
        _4301 = _4243;
      }
      break;
      break;
    }
    if (!((uint)_4301 > (uint)3)) {
      _4305 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4306 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4307 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4312 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4313 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4314 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4321 = 1.0f / ((float)((uint)((uint)(1) << (_4301 & 31))));
      _4325 = frac(((_4307 * _2339) + _4314) * _4321);
      // [sem: expr_sat]
      _4342 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4305 * _2337) + _4312) * _4321), (((_4306 * _2338) + _4313) * _4321), (((((float)((uint)((uint)((uint)(_4301)) * (uint)(66)))) + 1.0f) + ((select((_4325 < 0.0f), 1.0f, 0.0f) + _4325) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4342 = 1.0f;  // [sem: expr_sat]
    }
    _4344 = _renderParams.w;
    _4345 = _4344 * _4342;
    _4346 = (_1006 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4354 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4346, (-0.0f - _209), _1201), select(_4346, _210, _1202), select(_4346, (-0.0f - _211), _1203)), 4.0f);
    _4368 = ((_4345 * select(_4346, 0.03125f, _1003)) * _4354.x);
    _4369 = ((_4345 * select(_4346, 0.03125f, _1004)) * _4354.y);
    _4370 = ((_4345 * select(_4346, 0.03125f, _1005)) * _4354.z);
  } else {
    _4368 = _4230;
    _4369 = _4231;
    _4370 = _4232;
  }
  _4372 = _renderParams2.y;
  _4377 = saturate(1.0f - saturate(_2324));  // [sem: expr_sat]
  _4378 = _renderParams2.w;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4384 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_209, _210, _211), 4.0f);
  _4389 = _renderParams.w;
  _4390 = _4389 * ((_4378 + _4377) - (_4378 * _4377));
  _4391 = _4390 * _4384.x;
  _4392 = _4390 * _4384.y;
  _4393 = _4390 * _4384.z;
  _4395 = _exposure3.w;
  _4398 = dot(float3(_4391, _4392, _4393), float3(0.212671f, 0.71516f, 0.072169f));
  _4399 = min((max(0.01f, _4395) * 2048.0f), _4398);
  _4403 = max(1e-09f, _4398);
  // RenoDX: >>> [Patch: BounceLightFlashClamp] [Version: 2.05.00]
  // Description: Bounce Light Flash Clamp row: a single very bright bounce hit is limited in luminance to the cap
  // the sky term already has (max(0.01, exposure) x 2048) before the inverse-PDF weight, so one lucky ray does not
  // light a dark room for a frame. Off (Vanilla) performs no work.
  if (BOUNCE_FLASH_CLAMP == 1.f) {
    const float rndx_cap = max(0.01f, _4395) * 2048.0f;
    const float rndx_l = dot(float3(_4368, _4369, _4370), float3(0.212671f, 0.71516f, 0.072169f));
    const float rndx_k = min(1.0f, rndx_cap / max(1e-9f, rndx_l));
    _4368 *= rndx_k;
    _4369 *= rndx_k;
    _4370 *= rndx_k;
  }
  // RenoDX: <<< [Patch: BounceLightFlashClamp]
  _4413 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_74, _75, 0))).x) * 2.0f;
  _4414 = _4413 * (((_4399 * _4391) / _4403) + (_4372 * _4368));
  _4415 = _4413 * (((_4399 * _4392) / _4403) + (_4372 * _4369));
  _4416 = _4413 * (((_4399 * _4393) / _4403) + (_4372 * _4370));
  _4417 = _renderParams.y;
  if (!(_4417 == 0.0f)) {
    _4421 = saturate(dot(float3(_130, _131, _132), float3(_209, _210, _211)));  // [sem: expr_sat]
    _4426 = (_4421 * _4414);
    _4427 = (_4421 * _4415);
    _4428 = (_4421 * _4416);
  } else {
    _4426 = _4414;
    _4427 = _4415;
    _4428 = _4416;
  }
  if (and(or(((_106 & 126) == 96), (_110 == 98)), (_175 < 1000.0f))) {
    _4437 = _frameNumber.x;
    _4438 = (float)((uint)((uint)(_4437)));
    _4449 = (frac(((_4438 * 92.0f) + _76) * 0.0078125f) * 128.0f) + -64.34062f;
    _4450 = (frac(((_4438 * 71.0f) + _77) * 0.0078125f) * 128.0f) + -72.46562f;
    _4455 = frac(dot(float3((_4449 * _4449), (_4450 * _4450), (_4450 * _4449)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _4462 = (float)((uint)((uint)(((int)((uint)((uint)(_4437)) * (uint)(91))) & 15)));
    _4473 = (int)min((uint)(15), (uint)(((int)((uint)(frac(frac(dot(float2(((_4462 * 32.665f) + _76), ((_4462 * 11.815f) + _77)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 16.0f)))));
    _4486 = 0.27749997f / ((((float)((uint)((uint)(reversebits(_4473) ^ ((int)((uint)(_4455 * 2.8747837e+08f))))))) * 3.958121e-10f) + 0.14999998f);
    _4487 = frac((((float)((uint)((uint)(_4473)))) * 0.0625f) + (((float)((uint)((uint)(((int)((uint)(_4455 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
    _4490 = saturate((_4486 * _4486) * -0.58823526f);  // [sem: expr_sat]
    _4493 = sqrt(1.0f - (_4490 * _4490));
    _4496 = cos(_4487) * _4493;
    _4497 = sin(_4487) * _4493;
    _4499 = -0.0f - _131;
    _4502 = select((_132 <= -0.0f), 1.0f, -1.0f);
    _4504 = 1.0f / (_4502 - _132);
    _4505 = -0.0f - _4504;
    _4507 = (_130 * _4505) * _131;
    _4508 = _4502 * _130;
    _4517 = mad(_4490, (-0.0f - _130), mad(_4497, _4507, ((((_4508 * _130) * _4505) + 1.0f) * _4496)));
    _4521 = mad(_4490, _4499, mad(_4497, (((_131 * _4499) * _4504) + _4502), ((_4496 * _4502) * _4507)));
    _4524 = mad(_4490, (-0.0f - _132), mad(_4497, _131, (_4508 * _4496)));
    _4526 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _4529 = ((frac(frac(dot(float2(_76, _77), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * _4526;
    _4531 = 0;
    while(true) {
      _4533 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4531) + (int)(20)))];
      _4534 = _4533.x;
      _4535 = _4533.y;
      _4536 = _4533.z;
      _4537 = _4533.w;
      _4551 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4552 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4553 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4561 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4531) + (int)(36)))];
      _4562 = _4561.x;
      _4563 = _4561.y;
      _4564 = _4561.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4565 = RenoDXSurfelVoxelJitter(float3(((_4551 + _170) * _4537) + _4562, ((_4552 + _171) * _4537) + _4563, ((_4553 + _172) * _4537) + _4564), float2(_76, _77), _183, _frameNumber.x);
      _4571 = (int)(floor(_rndx_surfel_jitter_4565.x));
      _4572 = (int)(floor(_rndx_surfel_jitter_4565.y));
      _4573 = (int)(floor(_rndx_surfel_jitter_4565.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4571 >= (int)((int)(_4534 + -63.0f))), ((int)_4571 < (int)((int)(_4534 + 63.0f)))), and(((int)_4572 >= (int)((int)(_4535 + -31.0f))), ((int)_4572 < (int)((int)(_4535 + 31.0f))))), and(((int)_4573 >= (int)((int)(_4536 + -63.0f))), ((int)_4573 < (int)((int)(_4536 + 63.0f)))))) {
        _4586 = (int)(_4531) + (int)(1);
        if ((uint)_4586 < (uint)8) {
          _4531 = _4586;
          continue;
        } else {
          _4589 = -10000;
        }
      } else {
        _4589 = _4531;
      }
      break;
      break;
    }
    if (!or((_4589 == -10000), ((int)_4589 > (int)4))) {
      _4601 = max(0.05f, (_4526 * 0.05f));
      _4603 = 0;
      _4604 = 1.0f;
      _4605 = 0.0f;
      _4606 = 0.0f;
      _4607 = 0.0f;
      _4608 = 0.05f;
      _4609 = ((_4529 * _4524) + _172);
      _4610 = ((_4529 * _4521) + _171);
      _4611 = ((_4529 * _4517) + _170);
      [loop]
      do {
        _4613 = 0;
        int __loop_exit_4612 = -1;
        while(true) {
          _4615 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4613) + (int)(20)))];
          _4616 = _4615.x;
          _4617 = _4615.y;
          _4618 = _4615.z;
          _4619 = _4615.w;
          _4624 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _4625 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _4626 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _4634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4613) + (int)(36)))];
          _4635 = _4634.x;
          _4636 = _4634.y;
          _4637 = _4634.z;
          _4638 = ((_4624 + _4611) * _4619) + _4635;
          _4639 = ((_4625 + _4610) * _4619) + _4636;
          _4640 = ((_4626 + _4609) * _4619) + _4637;
          bool __defer_4612_4655 = false;
          if (!(and((_4640 >= (_4618 + -63.0f)), and((_4638 >= (_4616 + -63.0f)), (_4639 >= (_4617 + -31.0f))))) || ((and((_4640 >= (_4618 + -63.0f)), and((_4638 >= (_4616 + -63.0f)), (_4639 >= (_4617 + -31.0f))))) && (!(and((_4640 < (_4618 + 63.0f)), and((_4638 < (_4616 + 63.0f)), (_4639 < (_4617 + 31.0f)))))))) {
            __defer_4612_4655 = true;
          } else {
            __loop_exit_4612 = 0;
            break;
          }
          if (__defer_4612_4655) {
            _4656 = (int)(_4613) + (int)(1);
            if ((int)_4656 < (int)8) {
              _4613 = _4656;
              continue;
            } else {
              _5032 = _4607;
              _5033 = _4606;
              _5034 = _4605;
              _5035 = 0.0f;
            }
          }
          break;
        }
        if (__loop_exit_4612 == 0) {
          if ((uint)_4613 > (uint)3) {
            _5027 = _4607;
            _5028 = _4606;
            _5029 = _4605;
            _5030 = 0.0f;
            _5032 = _5027;
            _5033 = _5028;
            _5034 = _5029;
            _5035 = _5030;
          } else {
            _4662 = 0;
            int __loop_exit_4661 = -1;
            while(true) {
              _4664 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4662) + (int)(20)))];
              _4665 = _4664.x;
              _4666 = _4664.y;
              _4667 = _4664.z;
              _4668 = _4664.w;
              _4682 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4683 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4684 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4692 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4662) + (int)(36)))];
              _4693 = _4692.x;
              _4694 = _4692.y;
              _4695 = _4692.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_4696 = RenoDXSurfelVoxelJitterInPlane(float3(((_4682 + _4611) * _4668) + _4693, ((_4683 + _4610) * _4668) + _4694, ((_4684 + _4609) * _4668) + _4695), float2(_76, _77), _183, _frameNumber.x, float3(_4517, _4521, _4524));
              _4702 = (int)(floor(_rndx_surfel_jitter_4696.x));
              _4703 = (int)(floor(_rndx_surfel_jitter_4696.y));
              _4704 = (int)(floor(_rndx_surfel_jitter_4696.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_4702 >= (int)((int)(_4665 + -63.0f))), ((int)_4702 < (int)((int)(_4665 + 63.0f)))), and(((int)_4703 >= (int)((int)(_4666 + -31.0f))), ((int)_4703 < (int)((int)(_4666 + 31.0f))))), and(((int)_4704 >= (int)((int)(_4667 + -63.0f))), ((int)_4704 < (int)((int)(_4667 + 63.0f)))))) {
                __loop_exit_4661 = 0;
                break;
              } else {
                _4717 = (int)(_4662) + (int)(1);
                if ((uint)_4717 < (uint)8) {
                  _4662 = _4717;
                  continue;
                } else {
                  _4725 = -10000;
                  _4726 = -10000;
                  _4727 = -10000;
                  _4728 = -10000;
                }
              }
              __loop_exit_4661 = 1;
              break;
              break;
            }
            if (__loop_exit_4661 == 0) {
              _4725 = (_4702 & 127);
              _4726 = (_4703 & 63);
              _4727 = (_4704 & 127);
              _4728 = _4662;
            }
            if (and(((uint)_4728 < (uint)6), ((int)_4728 < (int)6))) {
              _4739 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4725, _4726, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4728)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4727)))), 0)))).x) & 4194303;
              if (and((_4739 != 0), ((uint)((int)(_4739) + (int)(4)) < (uint)3145729))) {
                _4748 = (float)((int)((int)((uint)(1) << (_4728 & 31))));
                if (!((uint)_4728 > (uint)7)) {
                  _4751 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                  _4752 = _4751 * _4748;
                  _4754 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4728)) + (uint)(20)))];
                  _4755 = _4754.x;
                  _4756 = _4754.y;
                  _4757 = _4754.z;
                  _4783 = (((_4755 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4725) + (int)(64))) - (uint)((uint)((int)(_4755))))) & 127)))) * _4752);
                  _4784 = (((_4756 + -31.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4726) + (int)(32))) - (uint)((uint)((int)(_4756))))) & 63)))) * _4752);
                  _4785 = (((_4757 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4727) + (int)(64))) - (uint)((uint)((int)(_4757))))) & 127)))) * _4752);
                } else {
                  _4783 = 0.0f;
                  _4784 = 0.0f;
                  _4785 = 0.0f;
                }
                _4787 = _viewPos.x;
                _4788 = _viewPos.y;
                _4789 = _viewPos.z;
                _4791 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _4792 = _4791 * _4748;
                _4794 = 0.0f;
                _4795 = 0.0f;
                _4796 = 0.0f;
                _4797 = 0.0f;
                _4798 = 0;
                while(true) {
                  _4800 = (int)((int)(_4739) + (int)(-1)) + (int)(_4798);
                  _4803 = __3__37__0__0__g_surfelDataBuffer[_4800]._baseColor;
                  _4805 = __3__37__0__0__g_surfelDataBuffer[_4800]._normal;
                  _4808 = __3__37__0__0__g_surfelDataBuffer[_4800]._radius;
                  if (!(_4803 == 0)) {
                    _4811 = __3__37__0__0__g_surfelDataBuffer[_4800]._radiance.z;
                    _4812 = __3__37__0__0__g_surfelDataBuffer[_4800]._radiance.y;
                    _4813 = __3__37__0__0__g_surfelDataBuffer[_4800]._radiance.x;
                    _4819 = (float)((uint)((uint)(_4803 & 255)));
                    _4820 = (float)((uint)((uint)(((uint)((uint)(_4803)) >> 8) & 255)));
                    _4821 = (float)((uint)((uint)(((uint)((uint)(_4803)) >> 16) & 255)));
                    _4846 = select(((_4819 * 0.003921569f) < 0.04045f), (_4819 * 0.000303527f), exp2(log2((_4819 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4847 = select(((_4820 * 0.003921569f) < 0.04045f), (_4820 * 0.000303527f), exp2(log2((_4820 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4848 = select(((_4821 * 0.003921569f) < 0.04045f), (_4821 * 0.000303527f), exp2(log2((_4821 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4860 = (((float)((uint)((uint)(_4805 & 255)))) * 0.007874016f) + -1.0f;
                    _4861 = (((float)((uint)((uint)(((uint)((uint)(_4805)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _4862 = (((float)((uint)((uint)(((uint)((uint)(_4805)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _4864 = rsqrt(dot(float3(_4860, _4861, _4862), float3(_4860, _4861, _4862)));  // [sem: invLength]
                    _4866 = ((_4805 & 16777215) == 0);
                    _4870 = (_4792 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_4808 & 255))));
                    if (!or(or(or((_4813 < 0.0h), or((_4846 > 1.1f), (_4846 < 0.0f))), or((_4812 < 0.0h), or((_4847 > 1.1f), (_4847 < 0.0f)))), or((_4811 < 0.0h), or((_4848 > 1.1f), (_4848 < 0.0f))))) {
                      _4907 = -0.0f - _4524;
                      _4910 = -0.0f - _4521;
                      _4913 = -0.0f - _4517;
                      _4941 = ((_4783 - _4611) - _4787) + (((((float)((uint)((uint)((uint)((uint)(_4803)) >> 24)))) * 0.003937008f) + -0.5f) * _4792);
                      _4944 = ((_4784 - _4610) - _4788) + (((((float)((uint)((uint)((uint)((uint)(_4805)) >> 24)))) * 0.003937008f) + -0.5f) * _4792);
                      _4947 = ((_4785 - _4609) - _4789) + (((((float)((uint16_t)((int16_t)((uint16_t)(_4808) >> 8)))) * 0.003937008f) + -0.5f) * _4792);
                      _4948 = dot(float3(_4941, _4944, _4947), float3(_4913, _4910, _4907));
                      _4952 = _4941 - (_4948 * _4913);
                      _4953 = _4944 - (_4948 * _4910);
                      _4954 = _4947 - (_4948 * _4907);
                      _4965 = select(((int)_4728 > (int)5), 1.0f, (((float)((bool)(dot(float3(_4952, _4953, _4954), float3(_4952, _4953, _4954)) < ((_4870 * _4870) * 64.0f)))) * saturate((saturate(dot(float3(_4913, _4910, _4907), float3(select(_4866, _4913, (_4864 * _4860)), select(_4866, _4910, (_4864 * _4861)), select(_4866, _4907, (_4864 * _4862))))) + -0.03125f) * 1.032258f)));
                      _4972 = _4794 - ((min(0.0f, (-0.0f - float(_4813))) * (((_4847 * 0.33951f) + (_4846 * 0.61312f)) + (_4848 * 0.04737f))) * _4965);
                      _4973 = _4795 - ((min(0.0f, (-0.0f - float(_4812))) * (((_4847 * 0.91636f) + (_4846 * 0.0702f)) + (_4848 * 0.01345f))) * _4965);
                      _4974 = _4796 - ((min(0.0f, (-0.0f - float(_4811))) * (((_4847 * 0.10958f) + (_4846 * 0.02062f)) + (_4848 * 0.8698f))) * _4965);
                      _4975 = _4965 + _4797;
                      _4976 = (int)(_4798) + (int)(1);
                      if ((uint)_4976 < (uint)4) {
                        _4794 = _4972;
                        _4795 = _4973;
                        _4796 = _4974;
                        _4797 = _4975;
                        _4798 = _4976;
                        continue;
                      } else {
                        _4979 = _4972;
                        _4980 = _4973;
                        _4981 = _4974;
                        _4982 = _4975;
                      }
                    } else {
                      _4979 = _4794;
                      _4980 = _4795;
                      _4981 = _4796;
                      _4982 = _4797;
                    }
                  } else {
                    _4979 = _4794;
                    _4980 = _4795;
                    _4981 = _4796;
                    _4982 = _4797;
                  }
                  break;
                  break;
                }
                if (_4982 > 0.0f) {
                  _4985 = 1.0f / _4982;
                  _4999 = (-0.0f - min(0.0f, (-0.0f - (_4979 * _4985))));
                  _5000 = (-0.0f - min(0.0f, (-0.0f - (_4980 * _4985))));
                  _5001 = (-0.0f - min(0.0f, (-0.0f - (_4981 * _4985))));
                } else {
                  _4999 = _4979;
                  _5000 = _4980;
                  _5001 = _4981;
                }
              } else {
                _4999 = 0.0f;
                _5000 = 0.0f;
                _5001 = 0.0f;
              }
            } else {
              _4999 = 0.0f;
              _5000 = 0.0f;
              _5001 = 0.0f;
            }
            _5002 = _4604 * 0.31830987f;
            _5006 = (_4999 * _5002) + _4607;
            _5007 = (_5000 * _5002) + _4606;
            _5008 = (_5001 * _5002) + _4605;
            _5011 = exp2(_4601 * -28.8539f) * _4604;
            if (_5011 < 0.050000012f) {
              _5027 = _5006;
              _5028 = _5007;
              _5029 = _5008;
              _5030 = _4608;
              _5032 = _5027;
              _5033 = _5028;
              _5034 = _5029;
              _5035 = _5030;
            } else {
              _5014 = _4608 + _4601;
              _5018 = _4611 + (_4601 * _4517);
              _5019 = _4610 + (_4601 * _4521);
              _5020 = _4609 + (_4601 * _4524);
              _5021 = (int)(_4603) + (int)(1);
              if (and(((uint)_5021 < (uint)32), (_5014 < 32.0f))) {
                _4603 = _5021;
                _4604 = _5011;
                _4605 = _5008;
                _4606 = _5007;
                _4607 = _5006;
                _4608 = _5014;
                _4609 = _5020;
                _4610 = _5019;
                _4611 = _5018;
                continue;
              } else {
                _5027 = _5006;
                _5028 = _5007;
                _5029 = _5008;
                _5030 = 0.0f;
                _5032 = _5027;
                _5033 = _5028;
                _5034 = _5029;
                _5035 = _5030;
              }
            }
          }
        }
        break;
      } while (true);
    } else {
      _5032 = 0.0f;
      _5033 = 0.0f;
      _5034 = 0.0f;
      _5035 = 0.0f;
    }
    if (_5035 > 0.0f) {
      _5047 = (_5035 * _4517) + _170;
      _5048 = (_5035 * _4521) + _171;
      _5049 = (_5035 * _4524) + _172;
      _5051 = _sunDirection.y;
      _5052 = (_5051 > 0.0f);
      bool __branch_chain_5043;
      if (_5052) {
        __branch_chain_5043 = true;
      } else {
        _5055 = _moonDirection.y;
        if (_5051 > _5055) {
          __branch_chain_5043 = true;
        } else {
          __branch_chain_5043 = false;
        }
      }
      if (__branch_chain_5043) {
        _5058 = _sunDirection.x;
        _5059 = _sunDirection.z;
        _5064 = _5058;
        _5065 = _5051;
        _5066 = _5059;
      } else {
        _5061 = _moonDirection.x;
        _5062 = _moonDirection.z;
        _5064 = _5061;
        _5065 = _5055;
        _5066 = _5062;
      }
      bool __defer_5063_5071 = false;
      if (_5052) {
        __defer_5063_5071 = true;
      } else {
        _5069 = _moonDirection.y;
        if (_5051 > _5069) {
          __defer_5063_5071 = true;
        } else {
          _5107 = _precomputedAmbient7.w;
          _5109 = _underwaterLightExtinction;
          if (!(_5109 == 0.0f)) {
            _5113 = _atmosphereSeaBaseline;
            _5115 = _viewPos.y;
            _5116 = _underwaterExtinctionStartDepth;
            _5119 = _underwaterExtinctionEndDepth;
            _5124 = saturate(((_5113 - _5116) - _5115) / (_5119 - _5116));  // [sem: expr_sat]
          } else {
            _5124 = 0.0f;  // [sem: expr_sat]
          }
          _5126 = _underwatertExtinctionScale.x;
          _5131 = _exposure0.x;
          _5133 = _inverseExposureBoostMax;
          _5139 = _moonDirection.x;
          _5140 = _moonDirection.z;
          _5141 = _sunDirection.x;
          _5142 = _sunDirection.z;
          _5148 = ((exp2(((-0.0f - ((_5109 * _5124) * _5126)) / min(_5133, max(1.0f, _5131))) * 1.442695f) * _5107) * (0.5f - (dot(float3(_5141, _5051, _5142), float3(_5139, _5069, _5140)) * 0.5f)));
        }
      }
      if (__defer_5063_5071) {
        _5073 = _precomputedAmbient7.y;
        _5075 = _underwaterLightExtinction;
        if (!(_5075 == 0.0f)) {
          _5079 = _atmosphereSeaBaseline;
          _5081 = _viewPos.y;
          _5082 = _underwaterExtinctionStartDepth;
          _5085 = _underwaterExtinctionEndDepth;
          _5090 = saturate(((_5079 - _5082) - _5081) / (_5085 - _5082));  // [sem: expr_sat]
        } else {
          _5090 = 0.0f;  // [sem: expr_sat]
        }
        _5092 = _underwatertExtinctionScale.x;
        _5097 = _exposure0.x;
        _5099 = _inverseExposureBoostMax;
        _5148 = (exp2(((-0.0f - ((_5075 * _5090) * _5092)) / min(_5099, max(1.0f, _5097))) * 1.442695f) * _5073);
      }
      _5150 = _earthRadius;
      _5152 = _viewPos.x;
      _5153 = _viewPos.y;
      _5154 = _viewPos.z;
      _5155 = _5152 + _5047;
      _5157 = (_5150 + _5048) + _5153;
      _5158 = _5154 + _5049;
      _5164 = sqrt(((_5155 * _5155) + (_5157 * _5157)) + (_5158 * _5158));
      _5169 = dot(float3((_5155 / _5164), (_5157 / _5164), (_5158 / _5164)), float3(_5064, _5065, _5066));
      _5171 = _atmosphereThickness;
      _5175 = min(max(((_5164 - _5150) / _5171), 16.0f), (_5171 + -16.0f));
      _5183 = max(_5175, 0.0f);
      _5190 = (-0.0f - sqrt((_5183 + (_5150 * 2.0f)) * _5183)) / (_5183 + _5150);
      if (_5169 > _5190) {
        _5213 = ((exp2(log2(saturate((_5169 - _5190) / (1.0f - _5190))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _5213 = ((exp2(log2(saturate((_5190 - _5169) / (_5190 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _5218 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5175 + -16.0f) / (_5171 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5213), 0.0f);
      _5222 = _rayleighScatteringColor;
      _5235 = _mieAerosolDensity;
      _5236 = _mieAerosolAbsorption;
      _5240 = ((_5218.y * 2e-05f) * _5235) * (_5236 + 1.0f);
      _5242 = _ozoneRatio;
      _5258 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5222)) >> 16) & 255)))) * 1.9607843e-07f) + (_5242 * 2.0556001e-06f)) * _5218.x) + _5240) * -1.442695f);
      _5259 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5222)) >> 8) & 255)))) * 1.9607843e-07f) + (_5242 * 4.9788005e-06f)) * _5218.x) + _5240) * -1.442695f);
      _5260 = exp2(((((_5242 * 2.1360002e-07f) + (((float)((uint)((uint)(_5222 & 255)))) * 1.9607843e-07f)) * _5218.x) + _5240) * -1.442695f);
      _5279 = sqrt((_5047 * _5047) + (_5049 * _5049));
      _5281 = _cloudAltitude;
      _5287 = (_5281 - (max(((_5279 * _5279) + -400000.0f), 0.0f) * 1e-06f)) - _5153;
      _5295 = _cloudThickness;
      _5299 = (_5295 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5065 > 0.0f))) - (int)((int)(uint)((int)(_5065 < 0.0f)))))) * 0.5f))) + _5287;
      if (_5048 < _5287) {
        _5302 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5064, _5065, _5066));
        _5308 = select((abs(_5302) < 1e-08f), 1e+08f, ((_5299 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5047, _5048, _5049))) / _5302));
        _5314 = ((_5308 * _5064) + _5047);
        _5315 = _5299;
        _5316 = ((_5308 * _5066) + _5049);
      } else {
        _5314 = _5047;
        _5315 = _5048;
        _5316 = _5049;
      }
      _5327 = _cloudScatteringCoefficient;
      _5328 = _distanceScale;
      _5336 = saturate(abs(_5065) * 4.0f);  // [sem: expr_sat]
      _5338 = (_5336 * _5336) * exp2(((_5328 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5314 * 5e-05f) + 0.5f), ((_5315 - _5287) / _5295), ((_5316 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_5327 / _5328));
      _5345 = ((1.0f - _5338) * saturate(((_5048 - _5295) - _5287) * 0.1f)) + _5338;
      _5346 = _5345 * (((_5259 * 0.33951f) + (_5258 * 0.61312f)) + (_5260 * 0.04737f));
      _5347 = _5345 * (((_5259 * 0.91636f) + (_5258 * 0.0702f)) + (_5260 * 0.01345f));
      _5348 = _5345 * (((_5259 * 0.10958f) + (_5258 * 0.02062f)) + (_5260 * 0.8698f));
      _5365 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _5366 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _5367 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _5371 = (_5152 - _5365) + _5047;
      _5372 = (_5153 - _5366) + _5048;
      _5373 = (_5154 - _5367) + _5049;
      _5375 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _5376 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _5377 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _5379 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _5380 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _5381 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _5383 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _5384 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _5385 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _5387 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _5388 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _5389 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _5393 = mad(_5383, _5373, mad(_5379, _5372, (_5371 * _5375))) + _5387;
      _5397 = mad(_5384, _5373, mad(_5380, _5372, (_5371 * _5376))) + _5388;
      _5403 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _5404 = 2.0f / _5403;
      _5405 = 1.0f - _5404;
      _5412 = or(or(or((!(_5393 <= _5405)), (!(_5393 >= _5404))), (!(_5397 <= _5405))), (!(_5397 >= _5404)));
      _5418 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _5419 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _5420 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _5424 = (_5152 - _5418) + _5047;
      _5425 = (_5153 - _5419) + _5048;
      _5426 = (_5154 - _5420) + _5049;
      _5428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _5429 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _5430 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _5432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _5433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _5434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _5436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _5437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _5438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _5440 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _5441 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _5442 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _5446 = mad(_5436, _5426, mad(_5432, _5425, (_5424 * _5428))) + _5440;
      _5450 = mad(_5437, _5426, mad(_5433, _5425, (_5424 * _5429))) + _5441;
      _5461 = or(or(or((!(_5446 <= _5405)), (!(_5446 >= _5404))), (!(_5450 <= _5405))), (!(_5450 >= _5404)));
      _5462 = select(_5461, select(_5412, -1, 1), 0);
      _5463 = select(_5461, select(_5412, 0.0f, _5393), _5446);
      _5464 = select(_5461, select(_5412, 0.0f, _5397), _5450);
      _5465 = select(_5461, select(_5412, 0.0f, (mad(_5385, _5373, mad(_5381, _5372, (_5371 * _5377))) + _5389)), (mad(_5438, _5426, mad(_5434, _5425, (_5424 * _5430))) + _5442));
      _5467 = select(and(_5461, _5412), 0.0f, 0.001f);
      [branch]
      if (!(_5462 == -1)) {
        _5470 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _5473 = (_5463 * _5470) + -0.5f;
        _5474 = (_5464 * _5403) + -0.5f;
        _5477 = (int)(floor(_5473));
        _5478 = (int)(floor(_5474));
        _5481 = (uint)((uint)(_5477)) + (uint)(1);
        _5482 = (uint)((uint)(_5478)) + (uint)(1);
        if (!or(((uint)_5477 > (uint)((int)((uint)(_5470)))), ((uint)_5478 > (uint)((int)((uint)(_5403)))))) {
          _5497 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5477, _5478, _5462, 0)))).x);
          _5498 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5481, _5478, _5462, 0)))).x);
          _5499 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5477, _5482, _5462, 0)))).x);
          _5500 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5481, _5482, _5462, 0)))).x);
        } else {
          _5497 = 0.0f;
          _5498 = 0.0f;
          _5499 = 0.0f;
          _5500 = 0.0f;
        }
        _5501 = (int)(_5462) << 2;
        _5503 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5501) + (int)(111)))];
        _5504 = _5503.x;
        _5505 = _5503.y;
        _5506 = _5503.z;
        _5507 = _5503.w;
        _5509 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5501) + (int)(112)))];
        _5510 = _5509.x;
        _5511 = _5509.y;
        _5512 = _5509.z;
        _5513 = _5509.w;
        _5515 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5501) + (int)(113)))];
        _5516 = _5515.x;
        _5517 = _5515.y;
        _5518 = _5515.z;
        _5519 = _5515.w;
        _5521 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5501) + (int)(114)))];
        _5522 = _5521.x;
        _5523 = _5521.y;
        _5524 = _5521.z;
        _5525 = _5521.w;
        _5526 = _5504 * _5463;
        _5530 = _5505 * _5463;
        _5534 = _5506 * _5463;
        _5538 = _5507 * _5463;
        _5541 = mad(_5519, _5497, mad(_5513, _5464, _5538)) + _5525;
        _5542 = (mad(_5516, _5497, mad(_5510, _5464, _5526)) + _5522) / _5541;
        _5543 = (mad(_5517, _5497, mad(_5511, _5464, _5530)) + _5523) / _5541;
        _5544 = (mad(_5518, _5497, mad(_5512, _5464, _5534)) + _5524) / _5541;
        _5545 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _5547 = _5463 + (_5545 * 4.0f);
        _5563 = mad(_5519, _5498, mad(_5513, _5464, (_5507 * _5547))) + _5525;
        _5567 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _5569 = _5464 - (_5567 * 2.0f);
        _5581 = mad(_5519, _5499, mad(_5513, _5569, _5538)) + _5525;
        _5585 = ((mad(_5516, _5499, mad(_5510, _5569, _5526)) + _5522) / _5581) - _5542;
        _5586 = ((mad(_5517, _5499, mad(_5511, _5569, _5530)) + _5523) / _5581) - _5543;
        _5587 = ((mad(_5518, _5499, mad(_5512, _5569, _5534)) + _5524) / _5581) - _5544;
        _5588 = ((mad(_5516, _5498, mad(_5510, _5464, (_5504 * _5547))) + _5522) / _5563) - _5542;
        _5589 = ((mad(_5517, _5498, mad(_5511, _5464, (_5505 * _5547))) + _5523) / _5563) - _5543;
        _5590 = ((mad(_5518, _5498, mad(_5512, _5464, (_5506 * _5547))) + _5524) / _5563) - _5544;
        _5593 = (_5587 * _5589) - (_5586 * _5590);
        _5596 = (_5585 * _5590) - (_5587 * _5588);
        _5599 = (_5586 * _5588) - (_5585 * _5589);
        _5601 = rsqrt(dot(float3(_5593, _5596, _5599), float3(_5593, _5596, _5599)));  // [sem: invLength]
        _5605 = frac(_5473);
        _5610 = (saturate(dot(float3(_4517, _4521, _4524), float3((_5593 * _5601), (_5596 * _5601), (_5599 * _5601)))) * 0.002f) + _5465;
        _5623 = saturate(exp2((_5497 - _5610) * 1.442695e+06f));  // [sem: expr_sat]
        _5625 = saturate(exp2((_5499 - _5610) * 1.442695e+06f));  // [sem: expr_sat]
        _5631 = ((saturate(exp2((_5498 - _5610) * 1.442695e+06f)) - _5623) * _5605) + _5623;
        _5638 = _5497;
        _5639 = _5498;
        _5640 = _5499;
        _5641 = _5500;
        // [sem: expr_sat]
        _5642 = saturate((((_5625 - _5631) + ((saturate(exp2((_5500 - _5610) * 1.442695e+06f)) - _5625) * _5605)) * frac(_5474)) + _5631);
      } else {
        _5638 = 0.0f;
        _5639 = 0.0f;
        _5640 = 0.0f;
        _5641 = 0.0f;
        _5642 = 1.0f;  // [sem: expr_sat]
      }
      _5644 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
      _5645 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
      _5646 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
      _5648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
      _5649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
      _5650 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
      _5652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
      _5653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
      _5654 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
      _5656 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
      _5657 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
      _5658 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
      _5662 = mad(_5652, _5049, mad(_5648, _5048, (_5644 * _5047))) + _5656;
      _5666 = mad(_5653, _5049, mad(_5649, _5048, (_5645 * _5047))) + _5657;
      _5670 = mad(_5654, _5049, mad(_5650, _5048, (_5646 * _5047))) + _5658;
      _5672 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _5673 = 4.0f / _5672;
      _5674 = 1.0f - _5673;
      if (!or(or((!(_5662 <= _5674)), (!(_5662 >= _5673))), (!(_5666 <= _5674)))) {
        _5685 = and((_5670 >= -1.0f), and((_5670 <= 1.0f), (_5666 >= _5673)));
        _5693 = ((int)(uint)(_5685));
        _5694 = select(_5685, 1, _5462);
        _5695 = select(_5685, _5662, _5463);
        _5696 = select(_5685, _5666, _5464);
        _5697 = select(_5685, _5670, _5465);
        _5698 = select(_5685, 1e-05f, _5467);
      } else {
        _5693 = 0;
        _5694 = _5462;
        _5695 = _5463;
        _5696 = _5464;
        _5697 = _5465;
        _5698 = _5467;
      }
      _5700 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
      _5701 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
      _5702 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
      _5704 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
      _5705 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
      _5706 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
      _5708 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
      _5709 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
      _5710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
      _5712 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
      _5713 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
      _5714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
      _5718 = mad(_5708, _5049, mad(_5704, _5048, (_5700 * _5047))) + _5712;
      _5722 = mad(_5709, _5049, mad(_5705, _5048, (_5701 * _5047))) + _5713;
      _5726 = mad(_5710, _5049, mad(_5706, _5048, (_5702 * _5047))) + _5714;
      if (!or(or((!(_5718 <= _5674)), (!(_5718 >= _5673))), (!(_5722 <= _5674)))) {
        _5737 = and((_5726 >= -1.0f), and((_5722 >= _5673), (_5726 <= 1.0f)));
        _5745 = select(_5737, 1, _5693);
        _5746 = select(_5737, 0, _5694);
        _5747 = select(_5737, _5718, _5695);
        _5748 = select(_5737, _5722, _5696);
        _5749 = select(_5737, _5726, _5697);
        _5750 = select(_5737, 1e-05f, _5698);
      } else {
        _5745 = _5693;
        _5746 = _5694;
        _5747 = _5695;
        _5748 = _5696;
        _5749 = _5697;
        _5750 = _5698;
      }
      [branch]
      if (!(_5745 == 0)) {
        _5753 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _5760 = (int)(floor((_5747 * _5753) + -0.5f));
        _5761 = (int)(floor((_5748 * _5672) + -0.5f));
        _5764 = (uint)((uint)(_5760)) + (uint)(1);
        _5765 = (uint)((uint)(_5761)) + (uint)(1);
        if (!or(((uint)_5760 > (uint)((int)((uint)(_5753)))), ((uint)_5761 > (uint)((int)((uint)(_5672)))))) {
          _5780 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5760, _5761, _5746, 0)))).x);
          _5781 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5764, _5761, _5746, 0)))).x);
          _5782 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5760, _5765, _5746, 0)))).x);
          _5783 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5764, _5765, _5746, 0)))).x);
        } else {
          _5780 = _5638;
          _5781 = _5639;
          _5782 = _5640;
          _5783 = _5641;
        }
        bool __branch_chain_5779;
        if (_5052) {
          __branch_chain_5779 = true;
        } else {
          _5786 = _moonDirection.y;
          if (_5051 > _5786) {
            __branch_chain_5779 = true;
          } else {
            __branch_chain_5779 = false;
          }
        }
        if (__branch_chain_5779) {
          _5789 = _sunDirection.x;
          _5790 = _sunDirection.z;
          _5795 = _5789;
          _5796 = _5051;
          _5797 = _5790;
        } else {
          _5792 = _moonDirection.x;
          _5793 = _moonDirection.z;
          _5795 = _5792;
          _5796 = _5786;
          _5797 = _5793;
        }
        _5803 = (_5750 - (saturate(-0.0f - dot(float3(_5795, _5796, _5797), float3(_4517, _4521, _4524))) * 0.0001f)) + _5749;
        _5816 = min(((float)((bool)(_5780 > _5803))), min(min(((float)((bool)(_5781 > _5803))), ((float)((bool)(_5782 > _5803)))), ((float)((bool)(_5783 > _5803)))));
      } else {
        _5816 = _5642;
      }
      _5818 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _5819 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _5820 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _5824 = (_5152 - _5818) + _5047;
      _5825 = (_5153 - _5819) + _5048;
      _5826 = (_5154 - _5820) + _5049;
      _5828 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
      _5829 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
      _5830 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
      _5832 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
      _5833 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
      _5834 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
      _5836 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
      _5837 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
      _5838 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
      _5840 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
      _5841 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
      _5842 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
      _5846 = mad(_5836, _5826, mad(_5832, _5825, (_5824 * _5828))) + _5840;
      _5850 = mad(_5837, _5826, mad(_5833, _5825, (_5824 * _5829))) + _5841;
      _5854 = mad(_5838, _5826, mad(_5834, _5825, (_5824 * _5830))) + _5842;
      if (saturate(_5846) == _5846) {
        if (and((_5854 >= 0.0001f), and((_5854 <= 1.0f), (saturate(_5850) == _5850)))) {
          _5869 = frac((_5846 * 1024.0f) + -0.5f);
          _5873 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_5846, _5850));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _5878 = _5854 + -0.005f;
          _5883 = select((_5873.w > _5878), 1.0f, 0.0f);
          _5885 = select((_5873.x > _5878), 1.0f, 0.0f);
          _5892 = ((select((_5873.z > _5878), 1.0f, 0.0f) - _5883) * _5869) + _5883;
          // [sem: expr_sat]
          _5898 = saturate((((((select((_5873.y > _5878), 1.0f, 0.0f) - _5885) * _5869) + _5885) - _5892) * frac((_5850 * 1024.0f) + -0.5f)) + _5892);
        } else {
          _5898 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _5898 = 1.0f;  // [sem: expr_sat]
      }
      _5901 = _5035 * 20.0f;
      _5902 = _5901 * _5901;
      _5911 = (((exp2(_5902 * -0.48089835f) * 3.0f) + exp2(_5902 * -1.442695f)) * 0.25f) * (saturate(min(_5816, _5898)) * _5148);
      // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
      // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
      if (PURKINJE_EFFECT == 1.f) {
        float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
            float3(_5346, _5347, _5348), _sunDirection.y,
            (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
            DIRECT_LIGHT_MATRIX_FIX != 0.f);
        _5346 = _rndx_purkinje_light.x;
        _5347 = _rndx_purkinje_light.y;
        _5348 = _rndx_purkinje_light.z;
      }
      // RenoDX: <<< [Patch: PurkinjeDirectLight]
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _5916 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5911 * _5346) : (_5911 * (((_5346 * 0.61312f) + (_5347 * 0.33951f)) + (_5348 * 0.04737f))));
      _5917 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5911 * _5347) : (_5911 * (((_5346 * 0.0702f) + (_5347 * 0.91636f)) + (_5348 * 0.01345f))));
      _5918 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5911 * _5348) : (_5911 * (((_5346 * 0.02062f) + (_5347 * 0.10958f)) + (_5348 * 0.8698f))));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _5916 = -0.0f;
      _5917 = -0.0f;
      _5918 = -0.0f;
    }
    _5924 = saturate(1.0f - (_175 * 0.001f));  // [sem: expr_sat]
    _5932 = ((_5924 * (_5916 - min(0.0f, (-0.0f - _5032)))) + _4426);
    _5933 = ((_5924 * (_5917 - min(0.0f, (-0.0f - _5033)))) + _4427);
    _5934 = (((_5918 - min(0.0f, (-0.0f - _5034))) * _5924) + _4428);
  } else {
    _5932 = _4426;
    _5933 = _4427;
    _5934 = _4428;
  }
  _5936 = _exposure4.x;
  _5949 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_5936 * _5932))));
  _5950 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_5936 * _5933))));
  _5951 = -0.0f - min(0.0f, (-0.0f - min(15000.0f, (_5936 * _5934))));
  _5954 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].x;
  _5955 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].y;
  _5956 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].z;
  _5957 = __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)].w;
  _5958 = float(_5954);
  _5959 = float(_5955);
  _5960 = float(_5956);
  _5964 = _frameNumber.x;
  _5975 = (uint)((uint)((((int)((uint)((uint)((uint)(_5964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5964)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_5964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(((_94 * _92) * _77) + _76));
  _5983 = (uint)((uint)((((int)((uint)((uint)((uint)(_5975)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5975)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_5975)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5964));
  _5991 = (uint)((uint)((((int)((uint)((uint)((uint)(_5983)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5983)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_5983)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5975));
  _5999 = (uint)((uint)((((int)((uint)((uint)((uint)(_5991)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5991)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_5991)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5983));
  _6007 = (uint)((uint)((((int)((uint)((uint)((uint)(_5999)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5999)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_5999)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5991));
  _6015 = (uint)((uint)((((int)((uint)((uint)((uint)(_6007)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6007)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_6007)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5999));
  _6023 = (uint)((uint)((((int)((uint)((uint)((uint)(_6015)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6015)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_6015)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6007));
  _6031 = (uint)((uint)((((int)((uint)((uint)((uint)(_6023)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6023)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_6023)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_6015));
  _6039 = (uint)((uint)((((int)((uint)((uint)((uint)(_6031)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6031)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_6031)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6023));
  _6047 = (uint)((uint)((((int)((uint)((uint)((uint)(_6039)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6039)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_6039)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_6031));
  _6055 = (uint)((uint)((((int)((uint)((uint)((uint)(_6047)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6047)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_6047)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6039));
  _6063 = (uint)((uint)((((int)((uint)((uint)((uint)(_6055)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6055)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_6055)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_6047));
  _6071 = (uint)((uint)((((int)((uint)((uint)((uint)(_6063)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6063)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_6063)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6055));
  _6079 = (uint)((uint)((((int)((uint)((uint)((uint)(_6071)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6071)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_6071)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_6063));
  _6087 = (uint)((uint)((((int)((uint)((uint)((uint)(_6079)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6079)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_6079)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6071));
  _6095 = (uint)((uint)((((int)((uint)((uint)((uint)(_6087)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_6087)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_6087)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_6079));
  if ((_6087 & 16777215) == 0) {
    _6108 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_6095)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_6095)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_6095)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_6087))));
  } else {
    _6108 = _6087;
  }
  _6111 = dot(float3(_5949, _5950, _5951), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0625f;
  _6123 = and(and((abs(float(_5957)) < (_4229 * 1.2f)), (!(_5957 < 0.0h))), (((((float)((uint)((uint)(((int)((uint)((uint)(_6108)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * (_6111 + dot(float3(_5958, _5959, _5960), float3(0.212671f, 0.71516f, 0.072169f)))) >= _6111));
  __3__38__0__1__g_diffuseResultUAV[int2(_74, _75)] = float4((half)(half(select(_6123, _5958, _5949))), (half)(half(select(_6123, _5959, _5950))), (half)(half(select(_6123, _5960, _5951))), (half)(select((_5957 < 0.0h), 10.0f, 0.0f)));
}
