struct PostProcessAbyssCommon_CDStruct {
  float _fogDepth;
  float _chromaticShiftValue;
  uint _noiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_CustomRenderPassDepth : register(t56, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
  float4 _time : packoffset(c000.x);
  float4 _timeNoScale : packoffset(c001.x);
  uint4 _frameNumber : packoffset(c002.x);
  float4 _screenSizeAndInvSize : packoffset(c003.x);
  float4 _bufferSizeAndInvSize : packoffset(c004.x);
  float4 _hiZUVScaleAndInvScale : packoffset(c005.x);
  float4 _resolutionScale : packoffset(c006.x);
  float4 _temporalReprojectionParams : packoffset(c007.x);
  float4 _viewPos : packoffset(c008.x);
  float4 _viewDir : packoffset(c009.x);
  column_major float4x4 _viewProj : packoffset(c010.x);
  column_major float4x4 _viewProjNoJitter : packoffset(c014.x);
  column_major float4x4 _viewProjRelative : packoffset(c018.x);
  column_major float4x4 _viewProjRelativeNoJitter : packoffset(c022.x);
  column_major float4x4 _invViewProj : packoffset(c026.x);
  column_major float4x4 _invViewProjRelative : packoffset(c030.x);
  column_major float4x4 _invViewProjRelativeNoJitter : packoffset(c034.x);
  column_major float4x4 _viewProjRelativeOrtho : packoffset(c038.x);
  float4 _sunDirection : packoffset(c042.x);
  float4 _moonDirection : packoffset(c043.x);
  float4 _moonRight : packoffset(c044.x);
  float4 _moonUp : packoffset(c045.x);
  float4 _ssaoRandomDirection[16] : packoffset(c046.x);
  column_major float4x4 _view : packoffset(c062.x);
  column_major float4x4 _viewRelative : packoffset(c066.x);
  column_major float4x4 _viewRelativePrev : packoffset(c070.x);
  column_major float4x4 _proj : packoffset(c074.x);
  column_major float4x4 _projNoJitter : packoffset(c078.x);
  float4 _viewPosPrev : packoffset(c082.x);
  column_major float4x4 _viewProjNoJitterPrev : packoffset(c083.x);
  column_major float4x4 _viewProjRelativePrev : packoffset(c087.x);
  column_major float4x4 _viewProjRelativeNoJitterPrev : packoffset(c091.x);
  column_major float4x4 _invViewProjPrev : packoffset(c095.x);
  column_major float4x4 _invViewProjRelativePrev : packoffset(c099.x);
  column_major float4x4 _projToPrevProj : packoffset(c103.x);
  column_major float4x4 _projToPrevProjNoTranslation : packoffset(c107.x);
  column_major float4x4 _viewProjectionTexScale : packoffset(c111.x);
  float4 _temporalAAJitter : packoffset(c115.x);
  float4 _temporalAAJitterParams : packoffset(c116.x);
  float4 _frustumPlanes[6] : packoffset(c117.x);
  float4 _frustumPlanesPrev[6] : packoffset(c123.x);
  float4 _frustumCornerDirs[4] : packoffset(c129.x);
  float4 _screenPercentage : packoffset(c133.x);
  float4 _nearFarProj : packoffset(c134.x);
  float4 _renderingOriginPos : packoffset(c135.x);
  float4 _renderingOriginPosPrev : packoffset(c136.x);
  float4 _lodMaskRenderRate : packoffset(c137.x);
  float4 _terrainNormalParams : packoffset(c138.x);
  int4 _hiZMapInfo : packoffset(c139.x);
  int4 _hiZMapInfoCurrent : packoffset(c140.x);
  float4 _treeParams : packoffset(c141.x);
  uint4 _clusterSize : packoffset(c142.x);
  uint4 _globalLightParams : packoffset(c143.x);
  float4 _bevelParams : packoffset(c144.x);
  float4 _variableRateShadingParams : packoffset(c145.x);
  float4 _cavityParams : packoffset(c146.x);
  float4 _customRenderPassSizeInvSize : packoffset(c147.x);
  uint4 _impostorParams : packoffset(c148.x);
  float4 _clusterDecalSizeAndInvSize : packoffset(c149.x);
  uint4 _globalWindParams : packoffset(c150.x);
  float4 _windFluidVolumeParams : packoffset(c151.x);
  float4 _windFluidTextureParams : packoffset(c152.x);
  float4 _raytracingAccelerationStructureOrigin : packoffset(c153.x);
  float4 _debugBaseColor : packoffset(c154.x);
  float4 _debugNormal : packoffset(c155.x);
  float4 _debugMaterial : packoffset(c156.x);
  float4 _debugMultiplier : packoffset(c157.x);
  uint2 _debugBaseColor16 : packoffset(c158.x);
  uint2 _debugNormal16 : packoffset(c158.z);
  uint2 _debugMaterial16 : packoffset(c159.x);
  uint2 _debugMultiplier16 : packoffset(c159.z);
  float4 _debugCursorWorldPos : packoffset(c160.x);
  uint4 _debugRenderToggle01 : packoffset(c161.x);
  uint4 _debugTreeShapeVariation : packoffset(c162.x);
  float4 _positionBasedDynamicsParameter : packoffset(c163.x);
  float _effectiveMetallicForVelvet : packoffset(c164.x);
  float _debugCharacterSnowRate : packoffset(c164.y);
  uint _systemRandomSeed : packoffset(c164.z);
  uint _skinnedMeshDebugFlag : packoffset(c164.w);
  float4 _viewPosShifted : packoffset(c165.x);
  float4 _viewPosShiftedPrev : packoffset(c166.x);
  float4 _viewTileRelativePos : packoffset(c167.x);
  float4 _viewTileRelativePosPrev : packoffset(c168.x);
  int2 _viewTileIndex : packoffset(c169.x);
  int2 _viewTileIndexPrev : packoffset(c169.z);
  float4 _worldVolume : packoffset(c170.x);
  float3 _diffViewPosAccurate : packoffset(c171.x);
  uint _isPhotosensitiveMode_isAllolwBlood : packoffset(c171.w);
  float _earthRadius : packoffset(c172.x);
  float _scaleInTransition : packoffset(c172.y);
  uint _sceneVisibilityLayerMask : packoffset(c172.z);
  float _sceneConstantDummy : packoffset(c172.w);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _postProcessParams : packoffset(c000.x);
  float4 _postProcessParams1 : packoffset(c001.x);
  float4 _toneMapParams0 : packoffset(c002.x);
  float4 _toneMapParams1 : packoffset(c003.x);
  float4 _colorGradingParams : packoffset(c004.x);
  float4 _colorCorrectionParams : packoffset(c005.x);
  float4 _localToneMappingParams : packoffset(c006.x);
  float4 _etcParams : packoffset(c007.x);
  float4 _userImageAdjust : packoffset(c008.x);
  float4 _slopeParams : packoffset(c009.x);
  float4 _offsetParams : packoffset(c010.x);
  float4 _powerParams : packoffset(c011.x);
  int _nightToneParm : packoffset(c012.x);
  int3 _padding : packoffset(c012.y);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct BindlessParameters_PostProcessAbyssCommon_CD {
  PostProcessAbyssCommon_CDStruct BindlessParameters_PostProcessAbyssCommon_CD;
};

typedef BindlessParameters_PostProcessAbyssCommon_CD BindlessParameters_PostProcessAbyssCommon_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAbyssCommon_CD_t> BindlessParameters_PostProcessAbyssCommon_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _19;
  float _21;
  float _22;
  float _23;
  float _26;
  float _28;
  float _30;
  float _31;
  float _32;
  float _33;
  float _35;
  float _36;
  float _37;
  float _38;
  float _40;
  float _41;
  float _42;
  float _43;
  float _45;
  float _46;
  float _47;
  float _48;
  float _64;
  float _68;
  float _69;
  float _70;
  float _72;
  float _73;
  float _74;
  float _75;
  int _76;
  int _83;
  int _84;
  float4 _91;
  float _95;
  int _98;
  int _105;
  int _106;
  float4 _113;
  float _117;
  int _122;
  int _129;
  int _130;
  float4 _137;
  float _140;
  float _141;
  float _143;
  int _146;
  int _153;
  int _154;
  float4 _161;
  float _165;
  int _170;
  int _177;
  int _178;
  float4 _185;
  float _191;
  float _193;
  float _198;
  float _199;
  float _204;
  float _205;
  float _207;
  float _209;
  int _214;
  int _221;
  int _222;
  float4 _229;
  float _236;
  float4 _246;
  float _251;
  float _252;
  float _259;
  float _260;
  float _262;
  float _263;
  float4 _269;
  float _272;
  float _273;
  float _274;
  float _276;
  float _277;
  float _278;
  float _280;
  float _281;
  float _282;
  float _284;
  float _285;
  float _286;
  float _298;
  float _313;
  float _317;
  float _320;
  float _330;
  float _331;
  float _332;
  float _333;
  float _334;
  int _335;
  float _390;
  float _595;
  float _596;
  float _597;
  float _690;
  float _691;
  float _692;
  float _746;
  float _747;
  float _748;
  float _764;
  float _765;
  float _766;
  float _796;
  float _797;
  float _798;
  float _812;
  float _813;
  float _814;
  float _336;
  float4 _345;
  float _352;
  float _353;
  float _354;
  int _357;
  float _367;
  float _374;
  float _375;
  float _376;
  uint _377;
  float _379;
  float _392;
  bool _393;
  float _396;
  float _398;
  float _399;
  float _422;
  float _423;
  float _424;
  float _426;
  float _427;
  float _428;
  float _430;
  float _431;
  float _432;
  float _448;
  float _449;
  float _450;
  float _451;
  float _452;
  float _459;
  float _460;
  float _461;
  float _480;
  float _481;
  float _482;
  float _483;
  float _484;
  float _485;
  float _486;
  float _487;
  float _488;
  float _534;
  float _535;
  float _536;
  float _537;
  float _538;
  float _539;
  float _540;
  float _542;
  int _544;
  float _548;
  float _557;
  float _558;
  float _559;
  float _560;
  float _566;
  float _569;
  float _576;
  float _577;
  float _578;
  float _607;
  float _632;
  float _633;
  float _634;
  float _653;
  float _654;
  float _655;
  float _656;
  float _659;
  float _661;
  float _665;
  float _666;
  float _667;
  float _668;
  float _670;
  float _673;
  float _693;
  float _694;
  float _698;
  float _702;
  float _703;
  float _704;
  float _705;
  float _707;
  float _708;
  float _709;
  float _711;
  float _712;
  float _713;
  float _715;
  float _716;
  float _717;
  float _730;
  float _735;
  float _754;
  float _755;
  float _759;
  float _767;
  float _802;
  float _803;
  float _807;
  int __loop_jump_target = -1;
  _19 = _materialIndex;
  _21 = (TEXCOORD.x * 2.0f) + -1.0f;
  _22 = TEXCOORD.y * 2.0f;
  _23 = 1.0f - _22;
  _26 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _28 = max(1e-07f, _26.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _30 = _invViewProjRelative[0].x;
  _31 = _invViewProjRelative[1].x;
  _32 = _invViewProjRelative[2].x;
  _33 = _invViewProjRelative[3].x;
  _35 = _invViewProjRelative[0].y;
  _36 = _invViewProjRelative[1].y;
  _37 = _invViewProjRelative[2].y;
  _38 = _invViewProjRelative[3].y;
  _40 = _invViewProjRelative[0].z;
  _41 = _invViewProjRelative[1].z;
  _42 = _invViewProjRelative[2].z;
  _43 = _invViewProjRelative[3].z;
  _45 = _invViewProjRelative[0].w;
  _46 = _invViewProjRelative[1].w;
  _47 = _invViewProjRelative[2].w;
  _48 = _invViewProjRelative[3].w;
  _64 = mad(_43, _28, mad(_38, _23, (_33 * _21))) + _48;
  _68 = -0.0f - ((mad(_40, _28, mad(_35, _23, (_30 * _21))) + _45) / _64);
  _69 = -0.0f - ((mad(_41, _28, mad(_36, _23, (_31 * _21))) + _46) / _64);
  _70 = -0.0f - ((mad(_42, _28, mad(_37, _23, (_32 * _21))) + _47) / _64);
  _72 = rsqrt(dot(float3(_68, _69, _70), float3(_68, _69, _70)));  // [sem: invLength]
  _73 = _72 * _68;
  _74 = _72 * _69;
  _75 = _72 * _70;
  _76 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _83 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_76 < (uint)170000), _76, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _84 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _91 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_84 < (uint)65000), _84, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_75, _73));
  _95 = _time.x;
  _98 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _105 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _106 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _113 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_106 < (uint)65000), _106, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_75, ((_95 * 0.05f) + _74)));
  _117 = _time.x;
  _122 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _129 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_122 < (uint)170000), _122, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _130 = WaveReadLaneFirst(_129);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _137 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_130 < (uint)65000), _130, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_75 * 2.0f), ((_74 - (_117 * 0.1f)) * 2.0f)));
  _140 = _137.x + _113.x;
  _141 = _137.y + _113.y;
  _143 = _time.x;
  _146 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _153 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_146 < (uint)170000), _146, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _154 = WaveReadLaneFirst(_153);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _161 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_154 < (uint)65000), _154, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_143 * 0.13f) + _74), _73));
  _165 = _time.x;
  _170 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _177 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_170 < (uint)170000), _170, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _178 = WaveReadLaneFirst(_177);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _185 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_178 < (uint)65000), _178, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_165 * 0.1f) + _74) * 2.0f), (_73 * 2.0f)));
  _191 = abs(dot(float3(_73, _74, _75), float3(0.0f, 1.0f, 0.0f)));
  _193 = abs(dot(float3(_73, _74, _75), float3(0.0f, 0.0f, 1.0f)));
  _198 = (_191 * (_91.x - _140)) + _140;
  _199 = (_191 * (_91.y - _141)) + _141;
  _204 = (((_185.x + _161.x) - _198) * _193) + _198;
  _205 = (((_185.y + _161.y) - _199) * _193) + _199;
  _207 = saturate(_26.x * 35.0f);  // [sem: expr_sat]
  _209 = _time.x;
  _214 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _221 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_214 < (uint)170000), _214, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _222 = WaveReadLaneFirst(_221);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _229 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_222 < (uint)65000), _222, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x - (_209 * 0.01f)), ((_209 * 0.1f) + TEXCOORD.y)));
  _236 = ((_229.x - _204) * _207) + _204;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _246 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD.x + -0.001992157f) + (_236 * 0.004f)), ((TEXCOORD.y + -0.001992157f) + ((lerp(_205, _229.y, _207)) * 0.004f))));
  _251 = _bufferSizeAndInvSize.x;
  _252 = _bufferSizeAndInvSize.y;
  _259 = (float)((int)((int)((_251 + -1.0f) * saturate(TEXCOORD.x))));
  _260 = (float)((int)((int)((_252 + -1.0f) * saturate(TEXCOORD.y))));
  _262 = _customRenderPassSizeInvSize.x;
  _263 = _customRenderPassSizeInvSize.y;
  _269 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_259 * _262)), ((int)(_260 * _263)), 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
  _272 = _projToPrevProj[0].x;
  _273 = _projToPrevProj[1].x;
  _274 = _projToPrevProj[3].x;
  _276 = _projToPrevProj[0].y;
  _277 = _projToPrevProj[1].y;
  _278 = _projToPrevProj[3].y;
  _280 = _projToPrevProj[0].z;
  _281 = _projToPrevProj[1].z;
  _282 = _projToPrevProj[3].z;
  _284 = _projToPrevProj[0].w;
  _285 = _projToPrevProj[1].w;
  _286 = _projToPrevProj[3].w;
  _298 = mad(_282, _269.x, mad(_278, _23, (_274 * _21))) + _286;
  _313 = _236 + -0.4f;
  _317 = min(max(((_313 * 6.666667f) + -1.0f), -1.0f), 1.0f);
  _320 = (_313 * 0.020000001f) + -0.003f;
  _330 = _320;
  _331 = _320;
  _332 = 0.0f;
  _333 = 0.0f;
  _334 = 0.0f;
  _335 = 1;
  while(true) {
    _336 = (float)((int)(_335));
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _345 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - ((_330 * (((((((mad(_280, _269.x, mad(_276, _23, (_272 * _21))) + _284) / _298) - _21) * 2.5f) + -0.5f) + frac(frac(dot(float2(_259, _260), float2(0.06711056f, 0.00583715f))) * 52.982918f)) - (_317 * 8.742278e-08f))) * _336)), (TEXCOORD.y - ((_331 * (((((((mad(_281, _269.x, mad(_277, _23, (_273 * _21))) + _285) / _298) - _23) * 2.5f) + -0.5f) + frac(frac(dot(float2((_259 + 32.665f), (_260 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f)) - _317)) * _336))));
    _352 = (_345.x * 0.125f) + _332;
    _353 = (_345.y * 0.125f) + _333;
    _354 = (_345.z * 0.125f) + _334;
    _357 = (int)(_335) + (int)(1);
    if (!(_357 == 8)) {
      _330 = (_330 * 0.9f);
      _331 = (_331 * 0.9f);
      _332 = _352;
      _333 = _353;
      _334 = _354;
      _335 = _357;
      continue;
    }
    break;
    break;
  }
  _367 = dot(float3(_246.x, _246.y, _246.z), float3(0.2126f, 0.7152f, 0.0722f)) * 0.3f;
  _374 = ((_367 - _352) * 0.2f) + _352;
  _375 = ((_367 - _353) * 0.2f) + _353;
  _376 = ((_367 - _354) * 0.2f) + _354;
  _377 = (uint)(SV_Position.y);
  _379 = _etcParams.y;
  if (_379 == 1.0f) {
    _390 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _377, 0)))).x) & 127)))) + 0.5f);
  } else {
    _390 = 0.0f;
  }
  _392 = _localToneMappingParams.w;
  _393 = (_392 > 0.0f);
  if (_393) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_374, _375, _376));
    _653 = _rndx_tonemapped_color.x;
    _654 = _rndx_tonemapped_color.y;
    _655 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _656 = _etcParams.z;
    if (_656 == 0.0f) {
      _659 = _etcParams.w;
      _661 = 1.0f - abs(_659);
      _665 = saturate(_659);  // [sem: _659_sat]
      _666 = (_661 * _653) + _665;
      _667 = (_661 * _654) + _665;
      _668 = (_661 * _655) + _665;
      _670 = _colorGradingParams.w;
      if (_670 > 0.0f) {
        _673 = saturate(_670);  // [sem: _670_sat]
        _690 = (((max(0.0f, (1.0f - _666)) - _666) * _673) + _666);
        _691 = (((max(0.0f, (1.0f - _667)) - _667) * _673) + _667);
        _692 = (((max(0.0f, (1.0f - _668)) - _668) * _673) + _668);
      } else {
        _690 = _666;
        _691 = _667;
        _692 = _668;
      }
      _693 = _userImageAdjust.x;
      _694 = _userImageAdjust.y;
      _698 = _694 + 1.0f;
      _702 = _693 + 0.5f;
      _703 = ((_690 + -0.5f) * _698) + _702;
      _704 = ((_691 + -0.5f) * _698) + _702;
      _705 = ((_692 + -0.5f) * _698) + _702;
      _707 = _colorBlind0.x;
      _708 = _colorBlind0.y;
      _709 = _colorBlind0.z;
      _711 = _colorBlind1.x;
      _712 = _colorBlind1.y;
      _713 = _colorBlind1.z;
      _715 = _colorBlind2.x;
      _716 = _colorBlind2.y;
      _717 = _colorBlind2.z;
      _730 = _userImageAdjust.w;
      _735 = 2.2f / ((min(max(_730, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _746 = exp2(log2(saturate(mad(_709, _705, mad(_708, _704, (_707 * _703))))) * _735);
      _747 = exp2(log2(saturate(mad(_713, _705, mad(_712, _704, (_711 * _703))))) * _735);
      _748 = exp2(log2(saturate(mad(_717, _705, mad(_716, _704, (_715 * _703))))) * _735);
    } else {
      _746 = _653;
      _747 = _654;
      _748 = _655;
    }
  } else {
    _746 = _374;
    _747 = _375;
    _748 = _376;
  }
  if (_379 > 1.0f) {
    _754 = abs(_21);
    _755 = abs(_22 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_379 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _759 = saturate(1.0f - (dot(float2(_754, _755), float2(_754, _755)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _764 = (_759 * _746);
    _765 = (_759 * _747);
    _766 = (_759 * _748);
  } else {
    _764 = _746;
    _765 = _747;
    _766 = _748;
  }
  _767 = _etcParams.z;
  if (and(_393, (_767 > 0.0f))) {
    _796 = select((_764 <= 0.0031308f), (_764 * 12.92f), (((pow(_764, 0.41666666f)) * 1.055f) + -0.055f));
    _797 = select((_765 <= 0.0031308f), (_765 * 12.92f), (((pow(_765, 0.41666666f)) * 1.055f) + -0.055f));
    _798 = select((_766 <= 0.0031308f), (_766 * 12.92f), (((pow(_766, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _796 = _764;
    _797 = _765;
    _798 = _766;
  }
  if (!(!(_379 >= 1.0f))) {
    _802 = _viewDir.w;
    _803 = (float)((uint)((uint)(_377)));
    if (!(_803 < _802)) {
      _807 = _screenSizeAndInvSize.y;
      if (!(_803 >= (_807 - _802))) {
        _812 = _796;
        _813 = _797;
        _814 = _798;
      } else {
        _812 = 0.0f;
        _813 = 0.0f;
        _814 = 0.0f;
      }
    } else {
      _812 = 0.0f;
      _813 = 0.0f;
      _814 = 0.0f;
    }
  } else {
    _812 = _796;
    _813 = _797;
    _814 = _798;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_812, _813, _814), _sunDirection.y, _moonDirection.y);
    _812 = _rndx_final_color.x;
    _813 = _rndx_final_color.y;
    _814 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _812;
  SV_Target.y = _813;
  SV_Target.z = _814;
  SV_Target.w = _390;
  return SV_Target;
}
