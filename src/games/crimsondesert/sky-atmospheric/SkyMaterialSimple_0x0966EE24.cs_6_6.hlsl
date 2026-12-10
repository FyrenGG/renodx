struct PostProcessSkyStruct {
  uint _moonTexture;
  uint _milkyWayTexture;
  float _milkyWayRatio;
  float _starRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float> __3__36__0__0__g_depth : register(t27, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t31, space36);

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
  float _27;
  float _31;
  float _35;
  int _37;
  float _39;
  float _40;
  float _43;
  float _44;
  float _45;
  float _47;
  float _49;
  float _50;
  float _51;
  float _52;
  float _53;
  float _54;
  float _55;
  float _56;
  float _66;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _84;
  float _86;
  float _87;
  float _88;
  float _89;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  float _111;
  float _112;
  float _113;
  float _116;
  float _123;
  float _125;
  bool _128;
  bool _129;
  bool _130;
  bool _131;
  int _144;
  int _151;
  int _152;
  float4 _159;
  int _163;
  float _170;
  float _171;
  float _172;
  float _173;
  float _174;
  if (!and((!(((__3__36__0__0__g_depth.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0))).x) < 1e-07f)), (((((uint2)(__3__36__0__0__g_stencil.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0)))).x) & 127) != 10))) {
    _27 = _bufferSizeAndInvSize.w;
    _31 = _bufferSizeAndInvSize.z;
    _35 = _postProcessParams.x;
    _37 = _materialIndex;
    _39 = _earthAxisTilt;
    _40 = _latitude;
    _43 = ((_39 + 90.0f) - _40) * 0.017453292f;
    _44 = sin(_43);
    _45 = cos(_43);
    _47 = _time.w;
    _49 = (_47 * 0.2617994f) + -3.1415927f;
    _50 = sin(_49);
    _51 = cos(_49);
    _52 = 1.0f - _51;
    _53 = _52 * _44;
    _54 = _52 * _45;
    _55 = _50 * _44;
    _56 = _50 * _45;
    _66 = (((((float)((uint)(SV_DispatchThreadID.x))) + 0.5f) * 2.0f) * _31) + -1.0f;
    _69 = ((1.0f - ((((float)((uint)(SV_DispatchThreadID.y))) + 0.5f) * _27)) * 2.0f) + -1.0f;
    _71 = _invViewProjRelative[0].x;
    _72 = _invViewProjRelative[1].x;
    _73 = _invViewProjRelative[2].x;
    _74 = _invViewProjRelative[3].x;
    _76 = _invViewProjRelative[0].y;
    _77 = _invViewProjRelative[1].y;
    _78 = _invViewProjRelative[2].y;
    _79 = _invViewProjRelative[3].y;
    _81 = _invViewProjRelative[0].z;
    _82 = _invViewProjRelative[1].z;
    _83 = _invViewProjRelative[2].z;
    _84 = _invViewProjRelative[3].z;
    _86 = _invViewProjRelative[0].w;
    _87 = _invViewProjRelative[1].w;
    _88 = _invViewProjRelative[2].w;
    _89 = _invViewProjRelative[3].w;
    _105 = (_89 + _84) + mad(_79, _69, (_74 * _66));
    _106 = ((mad(_76, _69, (_71 * _66)) + _81) + _86) / _105;
    _107 = ((_87 + _82) + mad(_77, _69, (_72 * _66))) / _105;
    _108 = ((_88 + _83) + mad(_78, _69, (_73 * _66))) / _105;
    _110 = rsqrt(dot(float3(_106, _107, _108), float3(_106, _107, _108)));  // [sem: invLength]
    _111 = _110 * _106;
    _112 = _110 * _107;
    _113 = _110 * _108;
    _116 = mad((-0.0f - _55), _113, mad(_56, _112, (_111 * _51)));
    _123 = mad(((_54 * _45) + _51), _113, mad((_53 * _45), _112, (_111 * _55)));
    _125 = atan(_123 / _116);
    _128 = (_116 < 0.0f);
    _129 = (_116 == 0.0f);
    _130 = (_123 >= 0.0f);
    _131 = (_123 < 0.0f);
    _144 = WaveReadLaneFirst(_37);
    // [sem: bindlessParameters_PostProcessSky_load]
    _151 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._milkyWayTexture;
    _152 = WaveReadLaneFirst(_151);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _159 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_152 < (uint)65000), _152, 0))) + (uint)(0)))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(select(and(_129, _130), 0.75f, select(and(_129, _131), 0.25f, ((select(and(_128, _131), (_125 + -3.1415927f), select(and(_128, _130), (_125 + 3.1415927f), _125)) * 0.15915494f) + 0.5f))), (acos(mad((_54 * _44), _113, mad(((_53 * _44) + _51), _112, (-0.0f - (_56 * _111))))) * 0.31830987f)), 0.0f);
    _163 = WaveReadLaneFirst(_37);
    // [sem: bindlessParameters_PostProcessSky_load]
    _170 = BindlessParameters_PostProcessSky[((int)((uint)((uint)(select(((uint)_163 < (uint)170000), _163, 0))) + (uint)(0)))].BindlessParameters_PostProcessSky._milkyWayRatio;
    _171 = WaveReadLaneFirst(_170);  // [sem: bindlessParameters_PostProcessSky_load_derived]
    _172 = _171 * _159.x;
    _173 = _171 * _159.y;
    _174 = _171 * _159.z;
    __3__38__0__1__g_postProcessUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4((((_172 * 0.61312f) + (_173 * 0.33951f)) + (_174 * 0.04737f)), (((_172 * 0.0702f) + (_173 * 0.91636f)) + (_174 * 0.01345f)), (((_172 * 0.02062f) + (_173 * 0.10958f)) + (_174 * 0.8698f)), _35);
  }
}
