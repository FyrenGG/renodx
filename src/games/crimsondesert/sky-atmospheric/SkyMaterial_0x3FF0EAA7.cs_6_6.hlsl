struct PostProcessSkyStruct {
  uint _moonTexture;
  uint _milkyWayTexture;
  float _milkyWayRatio;
  float _starRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t12, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t8, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t110, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t27, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t30, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t31, space36);

Texture2D<uint> __3__36__0__0__g_tileData : register(t50, space36);

RWTexture2D<float4> __3__38__0__1__g_postProcessUAV : register(u0, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b28, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b29, space35) {
  float4 _precomputedAmbient0 : packoffset(c000.x);
  float4 _precomputedAmbient1 : packoffset(c001.x);
  float4 _precomputedAmbient2 : packoffset(c002.x);
  float4 _precomputedAmbient3 : packoffset(c003.x);
  float4 _precomputedAmbient4 : packoffset(c004.x);
  float4 _precomputedAmbient5 : packoffset(c005.x);
  float4 _precomputedAmbient6 : packoffset(c006.x);
  float4 _precomputedAmbient7 : packoffset(c007.x);
  float4 _precomputedAmbients[56] : packoffset(c008.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b31, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

struct BindlessParameters_PostProcessSky {
  PostProcessSkyStruct BindlessParameters_PostProcessSky;
};

typedef BindlessParameters_PostProcessSky BindlessParameters_PostProcessSky_t;
ConstantBuffer<BindlessParameters_PostProcessSky_t> BindlessParameters_PostProcessSky[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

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
  int _27;
  int _28;
  int4 _36;
  int _37;
  int _38;
  int _39;
  int _40;
  int _46;
  int _50;
  uint _56;
  uint _58;
  bool _65;
  float _66;
  float _67;
  float _71;
  float _72;
  float _73;
  float _74;
  bool _81;
  float _387;
  float _402;
  float _403;
  float _404;
  float _434;
  float _435;
  float _436;
  float _437;
  float _590;
  float _591;
  float _592;
  int _673;
  float _674;
  float _675;
  float _676;
  int _677;
  int _678;
  int _679;
  int _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _780;
  float _781;
  float _818;
  float _819;
  float _820;
  float _821;
  float _822;
  float _823;
  int _824;
  float _899;
  int _85;
  int _90;
  float _92;
  float _95;
  float _97;
  float _98;
  float _99;
  float _100;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  float _113;
  float _114;
  float _115;
  float _131;
  float _132;
  float _133;
  float _134;
  float _136;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  float _145;
  float _146;
  float _147;
  float _149;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _156;
  float _157;
  float _158;
  float _168;
  float _172;
  float _175;
  float _177;
  bool _180;
  bool _181;
  bool _182;
  bool _183;
  int _196;
  int _203;
  int _204;
  float4 _211;
  float _221;
  float _222;
  float _223;
  float _236;
  float _248;
  float _255;
  float _256;
  float _257;
  float _270;
  float _282;
  float _286;
  float _290;
  float _291;
  float _292;
  float _296;
  int _303;
  float _310;
  float _311;
  int _324;
  float _331;
  float _332;
  float _333;
  float _334;
  float _335;
  float _336;
  float _338;
  float _339;
  float _340;
  float _343;
  float _345;
  float _347;
  float _348;
  float _355;
  float _356;
  float _357;
  float _359;
  float _360;
  float _361;
  float _363;
  float _365;
  float _366;
  float _367;
  float _368;
  float _369;
  float _371;
  float _378;
  float _393;
  float _394;
  float _395;
  float _397;
  float _406;
  float _412;
  float _418;
  float _419;
  float _420;
  float _423;
  float _424;
  float _425;
  float _431;
  int _438;
  int _445;
  int _446;
  float4 _453;
  float _466;
  float _467;
  float _468;
  float _470;
  float _471;
  float _479;
  float _495;
  float _496;
  float _497;
  float _499;
  float _500;
  float _501;
  float _502;
  float _506;
  float _516;
  float _517;
  float _518;
  float _527;
  float _528;
  float _529;
  float _530;
  float _531;
  float _532;
  float _535;
  float _550;
  float _551;
  float _555;
  float _560;
  float _571;
  float _576;
  float _577;
  float _582;
  float _584;
  float _585;
  float _609;
  float _611;
  float _612;
  float _613;
  float _614;
  float _616;
  float _617;
  float _618;
  float _619;
  float _621;
  float _622;
  float _623;
  float _624;
  float _626;
  float _627;
  float _628;
  float _629;
  float _645;
  float _646;
  float _647;
  float _648;
  float _654;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _664;
  int _670;
  int _680;
  float _683;
  float _686;
  float _689;
  float _691;
  float _695;
  bool _696;
  float _700;
  float _705;
  float _708;
  float _709;
  float _710;
  float _712;
  bool _713;
  int _716;
  int _718;
  int _720;
  int _721;
  int _743;
  uint _748;
  int _749;
  int _751;
  float _763;
  float _766;
  float _771;
  float _772;
  float _784;
  float _785;
  float4 _788;
  float4 _793;
  float _826;
  float _827;
  float _828;
  float _830;
  int _834;
  uint _839;
  int _840;
  int _842;
  float _854;
  float _857;
  float _862;
  float _863;
  float _867;
  float _877;
  float _878;
  float _910;
  float4 _928;
  float _934;
  float _935;
  float _936;
  float _938;
  float _939;
  float _940;
  float _942;
  float _943;
  float _944;
  float _946;
  float _947;
  float _948;
  float _960;
  float _963;
  float _964;
  float _970;
  float _973;
  bool _977;
  float _981;
  float _990;
  int __loop_jump_target = -1;
  int _17[4];
  _27 = (int)(SV_GroupID.x) & 15;
  _28 = (uint)((uint)(_27)) >> 2;
  _36 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _37 = _36.x;
  _38 = _36.y;
  _39 = _36.z;
  _40 = _36.w;
  _17[0] = _37;
  _17[1] = _38;
  _17[2] = _39;
  _17[3] = _40;
  _46 = _17[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _50 = select((((int)(SV_GroupID.x) & 16) == 0), _46, ((uint)((uint)(_46)) >> 16));
  _56 = (uint)((uint)((uint)((int)((int)(_27) - (int)((int)(_28) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_50)) << 5)) & 8160));
  _58 = (uint)((uint)((uint)((int)(_28) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_50)) >> 3) & 8160));
  _65 = (((((uint)(__3__36__0__0__g_tileData.Load(int3(((uint)((uint)(_56)) >> 5), ((uint)((uint)(_58)) >> 5), 0)))).x) & 3) == 0);
  _66 = (float)((uint)((uint)(_56)));
  _67 = (float)((uint)((uint)(_58)));
  _71 = _bufferSizeAndInvSize.z;
  _72 = _bufferSizeAndInvSize.w;
  _73 = (_66 + 0.5f) * _71;
  _74 = (_67 + 0.5f) * _72;
  [branch]
  if (!_65) {
    _81 = (!(((__3__36__0__0__g_depth.Load(int3(_56, _58, 0))).x) < 1e-07f));
  } else {
    _81 = false;
  }
  _85 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(_56, _58, 0)))).x) & 127;
  if (!and(_81, (_85 != 10))) {
    _90 = _materialIndex;
    _92 = (_73 * 2.0f) + -1.0f;
    _95 = ((1.0f - _74) * 2.0f) + -1.0f;
    _97 = _invViewProjRelative[0].x;
    _98 = _invViewProjRelative[1].x;
    _99 = _invViewProjRelative[2].x;
    _100 = _invViewProjRelative[3].x;
    _102 = _invViewProjRelative[0].y;
    _103 = _invViewProjRelative[1].y;
    _104 = _invViewProjRelative[2].y;
    _105 = _invViewProjRelative[3].y;
    _107 = _invViewProjRelative[0].z;
    _108 = _invViewProjRelative[1].z;
    _109 = _invViewProjRelative[2].z;
    _110 = _invViewProjRelative[3].z;
    _112 = _invViewProjRelative[0].w;
    _113 = _invViewProjRelative[1].w;
    _114 = _invViewProjRelative[2].w;
    _115 = _invViewProjRelative[3].w;
    _131 = (_115 + _110) + mad(_105, _95, (_100 * _92));
    _132 = ((mad(_102, _95, (_97 * _92)) + _107) + _112) / _131;
    _133 = ((_113 + _108) + mad(_103, _95, (_98 * _92))) / _131;
    _134 = ((_114 + _109) + mad(_104, _95, (_99 * _92))) / _131;
    _136 = rsqrt(dot(float3(_132, _133, _134), float3(_132, _133, _134)));  // [sem: invLength]
    _137 = _136 * _132;
    _138 = _136 * _133;
    _139 = _136 * _134;
    _141 = _earthAxisTilt;
    _142 = _latitude;
    _145 = ((_141 + 90.0f) - _142) * 0.017453292f;
    _146 = sin(_145);
    _147 = cos(_145);
    _149 = _time.w;
    _151 = (_149 * 0.2617994f) + -3.1415927f;
    _152 = sin(_151);
    _153 = cos(_151);
    _154 = 1.0f - _153;
    _155 = _154 * _146;
    _156 = _154 * _147;
    _157 = _152 * _146;
    _158 = _152 * _147;
    _168 = mad((-0.0f - _157), _139, mad(_158, _138, (_153 * _137)));
    _172 = mad((_156 * _146), _139, mad(((_155 * _146) + _153), _138, (-0.0f - (_137 * _158))));
    _175 = mad(((_156 * _147) + _153), _139, mad((_155 * _147), _138, (_157 * _137)));
    _177 = atan(_175 / _168);
    _180 = (_168 < 0.0f);
    _181 = (_168 == 0.0f);
    _182 = (_175 >= 0.0f);
    _183 = (_175 < 0.0f);
    _196 = WaveReadLaneFirst(_90);
    // [sem: bindlessParameters_PostProcessSky_load]
    _203 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._milkyWayTexture;
    _204 = WaveReadLaneFirst(_203);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _211 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_204 < (uint)65000), _204, 0))) + (uint)(0)))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(select(and(_181, _182), 0.75f, select(and(_181, _183), 0.25f, ((select(and(_180, _183), (_177 + -3.1415927f), select(and(_180, _182), (_177 + 3.1415927f), _177)) * 0.15915494f) + 0.5f))), (acos(_172) * 0.31830987f)), 0.0f);
    _221 = (float)((int)((int)(_168 * 2000.0f)));
    _222 = (float)((int)((int)(_172 * 2000.0f)));
    _223 = (float)((int)((int)(_175 * 2000.0f)));
    _236 = frac((sin((_222 * 5.0000002e-05f) + (_221 * 0.0085f)) * 10000.0f) * (abs(sin((_222 * 0.0065f) + (_221 * 0.0005f))) + 0.1f));
    _248 = frac((sin((_236 * 17.0f) + (_223 * 5.0000002e-05f)) * 10000.0f) * (abs(sin(_236 + (_223 * 0.0065f))) + 0.1f));
    _255 = (float)((int)((int)(_168 * 1500.0f)));
    _256 = (float)((int)((int)(_172 * 1500.0f)));
    _257 = (float)((int)((int)(_175 * 1500.0f)));
    _270 = frac((sin((_256 * 6.666667e-05f) + (_255 * 0.011333333f)) * 10000.0f) * (abs(sin((_256 * 0.008666666f) + (_255 * 0.00066666666f))) + 0.1f));
    _282 = frac((sin((_270 * 17.0f) + (_257 * 6.666667e-05f)) * 10000.0f) * (abs(sin(_270 + (_257 * 0.008666666f))) + 0.1f));
    _286 = saturate((_248 + -0.7f) * 3.3333333f) * 1.5f;
    _290 = (_286 * _211.x) + _211.x;
    _291 = (_286 * _211.y) + _211.y;
    _292 = (_286 * _211.z) + _211.z;
    _296 = saturate((_282 + -0.98f) * 50.00005f) * 9.0f;
    _303 = WaveReadLaneFirst(_90);
    // [sem: bindlessParameters_PostProcessSky_load]
    _310 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_303 < (uint)170000), _303, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._milkyWayRatio;
    _311 = WaveReadLaneFirst(_310);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _324 = WaveReadLaneFirst(_90);
    // [sem: bindlessParameters_PostProcessSky_load]
    _331 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_324 < (uint)170000), _324, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._starRatio;
    _332 = WaveReadLaneFirst(_331);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _333 = _332 * ((saturate((_282 + -0.9995f) * 1999.9065f) * 3.0f) + (saturate((_248 + -0.999f) * 1000.0129f) * 0.1f));
    _334 = _333 + (_311 * ((_290 * _296) + _290));
    _335 = _333 + (_311 * ((_291 * _296) + _291));
    _336 = _333 + (_311 * ((_292 * _296) + _292));
    _338 = _sunDirection.x;
    _339 = _sunDirection.y;
    _340 = _sunDirection.z;
    _343 = _sunSizeAngleCosine;
    _345 = select((dot(float3(_137, _138, _139), float3(_338, _339, _340)) > _343), 1.0f, 0.0f);
    _347 = _precomputedAmbient7.x;
    _348 = min(1e+06f, _347);
    _355 = (_345 * (_348 - _334)) + _334;
    _356 = (_345 * (_348 - _335)) + _335;
    _357 = (_345 * (_348 - _336)) + _336;
    _359 = _moonDirection.x;
    _360 = _moonDirection.y;
    _361 = _moonDirection.z;
    _363 = _moonSizeAngle;
    _365 = sin(_363 * 0.017453292f);
    _366 = -0.0f - _359;
    _367 = -0.0f - _360;
    _368 = -0.0f - _361;
    _369 = dot(float3(_137, _138, _139), float3(_137, _138, _139));
    _371 = dot(float3(_366, _367, _368), float3(_137, _138, _139)) * 2.0f;
    _378 = (_371 * _371) - ((_369 * 4.0f) * (dot(float3(_366, _367, _368), float3(_366, _367, _368)) - (_365 * _365)));
    if (!(_378 < 0.0f)) {
      _387 = (((-0.0f - _371) - sqrt(_378)) / (_369 * 2.0f));
    } else {
      _387 = -1.0f;
    }
    if (!(!(_387 >= 0.0f))) {
      _393 = (_387 * _137) - _359;
      _394 = (_387 * _138) - _360;
      _395 = (_387 * _139) - _361;
      _397 = rsqrt(dot(float3(_393, _394, _395), float3(_393, _394, _395)));  // [sem: invLength]
      _402 = (_397 * _393);
      _403 = (_397 * _394);
      _404 = (_397 * _395);
    } else {
      _402 = 0.0f;
      _403 = 0.0f;
      _404 = 0.0f;
    }
    _406 = rsqrt(dot(float3(_359, _360, _361), float3(_359, _360, _361)));  // [sem: invLength]
    _412 = _moonSizeAngleCosine;
    if (dot(float3(_137, _138, _139), float3((_406 * _359), (_406 * _360), (_406 * _361))) > _412) {
      _418 = _moonRight.x;
      _419 = _moonRight.y;
      _420 = _moonRight.z;
      _423 = _moonUp.x;
      _424 = _moonUp.y;
      _425 = _moonUp.z;
      _431 = _precomputedAmbient7.z;
      _434 = (saturate(dot(float3(_402, _403, _404), float3(_338, _339, _340))) * _431);
      _435 = 1.0f;
      _436 = ((dot(float3(_402, _403, _404), float3(_418, _419, _420)) * 0.5f) + 0.5f);
      _437 = ((dot(float3(_402, _403, _404), float3(_423, _424, _425)) * 0.5f) + 0.5f);
    } else {
      _434 = 0.0f;
      _435 = 0.0f;
      _436 = 0.0f;
      _437 = 0.0f;
    }
    _438 = WaveReadLaneFirst(_90);
    // [sem: bindlessParameters_PostProcessSky_load]
    _445 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_438 < (uint)170000), _438, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._moonTexture;
    _446 = WaveReadLaneFirst(_445);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _453 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_446 < (uint)65000), _446, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_436, _437));
    _466 = (((_453.x * _434) - _355) * _435) + _355;
    _467 = (((_453.y * _434) - _356) * _435) + _356;
    _468 = (((_453.z * _434) - _357) * _435) + _357;
    _470 = _time.x;
    _471 = floor(_470);
    if (frac(sqrt(abs(_471 * 0.368417f)) * 3734.4219f) < 0.1f) {
      _479 = _471 + 60.0f;
      _495 = (frac(sin(_479 * 22.037682f) * 435.543f) * 2.0f) + -1.0f;
      _496 = (frac(sin(_479 * 85.16736f) * 435.543f) * 2.0f) + -1.0f;
      _497 = (frac(sin(_479 * 124.43804f) * 435.543f) * 2.0f) + -1.0f;
      _499 = rsqrt(dot(float3(_495, _496, _497), float3(_495, _496, _497)));  // [sem: invLength]
      _500 = _499 * _495;
      _501 = _499 * _496;
      _502 = _497 * _499;
      if (dot(float3(_168, _172, _175), float3(_500, _501, _502)) > 0.99f) {
        _506 = frac(_470);
        _516 = frac(sin(_471 * 22.037682f) * 435.543f);
        _517 = frac(sin(_471 * 85.16736f) * 435.543f);
        _518 = frac(sin(_471 * 124.43804f) * 435.543f);
        _527 = saturate(_506 * 1.5f) * 100.0f;
        _528 = _527 * ((_516 * 0.5f) + -0.25f);
        _529 = _527 * ((_517 * 0.5f) + -0.25f);
        _530 = _527 * ((_518 * 0.5f) + -0.25f);
        _531 = _168 * 100.0f;
        _532 = _172 * 100.0f;
        _535 = (_528 * _532) - (_529 * _531);
        if (!(abs(_535) < 0.05f)) {
          _550 = ((_500 + 0.125f) - (_516 * 0.25f)) * -100.0f;
          _551 = ((_501 + 0.125f) - (_517 * 0.25f)) * -100.0f;
          _555 = ((_550 * _532) - (_551 * _531)) / _535;
          _560 = _555 * _530;
          if (!(abs((_560 + (((_502 + 0.125f) - (_518 * 0.25f)) * 100.0f)) - ((_175 * 100.0f) * (((_529 * _550) - (_528 * _551)) / _535))) > 0.05f)) {
            _571 = dot(float3((_555 * _528), (_555 * _529), _560), float3(_528, _529, _530)) / dot(float3(_528, _529, _530), float3(_528, _529, _530));
            if (and((_571 >= 0.0f), (_571 <= 1.0f))) {
              _576 = _571 * _571;
              _577 = _576 * _576;
              _582 = 1.0f - saturate((_506 + -0.5f) * 2.0f);
              _584 = (_577 * _577) * (_582 * _582);
              _585 = _584 * _584;
              _590 = (_585 + _466);
              _591 = (_585 + _467);
              _592 = (_585 + _468);
            } else {
              _590 = _466;
              _591 = _467;
              _592 = _468;
            }
          } else {
            _590 = _466;
            _591 = _467;
            _592 = _468;
          }
        } else {
          _590 = _466;
          _591 = _467;
          _592 = _468;
        }
      } else {
        _590 = _466;
        _591 = _467;
        _592 = _468;
      }
    } else {
      _590 = _466;
      _591 = _467;
      _592 = _468;
    }
    _609 = 1.0f - (_74 * 2.0f);
    _611 = _invViewProjRelative[0].x;
    _612 = _invViewProjRelative[1].x;
    _613 = _invViewProjRelative[2].x;
    _614 = _invViewProjRelative[3].x;
    _616 = _invViewProjRelative[0].y;
    _617 = _invViewProjRelative[1].y;
    _618 = _invViewProjRelative[2].y;
    _619 = _invViewProjRelative[3].y;
    _621 = _invViewProjRelative[0].z;
    _622 = _invViewProjRelative[1].z;
    _623 = _invViewProjRelative[2].z;
    _624 = _invViewProjRelative[3].z;
    _626 = _invViewProjRelative[0].w;
    _627 = _invViewProjRelative[1].w;
    _628 = _invViewProjRelative[2].w;
    _629 = _invViewProjRelative[3].w;
    _645 = mad(_624, 1e-07f, mad(_619, _609, (_614 * _92))) + _629;
    _646 = (mad(_621, 1e-07f, mad(_616, _609, (_611 * _92))) + _626) / _645;
    _647 = (mad(_622, 1e-07f, mad(_617, _609, (_612 * _92))) + _627) / _645;
    _648 = (mad(_623, 1e-07f, mad(_618, _609, (_613 * _92))) + _628) / _645;
    _654 = sqrt(((_647 * _647) + (_646 * _646)) + (_648 * _648));
    if (_654 > 128.0f) {
      _658 = _nearFarProj.x;
      _659 = _658 * 1e+07f;
      _661 = _bufferSizeAndInvSize.x;
      _662 = _bufferSizeAndInvSize.y;
      _663 = 2.0f / _661;
      _664 = 2.0f / _662;
      [branch]
      if (!_65) {
        _670 = (int)((int)((int)(_56) % (int)(2)) << 1) + (int)(-1);
        _673 = 1;
        _674 = _659;
        _675 = _659;
        _676 = _659;
        _677 = 0;
        _678 = 0;
        _679 = 0;
        while(true) {
          _680 = (int)(_679) * (int)((int)((int)((int)(_58) % (int)(2)) << 1) + (int)(-1));
          _683 = (((float)((int)(_680))) * _664) + _74;
          _686 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_73, _683), 0.0f);  // [sem: _3__36__0__0__g_depthHalf_sampleLod]
          _689 = _nearFarProj.x;
          _691 = _689 / max(1e-07f, _686.x);
          _695 = abs(_691 - _659);
          _696 = (_695 < _676);
          _700 = select(_696, _695, _676);
          // [sem: _3__36__0__0__g_depthHalf_sampleLod]
          _705 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_670))) * _663) + _73), _683), 0.0f);
          _708 = _689 / max(1e-07f, _705.x);
          _709 = min(min(_674, _691), _708);
          _710 = max(max(_675, _691), _708);
          _712 = abs(_708 - _659);
          _713 = (_712 < _700);
          _716 = select(_713, ((int)(uint)((int)(_705.x < 1e-07f))), select(_696, ((int)(uint)((int)(_686.x < 1e-07f))), _673));
          _718 = select(_713, _670, select(_696, 0, _677));
          _720 = select(or(_713, _696), _680, _678);
          _721 = (int)(_679) + (int)(1);
          if (!(_721 == 2)) {
            _673 = _716;
            _674 = _709;
            _675 = _710;
            _676 = select(_713, _712, _700);
            _677 = _718;
            _678 = _720;
            _679 = _721;
            continue;
          }
          break;
          break;
        }
        _727 = _716;
        _728 = _709;
        _729 = _710;
        _730 = ((float)((int)(_718)));
        _731 = ((float)((int)(_720)));
      } else {
        _727 = 1;
        _728 = _659;
        _729 = _659;
        _730 = 0.0f;
        _731 = 0.0f;
      }
      if (!(((_729 - _728) / _729) > ((max(0.0f, (_728 + -20000.0f)) * 0.0001f) + 0.1f))) {
        _743 = _frameNumber.x;
        _748 = (uint)(((_661 * _67) + _66) + ((float)((uint)((uint)(((int)((uint)((uint)(_743)) * (uint)(11))) & 1023)))));
        _749 = (uint)((uint)(_748)) >> 1;
        _751 = (uint)((uint)(_748)) >> 3;
        _763 = (float)((uint)((uint)(_748)));
        _766 = 0.33676624f / sqrt(_763 + -0.3f);
        _771 = ((((float)((uint)((uint)(((int)((uint)((uint)(_749)) * (uint)(-1029531031))) ^ _751)))) * 2.3283064e-10f) + -0.5f) * ((_763 * 0.7548776f) + _766);
        _772 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_749)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _751)))) * 2.3283064e-10f) + -0.5f) * ((_763 * 0.56984025f) + _766);
        _780 = ((-0.5f - floor(_771)) + _771);
        _781 = ((-0.5f - floor(_772)) + _772);
      } else {
        _780 = _730;
        _781 = _731;
      }
      _784 = (_780 * _663) + _73;
      _785 = (_781 * _664) + _74;
      _788 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_784, _785), 0.0f);  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
      _793 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_784, _785), 0.0f);  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
      _818 = (-0.0f - min(0.0f, (-0.0f - _788.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _819 = (-0.0f - min(0.0f, (-0.0f - _788.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _820 = (-0.0f - min(0.0f, (-0.0f - _788.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _821 = (-0.0f - min(0.0f, (-0.0f - _793.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _822 = (-0.0f - min(0.0f, (-0.0f - _793.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _823 = (-0.0f - min(0.0f, (-0.0f - _793.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _824 = ((int)(uint)((int)(_727 == 0)));
    } else {
      _818 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _819 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _820 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _821 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _822 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _823 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _824 = 0;
    }
    _826 = _etcParams.y;
    _827 = _etcParams.z;
    _828 = _etcParams.w;
    _830 = _bufferSizeAndInvSize.x;
    _834 = _frameNumber.x;
    _839 = (uint)(((_830 * _67) + _66) + ((float)((uint)((uint)(((int)((uint)((uint)(_834)) * (uint)(101))) & 1023)))));
    _840 = (uint)((uint)(_839)) >> 1;
    _842 = (uint)((uint)(_839)) >> 3;
    _854 = (float)((uint)((uint)(_839)));
    _857 = 0.33676624f / sqrt(_854 + -0.3f);
    _862 = ((((float)((uint)((uint)(((int)((uint)((uint)(_840)) * (uint)(-1029531031))) ^ _842)))) * 2.3283064e-10f) + -0.5f) * ((_854 * 0.7548776f) + _857);
    _863 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_840)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _842)))) * 2.3283064e-10f) + -0.5f) * ((_854 * 0.56984025f) + _857);
    _867 = (float)((uint)((uint)(_834 & 1023)));
    _877 = max(0.0f, (_828 + -48.0f));
    _878 = max(0.0f, _654);
    if (!(_878 <= 128.0f)) {
      if (!(_877 <= 0.0f)) {
        _899 = ((log2((((_878 + -128.0f) * 0.0078125f) * (exp2(_877 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _899 = 48.0f;
      }
    } else {
      _899 = (log2((_878 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _910 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _928 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min((1.0f - ((((float)((bool)((_830 - (_826 * 4.0f)) > 0.0f))) + 0.5f) / _826)), ((((-0.5f - floor(_862)) + _862) / _826) + _73)), min((1.0f - ((((float)((bool)((_910 - (_827 * 4.0f)) > 0.0f))) + 0.5f) / _827)), ((((-0.5f - floor(_863)) + _863) / _827) + _74)), ((_899 - frac(frac(dot(float2(((_867 * 32.665f) + _66), ((_867 * 11.815f) + _67)), float2(0.06711056f, 0.00583715f))) * 52.982918f)) / _828)), 0.0f);
    _934 = _projToPrevProj[0].x;
    _935 = _projToPrevProj[1].x;
    _936 = _projToPrevProj[3].x;
    _938 = _projToPrevProj[0].y;
    _939 = _projToPrevProj[1].y;
    _940 = _projToPrevProj[3].y;
    _942 = _projToPrevProj[0].z;
    _943 = _projToPrevProj[1].z;
    _944 = _projToPrevProj[3].z;
    _946 = _projToPrevProj[0].w;
    _947 = _projToPrevProj[1].w;
    _948 = _projToPrevProj[3].w;
    _960 = mad(_944, 0.01f, mad(_940, _609, (_936 * _92))) + _948;
    _963 = ((mad(_942, 0.01f, mad(_938, _609, (_934 * _92))) + _946) / _960) - _92;
    _964 = ((mad(_943, 0.01f, mad(_939, _609, (_935 * _92))) + _947) / _960) - _609;
    _970 = dot(float3(_821, _822, _823), float3(0.212671f, 0.71516f, 0.072169f)) * _928.w;
    _973 = saturate(1.0f - (sqrt((_964 * _964) + (_963 * _963)) * 20.0f));  // [sem: expr_sat]
    _977 = (_85 == 10);
    _981 = select(_977, 1.0f, _928.w);
    _990 = _981 * select((_824 != 0), 0.0f, 1.0f);
    __3__38__0__1__g_postProcessUAV[int2(_56, _58)] = float4((((_981 * _818) + select(_977, 0.0f, _928.x)) + ((_821 * (((_591 * 0.33951f) + (_590 * 0.61312f)) + (_592 * 0.04737f))) * _990)), (((_981 * _819) + select(_977, 0.0f, _928.y)) + ((_822 * (((_591 * 0.91636f) + (_590 * 0.0702f)) + (_592 * 0.01345f))) * _990)), (((_981 * _820) + select(_977, 0.0f, _928.z)) + ((_823 * (((_591 * 0.10958f) + (_590 * 0.02062f)) + (_592 * 0.8698f))) * _990)), ((_973 + _970) - (_973 * _970)));
  }
}
