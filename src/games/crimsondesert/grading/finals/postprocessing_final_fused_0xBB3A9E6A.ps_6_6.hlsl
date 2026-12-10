Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _16;
  float _82;
  float _83;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _125;
  float _126;
  float _170;
  float _171;
  float _172;
  float _367;
  float _403;
  float _414;
  float _745;
  float _781;
  float _792;
  float _1130;
  float _1166;
  float _1177;
  float _1372;
  float _1549;
  float _1585;
  float _1596;
  float _1787;
  float _1788;
  float _1789;
  float _1890;
  float _1912;
  float _1913;
  float _1914;
  float _20;
  float _21;
  float _22;
  float _25;
  float _26;
  float _27;
  float _28;
  float _29;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _107;
  float _128;
  float _135;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _174;
  float _177;
  float _178;
  float _197;
  float _198;
  float _199;
  float _201;
  float _202;
  float _203;
  float _205;
  float _206;
  float _207;
  float _208;
  float _210;
  float _212;
  float _226;
  float _227;
  float _228;
  float _229;
  float _230;
  float _237;
  float _240;
  float _241;
  float _244;
  float _247;
  float _250;
  float _253;
  float _256;
  float _259;
  float _260;
  float _264;
  float _265;
  float _266;
  float _275;
  float _291;
  float _292;
  float _293;
  float _307;
  float _308;
  float _309;
  float _312;
  float _315;
  float _318;
  float _322;
  float _327;
  float _340;
  float _341;
  float _342;
  float _343;
  float _347;
  float _358;
  float _368;
  float _369;
  float _370;
  float _371;
  float _378;
  float _381;
  float _383;
  bool _386;
  bool _387;
  bool _388;
  bool _389;
  float _398;
  float _405;
  float _418;
  float _422;
  float _428;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _446;
  float _448;
  float _450;
  float _452;
  float _489;
  float _490;
  float _491;
  float _507;
  float _508;
  float _509;
  float _531;
  float _532;
  float _533;
  float _549;
  float _550;
  float _551;
  float _564;
  float _565;
  float _566;
  float _568;
  float _569;
  float _570;
  float _571;
  float _605;
  float _606;
  float _607;
  float _608;
  float _615;
  float _618;
  float _619;
  float _622;
  float _625;
  float _628;
  float _631;
  float _634;
  float _637;
  float _638;
  float _642;
  float _643;
  float _644;
  float _653;
  float _669;
  float _670;
  float _671;
  float _685;
  float _686;
  float _687;
  float _690;
  float _693;
  float _696;
  float _700;
  float _705;
  float _718;
  float _719;
  float _720;
  float _721;
  float _725;
  float _736;
  float _746;
  float _747;
  float _748;
  float _749;
  float _756;
  float _759;
  float _761;
  bool _764;
  bool _765;
  bool _766;
  bool _767;
  float _776;
  float _783;
  float _796;
  float _800;
  float _806;
  float _819;
  float _820;
  float _821;
  float _822;
  float _823;
  float _824;
  float _826;
  float _828;
  float _830;
  float _867;
  float _868;
  float _869;
  float _885;
  float _886;
  float _887;
  float _909;
  float _910;
  float _911;
  float _927;
  float _928;
  float _929;
  float _948;
  float _952;
  float _953;
  float _954;
  float _955;
  float _956;
  float _990;
  float _991;
  float _992;
  float _993;
  float _1000;
  float _1003;
  float _1004;
  float _1007;
  float _1010;
  float _1013;
  float _1016;
  float _1019;
  float _1022;
  float _1023;
  float _1027;
  float _1028;
  float _1029;
  float _1038;
  float _1054;
  float _1055;
  float _1056;
  float _1070;
  float _1071;
  float _1072;
  float _1075;
  float _1078;
  float _1081;
  float _1085;
  float _1090;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1110;
  float _1121;
  float _1131;
  float _1132;
  float _1133;
  float _1134;
  float _1141;
  float _1144;
  float _1146;
  bool _1149;
  bool _1150;
  bool _1151;
  bool _1152;
  float _1161;
  float _1168;
  float _1181;
  float _1185;
  float _1191;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1211;
  float _1213;
  float _1215;
  float _1252;
  float _1253;
  float _1254;
  float _1270;
  float _1271;
  float _1272;
  float _1294;
  float _1295;
  float _1296;
  float _1312;
  float _1313;
  float _1314;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1338;
  float _1345;
  float _1346;
  float _1347;
  float _1349;
  float _1361;
  float _1363;
  float _1373;
  float _1374;
  float _1375;
  float _1409;
  float _1410;
  float _1411;
  float _1412;
  float _1419;
  float _1422;
  float _1423;
  float _1426;
  float _1429;
  float _1432;
  float _1435;
  float _1438;
  float _1441;
  float _1442;
  float _1446;
  float _1447;
  float _1448;
  float _1457;
  float _1473;
  float _1474;
  float _1475;
  float _1489;
  float _1490;
  float _1491;
  float _1494;
  float _1497;
  float _1500;
  float _1504;
  float _1509;
  float _1522;
  float _1523;
  float _1524;
  float _1525;
  float _1529;
  float _1540;
  float _1550;
  float _1551;
  float _1552;
  float _1553;
  float _1560;
  float _1563;
  float _1565;
  bool _1568;
  bool _1569;
  bool _1570;
  bool _1571;
  float _1580;
  float _1587;
  float _1600;
  float _1604;
  float _1610;
  float _1623;
  float _1624;
  float _1625;
  float _1626;
  float _1627;
  float _1628;
  float _1630;
  float _1632;
  float _1634;
  float _1671;
  float _1672;
  float _1673;
  float _1689;
  float _1690;
  float _1691;
  float _1713;
  float _1714;
  float _1715;
  float _1731;
  float _1732;
  float _1733;
  float _1756;
  float _1758;
  float _1762;
  float _1763;
  float _1764;
  float _1765;
  float _1767;
  float _1770;
  float _1790;
  float _1791;
  float _1795;
  float _1799;
  float _1800;
  float _1801;
  float _1802;
  float _1804;
  float _1805;
  float _1806;
  float _1808;
  float _1809;
  float _1810;
  float _1812;
  float _1813;
  float _1814;
  float _1827;
  float _1832;
  float _1843;
  float _1844;
  float _1845;
  float _1847;
  float _1848;
  float _1849;
  float _1851;
  float _1852;
  float _1853;
  float _1855;
  float _1856;
  float _1857;
  float _1859;
  float _1860;
  float _1861;
  float _1873;
  float _1876;
  float _1877;
  float _1878;
  float _1879;
  float _1893;
  float _1894;
  float _1898;
  float _1903;
  float _1907;
  _16 = _postProcessParams1.z;
  if (_16 > 0.0f) {
    _20 = _screenSizeAndInvSize.y;
    _21 = _screenSizeAndInvSize.z;
    _22 = _postProcessParams1.x;
    _25 = ((_22 * 0.5f) * _20) * _21;
    _26 = _postProcessParams1.y;
    _27 = _26 * -0.5f;
    _28 = _screenSizeAndInvSize.w;
    _29 = _postProcessParams1.w;
    [branch]
    if (_29 > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_21 * 4.0f)), 0.0f), max((abs(_27) - (_28 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _21), (1.0f - _21));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _28), (1.0f - _28));
    } else {
      _61 = 1.0f - (_21 * 2.0f);
      _62 = 1.0f - (_28 * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _21) - _25) / _61))) * _61) + _21);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _28) / _62))) * _62) + _28);
    }
    _86 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_82, _83), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _100 = _82;
    _101 = _83;
    _102 = _86.x;
    _103 = _86.y;
    _104 = _86.z;
    _105 = _86.w;
  } else {
    _94 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _100 = TEXCOORD.x;
    _101 = TEXCOORD.y;
    _102 = _94.x;
    _103 = _94.y;
    _104 = _94.z;
    _105 = _94.w;
  }
  _107 = _postProcessParams.w;
  if (_107 > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_107 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_107 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  _128 = _slopeParams.w;
  if (_128 > 0.0f) {
    _135 = _time.x;
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _135;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _128) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _174 = _exposure0.x;
  _177 = _userImageAdjust.z;
  _178 = (_174 * 0.65f) * _177;
  _197 = _slopeParams.x;
  _198 = _slopeParams.y;
  _199 = _slopeParams.z;
  _201 = _offsetParams.x;
  _202 = _offsetParams.y;
  _203 = _offsetParams.z;
  _205 = _powerParams.x;
  _206 = _powerParams.y;
  _207 = _powerParams.z;
  _208 = _178 * _197;
  _210 = _178 * _198;
  _212 = _178 * _199;
  _226 = exp2(log2(max(0.0f, (_201 + (_208 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _205);
  _227 = exp2(log2(max(0.0f, (_202 + (_210 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _206);
  _228 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _203))) * _207);
  _229 = _powerParams.w;
  _230 = dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f));
  _237 = ((_226 - _230) * _229) + _230;
  _240 = (lerp(_230, _227, _229)) * 3.0f;  // [sem: blended]
  _241 = (lerp(_230, _228, _229)) * 3.0f;  // [sem: blended]
  _244 = mad(-1.7106533e-05f, _241, mad(0.00040110573f, _240, (_237 * 3.0009599f)));
  _247 = mad(-2.34209e-05f, _241, mad(0.9997657f, _240, (_237 * -6.0908147e-05f)));
  _250 = mad(1.0005832f, _241, mad(8.34018e-05f, _240, (_237 * 4.855916e-05f)));
  _253 = mad(0.04736635f, _250, mad(0.33951214f, _247, (_244 * 0.61319155f)));
  _256 = mad(0.013450007f, _250, mad(0.91633576f, _247, (_244 * 0.07020692f)));
  _259 = mad(0.8696068f, _250, mad(0.1095673f, _247, (_244 * 0.020618873f)));
  _260 = dot(float3(_253, _256, _259), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _264 = (_253 / _260) + -1.0f;
  _265 = (_256 / _260) + -1.0f;
  _266 = (_259 / _260) + -1.0f;
  _275 = (1.0f - exp2((_260 * _260) * -4.0f)) * (1.0f - exp2(dot(float3(_264, _265, _266), float3(_264, _265, _266)) * -4.0f));
  _291 = ((mad(-0.06368284f, _259, mad(-0.3292913f, _256, (_253 * 1.3704128f))) - _253) * _275) + _253;
  _292 = ((mad(-0.010861567f, _259, mad(1.0970908f, _256, (_253 * -0.08343426f))) - _256) * _275) + _256;
  _293 = ((mad(1.2036945f, _259, mad(-0.098625645f, _256, (_253 * -0.02579326f))) - _259) * _275) + _259;
  _307 = ((mad(0.061360642f, _293, mad(-4.5401976e-09f, _292, (_291 * 0.9386394f))) - _291) * 0.6f) + _291;
  _308 = ((mad(0.1692059f, _293, mad(0.8307942f, _292, (_291 * 6.775372e-08f))) - _292) * 0.6f) + _292;
  _309 = (mad(-2.3283064e-10f, _292, (_291 * -9.313226e-10f)) * 0.6f) + _293;
  _312 = mad(0.16386905f, _309, mad(0.14067869f, _308, (_307 * 0.6954522f)));
  _315 = mad(0.095534325f, _309, mad(0.8596711f, _308, (_307 * 0.04479458f)));
  _318 = mad(1.0015007f, _309, mad(0.00402521f, _308, (_307 * -0.005525883f)));
  _322 = max(max(_312, _315), _318);
  _327 = (max(_322, 1e-10f) - max(min(min(_312, _315), _318), 1e-10f)) / max(_322, 0.01f);
  _340 = ((_315 + _312) + _318) + (sqrt((((_318 - _315) * _318) + ((_315 - _312) * _315)) + ((_312 - _318) * _312)) * 1.75f);
  _341 = _340 * 0.33333334f;
  _342 = _327 + -0.4f;
  _343 = _342 * 5.0f;
  _347 = max((1.0f - abs(_342 * 2.5f)), 0.0f);
  _358 = ((((float)((int)((int)((int)(uint)((int)(_343 > 0.0f))) - (int)((int)(uint)((int)(_343 < 0.0f)))))) * (1.0f - (_347 * _347))) + 1.0f) * 0.025f;
  if (!(_341 <= 0.053333335f)) {
    if (!(_341 >= 0.16f)) {
      _367 = (((0.24f / _340) + -0.5f) * _358);
    } else {
      _367 = 0.0f;
    }
  } else {
    _367 = _358;
  }
  _368 = _367 + 1.0f;
  _369 = _368 * _312;
  _370 = _368 * _315;
  _371 = _368 * _318;
  if (!and((_369 == _370), (_370 == _371))) {
    _378 = ((_369 * 2.0f) - _370) - _371;
    _381 = ((_315 - _318) * 1.7320508f) * _368;
    _383 = atan(_381 / _378);
    _386 = (_378 < 0.0f);
    _387 = (_378 == 0.0f);
    _388 = (_381 >= 0.0f);
    _389 = (_381 < 0.0f);
    _398 = select(and(_388, _387), 90.0f, select(and(_389, _387), -90.0f, (select(and(_389, _386), (_383 + -3.1415927f), select(and(_388, _386), (_383 + 3.1415927f), _383)) * 57.295776f)));
    if (_398 < 0.0f) {
      _403 = (_398 + 360.0f);
    } else {
      _403 = _398;
    }
  } else {
    _403 = 0.0f;
  }
  _405 = min(max(_403, 0.0f), 360.0f);
  if (_405 < -180.0f) {
    _414 = (_405 + 360.0f);
  } else {
    if (_405 > 180.0f) {
      _414 = (_405 + -360.0f);
    } else {
      _414 = _405;
    }
  }
  _418 = saturate(1.0f - abs(_414 * 0.014814815f));  // [sem: expr_sat]
  _422 = (_418 * _418) * (3.0f - (_418 * 2.0f));
  _428 = ((_422 * _422) * ((_327 * 0.18f) * (0.03f - _369))) + _369;
  _441 = log2(max(0.0f, mad(-0.21492857f, _371, mad(-0.23651075f, _370, (_428 * 1.4514393f)))));
  _442 = log2(max(0.0f, mad(-0.09967592f, _371, mad(1.1762297f, _370, (_428 * -0.07655378f)))));
  _443 = log2(max(0.0f, mad(0.9977163f, _371, mad(-0.0060324497f, _370, (_428 * 0.008316148f)))));
  _444 = _441 * 0.30103f;
  _445 = _442 * 0.30103f;
  _446 = _443 * 0.30103f;
  _448 = (_441 * 0.2739373f) + 0.7790625f;
  _450 = (_442 * 0.2739373f) + 0.7790625f;
  _452 = (_443 * 0.2739373f) + 0.7790625f;
  _489 = select((_444 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_441 * 1.43712f)) + 1.0f)), _448);
  _490 = select((_445 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_442 * 1.43712f)) + 1.0f)), _450);
  _491 = select((_446 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_443 * 1.43712f)) + 1.0f)), _452);
  _507 = 1.0f - saturate(-0.78987026f - (_441 * 0.9446112f));
  _508 = 1.0f - saturate(-0.78987026f - (_442 * 0.9446112f));
  _509 = 1.0f - saturate(-0.78987026f - (_443 * 0.9446112f));
  _531 = max(0.0f, ((((_507 * _507) * (select((_444 > -0.57039833f), (1.04f - (1.56f / (exp2((_441 * 1.013354f) + 1.9201254f) + 1.0f))), _448) - _489)) * (3.0f - (_507 * 2.0f))) + _489));
  _532 = max(0.0f, ((((_508 * _508) * (select((_445 > -0.57039833f), (1.04f - (1.56f / (exp2((_442 * 1.013354f) + 1.9201254f) + 1.0f))), _450) - _490)) * (3.0f - (_508 * 2.0f))) + _490));
  _533 = max(0.0f, ((((_509 * _509) * (select((_446 > -0.57039833f), (1.04f - (1.56f / (exp2((_443 * 1.013354f) + 1.9201254f) + 1.0f))), _452) - _491)) * (3.0f - (_509 * 2.0f))) + _491));
  _549 = ((mad(-0.06537104f, _533, mad(1.4518155e-06f, _532, (_531 * 1.0653747f))) - _531) * 0.6f) + _531;
  _550 = ((mad(-0.2036677f, _533, mad(1.2036635f, _532, (_531 * -2.5716145e-07f))) - _532) * 0.6f) + _532;
  _551 = ((mad(0.99999964f, _533, mad(2.0954758e-08f, _532, (_531 * 1.8626451e-08f))) - _533) * 0.6f) + _533;
  _564 = saturate(max(0.0f, mad(-0.08325848f, _551, mad(-0.6217906f, _550, (_549 * 1.7050515f)))));  // [sem: expr_sat]
  _565 = saturate(max(0.0f, mad(-0.010548528f, _551, mad(1.1408027f, _550, (_549 * -0.13025719f)))));  // [sem: expr_sat]
  _566 = saturate(max(0.0f, mad(1.1529719f, _551, mad(-0.12896876f, _550, (_549 * -0.024003278f)))));  // [sem: expr_sat]
  _568 = _localToneMappingParams.x;
  _569 = _568 * _170;
  _570 = _568 * _171;
  _571 = _568 * _172;
  _605 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_569 * 1.70505f) - (_570 * 0.62179f)) - (_571 * 0.08326f)))) + _201))) * _205);
  _606 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_570 * 1.1408f) - (_569 * 0.13026f)) - (_571 * 0.01055f)))) + _202))) * _206);
  _607 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_569 * -0.024f) - (_570 * 0.12897f)) + (_571 * 1.15297f)))) + _203))) * _207);
  _608 = dot(float3(_605, _606, _607), float3(0.212671f, 0.71516f, 0.072169f));
  _615 = ((_605 - _608) * _229) + _608;
  _618 = (lerp(_608, _606, _229)) * 3.0f;  // [sem: blended]
  _619 = (lerp(_608, _607, _229)) * 3.0f;  // [sem: blended]
  _622 = mad(-1.7106533e-05f, _619, mad(0.00040110573f, _618, (_615 * 3.0009599f)));
  _625 = mad(-2.34209e-05f, _619, mad(0.9997657f, _618, (_615 * -6.0908147e-05f)));
  _628 = mad(1.0005832f, _619, mad(8.34018e-05f, _618, (_615 * 4.855916e-05f)));
  _631 = mad(0.04736635f, _628, mad(0.33951214f, _625, (_622 * 0.61319155f)));
  _634 = mad(0.013450007f, _628, mad(0.91633576f, _625, (_622 * 0.07020692f)));
  _637 = mad(0.8696068f, _628, mad(0.1095673f, _625, (_622 * 0.020618873f)));
  _638 = dot(float3(_631, _634, _637), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _642 = (_631 / _638) + -1.0f;
  _643 = (_634 / _638) + -1.0f;
  _644 = (_637 / _638) + -1.0f;
  _653 = (1.0f - exp2((_638 * _638) * -4.0f)) * (1.0f - exp2(dot(float3(_642, _643, _644), float3(_642, _643, _644)) * -4.0f));
  _669 = ((mad(-0.06368284f, _637, mad(-0.3292913f, _634, (_631 * 1.3704128f))) - _631) * _653) + _631;
  _670 = ((mad(-0.010861567f, _637, mad(1.0970908f, _634, (_631 * -0.08343426f))) - _634) * _653) + _634;
  _671 = ((mad(1.2036945f, _637, mad(-0.098625645f, _634, (_631 * -0.02579326f))) - _637) * _653) + _637;
  _685 = ((mad(0.061360642f, _671, mad(-4.5401976e-09f, _670, (_669 * 0.9386394f))) - _669) * 0.6f) + _669;
  _686 = ((mad(0.1692059f, _671, mad(0.8307942f, _670, (_669 * 6.775372e-08f))) - _670) * 0.6f) + _670;
  _687 = (mad(-2.3283064e-10f, _670, (_669 * -9.313226e-10f)) * 0.6f) + _671;
  _690 = mad(0.16386905f, _687, mad(0.14067869f, _686, (_685 * 0.6954522f)));
  _693 = mad(0.095534325f, _687, mad(0.8596711f, _686, (_685 * 0.04479458f)));
  _696 = mad(1.0015007f, _687, mad(0.00402521f, _686, (_685 * -0.005525883f)));
  _700 = max(max(_690, _693), _696);
  _705 = (max(_700, 1e-10f) - max(min(min(_690, _693), _696), 1e-10f)) / max(_700, 0.01f);
  _718 = ((_693 + _690) + _696) + (sqrt((((_696 - _693) * _696) + ((_693 - _690) * _693)) + ((_690 - _696) * _690)) * 1.75f);
  _719 = _718 * 0.33333334f;
  _720 = _705 + -0.4f;
  _721 = _720 * 5.0f;
  _725 = max((1.0f - abs(_720 * 2.5f)), 0.0f);
  _736 = ((((float)((int)((int)((int)(uint)((int)(_721 > 0.0f))) - (int)((int)(uint)((int)(_721 < 0.0f)))))) * (1.0f - (_725 * _725))) + 1.0f) * 0.025f;
  if (!(_719 <= 0.053333335f)) {
    if (!(_719 >= 0.16f)) {
      _745 = (((0.24f / _718) + -0.5f) * _736);
    } else {
      _745 = 0.0f;
    }
  } else {
    _745 = _736;
  }
  _746 = _745 + 1.0f;
  _747 = _746 * _690;
  _748 = _746 * _693;
  _749 = _746 * _696;
  if (!and((_747 == _748), (_748 == _749))) {
    _756 = ((_747 * 2.0f) - _748) - _749;
    _759 = ((_693 - _696) * 1.7320508f) * _746;
    _761 = atan(_759 / _756);
    _764 = (_756 < 0.0f);
    _765 = (_756 == 0.0f);
    _766 = (_759 >= 0.0f);
    _767 = (_759 < 0.0f);
    _776 = select(and(_766, _765), 90.0f, select(and(_767, _765), -90.0f, (select(and(_767, _764), (_761 + -3.1415927f), select(and(_766, _764), (_761 + 3.1415927f), _761)) * 57.295776f)));
    if (_776 < 0.0f) {
      _781 = (_776 + 360.0f);
    } else {
      _781 = _776;
    }
  } else {
    _781 = 0.0f;
  }
  _783 = min(max(_781, 0.0f), 360.0f);
  if (_783 < -180.0f) {
    _792 = (_783 + 360.0f);
  } else {
    if (_783 > 180.0f) {
      _792 = (_783 + -360.0f);
    } else {
      _792 = _783;
    }
  }
  _796 = saturate(1.0f - abs(_792 * 0.014814815f));  // [sem: expr_sat]
  _800 = (_796 * _796) * (3.0f - (_796 * 2.0f));
  _806 = ((_800 * _800) * ((_705 * 0.18f) * (0.03f - _747))) + _747;
  _819 = log2(max(0.0f, mad(-0.21492857f, _749, mad(-0.23651075f, _748, (_806 * 1.4514393f)))));
  _820 = log2(max(0.0f, mad(-0.09967592f, _749, mad(1.1762297f, _748, (_806 * -0.07655378f)))));
  _821 = log2(max(0.0f, mad(0.9977163f, _749, mad(-0.0060324497f, _748, (_806 * 0.008316148f)))));
  _822 = _819 * 0.30103f;
  _823 = _820 * 0.30103f;
  _824 = _821 * 0.30103f;
  _826 = (_819 * 0.2739373f) + 0.7790625f;
  _828 = (_820 * 0.2739373f) + 0.7790625f;
  _830 = (_821 * 0.2739373f) + 0.7790625f;
  _867 = select((_822 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_819 * 1.43712f)) + 1.0f)), _826);
  _868 = select((_823 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_820 * 1.43712f)) + 1.0f)), _828);
  _869 = select((_824 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_821 * 1.43712f)) + 1.0f)), _830);
  _885 = 1.0f - saturate(-0.78987026f - (_819 * 0.9446112f));
  _886 = 1.0f - saturate(-0.78987026f - (_820 * 0.9446112f));
  _887 = 1.0f - saturate(-0.78987026f - (_821 * 0.9446112f));
  _909 = max(0.0f, ((((_885 * _885) * (select((_822 > -0.57039833f), (1.04f - (1.56f / (exp2((_819 * 1.013354f) + 1.9201254f) + 1.0f))), _826) - _867)) * (3.0f - (_885 * 2.0f))) + _867));
  _910 = max(0.0f, ((((_886 * _886) * (select((_823 > -0.57039833f), (1.04f - (1.56f / (exp2((_820 * 1.013354f) + 1.9201254f) + 1.0f))), _828) - _868)) * (3.0f - (_886 * 2.0f))) + _868));
  _911 = max(0.0f, ((((_887 * _887) * (select((_824 > -0.57039833f), (1.04f - (1.56f / (exp2((_821 * 1.013354f) + 1.9201254f) + 1.0f))), _830) - _869)) * (3.0f - (_887 * 2.0f))) + _869));
  _927 = ((mad(-0.06537104f, _911, mad(1.4518155e-06f, _910, (_909 * 1.0653747f))) - _909) * 0.6f) + _909;
  _928 = ((mad(-0.2036677f, _911, mad(1.2036635f, _910, (_909 * -2.5716145e-07f))) - _910) * 0.6f) + _910;
  _929 = ((mad(0.99999964f, _911, mad(2.0954758e-08f, _910, (_909 * 1.8626451e-08f))) - _911) * 0.6f) + _911;
  _948 = dot(float3(saturate(saturate(max(0.0f, mad(-0.08325848f, _929, mad(-0.6217906f, _928, (_927 * 1.7050515f)))))), saturate(saturate(max(0.0f, mad(-0.010548528f, _929, mad(1.1408027f, _928, (_927 * -0.13025719f)))))), saturate(saturate(max(0.0f, mad(1.1529719f, _929, mad(-0.12896876f, _928, (_927 * -0.024003278f))))))), float3(0.1f, 0.7f, 0.2f));
  _952 = dot(float3(saturate(_564), saturate(_565), saturate(_566)), float3(0.1f, 0.7f, 0.2f));
  _953 = _localToneMappingParams.y;
  _954 = _953 * _170;
  _955 = _953 * _171;
  _956 = _953 * _172;
  _990 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_954 * 1.70505f) - (_955 * 0.62179f)) - (_956 * 0.08326f)))) + _201))) * _205);
  _991 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_955 * 1.1408f) - (_954 * 0.13026f)) - (_956 * 0.01055f)))) + _202))) * _206);
  _992 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_954 * -0.024f) - (_955 * 0.12897f)) + (_956 * 1.15297f)))) + _203))) * _207);
  _993 = dot(float3(_990, _991, _992), float3(0.212671f, 0.71516f, 0.072169f));
  _1000 = ((_990 - _993) * _229) + _993;
  _1003 = (lerp(_993, _991, _229)) * 3.0f;  // [sem: blended]
  _1004 = (lerp(_993, _992, _229)) * 3.0f;  // [sem: blended]
  _1007 = mad(-1.7106533e-05f, _1004, mad(0.00040110573f, _1003, (_1000 * 3.0009599f)));
  _1010 = mad(-2.34209e-05f, _1004, mad(0.9997657f, _1003, (_1000 * -6.0908147e-05f)));
  _1013 = mad(1.0005832f, _1004, mad(8.34018e-05f, _1003, (_1000 * 4.855916e-05f)));
  _1016 = mad(0.04736635f, _1013, mad(0.33951214f, _1010, (_1007 * 0.61319155f)));
  _1019 = mad(0.013450007f, _1013, mad(0.91633576f, _1010, (_1007 * 0.07020692f)));
  _1022 = mad(0.8696068f, _1013, mad(0.1095673f, _1010, (_1007 * 0.020618873f)));
  _1023 = dot(float3(_1016, _1019, _1022), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _1027 = (_1016 / _1023) + -1.0f;
  _1028 = (_1019 / _1023) + -1.0f;
  _1029 = (_1022 / _1023) + -1.0f;
  _1038 = (1.0f - exp2((_1023 * _1023) * -4.0f)) * (1.0f - exp2(dot(float3(_1027, _1028, _1029), float3(_1027, _1028, _1029)) * -4.0f));
  _1054 = ((mad(-0.06368284f, _1022, mad(-0.3292913f, _1019, (_1016 * 1.3704128f))) - _1016) * _1038) + _1016;
  _1055 = ((mad(-0.010861567f, _1022, mad(1.0970908f, _1019, (_1016 * -0.08343426f))) - _1019) * _1038) + _1019;
  _1056 = ((mad(1.2036945f, _1022, mad(-0.098625645f, _1019, (_1016 * -0.02579326f))) - _1022) * _1038) + _1022;
  _1070 = ((mad(0.061360642f, _1056, mad(-4.5401976e-09f, _1055, (_1054 * 0.9386394f))) - _1054) * 0.6f) + _1054;
  _1071 = ((mad(0.1692059f, _1056, mad(0.8307942f, _1055, (_1054 * 6.775372e-08f))) - _1055) * 0.6f) + _1055;
  _1072 = (mad(-2.3283064e-10f, _1055, (_1054 * -9.313226e-10f)) * 0.6f) + _1056;
  _1075 = mad(0.16386905f, _1072, mad(0.14067869f, _1071, (_1070 * 0.6954522f)));
  _1078 = mad(0.095534325f, _1072, mad(0.8596711f, _1071, (_1070 * 0.04479458f)));
  _1081 = mad(1.0015007f, _1072, mad(0.00402521f, _1071, (_1070 * -0.005525883f)));
  _1085 = max(max(_1075, _1078), _1081);
  _1090 = (max(_1085, 1e-10f) - max(min(min(_1075, _1078), _1081), 1e-10f)) / max(_1085, 0.01f);
  _1103 = ((_1078 + _1075) + _1081) + (sqrt((((_1081 - _1078) * _1081) + ((_1078 - _1075) * _1078)) + ((_1075 - _1081) * _1075)) * 1.75f);
  _1104 = _1103 * 0.33333334f;
  _1105 = _1090 + -0.4f;
  _1106 = _1105 * 5.0f;
  _1110 = max((1.0f - abs(_1105 * 2.5f)), 0.0f);
  _1121 = ((((float)((int)((int)((int)(uint)((int)(_1106 > 0.0f))) - (int)((int)(uint)((int)(_1106 < 0.0f)))))) * (1.0f - (_1110 * _1110))) + 1.0f) * 0.025f;
  if (!(_1104 <= 0.053333335f)) {
    if (!(_1104 >= 0.16f)) {
      _1130 = (((0.24f / _1103) + -0.5f) * _1121);
    } else {
      _1130 = 0.0f;
    }
  } else {
    _1130 = _1121;
  }
  _1131 = _1130 + 1.0f;
  _1132 = _1131 * _1075;
  _1133 = _1131 * _1078;
  _1134 = _1131 * _1081;
  if (!and((_1132 == _1133), (_1133 == _1134))) {
    _1141 = ((_1132 * 2.0f) - _1133) - _1134;
    _1144 = ((_1078 - _1081) * 1.7320508f) * _1131;
    _1146 = atan(_1144 / _1141);
    _1149 = (_1141 < 0.0f);
    _1150 = (_1141 == 0.0f);
    _1151 = (_1144 >= 0.0f);
    _1152 = (_1144 < 0.0f);
    _1161 = select(and(_1151, _1150), 90.0f, select(and(_1152, _1150), -90.0f, (select(and(_1152, _1149), (_1146 + -3.1415927f), select(and(_1151, _1149), (_1146 + 3.1415927f), _1146)) * 57.295776f)));
    if (_1161 < 0.0f) {
      _1166 = (_1161 + 360.0f);
    } else {
      _1166 = _1161;
    }
  } else {
    _1166 = 0.0f;
  }
  _1168 = min(max(_1166, 0.0f), 360.0f);
  if (_1168 < -180.0f) {
    _1177 = (_1168 + 360.0f);
  } else {
    if (_1168 > 180.0f) {
      _1177 = (_1168 + -360.0f);
    } else {
      _1177 = _1168;
    }
  }
  _1181 = saturate(1.0f - abs(_1177 * 0.014814815f));  // [sem: expr_sat]
  _1185 = (_1181 * _1181) * (3.0f - (_1181 * 2.0f));
  _1191 = ((_1185 * _1185) * ((_1090 * 0.18f) * (0.03f - _1132))) + _1132;
  _1204 = log2(max(0.0f, mad(-0.21492857f, _1134, mad(-0.23651075f, _1133, (_1191 * 1.4514393f)))));
  _1205 = log2(max(0.0f, mad(-0.09967592f, _1134, mad(1.1762297f, _1133, (_1191 * -0.07655378f)))));
  _1206 = log2(max(0.0f, mad(0.9977163f, _1134, mad(-0.0060324497f, _1133, (_1191 * 0.008316148f)))));
  _1207 = _1204 * 0.30103f;
  _1208 = _1205 * 0.30103f;
  _1209 = _1206 * 0.30103f;
  _1211 = (_1204 * 0.2739373f) + 0.7790625f;
  _1213 = (_1205 * 0.2739373f) + 0.7790625f;
  _1215 = (_1206 * 0.2739373f) + 0.7790625f;
  _1252 = select((_1207 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1204 * 1.43712f)) + 1.0f)), _1211);
  _1253 = select((_1208 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1205 * 1.43712f)) + 1.0f)), _1213);
  _1254 = select((_1209 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1206 * 1.43712f)) + 1.0f)), _1215);
  _1270 = 1.0f - saturate(-0.78987026f - (_1204 * 0.9446112f));
  _1271 = 1.0f - saturate(-0.78987026f - (_1205 * 0.9446112f));
  _1272 = 1.0f - saturate(-0.78987026f - (_1206 * 0.9446112f));
  _1294 = max(0.0f, ((((_1270 * _1270) * (select((_1207 > -0.57039833f), (1.04f - (1.56f / (exp2((_1204 * 1.013354f) + 1.9201254f) + 1.0f))), _1211) - _1252)) * (3.0f - (_1270 * 2.0f))) + _1252));
  _1295 = max(0.0f, ((((_1271 * _1271) * (select((_1208 > -0.57039833f), (1.04f - (1.56f / (exp2((_1205 * 1.013354f) + 1.9201254f) + 1.0f))), _1213) - _1253)) * (3.0f - (_1271 * 2.0f))) + _1253));
  _1296 = max(0.0f, ((((_1272 * _1272) * (select((_1209 > -0.57039833f), (1.04f - (1.56f / (exp2((_1206 * 1.013354f) + 1.9201254f) + 1.0f))), _1215) - _1254)) * (3.0f - (_1272 * 2.0f))) + _1254));
  _1312 = ((mad(-0.06537104f, _1296, mad(1.4518155e-06f, _1295, (_1294 * 1.0653747f))) - _1294) * 0.6f) + _1294;
  _1313 = ((mad(-0.2036677f, _1296, mad(1.2036635f, _1295, (_1294 * -2.5716145e-07f))) - _1295) * 0.6f) + _1295;
  _1314 = ((mad(0.99999964f, _1296, mad(2.0954758e-08f, _1295, (_1294 * 1.8626451e-08f))) - _1296) * 0.6f) + _1296;
  _1333 = dot(float3(saturate(saturate(max(0.0f, mad(-0.08325848f, _1314, mad(-0.6217906f, _1313, (_1312 * 1.7050515f)))))), saturate(saturate(max(0.0f, mad(-0.010548528f, _1314, mad(1.1408027f, _1313, (_1312 * -0.13025719f)))))), saturate(saturate(max(0.0f, mad(1.1529719f, _1314, mad(-0.12896876f, _1313, (_1312 * -0.024003278f))))))), float3(0.1f, 0.7f, 0.2f));
  _1334 = _948 + -0.5f;
  _1335 = _952 + -0.5f;
  _1336 = _1333 + -0.5f;
  _1337 = _localToneMappingParams.z;
  _1338 = _1337 * -0.7213475f;
  _1345 = exp2((_1334 * _1334) * _1338);
  _1346 = exp2((_1335 * _1335) * _1338);
  _1347 = exp2((_1336 * _1336) * _1338);
  _1349 = dot(float3(_1345, _1346, _1347), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _1361 = dot(float3(max(_564, 0.0f), max(_565, 0.0f), max(_566, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _1363 = max(dot(float3(((_1345 / _1349) * _948), ((_1346 / _1349) * _952), ((_1347 / _1349) * _1333)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _1361;
  if (!(_1361 > 0.007f)) {
    _1372 = ((((_1361 * _1361) * 20408.16f) * (_1363 + -1.0f)) + 1.0f);
  } else {
    _1372 = _1363;
  }
  _1373 = _1372 * _170;
  _1374 = _1372 * _171;
  _1375 = _1372 * _172;
  _1409 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_1373 * 1.70505f) - (_1374 * 0.62179f)) - (_1375 * 0.08326f)))) + _201))) * _205);
  _1410 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_1374 * 1.1408f) - (_1373 * 0.13026f)) - (_1375 * 0.01055f)))) + _202))) * _206);
  _1411 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_1373 * -0.024f) - (_1374 * 0.12897f)) + (_1375 * 1.15297f)))) + _203))) * _207);
  _1412 = dot(float3(_1409, _1410, _1411), float3(0.212671f, 0.71516f, 0.072169f));
  _1419 = ((_1409 - _1412) * _229) + _1412;
  _1422 = (lerp(_1412, _1410, _229)) * 3.0f;  // [sem: blended]
  _1423 = (lerp(_1412, _1411, _229)) * 3.0f;  // [sem: blended]
  _1426 = mad(-1.7106533e-05f, _1423, mad(0.00040110573f, _1422, (_1419 * 3.0009599f)));
  _1429 = mad(-2.34209e-05f, _1423, mad(0.9997657f, _1422, (_1419 * -6.0908147e-05f)));
  _1432 = mad(1.0005832f, _1423, mad(8.34018e-05f, _1422, (_1419 * 4.855916e-05f)));
  _1435 = mad(0.04736635f, _1432, mad(0.33951214f, _1429, (_1426 * 0.61319155f)));
  _1438 = mad(0.013450007f, _1432, mad(0.91633576f, _1429, (_1426 * 0.07020692f)));
  _1441 = mad(0.8696068f, _1432, mad(0.1095673f, _1429, (_1426 * 0.020618873f)));
  _1442 = dot(float3(_1435, _1438, _1441), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _1446 = (_1435 / _1442) + -1.0f;
  _1447 = (_1438 / _1442) + -1.0f;
  _1448 = (_1441 / _1442) + -1.0f;
  _1457 = (1.0f - exp2((_1442 * _1442) * -4.0f)) * (1.0f - exp2(dot(float3(_1446, _1447, _1448), float3(_1446, _1447, _1448)) * -4.0f));
  _1473 = ((mad(-0.06368284f, _1441, mad(-0.3292913f, _1438, (_1435 * 1.3704128f))) - _1435) * _1457) + _1435;
  _1474 = ((mad(-0.010861567f, _1441, mad(1.0970908f, _1438, (_1435 * -0.08343426f))) - _1438) * _1457) + _1438;
  _1475 = ((mad(1.2036945f, _1441, mad(-0.098625645f, _1438, (_1435 * -0.02579326f))) - _1441) * _1457) + _1441;
  _1489 = ((mad(0.061360642f, _1475, mad(-4.5401976e-09f, _1474, (_1473 * 0.9386394f))) - _1473) * 0.6f) + _1473;
  _1490 = ((mad(0.1692059f, _1475, mad(0.8307942f, _1474, (_1473 * 6.775372e-08f))) - _1474) * 0.6f) + _1474;
  _1491 = (mad(-2.3283064e-10f, _1474, (_1473 * -9.313226e-10f)) * 0.6f) + _1475;
  _1494 = mad(0.16386905f, _1491, mad(0.14067869f, _1490, (_1489 * 0.6954522f)));
  _1497 = mad(0.095534325f, _1491, mad(0.8596711f, _1490, (_1489 * 0.04479458f)));
  _1500 = mad(1.0015007f, _1491, mad(0.00402521f, _1490, (_1489 * -0.005525883f)));
  _1504 = max(max(_1494, _1497), _1500);
  _1509 = (max(_1504, 1e-10f) - max(min(min(_1494, _1497), _1500), 1e-10f)) / max(_1504, 0.01f);
  _1522 = ((_1497 + _1494) + _1500) + (sqrt((((_1500 - _1497) * _1500) + ((_1497 - _1494) * _1497)) + ((_1494 - _1500) * _1494)) * 1.75f);
  _1523 = _1522 * 0.33333334f;
  _1524 = _1509 + -0.4f;
  _1525 = _1524 * 5.0f;
  _1529 = max((1.0f - abs(_1524 * 2.5f)), 0.0f);
  _1540 = ((((float)((int)((int)((int)(uint)((int)(_1525 > 0.0f))) - (int)((int)(uint)((int)(_1525 < 0.0f)))))) * (1.0f - (_1529 * _1529))) + 1.0f) * 0.025f;
  if (!(_1523 <= 0.053333335f)) {
    if (!(_1523 >= 0.16f)) {
      _1549 = (((0.24f / _1522) + -0.5f) * _1540);
    } else {
      _1549 = 0.0f;
    }
  } else {
    _1549 = _1540;
  }
  _1550 = _1549 + 1.0f;
  _1551 = _1550 * _1494;
  _1552 = _1550 * _1497;
  _1553 = _1550 * _1500;
  if (!and((_1551 == _1552), (_1552 == _1553))) {
    _1560 = ((_1551 * 2.0f) - _1552) - _1553;
    _1563 = ((_1497 - _1500) * 1.7320508f) * _1550;
    _1565 = atan(_1563 / _1560);
    _1568 = (_1560 < 0.0f);
    _1569 = (_1560 == 0.0f);
    _1570 = (_1563 >= 0.0f);
    _1571 = (_1563 < 0.0f);
    _1580 = select(and(_1570, _1569), 90.0f, select(and(_1571, _1569), -90.0f, (select(and(_1571, _1568), (_1565 + -3.1415927f), select(and(_1570, _1568), (_1565 + 3.1415927f), _1565)) * 57.295776f)));
    if (_1580 < 0.0f) {
      _1585 = (_1580 + 360.0f);
    } else {
      _1585 = _1580;
    }
  } else {
    _1585 = 0.0f;
  }
  _1587 = min(max(_1585, 0.0f), 360.0f);
  if (_1587 < -180.0f) {
    _1596 = (_1587 + 360.0f);
  } else {
    if (_1587 > 180.0f) {
      _1596 = (_1587 + -360.0f);
    } else {
      _1596 = _1587;
    }
  }
  _1600 = saturate(1.0f - abs(_1596 * 0.014814815f));  // [sem: expr_sat]
  _1604 = (_1600 * _1600) * (3.0f - (_1600 * 2.0f));
  _1610 = ((_1604 * _1604) * ((_1509 * 0.18f) * (0.03f - _1551))) + _1551;
  _1623 = log2(max(0.0f, mad(-0.21492857f, _1553, mad(-0.23651075f, _1552, (_1610 * 1.4514393f)))));
  _1624 = log2(max(0.0f, mad(-0.09967592f, _1553, mad(1.1762297f, _1552, (_1610 * -0.07655378f)))));
  _1625 = log2(max(0.0f, mad(0.9977163f, _1553, mad(-0.0060324497f, _1552, (_1610 * 0.008316148f)))));
  _1626 = _1623 * 0.30103f;
  _1627 = _1624 * 0.30103f;
  _1628 = _1625 * 0.30103f;
  _1630 = (_1623 * 0.2739373f) + 0.7790625f;
  _1632 = (_1624 * 0.2739373f) + 0.7790625f;
  _1634 = (_1625 * 0.2739373f) + 0.7790625f;
  _1671 = select((_1626 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1623 * 1.43712f)) + 1.0f)), _1630);
  _1672 = select((_1627 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1624 * 1.43712f)) + 1.0f)), _1632);
  _1673 = select((_1628 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1625 * 1.43712f)) + 1.0f)), _1634);
  _1689 = 1.0f - saturate(-0.78987026f - (_1623 * 0.9446112f));
  _1690 = 1.0f - saturate(-0.78987026f - (_1624 * 0.9446112f));
  _1691 = 1.0f - saturate(-0.78987026f - (_1625 * 0.9446112f));
  _1713 = max(0.0f, ((((_1689 * _1689) * (select((_1626 > -0.57039833f), (1.04f - (1.56f / (exp2((_1623 * 1.013354f) + 1.9201254f) + 1.0f))), _1630) - _1671)) * (3.0f - (_1689 * 2.0f))) + _1671));
  _1714 = max(0.0f, ((((_1690 * _1690) * (select((_1627 > -0.57039833f), (1.04f - (1.56f / (exp2((_1624 * 1.013354f) + 1.9201254f) + 1.0f))), _1632) - _1672)) * (3.0f - (_1690 * 2.0f))) + _1672));
  _1715 = max(0.0f, ((((_1691 * _1691) * (select((_1628 > -0.57039833f), (1.04f - (1.56f / (exp2((_1625 * 1.013354f) + 1.9201254f) + 1.0f))), _1634) - _1673)) * (3.0f - (_1691 * 2.0f))) + _1673));
  _1731 = ((mad(-0.06537104f, _1715, mad(1.4518155e-06f, _1714, (_1713 * 1.0653747f))) - _1713) * 0.6f) + _1713;
  _1732 = ((mad(-0.2036677f, _1715, mad(1.2036635f, _1714, (_1713 * -2.5716145e-07f))) - _1714) * 0.6f) + _1714;
  _1733 = ((mad(0.99999964f, _1715, mad(2.0954758e-08f, _1714, (_1713 * 1.8626451e-08f))) - _1715) * 0.6f) + _1715;
  _1756 = _etcParams.w;
  _1758 = 1.0f - abs(_1756);
  _1762 = saturate(_1756);  // [sem: _1756_sat]
  _1763 = (_1758 * saturate(max(saturate(max(0.0f, mad(-0.08325848f, _1733, mad(-0.6217906f, _1732, (_1731 * 1.7050515f))))), 0.0f))) + _1762;
  _1764 = (_1758 * saturate(max(saturate(max(0.0f, mad(-0.010548528f, _1733, mad(1.1408027f, _1732, (_1731 * -0.13025719f))))), 0.0f))) + _1762;
  _1765 = (_1758 * saturate(max(saturate(max(0.0f, mad(1.1529719f, _1733, mad(-0.12896876f, _1732, (_1731 * -0.024003278f))))), 0.0f))) + _1762;
  _1767 = _colorGradingParams.w;
  if (_1767 > 0.0f) {
    _1770 = saturate(_1767);  // [sem: _1767_sat]
    _1787 = (((max(0.0f, (1.0f - _1763)) - _1763) * _1770) + _1763);
    _1788 = (((max(0.0f, (1.0f - _1764)) - _1764) * _1770) + _1764);
    _1789 = (((max(0.0f, (1.0f - _1765)) - _1765) * _1770) + _1765);
  } else {
    _1787 = _1763;
    _1788 = _1764;
    _1789 = _1765;
  }
  _1790 = _userImageAdjust.x;
  _1791 = _userImageAdjust.y;
  _1795 = _1791 + 1.0f;
  _1799 = _1790 + 0.5f;
  _1800 = ((_1787 + -0.5f) * _1795) + _1799;
  _1801 = ((_1788 + -0.5f) * _1795) + _1799;
  _1802 = ((_1789 + -0.5f) * _1795) + _1799;
  _1804 = _colorBlind0.x;
  _1805 = _colorBlind0.y;
  _1806 = _colorBlind0.z;
  _1808 = _colorBlind1.x;
  _1809 = _colorBlind1.y;
  _1810 = _colorBlind1.z;
  _1812 = _colorBlind2.x;
  _1813 = _colorBlind2.y;
  _1814 = _colorBlind2.z;
  _1827 = _userImageAdjust.w;
  _1832 = 2.2f / ((min(max(_1827, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1843 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1844 = TEXCOORD.y * 2.0f;
  _1845 = 1.0f - _1844;
  _1847 = _projToPrevProj[0].x;
  _1848 = _projToPrevProj[1].x;
  _1849 = _projToPrevProj[3].x;
  _1851 = _projToPrevProj[0].y;
  _1852 = _projToPrevProj[1].y;
  _1853 = _projToPrevProj[3].y;
  _1855 = _projToPrevProj[0].z;
  _1856 = _projToPrevProj[1].z;
  _1857 = _projToPrevProj[3].z;
  _1859 = _projToPrevProj[0].w;
  _1860 = _projToPrevProj[1].w;
  _1861 = _projToPrevProj[3].w;
  _1873 = mad(_1857, 1e-07f, mad(_1853, _1845, (_1849 * _1843))) + _1861;
  _1876 = ((mad(_1855, 1e-07f, mad(_1851, _1845, (_1847 * _1843))) + _1859) / _1873) - _1843;
  _1877 = ((mad(_1856, 1e-07f, mad(_1852, _1845, (_1848 * _1843))) + _1860) / _1873) - _1845;
  _1878 = _postProcessParams.x;
  _1879 = _localToneMappingParams.w;
  if (_1879 > 0.0f) {
    _1890 = saturate(1.0f - (sqrt((_1877 * _1877) + (_1876 * _1876)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1890 = 1.0f;  // [sem: expr_sat]
  }
  _1893 = abs(_1843);
  _1894 = abs(_1844 + -1.0f);
  _1898 = saturate(1.0f - ((_1890 * _1878) * dot(float2(_1893, _1894), float2(_1893, _1894))));  // [sem: expr_sat]
  _1903 = _viewDir.w;
  if (!(SV_Position.y < _1903)) {
    _1907 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_1907 - _1903))) {
      _1912 = (_1898 * exp2(log2(saturate(mad(_1806, _1802, mad(_1805, _1801, (_1804 * _1800))))) * _1832));
      _1913 = (_1898 * exp2(log2(saturate(mad(_1810, _1802, mad(_1809, _1801, (_1808 * _1800))))) * _1832));
      _1914 = (_1898 * exp2(log2(saturate(mad(_1814, _1802, mad(_1813, _1801, (_1812 * _1800))))) * _1832));
    } else {
      _1912 = 0.0f;
      _1913 = 0.0f;
      _1914 = 0.0f;
    }
  } else {
    _1912 = 0.0f;
    _1913 = 0.0f;
    _1914 = 0.0f;
  }
  SV_Target.x = _1912;
  SV_Target.y = _1913;
  SV_Target.z = _1914;
  SV_Target.w = _105;
  return SV_Target;
}
