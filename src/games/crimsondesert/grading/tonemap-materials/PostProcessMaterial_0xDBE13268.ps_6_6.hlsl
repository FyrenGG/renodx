struct PostProcessAbyssEnterIntro_CDStruct {
  float _cubeScale;
  float _cameraSpeed;
  float _cameraSinIntensity;
  float3 _screenFadeColor;
  float _screenFadeRatio;
  float3 _fogColor;
  float3 _ambientColor;
  float3 _mainTintColor;
  float3 _waveColor;
  float3 _globalColor;
  float3 _lightColor;
  float3 _centerGlowColor;
  float _centerGlowRadius;
  float _stardustIntensity;
  float _stardustDensity;
  float _particleIntensity;
  float _particleEmissionWidth;
  float _anamorphicIntensity;
  float _anamorphicWidth;
  float _largeHalo;
  float _largeHaloIntensity;
  float _middleHaloIntensity;
  float _blubIntensity;
  float _streakGlowIntensity;
  float _centerpoint;
  float _tunnelTotal;
  float _cameraFov;
  float _cubeDistance;
  uint _screenWarpTex;
  float _screenWarpRatio;
  float _edgeFlowSpeed;
  float _cubeMinScale;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  uint _borderColor;
  float _fadeRatio;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct BindlessParameters_PostProcessAbyssEnterIntro_CD {
  PostProcessAbyssEnterIntro_CDStruct BindlessParameters_PostProcessAbyssEnterIntro_CD;
};

typedef BindlessParameters_PostProcessAbyssEnterIntro_CD BindlessParameters_PostProcessAbyssEnterIntro_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAbyssEnterIntro_CD_t> BindlessParameters_PostProcessAbyssEnterIntro_CD[] : register(b0, space100);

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
  float _26;
  float4 _29;
  int _33;
  float _40;
  float _41;
  int _42;
  float _49;
  float _50;
  int _51;
  float _58;
  float _59;
  float _61;
  float _62;
  float _70;
  float _71;
  float _72;
  float _74;
  float _76;
  float _77;
  float _79;
  float _84;
  float _86;
  float _87;
  float _90;
  float _91;
  float _92;
  float _95;
  float _101;
  float _103;
  float _104;
  float _107;
  float _108;
  float _110;
  float _111;
  float _112;
  float _113;
  float _115;
  float _116;
  float _117;
  float _121;
  float _126;
  float _127;
  float _131;
  float _132;
  float _133;
  float _135;
  float _136;
  float _137;
  float _138;
  float _141;
  float _142;
  float _143;
  float _145;
  float _148;
  int _149;
  float _156;
  float _157;
  float _158;
  float _159;
  float _160;
  float _161;
  float _162;
  float _163;
  float _164;
  float _165;
  float _166;
  float _182;
  float _183;
  float _184;
  float _185;
  float _187;
  float _188;
  float _189;
  float _204;
  float _205;
  float _206;
  float _207;
  float _208;
  float _209;
  float _210;
  float _211;
  float _212;
  float _213;
  float _214;
  float _215;
  float _216;
  int _217;
  float _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _319;
  float _320;
  float _352;
  float _353;
  float _354;
  float _356;
  float _357;
  float _358;
  float _418;
  float _419;
  float _420;
  float _421;
  float _422;
  float _423;
  float _424;
  int _425;
  float _502;
  float _828;
  float _829;
  float _830;
  float _831;
  float _832;
  float _833;
  float _834;
  int _835;
  float _912;
  float _1016;
  float _1225;
  float _1226;
  float _1227;
  float _1228;
  float _1351;
  float _1412;
  float _1413;
  float _1414;
  float _2033;
  float _2238;
  float _2239;
  float _2240;
  float _2333;
  float _2334;
  float _2335;
  float _2389;
  float _2390;
  float _2391;
  float _2410;
  float _2411;
  float _2412;
  float _2442;
  float _2443;
  float _2444;
  float _2458;
  float _2459;
  float _2460;
  float _227;
  float _228;
  float _229;
  float _231;
  float _232;
  float _252;
  float _254;
  float _256;
  float _257;
  float _261;
  float _262;
  float _263;
  float _283;
  float _288;
  float _292;
  float _297;
  float _299;
  float _300;
  float _301;
  float _302;
  float _303;
  float _308;
  float _309;
  float _310;
  float _311;
  float _334;
  float _336;
  float _338;
  float _342;
  float _343;
  float _344;
  float _345;
  float _346;
  float _347;
  int _348;
  int _359;
  float _366;
  float _367;
  int _368;
  float _375;
  float _376;
  int _377;
  float _384;
  float _385;
  int _386;
  float _393;
  float _394;
  float _395;
  float _396;
  float _397;
  float _410;
  float _415;
  float _428;
  float _429;
  float _430;
  float _444;
  float _446;
  float _448;
  float _449;
  float _452;
  float _457;
  float _458;
  float _468;
  float _469;
  float _470;
  float _474;
  float _480;
  bool _495;
  float _498;
  float _505;
  float _508;
  float _510;
  float _512;
  float _514;
  float _515;
  float _516;
  float _518;
  float _523;
  float _526;
  float _527;
  float _528;
  float _535;
  float _538;
  float _539;
  float _540;
  float _541;
  float _542;
  float _543;
  float _544;
  float _548;
  float _549;
  float _550;
  float _554;
  float _555;
  float _556;
  float _561;
  float _563;
  float _583;
  float _585;
  float _587;
  float _589;
  float _593;
  float _594;
  float _595;
  float _596;
  float _597;
  float _598;
  int _599;
  float _634;
  float _636;
  float _637;
  float _638;
  float _639;
  float _640;
  float _642;
  float _645;
  float _647;
  float _650;
  float _651;
  float _652;
  float _653;
  float _655;
  float _658;
  float _660;
  float _663;
  float _667;
  float _668;
  float _669;
  int _670;
  float _677;
  float _678;
  float _679;
  float _680;
  float _681;
  float _682;
  float _684;
  float _690;
  int _691;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
  float _703;
  float _728;
  float _732;
  float _733;
  float _734;
  float _736;
  float _737;
  float _738;
  float _739;
  float _745;
  float _746;
  float _753;
  float _754;
  float _755;
  float _757;
  float _770;
  float _773;
  float _777;
  float _784;
  float _785;
  float _786;
  float _787;
  float _788;
  float _789;
  float _790;
  float _791;
  float _792;
  float _808;
  float _809;
  float _810;
  float _838;
  float _839;
  float _840;
  float _854;
  float _856;
  float _858;
  float _859;
  float _862;
  float _867;
  float _868;
  float _878;
  float _879;
  float _880;
  float _884;
  float _890;
  bool _905;
  float _908;
  float _915;
  float _918;
  float _920;
  float _922;
  float _924;
  float _925;
  float _926;
  float _928;
  float _933;
  float _937;
  float _938;
  float _949;
  float _950;
  float _951;
  float _952;
  float _953;
  float _954;
  float _958;
  float _959;
  float _960;
  float _971;
  float _973;
  float _993;
  float _995;
  float _997;
  float _999;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1007;
  float _1008;
  int _1009;
  int _1017;
  float _1024;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1054;
  float _1056;
  float _1062;
  int _1063;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1100;
  float _1101;
  int _1111;
  float _1118;
  float _1119;
  float _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1148;
  int _1152;
  float _1159;
  float _1160;
  float _1161;
  float _1162;
  float _1163;
  float _1164;
  float _1190;
  float _1197;
  float _1202;
  float _1207;
  int _1229;
  float _1236;
  float _1237;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1269;
  float _1279;
  float _1280;
  float _1281;
  int _1282;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1320;
  int _1325;
  float _1332;
  float _1333;
  float _1334;
  float _1336;
  float _1337;
  float _1338;
  float _1339;
  float _1344;
  float _1356;
  float _1357;
  float _1358;
  float _1359;
  float _1360;
  float _1362;
  float _1364;
  float _1367;
  float _1369;
  float _1370;
  float _1375;
  float _1376;
  float _1389;
  float _1390;
  float _1393;
  float _1395;
  float _1396;
  float _1398;
  float _1402;
  float _1404;
  int _1418;
  float _1425;
  float _1426;
  float _1430;
  float _1441;
  float _1442;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1454;
  float _1466;
  float _1470;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1475;
  float _1476;
  float _1477;
  float _1478;
  float _1479;
  float _1483;
  float _1489;
  float _1490;
  float _1491;
  float _1500;
  float _1501;
  float _1502;
  float _1506;
  float _1528;
  float _1540;
  int _1541;
  float _1548;
  float _1549;
  float _1551;
  float _1555;
  float _1561;
  float _1565;
  float _1573;
  float _1576;
  float _1579;
  float _1581;
  float _1582;
  float _1583;
  float _1591;
  float _1597;
  float _1601;
  float _1609;
  float _1612;
  float _1615;
  float _1617;
  float _1618;
  float _1619;
  float _1627;
  float _1633;
  float _1637;
  float _1645;
  float _1648;
  float _1652;
  float _1653;
  float _1656;
  float _1660;
  float _1664;
  float _1667;
  float _1671;
  float _1683;
  float _1688;
  float _1699;
  float _1703;
  float _1709;
  float _1713;
  float _1714;
  float _1715;
  float _1719;
  float _1722;
  float _1730;
  float _1733;
  float _1735;
  bool _1738;
  bool _1739;
  bool _1740;
  bool _1741;
  float _1749;
  float _1760;
  int _1765;
  float _1772;
  float _1773;
  int _1786;
  float _1793;
  float _1794;
  float _1797;
  int _1801;
  float _1808;
  float _1809;
  int _1810;
  float _1817;
  float _1818;
  float _1819;
  float _1822;
  float _1828;
  float _1833;
  float _1843;
  float _1845;
  float _1851;
  int _1873;
  float _1880;
  float _1881;
  float _1889;
  float _1891;
  float _1895;
  float _1896;
  float _1897;
  int _1898;
  float _1905;
  float _1906;
  int _1907;
  float _1914;
  float _1915;
  float _1921;
  float _1924;
  float _1925;
  int _1932;
  int _1939;
  int _1940;
  float _1943;
  float _1946;
  float _1948;
  float _1977;
  float _1978;
  int _1982;
  float _1989;
  float _1990;
  float _1991;
  float _1998;
  float _1999;
  float _2000;
  int _2001;
  float _2008;
  float _2009;
  float _2010;
  float _2017;
  float _2018;
  float _2019;
  uint _2020;
  float _2022;
  float _2035;
  bool _2036;
  float _2039;
  float _2041;
  float _2042;
  float _2065;
  float _2066;
  float _2067;
  float _2069;
  float _2070;
  float _2071;
  float _2073;
  float _2074;
  float _2075;
  float _2091;
  float _2092;
  float _2093;
  float _2094;
  float _2095;
  float _2102;
  float _2103;
  float _2104;
  float _2123;
  float _2124;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2130;
  float _2131;
  float _2177;
  float _2178;
  float _2179;
  float _2180;
  float _2181;
  float _2182;
  float _2183;
  float _2185;
  int _2187;
  float _2191;
  float _2200;
  float _2201;
  float _2202;
  float _2203;
  float _2209;
  float _2212;
  float _2219;
  float _2220;
  float _2221;
  float _2250;
  float _2275;
  float _2276;
  float _2277;
  float _2296;
  float _2297;
  float _2298;
  float _2299;
  float _2302;
  float _2304;
  float _2308;
  float _2309;
  float _2310;
  float _2311;
  float _2313;
  float _2316;
  float _2336;
  float _2337;
  float _2341;
  float _2345;
  float _2346;
  float _2347;
  float _2348;
  float _2350;
  float _2351;
  float _2352;
  float _2354;
  float _2355;
  float _2356;
  float _2358;
  float _2359;
  float _2360;
  float _2373;
  float _2378;
  float _2400;
  float _2401;
  float _2405;
  float _2413;
  float _2448;
  float _2449;
  float _2453;
  int __loop_jump_target = -1;
  _21 = _materialIndex;
  _23 = _srcTargetSizeAndInv.x;
  _24 = _23 * TEXCOORD.x;
  _25 = _srcTargetSizeAndInv.y;
  _26 = _25 * TEXCOORD.y;
  _29 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _33 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _40 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_33 < (uint)170000), _33, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraSpeed;
  _41 = WaveReadLaneFirst(_40);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _42 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _49 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_42 < (uint)170000), _42, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraSinIntensity;
  _50 = WaveReadLaneFirst(_49);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _51 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _58 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_51 < (uint)170000), _51, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraFov;
  _59 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _61 = _srcTargetSizeAndInv.x;
  _62 = _srcTargetSizeAndInv.y;
  _70 = _time.x;
  _71 = _70 * _41;
  _72 = _71 + -1.0f;
  _74 = sin(_70 * 0.1f);
  _76 = (_74 + 3.0f) + _71;
  _77 = _71 * 0.1308997f;
  _79 = sin(_77 + 1.7f);
  _84 = _72 * 0.1308997f;
  _86 = sin(_84 + 1.7f);
  _87 = _86 * _50;
  _90 = _87 * 2.0f;
  _91 = (cos(_84) * _50) * _87;
  _92 = _76 * 0.1308997f;
  _95 = sin(_92 + 1.7f) * _50;
  _101 = _95 - sin(_70 * 0.001f);
  _103 = ((cos(_92) * _50) * _95) + -1.0f;
  _104 = 3.1415927f / _59;
  _107 = (_50 * 2.0f) * (_79 - _86);
  _108 = (((_50 * _50) * _79) * cos(_77)) - _91;
  _110 = rsqrt(dot(float3(_107, _108, 1.0f), float3(_107, _108, 1.0f)));  // [sem: invLength]
  _111 = _110 * _107;
  _112 = _110 * _108;
  _113 = -0.0f - _111;
  _115 = rsqrt(dot(float3(_110, 0.0f, _113), float3(_110, 0.0f, _113)));  // [sem: invLength]
  _116 = _115 * _110;
  _117 = _115 * _113;
  _121 = _104 * ((_24 - (_61 * 0.5f)) / _62);
  _126 = _104 * ((_26 - (_62 * 0.5f)) / _62);
  _127 = _112 * _126;
  _131 = ((_116 * _121) + _111) + (_117 * _127);
  _132 = (((_116 * _110) - (_117 * _111)) * _126) + _112;
  _133 = ((_117 * _121) + _110) - (_116 * _127);
  _135 = rsqrt(dot(float3(_131, _132, _133), float3(_131, _132, _133)));  // [sem: invLength]
  _136 = _131 * _135;
  _137 = _132 * _135;
  _138 = _133 * _135;
  _141 = sin(-0.0f - _87) * 0.4f;
  _142 = cos(_141);
  _143 = sin(_141);
  _145 = mad(_143, _137, (_136 * _142));
  _148 = mad(_142, _137, (-0.0f - (_143 * _136)));
  _149 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _156 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_149 < (uint)170000), _149, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._stardustDensity;
  _157 = WaveReadLaneFirst(_156);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _158 = _87 * 2.6666667f;
  _159 = _91 * 1.3333334f;
  _160 = _72 * 1.3333334f;
  _161 = floor(_158);
  _162 = floor(_159);
  _163 = floor(_160);
  _164 = 1.0f / _145;
  _165 = 1.0f / _148;
  _166 = 1.0f / _138;
  _182 = (float)((int)((int)((int)(uint)((int)(_145 > 0.0f))) - (int)((int)(uint)((int)(_145 < 0.0f)))));
  _183 = (float)((int)((int)((int)(uint)((int)(_148 > 0.0f))) - (int)((int)(uint)((int)(_148 < 0.0f)))));
  _184 = (float)((int)((int)((int)(uint)((int)(_138 > 0.0f))) - (int)((int)(uint)((int)(_138 < 0.0f)))));
  _185 = _157 * 30.0f;
  _187 = _182 * 0.5f;
  _188 = _183 * 0.5f;
  _189 = _184 * 0.5f;
  if (_185 > 0.0f) {
    _204 = _161;
    _205 = _162;
    _206 = _163;
    _207 = (_164 * (((0.5f - _158) + _187) + _161));
    _208 = (_165 * (((0.5f - _159) + _188) + _162));
    _209 = (_166 * (((0.5f - _160) + _189) + _163));
    _210 = 0.0f;
    _211 = 0.0f;
    _212 = 0.0f;
    _213 = 0.0f;
    _214 = 0.0f;
    _215 = 0.0f;
    _216 = 0.0f;
    _217 = 0;
    while(true) {
      _314 = _210;
      _315 = _211;
      _316 = _212;
      _317 = _213;
      _318 = _214;
      _319 = _215;
      _320 = _216;
      _227 = frac(sin(dot(float3(_204, _205, _206), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
      _228 = frac(sin(dot(float3(_204, _205, _206), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
      _229 = frac(sin(dot(float3(_204, _205, _206), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
      _231 = _time.x;
      _232 = _231 * _227;
      _252 = (_204 - _158) + min(max(((cos(_232 + _227) * 0.1f) + _227), 0.015f), 0.985f);
      _254 = (_205 - _159) + min(max(((cos(_232 + _228) * 0.1f) + _228), 0.015f), 0.985f);
      _256 = (_206 - _160) + min(max(((cos(_232 + _229) * 0.1f) + _229), 0.015f), 0.985f);
      _257 = dot(float3(_252, _254, _256), float3(_145, _148, _138));
      _261 = _252 - (_257 * _145);
      _262 = _254 - (_257 * _148);
      _263 = _256 - (_257 * _138);
      bool __branch_chain_203;
      if (!and((_257 > 0.0f), ((_257 * 0.75f) < 50.0f))) {
        _314 = _210;
        _315 = _211;
        _316 = _212;
        _317 = _213;
        _318 = _214;
        _319 = _215;
        _320 = _216;
        __branch_chain_203 = true;
      } else {
        _283 = saturate((sqrt(((_261 * _261) + (_262 * _262)) + (_263 * _263)) + -0.0075f) * 133.33334f);  // [sem: expr_sat]
        _288 = 1.0f - ((_283 * _283) * (3.0f - (_283 * 2.0f)));
        _292 = saturate((_257 - _185) / (-0.0f - _185));  // [sem: expr_sat]
        _297 = ((_292 * _292) * (3.0f - (_292 * 2.0f))) * _288;
        _299 = _288 * (_297 / _257);
        _300 = _299 * ((_210 * 0.4f) + 0.6f);
        _301 = _299 * ((_211 * 0.4f) + 0.6f);
        _302 = _299 * ((_212 * 0.4f) + 0.6f);
        _303 = 1.0f - _216;
        _308 = (_300 * _303) + _213;
        _309 = (_301 * _303) + _214;
        _310 = (_302 * _303) + _215;
        _311 = (_297 * _303) + _216;
        if (!(_311 > 0.99f)) {
          _314 = _300;
          _315 = _301;
          _316 = _302;
          _317 = _308;
          _318 = _309;
          _319 = _310;
          _320 = _311;
          __branch_chain_203 = true;
        } else {
          _352 = _308;
          _353 = _309;
          _354 = _310;
          __branch_chain_203 = false;
        }
      }
      if (__branch_chain_203) {
        _334 = (select((_208 < _207), 0.0f, 1.0f) * _182) * select((_209 < _207), 0.0f, 1.0f);
        _336 = (select((_207 < _208), 0.0f, 1.0f) * _183) * select((_209 < _208), 0.0f, 1.0f);
        _338 = (select((_207 < _209), 0.0f, 1.0f) * _184) * select((_208 < _209), 0.0f, 1.0f);
        _342 = (_334 * _164) + _207;
        _343 = (_336 * _165) + _208;
        _344 = (_338 * _166) + _209;
        _345 = _334 + _204;
        _346 = _336 + _205;
        _347 = _338 + _206;
        _348 = (int)(_217) + (int)(1);
        if (((float)((int)(_348))) < _185) {
          _204 = _345;
          _205 = _346;
          _206 = _347;
          _207 = _342;
          _208 = _343;
          _209 = _344;
          _210 = _314;
          _211 = _315;
          _212 = _316;
          _213 = _317;
          _214 = _318;
          _215 = _319;
          _216 = _320;
          _217 = _348;
          continue;
        } else {
          _352 = _317;
          _353 = _318;
          _354 = _319;
        }
      }
      _356 = _352;
      _357 = _353;
      _358 = _354;
      break;
    }
  } else {
    _356 = 0.0f;
    _357 = 0.0f;
    _358 = 0.0f;
  }
  _359 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _366 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_359 < (uint)170000), _359, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._stardustIntensity;
  _367 = WaveReadLaneFirst(_366);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _368 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _375 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_368 < (uint)170000), _368, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeScale;
  _376 = WaveReadLaneFirst(_375);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _377 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _384 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_377 < (uint)170000), _377, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeDistance;
  _385 = WaveReadLaneFirst(_384);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _386 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _393 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_386 < (uint)170000), _386, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeMinScale;
  _394 = WaveReadLaneFirst(_393);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _395 = floor(_90);
  _396 = floor(_91);
  _397 = floor(_72);
  _410 = _394 * 0.25f;
  _415 = (max(abs(_376), abs(_410)) + 1.0f) * 1.75f;
  _418 = _395;
  _419 = _396;
  _420 = _397;
  _421 = ((((0.5f - _90) + _187) + _395) * _164);
  _422 = ((((0.5f - _91) + _188) + _396) * _165);
  _423 = ((((1.5f - _71) + _189) + _397) * _166);
  _424 = 0.0f;
  _425 = 0;
  int __loop_exit_417 = -1;
  while(true) {
    if (_424 > (_415 + 1e+30f)) {
      _1225 = 0.0f;
      _1226 = 0.0f;
      _1227 = 0.0f;
      _1228 = 50.0f;
    } else {
      _428 = _418 * 0.35f;
      _429 = _419 * 0.35f;
      _430 = _420 * 0.35f;
      _444 = (_418 + -0.5f) + frac(sin(dot(float3(_428, _429, _430), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
      _446 = (_419 + -0.5f) + frac(sin(dot(float3(_428, _429, _430), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
      _448 = (_420 + -0.5f) + frac(sin(dot(float3(_428, _429, _430), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
      _449 = _448 * 0.1308997f;
      _452 = sin(_449 + 1.7f) * _50;
      _457 = _444 - (_452 * 2.0f);
      _458 = _446 - ((cos(_449) * _50) * _452);
      bool __defer_427_569 = false;
      if (abs(select((_458 < 0.0f), 0.5f, 0.0f) + _458) > 0.35f) {
        _468 = frac(_444 * 0.1031f);
        _469 = frac(_446 * 0.1031f);
        _470 = frac(_448 * 0.1031f);
        _474 = dot(float3(_468, _469, _470), float3((_469 + 19.19f), (_470 + 19.19f), (_468 + 19.19f)));
        _480 = frac(((_469 + _468) + (_474 * 2.0f)) * (_474 + _470));
        if (sqrt((_458 * _458) + (_457 * _457)) > (_385 - ((_480 * 6.0f) * exp2(log2(saturate(_423 * 0.015625f)) * 2.2f)))) {
          _495 = (_480 < 0.35f);
          if (!_495) {
            _498 = _time.x;
            _502 = ((_480 + _420) + _498);
          } else {
            _502 = 0.0f;
          }
          _505 = select(_495, 0.0f, ((_502 * 2.0f) + _419));
          _508 = min(max((_480 * 0.4f), _410), _376);
          _510 = (_90 + -0.5f) - _444;
          _512 = (_91 + -0.5f) - _446;
          _514 = (_71 + -1.5f) - _448;
          _515 = cos(_502);
          _516 = sin(_502);
          _518 = mad(_516, _512, (_515 * _514));
          _523 = mad(_516, _148, (_515 * _138));
          _526 = mad(_515, _148, (-0.0f - (_138 * _516)));
          _527 = cos(_505);
          _528 = sin(_505);
          _535 = mad(_528, _523, (_527 * _145));
          _538 = mad(_527, _523, (-0.0f - (_145 * _528)));
          _539 = 1.0f / _535;
          _540 = 1.0f / _526;
          _541 = 1.0f / _538;
          _542 = _539 * mad(_528, _518, (_527 * _510));
          _543 = _540 * mad(_515, _512, (-0.0f - (_514 * _516)));
          _544 = _541 * mad(_527, _518, (-0.0f - (_510 * _528)));
          _548 = abs(_539) * _508;
          _549 = abs(_540) * _508;
          _550 = abs(_541) * _508;
          _554 = (-0.0f - _542) - _548;
          _555 = (-0.0f - _543) - _549;
          _556 = (-0.0f - _544) - _550;
          _561 = max(max(_554, _555), _556);
          _563 = min(min((_548 - _542), (_549 - _543)), (_550 - _544));
          if (and((_561 > 0.0f), and((!(_563 < 0.0f)), (!(_561 > _563))))) {
            __loop_exit_417 = 0;
            break;
          } else {
            __defer_427_569 = true;
          }
        } else {
          __defer_427_569 = true;
        }
      } else {
        __defer_427_569 = true;
      }
      if (__defer_427_569) {
        _583 = min(min(_421, _422), _423);
        _585 = (select((_422 < _421), 0.0f, 1.0f) * _182) * select((_423 < _421), 0.0f, 1.0f);
        _587 = (select((_421 < _422), 0.0f, 1.0f) * _183) * select((_423 < _422), 0.0f, 1.0f);
        _589 = (select((_421 < _423), 0.0f, 1.0f) * _184) * select((_422 < _423), 0.0f, 1.0f);
        _593 = (_585 * _164) + _421;
        _594 = (_587 * _165) + _422;
        _595 = (_589 * _166) + _423;
        _596 = _585 + _418;
        _597 = _587 + _419;
        _598 = _589 + _420;
        _599 = (int)(_425) + (int)(1);
        if ((int)_599 < (int)64) {
          _418 = _596;
          _419 = _597;
          _420 = _598;
          _421 = _593;
          _422 = _594;
          _423 = _595;
          _424 = _583;
          _425 = _599;
          continue;
        } else {
          _1225 = 0.0f;
          _1226 = 0.0f;
          _1227 = 0.0f;
          _1228 = 50.0f;
        }
      }
    }
    __loop_exit_417 = 1;
    break;
    break;
  }
  if (__loop_exit_417 == 0) {
    _634 = (select((_554 < _555), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_535 < 0.0f))) - (int)((int)(uint)((int)(_535 > 0.0f))))))) * select((_554 < _556), 0.0f, 1.0f);
    _636 = (select((_555 < _554), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_526 < 0.0f))) - (int)((int)(uint)((int)(_526 > 0.0f))))))) * select((_555 < _556), 0.0f, 1.0f);
    _637 = (select((_556 < _554), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_538 < 0.0f))) - (int)((int)(uint)((int)(_538 > 0.0f))))))) * select((_556 < _555), 0.0f, 1.0f);
    _638 = -0.0f - _502;
    _639 = cos(_638);
    _640 = sin(_638);
    _642 = mad(_640, _636, (_639 * _637));
    _645 = mad(_639, _636, (-0.0f - (_637 * _640)));
    _647 = mad(_640, _645, (_642 * _639));
    _650 = mad(_639, _645, (-0.0f - (_640 * _642)));
    _651 = -0.0f - _505;
    _652 = cos(_651);
    _653 = sin(_651);
    _655 = mad(_653, _647, (_652 * _634));
    _658 = mad(_652, _647, (-0.0f - (_634 * _653)));
    _660 = mad(_653, _658, (_655 * _652));
    _663 = mad(_652, _658, (-0.0f - (_653 * _655)));
    _667 = (_561 * _145) + _90;
    _668 = (_561 * _148) + _91;
    _669 = (_561 * _138) + _72;
    _670 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _677 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_670 < (uint)170000), _670, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _678 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_670 < (uint)170000), _670, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _679 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_670 < (uint)170000), _670, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.z;
    _680 = WaveReadLaneFirst(_677);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _681 = WaveReadLaneFirst(_678);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _682 = WaveReadLaneFirst(_679);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _684 = rsqrt(dot(float3(_680, _681, _682), float3(_680, _681, _682)));  // [sem: invLength]
    _690 = max(dot(float3((_684 * _680), (_684 * _681), (_684 * _682)), float3(_660, _650, _663)), 0.05f) * 0.01f;
    _691 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _698 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_691 < (uint)170000), _691, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _699 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_691 < (uint)170000), _691, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _700 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_691 < (uint)170000), _691, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.z;
    _701 = WaveReadLaneFirst(_698);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _702 = WaveReadLaneFirst(_699);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _703 = WaveReadLaneFirst(_700);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _728 = max(0.0f, _650);
    _732 = (_101 * 2.0f) - _667;
    _733 = _103 - _668;
    _734 = _76 - _669;
    _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
    _737 = _736 * _732;
    _738 = _736 * _733;
    _739 = _736 * _734;
    _745 = sqrt(((_732 * _732) + (_733 * _733)) + (_734 * _734));
    _746 = _745 * _745;
    _753 = -0.0f - _737;
    _754 = -0.0f - _738;
    _755 = -0.0f - _739;
    _757 = dot(float3(_753, _754, _755), float3(_660, _650, _663)) * 2.0f;
    _770 = _time.x;
    _773 = ((_770 * 8.0f) + _669) * 0.025f;
    _777 = frac(abs(_773));
    _784 = _667 - (_145 * 0.01f);
    _785 = _668 - (_148 * 0.01f);
    _786 = _669 - (_138 * 0.01f);
    _787 = floor(_784);
    _788 = floor(_785);
    _789 = floor(_786);
    _790 = 1.0f / _737;
    _791 = 1.0f / _738;
    _792 = 1.0f / _739;
    _808 = (float)((int)((int)((int)(uint)((int)(_737 > 0.0f))) - (int)((int)(uint)((int)(_737 < 0.0f)))));
    _809 = (float)((int)((int)((int)(uint)((int)(_738 > 0.0f))) - (int)((int)(uint)((int)(_738 < 0.0f)))));
    _810 = (float)((int)((int)((int)(uint)((int)(_739 > 0.0f))) - (int)((int)(uint)((int)(_739 < 0.0f)))));
    _828 = _787;
    _829 = _788;
    _830 = _789;
    _831 = (_790 * (((0.5f - _784) + (_808 * 0.5f)) + _787));
    _832 = (_791 * (((0.5f - _785) + (_809 * 0.5f)) + _788));
    _833 = (_792 * (((0.5f - _786) + (_810 * 0.5f)) + _789));
    _834 = 0.0f;
    _835 = 0;
    int __loop_exit_827 = -1;
    while(true) {
      if (_834 > (_745 + _415)) {
        _1016 = 1.0f;
      } else {
        _838 = _828 * 0.35f;
        _839 = _829 * 0.35f;
        _840 = _830 * 0.35f;
        _854 = (_828 + -0.5f) + frac(sin(dot(float3(_838, _839, _840), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
        _856 = (_829 + -0.5f) + frac(sin(dot(float3(_838, _839, _840), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
        _858 = (_830 + -0.5f) + frac(sin(dot(float3(_838, _839, _840), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
        _859 = _858 * 0.1308997f;
        _862 = sin(_859 + 1.7f) * _50;
        _867 = _854 - (_862 * 2.0f);
        _868 = _856 - ((cos(_859) * _50) * _862);
        bool __defer_837_979 = false;
        if (abs(select((_868 < 0.0f), 0.5f, 0.0f) + _868) > 0.35f) {
          _878 = frac(_854 * 0.1031f);
          _879 = frac(_856 * 0.1031f);
          _880 = frac(_858 * 0.1031f);
          _884 = dot(float3(_878, _879, _880), float3((_879 + 19.19f), (_880 + 19.19f), (_878 + 19.19f)));
          _890 = frac(((_879 + _878) + (_884 * 2.0f)) * (_884 + _880));
          if (sqrt((_868 * _868) + (_867 * _867)) > (_385 - ((_890 * 6.0f) * exp2(log2(saturate(_833 * 0.015625f)) * 2.2f)))) {
            _905 = (_890 < 0.35f);
            if (!_905) {
              _908 = _time.x;
              _912 = ((_890 + _830) + _908);
            } else {
              _912 = 0.0f;
            }
            _915 = select(_905, 0.0f, ((_912 * 2.0f) + _829));
            _918 = min(max((_890 * 0.4f), _410), _376);
            _920 = (_784 + -0.5f) - _854;
            _922 = (_785 + -0.5f) - _856;
            _924 = (_786 + -0.5f) - _858;
            _925 = cos(_912);
            _926 = sin(_912);
            _928 = mad(_926, _922, (_925 * _924));
            _933 = mad(_926, _738, (_925 * _739));
            _937 = cos(_915);
            _938 = sin(_915);
            _949 = 1.0f / mad(_938, _933, (_937 * _737));
            _950 = 1.0f / mad(_925, _738, (-0.0f - (_739 * _926)));
            _951 = 1.0f / mad(_937, _933, (-0.0f - (_737 * _938)));
            _952 = _949 * mad(_938, _928, (_937 * _920));
            _953 = _950 * mad(_925, _922, (-0.0f - (_924 * _926)));
            _954 = _951 * mad(_937, _928, (-0.0f - (_920 * _938)));
            _958 = abs(_949) * _918;
            _959 = abs(_950) * _918;
            _960 = abs(_951) * _918;
            _971 = max(max(((-0.0f - _952) - _958), ((-0.0f - _953) - _959)), ((-0.0f - _954) - _960));
            _973 = min(min((_958 - _952), (_959 - _953)), (_960 - _954));
            if (and((_971 > 0.0f), and((!(_973 < 0.0f)), (!(_971 > _973))))) {
              __loop_exit_827 = 0;
              break;
            } else {
              __defer_837_979 = true;
            }
          } else {
            __defer_837_979 = true;
          }
        } else {
          __defer_837_979 = true;
        }
        if (__defer_837_979) {
          _993 = min(min(_831, _832), _833);
          _995 = (select((_832 < _831), 0.0f, 1.0f) * _808) * select((_833 < _831), 0.0f, 1.0f);
          _997 = (select((_831 < _832), 0.0f, 1.0f) * _809) * select((_833 < _832), 0.0f, 1.0f);
          _999 = (select((_831 < _833), 0.0f, 1.0f) * _810) * select((_832 < _833), 0.0f, 1.0f);
          _1003 = (_995 * _790) + _831;
          _1004 = (_997 * _791) + _832;
          _1005 = (_999 * _792) + _833;
          _1006 = _995 + _828;
          _1007 = _997 + _829;
          _1008 = _999 + _830;
          _1009 = (int)(_835) + (int)(1);
          if ((int)_1009 < (int)64) {
            _828 = _1006;
            _829 = _1007;
            _830 = _1008;
            _831 = _1003;
            _832 = _1004;
            _833 = _1005;
            _834 = _993;
            _835 = _1009;
            continue;
          } else {
            _1016 = 1.0f;
          }
        }
      }
      __loop_exit_827 = 1;
      break;
      break;
    }
    if (__loop_exit_827 == 0) {
      _1016 = select((_971 < _745), 0.0f, 1.0f);
    }
    _1017 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1024 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1017 < (uint)170000), _1017, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1025 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1017 < (uint)170000), _1017, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1026 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1017 < (uint)170000), _1017, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.z;
    _1027 = WaveReadLaneFirst(_1024);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1028 = WaveReadLaneFirst(_1025);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1029 = WaveReadLaneFirst(_1026);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1054 = dot(float3(_737, _738, _739), float3(_660, _650, _663));
    _1056 = max(_1054, 0.05f) * (1.0f / ((_746 * 0.05f) + 1.0f));
    _1062 = 1.0f / ((_746 * 0.1f) + 1.0f);
    _1063 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1070 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1063 < (uint)170000), _1063, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1071 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1063 < (uint)170000), _1063, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1072 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1063 < (uint)170000), _1063, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.z;
    _1073 = WaveReadLaneFirst(_1070);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1074 = WaveReadLaneFirst(_1071);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1075 = WaveReadLaneFirst(_1072);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1100 = max(_1054, 0.01f);
    _1101 = _1100 * _1062;
    _1111 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1118 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1111 < (uint)170000), _1111, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1119 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1111 < (uint)170000), _1111, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1120 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1111 < (uint)170000), _1111, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.z;
    _1121 = WaveReadLaneFirst(_1118);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1122 = WaveReadLaneFirst(_1119);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1123 = WaveReadLaneFirst(_1120);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1148 = _1062 * exp2(log2(max(dot(float3((_753 - (_757 * _660)), (_754 - (_757 * _650)), (_755 - (_757 * _663))), float3((-0.0f - _145), (-0.0f - _148), (-0.0f - _138))), 0.0f)) * 100.0f);
    _1152 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1159 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1152 < (uint)170000), _1152, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1160 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1152 < (uint)170000), _1152, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1161 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1152 < (uint)170000), _1152, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.z;
    _1162 = WaveReadLaneFirst(_1159);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1163 = WaveReadLaneFirst(_1160);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1164 = WaveReadLaneFirst(_1161);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1190 = _1100 * (_1062 * 2.0f);
    _1197 = exp2(log2(_1148 * 0.3185468f) * 0.8333333f);
    _1202 = select(((select((_773 >= (-0.0f - _773)), _777, (-0.0f - _777)) * 40.0f) > 4.0f), 0.0f, 1.0f);
    _1207 = (_561 * 0.1f) + 1.0f;
    _1225 = (((((_728 * select((_701 < 0.04045f), (_701 * 0.07739938f), exp2(log2((_701 + 0.055f) * 0.94786733f) * 2.4f))) + _690) + (((_1101 * select((_1073 < 0.04045f), (_1073 * 0.07739938f), exp2(log2((_1073 + 0.055f) * 0.94786733f) * 2.4f))) + (_1056 * select((_1027 < 0.04045f), (_1027 * 0.07739938f), exp2(log2((_1027 + 0.055f) * 0.94786733f) * 2.4f)))) * _1016)) + (select((_1121 < 0.04045f), (_1121 * 0.07739938f), exp2(log2((_1121 + 0.055f) * 0.94786733f) * 2.4f)) * _1148)) + (((_1197 + (_1190 * select((_1162 < 0.04045f), (_1162 * 0.07739938f), exp2(log2((_1162 + 0.055f) * 0.94786733f) * 2.4f)))) * _1202) / _1207));
    _1226 = (((((_728 * select((_702 < 0.04045f), (_702 * 0.07739938f), exp2(log2((_702 + 0.055f) * 0.94786733f) * 2.4f))) + _690) + (((_1101 * select((_1074 < 0.04045f), (_1074 * 0.07739938f), exp2(log2((_1074 + 0.055f) * 0.94786733f) * 2.4f))) + (_1056 * select((_1028 < 0.04045f), (_1028 * 0.07739938f), exp2(log2((_1028 + 0.055f) * 0.94786733f) * 2.4f)))) * _1016)) + (select((_1122 < 0.04045f), (_1122 * 0.07739938f), exp2(log2((_1122 + 0.055f) * 0.94786733f) * 2.4f)) * _1148)) + (((_1197 + (_1190 * select((_1163 < 0.04045f), (_1163 * 0.07739938f), exp2(log2((_1163 + 0.055f) * 0.94786733f) * 2.4f)))) * _1202) / _1207));
    _1227 = (((((select((_703 < 0.04045f), (_703 * 0.07739938f), exp2(log2((_703 + 0.055f) * 0.94786733f) * 2.4f)) * _728) + _690) + (((_1101 * select((_1075 < 0.04045f), (_1075 * 0.07739938f), exp2(log2((_1075 + 0.055f) * 0.94786733f) * 2.4f))) + (_1056 * select((_1029 < 0.04045f), (_1029 * 0.07739938f), exp2(log2((_1029 + 0.055f) * 0.94786733f) * 2.4f)))) * _1016)) + (select((_1123 < 0.04045f), (_1123 * 0.07739938f), exp2(log2((_1123 + 0.055f) * 0.94786733f) * 2.4f)) * _1148)) + ((((_1190 * select((_1164 < 0.04045f), (_1164 * 0.07739938f), exp2(log2((_1164 + 0.055f) * 0.94786733f) * 2.4f))) + _1197) * _1202) / _1207));
    _1228 = _561;
  }
  _1229 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1236 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1229 < (uint)170000), _1229, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.x;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1237 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1229 < (uint)170000), _1229, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.y;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1238 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1229 < (uint)170000), _1229, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.z;
  _1239 = WaveReadLaneFirst(_1236);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1240 = WaveReadLaneFirst(_1237);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1241 = WaveReadLaneFirst(_1238);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1269 = exp2(log2(_1228 * 0.02f) * 6.0f);
  _1279 = ((_1269 * (select((_1239 < 0.04045f), (_1239 * 0.07739938f), exp2(log2((_1239 + 0.055f) * 0.94786733f) * 2.4f)) - _1225)) + _1225) * 1.2f;
  _1280 = ((_1269 * (select((_1240 < 0.04045f), (_1240 * 0.07739938f), exp2(log2((_1240 + 0.055f) * 0.94786733f) * 2.4f)) - _1226)) + _1226) * 1.2f;
  _1281 = ((_1269 * (select((_1241 < 0.04045f), (_1241 * 0.07739938f), exp2(log2((_1241 + 0.055f) * 0.94786733f) * 2.4f)) - _1227)) + _1227) * 1.2f;
  _1282 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1289 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1282 < (uint)170000), _1282, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.x;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1290 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1282 < (uint)170000), _1282, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.y;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1291 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1282 < (uint)170000), _1282, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.z;
  _1292 = WaveReadLaneFirst(_1289);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1293 = WaveReadLaneFirst(_1290);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1294 = WaveReadLaneFirst(_1291);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1320 = _time.x;
  _1325 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1332 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1325 < (uint)170000), _1325, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowRadius;
  _1333 = WaveReadLaneFirst(_1332);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1334 = _1333 * ((sin(_1320 * 5.0f) * 0.050000012f) + 0.95f);
  _1336 = (_87 - _101) * 2.0f;
  _1337 = _91 - _103;
  _1338 = -4.0f - _74;
  _1339 = dot(float3(_1336, _1337, _1338), float3(_145, _148, _138));
  _1344 = (_1339 * _1339) - (dot(float3(_1336, _1337, _1338), float3(_1336, _1337, _1338)) - (_1334 * _1334));
  if (!(_1344 < 0.0f)) {
    _1351 = ((-0.0f - _1339) - sqrt(_1344));
  } else {
    _1351 = 0.0f;
  }
  if (and((_1351 > 0.0f), (_1351 < _1228))) {
    _1356 = 50.0f / _1334;
    _1357 = _1336 / _1334;
    _1358 = _1337 / _1334;
    _1359 = _1338 / _1334;
    _1360 = dot(float3(_145, _148, _138), float3(_1357, _1358, _1359));
    _1362 = dot(float3(_1357, _1358, _1359), float3(_1357, _1358, _1359)) + -1.0f;
    _1364 = (_1360 * _1360) - _1362;
    if (!(_1364 < 0.0f)) {
      _1367 = sqrt(_1364);
      _1369 = (-0.0f - _1360) - _1367;
      _1370 = _1367 - _1360;
      if (!or((_1370 < 0.0f), (_1369 > _1356))) {
        _1375 = max(_1369, 0.0f);
        _1376 = min(_1370, _1356);
        _1389 = ((((-0.0f - _1362) - (_1376 * _1360)) + ((_1376 * _1376) * -0.33333334f)) * _1376) + (((((_1375 * 0.33333334f) + _1360) * _1375) + _1362) * _1375);
        _1390 = _1389 * 0.75f;
        if (_1390 > 0.0f) {
          _1393 = _1390 * _1390;
          _1395 = _1390 * (_1393 * _1393);
          _1396 = _1395 * _1395;
          _1398 = (_1396 * _1396) * 5.0f;
          _1402 = _1390 * _1389;
          _1404 = _1402 * 0.22500001f;
          _1412 = (((_1398 * select((_1292 < 0.04045f), (_1292 * 0.07739938f), exp2(log2((_1292 + 0.055f) * 0.94786733f) * 2.4f))) + _1279) + (_1402 * 0.075f));
          _1413 = (((_1398 * select((_1293 < 0.04045f), (_1293 * 0.07739938f), exp2(log2((_1293 + 0.055f) * 0.94786733f) * 2.4f))) + _1280) + _1404);
          _1414 = (((_1398 * select((_1294 < 0.04045f), (_1294 * 0.07739938f), exp2(log2((_1294 + 0.055f) * 0.94786733f) * 2.4f))) + _1281) + _1404);
        } else {
          _1412 = _1279;
          _1413 = _1280;
          _1414 = _1281;
        }
      } else {
        _1412 = _1279;
        _1413 = _1280;
        _1414 = _1281;
      }
    } else {
      _1412 = _1279;
      _1413 = _1280;
      _1414 = _1281;
    }
  } else {
    _1412 = _1279;
    _1413 = _1280;
    _1414 = _1281;
  }
  _1418 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1425 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1418 < (uint)170000), _1418, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._tunnelTotal;
  _1426 = WaveReadLaneFirst(_1425);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1430 = _367 * _157;
  _1441 = _srcTargetSizeAndInv.x;
  _1442 = _srcTargetSizeAndInv.y;
  _1447 = (_24 - (_1441 * 0.5f)) / _1442;
  _1448 = (_26 - (_1442 * 0.5f)) / _1442;
  _1449 = _1447 * 1.5f;
  _1450 = _1448 * 1.5f;
  _1454 = sqrt((_1450 * _1450) + (_1449 * _1449));
  _1466 = frac((sin((_1448 * 0.15f) + (_1447 * 25.5f)) * 10000.0f) * (abs(sin((_1448 * 19.5f) + _1449)) + 0.1f));
  _1470 = _time.x;
  _1471 = _1470 * 0.5f;
  _1472 = _1471 + (_1447 * 22.5f);
  _1473 = _1471 + (_1448 * 22.5f);
  _1474 = floor(_1472);
  _1475 = floor(_1473);
  _1476 = frac(_1472);
  _1477 = frac(_1473);
  _1478 = _1474 * 17.0f;
  _1479 = _1475 * 0.1f;
  _1483 = _1475 * 13.0f;
  _1489 = frac((sin(_1479 + _1478) * 10000.0f) * (abs(sin(_1483 + _1474)) + 0.1f));
  _1490 = _1474 + 1.0f;
  _1491 = _1490 * 17.0f;
  _1500 = frac((sin(_1491 + _1479) * 10000.0f) * (abs(sin(_1483 + _1490)) + 0.1f));
  _1501 = _1475 + 1.0f;
  _1502 = _1501 * 0.1f;
  _1506 = _1501 * 13.0f;
  _1528 = (_1476 * _1476) * (3.0f - (_1476 * 2.0f));
  // [sem: blended]
  _1540 = (lerp(_1489, _1500, _1528)) + (((_1477 * _1477) * (3.0f - (_1477 * 2.0f))) * (((frac((sin(_1502 + _1491) * 10000.0f) * (abs(sin(_1506 + _1490)) + 0.1f)) - _1500) * _1528) + ((frac((sin(_1502 + _1478) * 10000.0f) * (abs(sin(_1506 + _1474)) + 0.1f)) - _1489) * (1.0f - _1528))));
  _1541 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1548 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1541 < (uint)170000), _1541, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._anamorphicWidth;
  _1549 = WaveReadLaneFirst(_1548);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1551 = (_1549 * 0.9f) + 0.11f;
  _1555 = saturate((_1454 - _1551) / (-0.0f - _1551));  // [sem: expr_sat]
  _1561 = saturate((cos(_1449) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1565 = (_1561 * _1561) * (3.0f - (_1561 * 2.0f));
  _1573 = saturate(((abs(_1565 + _1450) + -0.04f) + abs(_1450 - _1565)) * -25.0f);  // [sem: expr_sat]
  _1576 = _1555 * _1573;
  _1579 = ((3.0f - (_1573 * 2.0f)) * (3.0f - (_1555 * 2.0f))) * (_1576 * _1576);
  _1581 = (_1549 * 0.5f) + 0.12f;
  _1582 = _1449 + -0.08f;
  _1583 = _1450 + 0.005f;
  _1591 = saturate((sqrt((_1583 * _1583) + (_1582 * _1582)) - _1581) / (-0.0f - _1581));  // [sem: expr_sat]
  _1597 = saturate((cos(_1582) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1601 = (_1597 * _1597) * (3.0f - (_1597 * 2.0f));
  _1609 = saturate(((abs(_1601 + _1583) + -0.018f) + abs(_1583 - _1601)) * -55.555557f);  // [sem: expr_sat]
  _1612 = _1591 * _1609;
  _1615 = ((3.0f - (_1609 * 2.0f)) * (3.0f - (_1591 * 2.0f))) * (_1612 * _1612);
  _1617 = (_1549 * 0.7f) + 0.13f;
  _1618 = _1449 + 0.09f;
  _1619 = _1450 + -0.005f;
  _1627 = saturate((sqrt((_1619 * _1619) + (_1618 * _1618)) - _1617) / (-0.0f - _1617));  // [sem: expr_sat]
  _1633 = saturate((cos(_1618) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1637 = (_1633 * _1633) * (3.0f - (_1633 * 2.0f));
  _1645 = saturate(((abs(_1637 + _1619) + -0.0143f) + abs(_1619 - _1637)) * -69.93007f);  // [sem: expr_sat]
  _1648 = _1627 * _1645;
  _1652 = _1447 * 2.25f;
  _1653 = _1448 * 2.25f;
  _1656 = (_1540 * 0.08f) + 0.15f;
  _1660 = saturate((abs(_1653) - _1656) / (-0.0f - _1656));  // [sem: expr_sat]
  _1664 = sqrt((_1653 * _1653) + (_1652 * _1652));
  _1667 = saturate((_1664 + -0.8f) * -0.7692308f);  // [sem: expr_sat]
  _1671 = _time.x;
  _1683 = max(0.9f, frac(frac((sin(_1671 * 8.55f) * 10000.0f) * (abs(sin(_1671 * 7.0f)) + 0.1f)))) * 0.08f;
  _1688 = saturate(((_1664 + -0.1f) - _1683) / (-0.120000005f - _1683));  // [sem: expr_sat]
  _1699 = saturate(((abs(_1652) * abs(_1448 * 1.6875f)) + -0.07f) * -5.882353f);  // [sem: expr_sat]
  _1703 = (_1660 * _1667) * _1699;
  _1709 = (((3.0f - (_1667 * 2.0f)) * (15.0f - (_1660 * 10.0f))) * (3.0f - (_1699 * 2.0f))) * (_1703 * _1703);
  _1713 = _1540 * -0.015f;
  _1714 = _1713 + (_1447 * 2.85f);
  _1715 = _1713 + (_1448 * 2.85f);
  _1719 = sqrt((_1714 * _1714) + (_1715 * _1715));
  _1722 = saturate((_1719 + -1.0f) * -1.4285715f);  // [sem: expr_sat]
  _1730 = saturate(((((_1722 * _1722) * _1719) * (3.0f - (_1722 * 2.0f))) + -0.1f) * 2.5f);  // [sem: expr_sat]
  _1733 = abs(_1449);
  _1735 = atan(_1450 / _1733);
  _1738 = (_1733 < 0.0f);
  _1739 = (_1733 == 0.0f);
  _1740 = (_1450 >= 0.0f);
  _1741 = (_1450 < 0.0f);
  _1749 = select(and(_1740, _1739), 1.5707964f, select(and(_1741, _1739), -1.5707964f, select(and(_1741, _1738), (_1735 + -3.1415927f), select(and(_1740, _1738), (_1735 + 3.1415927f), _1735))));
  _1760 = saturate(-0.0f - (_1454 + -1.0f));  // [sem: expr_sat]
  _1765 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1772 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1765 < (uint)170000), _1765, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._blubIntensity;
  _1773 = WaveReadLaneFirst(_1772);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1786 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1793 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1786 < (uint)170000), _1786, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._middleHaloIntensity;
  _1794 = WaveReadLaneFirst(_1793);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1797 = (((lerp(_1466, 1.0f, 0.97f)) * 0.9f) * exp2(log2(((abs(sin(_1749 * 0.8f)) + abs(sin(_1749 * 0.7f))) * 0.5f) * (((_1760 * _1760) * (3.0f - (_1760 * 2.0f))) - ((((_1730 * _1730) * 0.4f) * (3.0f - (_1730 * 2.0f))) * _1773))) * 2.5f)) * _1794;
  _1801 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1808 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1801 < (uint)170000), _1801, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerpoint;
  _1809 = WaveReadLaneFirst(_1808);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1810 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1817 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1810 < (uint)170000), _1810, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._streakGlowIntensity;
  _1818 = WaveReadLaneFirst(_1817);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1819 = (_1709 * _1709) * _1818;
  _1822 = ((_1688 * _1688) * (3.0f - (_1688 * 2.0f))) * _1809;
  _1828 = exp2(log2(_1822 * 1.2f) * 5.0f);
  _1833 = exp2(log2(_1822 * 1.1f) * 24.0f);
  _1843 = _1828 + (_1822 * 0.2f);
  _1845 = (_1819 * 0.049657132f) + (_1579 * 0.0100228265f);
  _1851 = (((3.0f - (_1645 * 2.0f)) * (3.0f - (_1627 * 2.0f))) * (_1648 * _1648)) + _1615;
  _1873 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1880 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1873 < (uint)170000), _1873, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._anamorphicIntensity;
  _1881 = WaveReadLaneFirst(_1880);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1889 = _exposure0.x;
  _1891 = 1.0f / max(0.001f, _1889);
  _1895 = max(0.0f, (_1891 * (((_1426 * saturate(_1412)) + ((_356 * 5.0f) * _1430)) + (_1881 * exp2(log2(((((_1845 + (_1615 * 0.033104755f)) + (((_1797 * 0.16689524f) + 0.033104755f) * _1797)) + _1833) + (_1843 * 0.07323897f)) * 2.0f))))));
  _1896 = max(0.0f, (_1891 * (((_1426 * saturate(_1413)) + ((_357 * 7.0f) * _1430)) + (_1881 * exp2(log2(((((_1845 + (_1851 * 0.033104755f)) + ((0.07323897f - (_1797 * 0.023238968f)) * _1797)) + _1833) + (_1843 * 0.21404113f)) * 2.0f))))));
  _1897 = max(0.0f, (_1891 * (((_1426 * saturate(_1414)) + ((_358 * 9.0f) * _1430)) + (_1881 * exp2(log2((((((((_1851 * 0.07323897f) + (_1579 * 0.033104755f)) + ((0.13286835f - (_1797 * 0.08286835f)) * _1797)) + (_1822 * 0.06370936f)) + (_1819 * 0.10985845f)) + (_1828 * 0.6038274f)) + _1833) * 2.0f))))));
  _1898 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1905 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1898 < (uint)170000), _1898, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderSmoothness;
  _1906 = WaveReadLaneFirst(_1905);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1907 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1914 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1907 < (uint)170000), _1907, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderWidth;
  _1915 = WaveReadLaneFirst(_1914);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1921 = (1.0f - _1915) * 0.5f;
  _1924 = max((abs(TEXCOORD.x + -0.5f) - _1921), 0.0f);
  _1925 = max((abs(TEXCOORD.y + -0.5f) - _1921), 0.0f);
  _1932 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1939 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1932 < (uint)170000), _1932, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderColor;
  _1940 = WaveReadLaneFirst(_1939);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1943 = (float)((uint)((uint)(((uint)((uint)(_1940)) >> 16) & 255)));
  _1946 = (float)((uint)((uint)(((uint)((uint)(_1940)) >> 8) & 255)));
  _1948 = (float)((uint)((uint)(_1940 & 255)));
  _1977 = _exposure0.x;
  _1978 = max(0.001f, _1977);
  _1982 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1989 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1982 < (uint)170000), _1982, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderRatio;
  _1990 = WaveReadLaneFirst(_1989);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1991 = _1990 * saturate(sqrt((_1925 * _1925) + (_1924 * _1924)) / _1906);
  _1998 = (_1991 * ((select(((_1943 * 0.003921569f) < 0.04045f), (_1943 * 0.000303527f), exp2(log2((_1943 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1978) - _1895)) + _1895;
  _1999 = (_1991 * ((select(((_1946 * 0.003921569f) < 0.04045f), (_1946 * 0.000303527f), exp2(log2((_1946 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1978) - _1896)) + _1896;
  _2000 = (_1991 * ((select(((_1948 * 0.003921569f) < 0.04045f), (_1948 * 0.000303527f), exp2(log2((_1948 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1978) - _1897)) + _1897;
  _2001 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _2008 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_2001 < (uint)170000), _2001, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fadeRatio;
  _2009 = WaveReadLaneFirst(_2008);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _2010 = saturate(_2009);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived_sat]
  _2017 = (_2010 * (_29.x - _1998)) + _1998;
  _2018 = (_2010 * (_29.y - _1999)) + _1999;
  _2019 = (_2010 * (_29.z - _2000)) + _2000;
  _2020 = (uint)(SV_Position.y);
  _2022 = _etcParams.y;
  if (_2022 == 1.0f) {
    _2033 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2020, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2033 = 1.0f;
  }
  _2035 = _localToneMappingParams.w;
  _2036 = (_2035 > 0.0f);
  if (_2036) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_2017, _2018, _2019));
    _2296 = _rndx_tonemapped_color.x;
    _2297 = _rndx_tonemapped_color.y;
    _2298 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2299 = _etcParams.z;
    if (_2299 == 0.0f) {
      _2302 = _etcParams.w;
      _2304 = 1.0f - abs(_2302);
      _2308 = saturate(_2302);  // [sem: _2302_sat]
      _2309 = (_2304 * _2296) + _2308;
      _2310 = (_2304 * _2297) + _2308;
      _2311 = (_2304 * _2298) + _2308;
      _2313 = _colorGradingParams.w;
      if (_2313 > 0.0f) {
        _2316 = saturate(_2313);  // [sem: _2313_sat]
        _2333 = (((max(0.0f, (1.0f - _2309)) - _2309) * _2316) + _2309);
        _2334 = (((max(0.0f, (1.0f - _2310)) - _2310) * _2316) + _2310);
        _2335 = (((max(0.0f, (1.0f - _2311)) - _2311) * _2316) + _2311);
      } else {
        _2333 = _2309;
        _2334 = _2310;
        _2335 = _2311;
      }
      _2336 = _userImageAdjust.x;
      _2337 = _userImageAdjust.y;
      _2341 = _2337 + 1.0f;
      _2345 = _2336 + 0.5f;
      _2346 = ((_2333 + -0.5f) * _2341) + _2345;
      _2347 = ((_2334 + -0.5f) * _2341) + _2345;
      _2348 = ((_2335 + -0.5f) * _2341) + _2345;
      _2350 = _colorBlind0.x;
      _2351 = _colorBlind0.y;
      _2352 = _colorBlind0.z;
      _2354 = _colorBlind1.x;
      _2355 = _colorBlind1.y;
      _2356 = _colorBlind1.z;
      _2358 = _colorBlind2.x;
      _2359 = _colorBlind2.y;
      _2360 = _colorBlind2.z;
      _2373 = _userImageAdjust.w;
      _2378 = 2.2f / ((min(max(_2373, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2389 = exp2(log2(saturate(mad(_2352, _2348, mad(_2351, _2347, (_2350 * _2346))))) * _2378);
      _2390 = exp2(log2(saturate(mad(_2356, _2348, mad(_2355, _2347, (_2354 * _2346))))) * _2378);
      _2391 = exp2(log2(saturate(mad(_2360, _2348, mad(_2359, _2347, (_2358 * _2346))))) * _2378);
    } else {
      _2389 = _2296;
      _2390 = _2297;
      _2391 = _2298;
    }
  } else {
    _2389 = _2017;
    _2390 = _2018;
    _2391 = _2019;
  }
  if (_2022 > 1.0f) {
    _2400 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2401 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_2022 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2405 = saturate(1.0f - (dot(float2(_2400, _2401), float2(_2400, _2401)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2410 = (_2405 * _2389);
    _2411 = (_2405 * _2390);
    _2412 = (_2405 * _2391);
  } else {
    _2410 = _2389;
    _2411 = _2390;
    _2412 = _2391;
  }
  _2413 = _etcParams.z;
  if (and(_2036, (_2413 > 0.0f))) {
    _2442 = select((_2410 <= 0.0031308f), (_2410 * 12.92f), (((pow(_2410, 0.41666666f)) * 1.055f) + -0.055f));
    _2443 = select((_2411 <= 0.0031308f), (_2411 * 12.92f), (((pow(_2411, 0.41666666f)) * 1.055f) + -0.055f));
    _2444 = select((_2412 <= 0.0031308f), (_2412 * 12.92f), (((pow(_2412, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2442 = _2410;
    _2443 = _2411;
    _2444 = _2412;
  }
  if (!(!(_2022 >= 1.0f))) {
    _2448 = _viewDir.w;
    _2449 = (float)((uint)((uint)(_2020)));
    if (!(_2449 < _2448)) {
      _2453 = _screenSizeAndInvSize.y;
      if (!(_2449 >= (_2453 - _2448))) {
        _2458 = _2442;
        _2459 = _2443;
        _2460 = _2444;
      } else {
        _2458 = 0.0f;
        _2459 = 0.0f;
        _2460 = 0.0f;
      }
    } else {
      _2458 = 0.0f;
      _2459 = 0.0f;
      _2460 = 0.0f;
    }
  } else {
    _2458 = _2442;
    _2459 = _2443;
    _2460 = _2444;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2458, _2459, _2460), _sunDirection.y, _moonDirection.y);
    _2458 = _rndx_final_color.x;
    _2459 = _rndx_final_color.y;
    _2460 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2458;
  SV_Target.y = _2459;
  SV_Target.z = _2460;
  SV_Target.w = _2033;
  return SV_Target;
}
