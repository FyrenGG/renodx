// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "../common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t152, space36);

StructuredBuffer<uint> __3__37__0__0__g_histogram : register(t4, space37);

StructuredBuffer<uint> __3__37__0__0__g_histogram2 : register(t5, space37);

StructuredBuffer<uint> __3__37__0__0__g_histogramR : register(t6, space37);

StructuredBuffer<uint> __3__37__0__0__g_histogramG : register(t7, space37);

StructuredBuffer<uint> __3__37__0__0__g_histogramB : register(t8, space37);

RWStructuredBuffer<float> __3__39__0__1__g_exposureUAV : register(u8, space39);

RWStructuredBuffer<float4> __3__39__0__1__g_autoWhiteBalanceColorUAV : register(u14, space39);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b25, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b1, space35) {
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

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _param0 : packoffset(c000.x);
  float4 _param1 : packoffset(c001.x);
  float4 _param2 : packoffset(c002.x);
  float4 _param3 : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticVoxelSampler : register(s12, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

// RenoDX: >>> [Patch: PerceptualAEAdaptingField] [Version: 1.12.02]
// Description: The auto-exposure histogram stores luminance in a log2 domain that is normalised to the
// 0..255 bin range by a per-frame scale/bias pair (_param0.x / _param0.y). The vanilla shader only ever
// converts a bin back to linear luminance via exp2(), so there is no reusable inverse. The perceptual
// auto-exposure path below needs the *log2* luminance of a bin so it can average the adapting field
// geometrically instead of arithmetically; this helper is that missing inverse and performs no
// conversion of its own beyond undoing the bin normalisation.
float DecodeHistogramLog2Luminance(float histogram_bin, float histogram_scale, float histogram_bias) {
  float normalized_bin = histogram_bin * 0.00390625f;
  float shifted_bin = normalized_bin - histogram_bias;
  return shifted_bin / histogram_scale;
}
// RenoDX: <<< [Patch: PerceptualAEAdaptingField]
groupshared uint _global_0[256];
groupshared uint _global_1[256];
groupshared uint _global_2[768];

[numthreads(256, 1, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _41;
  bool _157;
  int _164;
  float _165;
  int _178;
  float _179;
  float _180;
  float _181;
  float _182;
  float _183;
  float _184;
  int _222;
  int _277;
  float _308;
  float _403;
  int _405;
  float _406;
  float _407;
  float _446;
  float _449;
  float _478;
  bool _657;
  int _665;
  float _666;
  int _679;
  float _680;
  float _681;
  float _682;
  float _683;
  int _712;
  float _713;
  int _727;
  float _728;
  float _729;
  float _730;
  float _731;
  int _760;
  float _761;
  int _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _906;
  float _907;
  float _919;
  float _945;
  float _946;
  float _947;
  float _948;
  float _972;
  float _973;
  int _974;
  float _994;
  float _995;
  int _996;
  float _1016;
  float _1017;
  int _1018;
  float _44;
  uint _58;
  int _61;
  int _64;
  int _65;
  int _67;
  int _70;
  int _72;
  int _74;
  int _77;
  int _79;
  int _81;
  int _84;
  uint _90;
  uint _102;
  uint _114;
  uint _126;
  uint _138;
  bool _148;
  float _160;
  float _162;
  int _168;
  float _171;
  int _172;
  int _192;
  float _194;
  float _195;
  float _198;
  float _199;
  float _201;
  float _202;
  float _203;
  float _205;
  float _206;
  int _207;
  float _210;
  float _218;
  float _219;
  float _220;
  float4 _224;
  float4 _249;
  int _259;
  int _260;
  int _261;
  int _274;
  float _287;
  float _291;
  float _309;
  float _319;
  float _321;
  float _324;
  float _336;
  float _342;
  float _347;
  float _350;
  float _353;
  float _354;
  float _357;
  float _362;
  float _370;
  float _371;
  float _372;
  float _379;
  float _385;
  int _410;
  float _412;
  float _419;
  float _420;
  int _421;
  float _425;
  float _429;
  float _432;
  bool _436;
  float _438;
  float _441;
  float _462;
  float _474;
  uint _486;
  int _489;
  int _492;
  int _495;
  int _496;
  int _498;
  int _500;
  int _502;
  int _506;
  int _508;
  int _510;
  int _512;
  int _516;
  int _518;
  int _520;
  int _522;
  uint _537;
  uint _559;
  uint _581;
  uint _603;
  uint _625;
  bool _645;
  float _663;
  int _669;
  float _672;
  int _673;
  int _691;
  float _693;
  float _694;
  float _697;
  float _698;
  float _701;
  float _702;
  int _703;
  float _710;
  int _716;
  float _719;
  int _720;
  float _723;
  int _739;
  float _741;
  float _742;
  float _745;
  float _746;
  float _749;
  float _750;
  int _751;
  float _758;
  int _764;
  float _767;
  int _768;
  float _771;
  int _787;
  float _789;
  float _790;
  float _793;
  float _794;
  float _797;
  float _798;
  int _799;
  float _805;
  float _811;
  float _812;
  float _813;
  float _814;
  float _816;
  float _817;
  float _818;
  float _820;
  float _821;
  float _823;
  float _846;
  float _847;
  float _848;
  float _853;
  float _858;
  float _863;
  float _868;
  float _880;
  float _886;
  float _889;
  float _897;
  float _908;
  float _952;
  float _955;
  float _956;
  float _957;
  float _958;
  int _977;
  float _979;
  float _986;
  float _987;
  int _988;
  float _992;
  int _999;
  float _1001;
  float _1008;
  float _1009;
  int _1010;
  float _1014;
  int _1021;
  float _1023;
  float _1030;
  float _1031;
  int _1032;
  float _1036;
  float _1038;
  float _1042;
  float _1043;
  float _1044;
  int __loop_jump_target = -1;
  if (!(_underwaterLightExtinction == 0.0f)) {
    // [sem: expr_sat]
    _41 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
  } else {
    _41 = 0.0f;  // [sem: expr_sat]
  }
  _44 = ((_41 * 19.0f) + 1.0f) * _param1.z;
  if ((int)(SV_GroupID.x) == 0) {
    _58 = (uint)(SV_GroupIndex) << 2;
    _61 = __3__37__0__0__g_histogram[_58];
    _64 = __3__37__0__0__g_histogram2[_58];
    _65 = (int)(_58) | (int)(1);
    _67 = __3__37__0__0__g_histogram[_65];
    _70 = __3__37__0__0__g_histogram2[_65];
    _72 = (int)(_58) | (int)(2);
    _74 = __3__37__0__0__g_histogram[_72];
    _77 = __3__37__0__0__g_histogram2[_72];
    _79 = (int)(_58) | (int)(3);
    _81 = __3__37__0__0__g_histogram[_79];
    _84 = __3__37__0__0__g_histogram2[_79];
    _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)(((int)max((uint)(((int)max((uint)(_61), (uint)(_67)))), (uint)(_74)))), (uint)(_81)));
    _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)(((int)max((uint)(((int)max((uint)(_64), (uint)(_70)))), (uint)(_77)))), (uint)(_84)));
    GroupMemoryBarrierWithGroupSync();
    if ((uint)(int)(SV_GroupIndex) < (uint)32) {
      _90 = (uint)(SV_GroupIndex) + (uint)(32);
      _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_0[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_0[min((uint)(_90), 255u)]))));
      _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_1[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_1[min((uint)(_90), 255u)]))));
    }
    GroupMemoryBarrierWithGroupSync();
    if ((uint)(int)(SV_GroupIndex) < (uint)16) {
      _102 = (uint)(SV_GroupIndex) + (uint)(16);
      _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_0[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_0[min((uint)(_102), 255u)]))));
      _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_1[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_1[min((uint)(_102), 255u)]))));
    }
    GroupMemoryBarrierWithGroupSync();
    if ((uint)(int)(SV_GroupIndex) < (uint)8) {
      _114 = (uint)(SV_GroupIndex) + (uint)(8);
      _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_0[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_0[min((uint)(_114), 255u)]))));
      _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_1[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_1[min((uint)(_114), 255u)]))));
    }
    GroupMemoryBarrierWithGroupSync();
    if ((uint)(int)(SV_GroupIndex) < (uint)4) {
      _126 = (uint)(SV_GroupIndex) + (uint)(4);
      _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_0[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_0[min((uint)(_126), 255u)]))));
      _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_1[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_1[min((uint)(_126), 255u)]))));
    }
    GroupMemoryBarrierWithGroupSync();
    if ((uint)(int)(SV_GroupIndex) < (uint)2) {
      _138 = (uint)(SV_GroupIndex) + (uint)(2);
      _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_0[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_0[min((uint)(_138), 255u)]))));
      _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = ((int)max((uint)((_global_1[min((uint)((int)(SV_GroupIndex)), 255u)])), (uint)((_global_1[min((uint)(_138), 255u)]))));
    }
    GroupMemoryBarrierWithGroupSync();
    _148 = ((int)(SV_GroupIndex) == 0);
    if (_148) {
      _global_0[0] = ((int)max((uint)((_global_0[0])), (uint)((_global_0[1]))));
      _global_1[0] = ((int)max((uint)((_global_1[0])), (uint)((_global_1[1]))));
      _157 = _148;
    } else {
      _157 = false;
    }
    GroupMemoryBarrierWithGroupSync();
    if (_157) {
      _160 = (float)((uint)((uint)(_global_0[0])));
      _162 = 1.0f / max(1e-06f, _160);
      _164 = 0;
      _165 = 0.0f;
      while(true) {
        _168 = __3__37__0__0__g_histogram[_164];
        _171 = (((float)((uint)((uint)(_168)))) * _162) + _165;
        _172 = (int)(_164) + (int)(1);
        if (!(_172 == 256)) {
          _164 = _172;
          _165 = _171;
          continue;
        }
        _178 = 0;
        _179 = 0.0f;
        _180 = 0.0f;
        _181 = (_171 * _param1.x);
        _182 = (_171 * _param1.y);
        _183 = 0.0f;
        _184 = 0.0f;
        while(true) {
          _192 = __3__37__0__0__g_histogram[_178];
          _194 = ((float)((uint)((uint)(_192)))) * _162;
          _195 = min(_181, _194);
          _198 = _182 - _195;
          _199 = min(_198, (_194 - _195));
          _201 = exp2(((((float)((uint)((uint)(_178)))) * 0.00390625f) - _param0.y) / _param0.x) * _199;
          _202 = _201 + _179;
          _203 = _199 + _180;
          _205 = _201 + _183;
          _206 = (_201 * _201) + _184;
          _207 = (int)(_178) + (int)(1);
          if (!(_207 == 256)) {
            _178 = _207;
            _179 = _202;
            _180 = _203;
            _181 = (_181 - _195);
            _182 = (_198 - _199);
            _183 = _205;
            _184 = _206;
            continue;
          }
          _210 = _205 * 0.00390625f;
          // RenoDX: >>> [Patch: AutoExposureEnvironmentBias] [Version: 1.12.02]
          // Description: The game clamps the metered histogram mean into a per-scene luminance window
          // (_param1.z / _param1.w) that the environment author picked. Those clamps are tuned for the
          // game's own SDR exposure placement curve and, in the perceptual auto-exposure mode, they
          // truncate the measured scene statistics before the perceptual solve ever sees them, which
          // pins indoor/outdoor transitions to the authored window instead of the real scene. This block
          // turns the clamp pair into a blendable pair: at Environment Bias 1 the authored window is used
          // unchanged (identical to vanilla), at 0 the window is opened to 0..65536 so the perceptual path
          // meters the visible scene directly. Only the perceptual mode reads the blend; every other mode
          // keeps the authored clamps verbatim. The histogram-mean clamp line at the end of the block is
          // the vanilla expression with the inline _param1.z/_param1.w clamps replaced by the blendable
          // _ae_min_lum/_ae_max_lum locals; that identifier substitution is its only change.
          // 2.04.00: the game now pre-scales the authored minimum by an underwater depth factor
          // (_44 = (1 + 19 * depth) * _param1.z, computed at the top of main), so the authored side
          // of the blend reads _44 rather than _param1.z and keeps that native underwater boost.
          float _ae_min_lum = _44;
          float _ae_max_lum = _param1.w;
          if (IMPROVED_AUTO_EXPOSURE == 2) {
            float _psychov17_environment_bias = saturate(AE_ENVIRONMENT_BIAS);
            _ae_min_lum = lerp(0.0f, _ae_min_lum, _psychov17_environment_bias);
            _ae_max_lum = lerp(65536.0f, _ae_max_lum, _psychov17_environment_bias);
          }
          _218 = min(max((_202 / max(_203, 0.0001f)), _ae_min_lum), _ae_max_lum);
          // RenoDX: <<< [Patch: AutoExposureEnvironmentBias]
          _219 = sqrt(max(1e-09f, ((_206 * 0.00390625f) - (_210 * _210))));
          _220 = max(1e-06f, _218);
          // RenoDX: >>> [Patch: AutoExposureTargetLuminanceFilter] [Version: 1.12.02]
          // Description: _220 is the raw per-frame histogram mean. It jitters frame to frame because the
          // histogram is rebuilt from a jittered, temporally-reprojected frame, and that jitter is
          // amplified by the exponential exposure placement curve further down, producing visible
          // exposure and bloom shimmer on otherwise static scenes. This introduces a separate filtered
          // target that the exposure curve consumes instead of the raw mean. It is initialised to the raw
          // mean, so with every RenoDX auto-exposure option off it is bit-identical to vanilla; the
          // smoothing blocks below only overwrite it for the improved auto-exposure modes. The raw mean
          // _220 is still what gets published to the exposure buffer slots that other passes read as the
          // unfiltered meter. This and the bloom-side GlareSourcePreFilter are partial mitigations of
          // the same TAA-jitter bloom shimmer; neither removes it entirely, and the improved
          // auto-exposure modes benefit most.
          float _smoothed_target_yf = _220;
          // RenoDX: <<< [Patch: AutoExposureTargetLuminanceFilter]

          // RenoDX: >>> [Patch: AutoExposureModeMatchedHistory] [Version: 1.12.02]
          // Description: Slot 13 stores both history validity and the AE mode that wrote the exposure state as 1 + IMPROVED_AUTO_EXPOSURE. Treating the slot as a boolean lets Perceptual AE reuse Vanilla or Custom AE history slots with incompatible meanings, which can seed stale fast/slow adaptation state after mode or preset changes. This validates the marker and only reuses history when the stored mode matches the active mode.
          float _ae_history_state_raw = __3__39__0__1__g_exposureUAV[13];
          bool _ae_history_valid =
              (_ae_history_state_raw > 0.5f) && !isnan(_ae_history_state_raw) && !isinf(_ae_history_state_raw);
          float _ae_previous_mode = _ae_history_valid ? (floor(_ae_history_state_raw + 0.5f) - 1.0f) : -1.0f;
          bool _ae_mode_matches_history = abs(_ae_previous_mode - IMPROVED_AUTO_EXPOSURE) < 0.5f;
          bool _ae_temporal_continuity = !(_temporalReprojectionParams.w > 0.5f);
          bool _ae_can_reuse_history = _ae_history_valid && _ae_temporal_continuity && _ae_mode_matches_history;
          // RenoDX: <<< [Patch: AutoExposureModeMatchedHistory]

          // RenoDX: >>> [Patch: PerceptualAEAdaptingField] [Version: 1.12.02]
          // Description: The vanilla meter is a single arithmetic mean over the whole histogram, so a
          // small very bright or very dark region drags the exposure target away from what the viewer is
          // actually adapted to. Perceptual AE instead needs a "sustained background" estimate. This
          // block walks the histogram, discards the darkest 20% and brightest 20% of the accumulated
          // weight, and averages the remaining central band in log2 luminance (a geometric mean), which
          // is the domain visual adaptation actually operates in. Bin 0 is skipped because it collects
          // clamped/black pixels. Kraft & Brainard (1999, PNAS 96:307-312) show simple local-surround,
          // spatial-mean or max-flux rules are individually insufficient under natural viewing, so this
          // stays an engineering background estimate rather than a claim of a full appearance model.
          // The block only runs in the perceptual mode; every other mode leaves the field at the raw mean.
          float _psychov17_field_yf = _220;
          [branch]
          if (IMPROVED_AUTO_EXPOSURE == 2) {
            float _psychov17_band_lo = _171 * 0.20000000298023224f;
            float _psychov17_band_hi = _171 * 0.800000011920929f;
            int _psychov17_bin = 0;
            float _psychov17_sum_log = 0.0f;
            float _psychov17_sum_weight = 0.0f;
            float _psychov17_remaining_lo = _psychov17_band_lo;
            float _psychov17_remaining_hi = _psychov17_band_hi;
            while (true) {
              int _psychov17_count_i = __3__37__0__0__g_histogram[_psychov17_bin];
              float _psychov17_count = float((uint)_psychov17_count_i) * _162;
              float _psychov17_skip = min(_psychov17_remaining_lo, _psychov17_count);
              float _psychov17_after_skip = _psychov17_count - _psychov17_skip;
              float _psychov17_next_lo = _psychov17_remaining_lo - _psychov17_skip;
              float _psychov17_window = max(0.0f, _psychov17_remaining_hi - _psychov17_skip);
              float _psychov17_take = min(_psychov17_window, _psychov17_after_skip);
              float _psychov17_next_hi = _psychov17_window - _psychov17_take;
              if ((_psychov17_take > 0.0f) && (_psychov17_bin != 0)) {
                float _psychov17_log_yf = DecodeHistogramLog2Luminance(float((uint)_psychov17_bin), _param0.x, _param0.y);
                _psychov17_sum_log = (_psychov17_take * _psychov17_log_yf) + _psychov17_sum_log;
                _psychov17_sum_weight = _psychov17_take + _psychov17_sum_weight;
              }
              int _psychov17_next_bin_index = _psychov17_bin + 1;
              bool _psychov17_done = (_psychov17_next_bin_index == 256);
              if (!_psychov17_done) {
                _psychov17_bin = _psychov17_next_bin_index;
                _psychov17_remaining_lo = _psychov17_next_lo;
                _psychov17_remaining_hi = _psychov17_next_hi;
                continue;
              }
              if (_psychov17_sum_weight <= 0.0f) {
                _psychov17_field_yf = 0.0f;
              } else {
                float _psychov17_weight_safe = max(_psychov17_sum_weight, 9.999999747378752e-05f);
                float _psychov17_log_mean = _psychov17_sum_log / _psychov17_weight_safe;
                _psychov17_field_yf = exp2(_psychov17_log_mean);
              }
              break;
            }
          }
          // RenoDX: <<< [Patch: PerceptualAEAdaptingField]

          // RenoDX: >>> [Patch: PerceptualAEFieldSmoothing] [Version: 1.12.02]
          // Description: Perceptual AE computes a central 20-80% geometric field in the branch above, but the shared target smoothing block was chained as an else-if and was therefore unreachable for IMPROVED_AUTO_EXPOSURE == 2. Run the smoothing block independently so Perceptual AE feeds the filtered PsychoV17 field into the exposure solve instead of falling back to the raw histogram mean. Slot 19 of the exposure buffer carries the previous frame's filtered target; it is only reused when the mode-matched history check above says the stored state belongs to the active mode.
          [branch]
          if ((IMPROVED_AUTO_EXPOSURE == 1) || (IMPROVED_AUTO_EXPOSURE == 2)) {
            float _prevFilteredTarget = __3__39__0__1__g_exposureUAV[19];
            bool _prevFilteredTargetValid =
                _ae_can_reuse_history && (_prevFilteredTarget > 0.0001f) && !isnan(_prevFilteredTarget) &&
                !isinf(_prevFilteredTarget);
            float _targetSmoothAlpha = 1.0f;
            if (AE_TARGET_SMOOTHING_TIME > 0.0f) {
              float _targetSmoothTau = max(AE_TARGET_SMOOTHING_TIME, 9.999999747378752e-05f);
              _targetSmoothAlpha = 1.0f - exp(-_timeNoScale.z / _targetSmoothTau);
            }
            if (IMPROVED_AUTO_EXPOSURE == 1) {
              // Smoothed AE only: low-pass the raw histogram target before the
              // legacy exposure shaping below.
              if (_prevFilteredTargetValid) {
                float _logPrev = log2(_prevFilteredTarget);
                float _logCur = log2(_220);
                float _logSmooth = lerp(_logPrev, _logCur, _targetSmoothAlpha);
                _smoothed_target_yf = exp2(_logSmooth);
              }
            } else {
              // Perceptual AE keeps the scalar target dynamic, but filters the
              // target field in log space so low outdoor gains do not twitch
              // frame-to-frame from raw histogram noise.
              _smoothed_target_yf = max(_psychov17_field_yf, 9.999999747378752e-05f);
              if (_prevFilteredTargetValid) {
                float _logPrev = log2(_prevFilteredTarget);
                float _logCur = log2(_smoothed_target_yf);
                float _logSmooth = lerp(_logPrev, _logCur, _targetSmoothAlpha);
                _smoothed_target_yf = exp2(_logSmooth);
              }
            }
          }
          // RenoDX: <<< [Patch: PerceptualAEFieldSmoothing]

          // RenoDX: >>> [Patch: PerceptualAETargetBounds] [Version: 1.12.02]
          // Description: Perceptual AE drives exposure from a measured adaptation state, which by design
          // has no fixed anchor - a uniformly dark or uniformly bright scene will be pulled back toward
          // mid grey no matter how dark or bright it really was. These two optional user bounds put a
          // floor and a ceiling on the perceptual *target* luminance so scenes that should stay dark stay
          // dark and scenes that should stay bright stay bright. A bound of 0 means "unset". When both are
          // set the maximum is raised to at least the minimum so an inverted pair cannot produce an empty
          // interval. The bounds are read here and applied to the target further down; no other mode
          // observes them.
          float _psychov17_min_target_yf = 0.0f;
          float _psychov17_max_target_yf = 0.0f;
          bool _psychov17_has_min_target = false;
          bool _psychov17_has_max_target = false;
          bool _psychov17_has_target_bounds = false;
          if (IMPROVED_AUTO_EXPOSURE == 2) {
            _psychov17_min_target_yf = AE_PERCEPTUAL_MIN_BRIGHTNESS;
            _psychov17_max_target_yf = AE_PERCEPTUAL_MAX_BRIGHTNESS;
            _psychov17_has_min_target = _psychov17_min_target_yf > 0.0f;
            _psychov17_has_max_target = _psychov17_max_target_yf > 0.0f;
            _psychov17_has_target_bounds = _psychov17_has_min_target || _psychov17_has_max_target;
            if (_psychov17_has_target_bounds) {
              if (_psychov17_has_min_target && _psychov17_has_max_target) {
                _psychov17_max_target_yf = max(_psychov17_max_target_yf, _psychov17_min_target_yf);
              }
            }
          }
          // RenoDX: <<< [Patch: PerceptualAETargetBounds]
          _222 = 1;
          while(true) {
            _224 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_222) + (int)(20)))];
            _249 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_222) + (int)(36)))];
            _259 = (int)(floor((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x * _224.w) + _249.x));
            _260 = (int)(floor((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y * _224.w) + _249.y));
            _261 = (int)(floor((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z * _224.w) + _249.z));
            if (!(((((int)_259 >= (int)((int)(_224.x + -63.0f))) && ((int)_259 < (int)((int)(_224.x + 63.0f)))) && (((int)_260 >= (int)((int)(_224.y + -31.0f))) && ((int)_260 < (int)((int)(_224.y + 31.0f))))) && (((int)_261 >= (int)((int)(_224.z + -63.0f))) && ((int)_261 < (int)((int)(_224.z + 63.0f)))))) {
              _274 = (int)(_222) + (int)(1);
              if ((uint)_274 < (uint)8) {
                _222 = _274;
                continue;
              } else {
                _277 = -10000;
              }
            } else {
              _277 = _222;
            }
            if (!((uint)_277 > (uint)3)) {
              _287 = 1.0f / ((float)((uint)((uint)(1) << (_277 & 31))));
              _291 = frac(__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z * _287);
              // [sem: expr_sat]
              _308 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x * _287), (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y * _287), (((((float)((uint)((uint)((uint)(_277)) * (uint)(66)))) + 1.0f) + ((select((_291 < 0.0f), 1.0f, 0.0f) + _291) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _308 = 1.0f;  // [sem: expr_sat]
            }
            _309 = sqrt(_308);
            // RenoDX: >>> [Patch: PerceptualAESkyVisibilityBias] [Version: 1.12.02]
            // Description: _309 is a sky-visibility term sampled from the voxel sky-occlusion clipmap; the
            // game uses it to reshape its exposure placement curve, so indoor spaces are metered
            // differently from open sky. In perceptual AE that heuristic fights the measured adaptation
            // state, because the exposure scalar is already derived from what the viewer is adapted to
            // rather than from the game's authored placement. Richer environmental context can help colour
            // constancy beyond reduced-cue setups (Gegenfurtner et al. 2024, PMCID: PMC10910556), so the
            // term is faded toward a neutral 0.5 rather than removed: at Environment Bias 1 the sampled
            // value is used unchanged (vanilla behaviour) and at 0 the placement curve sees a constant
            // half-open-sky context. Only the perceptual mode is affected.
            if (IMPROVED_AUTO_EXPOSURE == 2) {
              float _psychov17_environment_bias = saturate(AE_ENVIRONMENT_BIAS);
              _309 = lerp(0.5f, _309, _psychov17_environment_bias);
            }
            // RenoDX: <<< [Patch: PerceptualAESkyVisibilityBias]
            // RenoDX: >>> [Patch: AutoExposureTargetLuminanceFilter] [Version: 1.12.02]
            // Description: Consumption sites for the filtered exposure target introduced by the
            // [Patch: AutoExposureTargetLuminanceFilter] block above: the exposure placement curve
            // inputs (_319, _321, _347, _370) read _smoothed_target_yf in place of the raw per-frame
            // histogram mean _220, so the exponential placement curve no longer amplifies TAA-jitter
            // frame-to-frame meter noise into exposure and bloom shimmer. Only that identifier
            // substitution differs from vanilla on those four lines; the interleaved lines without a
            // _smoothed_target_yf reference are unmodified vanilla code kept inside the block for
            // contiguity. With every RenoDX auto-exposure option off the filtered target equals the
            // raw mean and the whole cluster is bit-identical to vanilla.
            _319 = (saturate((2.0f / (exp2(_smoothed_target_yf * -144.2695f) + 1.0f)) + -1.0f) * (_309 + 2.0f)) + (-1.5f - _309);
            _321 = log2(saturate(_smoothed_target_yf));
            _324 = _309 * 2.5f;
            _336 = (_219 * 10.0f) / max(1e-09f, _218);
            _342 = __3__39__0__1__g_autoWhiteBalanceColorUAV[1].w;
            _347 = min(max(_smoothed_target_yf, 0.0001f), 7.0f);
            _350 = saturate((_347 + -0.01f) * 0.14306152f);  // [sem: expr_sat]
            _353 = saturate((_347 + -0.0001f) * 101.0101f);  // [sem: expr_sat]
            _354 = _353 * 2.0f;
            _357 = (_353 * 3.0f) + -3.0f;
            _362 = _357 - (_357 * _350);
            _370 = (log2(_smoothed_target_yf * 8.0f) - _362) - ((((_354 + -3.5f) + ((3.0f - _354) * _350)) - _362) * sqrt(saturate(_309)));
            // RenoDX: <<< [Patch: AutoExposureTargetLuminanceFilter]
            _371 = exp2(_370);
            // RenoDX: >>> [Patch: PerceptualAEHistoryReset] [Version: 1.12.02]
            // Description: The game's exposure target is a static placement curve: it maps the current
            // meter straight to a gain with no memory, and all temporal behaviour comes from the
            // asymmetric filter further down. Perceptual AE instead models the viewer's adaptation state
            // explicitly and derives the gain from the ratio between where the viewer is adapted and where
            // the scene wants them to be. This block predicts that state.
            //
            // The state chases the filtered field exponentially in log luminance,
            //   alpha = 1 - exp(-dt / tau),
            // with tau selected by direction. Brightening uses the short-term constant directly.
            // Darkening is weighted by Rushton-Henry steady-state cone bleaching of the *previous* state:
            //   p_bleached = I / (I + I0), I0 ~= 10^4.3 troland,
            // so a dim preadaptation recovers on the short branch while a bright preadaptation drags the
            // long branch in. Reference direction: Webster (2011) on multi-timescale visual adaptation and
            // Stockman et al. (JOV 2006) on bleaching-dominated high-light regulation.
            //
            // Slots 9/10/11 hold the signed fast carryover, the adapted field and the signed slow
            // carryover. Those slots mean different things in the other AE modes, so every read is gated
            // by the mode-matched history check; on a mismatch or a temporal reset the state snaps to the
            // current field instead of inheriting an incompatible one. Nothing here is read outside the
            // perceptual mode.
            float _psychov17_predicted_fast_eqbg = 0.0f;
            float _psychov17_predicted_slow_eqbg = 0.0f;
            float _psychov17_predicted_current_state_yf = max(_smoothed_target_yf, 9.999999747378752e-05f);
            if (IMPROVED_AUTO_EXPOSURE == 2) {
              float _psychov17_predicted_field_yf = max(_smoothed_target_yf, 9.999999974752427e-07f);
              float _psychov17_prev_fast_eqbg = __3__39__0__1__g_exposureUAV[9];
              float _psychov17_prev_field_raw = __3__39__0__1__g_exposureUAV[10];
              float _psychov17_prev_field_yf = max(_psychov17_prev_field_raw, 9.999999974752427e-07f);
              float _psychov17_prev_slow_eqbg = __3__39__0__1__g_exposureUAV[11];
              bool _psychov17_prev_fast_valid =
                  _ae_can_reuse_history && !isnan(_psychov17_prev_fast_eqbg) && !isinf(_psychov17_prev_fast_eqbg);
              bool _psychov17_prev_field_valid =
                  _ae_can_reuse_history && (_psychov17_prev_field_raw > 0.0f) && !isnan(_psychov17_prev_field_raw) &&
                  !isinf(_psychov17_prev_field_raw);
              bool _psychov17_prev_slow_valid =
                  _ae_can_reuse_history && !isnan(_psychov17_prev_slow_eqbg) && !isinf(_psychov17_prev_slow_eqbg);
              float _psychov17_prev_current_state_yf = _psychov17_prev_field_yf;
              if (_psychov17_prev_fast_valid) {
                _psychov17_prev_current_state_yf += _psychov17_prev_fast_eqbg;
              }
              if (_psychov17_prev_slow_valid) {
                _psychov17_prev_current_state_yf += _psychov17_prev_slow_eqbg;
              }
              _psychov17_prev_current_state_yf = max(_psychov17_prev_current_state_yf, 9.999999747378752e-05f);
              float _psychov17_tau_fast = max(AE_DARK_TO_LIGHT_TIME, 0.10000000149011612f);
              float _psychov17_tau_slow = max(AE_LIGHT_TO_DARK_TIME, 0.10000000149011612f);
              if (!_ae_can_reuse_history) {
                _psychov17_predicted_current_state_yf = _psychov17_predicted_field_yf;
              } else if (!_psychov17_prev_field_valid) {
                _psychov17_predicted_current_state_yf = _psychov17_predicted_field_yf;
              } else if ((_psychov17_predicted_field_yf <= 0.0f) || isnan(_psychov17_predicted_field_yf) || isinf(_psychov17_predicted_field_yf)) {
                _psychov17_predicted_current_state_yf = _psychov17_prev_current_state_yf;
              } else {
                bool _psychov17_brightening = _psychov17_predicted_field_yf > _psychov17_prev_current_state_yf;
                float _psychov17_tau_state = _psychov17_tau_fast;
                if (!_psychov17_brightening) {
                  float _psychov17_prev_state_td =
                      max(_psychov17_prev_current_state_yf, 0.0f) * RENODX_DIFFUSE_WHITE_NITS * 4.0f;
                  float _psychov17_bleached_fraction =
                      _psychov17_prev_state_td / (_psychov17_prev_state_td + 20000.0f);
                  _psychov17_tau_state =
                      lerp(_psychov17_tau_fast, _psychov17_tau_slow, saturate(_psychov17_bleached_fraction));
                }
                float _psychov17_alpha_state =
                    1.0f - exp((-_timeNoScale.z) / _psychov17_tau_state);
                float _psychov17_log_prev_state = log2(_psychov17_prev_current_state_yf);
                float _psychov17_log_target_state = log2(_psychov17_predicted_field_yf);
                float _psychov17_log_current_state =
                    lerp(_psychov17_log_prev_state, _psychov17_log_target_state, _psychov17_alpha_state);
                _psychov17_predicted_current_state_yf = exp2(_psychov17_log_current_state);
              }
              float _psychov17_state_delta_yf =
                  _psychov17_predicted_current_state_yf - _psychov17_predicted_field_yf;
              _psychov17_predicted_fast_eqbg = min(_psychov17_state_delta_yf, 0.0f);
              _psychov17_predicted_slow_eqbg = max(_psychov17_state_delta_yf, 0.0f);
              _psychov17_predicted_current_state_yf = max(
                  _psychov17_predicted_field_yf + _psychov17_predicted_fast_eqbg + _psychov17_predicted_slow_eqbg,
                  9.999999747378752e-05f);
            }
            // RenoDX: <<< [Patch: PerceptualAEHistoryReset]
            _372 = 0.8333333f / _371;
            // RenoDX: >>> [Patch: PerceptualAETargetGain] [Version: 1.12.02]
            // Description: Replaces the game's exposure-placement gain with a perceptual one in
            // IMPROVED_AUTO_EXPOSURE == 2 only. The consuming tonemap builds
            //   current_average = adapted field + residual carryover
            //   target_average  = current_average * exposure_gain
            // so the gain has to encode the ratio between the predicted live adaptation anchor computed
            // above and the desired perceptual target average, rather than the game's authored curve. The
            // target average starts as the filtered field and is then constrained by the optional
            // perceptual min/max brightness bounds. The final ratio is clamped to 1e-4..16 so a
            // near-zero adaptation anchor cannot produce an unbounded exposure spike.
            if (IMPROVED_AUTO_EXPOSURE == 2) {
              float _ae2_target_field_yf = max(_smoothed_target_yf, 9.999999747378752e-05f);
              float _ae2_target_average_yf = _ae2_target_field_yf;
              if (_psychov17_has_min_target) {
                _ae2_target_average_yf = max(_ae2_target_average_yf, _psychov17_min_target_yf);
              }
              if (_psychov17_has_max_target) {
                _ae2_target_average_yf = min(_ae2_target_average_yf, _psychov17_max_target_yf);
              }
              _372 = clamp(
                  _ae2_target_average_yf / _psychov17_predicted_current_state_yf,
                  9.999999747378752e-05f,
                  16.0f);
            }
            // RenoDX: <<< [Patch: PerceptualAETargetGain]
            // RenoDX: >>> [Patch: AutoExposureAdaptationSpeed] [Version: 1.12.02]
            // Description: Two changes to the game's asymmetric temporal exposure filter.
            // (1) The reuse gate was the raw temporal-reprojection flag; it is now the mode-matched
            //     history check, so a mode or preset change also forces the same clean re-seed that a
            //     loading screen does instead of blending against state written under different
            //     semantics. With every option off the check reduces to the original flag.
            // (2) The perceptual mode already performs its own adaptation in log luminance when it builds
            //     the adaptation state, so running this second filter on top would double-filter and
            //     stall the response; it takes the target gain directly. The smoothed mode keeps the
            //     game's filter but scales the timestep by the user Adaptation Speed control, up to 3x.
            // The vanilla asymmetric behaviour is unchanged otherwise: brightening is interpolated in
            // reciprocal-exposure space, darkening in linear space.
            if (_ae_can_reuse_history) {
              _379 = __3__39__0__1__g_exposureUAV[1];
              [branch]
              if (IMPROVED_AUTO_EXPOSURE == 2) {
                _403 = _372;
              } else {
                float time_scale = _timeNoScale.z;
                if (IMPROVED_AUTO_EXPOSURE == 1.0f) time_scale = lerp(time_scale, time_scale * 3.0f, AE_SPEED);
                if (_372 > _379) {
                  _385 = 1.0f / _379;
                  _403 = (1.0f / (((1.0f - exp2(-0.0f - (_param2.x * time_scale))) * ((_371 * 1.2f) - _385)) + _385));
                } else {
                  _403 = (((1.0f - exp2(-0.0f - (_param2.y * time_scale))) * (_372 - _379)) + _379);
                }
              }
            } else {
              _403 = _372;
            }
            // RenoDX: <<< [Patch: AutoExposureAdaptationSpeed]
            _405 = 0;
            _406 = 0.0f;
            _407 = 0.0f;
            while(true) {
              _410 = __3__37__0__0__g_histogram[_405];
              _412 = ((float)((uint)((uint)(_410)))) * _162;
              _419 = (_412 * exp2(((((float)((uint)((uint)(_405)))) * 0.00390625f) - _param0.y) / _param0.x)) + _406;
              _420 = _412 + _407;
              _421 = (int)(_405) + (int)(1);
              if (!(_421 == 256)) {
                _405 = _421;
                _406 = _419;
                _407 = _420;
                continue;
              }
              _425 = _419 / max(_420, 0.0001f);
              // RenoDX: >>> [Patch: AutoExposureAdaptedFieldWrite] [Version: 1.12.02]
              // Description: Slot 10 is the adapted-field history the next frame reads back. Vanilla
              // seeds it from max(unclipped mean, raw histogram mean). In perceptual AE that raw
              // histogram jitter is exactly what the adaptation model must not inherit - the fast/slow
              // carryover already models adaptation memory, so feeding unfiltered per-frame noise into
              // the stored field makes scripted flashes, intro cards and lightning pulse even when the
              // configured adaptation times are very long. Perceptual AE therefore stores the filtered
              // field; the other modes keep the vanilla expression with the filtered target substituted,
              // which is bit-identical to vanilla when no smoothing is active.
              [branch]
              if (IMPROVED_AUTO_EXPOSURE == 2) {
                _429 = max(_smoothed_target_yf, 0.0001f);
              } else {
                _429 = max(_425, _smoothed_target_yf);
              }
              // RenoDX: <<< [Patch: AutoExposureAdaptedFieldWrite]
              _432 = __3__39__0__1__g_exposureUAV[11];
              // RenoDX: >>> [Patch: PerceptualAECarryoverWrite] [Version: 1.12.02]
              // Description: Vanilla treats slot 11 as a single low-passed field history and slot 9 as the
              // previous exposure scalar. Perceptual AE needs a signed two-branch carryover instead, so in
              // that mode slot 9 carries the fast (negative) residual and slot 11 the slow (positive)
              // residual produced by the adaptation-state model above; together with slot 10 they let the
              // next frame reconstruct the exact adaptation anchor. Every other mode keeps the vanilla
              // 1/8 low pass into slot 11. The two layouts are distinguished by the mode marker in slot 13,
              // so a mode change never reinterprets one layout as the other.
              float _ae_slow_history_write;
              [branch]
              if (IMPROVED_AUTO_EXPOSURE == 2) {
                __3__39__0__1__g_exposureUAV[9] = _psychov17_predicted_fast_eqbg;
                _ae_slow_history_write = _psychov17_predicted_slow_eqbg;
              } else {
                _ae_slow_history_write = (lerp(_432, _429, 0.125f));
              }
              // RenoDX: <<< [Patch: PerceptualAECarryoverWrite]
              _436 = !(_param3.x == 1.0f);
              _438 = __3__39__0__1__g_exposureUAV[0];
              if (!_436) {
                // RenoDX: >>> [Patch: PerceptualAEExposureCompensationBypass] [Version: 1.12.02]
                // Description: Vanilla multiplies the filtered exposure by an auto-white-balance driven
                // compensation term (built from the AWB confidence in _342 and the authored
                // _param2.z/_param3.z pair) before publishing it. That term is another authored placement
                // heuristic layered on top of the meter. Perceptual AE already produced an absolute gain
                // from the adaptation state, so applying the compensation again double-counts it and
                // makes the exposure drift with white-balance confidence. The perceptual mode publishes
                // the filtered gain directly; all other modes take the vanilla path unchanged.
                [branch]
                if (IMPROVED_AUTO_EXPOSURE == 2) {
                  _449 = _403;
                } else {
                  _441 = __3__39__0__1__g_exposureUAV[4];
                  if (_441 > 0.001f) {
                    _446 = exp2((saturate(_342) * _param3.z) + _param2.z);
                  } else {
                    _446 = 1.0f;
                  }
                  _449 = (_446 * _403);
                }
                // RenoDX: <<< [Patch: PerceptualAEExposureCompensationBypass]
              } else {
                _449 = _param3.y;
              }
              // RenoDX: >>> [Patch: AutoExposureDynamismShaping] [Version: 1.12.02]
              // Description: Smoothed AE (mode 1) exposes two user controls that reshape how far the
              // final exposure scalar is allowed to travel away from a 0.1 pivot: one for the bright side
              // and one for the dark side. The reshaping is a Naka-Rushton compression anchored so the
              // pivot maps to itself, which means a response exponent of 1 is an exact identity and the
              // controls are neutral at their defaults. Above the pivot the high-dynamism exponent is
              // applied directly; below it the low control is mirrored as 2 - value so that both sliders
              // increase contrast in the same direction. Only mode 1 is affected.
              [branch]
              if (IMPROVED_AUTO_EXPOSURE == 1) {
                const float pivot = 0.1f;
                if (_449 > pivot) {
                  _449 = NakaRushton(_449, 10000.f, pivot, pivot, AE_DYNAMISM_HIGH).x;
                } else {
                  _449 = NakaRushton(_449, 10000.f, pivot, pivot, 2.f - AE_DYNAMISM_LOW).x;
                }
              }
              // RenoDX: <<< [Patch: AutoExposureDynamismShaping]
              __3__39__0__1__g_exposureUAV[0] = _449;
              __3__39__0__1__g_exposureUAV[1] = select(_436, _param3.y, _403);
              __3__39__0__1__g_exposureUAV[2] = _param0.x;
              __3__39__0__1__g_exposureUAV[3] = _param0.y;
              __3__39__0__1__g_exposureUAV[4] = _160;
              __3__39__0__1__g_exposureUAV[5] = _370;
              __3__39__0__1__g_exposureUAV[8] = _220;
              // RenoDX: >>> [Patch: PerceptualAECarryoverWrite] [Version: 1.12.02]
              // Description: Companion to the carryover block above. Slot 9 is the previous exposure
              // scalar in every mode except perceptual AE, where it was already written with the fast
              // adaptation residual; this guard stops the vanilla write from immediately overwriting it.
              if (IMPROVED_AUTO_EXPOSURE != 2) {
                __3__39__0__1__g_exposureUAV[9] = _438;
              }
              // RenoDX: <<< [Patch: PerceptualAECarryoverWrite]
              __3__39__0__1__g_exposureUAV[10] = _429;
              // RenoDX: >>> [Patch: PerceptualAECarryoverWrite] [Version: 1.12.02]
              // Description: Store site for the slow-carryover local selected by the
              // [Patch: PerceptualAECarryoverWrite] block above: slot 11 receives the slow
              // (positive) adaptation residual in perceptual AE and the vanilla 1/8 low-passed
              // field history in every other mode. Substituting the _ae_slow_history_write local
              // for the inline vanilla low-pass expression is this line's only change; in the
              // non-perceptual modes the stored value is bit-identical to vanilla.
              __3__39__0__1__g_exposureUAV[11] = _ae_slow_history_write;
              // RenoDX: <<< [Patch: PerceptualAECarryoverWrite]
              _462 = __3__39__0__1__g_exposureUAV[12];
              __3__39__0__1__g_exposureUAV[12] = (((((saturate(_336 * _336) * (((((-2.0f - _324) - _319) + (exp2(_321 * 0.25f) * (_324 + 2.5f))) * exp2(_321 * 0.1f)) + _319)) * saturate(_425 * 100000.0f)) - _462) * 0.1f) + _462);
              // RenoDX: >>> [Patch: AutoExposureModeMatchedHistory] [Version: 1.12.02]
              // Description: Companion write for the mode-matched history check at the top of this
              // shader. Vanilla stores a plain 1.0 "history is valid" flag in slot 13. Storing
              // 1 + IMPROVED_AUTO_EXPOSURE instead makes the slot carry which AE mode produced the
              // surrounding history slots, which is what lets the next frame refuse to reuse state whose
              // slot meanings do not match the active mode. With every option off this writes 1.0, the
              // vanilla value.
              __3__39__0__1__g_exposureUAV[13] = 1.0f + IMPROVED_AUTO_EXPOSURE;
              // RenoDX: <<< [Patch: AutoExposureModeMatchedHistory]
              __3__39__0__1__g_exposureUAV[14] = _219;
              __3__39__0__1__g_exposureUAV[15] = _220;
              _474 = __3__39__0__1__g_exposureUAV[16];
              if (_terrainNormalParams.w > 0.0f) {
                _478 = max(1e-09f, _449);
              } else {
                _478 = 1.0f;
              }
              __3__39__0__1__g_exposureUAV[16] = _478;
              __3__39__0__1__g_exposureUAV[17] = (_478 / max(1e-09f, _474));
              // RenoDX: >>> [Patch: SlowExposureForGlare] [Version: 1.12.02]
              // Description: Bloom, lens flare and histogram-driven auto white balance all read the live
              // exposure scalar. Because that scalar is itself derived from the frame those effects
              // brighten, the loop is self-reinforcing: glare raises measured luminance, exposure reacts,
              // glare changes again, and foggy or interior scenes end up shimmering. This publishes a
              // heavily low-passed copy of the exposure into slot 18 and a low-passed copy of the target
              // luminance into slot 19; the glare consumers read slot 18 instead of the fast state, which
              // breaks the feedback path while leaving the actual scene exposure untouched. Slot 19 is
              // also the previous-target source for the target smoothing block near the top of this
              // shader. Both slots are only seeded from history when the mode-matched history check says
              // the stored state belongs to the active mode; otherwise they start from the current value.
              // Neither slot is written in vanilla mode, so consumers fall back to the fast state there.
              // alongside the target-luminance log-space filter as part of the bloom-jitter/glare-shimmer
              // campaign. The author's original comment: "This stops vanilla exposure + glare feedback
              // loop that causes bloom shimmer." (The unpredictable flaring of bright glare sources in
              // fog is later analysis of the same loop, not the author's wording.)
              // Frame-rate independence (1.16.00): both filters below convert a time constant into a
              // per-frame blend weight with 1 - exp(-dt / tau), using the engine frame delta
              // _timeNoScale.z. The same form is used by native code in this shader and by the target
              // smoothing block earlier in this file. Previously these were fixed per-frame weights
              // (0.05 and 0.08), which made the settling time depend on frame rate: the same scene
              // reached ~63% of a step in 0.65 s at 30 FPS but 0.16 s at 120 FPS, so glare bloomed in
              // and out at visibly different speeds on different hardware and the low-pass stopped
              // suppressing the feedback loop it exists to damp once frame rates got high. The time
              // constants are chosen so the response is unchanged at 60 FPS (0.325 s reproduces 0.05
              // and 0.2 s reproduces 0.08 to within 0.1%); above and below 60 FPS the filter now holds
              // that same wall-clock response instead of scaling with frame rate. The weights are
              // saturated because these values persist in the exposure UAV across frames, so a
              // negative or out-of-range weight from a bad delta would corrupt the filter state
              // permanently rather than for one frame.
              [branch]
              if ((IMPROVED_AUTO_EXPOSURE == 1) || (IMPROVED_AUTO_EXPOSURE == 2)) {
                float prevSlowExp = __3__39__0__1__g_exposureUAV[18];
                float slowSeed =
                    (_ae_can_reuse_history && prevSlowExp > 0.0001f && !isnan(prevSlowExp) && !isinf(prevSlowExp))
                        ? prevSlowExp
                        : _449;
                float slowTau = saturate(1.0f - exp(-_timeNoScale.z / 0.325f));
                float slowExp = lerp(slowSeed, _449, slowTau);
                __3__39__0__1__g_exposureUAV[18] = slowExp;
                float targetSource = _smoothed_target_yf;
                float prevSlowTarget = __3__39__0__1__g_exposureUAV[19];
                float targetSeed =
                    (_ae_can_reuse_history && prevSlowTarget > 0.0001f && !isnan(prevSlowTarget) &&
                     !isinf(prevSlowTarget))
                        ? prevSlowTarget
                        : targetSource;
                float slowTargetTau = saturate(1.0f - exp(-_timeNoScale.z / 0.2f));
                float slowTarget = lerp(targetSeed, targetSource, slowTargetTau);
                __3__39__0__1__g_exposureUAV[19] = slowTarget;
              }
              // RenoDX: <<< [Patch: SlowExposureForGlare]
              break;
            }
            break;
          }
          break;
        }
        break;
      }
    }
  } else {
    if (_param2.w > 0.001f) {
      _486 = (uint)(SV_GroupIndex) << 2;
      _489 = __3__37__0__0__g_histogramR[_486];
      _492 = __3__37__0__0__g_histogramG[_486];
      _495 = __3__37__0__0__g_histogramB[_486];
      _496 = (int)(_486) | (int)(1);
      _498 = __3__37__0__0__g_histogramR[_496];
      _500 = __3__37__0__0__g_histogramG[_496];
      _502 = __3__37__0__0__g_histogramB[_496];
      _506 = (int)(_486) | (int)(2);
      _508 = __3__37__0__0__g_histogramR[_506];
      _510 = __3__37__0__0__g_histogramG[_506];
      _512 = __3__37__0__0__g_histogramB[_506];
      _516 = (int)(_486) | (int)(3);
      _518 = __3__37__0__0__g_histogramR[_516];
      _520 = __3__37__0__0__g_histogramG[_516];
      _522 = __3__37__0__0__g_histogramB[_516];
      _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)(((int)max((uint)(((int)max((uint)(_489), (uint)(_498)))), (uint)(_508)))), (uint)(_518)));
      _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)(((int)max((uint)(((int)max((uint)(_492), (uint)(_500)))), (uint)(_510)))), (uint)(_520)));
      _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)(((int)max((uint)(((int)max((uint)(_495), (uint)(_502)))), (uint)(_512)))), (uint)(_522)));
      GroupMemoryBarrierWithGroupSync();
      if ((uint)(int)(SV_GroupIndex) < (uint)32) {
        _537 = (uint)(SV_GroupIndex) + (uint)(32);
        _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_537)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_537)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_537)) * (uint)(3))))), 767u)]))));
      }
      GroupMemoryBarrierWithGroupSync();
      if ((uint)(int)(SV_GroupIndex) < (uint)16) {
        _559 = (uint)(SV_GroupIndex) + (uint)(16);
        _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_559)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_559)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_559)) * (uint)(3))))), 767u)]))));
      }
      GroupMemoryBarrierWithGroupSync();
      if ((uint)(int)(SV_GroupIndex) < (uint)8) {
        _581 = (uint)(SV_GroupIndex) + (uint)(8);
        _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_581)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_581)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_581)) * (uint)(3))))), 767u)]))));
      }
      GroupMemoryBarrierWithGroupSync();
      if ((uint)(int)(SV_GroupIndex) < (uint)4) {
        _603 = (uint)(SV_GroupIndex) + (uint)(4);
        _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_603)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_603)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_603)) * (uint)(3))))), 767u)]))));
      }
      GroupMemoryBarrierWithGroupSync();
      if ((uint)(int)(SV_GroupIndex) < (uint)2) {
        _625 = (uint)(SV_GroupIndex) + (uint)(2);
        _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_625)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_625)) * (uint)(3))))), 767u)]))));
        _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)] = ((int)max((uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_GroupIndex) * (uint)(3))))), 767u)])), (uint)((_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_625)) * (uint)(3))))), 767u)]))));
      }
      GroupMemoryBarrierWithGroupSync();
      _645 = ((int)(SV_GroupIndex) == 0);
      if (_645) {
        _global_2[0] = ((int)max((uint)((_global_2[0])), (uint)((_global_2[3]))));
        _global_2[1] = ((int)max((uint)((_global_2[1])), (uint)((_global_2[4]))));
        _global_2[2] = ((int)max((uint)((_global_2[2])), (uint)((_global_2[5]))));
        _657 = _645;
      } else {
        _657 = false;
      }
      GroupMemoryBarrierWithGroupSync();
      if (_657) {
        _663 = 1.0f / ((float)((uint)((uint)(_global_2[0]))));
        _665 = 0;
        _666 = 0.0f;
        while(true) {
          _669 = __3__37__0__0__g_histogramR[_665];
          _672 = (((float)((uint)((uint)(_669)))) * _663) + _666;
          _673 = (int)(_665) + (int)(1);
          if (!(_673 == 256)) {
            _665 = _673;
            _666 = _672;
            continue;
          }
          _679 = 0;
          _680 = 0.0f;
          _681 = 0.0f;
          _682 = (_672 * _param1.x);
          _683 = (_672 * _param1.y);
          while(true) {
            _691 = __3__37__0__0__g_histogramR[_679];
            _693 = ((float)((uint)((uint)(_691)))) * _663;
            _694 = min(_682, _693);
            _697 = _683 - _694;
            _698 = min(_697, (_693 - _694));
            _701 = (_698 * exp2(((((float)((uint)((uint)(_679)))) * 0.00390625f) - _param0.y) / _param0.x)) + _680;
            _702 = _698 + _681;
            _703 = (int)(_679) + (int)(1);
            if (!(_703 == 256)) {
              _679 = _703;
              _680 = _701;
              _681 = _702;
              _682 = (_682 - _694);
              _683 = (_697 - _698);
              continue;
            }
            _710 = 1.0f / ((float)((uint)((uint)(_global_2[1]))));
            _712 = 0;
            _713 = 0.0f;
            while(true) {
              _716 = __3__37__0__0__g_histogramG[_712];
              _719 = (((float)((uint)((uint)(_716)))) * _710) + _713;
              _720 = (int)(_712) + (int)(1);
              if (!(_720 == 256)) {
                _712 = _720;
                _713 = _719;
                continue;
              }
              _723 = min(max((_701 / max(_702, 0.0001f)), _44), _param1.w);
              _727 = 0;
              _728 = 0.0f;
              _729 = 0.0f;
              _730 = (_719 * _param1.x);
              _731 = (_719 * _param1.y);
              while(true) {
                _739 = __3__37__0__0__g_histogramG[_727];
                _741 = ((float)((uint)((uint)(_739)))) * _710;
                _742 = min(_730, _741);
                _745 = _731 - _742;
                _746 = min(_745, (_741 - _742));
                _749 = (_746 * exp2(((((float)((uint)((uint)(_727)))) * 0.00390625f) - _param0.y) / _param0.x)) + _728;
                _750 = _746 + _729;
                _751 = (int)(_727) + (int)(1);
                if (!(_751 == 256)) {
                  _727 = _751;
                  _728 = _749;
                  _729 = _750;
                  _730 = (_730 - _742);
                  _731 = (_745 - _746);
                  continue;
                }
                _758 = 1.0f / ((float)((uint)((uint)(_global_2[2]))));
                _760 = 0;
                _761 = 0.0f;
                while(true) {
                  _764 = __3__37__0__0__g_histogramB[_760];
                  _767 = (((float)((uint)((uint)(_764)))) * _758) + _761;
                  _768 = (int)(_760) + (int)(1);
                  if (!(_768 == 256)) {
                    _760 = _768;
                    _761 = _767;
                    continue;
                  }
                  _771 = min(max((_749 / max(_750, 0.0001f)), _44), _param1.w);
                  _775 = 0;
                  _776 = 0.0f;
                  _777 = 0.0f;
                  _778 = (_767 * _param1.x);
                  _779 = (_767 * _param1.y);
                  while(true) {
                    _787 = __3__37__0__0__g_histogramB[_775];
                    _789 = ((float)((uint)((uint)(_787)))) * _758;
                    _790 = min(_778, _789);
                    _793 = _779 - _790;
                    _794 = min(_793, (_789 - _790));
                    _797 = (_794 * exp2(((((float)((uint)((uint)(_775)))) * 0.00390625f) - _param0.y) / _param0.x)) + _776;
                    _798 = _794 + _777;
                    _799 = (int)(_775) + (int)(1);
                    if (!(_799 == 256)) {
                      _775 = _799;
                      _776 = _797;
                      _777 = _798;
                      _778 = (_778 - _790);
                      _779 = (_793 - _794);
                      continue;
                    }
                    _805 = min(max((_797 / max(_798, 0.0001f)), _44), _param1.w);
                    _811 = max(0.001f, max(max(abs(_723), abs(_771)), abs(_805)));
                    _812 = _723 / _811;
                    _813 = _771 / _811;
                    _814 = _805 / _811;
                    _816 = dot(float3(_812, _813, _814), float3(-1.0f, 2.0f, -1.0f));
                    _817 = dot(float3(_812, _813, _814), float3(2.0f, 0.0f, -2.0f)) * 0.25f;
                    _818 = _816 * 0.25f;
                    _820 = (_817 + 1.0f) - _818;
                    _821 = _818 + 1.0f;
                    _823 = (1.0f - _817) - _818;
                    _846 = select((_820 <= 0.0031308f), (_820 * 12.92f), (((pow(_820, 0.41666666f)) * 1.055f) + -0.055f));
                    _847 = select((_821 <= 0.0031308f), ((_816 * 3.23f) + 12.92f), (((pow(_821, 0.41666666f)) * 1.055f) + -0.055f));
                    _848 = select((_823 <= 0.0031308f), (_823 * 12.92f), (((pow(_823, 0.41666666f)) * 1.055f) + -0.055f));
                    _853 = ((_847 * 0.103455f) + (_846 * 0.649926f)) + (_848 * 0.197109f);
                    _858 = ((_847 * 0.743075f) + (_846 * 0.234327f)) + (_848 * 0.022598f);
                    _863 = (((_848 * 1.035763f) + (_847 * 0.053077f)) + _858) + _853;
                    _868 = ((_853 / _863) + -0.3366f) / ((_858 / _863) + -0.1735f);
                    _880 = (((exp2(_868 * -1.5654413f) * 6253.803f) + -949.86316f) + (exp2(_868 * -7.1994367f) * 28.70599f)) + (exp2(_868 * -20.24835f) * 4e-05f);
                    if ((_880 < 5000.0f) || (_880 > 6500.0f)) {
                      _886 = min(max(_880, 5000.0f), 6500.0f);
                      _889 = min(max(_886, 1000.0f), 40000.0f) * 0.01f;
                      if (!(_889 <= 66.0f)) {
                        _897 = log2(_889 + -60.0f);
                        _906 = (exp2(_897 * -0.075514846f) * 1.1298909f);
                        _907 = saturate(exp2(_897 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
                      } else {
                        _906 = ((log2(_889) * 0.27038395f) + -0.6318414f);
                        _907 = 1.0f;  // [sem: expr_sat]
                      }
                      _908 = saturate(_906);  // [sem: _906_sat]
                      if (!(_889 >= 66.0f)) {
                        if (!(_889 <= 19.0f)) {
                          _919 = saturate((log2(_889 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
                        } else {
                          _919 = 0.0f;  // [sem: expr_sat]
                        }
                      } else {
                        _919 = 1.0f;  // [sem: expr_sat]
                      }
                      _945 = select((_907 < 0.04045f), (_907 * 0.07739938f), exp2(log2((_907 + 0.055f) * 0.94786733f) * 2.4f));
                      _946 = select((_908 < 0.04045f), (_908 * 0.07739938f), exp2(log2((_908 + 0.055f) * 0.94786733f) * 2.4f));
                      _947 = select((_919 < 0.04045f), (_919 * 0.07739938f), exp2(log2((_919 + 0.055f) * 0.94786733f) * 2.4f));
                      _948 = _886;
                    } else {
                      _945 = _820;
                      _946 = _821;
                      _947 = _823;
                      _948 = _880;
                    }
                    _952 = saturate(_temporalReprojectionParams.w + 0.1f);  // [sem: expr_sat]
                    _955 = __3__39__0__1__g_autoWhiteBalanceColorUAV[0].x;
                    _956 = __3__39__0__1__g_autoWhiteBalanceColorUAV[0].y;
                    _957 = __3__39__0__1__g_autoWhiteBalanceColorUAV[0].z;
                    _958 = __3__39__0__1__g_autoWhiteBalanceColorUAV[0].w;
                    __3__39__0__1__g_autoWhiteBalanceColorUAV[0] = float4((lerp(_955, _945, _952)), (lerp(_956, _946, _952)), (lerp(_957, _947, _952)), (lerp(_958, 1.0f, _952)));
                    _972 = 0.0f;
                    _973 = 0.0f;
                    _974 = 0;
                    while(true) {
                      _977 = __3__37__0__0__g_histogramR[_974];
                      _979 = ((float)((uint)((uint)(_977)))) * _663;
                      _986 = (_979 * exp2(((((float)((uint)((uint)(_974)))) * 0.00390625f) - _param0.y) / _param0.x)) + _972;
                      _987 = _979 + _973;
                      _988 = (int)(_974) + (int)(1);
                      if (!(_988 == 256)) {
                        _972 = _986;
                        _973 = _987;
                        _974 = _988;
                        continue;
                      }
                      _992 = _986 / max(_987, 0.0001f);
                      _994 = 0.0f;
                      _995 = 0.0f;
                      _996 = 0;
                      while(true) {
                        _999 = __3__37__0__0__g_histogramG[_996];
                        _1001 = ((float)((uint)((uint)(_999)))) * _710;
                        _1008 = (_1001 * exp2(((((float)((uint)((uint)(_996)))) * 0.00390625f) - _param0.y) / _param0.x)) + _994;
                        _1009 = _1001 + _995;
                        _1010 = (int)(_996) + (int)(1);
                        if (!(_1010 == 256)) {
                          _994 = _1008;
                          _995 = _1009;
                          _996 = _1010;
                          continue;
                        }
                        _1014 = _1008 / max(_1009, 0.0001f);
                        _1016 = 0.0f;
                        _1017 = 0.0f;
                        _1018 = 0;
                        while(true) {
                          _1021 = __3__37__0__0__g_histogramB[_1018];
                          _1023 = ((float)((uint)((uint)(_1021)))) * _758;
                          _1030 = (_1023 * exp2(((((float)((uint)((uint)(_1018)))) * 0.00390625f) - _param0.y) / _param0.x)) + _1016;
                          _1031 = _1023 + _1017;
                          _1032 = (int)(_1018) + (int)(1);
                          if (!(_1032 == 256)) {
                            _1016 = _1030;
                            _1017 = _1031;
                            _1018 = _1032;
                            continue;
                          }
                          _1036 = _1030 / max(_1031, 0.0001f);
                          _1038 = max(max(_992, _1014), _1036);
                          _1042 = saturate(_992 / _1038);  // [sem: expr_sat]
                          _1043 = saturate(_1014 / _1038);  // [sem: expr_sat]
                          _1044 = saturate(_1036 / _1038);  // [sem: expr_sat]
                          __3__39__0__1__g_exposureUAV[6] = asfloat(((int)((int)((int)((int)((uint)((uint)(saturate(select((_1042 <= 0.0031308f), (_1042 * 12.92f), (((pow(_1042, 0.41666666f)) * 1.055f) + -0.055f))) * 255.0f)) << 16)) | (int)(((int)((uint)((uint)(saturate(select((_1043 <= 0.0031308f), (_1043 * 12.92f), (((pow(_1043, 0.41666666f)) * 1.055f) + -0.055f))) * 255.0f)) << 8)) & 65280)) | (int)(((int)((uint)(saturate(select((_1044 <= 0.0031308f), (_1044 * 12.92f), (((pow(_1044, 0.41666666f)) * 1.055f) + -0.055f))) * 255.0f))) & 255)) | (int)(-16777216)));
                          __3__39__0__1__g_exposureUAV[7] = _948;
                          break;
                        }
                        break;
                      }
                      break;
                    }
                    break;
                  }
                  break;
                }
                break;
              }
              break;
            }
            break;
          }
          break;
        }
      }
    }
  }
}
