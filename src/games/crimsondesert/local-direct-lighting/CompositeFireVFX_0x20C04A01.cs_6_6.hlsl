Texture2D<float4> __3__36__0__0__g_inputSceneColor : register(t4, space36);

Texture2D<float> __3__36__0__0__g_sceneDepth : register(t5, space36);

Texture2D<float> __3__36__0__0__g_atmosphericScatteringDepth : register(t6, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlend : register(t7, space36);

Texture2D<float4> __3__36__0__0__g_offscreenParticleDepth : register(t9, space36);

Texture2D<float4> __3__36__0__0__g_offscreenParticleDepthQuarter : register(t10, space36);

Texture2D<uint> __3__36__0__0__g_effectTileCoords : register(t12, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<uint> __3__38__0__1__g_materialIdUAV : register(u10, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b5, space35) {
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

cbuffer __3__1__0__0__EffectOffScreenParticleConstants : register(b0, space1) {
  int2 _effectTileDataSize : packoffset(c000.x);
  float2 _effectTileDataSizeInv : packoffset(c000.z);
  int2 _renderTargetSize : packoffset(c001.x);
  float2 _renderTargetSizeInv : packoffset(c001.z);
  int2 _inputTextureSizeForTileData : packoffset(c002.x);
  int _isRenderedOffscreenParticlesHalf : packoffset(c002.z);
  int _isRenderedOffscreenParticlesQuarter : packoffset(c002.w);
  float _compositeAlphaRangeMax : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

groupshared float _global_0[144];
groupshared float _global_1[144];

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _21;
  uint _25;
  int _27;
  int _28;
  uint _31;
  uint _32;
  int _33;
  int _34;
  int _36;
  int _37;
  uint _38;
  uint _39;
  int _51;
  float _137;
  int _138;
  float _139;
  float _140;
  float _141;
  float _142;
  float _143;
  float _247;
  float _447;
  bool _486;
  bool _517;
  float _518;
  float _519;
  float _520;
  float _521;
  int _60;
  int _61;
  float _69;
  float _70;
  float4 _75;
  uint _98;
  int _103;
  int _106;
  float _114;
  float _115;
  float _116;
  float _117;
  float _123;
  float _125;
  float _126;
  float _127;
  float _147;
  float _153;
  float _155;
  float _156;
  float _157;
  float _164;
  bool _165;
  float _166;
  float _170;
  float _174;
  float _175;
  float _176;
  float _181;
  float _183;
  bool _184;
  float _186;
  float _188;
  int _189;
  float4 _194;
  float4 _199;
  float4 _205;
  float4 _207;
  float4 _210;
  float _248;
  int _251;
  int _252;
  uint _253;
  uint _254;
  uint _255;
  uint _259;
  uint _260;
  int _264;
  uint _268;
  uint _269;
  uint _273;
  uint _274;
  uint _278;
  uint _282;
  uint _286;
  uint _290;
  uint _294;
  uint _299;
  uint _300;
  uint _304;
  int _308;
  uint _312;
  uint _316;
  uint _320;
  uint _324;
  uint _328;
  uint _332;
  uint _336;
  uint _340;
  uint _344;
  uint _348;
  uint _352;
  uint _356;
  float _359;
  float _363;
  float _449;
  float _450;
  float _451;
  float _452;
  float _453;
  bool _476;
  bool _487;
  float _488;
  float _489;
  float _490;
  float _491;
  float4 _504;
  float _513;
  float _514;
  float _515;
  int _540;
  int _548;
  int __loop_jump_target = -1;
  _21 = _effectTileDataSize.x;
  // [sem: _3__36__0__0__g_effectTileCoords_load]
  _25 = __3__36__0__0__g_effectTileCoords.Load(int3(((int)((uint)(SV_GroupID.x) % (uint)((uint)(_21)))), ((int)((uint)(SV_GroupID.x) / (uint)((uint)(_21)))), 0));
  _27 = (uint)((uint)(_25.x)) >> 16;  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _28 = _25.x & 65535;  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _31 = (uint)((uint)((int)(_27) << 4)) + (uint)(SV_GroupThreadID.x);
  _32 = (uint)((uint)((int)(_28) << 4)) + (uint)(SV_GroupThreadID.y);
  _33 = (int)(_27) << 3;
  _34 = (int)(_28) << 3;
  _36 = _renderTargetSize.x;
  _37 = _renderTargetSize.y;
  _38 = (uint)((uint)(_36)) + (uint)(-1);
  _39 = (uint)((uint)(_37)) + (uint)(-1);
  if ((uint)(int)(SV_GroupIndex) < (uint)144) {
    _51 = (int)(SV_GroupIndex);
    [loop]
    do {
      _60 = min((int)(max((int)(((int)((int)(_33) + (int)(-2)) + (int)((int)((uint)((uint)(_51)) % (uint)(12))))), (int)(0))), (int)(max((int)(0), (int)(((int)(_38) / (int)(2))))));
      _61 = min((int)(max((int)(((int)((int)(_34) + (int)(-2)) + (int)((int)((uint)((uint)(_51)) / (uint)(12))))), (int)(0))), (int)(max((int)(0), (int)(((int)(_39) / (int)(2))))));
      _69 = _renderTargetSizeInv.x;
      _70 = _renderTargetSizeInv.y;
      // [sem: _3__36__0__0__g_sceneDepth_gather]
      _75 = __3__36__0__0__g_sceneDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2((((float)((int)((int)((int)((uint)((uint)(_60)) << 1)) | (int)(1)))) * _69), (((float)((int)((int)((int)((uint)((uint)(_61)) << 1)) | (int)(1)))) * _70)));
      _global_0[min((uint)(_51), 143u)] = max(max(_75.x, _75.y), max(_75.z, _75.w));
      _global_1[min((uint)(_51), 143u)] = max((((float4)(__3__36__0__0__g_offscreenParticleDepth.Load(int3(_60, _61, 0)))).z), (((float4)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(min((int)(max((int)(((int)(_60) / (int)(2))), (int)(0))), (int)(max((int)(0), (int)(((int)(_38) / (int)(4)))))), min((int)(max((int)(((int)(_61) / (int)(2))), (int)(0))), (int)(max((int)(0), (int)(((int)(_39) / (int)(4)))))), 0)))).z));
      _98 = (uint)((uint)(_51)) + (uint)(256);
      if ((uint)_98 < (uint)144) {
        _51 = _98;
        continue;
      }
      break;
    } while (true);
  }
  GroupMemoryBarrierWithGroupSync();
  _103 = _renderTargetSize.x;
  if ((uint)_103 > (uint)_31) {
    _106 = _renderTargetSize.y;
    if ((uint)_106 > (uint)_32) {
      _114 = _renderTargetSizeInv.x;
      _115 = _renderTargetSizeInv.y;
      _116 = _114 * (((float)((uint)((uint)(_31)))) + 0.5f);
      _117 = _115 * (((float)((uint)((uint)(_32)))) + 0.5f);
      _123 = _nearFarProj.x;
      _125 = _123 / max(1e-07f, ((__3__36__0__0__g_sceneDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_116, _117))).x));
      _126 = (float)((int)(_103));
      _127 = (float)((int)(_106));
      _137 = _125;
      _138 = 0;
      _139 = _125;
      _140 = _125;
      _141 = 0.0f;
      _142 = _116;
      _143 = _117;
      while(true) {
        _147 = (((float)((int)((int)(_138) * (int)((int)((int)((int)(_32) % (int)(2)) << 1) + (int)(-1))))) * (2.0f / _127)) + _117;
        _153 = _nearFarProj.x;
        _155 = _153 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_116, _147), 0.0f)).x));
        _156 = min(_139, _155);
        _157 = max(_140, _155);
        _164 = abs(_155 - _125);
        _165 = (_164 < _137);
        _166 = select(_165, _164, _137);
        _170 = (((float)((int)((int)((int)((int)(_31) % (int)(2)) << 1) + (int)(-1)))) * (2.0f / _126)) + _116;
        _174 = _153 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_170, _147), 0.0f)).x));
        _175 = min(_156, _174);
        _176 = max(_157, _174);
        _181 = max(max(_141, select((_157 > 0.0f), ((_157 - _156) / _157), 0.0f)), select((_176 > 0.0f), ((_176 - _175) / _176), 0.0f));
        _183 = abs(_174 - _125);
        _184 = (_183 < _166);
        _186 = select(_184, _170, select(_165, _116, _142));
        _188 = select(or(_184, _165), _147, _143);
        _189 = (int)(_138) + (int)(1);
        if (!(_189 == 2)) {
          _137 = select(_184, _183, _166);
          _138 = _189;
          _139 = _175;
          _140 = _176;
          _141 = _181;
          _142 = _186;
          _143 = _188;
          continue;
        }
        break;
        break;
      }
      // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
      _194 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_116, _117), 0.0f);
      // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
      _199 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_186, _188), 0.0f);
      // [sem: _3__36__0__0__g_offscreenParticleDepth_sampleLod]
      _205 = __3__36__0__0__g_offscreenParticleDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_116, _117), 0.0f);
      // [sem: _3__36__0__0__g_offscreenParticleDepth_sampleLod]
      _207 = __3__36__0__0__g_offscreenParticleDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_186, _188), 0.0f);
      // [sem: _3__36__0__0__g_offscreenParticleDepthQuarter_sampleLod]
      _210 = __3__36__0__0__g_offscreenParticleDepthQuarter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_116, _117), 0.0f);
      if (or(((_153 * 1e+07f) <= _176), (_175 < (_153 / max(1e-07f, max((((float4)(__3__36__0__0__g_offscreenParticleDepth.Load(int3(_31, _32, 0)))).x), (((float4)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(((int)((_126 * 0.5f) * _186)), ((int)((_127 * 0.5f) * _188)), 0)))).x))))))) {
        _247 = (_181 * 100.0f);
      } else {
        _247 = ((exp2(log2(abs(_194.w - _199.w) * _181) * 0.5f) * 4.0f) * saturate((1.0f - _199.w) + saturate(exp2(_176 * -0.014426949f))));
      }
      _248 = saturate(_247);  // [sem: _247_sat]
      _251 = (int)((int)(_31) / (int)(2)) - (int)(_33);
      _252 = (int)((int)(_32) / (int)(2)) - (int)(_34);
      _253 = (uint)((uint)(_251)) + (uint)(2);
      _254 = (uint)((uint)(_252)) * (uint)(12);
      _255 = (uint)((uint)(_254)) + (uint)((uint)(_251));
      _259 = (uint)((uint)(_251)) + (uint)(1);
      _260 = (uint)((uint)(_254)) + (uint)((uint)(_259));
      _264 = (int)(_254) + (int)(_253);
      _268 = (uint)((uint)(_251)) + (uint)(3);
      _269 = (uint)((uint)(_254)) + (uint)((uint)(_268));
      _273 = (uint)((uint)(_251)) + (uint)(4);
      _274 = (uint)((uint)(_254)) + (uint)((uint)(_273));
      _278 = (uint)((uint)(_255)) + (uint)(12);
      _282 = (uint)((uint)(_255)) + (uint)(13);
      _286 = (uint)((uint)(_255)) + (uint)(14);
      _290 = (uint)((uint)(_255)) + (uint)(15);
      _294 = (uint)((uint)(_255)) + (uint)(16);
      _299 = (uint)((uint)((uint)(_252)) * (uint)(12)) + (uint)(24);
      _300 = (uint)((uint)(_299)) + (uint)((uint)(_251));
      _304 = (uint)((uint)(_299)) + (uint)((uint)(_259));
      _308 = (int)(_299) + (int)(_253);
      _312 = (uint)((uint)(_299)) + (uint)((uint)(_268));
      _316 = (uint)((uint)(_299)) + (uint)((uint)(_273));
      _320 = (uint)((uint)(_255)) + (uint)(36);
      _324 = (uint)((uint)(_255)) + (uint)(37);
      _328 = (uint)((uint)(_255)) + (uint)(38);
      _332 = (uint)((uint)(_255)) + (uint)(39);
      _336 = (uint)((uint)(_255)) + (uint)(40);
      _340 = (uint)((uint)(_255)) + (uint)(48);
      _344 = (uint)((uint)(_255)) + (uint)(49);
      _348 = (uint)((uint)(_255)) + (uint)(50);
      _352 = (uint)((uint)(_255)) + (uint)(51);
      _356 = (uint)((uint)(_255)) + (uint)(52);
      _359 = max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(0.0f, (_global_1[min((uint)(_255), 143u)])), (_global_1[min((uint)(_260), 143u)])), (_global_1[min((uint)(_264), 143u)])), (_global_1[min((uint)(_269), 143u)])), (_global_1[min((uint)(_274), 143u)])), (_global_1[min((uint)(_278), 143u)])), (_global_1[min((uint)(_282), 143u)])), (_global_1[min((uint)(_286), 143u)])), (_global_1[min((uint)(_290), 143u)])), (_global_1[min((uint)(_294), 143u)])), (_global_1[min((uint)(_300), 143u)])), (_global_1[min((uint)(_304), 143u)])), (_global_1[min((uint)(_308), 143u)])), (_global_1[min((uint)(_312), 143u)])), (_global_1[min((uint)(_316), 143u)])), (_global_1[min((uint)(_320), 143u)])), (_global_1[min((uint)(_324), 143u)])), (_global_1[min((uint)(_328), 143u)])), (_global_1[min((uint)(_332), 143u)])), (_global_1[min((uint)(_336), 143u)])), (_global_1[min((uint)(_340), 143u)])), (_global_1[min((uint)(_344), 143u)])), (_global_1[min((uint)(_348), 143u)])), (_global_1[min((uint)(_352), 143u)])), (_global_1[min((uint)(_356), 143u)]));
      if (!(_359 <= 0.0f)) {
        _363 = _nearFarProj.x;
        _447 = select((((_359 * 0.08f) + 1.0f) < ((_363 / max(1e-07f, max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(max(0.0f, (_global_0[min((uint)(_255), 143u)])), (_global_0[min((uint)(_260), 143u)])), (_global_0[min((uint)(_264), 143u)])), (_global_0[min((uint)(_269), 143u)])), (_global_0[min((uint)(_274), 143u)])), (_global_0[min((uint)(_278), 143u)])), (_global_0[min((uint)(_282), 143u)])), (_global_0[min((uint)(_286), 143u)])), (_global_0[min((uint)(_290), 143u)])), (_global_0[min((uint)(_294), 143u)])), (_global_0[min((uint)(_300), 143u)])), (_global_0[min((uint)(_304), 143u)])), (_global_0[min((uint)(_308), 143u)])), (_global_0[min((uint)(_312), 143u)])), (_global_0[min((uint)(_316), 143u)])), (_global_0[min((uint)(_320), 143u)])), (_global_0[min((uint)(_324), 143u)])), (_global_0[min((uint)(_328), 143u)])), (_global_0[min((uint)(_332), 143u)])), (_global_0[min((uint)(_336), 143u)])), (_global_0[min((uint)(_340), 143u)])), (_global_0[min((uint)(_344), 143u)])), (_global_0[min((uint)(_348), 143u)])), (_global_0[min((uint)(_352), 143u)])), (_global_0[min((uint)(_356), 143u)])))) - _359)), 1.0f, 0.0f);
      } else {
        _447 = 0.0f;
      }
      _449 = _248 - (_447 * _248);
      _450 = _199.x - _194.x;
      _451 = _199.y - _194.y;
      _452 = _199.z - _194.z;
      _453 = _199.w - _194.w;
      _476 = or((!(((_248 * _453) + _194.w) == 1.0f)), or((!(((_248 * _452) + _194.z) == 0.0f)), or((!(((_248 * _450) + _194.x) == 0.0f)), (!(((_248 * _451) + _194.y) == 0.0f)))));
      if (_476) {
        _486 = or((!(_199.w == 1.0f)), or((!(_199.z == 0.0f)), or((!(_199.x == 0.0f)), (!(_199.y == 0.0f)))));
      } else {
        _486 = false;
      }
      _487 = and(_476, _486);
      _488 = select(_487, ((_449 * _450) + _194.x), 0.0f);
      _489 = select(_487, ((_449 * _451) + _194.y), 0.0f);
      _490 = select(_487, ((_449 * _452) + _194.z), 0.0f);
      _491 = select(_487, ((_449 * _453) + _194.w), 1.0f);
      _504 = __3__36__0__0__g_inputSceneColor.Load(int3(_31, _32, 0));  // [sem: _3__36__0__0__g_inputSceneColor_load]
      if (_504.w == 0.0f) {
        _513 = __3__38__0__1__g_sceneColorUAV[int2(_31, _32)].x;
        _514 = __3__38__0__1__g_sceneColorUAV[int2(_31, _32)].y;
        _515 = __3__38__0__1__g_sceneColorUAV[int2(_31, _32)].z;
        _517 = _486;
        _518 = _513;
        _519 = _514;
        _520 = _515;
        _521 = 0.0f;  // [sem: _3__36__0__0__g_inputSceneColor_load_derived]
      } else {
        _517 = true;
        _518 = _504.x;
        _519 = _504.y;
        _520 = _504.z;
        _521 = _504.w;  // [sem: _3__36__0__0__g_inputSceneColor_load_derived]
      }
      __3__38__0__1__g_sceneColorUAV[int2(_31, _32)] = float4(((_518 * _491) + _488), ((_519 * _491) + _489), ((_520 * _491) + _490), (min(_491, saturate(1.0f - (dot(float3(_488, _489, _490), float3(0.212671f, 0.71516f, 0.072169f)) * 0.1f))) * saturate(1.0f - _521)));
      if (_517) {
        _540 = select(and((_205.y == 0.0f), (_210.y == 0.0f)), 0, select(or(or((_205.y == 28.0f), (_207.y == 28.0f)), (_210.y == 28.0f)), 28, select(or((_205.y == 27.0f), (_207.y == 27.0f)), 27, 26)));
        if (!and((_540 != 26), ((uint)((int)(_540) + (int)(-27)) > (uint)1))) {
          _548 = __3__38__0__1__g_materialIdUAV[int2(_31, _32)];
          __3__38__0__1__g_materialIdUAV[int2(_31, _32)] = ((int)(_548 & 128) | (int)(_540));
        }
      }
    }
  }
}
