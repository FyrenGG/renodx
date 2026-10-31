// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.03]
// Description: Imports the shared RenoDX option macros used by the Foliage Snow Patch Fix; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_climateTex1 : register(t0, space36);

Texture2D<float4> __3__36__0__0__g_depth : register(t36, space36);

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

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b42, space35) {
  float _rain : packoffset(c000.x);
  float _windSpeed : packoffset(c000.y);
  float _puddleRate : packoffset(c000.z);
  float _humidity : packoffset(c000.w);
  float _puddleScale : packoffset(c001.x);
  float2 _windDir : packoffset(c001.y);
  float _snowAmount : packoffset(c001.w);
  float _snowDetail : packoffset(c002.x);
  float _iceRate : packoffset(c002.y);
  float _snowRate : packoffset(c002.z);
  uint _weatherCheckFlag : packoffset(c002.w);
  float2 _climateTextureOnePixelMeter : packoffset(c003.x);
  float2 _cloudScroll : packoffset(c003.z);
  int2 _climateTextureSize : packoffset(c004.x);
  float _heightScaleMin : packoffset(c004.z);
  float _heightScaleMax : packoffset(c004.w);
  float _temperatureSnowStart : packoffset(c005.x);
  float _temperatureSnowEnd : packoffset(c005.y);
  float _temperatureDeformableSnowStart : packoffset(c005.z);
  float _tempeartureDeformableSnowEnd : packoffset(c005.w);
  float _rainDropletAmount : packoffset(c006.x);
  float _rainDropletRate : packoffset(c006.y);
  float _puddleCloudAltitude : packoffset(c006.z);
  float _puddleCloudThickenss : packoffset(c006.w);
  float _windSpeedExceptAltitude : packoffset(c007.x);
  float3 _weatherConstantBufferDummy : packoffset(c007.y);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  precise noperspective float4 SV_Position : SV_Position;
  linear float2 __out_TEXCOORD : TEXCOORD;
};

OutputSignature main(
  float3 POSITION : POSITION,
  float2 TEXCOORD : TEXCOORD
) {
  float4 SV_Position;
  float2 __out_TEXCOORD;
  float _12;
  float _14;
  float _19;
  float _47;
  _12 = (TEXCOORD.x * 2.0f) + -1.0f;
  _14 = 1.0f - (TEXCOORD.y * 2.0f);
  _19 = max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f))).x));
  _47 = mad((_invViewProj[3].z), _19, mad((_invViewProj[3].y), _14, ((_invViewProj[3].x) * _12))) + (_invViewProj[3].w);
  // RenoDX: >>> [Patch: FoliageSnowKeepGrid] [Version: 2.04.03]
  // Description: This pass draws a coarse screen grid and drops every triangle around a grid vertex
  // whose own depth sample reads a temperature at or above the snow start. The pixel shader then
  // decides snow per pixel with its own temperature lookup, and for foliage classes 16-18 it also adds
  // snow from _snowAmount, so it can draw snow where the temperature factor is 0. Wherever the vertex
  // test and the per-pixel result disagree (a vertex on sky or on a farther surface between leaves, or
  // a scene close to the snow temperature), whole grid triangles lose snow the pixel shader would have
  // drawn: straight-edged blocks of bare leaves that flicker as wind and camera jitter move leaves over
  // the vertices. On, the grid keeps every vertex so snow is decided per pixel only, at the cost of the
  // pixel shader running where the grid would have been culled. Off keeps the native test.
  // History: this pass is new in 2.04.00 (absent in 2.03.02). Before it, foliage snow came only from
  // GlobalSnowDecal, whose pixel shader uses the same per-pixel snow formula and whose grid vertex
  // shader has no temperature test (it keeps a vertex when any neighbouring decal tile is flagged).
  bool _renodxKeepVertex = (FOLIAGE_SNOW_PATCH_FIX == 1.f);
  // RenoDX: <<< [Patch: FoliageSnowKeepGrid]
  if (_renodxKeepVertex || !(saturate((min(max((((((float4)(__3__36__0__0__g_climateTex1.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((mad((_invViewProj[0].z), _19, mad((_invViewProj[0].y), _14, ((_invViewProj[0].x) * _12))) + (_invViewProj[0].w)) / (_climateTextureOnePixelMeter.x * _47))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((mad((_invViewProj[2].z), _19, mad((_invViewProj[2].y), _14, ((_invViewProj[2].x) * _12))) + (_invViewProj[2].w)) / (_climateTextureOnePixelMeter.y * _47))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x) * 100.0f) + -50.0f), -50.0f), 50.0f) - _temperatureSnowStart) / (_temperatureSnowEnd - _temperatureSnowStart)) <= 0.0f)) {
    SV_Position.x = POSITION.x;
    SV_Position.y = POSITION.y;
    SV_Position.z = 0.0f;
    SV_Position.w = 1.0f;
    __out_TEXCOORD.x = TEXCOORD.x;
    __out_TEXCOORD.y = TEXCOORD.y;
  } else {
    SV_Position.x = asfloat(0x7FC00000u);
    SV_Position.y = asfloat(0x7FC00000u);
    SV_Position.z = asfloat(0x7FC00000u);
    SV_Position.w = asfloat(0x7FC00000u);
    __out_TEXCOORD.x = 0.0f;
    __out_TEXCOORD.y = 0.0f;
  }
  OutputSignature output_signature = { SV_Position, __out_TEXCOORD };
  return output_signature;
}
