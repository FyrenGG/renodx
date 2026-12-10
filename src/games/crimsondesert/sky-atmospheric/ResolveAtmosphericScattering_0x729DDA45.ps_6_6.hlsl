Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t21, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t40, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t18, space36);

Texture2D<float> __3__36__0__0__g_depthHalfHistory : register(t49, space36);

Texture2D<float4> __3__36__0__0__g_texSkyInscatterHistory : register(t38, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinctionHistory : register(t28, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b4, space35) {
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[4] = { 0, 1, 3, 2 };

struct OutputSignature {
  float4 SV_Target : SV_Target;
  float4 SV_Target_1 : SV_Target1;
};

OutputSignature main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD,
  linear float3 TEXCOORD_1 : TEXCOORD1
) {
  float4 SV_Target;
  float4 SV_Target_1;
  int _17;
  int _18;
  float4 _20;
  float4 _25;
  int _31;
  int _33;
  int _37;
  int _42;
  int _43;
  float _49;
  float _52;
  float _54;
  bool _55;
  int _56;
  int _57;
  float _59;
  float _61;
  float _63;
  float _65;
  float _66;
  float _67;
  float _68;
  float _70;
  float _71;
  float _72;
  float _73;
  float _75;
  float _76;
  float _77;
  float _78;
  float _80;
  float _81;
  float _82;
  float _83;
  float _99;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _112;
  float _113;
  float _114;
  float _116;
  float _117;
  float _118;
  float _130;
  float _135;
  float _136;
  int _147;
  int _148;
  int _149;
  float _150;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _156;
  float _157;
  float _158;
  float _159;
  float _160;
  float _161;
  float _162;
  int _163;
  int _164;
  int _165;
  int _166;
  int _171;
  int _172;
  int _173;
  float _174;
  float _175;
  float _176;
  float _177;
  float _178;
  float _179;
  float _180;
  float _181;
  float _182;
  float _183;
  float _184;
  float _185;
  float _186;
  int _187;
  int _188;
  int _189;
  int _190;
  float _278;
  float _279;
  float _280;
  float _281;
  float _282;
  float _283;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _290;
  int _291;
  int _292;
  int _293;
  int _298;
  int _299;
  int _300;
  float _301;
  float _302;
  float _303;
  float _304;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _310;
  float _311;
  float _312;
  int _313;
  int _314;
  int _315;
  float _325;
  float _385;
  float _386;
  float _387;
  float _388;
  float _389;
  float _390;
  float _406;
  float _407;
  float _408;
  float _409;
  float _410;
  float _411;
  float _435;
  float _436;
  float _437;
  float _438;
  float _439;
  float _440;
  int _168;
  float _194;
  float _195;
  int _206;
  int _207;
  int _209;
  int _213;
  float _221;
  float _224;
  float _226;
  bool _227;
  int _230;
  int _235;
  float4 _237;
  bool _242;
  bool _243;
  int _245;
  float _247;
  float _250;
  bool _256;
  float4 _261;
  int _294;
  float _317;
  bool _318;
  float _327;
  float _329;
  float _330;
  float _331;
  float4 _344;
  float4 _354;
  float4 _366;
  float4 _370;
  float4 _376;
  float4 _380;
  float _415;
  int __loop_jump_target = -1;
  _17 = (int)(SV_Position.x * 0.5f);
  _18 = (int)(SV_Position.y * 0.5f);
  _20 = __3__36__0__0__g_texSkyInscatter.Load(int3(_17, _18, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
  _25 = __3__36__0__0__g_texSkyExtinction.Load(int3(_17, _18, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
  _31 = (int)(uint)((int)(dot(float3(_25.x, _25.y, _25.z), float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f));
  _33 = _frameNumber.x;
  _37 = _global_0[(((int)((uint)((uint)(_33)) + (uint)((uint)(_17)))) & 3)];
  _42 = (int)(SV_Position.x % 2.0f);
  _43 = (int)(SV_Position.y % 2.0f);
  // [sem: _3__36__0__0__g_depthHalf_load]
  _49 = __3__36__0__0__g_depthHalf.Load(int3(((int)((uint)((uint)(_42)) + (uint)((uint)((uint)(_17)) << 1))), ((int)((uint)((uint)(_43)) + (uint)((uint)((uint)(_18)) << 1))), 0));
  _52 = _nearFarProj.x;
  _54 = _52 / max(1e-07f, _49.x);
  _55 = (_49.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _56 = (int)(uint)(_55);
  _57 = _56 ^ 1;
  _59 = (TEXCOORD.x * 2.0f) + -1.0f;
  _61 = 1.0f - (TEXCOORD.y * 2.0f);
  _63 = max(1e-07f, select(_55, 1.0f, _49.x));
  _65 = _invViewProjRelativeNoJitter[0].x;
  _66 = _invViewProjRelativeNoJitter[1].x;
  _67 = _invViewProjRelativeNoJitter[2].x;
  _68 = _invViewProjRelativeNoJitter[3].x;
  _70 = _invViewProjRelativeNoJitter[0].y;
  _71 = _invViewProjRelativeNoJitter[1].y;
  _72 = _invViewProjRelativeNoJitter[2].y;
  _73 = _invViewProjRelativeNoJitter[3].y;
  _75 = _invViewProjRelativeNoJitter[0].z;
  _76 = _invViewProjRelativeNoJitter[1].z;
  _77 = _invViewProjRelativeNoJitter[2].z;
  _78 = _invViewProjRelativeNoJitter[3].z;
  _80 = _invViewProjRelativeNoJitter[0].w;
  _81 = _invViewProjRelativeNoJitter[1].w;
  _82 = _invViewProjRelativeNoJitter[2].w;
  _83 = _invViewProjRelativeNoJitter[3].w;
  _99 = mad(_78, _63, mad(_73, _61, (_68 * _59))) + _83;
  _100 = (mad(_75, _63, mad(_70, _61, (_65 * _59))) + _80) / _99;
  _101 = (mad(_76, _63, mad(_71, _61, (_66 * _59))) + _81) / _99;
  _102 = (mad(_77, _63, mad(_72, _61, (_67 * _59))) + _82) / _99;
  _104 = _viewProjRelativeNoJitterPrev[0].x;
  _105 = _viewProjRelativeNoJitterPrev[1].x;
  _106 = _viewProjRelativeNoJitterPrev[3].x;
  _108 = _viewProjRelativeNoJitterPrev[0].y;
  _109 = _viewProjRelativeNoJitterPrev[1].y;
  _110 = _viewProjRelativeNoJitterPrev[3].y;
  _112 = _viewProjRelativeNoJitterPrev[0].z;
  _113 = _viewProjRelativeNoJitterPrev[1].z;
  _114 = _viewProjRelativeNoJitterPrev[3].z;
  _116 = _viewProjRelativeNoJitterPrev[0].w;
  _117 = _viewProjRelativeNoJitterPrev[1].w;
  _118 = _viewProjRelativeNoJitterPrev[3].w;
  _130 = mad(_114, _102, mad(_110, _101, (_106 * _100))) + _118;
  _135 = (((mad(_112, _102, mad(_108, _101, (_104 * _100))) + _116) / _130) * 0.5f) + 0.5f;
  _136 = 0.5f - (((mad(_113, _102, mad(_109, _101, (_105 * _100))) + _117) / _130) * 0.5f);
  bool __defer_0_145 = false;
  if ((_55) || (sqrt(((_101 * _101) + (_100 * _100)) + (_102 * _102)) > 128.0f)) {
    __defer_0_145 = true;
  } else {
    _298 = _31;
    _299 = _56;
    _300 = _57;
    _301 = _20.x;
    _302 = _20.y;
    _303 = _20.z;
    _304 = _20.x;
    _305 = _20.y;
    _306 = _20.z;
    _307 = _25.x;
    _308 = _25.y;
    _309 = _25.z;
    _310 = _25.x;
    _311 = _25.y;
    _312 = _25.z;
    _313 = _17;
    _314 = _18;
    _315 = 0;
  }
  if (__defer_0_145) {
    _147 = _31;
    _148 = _56;
    _149 = _57;
    _150 = _20.x;
    _151 = _20.y;
    _152 = _20.z;
    _153 = _20.x;
    _154 = _20.y;
    _155 = _20.z;
    _156 = _25.x;
    _157 = _25.y;
    _158 = _25.z;
    _159 = _25.x;
    _160 = _25.y;
    _161 = _25.z;
    _162 = _54;
    _163 = _17;
    _164 = _18;
    _165 = 0;
    _166 = -1;
    while(true) {
      _171 = _147;
      _172 = _148;
      _173 = _149;
      _174 = _150;
      _175 = _151;
      _176 = _152;
      _177 = _153;
      _178 = _154;
      _179 = _155;
      _180 = _156;
      _181 = _157;
      _182 = _158;
      _183 = _159;
      _184 = _160;
      _185 = _161;
      _186 = _162;
      _187 = _163;
      _188 = _164;
      _189 = _165;
      _190 = -1;
      while(true) {
        _278 = _174;
        _279 = _175;
        _280 = _176;
        _281 = _177;
        _282 = _178;
        _283 = _179;
        _284 = _180;
        _285 = _181;
        _286 = _182;
        _287 = _183;
        _288 = _184;
        _289 = _185;
        _290 = _186;
        _291 = _187;
        _292 = _188;
        _293 = _189;
        _194 = _bufferSizeAndInvSize.x;
        _195 = _bufferSizeAndInvSize.y;
        _206 = min((int)(max((int)(((int)((uint)((uint)(_190)) + (uint)((uint)(_17))))), (int)(0))), (int)(((int)((int)((int)(_194 + 0.5f)) / (int)(4)) + (int)(-1))));
        _207 = min((int)(max((int)(((int)((uint)((uint)(_166)) + (uint)((uint)(_18))))), (int)(0))), (int)(((int)((int)((int)(_195 + 0.5f)) / (int)(4)) + (int)(-1))));
        _209 = _frameNumber.x;
        _213 = _global_0[(((int)((uint)((uint)(_209)) + (uint)((uint)(_206)))) & 3)];
        // [sem: _3__36__0__0__g_depthHalf_load]
        _221 = __3__36__0__0__g_depthHalf.Load(int3(((int)((uint)((uint)((int)(_213) % (int)(2))) + (uint)((uint)((uint)(_206)) << 1))), ((int)((uint)((uint)((int)(_213) / (int)(2))) + (uint)((uint)((uint)(_207)) << 1))), 0));
        _224 = _nearFarProj.x;
        _226 = _224 / max(1e-07f, _221.x);
        _227 = (_221.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
        _230 = (int)(uint)((int)(and((_172 != 0), _227)));
        _235 = (((int)(uint)(_227)) ^ 1) & ((int)(uint)((int)(_173 != 0)));
        _237 = __3__36__0__0__g_texSkyExtinction.Load(int3(_206, _207, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
        _242 = (dot(float3(_237.x, _237.y, _237.z), float3(0.212671f, 0.71516f, 0.072169f)) < 0.01f);
        _243 = (_171 != 0);
        _245 = (int)(uint)((int)(and(_243, _242)));
        _247 = max(_54, _226);
        _250 = (_247 - min(_54, _226)) / max(1e-06f, _247);
        if (!and((_250 > 0.1f), (!and(_243, _242)))) {
          _256 = (_250 < _186);
          _261 = __3__36__0__0__g_texSkyInscatter.Load(int3(_206, _207, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
          _278 = min(_174, _261.x);
          _279 = min(_175, _261.y);
          _280 = min(_176, _261.z);
          _281 = max(_177, _261.x);
          _282 = max(_178, _261.y);
          _283 = max(_179, _261.z);
          _284 = min(_180, _237.x);
          _285 = min(_181, _237.y);
          _286 = min(_182, _237.z);
          _287 = max(_183, _237.x);
          _288 = max(_184, _237.y);
          _289 = max(_185, _237.z);
          _290 = select(_256, _250, _186);
          _291 = select(_256, _206, _187);
          _292 = select(_256, _207, _188);
          _293 = 1;
        } else {
          _278 = _174;
          _279 = _175;
          _280 = _176;
          _281 = _177;
          _282 = _178;
          _283 = _179;
          _284 = _180;
          _285 = _181;
          _286 = _182;
          _287 = _183;
          _288 = _184;
          _289 = _185;
          _290 = _186;
          _291 = _187;
          _292 = _188;
          _293 = _189;
        }
        _294 = (int)(_190) + (int)(1);
        if (!(_294 == 2)) {
          _171 = _245;
          _172 = _230;
          _173 = _235;
          _174 = _278;
          _175 = _279;
          _176 = _280;
          _177 = _281;
          _178 = _282;
          _179 = _283;
          _180 = _284;
          _181 = _285;
          _182 = _286;
          _183 = _287;
          _184 = _288;
          _185 = _289;
          _186 = _290;
          _187 = _291;
          _188 = _292;
          _189 = _293;
          _190 = _294;
          continue;
        }
        break;
        break;
      }
      _168 = (int)(_166) + (int)(1);
      if (!(_168 == 2)) {
        _147 = _245;
        _148 = _230;
        _149 = _235;
        _150 = _278;
        _151 = _279;
        _152 = _280;
        _153 = _281;
        _154 = _282;
        _155 = _283;
        _156 = _284;
        _157 = _285;
        _158 = _286;
        _159 = _287;
        _160 = _288;
        _161 = _289;
        _162 = _290;
        _163 = _291;
        _164 = _292;
        _165 = _293;
        _166 = _168;
        continue;
      }
      _298 = _245;
      _299 = _230;
      _300 = _235;
      _301 = _278;
      _302 = _279;
      _303 = _280;
      _304 = _281;
      _305 = _282;
      _306 = _283;
      _307 = _284;
      _308 = _285;
      _309 = _286;
      _310 = _287;
      _311 = _288;
      _312 = _289;
      _313 = _291;
      _314 = _292;
      _315 = _293;
      break;
    }
  }
  _317 = _temporalReprojectionParams.w;
  _318 = (_317 > 0.5f);
  if (!_318) {
    _325 = ((__3__36__0__0__g_depthHalfHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f)).x);
  } else {
    _325 = _49.x;
  }
  _327 = _nearFarProj.x;
  _329 = _327 / max(1e-07f, _325);
  _330 = min(_54, _329);
  _331 = max(_54, _329);
  bool __defer_324_358 = false;
  if (!(_298 == 0) || ((_298 == 0) && (!(or((((_331 - _330) / _331) > ((max(0.0f, (_330 + -20000.0f)) * 0.0001f) + 0.1f)), _318))))) {
    __defer_324_358 = true;
  } else {
    _344 = __3__36__0__0__g_texSkyInscatter.Load(int3(_313, _314, 0));  // [sem: _3__36__0__0__g_texSkyInscatter_load]
    if (!and((_315 == 0), (_55 ^ (_325 < 1e-07f)))) {
      _354 = __3__36__0__0__g_texSkyExtinction.Load(int3(_313, _314, 0));  // [sem: _3__36__0__0__g_texSkyExtinction_load]
      _435 = _344.x;  // [sem: blended]
      _436 = _344.y;  // [sem: blended]
      _437 = _344.z;  // [sem: blended]
      _438 = _354.x;  // [sem: blended]
      _439 = _354.y;  // [sem: blended]
      _440 = _354.z;  // [sem: blended]
    } else {
      _435 = _344.x;  // [sem: blended]
      _436 = _344.y;  // [sem: blended]
      _437 = _344.z;  // [sem: blended]
      _438 = 0.0f;  // [sem: blended]
      _439 = 0.0f;  // [sem: blended]
      _440 = 0.0f;  // [sem: blended]
    }
  }
  if (__defer_324_358) {
    if (((int)((int)(_299) | (int)(_298)) | (int)(_300)) == 0) {
      // [sem: _3__36__0__0__g_texSkyInscatterHistory_sampleLod]
      _376 = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f);
      // [sem: _3__36__0__0__g_texSkyExtinctionHistory_sampleLod]
      _380 = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_135, _136), 0.0f);
      _385 = _380.x;
      _386 = _380.y;
      _387 = _380.z;
      _388 = _376.x;
      _389 = _376.y;
      _390 = _376.z;
    } else {
      // [sem: _3__36__0__0__g_texSkyInscatterHistory_sampleLod]
      _366 = __3__36__0__0__g_texSkyInscatterHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_135, _136), 0.0f);
      // [sem: _3__36__0__0__g_texSkyExtinctionHistory_sampleLod]
      _370 = __3__36__0__0__g_texSkyExtinctionHistory.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_135, _136), 0.0f);
      _385 = _370.x;
      _386 = _370.y;
      _387 = _370.z;
      _388 = _366.x;
      _389 = _366.y;
      _390 = _366.z;
    }
    if (!(_315 == 0)) {
      _406 = min(max(_388, _301), _304);
      _407 = min(max(_389, _302), _305);
      _408 = min(max(_390, _303), _306);
      _409 = min(max(_385, _307), _310);
      _410 = min(max(_386, _308), _311);
      _411 = min(max(_387, _309), _312);
    } else {
      _406 = _388;
      _407 = _389;
      _408 = _390;
      _409 = _385;
      _410 = _386;
      _411 = _387;
    }
    _415 = select(or((((int)(_37) % (int)(2)) != _42), (((int)(_37) / (int)(2)) != _43)), 1.0f, 0.8f);
    _435 = (lerp(_20.x, _406, _415));  // [sem: blended]
    _436 = (lerp(_20.y, _407, _415));  // [sem: blended]
    _437 = (lerp(_20.z, _408, _415));  // [sem: blended]
    _438 = (lerp(_25.x, _409, _415));  // [sem: blended]
    _439 = (lerp(_25.y, _410, _415));  // [sem: blended]
    _440 = (lerp(_25.z, _411, _415));  // [sem: blended]
  }
  SV_Target.x = _435;
  SV_Target.y = _436;
  SV_Target.z = _437;
  SV_Target.w = 1.0f;
  SV_Target_1.x = _438;
  SV_Target_1.y = _439;
  SV_Target_1.z = _440;
  SV_Target_1.w = 0.0f;
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
