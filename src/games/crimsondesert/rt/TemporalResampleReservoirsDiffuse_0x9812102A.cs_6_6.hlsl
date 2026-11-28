// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Read the RenoDX graphics settings and include the sampling helpers shared by the diffuse-lighting shaders.
#include "../shared.h"
#include "rr_ladder_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_raytracingNormal : register(t152, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t70, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t71, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<uint4> __3__36__0__0__g_diffuseGIReservoirHitGeometryPrev : register(t191, space36);

Texture2D<uint2> __3__36__0__0__g_diffuseGIReservoirRadiancePrev : register(t192, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<float> __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV : register(u44, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

RWTexture2D<uint4> __3__38__0__1__g_diffuseGIReservoirHitGeometryUAV : register(u19, space38);

RWTexture2D<uint2> __3__38__0__1__g_diffuseGIReservoirRadianceUAV : register(u21, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b34, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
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

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _25;
  float _26;
  float _30;
  float _31;
  float _32;
  float _33;
  int _35;
  float _36;
  int _46;
  uint _47;
  uint _55;
  uint _63;
  uint _71;
  uint _79;
  uint _87;
  uint _95;
  uint _103;
  uint _111;
  uint _119;
  uint _127;
  uint _135;
  uint _143;
  uint _151;
  uint _159;
  uint _167;
  int _180;
  bool _290;
  float _331;
  float _332;
  int _564;
  int _646;
  int _647;
  int _648;
  float _649;
  float _650;
  float _651;
  float _652;
  float _653;
  float _654;
  float _655;
  float _656;
  float _657;
  float _658;
  float _659;
  float _660;
  float _661;
  float _662;
  bool _669;
  bool _692;
  int _693;
  int _694;
  int _709;
  int _710;
  int _904;
  int _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _913;
  float _914;
  float _915;
  float _916;
  float _917;
  float _918;
  float _919;
  bool _923;
  int _924;
  int _925;
  float _926;
  float _927;
  float _928;
  float _929;
  float _930;
  float _931;
  float _932;
  float _933;
  float _934;
  float _935;
  float _936;
  float _937;
  float _938;
  float _939;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  int _1047;
  float _1048;
  bool _1049;
  float _1123;
  float _1124;
  float _1125;
  float _1126;
  int _1127;
  int _1128;
  uint _182;
  int _184;
  float _187;
  int _188;
  uint _190;
  float _206;
  float _207;
  float _208;
  float _210;
  float _211;
  float _212;
  float _213;
  float _222;
  float _224;
  float _225;
  float _227;
  float _228;
  float _229;
  float _230;
  float _232;
  float _233;
  float _234;
  float _235;
  float _237;
  float _238;
  float _239;
  float _240;
  float _242;
  float _243;
  float _244;
  float _245;
  float _261;
  float _262;
  float _263;
  float _264;
  float _266;
  float _267;
  float _292;
  float _293;
  float _294;
  float _296;
  float _297;
  float _298;
  float _300;
  float _301;
  float _302;
  float _304;
  float _305;
  float _306;
  float _318;
  float2 _325;
  float _337;
  float _339;
  bool _340;
  int _345;
  int _346;
  int _360;
  int _372;
  half _375;
  half _376;
  half _377;
  half _378;
  float _384;
  float _385;
  float _386;
  float _387;
  float _389;
  float _390;
  float _391;
  float _392;
  float4 _394;
  float _399;
  float _403;
  float _404;
  float _405;
  float _407;
  float _408;
  float _409;
  float _410;
  bool _416;
  float _420;
  float _421;
  float _422;
  bool _427;
  float _430;
  uint _439;
  uint _447;
  uint _455;
  uint _463;
  uint _471;
  uint _479;
  uint _487;
  uint _495;
  uint _503;
  uint _511;
  uint _519;
  uint _527;
  uint _535;
  uint _543;
  uint _551;
  uint _565;
  uint2 _567;
  float _587;
  float _588;
  float _589;
  float _591;
  float _601;
  float _604;
  float _605;
  float _621;
  float _622;
  float _623;
  float _624;
  float _625;
  float _626;
  float _627;
  float _628;
  float _631;
  float _633;
  float _634;
  bool _635;
  float _637;
  float _638;
  float _639;
  bool _665;
  uint _670;
  int _672;
  int _675;
  int _678;
  int _699;
  int _701;
  float _711;
  float _712;
  uint _730;
  float _746;
  float _747;
  float _748;
  float _754;
  float _755;
  float _758;
  float _761;
  float _762;
  float _764;
  float _765;
  float _766;
  float _767;
  float _769;
  float _770;
  float _771;
  float _772;
  float _774;
  float _775;
  float _776;
  float _777;
  float _779;
  float _780;
  float _781;
  float _782;
  float _798;
  float _802;
  uint4 _814;
  uint2 _820;
  float _834;
  float _835;
  float _836;
  float _838;
  float _839;
  float _840;
  float _841;
  float _859;
  float _860;
  float _861;
  float _863;
  float _864;
  float _865;
  float _866;
  float _868;
  int _869;
  int _871;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  float _881;
  float _884;
  float _885;
  float _886;
  float _887;
  bool _888;
  int _920;
  float _941;
  float _943;
  float _947;
  float _948;
  float _949;
  float _950;
  float _951;
  float _952;
  float _953;
  float _954;
  float _955;
  float _959;
  float _961;
  float _965;
  float _966;
  float _967;
  float _973;
  float _979;
  float _984;
  float _985;
  float _986;
  float _988;
  float _995;
  float _996;
  float _1004;
  float _1007;
  float _1013;
  bool _1024;
  int _1026;
  float _1027;
  float _1050;
  float _1051;
  float _1052;
  float _1054;
  float _1061;
  float _1066;
  float _1068;
  int __loop_jump_target = -1;
  _25 = (float)((uint)(SV_DispatchThreadID.x));
  _26 = (float)((uint)(SV_DispatchThreadID.y));
  _30 = _bufferSizeAndInvSize.z;
  _31 = _bufferSizeAndInvSize.w;
  _32 = _30 * (_25 + 0.5f);
  _33 = (_26 + 0.5f) * _31;
  _35 = _frameNumber.x;
  _36 = _bufferSizeAndInvSize.x;
  _46 = (((int)((uint)((uint)((uint)(_35)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_35)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_35)) >> 5) + (int)(-939442524));
  _47 = (uint)((uint)(_46)) + (uint)((uint)((_36 * _26) + _25));
  _55 = (uint)((uint)((((int)((uint)((uint)((uint)(_47)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_47)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_47)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_35));
  _63 = (uint)((uint)((((int)((uint)((uint)((uint)(_55)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_55)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_55)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_47));
  _71 = (uint)((uint)((((int)((uint)((uint)((uint)(_63)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_63)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_63)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_55));
  _79 = (uint)((uint)((((int)((uint)((uint)((uint)(_71)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_71)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_71)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_63));
  _87 = (uint)((uint)((((int)((uint)((uint)((uint)(_79)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_79)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_79)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_71));
  _95 = (uint)((uint)((((int)((uint)((uint)((uint)(_87)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_87)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_87)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_79));
  _103 = (uint)((uint)((((int)((uint)((uint)((uint)(_95)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_95)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_95)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_87));
  _111 = (uint)((uint)((((int)((uint)((uint)((uint)(_103)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_103)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_103)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_95));
  _119 = (uint)((uint)((((int)((uint)((uint)((uint)(_111)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_111)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_111)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_103));
  _127 = (uint)((uint)((((int)((uint)((uint)((uint)(_119)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_119)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_119)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_111));
  _135 = (uint)((uint)((((int)((uint)((uint)((uint)(_127)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_127)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_127)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_119));
  _143 = (uint)((uint)((((int)((uint)((uint)((uint)(_135)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_135)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_135)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_127));
  _151 = (uint)((uint)((((int)((uint)((uint)((uint)(_143)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_143)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_143)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_135));
  _159 = (uint)((uint)((((int)((uint)((uint)((uint)(_151)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_151)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_151)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_143));
  _167 = (uint)((uint)((((int)((uint)((uint)((uint)(_159)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_159)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_159)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_151));
  if ((_159 & 16777215) == 0) {
    _180 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_167)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_167)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_159))));
  } else {
    _180 = _159;
  }
  _182 = __3__36__0__0__g_depthOpaque.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_depthOpaque_load]
  _184 = (uint)((uint)(_182.x)) >> 24;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
  _187 = ((float)((uint)((uint)(_182.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
  _188 = _184 & 127;
  _190 = __3__36__0__0__g_sceneNormal.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _206 = min(1.0f, ((((float)((uint)((uint)(_190.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _207 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_190.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _208 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_190.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _210 = rsqrt(dot(float3(_206, _207, _208), float3(_206, _207, _208)));  // [sem: invLength]
  _211 = _210 * _206;
  _212 = _210 * _207;
  _213 = _210 * _208;
  if (or((_187 < 1e-07f), (_187 == 1.0f))) {
    __3__38__0__1__g_diffuseGIReservoirHitGeometryUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = int4(0, 0, 0, 0);
    __3__38__0__1__g_diffuseGIReservoirRadianceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = int2(0, 0);
  } else {
    _222 = (_32 * 2.0f) + -1.0f;
    _224 = 1.0f - (_33 * 2.0f);
    _225 = max(1e-07f, _187);
    _227 = _invViewProjRelative[0].x;
    _228 = _invViewProjRelative[1].x;
    _229 = _invViewProjRelative[2].x;
    _230 = _invViewProjRelative[3].x;
    _232 = _invViewProjRelative[0].y;
    _233 = _invViewProjRelative[1].y;
    _234 = _invViewProjRelative[2].y;
    _235 = _invViewProjRelative[3].y;
    _237 = _invViewProjRelative[0].z;
    _238 = _invViewProjRelative[1].z;
    _239 = _invViewProjRelative[2].z;
    _240 = _invViewProjRelative[3].z;
    _242 = _invViewProjRelative[0].w;
    _243 = _invViewProjRelative[1].w;
    _244 = _invViewProjRelative[2].w;
    _245 = _invViewProjRelative[3].w;
    _261 = mad(_240, _225, mad(_235, _224, (_230 * _222))) + _245;
    _262 = (mad(_237, _225, mad(_232, _224, (_227 * _222))) + _242) / _261;
    _263 = (mad(_238, _225, mad(_233, _224, (_228 * _222))) + _243) / _261;
    _264 = (mad(_239, _225, mad(_234, _224, (_229 * _222))) + _244) / _261;
    _266 = _nearFarProj.x;
    _267 = _266 / _225;
    if ((_184 & 128) == 0) {
      bool __defer_270_287 = false;
      if ((uint)_188 > (uint)50) {
        if (!or(((_184 & 125) == 105), ((uint)_188 < (uint)68))) {
          __defer_270_287 = true;
        } else {
          _290 = true;
        }
      } else {
        if ((uint)_188 > (uint)10) {
          if ((uint)_188 < (uint)20) {
            if ((_184 & 126) == 14) {
              __defer_270_287 = true;
            } else {
              _290 = true;
            }
          } else {
            if (!((_184 & 125) == 105)) {
              __defer_270_287 = true;
            } else {
              _290 = true;
            }
          }
        } else {
          __defer_270_287 = true;
        }
      }
      if (__defer_270_287) {
        _290 = (_188 == 98);
      }
    } else {
      _290 = true;
    }
    _292 = _projToPrevProj[0].x;
    _293 = _projToPrevProj[1].x;
    _294 = _projToPrevProj[3].x;
    _296 = _projToPrevProj[0].y;
    _297 = _projToPrevProj[1].y;
    _298 = _projToPrevProj[3].y;
    _300 = _projToPrevProj[0].z;
    _301 = _projToPrevProj[1].z;
    _302 = _projToPrevProj[3].z;
    _304 = _projToPrevProj[0].w;
    _305 = _projToPrevProj[1].w;
    _306 = _projToPrevProj[3].w;
    _318 = mad(_302, _187, mad(_298, _224, (_294 * _222))) + _306;
    if (_290) {
      _325 = __3__36__0__0__g_velocity.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_velocity_load]
      _331 = (_325.x * 2.0f);
      _332 = (_325.y * 2.0f);
    } else {
      _331 = (((mad(_300, _187, mad(_296, _224, (_292 * _222))) + _304) / _318) - _222);
      _332 = (((mad(_301, _187, mad(_297, _224, (_293 * _222))) + _305) / _318) - _224);
    }
    _337 = _bufferSizeAndInvSize.y;
    _339 = _renderParams.x;
    _340 = (_339 > 0.0f);
    _345 = (int)(floor(((_331 * 0.5f) + _32) * _36));
    _346 = (int)(floor((_33 - (_332 * 0.5f)) * _337));
    _360 = min((int)(max((int)(((int)((int)((((float)((uint)((uint)(((int)((uint)((uint)(_180)) * (uint)(48271))) & 16777215)))) * 5.3584574e-07f) + -4.0f)) + (int)((uint)(SV_DispatchThreadID.x) >> 1))), (int)(0))), (int)(((int)((int)(_36 * 0.5f)) + (int)(-1))));
    _372 = min((int)(max((int)(((int)((int)((((float)((uint)((uint)(((int)((uint)((uint)(_180)) * (uint)(-1964877855))) & 16777215)))) * 5.3584574e-07f) + -4.0f)) + (int)((uint)(SV_DispatchThreadID.y) >> 1))), (int)(0))), (int)(((int)((int)(_337 * 0.5f)) + (int)(-1))));
    _375 = __3__38__0__1__g_diffuseResultUAV[int2(_360, _372)].x;
    _376 = __3__38__0__1__g_diffuseResultUAV[int2(_360, _372)].y;
    _377 = __3__38__0__1__g_diffuseResultUAV[int2(_360, _372)].z;
    _378 = __3__38__0__1__g_diffuseResultUAV[int2(_360, _372)].w;
    _384 = __3__38__0__1__g_raytracingHitResultUAV[int2(_360, _372)].x;
    _385 = __3__38__0__1__g_raytracingHitResultUAV[int2(_360, _372)].y;
    _386 = __3__38__0__1__g_raytracingHitResultUAV[int2(_360, _372)].z;
    _387 = __3__38__0__1__g_raytracingHitResultUAV[int2(_360, _372)].w;
    _389 = rsqrt(dot(float3(_384, _385, _386), float3(_384, _385, _386)));  // [sem: invLength]
    _390 = _389 * _384;
    _391 = _389 * _385;
    _392 = _389 * _386;
    _394 = __3__36__0__0__g_raytracingNormal.Load(int3(_360, _372, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _399 = abs(_387);
    _403 = (_394.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _404 = (_394.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _405 = (_394.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _407 = rsqrt(dot(float3(_403, _404, _405), float3(_403, _404, _405)));  // [sem: invLength]
    _408 = _403 * _407;
    _409 = _404 * _407;
    _410 = _405 * _407;
    _416 = (_387 < 0.0f) ^ and((_410 == 0.0f), and((_408 == 0.0f), (_409 == 0.0f)));
    _420 = select(_416, _408, (-0.0f - _390));
    _421 = select(_416, _409, (-0.0f - _391));
    _422 = select(_416, _410, (-0.0f - _392));
    _427 = ((uint)((int)(_188) + (int)(-51)) < (uint)17);
    _430 = max(0.1f, (_267 * select(_427, 0.02f, 0.1f)));
    _439 = (uint)((uint)((((int)((uint)((uint)((uint)(_46)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_46)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_46)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_35));
    _447 = (uint)((uint)((((int)((uint)((uint)((uint)(_439)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_439)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_439)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_46));
    _455 = (uint)((uint)((((int)((uint)((uint)((uint)(_447)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_447)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_447)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_439));
    _463 = (uint)((uint)((((int)((uint)((uint)((uint)(_455)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_455)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_455)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_447));
    _471 = (uint)((uint)((((int)((uint)((uint)((uint)(_463)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_463)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_463)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_455));
    _479 = (uint)((uint)((((int)((uint)((uint)((uint)(_471)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_471)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_471)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_463));
    _487 = (uint)((uint)((((int)((uint)((uint)((uint)(_479)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_479)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_479)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_471));
    _495 = (uint)((uint)((((int)((uint)((uint)((uint)(_487)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_487)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_487)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_479));
    _503 = (uint)((uint)((((int)((uint)((uint)((uint)(_495)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_495)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_495)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_487));
    _511 = (uint)((uint)((((int)((uint)((uint)((uint)(_503)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_503)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_503)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_495));
    _519 = (uint)((uint)((((int)((uint)((uint)((uint)(_511)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_511)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_511)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_503));
    _527 = (uint)((uint)((((int)((uint)((uint)((uint)(_519)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_519)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_519)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_511));
    _535 = (uint)((uint)((((int)((uint)((uint)((uint)(_527)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_527)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_527)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_519));
    _543 = (uint)((uint)((((int)((uint)((uint)((uint)(_535)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_535)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_535)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_527));
    _551 = (uint)((uint)((((int)((uint)((uint)((uint)(_543)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_543)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_543)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_535));
    if ((_543 & 16777215) == 0) {
      _564 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_551)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_551)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_551)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_543))));
    } else {
      _564 = _543;
    }
    _565 = (uint)((uint)(_564)) * (uint)(48271);
    // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.16.00]
    // Description: Derives the decorrelation keys used by the temporal reuse taps of this ReSTIR
    //              temporal resampling shader. Two kinds of key are produced, matching the two
    //              randomization sites further down:
    //              (1) rr_ladder_keys - a PER-PIXEL, per-frame key taken from a second, independent
    //                  extraction of this shader's own TEA hash. It uses the same Zafar/Olano key
    //                  schedule and the same (pixel index, frame number) seeding as the sampling
    //                  stream the shader already runs, but with extended rounds and a stream salt so
    //                  it is structurally distinct from and statistically independent of that stream
    //                  (residual chance collisions are around 2^-32 per word and are harmless). Only
    //                  word .x is consumed, as the random start index for the +/-1 neighbour offset
    //                  table - a quantity that is per-pixel in the vanilla draw it replaces too.
    //              (2) rr_ladder_tap_keys - three PER-TAP-SLOT, SCREEN-GLOBAL 4-bit XOR-3 permutation
    //                  keys derived from (frame number, tap slot) only, with no pixel term, for tap
    //                  slot 0, slots 1-3 (shared) and slot 4. Keeping them pixel independent is what
    //                  makes each tap slot's permutation a screen-wide bijection of the history
    //                  buffer, so no history reservoir is lost.
    //              The keys change no light energy - they only alter which history texel each
    //              temporal tap reads - so they are safe on every ray-traced quality tier. They are
    //              computed only when a quality tier that carries the decorrelation is active;
    //              otherwise the vanilla code below runs unchanged.
    const bool rr_ladder_decorrelate = (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f));
    uint2 rr_ladder_keys = uint2(0u, 0u);
    uint3 rr_ladder_tap_keys = uint3(0u, 0u, 0u);
    if (rr_ladder_decorrelate) {
      rr_ladder_keys = RRLadder_TeaSecondExtraction(uint((_bufferSizeAndInvSize.x * _26) + _25), _frameNumber.x, 1u);
      rr_ladder_tap_keys = uint3(RRLadder_GlobalTapKey(_frameNumber.x, 0u),
                                 RRLadder_GlobalTapKey(_frameNumber.x, 1u),
                                 RRLadder_GlobalTapKey(_frameNumber.x, 4u));
    }
    // RenoDX: <<< [Patch: SPMISDecorrelation]
    _567 = __3__36__0__0__g_normalDepth.Load(int3(_360, _372, 0));  // [sem: _3__36__0__0__g_normalDepth_load]
    _587 = min(1.0f, ((((float)((uint)((uint)(_567.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
    _588 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_567.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
    _589 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_567.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
    _591 = rsqrt(dot(float3(_587, _588, _589), float3(_587, _588, _589)));  // [sem: invLength]
    _601 = ((_30 * 4.0f) * (((float)((int)(_360))) + 0.5f)) + -1.0f;
    _604 = 1.0f - ((_31 * 4.0f) * (((float)((int)(_372))) + 0.5f));
    _605 = max(1e-07f, (((float)((uint)((uint)(_567.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
    _621 = mad(_240, _605, mad(_235, _604, (_601 * _230))) + _245;
    _622 = (mad(_237, _605, mad(_232, _604, (_601 * _227))) + _242) / _621;
    _623 = (mad(_238, _605, mad(_233, _604, (_601 * _228))) + _243) / _621;
    _624 = (mad(_239, _605, mad(_234, _604, (_601 * _229))) + _244) / _621;
    _625 = _622 + (_399 * _390);
    _626 = _623 + (_399 * _391);
    _627 = _624 + (_399 * _392);
    _628 = dot(float3(float(_375), float(_376), float(_377)), float3(0.212671f, 0.71516f, 0.072169f));
    _631 = __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2(_360, _372)];
    _633 = saturate(_631 * 2.0f);  // [sem: expr_sat]
    _634 = _renderParams.z;
    _635 = (_634 > 0.0f);
    _637 = _diffViewPosAccurate.x;
    _638 = _diffViewPosAccurate.y;
    _639 = _diffViewPosAccurate.z;
    _646 = 0;
    _647 = 0;
    _648 = 1;
    _649 = 1.0f;
    _650 = 0.0f;
    _651 = 0.0f;
    _652 = 0.0f;
    _653 = 0.0f;
    _654 = 0.0f;
    _655 = 0.0f;
    _656 = 0.0f;
    _657 = 0.0f;
    _658 = 0.0f;
    _659 = 0.0f;
    _660 = 0.0f;
    _661 = 0.0f;
    _662 = 0.0f;
    while(true) {
      bool __defer_645_668 = false;
      if (_646 == 4) {
        _665 = !_635;
        if (_635) {
          _669 = _665;
          __defer_645_668 = true;
        } else {
          _692 = _665;
          _693 = (int)(SV_DispatchThreadID.x);
          _694 = (int)(SV_DispatchThreadID.y);
        }
      } else {
        if (!(_646 == 0)) {
          _669 = false;
          __defer_645_668 = true;
        } else {
          _692 = false;
          _693 = _345;
          _694 = _346;
        }
      }
      if (__defer_645_668) {
        // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.16.00]
        // Description: Uses the per-pixel TEA key for the random temporal-neighbor start index.
        // The native weak LCG stream correlates adjacent pixels and frames. Consecutive tap offsets
        // remain distinct, including the motion-selected neighbor used by tap 4. With the option
        // disabled, the original random index is preserved.
        if (rr_ladder_decorrelate) {
          _670 = _646 + ((rr_ladder_keys.x >> 20) & 7u);
        } else {
          _670 = (uint)((uint)(_646)) + (uint)((uint)(((float)((uint)((uint)(((int)((uint)((uint)(_180)) * (uint)(-856141137))) & 16777215)))) * 4.762411e-07f));
        }
        // RenoDX: <<< [Patch: SPMISDecorrelation]
        _672 = ((uint)((uint)(_670)) >> 1) & 1;
        _675 = (((uint)((uint)(_670)) >> 2) & 1) ^ 1;
        _678 = (int)(((int)((uint)((uint)(_670)) << 1)) & 2) + (int)(-1);
        _692 = _669;
        _693 = ((int)((uint)((uint)(_678 & ((int)(0) - (int)((int)(_675) | (int)(_672))))) + (uint)((uint)(_345))));
        _694 = ((int)((uint)((uint)(((int)((int)(1) - (int)((int)(_672) << 1)) * (int)(_678)) & ((int)(0) - (int)((int)(_675) | (int)(_672 ^ 1))))) + (uint)((uint)(_346))));
      }
      // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.16.00]
      // Description: Generalizes the temporal reuse tap permutation. Vanilla applies the 4x4 XOR-3
      //              permutation ((coord + r) ^ 3) - r to the native-selected reprojected/self taps,
      //              only when _renderParams.x > 0, and with a per-frame
      //              SCREEN-GLOBAL key (its key stream is seeded from the frame number only, with no
      //              pixel term). A pixel-independent key is what makes the XOR-3 permutation a
      //              screen-wide BIJECTIVE shuffle of the history buffer: every history reservoir is
      //              read exactly once per permuted tap, so no history is lost. The three +/-1
      //              neighbour taps are never permutation-randomized in vanilla, so consecutive
      //              frames re-read history from structurally correlated locations - and DLSS Ray
      //              Reconstruction assumes temporally reused sample locations are
      //              permutation-randomized (DLSS-RR Integration Guide, section 3.5); leaving them
      //              correlated shows up as temporal noise and smearing in the resolved image.
      //              When a ray-traced quality tier that carries the decorrelation is active, all
      //              five temporal reuse taps are permuted regardless of _renderParams.x, using the
      //              per-tap-slot screen-global keys derived above. This extends the vanilla
      //              screen-global convention from one shared key on two taps to independent keys on
      //              three tap slots - tap 0, taps 1-3 (shared) and tap 4 - so every slot's mapping
      //              stays a screen-wide bijection (history coverage fully preserved) while distinct
      //              slots and successive frames still decorrelate. Taps 1-3 deliberately share one
      //              key: a shared key applies one common bijection to their three distinct +/-1
      //              offsets, so those taps can never alias onto the same history texel, whereas
      //              independent keys would let even-delta tap pairs collide. The keys must stay
      //              screen-global for the same reason - deriving them per pixel breaks the
      //              bijection and leaves roughly 1/e of the history reservoirs unread on any given
      //              frame, which thins the temporal history and reads as increased noise at 1 spp.
      //              The permutation displaces a tap by at most 3 pixels per axis, so reuse locality
      //              and the existing per-tap bounds and geometry rejection tests still hold. With
      //              the gate off, the vanilla permutation (native tap selection, screen-global key,
      //              _renderParams.x-gated) executes unchanged.
      if (rr_ladder_decorrelate) {
        const uint rr_ladder_tap_key = (_646 == 0) ? rr_ladder_tap_keys.x : ((_646 == 4) ? rr_ladder_tap_keys.z : rr_ladder_tap_keys.y);
        const int2 rr_ladder_permuted = RRLadder_Xor3Permute(int2(_693, _694), rr_ladder_tap_key);
        _709 = rr_ladder_permuted.x;
        _710 = rr_ladder_permuted.y;
      } else if (and(_340, or((_646 == 0), _692))) {
        _699 = _565 & 3;
        _701 = ((uint)((uint)(_565)) >> 2) & 3;
        _709 = ((int)((uint)((uint)(((int)((uint)((uint)(_693)) + (uint)((uint)(_699)))) ^ 3)) - (uint)((uint)(_699))));
        _710 = ((int)((uint)((uint)(((int)((uint)((uint)(_694)) + (uint)((uint)(_701)))) ^ 3)) - (uint)((uint)(_701))));
      } else {
        _709 = _693;
        _710 = _694;
      }
      // RenoDX: <<< [Patch: SPMISDecorrelation]
      _711 = (float)((int)(_709));
      _712 = (float)((int)(_710));
      bool __branch_chain_708;
      if (or(or(((int)_709 < (int)0), (_711 > (_36 + -1.0f))), or(((int)_710 < (int)0), (_712 > (_337 + -1.0f))))) {
        _904 = _647;
        _905 = _648;
        _906 = _649;
        _907 = _650;
        _908 = _651;
        _909 = _652;
        _910 = _653;
        _911 = _654;
        _912 = _655;
        _913 = _656;
        _914 = _657;
        _915 = _658;
        _916 = _659;
        _917 = _660;
        _918 = _661;
        _919 = _662;
        __branch_chain_708 = true;
      } else {
        _730 = __3__36__0__0__g_sceneNormalPrev.Load(int3(_709, _710, 0));  // [sem: _3__36__0__0__g_sceneNormalPrev_load]
        _746 = min(1.0f, ((((float)((uint)((uint)(_730.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_load_derived]
        _747 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_730.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_load_derived]
        _748 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_730.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_load_derived]
        _754 = _bufferSizeAndInvSize.z;
        _755 = _bufferSizeAndInvSize.w;
        _758 = (((_711 + 0.5f) * 2.0f) * _754) + -1.0f;
        _761 = 1.0f - (((_712 + 0.5f) * 2.0f) * _755);
        _762 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_709, _710, 0)))).x) & 16777215)))) * 5.960465e-08f));
        _764 = _invViewProjRelativePrev[0].x;
        _765 = _invViewProjRelativePrev[1].x;
        _766 = _invViewProjRelativePrev[2].x;
        _767 = _invViewProjRelativePrev[3].x;
        _769 = _invViewProjRelativePrev[0].y;
        _770 = _invViewProjRelativePrev[1].y;
        _771 = _invViewProjRelativePrev[2].y;
        _772 = _invViewProjRelativePrev[3].y;
        _774 = _invViewProjRelativePrev[0].z;
        _775 = _invViewProjRelativePrev[1].z;
        _776 = _invViewProjRelativePrev[2].z;
        _777 = _invViewProjRelativePrev[3].z;
        _779 = _invViewProjRelativePrev[0].w;
        _780 = _invViewProjRelativePrev[1].w;
        _781 = _invViewProjRelativePrev[2].w;
        _782 = _invViewProjRelativePrev[3].w;
        _798 = mad(_777, _762, mad(_772, _761, (_758 * _767))) + _782;
        _802 = rsqrt(dot(float3(_746, _747, _748), float3(_746, _747, _748))) * 511.0f;
        _814 = __3__36__0__0__g_diffuseGIReservoirHitGeometryPrev.Load(int3(_709, _710, 0));  // [sem: _3__36__0__0__g_diffuseGIReservoirHitGeometryPrev_load]
        _820 = __3__36__0__0__g_diffuseGIReservoirRadiancePrev.Load(int3(_709, _710, 0));  // [sem: _3__36__0__0__g_diffuseGIReservoirRadiancePrev_load]
        _834 = min(1.0f, ((((float)((uint)((uint)(((int)((uint)((_802 * _746) + 511.5f))) & 1023)))) * 0.0019569471f) + -1.0f));
        _835 = min(1.0f, ((((float)((uint)((uint)(((int)((uint)((_802 * _747) + 511.5f))) & 1023)))) * 0.0019569471f) + -1.0f));
        _836 = min(1.0f, ((((float)((uint)((uint)(((int)((uint)((_802 * _748) + 511.5f))) & 1023)))) * 0.0019569471f) + -1.0f));
        _838 = rsqrt(dot(float3(_834, _835, _836), float3(_834, _835, _836)));  // [sem: invLength]
        _839 = _838 * _834;
        _840 = _838 * _835;
        _841 = _838 * _836;
        _859 = min(1.0f, ((((float)((uint)((uint)(_814.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_diffuseGIReservoirHitGeometryPrev_load_derived]
        _860 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_814.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_diffuseGIReservoirHitGeometryPrev_load_derived]
        _861 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_814.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_diffuseGIReservoirHitGeometryPrev_load_derived]
        _863 = rsqrt(dot(float3(_859, _860, _861), float3(_859, _860, _861)));  // [sem: invLength]
        _864 = _863 * _859;
        _865 = _863 * _860;
        _866 = _863 * _861;
        _868 = f16tof32(((uint)((uint)((uint)(_820.x)) >> 16)));  // [sem: _3__36__0__0__g_diffuseGIReservoirRadiancePrev_load_derived]
        _869 = _820.x & 1023;  // [sem: _3__36__0__0__g_diffuseGIReservoirRadiancePrev_load_derived]
        _871 = ((uint)((uint)(_820.x)) >> 10) & 63;  // [sem: _3__36__0__0__g_diffuseGIReservoirRadiancePrev_load_derived]
        _872 = asfloat(_820.y);  // [sem: _3__36__0__0__g_diffuseGIReservoirRadiancePrev_load_derived]
        _873 = ((mad(_774, _762, mad(_769, _761, (_758 * _764))) + _779) / _798) - _637;
        _874 = ((mad(_775, _762, mad(_770, _761, (_758 * _765))) + _780) / _798) - _638;
        _875 = ((mad(_776, _762, mad(_771, _761, (_758 * _766))) + _781) / _798) - _639;
        _876 = asfloat(_814.x) - _637;
        _877 = asfloat(_814.y) - _638;
        _878 = asfloat(_814.z) - _639;
        _879 = _873 - _262;
        _880 = _874 - _263;
        _881 = _875 - _264;
        _884 = _viewDir.x;
        _885 = _viewDir.y;
        _886 = _viewDir.z;
        _887 = dot(float3(_884, _885, _886), float3(_873, _874, _875));
        _888 = !_692;
        if (and((dot(float3(_879, _880, _881), float3(_879, _880, _881)) > (_430 * _430)), _888)) {
          _904 = _871;
          _905 = _869;
          _906 = _872;
          _907 = _868;
          _908 = _864;
          _909 = _865;
          _910 = _866;
          _911 = _876;
          _912 = _877;
          _913 = _878;
          _914 = _839;
          _915 = _840;
          _916 = _841;
          _917 = _873;
          _918 = _874;
          _919 = _875;
          __branch_chain_708 = true;
        } else {
          if (or(or((_887 <= 0.2f), (abs(_887 - _267) >= max(0.5f, (_267 * 0.02f)))), and((dot(float3(_839, _840, _841), float3(_211, _212, _213)) <= 0.0f), _888))) {
            _904 = _871;
            _905 = _869;
            _906 = _872;
            _907 = _868;
            _908 = _864;
            _909 = _865;
            _910 = _866;
            _911 = _876;
            _912 = _877;
            _913 = _878;
            _914 = _839;
            _915 = _840;
            _916 = _841;
            _917 = _873;
            _918 = _874;
            _919 = _875;
            __branch_chain_708 = true;
          } else {
            _923 = true;
            _924 = _871;
            _925 = _869;
            _926 = _872;
            _927 = _868;
            _928 = _864;
            _929 = _865;
            _930 = _866;
            _931 = _876;
            _932 = _877;
            _933 = _878;
            _934 = _839;
            _935 = _840;
            _936 = _841;
            _937 = _873;
            _938 = _874;
            _939 = _875;
            __branch_chain_708 = false;
          }
        }
      }
      if (__branch_chain_708) {
        _920 = (int)(_646) + (int)(1);
        if ((uint)_920 < (uint)5) {
          _646 = _920;
          _647 = _904;
          _648 = _905;
          _649 = _906;
          _650 = _907;
          _651 = _908;
          _652 = _909;
          _653 = _910;
          _654 = _911;
          _655 = _912;
          _656 = _913;
          _657 = _914;
          _658 = _915;
          _659 = _916;
          _660 = _917;
          _661 = _918;
          _662 = _919;
          continue;
        } else {
          _923 = false;
          _924 = _904;
          _925 = _905;
          _926 = _906;
          _927 = _907;
          _928 = _908;
          _929 = _909;
          _930 = _910;
          _931 = _911;
          _932 = _912;
          _933 = _913;
          _934 = _914;
          _935 = _915;
          _936 = _916;
          _937 = _917;
          _938 = _918;
          _939 = _919;
        }
      }
      break;
      break;
    }
    _941 = _temporalReprojectionParams.w;
    _943 = _environmentLightingHistory[1].w;
    bool __defer_922_1102 = false;
    if (_923) {
      _947 = _931 - _937;
      _948 = _932 - _938;
      _949 = _933 - _939;
      _950 = _931 - _262;
      _951 = _932 - _263;
      _952 = _933 - _264;
      _953 = dot(float3(_950, _951, _952), float3(_950, _951, _952));
      _954 = dot(float3(_947, _948, _949), float3(_947, _948, _949));
      _955 = rsqrt(_954);  // [sem: rsqrt_val]
      _959 = rsqrt(_953);  // [sem: rsqrt_val]
      _961 = _953 * dot(float3((_955 * _947), (_955 * _948), (_955 * _949)), float3(_928, _929, _930));
      if (!(_961 >= -0.0f)) {
        _965 = _959 * _950;
        _966 = _959 * _951;
        _967 = _959 * _952;
        _973 = min(max(((-0.0f - (_954 * dot(float3(_965, _966, _967), float3(_928, _929, _930)))) / (-0.0f - _961)), 0.0f), 1.0f);
        if (_973 == 0.0f) {
          __defer_922_1102 = true;
        } else {
          _979 = (_927 * 0.31830987f) * max(0.1f, dot(float3(_211, _212, _213), float3(_965, _966, _967)));
          _984 = _625 - _262;
          _985 = _626 - _263;
          _986 = _627 - _264;
          _988 = rsqrt(dot(float3(_984, _985, _986), float3(_984, _985, _986)));  // [sem: invLength]
          _995 = (_628 * 0.31830987f) * max(0.1f, dot(float3(_211, _212, _213), float3((_988 * _984), (_988 * _985), (_988 * _986))));
          _996 = _995 * _633;
          _1004 = _renderParams.y;
          _1007 = _exposure3.w;
          _1013 = select(or(_427, (_1004 > 0.0f)), 32.0f, (256.0f - (saturate(_1007 * 10.0f) * 192.0f)));
          _1024 = or((_378 > 2.0h), or(((((float)((uint)((uint)(((int)((uint)((uint)(_180)) * (uint)(-556260145))) & 16777215)))) * 5.9604645e-08f) < (1.0f / _1013)), (((float)((uint)((uint)(_924)))) > _1013)));
          _1026 = select(_1024, 0, _925);
          _1027 = select(_1024, 0.0f, (((((float)((uint)((uint)(_925)))) * _926) * _973) * _979)) + _996;
          if (!((((((float)((uint)((uint)(((int)((uint)((uint)(_180)) * (uint)(-613502015))) & 16777215)))) * 5.9604645e-08f) * select(_340, 1.0f, (1.0f - saturate(_943 + _941)))) * _1027) <= _996)) {
            _1034 = _937;
            _1035 = _938;
            _1036 = _939;
            _1037 = _934;
            _1038 = _935;
            _1039 = _936;
            _1040 = _931;
            _1041 = _932;
            _1042 = _933;
            _1043 = _928;
            _1044 = _929;
            _1045 = _930;
            _1046 = select(_1024, 0.0f, _927);
            _1047 = _924;
            _1048 = _979;
            _1049 = false;
          } else {
            _1034 = _622;
            _1035 = _623;
            _1036 = _624;
            _1037 = (_591 * _587);
            _1038 = (_591 * _588);
            _1039 = (_591 * _589);
            _1040 = _625;
            _1041 = _626;
            _1042 = _627;
            _1043 = _420;
            _1044 = _421;
            _1045 = _422;
            _1046 = _628;
            _1047 = 0;
            _1048 = _995;
            _1049 = true;
          }
          _1050 = _1040 - _1034;
          _1051 = _1041 - _1035;
          _1052 = _1042 - _1036;
          _1054 = rsqrt(dot(float3(_1050, _1051, _1052), float3(_1050, _1051, _1052)));  // [sem: invLength]
          _1061 = (_1046 * 0.31830987f) * max(0.1f, dot(float3(_1037, _1038, _1039), float3((_1054 * _1050), (_1054 * _1051), (_1054 * _1052))));
          _1066 = ((_1061 * ((float)((uint)((uint)(_1026))))) + _1048) * _1048;
          _1068 = _exposure4.y;
          _1123 = saturate(select((_1066 == 0.0f), 0.0f, ((select(_1049, _1048, _1061) * _1027) / _1066)));  // [sem: expr_sat]
          // RenoDX: >>> [Patch: RRLadderFidelity] [Version: 1.16.00]
          // Description: Optional de-clamp of the stored reservoir weight. Compiled OUT by default
          //              via the RRFID_TEMPORAL_KNEE compile-time knob declared in
          //              rr_ladder_common.hlsli, because a boosted weight written into the
          //              reservoir survives reprojection and compounds against the reservoir
          //              sample count across frames, which is far riskier than a single-frame
          //              adjustment made at resolve time. The saturate directly above is the
          //              primary asymmetric clip on the stored weight: the merged resampling ratio
          //              (history term M * W * Jacobian * p-hat, plus the current sample's term,
          //              normalized by the selected sample's target value) is clipped at 1 whenever
          //              bright stable history is merged into a pixel whose selected sample has a
          //              lower local target value, which throws away energy that the history
          //              legitimately carried. When armed, every active ray-traced quality tier
          //              re-applies the ratio through the shared soft knee using the smaller
          //              temporal bound (RRFID_KNEE_KMAX_TEMPORAL = 1, so the stored weight can
          //              reach at most 2), scaled by the pre-increment counter pair
          //              min(M, age) so that refreshed or reset reservoirs - where either counter
          //              is forced to 0 by the stochastic-refresh select - store exactly the
          //              vanilla saturated value. Only merges that keep an established history
          //              (M >= 4 and no refresh this frame) can exceed it. Arming this stage also
          //              extends the anti-firefly clamp on the stored luminance below to the
          //              lowest quality tier, so any lane that can store a de-clamped weight
          //              always stores a clamped luminance alongside it.
          #if RRFID_TEMPORAL_KNEE
          if (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f)) {
            if ((!_1024) && ((uint)(_925) >= 4u)) {
              const float rr_fid_t_raw = select((_1066 == 0.0f), 0.0f, ((select(_1049, _1048, _1061) * _1027) / _1066));
              const float rr_fid_t_conf = min((float((uint)_1026)), (float((uint)max(_1047, 0))));
              _1123 = RRLadder_SoftKneeW(rr_fid_t_raw, RRFID_KNEE_KMAX_TEMPORAL * RRLadder_ConfidenceRamp(rr_fid_t_conf));
            }
          }
          #endif
          // RenoDX: <<< [Patch: RRLadderFidelity]
          _1124 = _1040;
          _1125 = _1041;
          _1126 = _1042;
          _1127 = ((int)((int)(((int)((uint)((uint)((_1044 * 511.0f) + 511.5f)) << 10)) & 1047552) | (int)(((int)((uint)((_1043 * 511.0f) + 511.5f))) & 1023)) | (int)(((int)((uint)((uint)((_1045 * 511.0f) + 511.5f)) << 20)) & 1072693248));
          // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.16.00]
          // Description: Conservative anti-firefly clamp on the temporal reservoir radiance merge
          //              write. A single very bright candidate sample winning the resampling coin
          //              flip can multiply the stored reservoir luminance by orders of magnitude in
          //              one frame; DLSS Ray Reconstruction resolves that as a bright splotch that
          //              then persists through temporal reuse for many frames. When a ray-traced
          //              quality tier that carries this conditioning is active AND the merge keeps
          //              an established history (pre-merge history sample count M >= 4 and no
          //              stochastic history refresh this frame), the luminance about to be stored
          //              is clamped to at most 8x the pre-merge stored history luminance. The
          //              comparison is made in stored-value units; per-frame exposure-scale drift
          //              is far below the 8x headroom, so it cannot trip the clamp on its own.
          //              Fresh and reset writes - disocclusion resets, degenerate-parallax resets
          //              and stochastic-refresh frames - are never clamped, so legitimate lighting
          //              changes still propagate at full speed. With the gate off, the stored value
          //              is the unmodified vanilla expression.
          float rr_ladder_stored_lum = _exposure4.y * _1046;
          bool rr_ladder_lum_clamp_armed = rr_ladder_decorrelate;
          #if RRFID_TEMPORAL_KNEE
          // The optional temporal knee above de-clamps the stored reservoir weight on every active
          // quality tier. The lowest tier is already covered by rr_ladder_decorrelate, so this OR
          // is redundant under the current gate; it is kept as a defensive no-op (the whole block
          // is compiled out by default) so that narrowing the decorrelation gate can never leave a
          // de-clamped stored weight paired with an unclamped stored luminance.
          rr_ladder_lum_clamp_armed = rr_ladder_lum_clamp_armed || (RR_ENABLED == 1.f && RT_QUALITY == 1.f);
          #endif
          if (rr_ladder_lum_clamp_armed && (!_1024) && ((uint)(_925) >= 4u)) {
            rr_ladder_stored_lum = RRLadder_FireflyClampScalar(rr_ladder_stored_lum, _927, 8.0f);
          }
          // RenoDX: <<< [Patch: SPMISDecorrelation]
          // RenoDX: >>> [Patch: ReservoirAgeMaskFix] [Version: 1.16.00]
          // Description: Fixes the native packed-reservoir counter overflow at the terminal merge write.
          //              _1026 is the selected bits-10 counter before increment; native permits its
          //              reachable 63-to-64 transition through a ten-bit 0xFFC00 mask, which sets bit 16
          //              in the adjacent f16 luminance and wraps the six-bit counter on the next decode.
          //              Capping at 63 and masking with 0xFC00 preserves every 0..63 encoding while
          //              preventing that single spill. The bits-0 counter is already incremented in the
          //              native branch (_1027) and retains its native six-bit clamp.
          _1128 = ((int)((int)(((int)((uint)((uint)min((uint)(63), (uint)((int)(_1026) + (int)(1)))) << 10)) & 64512) | (int)(((int)min((uint)(63), (uint)(((int)((uint)((uint)(_1047)) + (uint)(1)))))) & 63)) | (int)((int)((uint)(f32tof16(rr_ladder_stored_lum)) << 16)));
          // RenoDX: <<< [Patch: ReservoirAgeMaskFix]
          // RenoDX: >>> [Patch: BounceHistoryFix] [Version: 2.06.00]
          // Description: The read above takes the sample count from bits 0-9 (_869: history weight and _1026)
          //              and the sample age from bits 10-15 (_871: the age limit test and _1047), and the
          //              spatial pass reads the count from bits 0-9 too. The write above stores them the other
          //              way round, so the two swap every frame and the count read next frame is 1 whenever a
          //              new ray won. This stores the count in bits 0-9 and the age in bits 10-15, the f16
          //              luminance unchanged. The age is capped at 63; the count at 63 or, with the row's last
          //              choice, at 1023 as the game caps it.
          if (BOUNCE_HISTORY_FIX) {
            const uint bounce_count_cap = BOUNCE_HISTORY_LONG ? 1023u : 63u;
            _1128 = ((int)((int)(((int)((uint)((uint)min((uint)(63), (uint)(((int)((uint)((uint)(_1047)) + (uint)(1)))))) << 10)) & 64512) | (int)(((int)min((uint)(bounce_count_cap), (uint)((int)(_1026) + (int)(1)))) & 1023)) | (int)((int)((uint)(f32tof16(rr_ladder_stored_lum)) << 16)));
          }
          // RenoDX: <<< [Patch: BounceHistoryFix]
        }
      } else {
        __defer_922_1102 = true;
      }
    } else {
      __defer_922_1102 = true;
    }
    if (__defer_922_1102) {
      _1123 = _633;  // [sem: expr_sat]
      _1124 = _625;
      _1125 = _626;
      _1126 = _627;
      _1127 = ((int)((int)(((int)((uint)((uint)((_421 * 511.0f) + 511.5f)) << 10)) & 1047552) | (int)(((int)((uint)((_420 * 511.0f) + 511.5f))) & 1023)) | (int)(((int)((uint)((uint)((_422 * 511.0f) + 511.5f)) << 20)) & 1072693248));
      _1128 = ((int)((int)((uint)(f32tof16(_628)) << 16)) | (int)(1025));
    }
    __3__38__0__1__g_diffuseGIReservoirHitGeometryUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = int4(asint(_1124), asint(_1125), asint(_1126), _1127);
    __3__38__0__1__g_diffuseGIReservoirRadianceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = int2(_1128, asint(_1123));
  }
}
