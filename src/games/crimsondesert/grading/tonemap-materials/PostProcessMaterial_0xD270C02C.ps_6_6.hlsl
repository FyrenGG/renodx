struct PostProcessDamageTestStruct {
  uint _bloodTexture;
  float _bloodRatio;
  uint _dirtTexture;
  uint _dirtMaskTexture;
  float _dirtRatio1;
  float _dirtRatio2;
  float _dirtRatio3;
  uint _waterNormalTexture;
  uint _waterMaskTexture;
  float _waterRatio1;
  float _waterRatio2;
  float _waterRatio3;
  float _isDead;
  float3 _mulColor;
  float _vignettFalloff;
  float _maxPower;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct BindlessParameters_PostProcessDamageTest {
  PostProcessDamageTestStruct BindlessParameters_PostProcessDamageTest;
};

typedef BindlessParameters_PostProcessDamageTest BindlessParameters_PostProcessDamageTest_t;
ConstantBuffer<BindlessParameters_PostProcessDamageTest_t> BindlessParameters_PostProcessDamageTest[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _22;
  int _24;
  int _25;
  int _32;
  int _33;
  int _34;
  int _41;
  int _42;
  float _44;
  float _45;
  float _47;
  float _49;
  float _51;
  float _52;
  float _53;
  float _54;
  float _55;
  float _56;
  float _57;
  float _58;
  float _59;
  float _60;
  int _61;
  float _68;
  float _69;
  bool _70;
  float _78;
  float _116;
  float _117;
  float _327;
  float _532;
  float _533;
  float _534;
  float _627;
  float _628;
  float _629;
  float _683;
  float _684;
  float _685;
  float _704;
  float _705;
  float _706;
  float _736;
  float _737;
  float _738;
  float _752;
  float _753;
  float _754;
  float _80;
  float _82;
  float _90;
  float _98;
  float _101;
  float _110;
  float _119;
  float4 _124;
  int _128;
  float _135;
  float _136;
  float _137;
  int _147;
  int _154;
  int _155;
  float4 _162;
  int _167;
  int _174;
  int _175;
  float4 _182;
  int _187;
  int _194;
  int _195;
  float4 _202;
  float _207;
  float _208;
  float _209;
  float _211;
  float _212;
  float _213;
  float _216;
  int _223;
  float _230;
  float _231;
  float _234;
  float _235;
  float _236;
  float _237;
  int _238;
  float _245;
  float _246;
  int _247;
  float _254;
  float _255;
  int _256;
  float _263;
  float _264;
  float _266;
  float _273;
  float _274;
  float _275;
  int _276;
  float _283;
  float _284;
  float _285;
  int _298;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _310;
  float _311;
  float _312;
  float _313;
  uint _314;
  float _316;
  float _329;
  bool _330;
  float _333;
  float _335;
  float _336;
  float _359;
  float _360;
  float _361;
  float _363;
  float _364;
  float _365;
  float _367;
  float _368;
  float _369;
  float _385;
  float _386;
  float _387;
  float _388;
  float _389;
  float _396;
  float _397;
  float _398;
  float _417;
  float _418;
  float _419;
  float _420;
  float _421;
  float _422;
  float _423;
  float _424;
  float _425;
  float _471;
  float _472;
  float _473;
  float _474;
  float _475;
  float _476;
  float _477;
  float _479;
  int _481;
  float _485;
  float _494;
  float _495;
  float _496;
  float _497;
  float _503;
  float _506;
  float _513;
  float _514;
  float _515;
  float _544;
  float _569;
  float _570;
  float _571;
  float _590;
  float _591;
  float _592;
  float _593;
  float _596;
  float _598;
  float _602;
  float _603;
  float _604;
  float _605;
  float _607;
  float _610;
  float _630;
  float _631;
  float _635;
  float _639;
  float _640;
  float _641;
  float _642;
  float _644;
  float _645;
  float _646;
  float _648;
  float _649;
  float _650;
  float _652;
  float _653;
  float _654;
  float _667;
  float _672;
  float _694;
  float _695;
  float _699;
  float _707;
  float _742;
  float _743;
  float _747;
  _22 = _postProcessParams.x;
  _24 = _materialIndex;
  _25 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _32 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_25 < (uint)170000), _25, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._waterNormalTexture;
  _33 = WaveReadLaneFirst(_32);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _34 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _41 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_34 < (uint)170000), _34, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._waterMaskTexture;
  _42 = WaveReadLaneFirst(_41);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _44 = _srcTargetSizeAndInv.x;
  _45 = _srcTargetSizeAndInv.y;
  _47 = _destTargetSizAndInv.x;
  _49 = _destTargetSizAndInv.y;
  _51 = _49 * (1.0f - TEXCOORD.y);
  _52 = (_47 * TEXCOORD.x) / _44;
  _53 = _51 / _45;
  _54 = _51 / _44;
  _55 = _44 / _45;
  _56 = 0.5f / _55;
  _57 = _52 + -0.5f;
  _58 = _54 - _56;
  _59 = dot(float2(_57, _58), float2(_57, _58));
  _60 = sqrt(_59);
  _61 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _68 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_61 < (uint)170000), _61, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._maxPower;
  _69 = WaveReadLaneFirst(_68);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _70 = (_69 > 0.0f);
  if (_70) {
    _78 = sqrt(dot(float2(0.5f, _56), float2(0.5f, _56)));
  } else {
    if (!(_55 < 1.0f)) {
      _78 = _56;
    } else {
      _78 = 0.5f;
    }
  }
  if (_70) {
    _80 = rsqrt(_59);  // [sem: rsqrt_val]
    _82 = tan(_69 * _60);
    _90 = tan(_78 * _69);
    _116 = (((((_78 * _57) * _80) * _82) / _90) + 0.5f);
    _117 = (((((_78 * _58) * _80) * _82) / _90) + _56);
  } else {
    if (_69 < 0.0f) {
      _98 = rsqrt(_59);  // [sem: rsqrt_val]
      _101 = atan((_69 * _60) * -10.0f);
      _110 = atan((_69 * -10.0f) * _78);
      _116 = (((((_78 * _57) * _98) * _101) / _110) + 0.5f);
      _117 = (((((_78 * _58) * _98) * _101) / _110) + _56);
    } else {
      _116 = _52;
      _117 = _54;
    }
  }
  _119 = 1.0f - (_117 * _55);
  _124 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(abs(_116), abs(_119)));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _128 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _135 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_128 < (uint)170000), _128, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._isDead;
  _136 = WaveReadLaneFirst(_135);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _137 = dot(float3(_124.x, _124.y, _124.z), float3(0.2627f, 0.678f, 0.0593f));
  _147 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _154 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_147 < (uint)170000), _147, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._bloodTexture;
  _155 = WaveReadLaneFirst(_154);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _162 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_155 < (uint)65000), _155, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_116, _119));
  _167 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _174 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_167 < (uint)170000), _167, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._dirtTexture;
  _175 = WaveReadLaneFirst(_174);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _182 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_175 < (uint)65000), _175, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_116, _119));
  _187 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _194 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_187 < (uint)170000), _187, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._dirtMaskTexture;
  _195 = WaveReadLaneFirst(_194);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _202 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_195 < (uint)65000), _195, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_116, _119));
  _207 = _sunDirection.x;
  _208 = _sunDirection.y;
  _209 = _sunDirection.z;
  _211 = _viewDir.x;
  _212 = _viewDir.y;
  _213 = _viewDir.z;
  _216 = (dot(float3(_211, _212, _213), float3(_207, _208, _209)) * 25.0f) + 25.0f;
  _223 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _230 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_223 < (uint)170000), _223, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._vignettFalloff;
  _231 = WaveReadLaneFirst(_230);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _234 = exp2(log2((((_52 * 15.0f) * (1.0f - _52)) * _53) * (1.0f - _53)) * _231);
  _235 = _234 * (lerp(_124.x, _137, _136));
  _236 = _234 * (lerp(_124.y, _137, _136));
  _237 = _234 * (lerp(_124.z, _137, _136));
  _238 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _245 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_238 < (uint)170000), _238, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._dirtRatio1;
  _246 = WaveReadLaneFirst(_245);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _247 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _254 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_247 < (uint)170000), _247, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._dirtRatio2;
  _255 = WaveReadLaneFirst(_254);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _256 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _263 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_256 < (uint)170000), _256, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._dirtRatio3;
  _264 = WaveReadLaneFirst(_263);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _266 = dot(float3(_202.x, _202.y, _202.z), float3(_246, _255, _264)) * _182.w;
  _273 = (_266 * (_182.x - _235)) + _235;
  _274 = (_266 * (_182.y - _236)) + _236;
  _275 = (_266 * (_182.z - _237)) + _237;
  _276 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _283 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_276 < (uint)170000), _276, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._bloodRatio;
  _284 = WaveReadLaneFirst(_283);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _285 = _284 * _162.w;
  _298 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _305 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_298 < (uint)170000), _298, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._mulColor.x;
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _306 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_298 < (uint)170000), _298, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._mulColor.y;
  // [sem: bindlessParameters_PostProcessDamageTest_load]
  _307 = BindlessParameters_PostProcessDamageTest[((int)((uint)((uint)(select(((uint)_298 < (uint)170000), _298, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamageTest._mulColor.z;
  _308 = WaveReadLaneFirst(_305);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _309 = WaveReadLaneFirst(_306);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _310 = WaveReadLaneFirst(_307);  // [sem: bindlessParameters_PostProcessDamageTest_load_derived]
  _311 = _308 * ((_285 * ((_216 * _162.x) - _273)) + _273);
  _312 = _309 * ((_285 * ((_216 * _162.y) - _274)) + _274);
  _313 = _310 * ((_285 * ((_216 * _162.z) - _275)) + _275);
  _314 = (uint)(SV_Position.y);
  _316 = _etcParams.y;
  if (_316 == 1.0f) {
    _327 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _314, 0)))).x) & 127)))) + 0.5f);
  } else {
    _327 = _22;
  }
  _329 = _localToneMappingParams.w;
  _330 = (_329 > 0.0f);
  if (_330) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_311, _312, _313));
    _590 = _rndx_tonemapped_color.x;
    _591 = _rndx_tonemapped_color.y;
    _592 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _593 = _etcParams.z;
    if (_593 == 0.0f) {
      _596 = _etcParams.w;
      _598 = 1.0f - abs(_596);
      _602 = saturate(_596);  // [sem: _596_sat]
      _603 = (_598 * _590) + _602;
      _604 = (_598 * _591) + _602;
      _605 = (_598 * _592) + _602;
      _607 = _colorGradingParams.w;
      if (_607 > 0.0f) {
        _610 = saturate(_607);  // [sem: _607_sat]
        _627 = (((max(0.0f, (1.0f - _603)) - _603) * _610) + _603);
        _628 = (((max(0.0f, (1.0f - _604)) - _604) * _610) + _604);
        _629 = (((max(0.0f, (1.0f - _605)) - _605) * _610) + _605);
      } else {
        _627 = _603;
        _628 = _604;
        _629 = _605;
      }
      _630 = _userImageAdjust.x;
      _631 = _userImageAdjust.y;
      _635 = _631 + 1.0f;
      _639 = _630 + 0.5f;
      _640 = ((_627 + -0.5f) * _635) + _639;
      _641 = ((_628 + -0.5f) * _635) + _639;
      _642 = ((_629 + -0.5f) * _635) + _639;
      _644 = _colorBlind0.x;
      _645 = _colorBlind0.y;
      _646 = _colorBlind0.z;
      _648 = _colorBlind1.x;
      _649 = _colorBlind1.y;
      _650 = _colorBlind1.z;
      _652 = _colorBlind2.x;
      _653 = _colorBlind2.y;
      _654 = _colorBlind2.z;
      _667 = _userImageAdjust.w;
      _672 = 2.2f / ((min(max(_667, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _683 = exp2(log2(saturate(mad(_646, _642, mad(_645, _641, (_644 * _640))))) * _672);
      _684 = exp2(log2(saturate(mad(_650, _642, mad(_649, _641, (_648 * _640))))) * _672);
      _685 = exp2(log2(saturate(mad(_654, _642, mad(_653, _641, (_652 * _640))))) * _672);
    } else {
      _683 = _590;
      _684 = _591;
      _685 = _592;
    }
  } else {
    _683 = _311;
    _684 = _312;
    _685 = _313;
  }
  if (_316 > 1.0f) {
    _694 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _695 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_316 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _699 = saturate(1.0f - (dot(float2(_694, _695), float2(_694, _695)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _704 = (_699 * _683);
    _705 = (_699 * _684);
    _706 = (_699 * _685);
  } else {
    _704 = _683;
    _705 = _684;
    _706 = _685;
  }
  _707 = _etcParams.z;
  if (and(_330, (_707 > 0.0f))) {
    _736 = select((_704 <= 0.0031308f), (_704 * 12.92f), (((pow(_704, 0.41666666f)) * 1.055f) + -0.055f));
    _737 = select((_705 <= 0.0031308f), (_705 * 12.92f), (((pow(_705, 0.41666666f)) * 1.055f) + -0.055f));
    _738 = select((_706 <= 0.0031308f), (_706 * 12.92f), (((pow(_706, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _736 = _704;
    _737 = _705;
    _738 = _706;
  }
  if (!(!(_316 >= 1.0f))) {
    _742 = _viewDir.w;
    _743 = (float)((uint)((uint)(_314)));
    if (!(_743 < _742)) {
      _747 = _screenSizeAndInvSize.y;
      if (!(_743 >= (_747 - _742))) {
        _752 = _736;
        _753 = _737;
        _754 = _738;
      } else {
        _752 = 0.0f;
        _753 = 0.0f;
        _754 = 0.0f;
      }
    } else {
      _752 = 0.0f;
      _753 = 0.0f;
      _754 = 0.0f;
    }
  } else {
    _752 = _736;
    _753 = _737;
    _754 = _738;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_752, _753, _754), _sunDirection.y, _moonDirection.y);
    _752 = _rndx_final_color.x;
    _753 = _rndx_final_color.y;
    _754 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _752;
  SV_Target.y = _753;
  SV_Target.z = _754;
  SV_Target.w = _327;
  return SV_Target;
}
