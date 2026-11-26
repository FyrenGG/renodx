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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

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
  float _43;
  float _44;
  float _45;
  float _70;
  float _71;
  float _72;
  float _73;
  float _75;
  float _77;
  int _80;
  int _87;
  int _88;
  float4 _95;
  int _99;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  float _111;
  float _112;
  float _113;
  int _114;
  float _121;
  float _122;
  float _123;
  float _124;
  float _125;
  float _126;
  float _127;
  float _128;
  int _129;
  float _136;
  float _137;
  float _138;
  float _140;
  float _141;
  float _142;
  float _143;
  float _144;
  float _145;
  float _147;
  float _148;
  float _149;
  float _151;
  float _152;
  float _153;
  float _155;
  float _156;
  float _157;
  float _159;
  float _160;
  float _161;
  float _173;
  float _174;
  float _178;
  float _180;
  float _182;
  float _184;
  float _188;
  float _189;
  float _190;
  float _202;
  float _208;
  float _210;
  float _217;
  float _218;
  float _230;
  float _231;
  float _232;
  float _236;
  float _571;
  float _572;
  float _573;
  float _584;
  float _585;
  float _586;
  float _587;
  float _610;
  float _815;
  float _816;
  float _817;
  float _910;
  float _911;
  float _912;
  float _966;
  float _967;
  float _968;
  float _985;
  float _986;
  float _987;
  float _1017;
  float _1018;
  float _1019;
  float _1033;
  float _1034;
  float _1035;
  float _241;
  float _243;
  float _244;
  float _245;
  float _247;
  float _248;
  float _249;
  float _250;
  float _252;
  float _253;
  float _254;
  float _255;
  float _257;
  float _258;
  float _259;
  float _260;
  float _262;
  float _263;
  float _264;
  float _265;
  float _281;
  float _282;
  float _283;
  float _284;
  float _286;
  float _287;
  uint _292;
  uint _293;
  uint4 _295;
  float4 _298;
  float _316;
  float _317;
  float _318;
  float _320;
  float _321;
  float _322;
  float _323;
  float _326;
  float _327;
  float _330;
  float _331;
  float _335;
  float _337;
  float _338;
  float _339;
  float _340;
  float _342;
  float _345;
  float _346;
  float _347;
  float _348;
  float _357;
  float _361;
  float _365;
  float _367;
  float _377;
  float _378;
  float _379;
  float _395;
  float _396;
  float _397;
  float _398;
  float _404;
  float _416;
  int _421;
  int _428;
  int _429;
  float _432;
  float _435;
  float _437;
  float _462;
  float _463;
  float _464;
  int _465;
  int _472;
  int _473;
  float _476;
  float _479;
  float _481;
  int _509;
  float _516;
  float _517;
  float _530;
  float _533;
  float _535;
  float _536;
  float _553;
  float _569;
  float _578;
  float _579;
  float _594;
  float _595;
  float _596;
  uint _597;
  float _599;
  float _612;
  bool _613;
  float _616;
  float _618;
  float _619;
  float _642;
  float _643;
  float _644;
  float _646;
  float _647;
  float _648;
  float _650;
  float _651;
  float _652;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _679;
  float _680;
  float _681;
  float _700;
  float _701;
  float _702;
  float _703;
  float _704;
  float _705;
  float _706;
  float _707;
  float _708;
  float _754;
  float _755;
  float _756;
  float _757;
  float _758;
  float _759;
  float _760;
  float _762;
  int _764;
  float _768;
  float _777;
  float _778;
  float _779;
  float _780;
  float _786;
  float _789;
  float _796;
  float _797;
  float _798;
  float _827;
  float _852;
  float _853;
  float _854;
  float _873;
  float _874;
  float _875;
  float _876;
  float _879;
  float _881;
  float _885;
  float _886;
  float _887;
  float _888;
  float _890;
  float _893;
  float _913;
  float _914;
  float _918;
  float _922;
  float _923;
  float _924;
  float _925;
  float _927;
  float _928;
  float _929;
  float _931;
  float _932;
  float _933;
  float _935;
  float _936;
  float _937;
  float _950;
  float _955;
  float _975;
  float _976;
  float _980;
  float _988;
  float _1023;
  float _1024;
  float _1028;
  float _1045;
  float _1046;
  float _1047;
  _26 = _materialIndex;
  _28 = _srcTargetSizeAndInv.x;
  _29 = _srcTargetSizeAndInv.y;
  _30 = _28 / _29;
  _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _43 = (pow(_33.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _44 = (pow(_33.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _45 = (pow(_33.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  _72 = exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f) * 10000.0f;
  _73 = TEXCOORD.x * 2.0f;
  _75 = TEXCOORD.y * 2.0f;
  _77 = _time.x;
  _80 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _87 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_80 < (uint)170000), _80, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceTex;
  _88 = WaveReadLaneFirst(_87);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _95 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_88 < (uint)65000), _88, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_30 * _73), ((_77 * 0.1f) + _75)));
  _99 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _106 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_99 < (uint)170000), _99, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.x;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _107 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_99 < (uint)170000), _99, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.y;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _108 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_99 < (uint)170000), _99, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.z;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _109 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_99 < (uint)170000), _99, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.w;
  _110 = WaveReadLaneFirst(_106);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _111 = WaveReadLaneFirst(_107);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _112 = WaveReadLaneFirst(_108);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _113 = WaveReadLaneFirst(_109);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _114 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _121 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_114 < (uint)170000), _114, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.x;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _122 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_114 < (uint)170000), _114, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.y;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _123 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_114 < (uint)170000), _114, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.z;
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _124 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_114 < (uint)170000), _114, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceInfo.w;
  _125 = WaveReadLaneFirst(_121);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _126 = WaveReadLaneFirst(_122);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _127 = WaveReadLaneFirst(_123);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _128 = WaveReadLaneFirst(_124);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _129 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSubspace_CD_load]
  _136 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_129 < (uint)170000), _129, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceRatio;
  _137 = WaveReadLaneFirst(_136);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
  _138 = _137 * _128;
  _140 = _viewPos.x;
  _141 = _viewPos.y;
  _142 = _viewPos.z;
  _143 = _110 - _140;
  _144 = _111 - _141;
  _145 = _112 - _142;
  _147 = _viewProjRelative[0].x;
  _148 = _viewProjRelative[1].x;
  _149 = _viewProjRelative[3].x;
  _151 = _viewProjRelative[0].y;
  _152 = _viewProjRelative[1].y;
  _153 = _viewProjRelative[3].y;
  _155 = _viewProjRelative[0].z;
  _156 = _viewProjRelative[1].z;
  _157 = _viewProjRelative[3].z;
  _159 = _viewProjRelative[0].w;
  _160 = _viewProjRelative[1].w;
  _161 = _viewProjRelative[3].w;
  _173 = mad(_157, _145, mad(_153, _144, (_149 * _143))) + _161;
  _174 = (mad(_155, _145, mad(_151, _144, (_147 * _143))) + _159) / _173;
  _178 = 0.5f - (((mad(_156, _145, mad(_152, _144, (_148 * _143))) + _160) / _173) * 0.5f);
  _180 = _view[0].x;
  _182 = _view[0].y;
  _184 = _view[0].z;
  _188 = (_180 * _138) + _143;
  _189 = (_182 * _138) + _144;
  _190 = (_184 * _138) + _145;
  _202 = mad(_157, _190, mad(_153, _189, (_188 * _149))) + _161;
  _208 = (0.5f - (((mad(_156, _190, mad(_152, _189, (_188 * _148))) + _160) / _202) * 0.5f)) - _178;
  _210 = (_30 * 0.5f) * (((mad(_155, _190, mad(_151, _189, (_188 * _147))) + _159) / _202) - _174);
  _217 = TEXCOORD.y - _178;
  _218 = ((TEXCOORD.x + -0.5f) - (_174 * 0.5f)) * _30;
  _230 = _viewDir.x;
  _231 = _viewDir.y;
  _232 = _viewDir.z;
  _236 = ((float)((bool)(dot(float3(_143, _144, _145), float3(_230, _231, _232)) > 0.0f))) * saturate((1.0f - saturate(sqrt((_217 * _217) + (_218 * _218)) / max(0.001f, sqrt((_208 * _208) + (_210 * _210))))) * 5.0f);
  if (_236 > 0.0f) {
    _241 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
    _243 = _73 + -1.0f;
    _244 = 1.0f - _75;
    _245 = max(1e-07f, _241.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _247 = _invViewProj[0].x;
    _248 = _invViewProj[1].x;
    _249 = _invViewProj[2].x;
    _250 = _invViewProj[3].x;
    _252 = _invViewProj[0].y;
    _253 = _invViewProj[1].y;
    _254 = _invViewProj[2].y;
    _255 = _invViewProj[3].y;
    _257 = _invViewProj[0].z;
    _258 = _invViewProj[1].z;
    _259 = _invViewProj[2].z;
    _260 = _invViewProj[3].z;
    _262 = _invViewProj[0].w;
    _263 = _invViewProj[1].w;
    _264 = _invViewProj[2].w;
    _265 = _invViewProj[3].w;
    _281 = mad(_260, _245, mad(_255, _244, (_250 * _243))) + _265;
    _282 = (mad(_257, _245, mad(_252, _244, (_247 * _243))) + _262) / _281;
    _283 = (mad(_258, _245, mad(_253, _244, (_248 * _243))) + _263) / _281;
    _284 = (mad(_259, _245, mad(_254, _244, (_249 * _243))) + _264) / _281;
    _286 = _bufferSizeAndInvSize.x;
    _287 = _bufferSizeAndInvSize.y;
    _292 = (uint)((_286 * TEXCOORD.x) + -0.5f);
    _293 = (uint)((_287 * TEXCOORD.y) + -0.5f);
    _295 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_292, _293, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _298 = __3__36__0__0__g_gbufferNormal.Load(int3(_292, _293, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _316 = (saturate(_298.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _317 = (saturate(_298.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _318 = (saturate(_298.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _320 = rsqrt(dot(float3(_316, _317, _318), float3(_316, _317, _318)));  // [sem: invLength]
    _321 = _320 * _316;
    _322 = _320 * _317;
    _323 = _318 * _320;
    _326 = (((float)((uint)((uint)(((uint)((uint)(_295.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _327 = (((float)((uint)((uint)(_295.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _330 = (_326 + _327) * 0.5f;
    _331 = (_326 - _327) * 0.5f;
    _335 = (1.0f - abs(_330)) - abs(_331);
    _337 = rsqrt(dot(float3(_330, _331, _335), float3(_330, _331, _335)));  // [sem: invLength]
    _338 = _337 * _330;
    _339 = _337 * _331;
    _340 = _337 * _335;
    _342 = select((_323 >= 0.0f), 1.0f, -1.0f);
    _345 = -0.0f - (1.0f / (_342 + _323));
    _346 = _322 * _345;
    _347 = _346 * _321;
    _348 = _342 * _321;
    _357 = mad(_340, _321, mad(_339, _347, ((((_348 * _321) * _345) + 1.0f) * _338)));
    _361 = mad(_340, _322, mad(_339, (_342 + (_346 * _322)), ((_338 * _342) * _347)));
    _365 = mad(_340, _323, mad(_339, (-0.0f - _322), (-0.0f - (_348 * _338))));
    _367 = rsqrt(dot(float3(_357, _361, _365), float3(_357, _361, _365)));  // [sem: invLength]
    _377 = _282 - _140;
    _378 = _283 - _141;
    _379 = _284 - _142;
    _395 = 1.0f - saturate(dot(float3((_367 * _357), (_367 * _361), (_367 * _365)), float3((-0.0f - _230), (-0.0f - _231), (-0.0f - _232))));
    _396 = _110 - _282;
    _397 = _111 - _283;
    _398 = _112 - _284;
    _404 = sqrt(((_397 * _397) + (_396 * _396)) + (_398 * _398));
    _416 = exp2((2.0f - (saturate(saturate(1.0f - (_404 / max(0.001f, (_138 * 3.0f)))) * 2.0f) * 1.8f)) * log2(_395));
    _421 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _428 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_421 < (uint)170000), _421, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceColor;
    _429 = WaveReadLaneFirst(_428);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _432 = (float)((uint)((uint)(((uint)((uint)(_429)) >> 16) & 255)));
    _435 = (float)((uint)((uint)(((uint)((uint)(_429)) >> 8) & 255)));
    _437 = (float)((uint)((uint)(_429 & 255)));
    _462 = select(((_432 * 0.003921569f) < 0.04045f), (_432 * 0.000303527f), exp2(log2((_432 * 0.003717127f) + 0.052132703f) * 2.4f));
    _463 = select(((_435 * 0.003921569f) < 0.04045f), (_435 * 0.000303527f), exp2(log2((_435 * 0.003717127f) + 0.052132703f) * 2.4f));
    _464 = select(((_437 * 0.003921569f) < 0.04045f), (_437 * 0.000303527f), exp2(log2((_437 * 0.003717127f) + 0.052132703f) * 2.4f));
    _465 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _472 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_465 < (uint)170000), _465, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceBlendColor;
    _473 = WaveReadLaneFirst(_472);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _476 = (float)((uint)((uint)(((uint)((uint)(_473)) >> 16) & 255)));
    _479 = (float)((uint)((uint)(((uint)((uint)(_473)) >> 8) & 255)));
    _481 = (float)((uint)((uint)(_473 & 255)));
    _509 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSubspace_CD_load]
    _516 = BindlessParameters_PostProcessSubspace_CD[((int)((uint)((uint)(select(((uint)_509 < (uint)170000), _509, 0))) + (uint)(0)))].BindlessParameters_PostProcessSubspace_CD._subspaceColorBlendRatio;
    _517 = WaveReadLaneFirst(_516);  // [sem: bindlessParameters_PostProcessSubspace_CD_load_derived]
    _530 = saturate(1.0f - (_404 / max(0.001f, _138)));  // [sem: expr_sat]
    _533 = saturate((_530 * _530) * 2.0f);  // [sem: expr_sat]
    _535 = _bufferSizeAndInvSize.x;
    _536 = _bufferSizeAndInvSize.y;
    if ((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_535 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_536 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) + (int)(-51)) < (uint)17) {
      _553 = (_395 * _395) * ((_533 * 0.45f) + 0.05f);
      _571 = _553;
      _572 = _553;
      _573 = _553;
    } else {
      if (or((_241.x < 1e-07f), (_241.x == 1.0f))) {
        _571 = (_95.x * 0.1f);
        _572 = (_95.y * 0.1f);
        _573 = (_95.z * 0.1f);
      } else {
        _569 = (((float4)(__3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f))).w) * ((_533 * 0.9f) + 0.1f);
        _571 = _569;
        _572 = _569;
        _573 = _569;
      }
    }
    _578 = _exposure0.x;
    _579 = max(0.001f, _578);
    _584 = ((_571 * ((_517 * (select(((_476 * 0.003921569f) < 0.04045f), (_476 * 0.000303527f), exp2(log2((_476 * 0.003717127f) + 0.052132703f) * 2.4f)) - _462)) + _462)) / _579);
    _585 = ((_572 * ((_517 * (select(((_479 * 0.003921569f) < 0.04045f), (_479 * 0.000303527f), exp2(log2((_479 * 0.003717127f) + 0.052132703f) * 2.4f)) - _463)) + _463)) / _579);
    _586 = ((_573 * ((_517 * (select(((_481 * 0.003921569f) < 0.04045f), (_481 * 0.000303527f), exp2(log2((_481 * 0.003717127f) + 0.052132703f) * 2.4f)) - _464)) + _464)) / _579);
    _587 = ((((1.0f - _416) * saturate(((_138 - sqrt(((_143 * _143) + (_144 * _144)) + (_145 * _145))) + sqrt(((_378 * _378) + (_377 * _377)) + (_379 * _379))) * 5.0f)) + _416) * _236);
  } else {
    _584 = 0.0f;
    _585 = 0.0f;
    _586 = 0.0f;
    _587 = _236;
  }
  _594 = (_587 * (_584 - _70)) + _70;
  _595 = (_587 * (_585 - _71)) + _71;
  _596 = (_587 * (_586 - _72)) + _72;
  _597 = (uint)(SV_Position.y);
  _599 = _etcParams.y;
  if (_599 == 1.0f) {
    _610 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _597, 0)))).x) & 127)))) + 0.5f);
  } else {
    _610 = 1.0f;
  }
  _612 = _localToneMappingParams.w;
  _613 = (_612 > 0.0f);
  if (_613) {
    _616 = _exposure0.x;
    _618 = _userImageAdjust.z;
    _619 = _618 * _616;
    _642 = _slopeParams.x;
    _643 = _slopeParams.y;
    _644 = _slopeParams.z;
    _646 = _offsetParams.x;
    _647 = _offsetParams.y;
    _648 = _offsetParams.z;
    _650 = _powerParams.x;
    _651 = _powerParams.y;
    _652 = _powerParams.z;
    _668 = exp2(log2(max(0.0f, (((_619 * max(0.0f, (((_594 * 1.70505f) - (_595 * 0.62179f)) - (_596 * 0.08326f)))) * _642) + _646))) * _650);
    _669 = exp2(log2(max(0.0f, (((max(0.0f, (((_595 * 1.1408f) - (_594 * 0.13026f)) - (_596 * 0.01055f))) * _619) * _643) + _647))) * _651);
    _670 = exp2(log2(max(0.0f, (((max(0.0f, (((_594 * -0.024f) - (_595 * 0.12897f)) + (_596 * 1.15297f))) * _619) * _644) + _648))) * _652);
    _671 = _powerParams.w;
    _672 = dot(float3(_668, _669, _670), float3(0.212671f, 0.71516f, 0.072169f));
    _679 = ((_668 - _672) * _671) + _672;
    _680 = ((_669 - _672) * _671) + _672;
    _681 = ((_670 - _672) * _671) + _672;
    _700 = min(max(log2(mad(_681, 0.079223745f, mad(_680, 0.0784336f, (_679 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _701 = min(max(log2(mad(_681, 0.07916613f, mad(_680, 0.87846863f, (_679 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _702 = min(max(log2(mad(_681, 0.879143f, mad(_680, 0.0784336f, (_679 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _703 = _700 * 0.060606062f;
    _704 = _701 * 0.060606062f;
    _705 = _702 * 0.060606062f;
    _706 = _703 * _703;
    _707 = _704 * _704;
    _708 = _705 * _705;
    _754 = min(0.0f, (-0.0f - (((_700 * 0.0072181816f) + ((_706 * 0.4298f) + (((_706 * _706) * ((31.96f - (_700 * 2.4327273f)) + (_706 * 15.5f))) - ((_700 * 0.41624245f) * _706)))) + -0.00232f)));
    _755 = min(0.0f, (-0.0f - (((_701 * 0.0072181816f) + ((_707 * 0.4298f) + (((_707 * _707) * ((31.96f - (_701 * 2.4327273f)) + (_707 * 15.5f))) - ((_701 * 0.41624245f) * _707)))) + -0.00232f)));
    _756 = min(0.0f, (-0.0f - (((_702 * 0.0072181816f) + ((_708 * 0.4298f) + (((_708 * _708) * ((31.96f - (_702 * 2.4327273f)) + (_708 * 15.5f))) - ((_702 * 0.41624245f) * _708)))) + -0.00232f)));
    _757 = -0.0f - _754;
    _758 = -0.0f - _755;
    _759 = -0.0f - _756;
    _760 = dot(float3(_757, _758, _759), float3(0.2126f, 0.7152f, 0.0722f));
    _762 = _exposure2.x;
    _764 = _nightToneParm;
    if (_764 == 1) {
      _768 = _time.w;
      _777 = exp2(exp2(log2(abs((_768 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _778 = -0.79999995f / _777;
      _779 = -1.2f / _777;
      _780 = 0.20000005f / _777;
      _786 = saturate((_762 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _789 = saturate((_762 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _796 = (_778 + 1.4f) + (_789 * (-0.39999998f - _778));
      _797 = (_779 + 1.6f) + (_789 * (-0.6f - _779));
      _798 = (_780 + 0.9f) + (_789 * (0.5f - _780));
      _815 = (lerp(_797, 1.2f, _786));  // [sem: blended]
      _816 = (lerp(_796, 1.0f, _786));  // [sem: blended]
      _817 = (lerp(_798, 1.4f, _786));  // [sem: blended]
    } else {
      _815 = ((saturate((_762 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _816 = 1.0f;  // [sem: blended]
      _817 = 1.4f;  // [sem: blended]
    }
    _827 = 1.0f - _815;
    _852 = ((exp2(log2(((saturate((_754 * _754) * _757) * _827) + _815) * _757) * _816) - _760) * _817) + _760;
    _853 = ((exp2(log2(((saturate((_755 * _755) * _758) * _827) + _815) * _758) * _816) - _760) * _817) + _760;
    _854 = ((exp2(log2(((saturate((_756 * _756) * _759) * _827) + _815) * _759) * _816) - _760) * _817) + _760;
    _873 = saturate(exp2(log2(mad(_854, -0.09902974f, mad(_853, -0.09802088f, (_852 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _874 = saturate(exp2(log2(mad(_854, -0.098961174f, mad(_853, 1.1519032f, (_852 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _875 = saturate(exp2(log2(mad(_854, 1.1510737f, mad(_853, -0.09804345f, (_852 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _876 = _etcParams.z;
    if (_876 == 0.0f) {
      _879 = _etcParams.w;
      _881 = 1.0f - abs(_879);
      _885 = saturate(_879);  // [sem: _879_sat]
      _886 = (_881 * _873) + _885;
      _887 = (_881 * _874) + _885;
      _888 = (_881 * _875) + _885;
      _890 = _colorGradingParams.w;
      if (_890 > 0.0f) {
        _893 = saturate(_890);  // [sem: _890_sat]
        _910 = (((max(0.0f, (1.0f - _886)) - _886) * _893) + _886);
        _911 = (((max(0.0f, (1.0f - _887)) - _887) * _893) + _887);
        _912 = (((max(0.0f, (1.0f - _888)) - _888) * _893) + _888);
      } else {
        _910 = _886;
        _911 = _887;
        _912 = _888;
      }
      _913 = _userImageAdjust.x;
      _914 = _userImageAdjust.y;
      _918 = _914 + 1.0f;
      _922 = _913 + 0.5f;
      _923 = ((_910 + -0.5f) * _918) + _922;
      _924 = ((_911 + -0.5f) * _918) + _922;
      _925 = ((_912 + -0.5f) * _918) + _922;
      _927 = _colorBlind0.x;
      _928 = _colorBlind0.y;
      _929 = _colorBlind0.z;
      _931 = _colorBlind1.x;
      _932 = _colorBlind1.y;
      _933 = _colorBlind1.z;
      _935 = _colorBlind2.x;
      _936 = _colorBlind2.y;
      _937 = _colorBlind2.z;
      _950 = _userImageAdjust.w;
      _955 = 2.2f / ((min(max(_950, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _966 = exp2(log2(saturate(mad(_929, _925, mad(_928, _924, (_927 * _923))))) * _955);
      _967 = exp2(log2(saturate(mad(_933, _925, mad(_932, _924, (_931 * _923))))) * _955);
      _968 = exp2(log2(saturate(mad(_937, _925, mad(_936, _924, (_935 * _923))))) * _955);
    } else {
      _966 = _873;
      _967 = _874;
      _968 = _875;
    }
  } else {
    _966 = _594;
    _967 = _595;
    _968 = _596;
  }
  if (_599 > 1.0f) {
    _975 = abs(_73 + -1.0f);
    _976 = abs(_75 + -1.0f);
    _980 = saturate(1.0f - (dot(float2(_975, _976), float2(_975, _976)) * saturate(_599 + -1.0f)));  // [sem: expr_sat]
    _985 = (_980 * _966);
    _986 = (_980 * _967);
    _987 = (_980 * _968);
  } else {
    _985 = _966;
    _986 = _967;
    _987 = _968;
  }
  _988 = _etcParams.z;
  if (and(_613, (_988 > 0.0f))) {
    _1017 = select((_985 <= 0.0031308f), (_985 * 12.92f), (((pow(_985, 0.41666666f)) * 1.055f) + -0.055f));
    _1018 = select((_986 <= 0.0031308f), (_986 * 12.92f), (((pow(_986, 0.41666666f)) * 1.055f) + -0.055f));
    _1019 = select((_987 <= 0.0031308f), (_987 * 12.92f), (((pow(_987, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1017 = _985;
    _1018 = _986;
    _1019 = _987;
  }
  if (!(!(_599 >= 1.0f))) {
    _1023 = _viewDir.w;
    _1024 = (float)((uint)((uint)(_597)));
    if (!(_1024 < _1023)) {
      _1028 = _screenSizeAndInvSize.y;
      if (!(_1024 >= (_1028 - _1023))) {
        _1033 = _1017;
        _1034 = _1018;
        _1035 = _1019;
      } else {
        _1033 = 0.0f;
        _1034 = 0.0f;
        _1035 = 0.0f;
      }
    } else {
      _1033 = 0.0f;
      _1034 = 0.0f;
      _1035 = 0.0f;
    }
  } else {
    _1033 = _1017;
    _1034 = _1018;
    _1035 = _1019;
  }
  _1045 = exp2(log2(_1033 * 0.0001f) * 0.15930176f);
  _1046 = exp2(log2(_1034 * 0.0001f) * 0.15930176f);
  _1047 = exp2(log2(_1035 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1045 * 18.6875f) + 1.0f)) * ((_1045 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1046 * 18.6875f) + 1.0f)) * ((_1046 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1047 * 18.6875f) + 1.0f)) * ((_1047 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _610;
  return SV_Target;
}
