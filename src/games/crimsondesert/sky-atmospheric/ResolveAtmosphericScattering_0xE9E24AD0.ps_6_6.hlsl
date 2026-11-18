// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.03.00]
// Description: Uses the existing injected feature flags to toggle atmospheric foliage validation.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t32, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t41, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t26, space36);

Texture2D<float> __3__36__0__0__g_depthHalfHistory : register(t27, space36);

Texture2D<float4> __3__36__0__0__g_texSkyInscatterHistory : register(t39, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinctionHistory : register(t29, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b3, space35) {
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[4] = { 0, 1, 3, 2 };

struct OutputSignature {
  float4 SV_Target : SV_Target;
  float4 SV_Target_1 : SV_Target1;
};

// RenoDX: >>> [Patch: AtmospherePairedDepthValidation] [Version: 2.03.00]
// Description: Uses depth-matched atmosphere pairs for foreground reconstruction and
// temporal accumulation. Missing support retains the native current pair with invalid
// depth for compositing instead of removing the atmosphere. A zero (sky) depth maps to
// the game's own sky distance, so far geometry and sky pair only where the game's far
// tolerance already treats them as one depth (beyond about 29 km). Current samples
// and history use that same tolerance: a receiver on the horizon reads sky one frame
// and far terrain the next as its depth texel rotates, so both paths must accept the
// same samples or the horizon flickers.
bool RenoDXFogDepthMatches(float sampleDepth, float targetLinearDepth) {
  if (!isfinite(sampleDepth) || !(sampleDepth >= 0.0f)) return false;
  const float sampleLinearDepth = _nearFarProj.x / max(1e-07f, sampleDepth);
  const float minimumDepth = min(sampleLinearDepth, targetLinearDepth);
  const float maximumDepth = max(sampleLinearDepth, targetLinearDepth);
  const float tolerance = 0.1f + max(0.0f, minimumDepth - 20000.0f) * 0.0001f;
  return (maximumDepth - minimumDepth) / max(1e-06f, maximumDepth) <= tolerance;
}

struct RenoDXFogHistory {
  float3 radiance;
  float3 transmittance;
  bool valid;
};

RenoDXFogHistory RenoDXLoadFogHistory(float2 uv, float targetLinearDepth, bool pointHistory) {
  RenoDXFogHistory result = { float3(0.0f, 0.0f, 0.0f), float3(1.0f, 1.0f, 1.0f), false };
  if (_temporalReprojectionParams.w > 0.5f || any(!isfinite(uv)) || any(uv < 0.0f) || any(uv > 1.0f)) return result;
  uint width, height;
  uint extinctionWidth, extinctionHeight;
  __3__36__0__0__g_texSkyInscatterHistory.GetDimensions(width, height);
  __3__36__0__0__g_texSkyExtinctionHistory.GetDimensions(extinctionWidth, extinctionHeight);
  if (width == 0u || height == 0u || width != extinctionWidth || height != extinctionHeight) return result;
  const int2 dimensions = int2(width, height);
  const int2 pointXY = clamp(int2(floor(uv * float2(dimensions))), int2(0, 0), dimensions - 1);
  if (pointHistory) {
    const float4 pointRadiance = __3__36__0__0__g_texSkyInscatterHistory.Load(int3(pointXY, 0));
    if (RenoDXFogDepthMatches(pointRadiance.a, targetLinearDepth)) {
      result.radiance = pointRadiance.rgb;
      result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.Load(int3(pointXY, 0)).rgb;
      result.valid = true;
      return result;
    }
  }
  const float2 samplePosition = uv * float2(dimensions) - 0.5f;
  const int2 sampleBase = int2(floor(samplePosition));
  const float2 fraction = frac(samplePosition);
  bool everyContributingTapValid = true;
  float bestDepthError = 3.4028235e+38f;
  float bestSpatialError = 3.4028235e+38f;
  [unroll] for (int y = 0; y < 2; ++y) {
    [unroll] for (int x = 0; x < 2; ++x) {
      const int2 xy = clamp(sampleBase + int2(x, y), int2(0, 0), dimensions - 1);
      const float weight = (x == 0 ? 1.0f - fraction.x : fraction.x)
                         * (y == 0 ? 1.0f - fraction.y : fraction.y);
      const float4 radiance = __3__36__0__0__g_texSkyInscatterHistory.Load(int3(xy, 0));
      const bool valid = RenoDXFogDepthMatches(radiance.a, targetLinearDepth);
      everyContributingTapValid = everyContributingTapValid && (weight == 0.0f || valid);
      if (valid && weight > 0.0f) {
        const float depthError = abs(_nearFarProj.x / max(1e-07f, radiance.a) - targetLinearDepth);
        const float2 displacement = float2(xy) - samplePosition;
        const float spatialError = dot(displacement, displacement);
        if (!result.valid || depthError < bestDepthError || (depthError == bestDepthError && spatialError < bestSpatialError)) {
          bestDepthError = depthError;
          bestSpatialError = spatialError;
          result.radiance = radiance.rgb;
          result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.Load(int3(xy, 0)).rgb;
          result.valid = true;
        }
      }
    }
  }
  if (!pointHistory && everyContributingTapValid && result.valid) {
    result.radiance = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, uv, 0.0f).rgb;
    result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, uv, 0.0f).rgb;
  }
  return result;
}

OutputSignature RenoDXResolveForegroundFog(int2 centerXY, float2 historyUV, float targetDepth,
                                         float targetLinearDepth, float radialDistance,
                                         int phase, int2 targetParity) {
  uint width, height;
  __3__36__0__0__g_texSkyInscatter.GetDimensions(width, height);
  const int2 dimensions = max(int2(width, height), int2(1, 1));
  float3 currentRadiance = 0.0f;
  float3 currentTransmittance = 1.0f;
  float3 minimumRadiance = 3.4028235e+38f;
  float3 maximumRadiance = -3.4028235e+38f;
  float3 minimumTransmittance = 3.4028235e+38f;
  float3 maximumTransmittance = -3.4028235e+38f;
  float bestDepthError = 3.4028235e+38f;
  bool currentValid = false;
  bool selectedCenter = false;
  bool allGeometry = true;
  bool allOpaque = true;
  [unroll] for (int y = -1; y <= 1; ++y) {
    [unroll] for (int x = -1; x <= 1; ++x) {
      if (radialDistance > 128.0f || (x == 0 && y == 0)) {
        const int2 xy = clamp(centerXY + int2(x, y), int2(0, 0), dimensions - 1);
        const float4 radiance = __3__36__0__0__g_texSkyInscatter.Load(int3(xy, 0));
        const float3 transmittance = __3__36__0__0__g_texSkyExtinction.Load(int3(xy, 0)).rgb;
        allGeometry = allGeometry && radiance.a >= 1e-07f;
        allOpaque = allOpaque && dot(transmittance, float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f;
        if (RenoDXFogDepthMatches(radiance.a, targetLinearDepth)) {
          minimumRadiance = min(minimumRadiance, radiance.rgb);
          maximumRadiance = max(maximumRadiance, radiance.rgb);
          minimumTransmittance = min(minimumTransmittance, transmittance);
          maximumTransmittance = max(maximumTransmittance, transmittance);
          const float sampleLinearDepth = _nearFarProj.x / max(1e-07f, radiance.a);
          const float maximumDepth = max(sampleLinearDepth, targetLinearDepth);
          const float depthError = (maximumDepth - min(sampleLinearDepth, targetLinearDepth)) / max(1e-06f, maximumDepth);
          const bool isCenter = x == 0 && y == 0;
          if (!currentValid || isCenter || (!selectedCenter && depthError < bestDepthError)) {
            currentRadiance = radiance.rgb;
            currentTransmittance = transmittance;
            bestDepthError = depthError;
            selectedCenter = isCenter;
          }
          currentValid = true;
        }
      }
    }
  }
  RenoDXFogHistory history = RenoDXLoadFogHistory(historyUV, targetLinearDepth, !allOpaque && !allGeometry);
  if (history.valid && currentValid) {
    history.radiance = clamp(history.radiance, minimumRadiance, maximumRadiance);
    history.transmittance = clamp(history.transmittance, minimumTransmittance, maximumTransmittance);
  }
  if (!currentValid && !history.valid) {
    // Preserve the native current sample for compositing, but do not admit this
    // unsupported pair as depth-matched history on a later frame.
    OutputSignature fallback;
    fallback.SV_Target = float4(__3__36__0__0__g_texSkyInscatter.Load(int3(centerXY, 0)).rgb, -1.0f);
    fallback.SV_Target_1 = float4(__3__36__0__0__g_texSkyExtinction.Load(int3(centerXY, 0)).rgb, 0.0f);
    return fallback;
  }
  const float historyWeight = (!currentValid || phase % 2 != targetParity.x || phase / 2 != targetParity.y) ? 1.0f : 0.8f;
  const float3 radiance = history.valid ? lerp(currentRadiance, history.radiance, historyWeight) : currentRadiance;
  const float3 transmittance = history.valid ? lerp(currentTransmittance, history.transmittance, historyWeight) : currentTransmittance;
  OutputSignature result;
  result.SV_Target = float4(radiance, (currentValid || history.valid) ? targetDepth : -1.0f);
  result.SV_Target_1 = float4(transmittance, 0.0f);
  return result;
}
// RenoDX: <<< [Patch: AtmospherePairedDepthValidation]

// RenoDX: >>> [Patch: AtmosphereSkyPairedDepthValidation] [Version: 2.03.00]
// Description: Reconstructs sky only from atmosphere pairs carrying sky depth, or a
// depth the game's far tolerance cannot tell from the sky. The producer retains raw
// depth, while resolved history uses a zero sky tag. Unsupported current or history
// samples never enter the color bounds or temporal blend. Without support, the native
// current pair remains available to compositing with invalid depth.
bool RenoDXCurrentSkyDepth(float depth) {
  return RenoDXFogDepthMatches(depth, _nearFarProj.x * 1e+07f);
}

RenoDXFogHistory RenoDXLoadSkyHistory(float2 uv, bool pointHistory) {
  RenoDXFogHistory result = { float3(0.0f, 0.0f, 0.0f), float3(1.0f, 1.0f, 1.0f), false };
  if (_temporalReprojectionParams.w > 0.5f || any(!isfinite(uv)) || any(uv < 0.0f) || any(uv > 1.0f)) return result;
  uint width, height;
  uint extinctionWidth, extinctionHeight;
  __3__36__0__0__g_texSkyInscatterHistory.GetDimensions(width, height);
  __3__36__0__0__g_texSkyExtinctionHistory.GetDimensions(extinctionWidth, extinctionHeight);
  if (width == 0u || height == 0u || width != extinctionWidth || height != extinctionHeight) return result;
  const int2 dimensions = int2(width, height);
  const int2 pointXY = clamp(int2(floor(uv * float2(dimensions))), int2(0, 0), dimensions - 1);
  if (pointHistory) {
    const float4 pointRadiance = __3__36__0__0__g_texSkyInscatterHistory.Load(int3(pointXY, 0));
    if (RenoDXCurrentSkyDepth(pointRadiance.a)) {
      result.radiance = pointRadiance.rgb;
      result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.Load(int3(pointXY, 0)).rgb;
      result.valid = true;
      return result;
    }
  }
  const float2 samplePosition = uv * float2(dimensions) - 0.5f;
  const int2 sampleBase = int2(floor(samplePosition));
  const float2 fraction = frac(samplePosition);
  bool everyContributingTapValid = true;
  float bestSpatialError = 3.4028235e+38f;
  [unroll] for (int y = 0; y < 2; ++y) {
    [unroll] for (int x = 0; x < 2; ++x) {
      const int2 xy = clamp(sampleBase + int2(x, y), int2(0, 0), dimensions - 1);
      const float weight = (x == 0 ? 1.0f - fraction.x : fraction.x)
                         * (y == 0 ? 1.0f - fraction.y : fraction.y);
      const float4 radiance = __3__36__0__0__g_texSkyInscatterHistory.Load(int3(xy, 0));
      const bool valid = RenoDXCurrentSkyDepth(radiance.a);
      everyContributingTapValid = everyContributingTapValid && (weight == 0.0f || valid);
      if (valid && weight > 0.0f) {
        const float2 displacement = float2(xy) - samplePosition;
        const float spatialError = dot(displacement, displacement);
        if (!result.valid || spatialError < bestSpatialError) {
          bestSpatialError = spatialError;
          result.radiance = radiance.rgb;
          result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.Load(int3(xy, 0)).rgb;
          result.valid = true;
        }
      }
    }
  }
  if (!pointHistory && everyContributingTapValid && result.valid) {
    result.radiance = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, uv, 0.0f).rgb;
    result.transmittance = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, uv, 0.0f).rgb;
  }
  return result;
}

// RenoDX: >>> [Patch: AtmosphereSkyHistoryProjection] [Version: 2.03.00]
// Description: Reprojects the sky direction between the unjittered current and
// history grids, as the game does for geometry. Jittered grids moved the bilinear
// history fetch by the jitter step every frame and softened the sky, which showed
// as a hard line where far terrain meets it. Keeping the direction homogeneous
// removes camera translation and camera-relative origin changes; invalid
// projections admit no history.
float2 RenoDXSkyHistoryUV(float2 sourceUV) {
  const float4 farH = mul(_invViewProjRelativeNoJitter, float4(sourceUV.x * 2.0f - 1.0f, 1.0f - sourceUV.y * 2.0f, 0.0f, 1.0f));
  // Inverse-projection column 2 is the homogeneous perspective camera center.
  // Remove that center before setting w=0, including finite-far projections.
  const float4 cameraH = float4(_invViewProjRelativeNoJitter[0].z, _invViewProjRelativeNoJitter[1].z,
                               _invViewProjRelativeNoJitter[2].z, _invViewProjRelativeNoJitter[3].z);
  if (any(!isfinite(farH)) || any(!isfinite(cameraH)) || cameraH.w == 0.0f) return float2(-1.0f, -1.0f);
  const float3 direction = farH.xyz - cameraH.xyz * (farH.w / cameraH.w);
  const float4 previousClip = mul(_viewProjRelativeNoJitterPrev, float4(direction, 0.0f));
  if (any(!isfinite(previousClip)) || previousClip.w <= 0.0f) return float2(-1.0f, -1.0f);
  const float2 previousNDC = previousClip.xy / previousClip.w;
  return float2(previousNDC.x * 0.5f + 0.5f, 0.5f - previousNDC.y * 0.5f);
}
// RenoDX: <<< [Patch: AtmosphereSkyHistoryProjection]

OutputSignature RenoDXResolveSkyFog(int2 centerXY, float2 historyUV, int phase, int2 targetParity) {
  uint width, height;
  uint extinctionWidth, extinctionHeight;
  __3__36__0__0__g_texSkyInscatter.GetDimensions(width, height);
  __3__36__0__0__g_texSkyExtinction.GetDimensions(extinctionWidth, extinctionHeight);
  const bool dimensionsValid = width != 0u && height != 0u && width == extinctionWidth && height == extinctionHeight;
  const int2 dimensions = max(int2(width, height), int2(1, 1));
  float3 currentRadiance = 0.0f;
  float3 currentTransmittance = 1.0f;
  float3 minimumRadiance = 3.4028235e+38f;
  float3 maximumRadiance = -3.4028235e+38f;
  float3 minimumTransmittance = 3.4028235e+38f;
  float3 maximumTransmittance = -3.4028235e+38f;
  float bestSpatialError = 3.4028235e+38f;
  bool currentValid = false;
  bool allSky = dimensionsValid;
  bool allGeometry = dimensionsValid;
  bool allOpaque = dimensionsValid;
  if (dimensionsValid) {
    [unroll] for (int y = -1; y <= 1; ++y) {
      [unroll] for (int x = -1; x <= 1; ++x) {
        const int2 xy = clamp(centerXY + int2(x, y), int2(0, 0), dimensions - 1);
        const float4 radiance = __3__36__0__0__g_texSkyInscatter.Load(int3(xy, 0));
        const float3 transmittance = __3__36__0__0__g_texSkyExtinction.Load(int3(xy, 0)).rgb;
        const bool valid = RenoDXCurrentSkyDepth(radiance.a);
        allSky = allSky && valid;
        allGeometry = allGeometry && isfinite(radiance.a) && radiance.a >= 1e-07f;
        allOpaque = allOpaque && dot(transmittance, float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f;
        if (valid) {
          minimumRadiance = min(minimumRadiance, radiance.rgb);
          maximumRadiance = max(maximumRadiance, radiance.rgb);
          minimumTransmittance = min(minimumTransmittance, transmittance);
          maximumTransmittance = max(maximumTransmittance, transmittance);
          const float2 displacement = float2(xy - centerXY);
          const float spatialError = dot(displacement, displacement);
          if (!currentValid || spatialError < bestSpatialError) {
            bestSpatialError = spatialError;
            currentRadiance = radiance.rgb;
            currentTransmittance = transmittance;
          }
          currentValid = true;
        }
      }
    }
  }
  RenoDXFogHistory history = RenoDXLoadSkyHistory(historyUV, !allOpaque && !allSky && !allGeometry);
  if (history.valid && currentValid) {
    history.radiance = clamp(history.radiance, minimumRadiance, maximumRadiance);
    history.transmittance = clamp(history.transmittance, minimumTransmittance, maximumTransmittance);
  }
  if (!currentValid && !history.valid) {
    // A sky half texel can also supply the native fallback for a thin foreground
    // receiver. Keep its atmosphere data while leaving its depth unvalidated.
    OutputSignature fallback;
    fallback.SV_Target = float4(__3__36__0__0__g_texSkyInscatter.Load(int3(centerXY, 0)).rgb, -1.0f);
    fallback.SV_Target_1 = float4(__3__36__0__0__g_texSkyExtinction.Load(int3(centerXY, 0)).rgb, 0.0f);
    return fallback;
  }
  float3 radiance = currentRadiance;
  float3 transmittance = currentTransmittance;
  if (history.valid) {
    // Renormalize over supported samples so missing current data cannot darken valid history.
    const float historyWeight = !currentValid || phase % 2 != targetParity.x || phase / 2 != targetParity.y ? 1.0f : 0.8f;
    radiance = lerp(currentRadiance, history.radiance, historyWeight);
    transmittance = lerp(currentTransmittance, history.transmittance, historyWeight);
  }
  OutputSignature result;
  result.SV_Target = float4(radiance, (currentValid || history.valid) ? 0.0f : -1.0f);
  result.SV_Target_1 = float4(transmittance, 0.0f);
  return result;
}
// RenoDX: <<< [Patch: AtmosphereSkyPairedDepthValidation]

OutputSignature main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD,
  linear float3 TEXCOORD_1 : TEXCOORD1
) {
  float4 SV_Target;
  float4 SV_Target_1;
  int _17;
  int _18;
  float4 _20;
  float4 _25;
  int _31;
  int _37;
  int _42;
  int _43;
  float _49;
  float _54;
  bool _55;
  int _56;
  int _57;
  float _59;
  float _61;
  float _63;
  float _99;
  float _100;
  float _101;
  float _102;
  float _130;
  float _135;
  float _136;
  int _147;
  int _148;
  int _149;
  float _150;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _156;
  float _157;
  float _158;
  float _159;
  float _160;
  float _161;
  float _162;
  int _163;
  int _164;
  int _165;
  int _166;
  int _171;
  int _172;
  int _173;
  float _174;
  float _175;
  float _176;
  float _177;
  float _178;
  float _179;
  float _180;
  float _181;
  float _182;
  float _183;
  float _184;
  float _185;
  float _186;
  int _187;
  int _188;
  int _189;
  int _190;
  float _278;
  float _279;
  float _280;
  float _281;
  float _282;
  float _283;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _290;
  int _291;
  int _292;
  int _293;
  int _298;
  int _299;
  int _300;
  float _301;
  float _302;
  float _303;
  float _304;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _310;
  float _311;
  float _312;
  int _313;
  int _314;
  int _315;
  float _325;
  float _385;
  float _386;
  float _387;
  float _388;
  float _389;
  float _390;
  float _406;
  float _407;
  float _408;
  float _409;
  float _410;
  float _411;
  float _435;
  float _436;
  float _437;
  float _438;
  float _439;
  float _440;
  int _168;
  int _206;
  int _207;
  int _213;
  float _221;
  float _226;
  bool _227;
  int _230;
  int _235;
  float4 _237;
  bool _242;
  bool _243;
  int _245;
  float _247;
  float _250;
  bool _256;
  float4 _261;
  int _294;
  bool _318;
  float _329;
  float _330;
  float _331;
  float4 _344;
  float4 _354;
  float4 _366;
  float4 _370;
  float4 _376;
  float4 _380;
  float _415;
  int __loop_jump_target = -1;
  _17 = (int)(SV_Position.x * 0.5f);
  _18 = (int)(SV_Position.y * 0.5f);
  _20 = __3__36__0__0__g_texSkyInscatter.Load(int3(_17, _18, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
  _25 = __3__36__0__0__g_texSkyExtinction.Load(int3(_17, _18, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
  _31 = (int)(uint)((int)(dot(float3(_25.x, _25.y, _25.z), float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f));
  _37 = _global_0[(((int)((uint)((uint)(_frameNumber.x)) + (uint)((uint)(_17)))) & 3)];
  _42 = (int)(SV_Position.x % 2.0f);
  _43 = (int)(SV_Position.y % 2.0f);
  // [sem: _3__36__0__0__g_depthHalf_load]
  _49 = __3__36__0__0__g_depthHalf.Load(int3(((int)((uint)((uint)(_42)) + (uint)((uint)((uint)(_17)) << 1))), ((int)((uint)((uint)(_43)) + (uint)((uint)((uint)(_18)) << 1))), 0));
  _54 = _nearFarProj.x / max(1e-07f, _49.x);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _55 = (_49.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _56 = (int)(uint)(_55);
  _57 = _56 ^ 1;
  _59 = (TEXCOORD.x * 2.0f) + -1.0f;
  _61 = 1.0f - (TEXCOORD.y * 2.0f);
  _63 = max(1e-07f, select(_55, 1.0f, _49.x));
  _99 = mad((_invViewProjRelativeNoJitter[3].z), _63, mad((_invViewProjRelativeNoJitter[3].y), _61, ((_invViewProjRelativeNoJitter[3].x) * _59))) + (_invViewProjRelativeNoJitter[3].w);
  _100 = (mad((_invViewProjRelativeNoJitter[0].z), _63, mad((_invViewProjRelativeNoJitter[0].y), _61, ((_invViewProjRelativeNoJitter[0].x) * _59))) + (_invViewProjRelativeNoJitter[0].w)) / _99;
  _101 = (mad((_invViewProjRelativeNoJitter[1].z), _63, mad((_invViewProjRelativeNoJitter[1].y), _61, ((_invViewProjRelativeNoJitter[1].x) * _59))) + (_invViewProjRelativeNoJitter[1].w)) / _99;
  _102 = (mad((_invViewProjRelativeNoJitter[2].z), _63, mad((_invViewProjRelativeNoJitter[2].y), _61, ((_invViewProjRelativeNoJitter[2].x) * _59))) + (_invViewProjRelativeNoJitter[2].w)) / _99;
  _130 = mad((_viewProjRelativeNoJitterPrev[3].z), _102, mad((_viewProjRelativeNoJitterPrev[3].y), _101, ((_viewProjRelativeNoJitterPrev[3].x) * _100))) + (_viewProjRelativeNoJitterPrev[3].w);
  _135 = (((mad((_viewProjRelativeNoJitterPrev[0].z), _102, mad((_viewProjRelativeNoJitterPrev[0].y), _101, ((_viewProjRelativeNoJitterPrev[0].x) * _100))) + (_viewProjRelativeNoJitterPrev[0].w)) / _130) * 0.5f) + 0.5f;
  _136 = 0.5f - (((mad((_viewProjRelativeNoJitterPrev[1].z), _102, mad((_viewProjRelativeNoJitterPrev[1].y), _101, ((_viewProjRelativeNoJitterPrev[1].x) * _100))) + (_viewProjRelativeNoJitterPrev[1].w)) / _130) * 0.5f);
  // RenoDX: >>> [Patch: AtmospherePairedDepthValidation] [Version: 2.03.00]
  // Description: Uses paired depth for foreground reconstruction.
  if (ATMOSPHERIC_FOLIAGE_FLICKER_FIX != 0.0f && !_55) {
    return RenoDXResolveForegroundFog(int2(_17, _18), float2(_135, _136), _49, _54,
                                     sqrt((_100 * _100) + (_101 * _101) + (_102 * _102)),
                                     _37, int2(_42, _43));
  }
  // RenoDX: <<< [Patch: AtmospherePairedDepthValidation]
  // RenoDX: >>> [Patch: AtmosphereSkyPairedDepthValidation] [Version: 2.03.00]
  // Description: Validates current and history sky pairs before assigning a resolved sky tag.
  if (ATMOSPHERIC_FOLIAGE_FLICKER_FIX != 0.0f && _55) {
    return RenoDXResolveSkyFog(int2(_17, _18), RenoDXSkyHistoryUV(TEXCOORD), _37, int2(_42, _43));
  }
  // RenoDX: <<< [Patch: AtmosphereSkyPairedDepthValidation]
  if ((_55) || (sqrt(((_101 * _101) + (_100 * _100)) + (_102 * _102)) > 128.0f)) {
    _147 = _31;
    _148 = _56;
    _149 = _57;
    _150 = _20.x;
    _151 = _20.y;
    _152 = _20.z;
    _153 = _20.x;
    _154 = _20.y;
    _155 = _20.z;
    _156 = _25.x;
    _157 = _25.y;
    _158 = _25.z;
    _159 = _25.x;
    _160 = _25.y;
    _161 = _25.z;
    _162 = _54;
    _163 = _17;
    _164 = _18;
    _165 = 0;
    _166 = -1;
    while(true) {
      _171 = _147;
      _172 = _148;
      _173 = _149;
      _174 = _150;
      _175 = _151;
      _176 = _152;
      _177 = _153;
      _178 = _154;
      _179 = _155;
      _180 = _156;
      _181 = _157;
      _182 = _158;
      _183 = _159;
      _184 = _160;
      _185 = _161;
      _186 = _162;
      _187 = _163;
      _188 = _164;
      _189 = _165;
      _190 = -1;
      while(true) {
        _278 = _174;
        _279 = _175;
        _280 = _176;
        _281 = _177;
        _282 = _178;
        _283 = _179;
        _284 = _180;
        _285 = _181;
        _286 = _182;
        _287 = _183;
        _288 = _184;
        _289 = _185;
        _290 = _186;
        _291 = _187;
        _292 = _188;
        _293 = _189;
        _206 = min((int)(max((int)(((int)((uint)((uint)(_190)) + (uint)((uint)(_17))))), (int)(0))), (int)(((int)((int)((int)(_bufferSizeAndInvSize.x + 0.5f)) / (int)(4)) + (int)(-1))));
        _207 = min((int)(max((int)(((int)((uint)((uint)(_166)) + (uint)((uint)(_18))))), (int)(0))), (int)(((int)((int)((int)(_bufferSizeAndInvSize.y + 0.5f)) / (int)(4)) + (int)(-1))));
        _213 = _global_0[(((int)((uint)((uint)(_frameNumber.x)) + (uint)((uint)(_206)))) & 3)];
        // [sem: _3__36__0__0__g_depthHalf_load]
        _221 = __3__36__0__0__g_depthHalf.Load(int3(((int)((uint)((uint)((int)(_213) % (int)(2))) + (uint)((uint)((uint)(_206)) << 1))), ((int)((uint)((uint)((int)(_213) / (int)(2))) + (uint)((uint)((uint)(_207)) << 1))), 0));
        _226 = _nearFarProj.x / max(1e-07f, _221.x);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
        _227 = (_221.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
        _230 = (int)(uint)((int)((_172 != 0) && _227));
        _235 = (((int)(uint)(_227)) ^ 1) & ((int)(uint)((int)(_173 != 0)));
        _237 = __3__36__0__0__g_texSkyExtinction.Load(int3(_206, _207, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
        _242 = (dot(float3(_237.x, _237.y, _237.z), float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f);
        _243 = (_171 != 0);
        _245 = (int)(uint)((int)(_243 && _242));
        _247 = max(_54, _226);
        _250 = (_247 - min(_54, _226)) / max(1e-06f, _247);
        if (!((_250 > 0.1f) && (!(_243 && _242)))) {
          _256 = (_250 < _186);
          _261 = __3__36__0__0__g_texSkyInscatter.Load(int3(_206, _207, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
          _278 = min(_174, _261.x);
          _279 = min(_175, _261.y);
          _280 = min(_176, _261.z);
          _281 = max(_177, _261.x);
          _282 = max(_178, _261.y);
          _283 = max(_179, _261.z);
          _284 = min(_180, _237.x);
          _285 = min(_181, _237.y);
          _286 = min(_182, _237.z);
          _287 = max(_183, _237.x);
          _288 = max(_184, _237.y);
          _289 = max(_185, _237.z);
          _290 = select(_256, _250, _186);
          _291 = select(_256, _206, _187);
          _292 = select(_256, _207, _188);
          _293 = 1;
        } else {
          _278 = _174;
          _279 = _175;
          _280 = _176;
          _281 = _177;
          _282 = _178;
          _283 = _179;
          _284 = _180;
          _285 = _181;
          _286 = _182;
          _287 = _183;
          _288 = _184;
          _289 = _185;
          _290 = _186;
          _291 = _187;
          _292 = _188;
          _293 = _189;
        }
        _294 = (int)(_190) + (int)(1);
        if (!(_294 == 2)) {
          _171 = _245;
          _172 = _230;
          _173 = _235;
          _174 = _278;
          _175 = _279;
          _176 = _280;
          _177 = _281;
          _178 = _282;
          _179 = _283;
          _180 = _284;
          _181 = _285;
          _182 = _286;
          _183 = _287;
          _184 = _288;
          _185 = _289;
          _186 = _290;
          _187 = _291;
          _188 = _292;
          _189 = _293;
          _190 = _294;
          continue;
        }
        while(true) {
          _168 = (int)(_166) + (int)(1);
          if (!(_168 == 2)) {
            _147 = _245;
            _148 = _230;
            _149 = _235;
            _150 = _278;
            _151 = _279;
            _152 = _280;
            _153 = _281;
            _154 = _282;
            _155 = _283;
            _156 = _284;
            _157 = _285;
            _158 = _286;
            _159 = _287;
            _160 = _288;
            _161 = _289;
            _162 = _290;
            _163 = _291;
            _164 = _292;
            _165 = _293;
            _166 = _168;
            __loop_jump_target = 146;
            break;
          }
          _298 = _245;
          _299 = _230;
          _300 = _235;
          _301 = _278;
          _302 = _279;
          _303 = _280;
          _304 = _281;
          _305 = _282;
          _306 = _283;
          _307 = _284;
          _308 = _285;
          _309 = _286;
          _310 = _287;
          _311 = _288;
          _312 = _289;
          _313 = _291;
          _314 = _292;
          _315 = _293;
          break;
        }
        if (__loop_jump_target != -1) {
          break;
        }
        break;
      }
      if (__loop_jump_target == 146) {
        __loop_jump_target = -1;
        continue;
      }
      if (__loop_jump_target != -1) {
        break;
      }
      break;
    }
  } else {
    _298 = _31;
    _299 = _56;
    _300 = _57;
    _301 = _20.x;
    _302 = _20.y;
    _303 = _20.z;
    _304 = _20.x;
    _305 = _20.y;
    _306 = _20.z;
    _307 = _25.x;
    _308 = _25.y;
    _309 = _25.z;
    _310 = _25.x;
    _311 = _25.y;
    _312 = _25.z;
    _313 = _17;
    _314 = _18;
    _315 = 0;
  }
  _318 = (_temporalReprojectionParams.w > 0.5f);
  if (!_318) {
    _325 = ((__3__36__0__0__g_depthHalfHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f)).x);
  } else {
    _325 = _49.x;
  }
  _329 = _nearFarProj.x / max(1e-07f, _325);
  _330 = min(_54, _329);
  _331 = max(_54, _329);
  if (!(_298 == 0) || ((_298 == 0) && (!((((_331 - _330) / _331) > ((max(0.0f, (_330 + -20000.0f)) * 0.0001f) + 0.1f)) || _318)))) {
    if (((int)((int)(_299) | (int)(_298)) | (int)(_300)) == 0) {
      // [sem: _3__36__0__0__g_texSkyInscatterHistory_sampleLod]
      _376 = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f);
      // [sem: _3__36__0__0__g_texSkyExtinctionHistory_sampleLod]
      _380 = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f);
      _385 = _380.x;
      _386 = _380.y;
      _387 = _380.z;
      _388 = _376.x;
      _389 = _376.y;
      _390 = _376.z;
    } else {
      // [sem: _3__36__0__0__g_texSkyInscatterHistory_sampleLod]
      _366 = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_135, _136), 0.0f);
      // [sem: _3__36__0__0__g_texSkyExtinctionHistory_sampleLod]
      _370 = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_135, _136), 0.0f);
      _385 = _370.x;
      _386 = _370.y;
      _387 = _370.z;
      _388 = _366.x;
      _389 = _366.y;
      _390 = _366.z;
    }
    if (!(_315 == 0)) {
      _406 = min(max(_388, _301), _304);
      _407 = min(max(_389, _302), _305);
      _408 = min(max(_390, _303), _306);
      _409 = min(max(_385, _307), _310);
      _410 = min(max(_386, _308), _311);
      _411 = min(max(_387, _309), _312);
    } else {
      _406 = _388;
      _407 = _389;
      _408 = _390;
      _409 = _385;
      _410 = _386;
      _411 = _387;
    }
    _415 = select(((((int)(_37) % (int)(2)) != _42) || (((int)(_37) / (int)(2)) != _43)), 1.0f, 0.8f);
    _435 = (lerp(_20.x, _406, _415));  // [sem: blended]
    _436 = (lerp(_20.y, _407, _415));  // [sem: blended]
    _437 = (lerp(_20.z, _408, _415));  // [sem: blended]
    _438 = (lerp(_25.x, _409, _415));  // [sem: blended]
    _439 = (lerp(_25.y, _410, _415));  // [sem: blended]
    _440 = (lerp(_25.z, _411, _415));  // [sem: blended]
  } else {
    _344 = __3__36__0__0__g_texSkyInscatter.Load(int3(_313, _314, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
    if (!((_315 == 0) && (_55 ^ (_325 < 1e-07f)))) {
      _354 = __3__36__0__0__g_texSkyExtinction.Load(int3(_313, _314, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
      _435 = _344.x;  // [sem: blended]
      _436 = _344.y;  // [sem: blended]
      _437 = _344.z;  // [sem: blended]
      _438 = _354.x;  // [sem: blended]
      _439 = _354.y;  // [sem: blended]
      _440 = _354.z;  // [sem: blended]
    } else {
      _435 = _344.x;  // [sem: blended]
      _436 = _344.y;  // [sem: blended]
      _437 = _344.z;  // [sem: blended]
      _438 = 0.0f;  // [sem: blended]
      _439 = 0.0f;  // [sem: blended]
      _440 = 0.0f;  // [sem: blended]
    }
  }
  SV_Target.x = _435;
  SV_Target.y = _436;
  SV_Target.z = _437;
  // RenoDX: >>> [Patch: AtmospherePairedDepthValidation] [Version: 2.03.00]
  // Description: Tags sky depth when validation is enabled; Off preserves the native alpha.
  SV_Target.w = ATMOSPHERIC_FOLIAGE_FLICKER_FIX != 0.0f ? 0.0f : 1.0f;
  // RenoDX: <<< [Patch: AtmospherePairedDepthValidation]
  SV_Target_1.x = _438;
  SV_Target_1.y = _439;
  SV_Target_1.z = _440;
  SV_Target_1.w = 0.0f;
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
