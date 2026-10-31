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
          _218 = min(max((_202 / max(_203, 0.0001f)), _44), _param1.w);
          _219 = sqrt(max(1e-09f, ((_206 * 0.00390625f) - (_210 * _210))));
          _220 = max(1e-06f, _218);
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
            _319 = (saturate((2.0f / (exp2(_220 * -144.2695f) + 1.0f)) + -1.0f) * (_309 + 2.0f)) + (-1.5f - _309);
            _321 = log2(saturate(_220));
            _324 = _309 * 2.5f;
            _336 = (_219 * 10.0f) / max(1e-09f, _218);
            _342 = __3__39__0__1__g_autoWhiteBalanceColorUAV[1].w;
            _347 = min(max(_220, 0.0001f), 7.0f);
            _350 = saturate((_347 + -0.01f) * 0.14306152f);  // [sem: expr_sat]
            _353 = saturate((_347 + -0.0001f) * 101.0101f);  // [sem: expr_sat]
            _354 = _353 * 2.0f;
            _357 = (_353 * 3.0f) + -3.0f;
            _362 = _357 - (_357 * _350);
            _370 = (log2(_220 * 8.0f) - _362) - ((((_354 + -3.5f) + ((3.0f - _354) * _350)) - _362) * sqrt(saturate(_309)));
            _371 = exp2(_370);
            _372 = 0.8333333f / _371;
            if (!(_temporalReprojectionParams.w > 0.5f)) {
              _379 = __3__39__0__1__g_exposureUAV[1];
              if (_372 > _379) {
                _385 = 1.0f / _379;
                _403 = (1.0f / (((1.0f - exp2(-0.0f - (_param2.x * _timeNoScale.z))) * ((_371 * 1.2f) - _385)) + _385));
              } else {
                _403 = (((1.0f - exp2(-0.0f - (_param2.y * _timeNoScale.z))) * (_372 - _379)) + _379);
              }
            } else {
              _403 = _372;
            }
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
              _429 = max(_425, _220);
              _432 = __3__39__0__1__g_exposureUAV[11];
              _436 = !(_param3.x == 1.0f);
              _438 = __3__39__0__1__g_exposureUAV[0];
              if (!_436) {
                _441 = __3__39__0__1__g_exposureUAV[4];
                if (_441 > 0.001f) {
                  _446 = exp2((saturate(_342) * _param3.z) + _param2.z);
                } else {
                  _446 = 1.0f;
                }
                _449 = (_446 * _403);
              } else {
                _449 = _param3.y;
              }
              __3__39__0__1__g_exposureUAV[0] = _449;
              __3__39__0__1__g_exposureUAV[1] = select(_436, _param3.y, _403);
              __3__39__0__1__g_exposureUAV[2] = _param0.x;
              __3__39__0__1__g_exposureUAV[3] = _param0.y;
              __3__39__0__1__g_exposureUAV[4] = _160;
              __3__39__0__1__g_exposureUAV[5] = _370;
              __3__39__0__1__g_exposureUAV[8] = _220;
              __3__39__0__1__g_exposureUAV[9] = _438;
              __3__39__0__1__g_exposureUAV[10] = _429;
              __3__39__0__1__g_exposureUAV[11] = (lerp(_432, _429, 0.125f));
              _462 = __3__39__0__1__g_exposureUAV[12];
              __3__39__0__1__g_exposureUAV[12] = (((((saturate(_336 * _336) * (((((-2.0f - _324) - _319) + (exp2(_321 * 0.25f) * (_324 + 2.5f))) * exp2(_321 * 0.1f)) + _319)) * saturate(_425 * 100000.0f)) - _462) * 0.1f) + _462);
              __3__39__0__1__g_exposureUAV[13] = 1.0f;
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
