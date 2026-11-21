struct PostProcessTransition_CDStruct {
  uint _chapterNoiseTex;
  uint _chapterCardTex;
  uint _lensDirtTex;
  float _chapterTransition;
  uint _sceneTintColor;
  uint _chapterCardColor;
  uint _chapterBackgroundColor;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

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

struct BindlessParameters_PostProcessTransition_CD {
  PostProcessTransition_CDStruct BindlessParameters_PostProcessTransition_CD;
};

typedef BindlessParameters_PostProcessTransition_CD BindlessParameters_PostProcessTransition_CD_t;
ConstantBuffer<BindlessParameters_PostProcessTransition_CD_t> BindlessParameters_PostProcessTransition_CD[] : register(b0, space100);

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
  int _21;
  float _23;
  float _24;
  float _25;
  float4 _28;
  int _32;
  float _39;
  float _40;
  bool _41;
  float _42;
  float _44;
  float _143;
  float _216;
  float _289;
  float _536;
  float _619;
  float _858;
  float _859;
  float _860;
  float _925;
  float _926;
  float _927;
  float _941;
  float _1146;
  float _1147;
  float _1148;
  float _1241;
  float _1242;
  float _1243;
  float _1297;
  float _1298;
  float _1299;
  float _1318;
  float _1319;
  float _1320;
  float _1350;
  float _1351;
  float _1352;
  float _1366;
  float _1367;
  float _1368;
  float _47;
  int _55;
  int _62;
  int _63;
  float4 _70;
  float _74;
  float _76;
  float _78;
  float _79;
  float _81;
  float _85;
  float _86;
  float _88;
  float _89;
  float _90;
  float _91;
  float _92;
  float _102;
  float _103;
  float _104;
  float _114;
  float _115;
  float _118;
  float _130;
  float _131;
  float _152;
  float _153;
  float _154;
  float _156;
  float _158;
  float _162;
  float _163;
  float _164;
  float _165;
  float _175;
  float _176;
  float _177;
  float _187;
  float _188;
  float _191;
  float _203;
  float _204;
  float _225;
  float _226;
  float _227;
  float _229;
  float _231;
  float _235;
  float _236;
  float _237;
  float _238;
  float _248;
  float _249;
  float _250;
  float _260;
  float _261;
  float _264;
  float _276;
  float _277;
  float _298;
  float _299;
  float _300;
  int _301;
  int _308;
  int _309;
  float _312;
  float _315;
  float _317;
  float _342;
  float _343;
  float _344;
  int _345;
  int _352;
  int _353;
  float _356;
  float _359;
  float _361;
  float _386;
  float _387;
  float _388;
  int _389;
  int _396;
  int _397;
  float _400;
  float _403;
  float _405;
  float _430;
  float _431;
  float _432;
  float4 _437;
  float _454;
  float _463;
  float _471;
  float _473;
  float _474;
  float _475;
  float _485;
  float _486;
  float _487;
  float _496;
  float _497;
  float _501;
  float _504;
  bool _506;
  float _509;
  float _523;
  float _524;
  float _545;
  float _546;
  float _549;
  float _553;
  float _554;
  float _555;
  float _557;
  float _558;
  float _568;
  float _569;
  float _570;
  float _579;
  float _580;
  float _584;
  float _587;
  bool _589;
  float _592;
  float _606;
  float _607;
  float _628;
  float _629;
  float _632;
  float _640;
  float _647;
  float _648;
  float _649;
  float _650;
  float _653;
  float _655;
  float _657;
  float _664;
  float _668;
  float _669;
  float _670;
  float _673;
  float _676;
  float _680;
  float _681;
  float _683;
  float _684;
  float _693;
  float _694;
  float _697;
  float _703;
  float _704;
  float _706;
  float _707;
  float _709;
  float _712;
  int _715;
  int _722;
  int _723;
  float4 _730;
  int _732;
  int _739;
  int _740;
  float _749;
  float _750;
  float _756;
  float _761;
  float _775;
  float _777;
  float _784;
  float _785;
  float _786;
  float _787;
  float _797;
  float _799;
  int _803;
  int _810;
  int _811;
  float4 _818;
  float _831;
  float _838;
  float _852;
  float _853;
  float _876;
  float _877;
  float _878;
  float _879;
  float _892;
  float _893;
  float _894;
  float _895;
  float _899;
  float _909;
  float _910;
  float _911;
  float _914;
  uint _928;
  float _930;
  float _943;
  bool _944;
  float _947;
  float _949;
  float _950;
  float _973;
  float _974;
  float _975;
  float _977;
  float _978;
  float _979;
  float _981;
  float _982;
  float _983;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1010;
  float _1011;
  float _1012;
  float _1031;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1085;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  float _1091;
  float _1093;
  int _1095;
  float _1099;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1117;
  float _1120;
  float _1127;
  float _1128;
  float _1129;
  float _1158;
  float _1183;
  float _1184;
  float _1185;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1210;
  float _1212;
  float _1216;
  float _1217;
  float _1218;
  float _1219;
  float _1221;
  float _1224;
  float _1244;
  float _1245;
  float _1249;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  float _1258;
  float _1259;
  float _1260;
  float _1262;
  float _1263;
  float _1264;
  float _1266;
  float _1267;
  float _1268;
  float _1281;
  float _1286;
  float _1308;
  float _1309;
  float _1313;
  float _1321;
  float _1356;
  float _1357;
  float _1361;
  _21 = _materialIndex;
  _23 = _screenSizeAndInvSize.x;
  _24 = _screenSizeAndInvSize.y;
  _25 = _23 / _24;
  _28 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _32 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessTransition_CD_load]
  _39 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_32 < (uint)170000), _32, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterTransition;
  _40 = WaveReadLaneFirst(_39);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
  _41 = (_40 > 0.5f);
  _42 = _40 * 2.0f;
  _44 = select(_41, (2.0f - _42), _42);
  if (_44 > 0.0f) {
    _47 = _25 * TEXCOORD.x;
    _55 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessTransition_CD_load]
    _62 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_55 < (uint)170000), _55, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterNoiseTex;
    _63 = WaveReadLaneFirst(_62);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
    _70 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_63 < (uint)65000), _63, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_47 * 4.0f) - ((_44 * TEXCOORD.x) * rsqrt(TEXCOORD.x * TEXCOORD.x))), (TEXCOORD.y * 4.0f)));
    _74 = (_70.x * 0.01f) + -0.004980392f;
    _76 = (_70.y * 0.01f) + -0.004980392f;
    _78 = (_70.y * 0.04f) + -0.019921567f;
    _79 = saturate(_44);  // [sem: _44_sat]
    _81 = saturate(_79 * 2.0f);  // [sem: expr_sat]
    _85 = TEXCOORD.x + -0.5f;
    _86 = select(_41, -1.0f, 1.0f) + _85;
    _88 = TEXCOORD.y + -0.5f;
    _89 = (_74 * _81) + _88;
    _90 = ((_78 * _81) + _86) * _25;
    _91 = _90 * 32.0f;
    _92 = _89 * 32.0f;
    _102 = frac(sin(dot(float2((ceil(_91 + 0.5f) * 0.125f), (ceil(_92 + 0.5f) * 0.125f)), float2(12.9898f, 78.233f))) * 43758.547f);
    _103 = round(_91);
    _104 = round(_92);
    _114 = saturate(((0.25f - (_79 * 3.0f)) + (sqrt((_104 * _104) + (_103 * _103)) * 0.03125f)) * 0.8f);  // [sem: expr_sat]
    _115 = 1.0f - _114;
    if (!(!(_115 >= 0.001f))) {
      _118 = _115 * -9.6875f;
      _130 = _114 * 0.16666667f;
      _131 = _115 * 0.3125f;
      _143 = ((float)((bool)(and((abs((_131 * ((_90 * (_118 + 32.0f)) - _103)) * (1.0f - frac(_102 * 7.0f))) < _130), (abs((_131 * ((_89 * (_118 + 32.0f)) - _104)) * frac(_102 * 3.0f)) < _130)))));
    } else {
      _143 = 1.0f;
    }
    _152 = saturate(1.0f - abs((saturate(_115 - ((_102 + -0.5f) * 0.125f)) * 3.0f) + -2.0f));  // [sem: expr_sat]
    _153 = _152 * _152;
    _154 = _153 * _153;
    _156 = saturate(_44 + -0.083333336f);  // [sem: expr_sat]
    _158 = saturate(_156 * 2.0f);  // [sem: expr_sat]
    _162 = (_158 * _74) + _88;
    _163 = ((_158 * _78) + _86) * _25;
    _164 = _163 * 16.0f;
    _165 = _162 * 16.0f;
    _175 = frac(sin(dot(float2((ceil(_164 + 0.5f) * 0.25f), (ceil(_165 + 0.5f) * 0.25f)), float2(12.9898f, 78.233f))) * 43758.547f);
    _176 = round(_164);
    _177 = round(_165);
    _187 = saturate(((0.25f - (_156 * 3.0f)) + (sqrt((_177 * _177) + (_176 * _176)) * 0.0625f)) * 0.8f);  // [sem: expr_sat]
    _188 = 1.0f - _187;
    if (!(!(_188 >= 0.001f))) {
      _191 = _188 * -4.6875f;
      _203 = _187 * 0.16666667f;
      _204 = _188 * 0.3125f;
      _216 = ((float)((bool)(and((abs((_204 * ((_163 * (_191 + 16.0f)) - _176)) * (1.0f - frac(_175 * 7.0f))) < _203), (abs((_204 * ((_162 * (_191 + 16.0f)) - _177)) * frac(_175 * 3.0f)) < _203)))));
    } else {
      _216 = 1.0f;
    }
    _225 = saturate(1.0f - abs((saturate(_188 - ((_175 + -0.5f) * 0.125f)) * 3.0f) + -2.0f));  // [sem: expr_sat]
    _226 = _225 * _225;
    _227 = _226 * _226;
    _229 = saturate(_44 + -0.16666667f);  // [sem: expr_sat]
    _231 = saturate(_229 * 2.0f);  // [sem: expr_sat]
    _235 = (_231 * _74) + _88;
    _236 = ((_231 * _78) + _86) * _25;
    _237 = _236 * 10.666667f;
    _238 = _235 * 10.666667f;
    _248 = frac(sin(dot(float2((ceil(_237 + 0.5f) * 0.375f), (ceil(_238 + 0.5f) * 0.375f)), float2(12.9898f, 78.233f))) * 43758.547f);
    _249 = round(_237);
    _250 = round(_238);
    _260 = saturate(((0.25f - (_229 * 3.0f)) + (sqrt((_250 * _250) + (_249 * _249)) * 0.09375f)) * 0.8f);  // [sem: expr_sat]
    _261 = 1.0f - _260;
    if (!(!(_261 >= 0.001f))) {
      _264 = _261 * -3.0208335f;
      _276 = _260 * 0.16666667f;
      _277 = _261 * 0.3125f;
      _289 = ((float)((bool)(and((abs((_277 * ((_236 * (_264 + 10.666667f)) - _249)) * (1.0f - frac(_248 * 7.0f))) < _276), (abs((_277 * ((_235 * (_264 + 10.666667f)) - _250)) * frac(_248 * 3.0f)) < _276)))));
    } else {
      _289 = 1.0f;
    }
    _298 = saturate(1.0f - abs((saturate(_261 - ((_248 + -0.5f) * 0.125f)) * 3.0f) + -2.0f));  // [sem: expr_sat]
    _299 = _298 * _298;
    _300 = _299 * _299;
    _301 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessTransition_CD_load]
    _308 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_301 < (uint)170000), _301, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterBackgroundColor;
    _309 = WaveReadLaneFirst(_308);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
    _312 = (float)((uint)((uint)(((uint)((uint)(_309)) >> 16) & 255)));
    _315 = (float)((uint)((uint)(((uint)((uint)(_309)) >> 8) & 255)));
    _317 = (float)((uint)((uint)(_309 & 255)));
    _342 = select(((_312 * 0.003921569f) < 0.04045f), (_312 * 0.000303527f), exp2(log2((_312 * 0.003717127f) + 0.052132703f) * 2.4f));
    _343 = select(((_315 * 0.003921569f) < 0.04045f), (_315 * 0.000303527f), exp2(log2((_315 * 0.003717127f) + 0.052132703f) * 2.4f));
    _344 = select(((_317 * 0.003921569f) < 0.04045f), (_317 * 0.000303527f), exp2(log2((_317 * 0.003717127f) + 0.052132703f) * 2.4f));
    _345 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessTransition_CD_load]
    _352 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_345 < (uint)170000), _345, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterCardColor;
    _353 = WaveReadLaneFirst(_352);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
    _356 = (float)((uint)((uint)(((uint)((uint)(_353)) >> 16) & 255)));
    _359 = (float)((uint)((uint)(((uint)((uint)(_353)) >> 8) & 255)));
    _361 = (float)((uint)((uint)(_353 & 255)));
    _386 = select(((_356 * 0.003921569f) < 0.04045f), (_356 * 0.000303527f), exp2(log2((_356 * 0.003717127f) + 0.052132703f) * 2.4f));
    _387 = select(((_359 * 0.003921569f) < 0.04045f), (_359 * 0.000303527f), exp2(log2((_359 * 0.003717127f) + 0.052132703f) * 2.4f));
    _388 = select(((_361 * 0.003921569f) < 0.04045f), (_361 * 0.000303527f), exp2(log2((_361 * 0.003717127f) + 0.052132703f) * 2.4f));
    _389 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessTransition_CD_load]
    _396 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_389 < (uint)170000), _389, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._sceneTintColor;
    _397 = WaveReadLaneFirst(_396);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
    _400 = (float)((uint)((uint)(((uint)((uint)(_397)) >> 16) & 255)));
    _403 = (float)((uint)((uint)(((uint)((uint)(_397)) >> 8) & 255)));
    _405 = (float)((uint)((uint)(_397 & 255)));
    _430 = select(((_400 * 0.003921569f) < 0.04045f), (_400 * 0.000303527f), exp2(log2((_400 * 0.003717127f) + 0.052132703f) * 2.4f));
    _431 = select(((_403 * 0.003921569f) < 0.04045f), (_403 * 0.000303527f), exp2(log2((_403 * 0.003717127f) + 0.052132703f) * 2.4f));
    _432 = select(((_405 * 0.003921569f) < 0.04045f), (_405 * 0.000303527f), exp2(log2((_405 * 0.003717127f) + 0.052132703f) * 2.4f));
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _437 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_74 + TEXCOORD.x), (_76 + TEXCOORD.y)));
    _454 = saturate(_44 * 4.0f);  // [sem: expr_sat]
    if (_44 > 0.2f) {
      _463 = _25 * _85;
      _471 = ((((0.5f - TEXCOORD.y) + _463) * 0.70710677f) + _78) + _74;
      _473 = (((_463 + _88) * 0.70710677f) + _74) + _76;
      _474 = _471 * 16.0f;
      _475 = _473 * 16.0f;
      _485 = frac(sin(dot(float2((ceil(_474 + 0.5f) * 0.25f), (ceil(_475 + 0.5f) * 0.25f)), float2(12.9898f, 78.233f))) * 43758.547f);
      _486 = round(_474);
      _487 = round(_475);
      _496 = saturate(((0.8f - (_44 * 0.8f)) + (sqrt((_487 * _487) + (_486 * _486)) * 0.0625f)) * 1.25f);  // [sem: expr_sat]
      _497 = 1.0f - _496;
      if (!(!(_497 >= 0.001f))) {
        _501 = _time.x;
        _504 = sin((_501 * _485) + 0.8f);
        _506 = (frac(_485) > 0.5f);
        _509 = _497 * -3.0f;
        _523 = _496 * 0.16666667f;
        _524 = _497 * 0.2f;
        _536 = ((float)((bool)(and((abs(((1.0f - frac(_485 * 7.0f)) * _524) * (((_471 * (_509 + 16.0f)) - _486) + select(_506, _504, 0.0f))) < _523), (abs((frac(_485 * 3.0f) * _524) * (((_473 * (_509 + 16.0f)) - _487) + select(_506, 0.0f, _504))) < _523)))));
      } else {
        _536 = 1.0f;
      }
      _545 = saturate(1.0f - abs((saturate(_497 - ((_485 + -0.5f) * 0.125f)) * 3.0f) + -2.0f));  // [sem: expr_sat]
      _546 = _545 * _545;
      _549 = (_536 * 0.29999995f) * (_546 * _546);
      _553 = (_549 * _342) + _342;
      _554 = (_549 * _343) + _343;
      _555 = (_549 * _344) + _344;
      _557 = _471 * 8.0f;
      _558 = _473 * 8.0f;
      _568 = frac(sin(dot(float2((ceil(_557 + 0.5f) * 0.5f), (ceil(_558 + 0.5f) * 0.5f)), float2(12.9898f, 78.233f))) * 43758.547f);
      _569 = round(_557);
      _570 = round(_558);
      _579 = saturate(((1.25f - (_44 * 1.425f)) + (sqrt((_570 * _570) + (_569 * _569)) * 0.125f)) * 0.8f);  // [sem: expr_sat]
      _580 = 1.0f - _579;
      if (!(!(_580 >= 0.001f))) {
        _584 = _time.x;
        _587 = sin((_584 * _568) + 1.25f);
        _589 = (frac(_568) > 0.5f);
        _592 = _580 * -2.1875f;
        _606 = _579 * 0.16666667f;
        _607 = _580 * 0.3125f;
        _619 = ((float)((bool)(and((abs(((1.0f - frac(_568 * 7.0f)) * _607) * (((_471 * (_592 + 8.0f)) - _569) + select(_589, _587, 0.0f))) < _606), (abs((frac(_568 * 3.0f) * _607) * (((_473 * (_592 + 8.0f)) - _570) + select(_589, 0.0f, _587))) < _606)))));
      } else {
        _619 = 1.0f;
      }
      _628 = saturate(1.0f - abs((saturate(_580 - ((_568 + -0.5f) * 0.125f)) * 3.0f) + -2.0f));  // [sem: expr_sat]
      _629 = _628 * _628;
      _632 = (_619 * 0.6f) * (_629 * _629);
      _640 = _88 * _88;
      _647 = 1.0f - (exp2(log2(sqrt((_463 * _463) + _640)) * 1.5f) * 0.75f);
      _648 = ((_632 * _553) + _553) * _647;
      _649 = ((_632 * _554) + _554) * _647;
      _650 = ((_632 * _555) + _555) * _647;
      _653 = saturate((_44 + -0.5f) * 2.0f);  // [sem: expr_sat]
      _655 = _time.x;
      _657 = (_655 * 0.015707964f) + 0.7853982f;
      _664 = saturate((exp2(log2(1.0f - _653) * 2.5f) + -0.05f) * 1.1111112f);  // [sem: expr_sat]
      _668 = (_664 * _664) * (3.0f - (_664 * 2.0f));
      _669 = _668 * 0.5f;
      _670 = 1.0f - _669;
      _673 = _668 * -0.25f;
      _676 = (_25 + -1.0f) * 0.5f;
      _680 = ((-0.5f - _673) + (_670 * _47)) - (_670 * _676);
      _681 = cos(_657);
      _683 = ((_670 * TEXCOORD.y) - _673) + -0.5f;
      _684 = sin(_657);
      _693 = (_655 * 0.03141593f) + 1.5707964f;
      _694 = 0.6f - _669;
      _697 = _668 * 0.25f;
      _703 = ((_697 + -0.3f) + (_694 * _47)) - (_694 * _676);
      _704 = cos(_693);
      _706 = ((_694 * TEXCOORD.y) - (-0.2f - _697)) + -0.5f;
      _707 = sin(_693);
      _709 = (_703 * _704) - (_706 * _707);
      _712 = (_703 * _707) + (_706 * _704);
      _715 = WaveReadLaneFirst(_21);
      // [sem: bindlessParameters_PostProcessTransition_CD_load]
      _722 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_715 < (uint)170000), _715, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterCardTex;
      _723 = WaveReadLaneFirst(_722);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
      _730 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_723 < (uint)65000), _723, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(((0.5f - (_683 * _684)) + (_680 * _681)), (((_683 * _681) + 0.5f) + (_680 * _684))));
      _732 = WaveReadLaneFirst(_21);
      // [sem: bindlessParameters_PostProcessTransition_CD_load]
      _739 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_732 < (uint)170000), _732, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterCardTex;
      _740 = WaveReadLaneFirst(_739);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
      _749 = abs(_709);
      _750 = _749 * 120.0f;
      _756 = abs(_712);
      _761 = _756 * 120.0f;
      // [sem: expr_sat]
      _775 = saturate((saturate(((saturate(_761 + -56.0f) * saturate(60.0f - _761)) * saturate(10.0f - (_749 * 20.0f))) + ((saturate(_750 + -54.0f) * saturate(58.0f - _750)) * saturate(10.0f - (_756 * 20.0f)))) * 0.5f) + (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_740 < (uint)65000), _740, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2((_709 + 0.5f), (_712 + 0.5f))))).x));
      _777 = (_730.x * _730.x) * _653;
      _784 = (_777 * (_386 - _648)) + _648;
      _785 = (_777 * (_387 - _649)) + _649;
      _786 = (_777 * (_388 - _650)) + _650;
      _787 = _775 * _653;
      _797 = abs(_85);
      _799 = 1.0f - (_797 * 0.8f);
      _803 = WaveReadLaneFirst(_21);
      // [sem: bindlessParameters_PostProcessTransition_CD_load]
      _810 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_803 < (uint)170000), _803, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._lensDirtTex;
      _811 = WaveReadLaneFirst(_810);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
      _818 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_811 < (uint)65000), _811, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_47, TEXCOORD.y));
      _831 = saturate(_797 * 2.0f) * exp2(log2(saturate(sqrt(_640 + (_85 * _85)))) * 6.0f);  // [sem: expr_sat]
      _838 = saturate(((_619 + _536) + _730.x) + _775);  // [sem: expr_sat]
      _852 = _exposure0.x;
      _853 = max(0.001f, _852);
      _858 = ((((((((_787 * (_386 - _784)) + _784) * _799) - _342) + (_831 * _818.x)) * _838) + _342) / _853);
      _859 = ((((((((_787 * (_387 - _785)) + _785) * _799) - _343) + (_831 * _818.y)) * _838) + _343) / _853);
      _860 = ((((((((_787 * (_388 - _786)) + _786) * _799) - _344) + (_831 * _818.z)) * _838) + _344) / _853);
    } else {
      _858 = _342;
      _859 = _343;
      _860 = _344;
    }
    _876 = 1.0f - ((_300 * _300) * (_289 * 0.5f));
    _877 = ((((_437.x * _430) - _858) * _289) + _858) * _876;
    _878 = ((((_437.y * _431) - _859) * _289) + _859) * _876;
    _879 = ((((_437.z * _432) - _860) * _289) + _860) * _876;
    _892 = 1.0f - ((_227 * _227) * (_216 * 0.5f));
    _893 = ((((_437.x * (((_430 + -1.0f) * 0.5f) + 1.0f)) - _877) * _216) + _877) * _892;
    _894 = ((((_437.y * (((_431 + -1.0f) * 0.5f) + 1.0f)) - _878) * _216) + _878) * _892;
    _895 = ((((_437.z * (((_432 + -1.0f) * 0.5f) + 1.0f)) - _879) * _216) + _879) * _892;
    _899 = 1.0f - ((_154 * _154) * (_143 * 0.5f));
    _909 = (((((_454 * _28.x) + _28.x) * _899) - _893) * _143) + _893;
    _910 = (((((_454 * _28.y) + _28.y) * _899) - _894) * _143) + _894;
    _911 = (((((_454 * _28.z) + _28.z) * _899) - _895) * _143) + _895;
    _914 = saturate((_44 * 15.0f) + -14.0f);  // [sem: expr_sat]
    _925 = (lerp(_909, _858, _914));  // [sem: blended]
    _926 = (lerp(_910, _859, _914));  // [sem: blended]
    _927 = (lerp(_911, _860, _914));  // [sem: blended]
  } else {
    _925 = _28.x;  // [sem: blended]
    _926 = _28.y;  // [sem: blended]
    _927 = _28.z;  // [sem: blended]
  }
  _928 = (uint)(SV_Position.y);
  _930 = _etcParams.y;
  if (_930 == 1.0f) {
    _941 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _928, 0)))).x) & 127)))) + 0.5f);
  } else {
    _941 = 1.0f;
  }
  _943 = _localToneMappingParams.w;
  _944 = (_943 > 0.0f);
  if (_944) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_925, _926, _927));
    _1204 = _rndx_tonemapped_color.x;
    _1205 = _rndx_tonemapped_color.y;
    _1206 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1207 = _etcParams.z;
    if (_1207 == 0.0f) {
      _1210 = _etcParams.w;
      _1212 = 1.0f - abs(_1210);
      _1216 = saturate(_1210);  // [sem: _1210_sat]
      _1217 = (_1212 * _1204) + _1216;
      _1218 = (_1212 * _1205) + _1216;
      _1219 = (_1212 * _1206) + _1216;
      _1221 = _colorGradingParams.w;
      if (_1221 > 0.0f) {
        _1224 = saturate(_1221);  // [sem: _1221_sat]
        _1241 = (((max(0.0f, (1.0f - _1217)) - _1217) * _1224) + _1217);
        _1242 = (((max(0.0f, (1.0f - _1218)) - _1218) * _1224) + _1218);
        _1243 = (((max(0.0f, (1.0f - _1219)) - _1219) * _1224) + _1219);
      } else {
        _1241 = _1217;
        _1242 = _1218;
        _1243 = _1219;
      }
      _1244 = _userImageAdjust.x;
      _1245 = _userImageAdjust.y;
      _1249 = _1245 + 1.0f;
      _1253 = _1244 + 0.5f;
      _1254 = ((_1241 + -0.5f) * _1249) + _1253;
      _1255 = ((_1242 + -0.5f) * _1249) + _1253;
      _1256 = ((_1243 + -0.5f) * _1249) + _1253;
      _1258 = _colorBlind0.x;
      _1259 = _colorBlind0.y;
      _1260 = _colorBlind0.z;
      _1262 = _colorBlind1.x;
      _1263 = _colorBlind1.y;
      _1264 = _colorBlind1.z;
      _1266 = _colorBlind2.x;
      _1267 = _colorBlind2.y;
      _1268 = _colorBlind2.z;
      _1281 = _userImageAdjust.w;
      _1286 = 2.2f / ((min(max(_1281, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1297 = exp2(log2(saturate(mad(_1260, _1256, mad(_1259, _1255, (_1258 * _1254))))) * _1286);
      _1298 = exp2(log2(saturate(mad(_1264, _1256, mad(_1263, _1255, (_1262 * _1254))))) * _1286);
      _1299 = exp2(log2(saturate(mad(_1268, _1256, mad(_1267, _1255, (_1266 * _1254))))) * _1286);
    } else {
      _1297 = _1204;
      _1298 = _1205;
      _1299 = _1206;
    }
  } else {
    _1297 = _925;
    _1298 = _926;
    _1299 = _927;
  }
  if (_930 > 1.0f) {
    _1308 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1309 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_930 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1313 = saturate(1.0f - (dot(float2(_1308, _1309), float2(_1308, _1309)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1318 = (_1313 * _1297);
    _1319 = (_1313 * _1298);
    _1320 = (_1313 * _1299);
  } else {
    _1318 = _1297;
    _1319 = _1298;
    _1320 = _1299;
  }
  _1321 = _etcParams.z;
  if (and(_944, (_1321 > 0.0f))) {
    _1350 = select((_1318 <= 0.0031308f), (_1318 * 12.92f), (((pow(_1318, 0.41666666f)) * 1.055f) + -0.055f));
    _1351 = select((_1319 <= 0.0031308f), (_1319 * 12.92f), (((pow(_1319, 0.41666666f)) * 1.055f) + -0.055f));
    _1352 = select((_1320 <= 0.0031308f), (_1320 * 12.92f), (((pow(_1320, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1350 = _1318;
    _1351 = _1319;
    _1352 = _1320;
  }
  if (!(!(_930 >= 1.0f))) {
    _1356 = _viewDir.w;
    _1357 = (float)((uint)((uint)(_928)));
    if (!(_1357 < _1356)) {
      _1361 = _screenSizeAndInvSize.y;
      if (!(_1357 >= (_1361 - _1356))) {
        _1366 = _1350;
        _1367 = _1351;
        _1368 = _1352;
      } else {
        _1366 = 0.0f;
        _1367 = 0.0f;
        _1368 = 0.0f;
      }
    } else {
      _1366 = 0.0f;
      _1367 = 0.0f;
      _1368 = 0.0f;
    }
  } else {
    _1366 = _1350;
    _1367 = _1351;
    _1368 = _1352;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1366, _1367, _1368), _sunDirection.y, _moonDirection.y);
    _1366 = _rndx_final_color.x;
    _1367 = _rndx_final_color.y;
    _1368 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1366;
  SV_Target.y = _1367;
  SV_Target.z = _1368;
  SV_Target.w = _941;
  return SV_Target;
}
