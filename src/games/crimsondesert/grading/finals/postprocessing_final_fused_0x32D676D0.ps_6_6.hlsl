Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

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
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the fused final grading path, and begins suppressing the duplicate native exposure declaration.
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
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the fused final grading path.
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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the fused final grading path.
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
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _125 = lerp(_102, _125, CUSTOM_CHROMATIC_ABERRATION);
  _126 = lerp(_104, _126, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _128 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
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
  // RenoDX: >>> [Patch: FusedFinalTonemapReplace] [Version: 1.13.00]
  // Description: This standalone-final permutation inlines the vanilla tonemap pipeline directly in the final pass and runs it unconditionally on the raw scene color, so an unreplaced permutation renders the whole screen with the vanilla look whenever the game selects it. This block replaces everything from the color-matrix grade through the per-permutation tone curve and output transform with the shared TonemapReplacer. The vanilla screen fade that was fused with the curve output is re-emitted below so the untouched downstream suite - wash, user brightness and contrast, user gamma, color-blind matrix where present, vignette, letterbox, and the alpha passthrough - keeps running unchanged on the replaced color.
  float3 _rndx_tonemapped_color = TonemapReplacer(float3(_170, _171, _172));
  // RenoDX: <<< [Patch: FusedFinalTonemapReplace]
  // RenoDX: >>> [Patch: FusedFinalSharpening] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX RCAS sharpening runs, but this fused permutation tonemaps inside the final pass itself, so no completed final-color texture exists to sample neighbor pixels from. Reconstruct the four RCAS neighbor taps by sampling the raw scene color one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve. The fused vanilla sharpener, where this permutation carried one, was removed together with the replaced tonemap segment above. The neighbor taps are centered on the native screen-shift UV float2(_100, _101), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
    uint _rndx_scene_w, _rndx_scene_h;
    __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
    float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
    float3 _rndx_tap_b = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, _101) + float2(0.0f, -_rndx_texel.y), 0).rgb);
    float3 _rndx_tap_d = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, _101) + float2(-_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_f = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, _101) + float2(_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_h = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, _101) + float2(0.0f, _rndx_texel.y), 0).rgb);
    _rndx_tonemapped_color = ApplyRCASTaps(_rndx_tonemapped_color, _rndx_tap_b, _rndx_tap_d, _rndx_tap_f, _rndx_tap_h);
  }
  // RenoDX: <<< [Patch: FusedFinalSharpening]
  // RenoDX: >>> [Patch: FusedFinalFilmGrain] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX custom film grain runs. This fused permutation is the visible final output whenever it draws, so apply the custom film grain to the tonemapped color here, in the same pipeline position the slim standalone finals apply it. The vanilla film grain earlier in this shader stays under the CustomFilmGrainGate patch and only runs when custom grain is off.
  if (CUSTOM_FILM_GRAIN_TYPE != 0) {
    _rndx_tonemapped_color = renodx::effects::ApplyFilmGrain(_rndx_tonemapped_color, TEXCOORD, CUSTOM_RANDOM, CUSTOM_FILM_GRAIN_STRENGTH * 0.03f);
  }
  // RenoDX: <<< [Patch: FusedFinalFilmGrain]
  // RenoDX: >>> [Patch: FusedFinalFadeRestore] [Version: 1.13.00]
  // Description: Re-emits the vanilla screen-fade lines that were fused with the replaced tone curve so the downstream final-output suite consumes the replaced color through the original variables.
  _1758 = 1.0f - abs(_etcParams.w);
  _1762 = saturate(_etcParams.w);
  _1763 = (_1758 * saturate(_rndx_tonemapped_color.x)) + _1762;
  _1764 = (_1758 * saturate(_rndx_tonemapped_color.y)) + _1762;
  _1765 = (_1758 * saturate(_rndx_tonemapped_color.z)) + _1762;
  // RenoDX: <<< [Patch: FusedFinalFadeRestore]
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
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _1898 = saturate(1.0f - ((_1890 * _1878 * CUSTOM_VIGNETTE) * dot(float2(_1893, _1894), float2(_1893, _1894))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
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

  // RenoDX: >>> [Patch: FinalizePostProcessSDR] [Version: 1.13.00]
  // Description: Runs the shared SDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeSDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessSDR]
  return SV_Target;
}
