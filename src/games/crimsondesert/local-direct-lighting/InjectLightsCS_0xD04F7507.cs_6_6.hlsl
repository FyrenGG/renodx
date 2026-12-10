// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct LightDataEncoded {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
  int4 _shadowParam;
};

struct ManyLightsData {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
};


StructuredBuffer<LightDataEncoded> __3__37__0__0__g_globalLightDataBuffer : register(t22, space37);

StructuredBuffer<LightDataEncoded> __3__37__0__0__g_lightInjectDataBuffer : register(t5, space37);

RWByteAddressBuffer __3__39__0__1__g_structureCounterBufferUAV : register(u2, space39);

RWStructuredBuffer<ManyLightsData> __3__39__0__1__g_manyLightsDataBufferUAV : register(u13, space39);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b33, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__LightProfileConstantBuffer : register(b9, space35) {
  struct {
    float4 _lightProfileInfos[4096];
  } __3__35__0__0__LightProfileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__LightProfileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__LightProfileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__1__0__0__GenerateVoxelConstants : register(b1, space1) {
  int4 _srcStartIndex : packoffset(c000.x);
  int4 _dstStartIndex : packoffset(c001.x);
  int4 _customParams : packoffset(c002.x);
  float4 _clearColor : packoffset(c003.x);
  float4 _generateParams : packoffset(c004.x);
  float4 _generateParams2 : packoffset(c005.x);
  column_major float4x4 _viewProjRelativeMainView : packoffset(c006.x);
  uint4 _lightGroupParams : packoffset(c010.x);
  uint _clearVoxelFlag : packoffset(c011.x);
};

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(256, 1, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _17;
  int _18;
  int _19;
  uint _33;
  int _93;
  int _94;
  int _95;
  int _96;
  int _97;
  int _98;
  int _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _133;
  float _134;
  float _155;
  float _172;
  int _315;
  int _316;
  int _317;
  float _318;
  float _319;
  float _320;
  float _321;
  float _322;
  float _323;
  float _324;
  float _348;
  bool _46;
  float _50;
  float _51;
  float _52;
  float _53;
  float _55;
  float _56;
  float _57;
  float _58;
  int _60;
  int _61;
  int _63;
  int _64;
  int _66;
  int _67;
  int _68;
  uint _70;
  float _73;
  float _74;
  float _75;
  float _76;
  float _78;
  float _79;
  float _80;
  float _81;
  int _83;
  int _84;
  int _86;
  int _87;
  int _89;
  int _90;
  int _91;
  float _115;
  float _116;
  float _117;
  float _118;
  float _119;
  float _120;
  float _122;
  float _124;
  float _126;
  float _128;
  float _129;
  float _130;
  int _137;
  float4 _139;
  float _140;
  float _141;
  float _142;
  float _143;
  float _157;
  float _159;
  float _173;
  float _178;
  int _192;
  float _195;
  float _196;
  float _197;
  float _198;
  float _208;
  int _209;
  float _212;
  float _215;
  float _217;
  float _246;
  float _251;
  float _252;
  float _253;
  float _254;
  float _274;
  float _275;
  float _276;
  float _281;
  float _283;
  float _285;
  float _289;
  float _290;
  float _291;
  int _299;
  float _308;
  float _309;
  float _310;
  int _326;
  float _331;
  int _355;
  int _362;
  float _9[4];
  int _15[11];
  _17 = _srcStartIndex.x;
  _18 = _srcStartIndex.y;
  _19 = _srcStartIndex.z;
  _15[0] = ((int)((uint)((uint)(_19)) + (uint)((uint)(_18))));
  _15[1] = _19;
  _15[2] = _19;
  _15[3] = -1;
  _15[4] = -1;
  _15[5] = -1;
  _15[6] = 0;
  _15[7] = 0;
  _15[8] = 0;
  _15[9] = 0;
  _15[10] = 0;
  _33 = (uint)(SV_DispatchThreadID.x) << 2;
  if ((uint)_33 < (uint)41) {
    __3__39__0__1__g_structureCounterBufferUAV.Store(_33, asuint((_15[min((uint)((int)(SV_DispatchThreadID.x)), 10u)])));
  } else {
    if ((uint)_33 < (uint)513) {
      __3__39__0__1__g_structureCounterBufferUAV.Store(_33, asuint(0));
    }
  }
  if ((uint)(int)(SV_DispatchThreadID.x) < (uint)_17) {
    _46 = ((uint)(int)(SV_DispatchThreadID.x) < (uint)_19);
    [branch]
    if (_46) {
      _50 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._position.x;
      _51 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._position.y;
      _52 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._position.z;
      _53 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._position.w;
      _55 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._color.x;
      _56 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._color.y;
      _57 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._color.z;
      _58 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._color.w;
      _60 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._up.x;
      _61 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._up.y;
      _63 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._look.x;
      _64 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._look.y;
      _66 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._shadowParam.x;
      _67 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._shadowParam.y;
      _68 = __3__37__0__0__g_globalLightDataBuffer[(int)(SV_DispatchThreadID.x)]._shadowParam.w;
      _93 = _66;
      _94 = _67;
      _95 = _68;
      _96 = _63;
      _97 = _64;
      _98 = _60;
      _99 = _61;
      _100 = _55;
      _101 = _56;
      _102 = _57;
      _103 = _58;
      _104 = _50;
      _105 = _51;
      _106 = _52;
      _107 = _53;
    } else {
      _70 = (uint)(SV_DispatchThreadID.x) - (uint)((uint)(_19));
      _73 = __3__37__0__0__g_lightInjectDataBuffer[_70]._position.x;
      _74 = __3__37__0__0__g_lightInjectDataBuffer[_70]._position.y;
      _75 = __3__37__0__0__g_lightInjectDataBuffer[_70]._position.z;
      _76 = __3__37__0__0__g_lightInjectDataBuffer[_70]._position.w;
      _78 = __3__37__0__0__g_lightInjectDataBuffer[_70]._color.x;
      _79 = __3__37__0__0__g_lightInjectDataBuffer[_70]._color.y;
      _80 = __3__37__0__0__g_lightInjectDataBuffer[_70]._color.z;
      _81 = __3__37__0__0__g_lightInjectDataBuffer[_70]._color.w;
      _83 = __3__37__0__0__g_lightInjectDataBuffer[_70]._up.x;
      _84 = __3__37__0__0__g_lightInjectDataBuffer[_70]._up.y;
      _86 = __3__37__0__0__g_lightInjectDataBuffer[_70]._look.x;
      _87 = __3__37__0__0__g_lightInjectDataBuffer[_70]._look.y;
      _89 = __3__37__0__0__g_lightInjectDataBuffer[_70]._shadowParam.x;
      _90 = __3__37__0__0__g_lightInjectDataBuffer[_70]._shadowParam.y;
      _91 = __3__37__0__0__g_lightInjectDataBuffer[_70]._shadowParam.w;
      _93 = _89;
      _94 = _90;
      _95 = _91;
      _96 = _86;
      _97 = _87;
      _98 = _83;
      _99 = _84;
      _100 = _78;
      _101 = _79;
      _102 = _80;
      _103 = _81;
      _104 = _73;
      _105 = _74;
      _106 = _75;
      _107 = _76;
    }
    // RenoDX: >>> [Patch: DisableHeroLights] [Version: 2.07.00]
    // Description: Remember the native negative-color tag before the light data is transformed.
    bool isHeroLight = or(or((_100 < 0.0f), (_101 < 0.0f)), (_102 < 0.0f));
    // RenoDX: <<< [Patch: DisableHeroLights]
    if (isHeroLight) {
      _115 = _viewPos.x;
      _116 = _viewPos.y;
      _117 = _viewPos.z;
      _118 = _104 - _115;
      _119 = _105 - _116;
      _120 = _106 - _117;
      _122 = _view[0].x;
      _124 = _view[0].y;
      _126 = _view[0].z;
      _128 = _view[1].x;
      _129 = _view[1].y;
      _130 = _view[1].z;
      _133 = dot(float3(_122, _124, _126), float3(_118, _119, _120));
      _134 = dot(float3(_128, _129, _130), float3(_118, _119, _120));
    } else {
      _133 = _104;
      _134 = _105;
    }
    _137 = ((uint)((uint)(_95)) >> 1) & 1;
    _139 = __3__35__0__0__LightProfileConstantBuffer_raw[((int)((uint)((uint)(_94)) >> 2))];
    _140 = _139.x;
    _141 = _139.y;
    _142 = _139.z;
    _143 = _139.w;
    _9[0] = _140;
    _9[1] = _141;
    _9[2] = _142;
    _9[3] = _143;
    if (!(_94 == -1)) {
      _155 = min(3.1415927f, (_9[(_94 & 3)]));
    } else {
      _155 = 3.1415927f;
    }
    _157 = _exposure0.x;
    _159 = 1.0f / max(0.0001f, _157);
    if (_137 == 0) {
      _172 = min(max(_159, 0.05f), 150.0f);
    } else {
      _172 = min(((saturate(_159 * 0.01f) * 9.9f) + 0.1f), max(0.01f, _159));
    }
    _173 = select(_46, 1e+06f, _103);
    _178 = saturate((float)((uint)((uint)(_137))));  // [sem: expr_sat]
    _192 = _isPhotosensitiveMode_isAllolwBlood;
    _195 = select(((_192 & 2) != 0), 0.1f, 1.0f);
    _196 = _195 * ((((_172 * _100) - _100) * _178) + _100);
    _197 = _195 * ((((_172 * _101) - _101) * _178) + _101);
    _198 = _195 * ((((_172 * _102) - _102) * _178) + _102);
    if ((_93 & -2) == 4) {
      _208 = _exposure1.z;
      _209 = asint(_208);
      _212 = (float)((uint)((uint)(((uint)((uint)(_209)) >> 16) & 255)));
      _215 = (float)((uint)((uint)(((uint)((uint)(_209)) >> 8) & 255)));
      _217 = (float)((uint)((uint)(_209 & 255)));
      _246 = _exposure2.x;
      _251 = (_246 * min(min(abs(_196), abs(_197)), abs(_198))) * (5.0f / ((_246 * 0.5f) + 1.0f));
      _252 = _251 * select(((_212 * 0.003921569f) < 0.04045f), (_212 * 0.000303527f), exp2(log2((_212 * 0.003717127f) + 0.052132703f) * 2.4f));
      _253 = _251 * select(((_215 * 0.003921569f) < 0.04045f), (_215 * 0.000303527f), exp2(log2((_215 * 0.003717127f) + 0.052132703f) * 2.4f));
      _254 = _251 * select(((_217 * 0.003921569f) < 0.04045f), (_217 * 0.000303527f), exp2(log2((_217 * 0.003717127f) + 0.052132703f) * 2.4f));
      _274 = max(1e-06f, max(0.0f, (((_253 * 1.1408f) - (_252 * 0.13026f)) - (_254 * 0.01055f))));
      _275 = max(1e-06f, max(0.0f, (((_254 * 1.15297f) - (_252 * 0.024f)) - (_253 * 0.12897f))));
      _276 = -0.0f - max(1e-06f, max(0.0f, (((_252 * 1.70505f) - (_253 * 0.62179f)) - (_254 * 0.08326f))));
      if (_93 == 5) {
        _281 = _view[0].x;
        _283 = _view[0].y;
        _285 = _view[0].z;
        _289 = _view[1].x;
        _290 = _view[1].y;
        _291 = _view[1].z;
        _299 = (int)(f32tof16(0.0f)) & 65535;
        _315 = 1;
        _316 = ((int)((int)((uint)(f32tof16(1.0f)) << 16)) | (int)(_299));
        _317 = ((int)((int)((uint)(f32tof16(-10000.0f)) << 16)) | (int)(_299));
        _318 = _276;
        _319 = (-0.0f - _274);
        _320 = _275;
        _321 = ((_289 * _134) + (_281 * _133));
        _322 = ((_290 * _134) + (_283 * _133));
        _323 = ((_291 * _134) + (_285 * _133));
        _324 = 3.1415927f;
      } else {
        _308 = _viewPos.x;
        _309 = _viewPos.y;
        _310 = _viewPos.z;
        _315 = 1;
        _316 = _98;
        _317 = _99;
        _318 = _276;
        _319 = _274;
        _320 = _275;
        _321 = (_133 - _308);
        _322 = (_134 - _309);
        _323 = (_106 - _310);
        _324 = _155;
      }
    } else {
      _315 = 0;
      _316 = _98;
      _317 = _99;
      _318 = _196;
      _319 = _197;
      _320 = _198;
      _321 = _133;
      _322 = _134;
      _323 = _106;
      _324 = _155;
    }
    _326 = ((uint)((uint)(_95)) >> 4) & 15;
    if (and((_93 == 1), (_326 != 3))) {
      _331 = max(1e-06f, _107);
      if (_326 == 0) {
        _348 = (-0.0f - _331);
      } else {
        if (_326 == 1) {
          _348 = (-0.0f - (_331 + 100.0f));
        } else {
          if (or((_326 == 2), (_326 == 4))) {
            _348 = (-0.0f - (_331 + 200.0f));
          } else {
            _348 = _324;
          }
        }
      }
    } else {
      _348 = _324;
    }
    ManyLightsData __struct_store_0;
    __struct_store_0._position = float4(_321, _322, _323, _348);
    __struct_store_0._color = float4(_318, _319, _320, select(((_95 & 1) != 0), (-0.0f - _173), _173));
    // RenoDX: >>> [Patch: DisableHeroLights] [Version: 2.07.00]
    // Description: Suppress only the tagged light RGB and preserve the native light record and auxiliary output.
    if (DISABLE_HERO_LIGHTS > 0.5f && isHeroLight) {
      __struct_store_0._color.rgb = 0.f;
    }
    // RenoDX: <<< [Patch: DisableHeroLights]
    __struct_store_0._up = int2(_316, _317);
    __struct_store_0._look = int2(_96, _97);
    __3__39__0__1__g_manyLightsDataBufferUAV[(int)(SV_DispatchThreadID.x)] = __struct_store_0;
    if (and(((uint)(int)(SV_DispatchThreadID.x) >= (uint)_19), (_315 != 0))) {
      __3__39__0__1__g_structureCounterBufferUAV.InterlockedAdd(44, 1, _355);
      if ((uint)_355 < (uint)16) {
        __3__39__0__1__g_structureCounterBufferUAV.Store(((int)((uint)((uint)((uint)(_355)) << 2) + (uint)(48))), asuint((int)(SV_DispatchThreadID.x)));
      } else {
        __3__39__0__1__g_structureCounterBufferUAV.InterlockedAdd(44, -1, _362);
      }
    }
  }
}
