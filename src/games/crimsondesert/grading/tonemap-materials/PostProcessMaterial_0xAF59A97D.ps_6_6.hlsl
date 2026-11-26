struct PostProcessSubspace_CDStruct {
  float _subspaceRatio;
  float4 _subspaceInfo;
  uint _subspaceTex;
  float _subspaceColorBlendRatio;
  uint _subspaceColor;
  uint _subspaceBlendColor;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t81, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t49, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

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

struct BindlessParameters_PostProcessSubspace_CD {
  PostProcessSubspace_CDStruct BindlessParameters_PostProcessSubspace_CD;
};

typedef BindlessParameters_PostProcessSubspace_CD BindlessParameters_PostProcessSubspace_CD_t;
ConstantBuffer<BindlessParameters_PostProcessSubspace_CD_t> BindlessParameters_PostProcessSubspace_CD[] : register(b0, space100);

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
  int _26;
  float _28;
  float _29;
  float _30;
  float4 _33;
  float _37;
  float _39;
  float _41;
  int _44;
  int _51;
  int _52;
  float4 _59;
  int _63;
  float _70;
  float _71;
  float _72;
  float _73;
  float _74;
  float _75;
  float _76;
  float _77;
  int _78;
  float _85;
  float _86;
  float _87;
  float _88;
  float _89;
  float _90;
  float _91;
  float _92;
  int _93;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _111;
  float _112;
  float _113;
  float _115;
  float _116;
  float _117;
  float _119;
  float _120;
  float _121;
  float _123;
  float _124;
  float _125;
  float _137;
  float _138;
  float _142;
  float _144;
  float _146;
  float _148;
  float _152;
  float _153;
  float _154;
  float _166;
  float _172;
  float _174;
  float _181;
  float _182;
  float _194;
  float _195;
  float _196;
  float _200;
  float _535;
  float _536;
  float _537;
  float _548;
  float _549;
  float _550;
  float _551;
  float _574;
  float _779;
  float _780;
  float _781;
  float _874;
  float _875;
  float _876;
  float _930;
  float _931;
  float _932;
  float _949;
  float _950;
  float _951;
  float _981;
  float _982;
  float _983;
  float _997;
  float _998;
  float _999;
  float _205;
  float _207;
  float _208;
  float _209;
  float _211;
  float _212;
  float _213;
  float _214;
  float _216;
  float _217;
  float _218;
  float _219;
  float _221;
  float _222;
  float _223;
  float _224;
  float _226;
  float _227;
  float _228;
  float _229;
  float _245;
  float _246;
  float _247;
  float _248;
  float _250;
  float _251;
  uint _256;
  uint _257;
  uint4 _259;
  float4 _262;
  float _280;
  float _281;
  float _282;
  float _284;
  float _285;
  float _286;
  float _287;
  float _290;
  float _291;
  float _294;
  float _295;
  float _299;
  float _301;
  float _302;
  float _303;
  float _304;
  float _306;
  float _309;
  float _310;
  float _311;
  float _312;
  float _321;
  float _325;
  float _329;
  float _331;
  float _341;
  float _342;
  float _343;
  float _359;
  float _360;
  float _361;
  float _362;
  float _368;
  float _380;
  int _385;
  int _392;
  int _393;
  float _396;
  float _399;
  float _401;
  float _426;
  float _427;
  float _428;
  int _429;
  int _436;
  int _437;
  float _440;
  float _443;
  float _445;
  int _473;
  float _480;
  float _481;
  float _494;
  float _497;
  float _499;
  float _500;
  float _517;
  float _533;
  float _542;
  float _543;
  float _558;
  float _559;
  float _560;
  uint _561;
  float _563;
  float _576;
  bool _577;
  float _580;
  float _582;
  float _583;
  float _606;
  float _607;
  float _608;
  float _610;
  float _611;
  float _612;
  float _614;
  float _615;
  float _616;
  float _632;
  float _633;
  float _634;
  float _635;
  float _636;
  float _643;
  float _644;
  float _645;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _718;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _726;
  int _728;
  float _732;
  float _741;
  float _742;
  float _743;
  float _744;
  float _750;
  float _753;
  float _760;
  float _761;
  float _762;
  float _791;
  float _816;
  float _817;
  float _818;
  float _837;
  float _838;
  float _839;
  float _840;
  float _843;
  float _845;
  float _849;
  float _850;
  float _851;
  float _852;
  float _854;
  float _857;
  float _877;
  float _878;
  float _882;
  float _886;
  float _887;
  float _888;
  float _889;
  float _891;
  float _892;
  float _893;
  float _895;
  float _896;
  float _897;
  float _899;
  float _900;
  float _901;
  float _914;
  float _919;
  float _939;
  float _940;
  float _944;
  float _952;
  float _987;
  float _988;
  float _992;
  _26 = _materialIndex;
  _28 = _srcTargetSizeAndInv.x;
  _29 = _srcTargetSizeAndInv.y;
  _30 = _28 / _29;
  _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _37 = TEXCOORD.x * 2.0f;
  _39 = TEXCOORD.y * 2.0f;
  _41 = _time.x;
  _44 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _51 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_44 < (uint)170000), _44, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceTex;
  _52 = WaveReadLaneFirst(_51);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _59 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_52 < (uint)65000), _52, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_30 * _37), ((_41 * 0.1f) + _39)));
  _63 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _70 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.x;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _71 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.y;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _72 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.z;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _73 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.w;
  _74 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _75 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _76 = WaveReadLaneFirst(_72);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _77 = WaveReadLaneFirst(_73);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _78 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _85 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.x;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _86 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.y;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _87 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.z;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _88 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.w;
  _89 = WaveReadLaneFirst(_85);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _90 = WaveReadLaneFirst(_86);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _91 = WaveReadLaneFirst(_87);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _92 = WaveReadLaneFirst(_88);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _93 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _100 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_93 < (uint)170000), _93, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceRatio;
  _101 = WaveReadLaneFirst(_100);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _102 = _101 * _92;
  _104 = _viewPos.x;
  _105 = _viewPos.y;
  _106 = _viewPos.z;
  _107 = _74 - _104;
  _108 = _75 - _105;
  _109 = _76 - _106;
  _111 = _viewProjRelative[0].x;
  _112 = _viewProjRelative[1].x;
  _113 = _viewProjRelative[3].x;
  _115 = _viewProjRelative[0].y;
  _116 = _viewProjRelative[1].y;
  _117 = _viewProjRelative[3].y;
  _119 = _viewProjRelative[0].z;
  _120 = _viewProjRelative[1].z;
  _121 = _viewProjRelative[3].z;
  _123 = _viewProjRelative[0].w;
  _124 = _viewProjRelative[1].w;
  _125 = _viewProjRelative[3].w;
  _137 = mad(_121, _109, mad(_117, _108, (_113 * _107))) + _125;
  _138 = (mad(_119, _109, mad(_115, _108, (_111 * _107))) + _123) / _137;
  _142 = 0.5f - (((mad(_120, _109, mad(_116, _108, (_112 * _107))) + _124) / _137) * 0.5f);
  _144 = _view[0].x;
  _146 = _view[0].y;
  _148 = _view[0].z;
  _152 = (_144 * _102) + _107;
  _153 = (_146 * _102) + _108;
  _154 = (_148 * _102) + _109;
  _166 = mad(_121, _154, mad(_117, _153, (_152 * _113))) + _125;
  _172 = (0.5f - (((mad(_120, _154, mad(_116, _153, (_152 * _112))) + _124) / _166) * 0.5f)) - _142;
  _174 = (_30 * 0.5f) * (((mad(_119, _154, mad(_115, _153, (_152 * _111))) + _123) / _166) - _138);
  _181 = TEXCOORD.y - _142;
  _182 = ((TEXCOORD.x + -0.5f) - (_138 * 0.5f)) * _30;
  _194 = _viewDir.x;
  _195 = _viewDir.y;
  _196 = _viewDir.z;
  _200 = ((float)((bool)(dot(float3(_107, _108, _109), float3(_194, _195, _196)) > 0.0f))) * saturate((1.0f - saturate(sqrt((_181 * _181) + (_182 * _182)) / max(0.001f, sqrt((_172 * _172) + (_174 * _174))))) * 5.0f);
  if (_200 > 0.0f) {
    _205 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
    _207 = _37 + -1.0f;
    _208 = 1.0f - _39;
    _209 = max(1e-07f, _205.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _211 = _invViewProj[0].x;
    _212 = _invViewProj[1].x;
    _213 = _invViewProj[2].x;
    _214 = _invViewProj[3].x;
    _216 = _invViewProj[0].y;
    _217 = _invViewProj[1].y;
    _218 = _invViewProj[2].y;
    _219 = _invViewProj[3].y;
    _221 = _invViewProj[0].z;
    _222 = _invViewProj[1].z;
    _223 = _invViewProj[2].z;
    _224 = _invViewProj[3].z;
    _226 = _invViewProj[0].w;
    _227 = _invViewProj[1].w;
    _228 = _invViewProj[2].w;
    _229 = _invViewProj[3].w;
    _245 = mad(_224, _209, mad(_219, _208, (_214 * _207))) + _229;
    _246 = (mad(_221, _209, mad(_216, _208, (_211 * _207))) + _226) / _245;
    _247 = (mad(_222, _209, mad(_217, _208, (_212 * _207))) + _227) / _245;
    _248 = (mad(_223, _209, mad(_218, _208, (_213 * _207))) + _228) / _245;
    _250 = _bufferSizeAndInvSize.x;
    _251 = _bufferSizeAndInvSize.y;
    _256 = (uint)((_250 * TEXCOORD.x) + -0.5f);
    _257 = (uint)((_251 * TEXCOORD.y) + -0.5f);
    _259 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_256, _257, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _262 = __3__36__0__0__g_gbufferNormal.Load(int3(_256, _257, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _280 = (saturate(_262.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _281 = (saturate(_262.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _282 = (saturate(_262.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _284 = rsqrt(dot(float3(_280, _281, _282), float3(_280, _281, _282)));  // [sem: invLength]
    _285 = _284 * _280;
    _286 = _284 * _281;
    _287 = _282 * _284;
    _290 = (((float)((uint)((uint)(((uint)((uint)(_259.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _291 = (((float)((uint)((uint)(_259.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _294 = (_290 + _291) * 0.5f;
    _295 = (_290 - _291) * 0.5f;
    _299 = (1.0f - abs(_294)) - abs(_295);
    _301 = rsqrt(dot(float3(_294, _295, _299), float3(_294, _295, _299)));  // [sem: invLength]
    _302 = _301 * _294;
    _303 = _301 * _295;
    _304 = _301 * _299;
    _306 = select((_287 >= 0.0f), 1.0f, -1.0f);
    _309 = -0.0f - (1.0f / (_306 + _287));
    _310 = _286 * _309;
    _311 = _310 * _285;
    _312 = _306 * _285;
    _321 = mad(_304, _285, mad(_303, _311, ((((_312 * _285) * _309) + 1.0f) * _302)));
    _325 = mad(_304, _286, mad(_303, (_306 + (_310 * _286)), ((_302 * _306) * _311)));
    _329 = mad(_304, _287, mad(_303, (-0.0f - _286), (-0.0f - (_312 * _302))));
    _331 = rsqrt(dot(float3(_321, _325, _329), float3(_321, _325, _329)));  // [sem: invLength]
    _341 = _246 - _104;
    _342 = _247 - _105;
    _343 = _248 - _106;
    _359 = 1.0f - saturate(dot(float3((_331 * _321), (_331 * _325), (_331 * _329)), float3((-0.0f - _194), (-0.0f - _195), (-0.0f - _196))));
    _360 = _74 - _246;
    _361 = _75 - _247;
    _362 = _76 - _248;
    _368 = sqrt(((_361 * _361) + (_360 * _360)) + (_362 * _362));
    _380 = exp2((2.0f - (saturate(saturate(1.0f - (_368 / max(0.001f, (_102 * 3.0f)))) * 2.0f) * 1.8f)) * log2(_359));
    _385 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _392 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_385 < (uint)170000), _385, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceColor;
    _393 = WaveReadLaneFirst(_392);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _396 = (float)((uint)((uint)(((uint)((uint)(_393)) >> 16) & 255)));
    _399 = (float)((uint)((uint)(((uint)((uint)(_393)) >> 8) & 255)));
    _401 = (float)((uint)((uint)(_393 & 255)));
    _426 = select(((_396 * 0.003921569f) < 0.04045f), (_396 * 0.000303527f), exp2(log2((_396 * 0.003717127f) + 0.052132703f) * 2.4f));
    _427 = select(((_399 * 0.003921569f) < 0.04045f), (_399 * 0.000303527f), exp2(log2((_399 * 0.003717127f) + 0.052132703f) * 2.4f));
    _428 = select(((_401 * 0.003921569f) < 0.04045f), (_401 * 0.000303527f), exp2(log2((_401 * 0.003717127f) + 0.052132703f) * 2.4f));
    _429 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _436 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_429 < (uint)170000), _429, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceBlendColor;
    _437 = WaveReadLaneFirst(_436);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _440 = (float)((uint)((uint)(((uint)((uint)(_437)) >> 16) & 255)));
    _443 = (float)((uint)((uint)(((uint)((uint)(_437)) >> 8) & 255)));
    _445 = (float)((uint)((uint)(_437 & 255)));
    _473 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _480 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_473 < (uint)170000), _473, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceColorBlendRatio;
    _481 = WaveReadLaneFirst(_480);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _494 = saturate(1.0f - (_368 / max(0.001f, _102)));  // [sem: expr_sat]
    _497 = saturate((_494 * _494) * 2.0f);  // [sem: expr_sat]
    _499 = _bufferSizeAndInvSize.x;
    _500 = _bufferSizeAndInvSize.y;
    if ((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_499 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_500 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) + (int)(-51)) < (uint)17) {
      _517 = (_359 * _359) * ((_497 * 0.45f) + 0.05f);
      _535 = _517;
      _536 = _517;
      _537 = _517;
    } else {
      if (or((_205.x < 1e-07f), (_205.x == 1.0f))) {
        _535 = (_59.x * 0.1f);
        _536 = (_59.y * 0.1f);
        _537 = (_59.z * 0.1f);
      } else {
        _533 = (((float4)(__3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f))).w) * ((_497 * 0.9f) + 0.1f);
        _535 = _533;
        _536 = _533;
        _537 = _533;
      }
    }
    _542 = _exposure0.x;
    _543 = max(0.001f, _542);
    _548 = ((_535 * ((_481 * (select(((_440 * 0.003921569f) < 0.04045f), (_440 * 0.000303527f), exp2(log2((_440 * 0.003717127f) + 0.052132703f) * 2.4f)) - _426)) + _426)) / _543);
    _549 = ((_536 * ((_481 * (select(((_443 * 0.003921569f) < 0.04045f), (_443 * 0.000303527f), exp2(log2((_443 * 0.003717127f) + 0.052132703f) * 2.4f)) - _427)) + _427)) / _543);
    _550 = ((_537 * ((_481 * (select(((_445 * 0.003921569f) < 0.04045f), (_445 * 0.000303527f), exp2(log2((_445 * 0.003717127f) + 0.052132703f) * 2.4f)) - _428)) + _428)) / _543);
    _551 = ((((1.0f - _380) * saturate(((_102 - sqrt(((_107 * _107) + (_108 * _108)) + (_109 * _109))) + sqrt(((_342 * _342) + (_341 * _341)) + (_343 * _343))) * 5.0f)) + _380) * _200);
  } else {
    _548 = 0.0f;
    _549 = 0.0f;
    _550 = 0.0f;
    _551 = _200;
  }
  _558 = (_551 * (_548 - _33.x)) + _33.x;
  _559 = (_551 * (_549 - _33.y)) + _33.y;
  _560 = (_551 * (_550 - _33.z)) + _33.z;
  _561 = (uint)(SV_Position.y);
  _563 = _etcParams.y;
  if (_563 == 1.0f) {
    _574 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _561, 0)))).x) & 127)))) + 0.5f);
  } else {
    _574 = 1.0f;
  }
  _576 = _localToneMappingParams.w;
  _577 = (_576 > 0.0f);
  if (_577) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_558, _559, _560));
    _837 = _rndx_tonemapped_color.x;
    _838 = _rndx_tonemapped_color.y;
    _839 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _840 = _etcParams.z;
    if (_840 == 0.0f) {
      _843 = _etcParams.w;
      _845 = 1.0f - abs(_843);
      _849 = saturate(_843);  // [sem: _843_sat]
      _850 = (_845 * _837) + _849;
      _851 = (_845 * _838) + _849;
      _852 = (_845 * _839) + _849;
      _854 = _colorGradingParams.w;
      if (_854 > 0.0f) {
        _857 = saturate(_854);  // [sem: _854_sat]
        _874 = (((max(0.0f, (1.0f - _850)) - _850) * _857) + _850);
        _875 = (((max(0.0f, (1.0f - _851)) - _851) * _857) + _851);
        _876 = (((max(0.0f, (1.0f - _852)) - _852) * _857) + _852);
      } else {
        _874 = _850;
        _875 = _851;
        _876 = _852;
      }
      _877 = _userImageAdjust.x;
      _878 = _userImageAdjust.y;
      _882 = _878 + 1.0f;
      _886 = _877 + 0.5f;
      _887 = ((_874 + -0.5f) * _882) + _886;
      _888 = ((_875 + -0.5f) * _882) + _886;
      _889 = ((_876 + -0.5f) * _882) + _886;
      _891 = _colorBlind0.x;
      _892 = _colorBlind0.y;
      _893 = _colorBlind0.z;
      _895 = _colorBlind1.x;
      _896 = _colorBlind1.y;
      _897 = _colorBlind1.z;
      _899 = _colorBlind2.x;
      _900 = _colorBlind2.y;
      _901 = _colorBlind2.z;
      _914 = _userImageAdjust.w;
      _919 = 2.2f / ((min(max(_914, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _930 = exp2(log2(saturate(mad(_893, _889, mad(_892, _888, (_891 * _887))))) * _919);
      _931 = exp2(log2(saturate(mad(_897, _889, mad(_896, _888, (_895 * _887))))) * _919);
      _932 = exp2(log2(saturate(mad(_901, _889, mad(_900, _888, (_899 * _887))))) * _919);
    } else {
      _930 = _837;
      _931 = _838;
      _932 = _839;
    }
  } else {
    _930 = _558;
    _931 = _559;
    _932 = _560;
  }
  if (_563 > 1.0f) {
    _939 = abs(_37 + -1.0f);
    _940 = abs(_39 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_563 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _944 = saturate(1.0f - (dot(float2(_939, _940), float2(_939, _940)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _949 = (_944 * _930);
    _950 = (_944 * _931);
    _951 = (_944 * _932);
  } else {
    _949 = _930;
    _950 = _931;
    _951 = _932;
  }
  _952 = _etcParams.z;
  if (and(_577, (_952 > 0.0f))) {
    _981 = select((_949 <= 0.0031308f), (_949 * 12.92f), (((pow(_949, 0.41666666f)) * 1.055f) + -0.055f));
    _982 = select((_950 <= 0.0031308f), (_950 * 12.92f), (((pow(_950, 0.41666666f)) * 1.055f) + -0.055f));
    _983 = select((_951 <= 0.0031308f), (_951 * 12.92f), (((pow(_951, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _981 = _949;
    _982 = _950;
    _983 = _951;
  }
  if (!(!(_563 >= 1.0f))) {
    _987 = _viewDir.w;
    _988 = (float)((uint)((uint)(_561)));
    if (!(_988 < _987)) {
      _992 = _screenSizeAndInvSize.y;
      if (!(_988 >= (_992 - _987))) {
        _997 = _981;
        _998 = _982;
        _999 = _983;
      } else {
        _997 = 0.0f;
        _998 = 0.0f;
        _999 = 0.0f;
      }
    } else {
      _997 = 0.0f;
      _998 = 0.0f;
      _999 = 0.0f;
    }
  } else {
    _997 = _981;
    _998 = _982;
    _999 = _983;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_997, _998, _999), _sunDirection.y, _moonDirection.y);
    _997 = _rndx_final_color.x;
    _998 = _rndx_final_color.y;
    _999 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _997;
  SV_Target.y = _998;
  SV_Target.z = _999;
  SV_Target.w = _574;
  return SV_Target;
}
