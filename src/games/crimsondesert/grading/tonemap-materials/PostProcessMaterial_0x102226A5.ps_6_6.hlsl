struct PostProcessUnderwaterStruct {
  uint _causticsTexture;
  uint _heatHazeLookupTexture;
  float _lightThreshHold;
  float _shaftStretchLength;
  float _shaftIntensity;
  float _shaftDecay;
  float _blurStrength;
  float _blurDecay;
  float _surfaceEdgeWidth;
  float _wobbleScale;
  float _wobbleSpeed;
  float _wobbleStrength;
  float _hazeStrength;
  float _hazeScale;
  float _hazeSpeed;
  float _chromaticAberrationStrength;
  float _chromaticAberrationFalloff;
  float _underWaterSaturation;
  float _causticsSplit;
  float _causticsStrength;
  uint _causticsTint;
  float _causticsSpeed;
  float _causticsLuminanceMaskStrength;
  float _causticsWorldScale;
  float _causticsSmallWorldScale;
  float _causticsSmallStrength;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t105, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t106, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t107, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t108, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t124, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t63, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t22, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t69, space36);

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
  float2 _sceneConstantDummy : packoffset(c172.z);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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

cbuffer __3__35__0__0__WaterConstantBuffer : register(b2, space35) {
  float4 _waterDepthFieldSize : packoffset(c000.x);
  float4 _waterDepthFieldTextureSize : packoffset(c001.x);
  float4 _waterDepthMinMax : packoffset(c002.x);
  column_major float4x4 _waterDepthViewProjRelative : packoffset(c003.x);
  column_major float4x4 _waterDepthViewProjRelativeInv : packoffset(c007.x);
  float4 _waterDepthFrustumPlanes[6] : packoffset(c011.x);
  float4 _waterReadbackTextureSize : packoffset(c017.x);
  column_major float4x4 _waterReadbackViewProjRelative : packoffset(c018.x);
  column_major float4x4 _waterReadbackViewProjRelativeInv : packoffset(c022.x);
  float4 _waterDepthDetailFieldSize : packoffset(c026.x);
  float4 _waterDepthDetailFieldTextureSize : packoffset(c027.x);
  column_major float4x4 _waterDepthDetailViewProjRelative : packoffset(c028.x);
  column_major float4x4 _waterDepthDetailViewProjRelativeInv : packoffset(c032.x);
  float4 _waterDepthDetailFrustumPlanes[6] : packoffset(c036.x);
  float4 _ripplePivot : packoffset(c042.x);
  float4 _rippleFieldSize : packoffset(c043.x);
  float4 _rippleFieldTextureSize : packoffset(c044.x);
  float4 _shallowWaterPivot : packoffset(c045.x);
  float4 _shallowWaterFieldSize : packoffset(c046.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c047.x);
};

cbuffer __3__35__0__0__SeaConstantBuffer : register(b0, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeSize1 : packoffset(c001.x);
  float _cascadeSize2 : packoffset(c001.y);
  float _cascadeSize3 : packoffset(c001.z);
  float _cascadeSize4 : packoffset(c001.w);
  float _cascadeAmplitude1 : packoffset(c002.x);
  float _cascadeAmplitude2 : packoffset(c002.y);
  float _cascadeAmplitude3 : packoffset(c002.z);
  float _cascadeAmplitude4 : packoffset(c002.w);
  float _choppyScale : packoffset(c003.x);
  float _seaExtinctionCoefficient : packoffset(c003.y);
  float _underWaterMossRate : packoffset(c003.z);
  float _underWaterMossScale : packoffset(c003.w);
  uint _scatteringAlbedo : packoffset(c004.x);
  float _waterRatio : packoffset(c004.y);
  float _mossHeightDepth : packoffset(c004.z);
  float _mossFadeRange : packoffset(c004.w);
  float _dirDependency : packoffset(c005.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c005.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c005.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c005.w);
  float4 _underWaterTintParams0 : packoffset(c006.x);
  float4 _underWaterTintParams1 : packoffset(c007.x);
  uint _applyOceanWave : packoffset(c008.x);
  float _seaWaveTime : packoffset(c008.y);
  float _seaWaveSpeed : packoffset(c008.z);
  float _seaWaveAmp : packoffset(c008.w);
  float _fftDisplacementScale : packoffset(c009.x);
  uint _underWaterTintColor : packoffset(c009.y);
  float3 _dummyParams : packoffset(c010.x);
};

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

struct BindlessParameters_PostProcessUnderwater {
  PostProcessUnderwaterStruct BindlessParameters_PostProcessUnderwater;
};

typedef BindlessParameters_PostProcessUnderwater BindlessParameters_PostProcessUnderwater_t;
ConstantBuffer<BindlessParameters_PostProcessUnderwater_t> BindlessParameters_PostProcessUnderwater[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _38;
  float _47;
  int _48;
  float _56;
  float _57;
  float _58;
  float _59;
  int _62;
  float _70;
  float _71;
  int _108;
  float _116;
  float _117;
  float _226;
  float _227;
  float _228;
  float _352;
  float _353;
  float _354;
  float _478;
  bool _535;
  float _536;
  float _550;
  float _551;
  float _552;
  float _584;
  float _585;
  float _586;
  float _1169;
  float _1170;
  float _1171;
  float _1291;
  float _1292;
  float _1293;
  float _1306;
  float _1307;
  float _1800;
  bool _1861;
  float _1862;
  float _1863;
  float _1869;
  float _2266;
  float _2267;
  float _2268;
  float _2282;
  float _2487;
  float _2488;
  float _2489;
  float _2582;
  float _2583;
  float _2584;
  float _2638;
  float _2639;
  float _2640;
  float _2659;
  float _2660;
  float _2661;
  float _2691;
  float _2692;
  float _2693;
  float _2707;
  float _2708;
  float _2709;
  int _120;
  float _128;
  float _129;
  int _132;
  float _140;
  float _141;
  float _144;
  float _145;
  int _158;
  int _166;
  float4 _173;
  int _177;
  int _185;
  float4 _192;
  float _214;
  float _219;
  float _220;
  int _229;
  float _237;
  float _246;
  float _247;
  float _253;
  float _254;
  float _255;
  float _256;
  float _278;
  float _282;
  float _286;
  float _290;
  float _292;
  float _293;
  float _294;
  float _295;
  float _303;
  float4 _317;
  float _330;
  float _331;
  float _332;
  float _334;
  float _356;
  float _357;
  float _358;
  float _359;
  float _362;
  float _366;
  float _368;
  float _373;
  float _376;
  float _378;
  float _406;
  float _411;
  float _413;
  float _417;
  float _420;
  float _422;
  float _436;
  float _437;
  float _438;
  float _447;
  float _449;
  float _461;
  float _463;
  float _484;
  float _486;
  float _489;
  float _492;
  float _499;
  float _501;
  float _514;
  float _527;
  float _539;
  float4 _558;
  float _563;
  int _564;
  float _572;
  float _573;
  float _590;
  float _591;
  float _592;
  float _596;
  float4 _603;
  float _607;
  int _608;
  float _616;
  float _617;
  float _624;
  float4 _628;
  float _632;
  int _633;
  float _641;
  float _642;
  float4 _652;
  float _656;
  int _657;
  float _665;
  float _666;
  float _673;
  float4 _677;
  float _681;
  int _682;
  float _690;
  float _691;
  float4 _701;
  float _705;
  int _706;
  float _714;
  float _715;
  float4 _727;
  float _731;
  int _732;
  float _740;
  float _741;
  float _748;
  float _749;
  float4 _754;
  float _758;
  int _759;
  float _767;
  float _768;
  float4 _779;
  float _783;
  int _784;
  float _792;
  float _793;
  float _800;
  float _801;
  float4 _806;
  float _810;
  int _811;
  float _819;
  float _820;
  float4 _831;
  float _835;
  int _836;
  float _844;
  float _845;
  float _852;
  float _860;
  float _868;
  float _913;
  float _923;
  float _925;
  int _942;
  float _950;
  float _951;
  float4 _955;
  float _959;
  int _960;
  float _968;
  float _969;
  float _988;
  float _989;
  float _994;
  float _998;
  bool _999;
  int _1000;
  float _1008;
  float _1010;
  float _1028;
  float _1033;
  float4 _1036;
  float _1040;
  int _1041;
  float _1049;
  float _1050;
  float _1065;
  float _1067;
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float4 _1088;
  float _1092;
  int _1093;
  float _1101;
  float4 _1110;
  float _1114;
  int _1115;
  float _1123;
  float _1124;
  float _1131;
  float _1132;
  float _1133;
  float4 _1134;
  float _1138;
  int _1139;
  float _1147;
  float _1153;
  float _1157;
  float _1164;
  float _1175;
  int _1180;
  float _1188;
  float _1193;
  float _1196;
  float _1197;
  float _1198;
  float4 _1213;
  float _1217;
  int _1218;
  float _1226;
  float _1227;
  float _1234;
  float4 _1238;
  float _1242;
  int _1243;
  float _1251;
  float _1252;
  float _1259;
  float _1262;
  float _1264;
  float _1277;
  float _1278;
  float _1279;
  float _1280;
  float _1300;
  int _1308;
  float _1316;
  int _1317;
  float _1325;
  float _1326;
  float _1327;
  float _1330;
  float _1333;
  float _1334;
  float _1335;
  float _1337;
  float _1338;
  float _1339;
  float _1340;
  float _1341;
  float _1342;
  float _1343;
  float _1344;
  float _1345;
  float _1346;
  int _1347;
  float _1355;
  float _1356;
  float _1358;
  int _1360;
  int _1368;
  int _1377;
  int _1385;
  int _1394;
  int _1402;
  int _1411;
  float _1419;
  float _1420;
  float _1422;
  int _1424;
  int _1432;
  int _1441;
  int _1449;
  int _1458;
  int _1466;
  int _1478;
  float _1486;
  float _1487;
  float _1488;
  float _1491;
  float _1496;
  float _1497;
  float _1498;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1511;
  float _1512;
  int _1513;
  float _1521;
  float _1522;
  float _1524;
  int _1526;
  int _1534;
  int _1543;
  int _1551;
  int _1560;
  int _1568;
  int _1577;
  float _1585;
  float _1586;
  float _1588;
  int _1590;
  int _1598;
  int _1607;
  int _1615;
  int _1624;
  int _1632;
  int _1644;
  float _1652;
  int _1659;
  int _1667;
  float _1670;
  float _1673;
  float _1675;
  int _1703;
  float _1711;
  int _1713;
  float _1721;
  float _1726;
  float _1727;
  float _1732;
  float _1734;
  float _1738;
  float _1741;
  float _1743;
  float _1757;
  float _1758;
  float _1759;
  float _1768;
  float _1771;
  float _1783;
  float _1785;
  float _1806;
  float _1808;
  float _1811;
  float _1814;
  float _1821;
  float _1823;
  float _1836;
  float _1849;
  float _1854;
  float _1864;
  float _1877;
  float _1884;
  float _1889;
  float _1895;
  float _1912;
  float _1914;
  float _1916;
  float _1920;
  float4 _1927;
  float _1931;
  int _1932;
  float _1940;
  float _1941;
  float _1948;
  float4 _1952;
  float _1956;
  int _1957;
  float _1965;
  float _1966;
  float4 _1976;
  float _1980;
  int _1981;
  float _1989;
  float _1990;
  float _1997;
  float4 _2001;
  float _2005;
  int _2006;
  float _2014;
  float _2015;
  float4 _2025;
  float _2029;
  int _2030;
  float _2038;
  float _2039;
  float4 _2051;
  float _2055;
  int _2056;
  float _2064;
  float _2065;
  float _2072;
  float _2073;
  float4 _2078;
  float _2082;
  int _2083;
  float _2091;
  float _2092;
  float4 _2103;
  float _2107;
  int _2108;
  float _2116;
  float _2117;
  float _2124;
  float _2125;
  float4 _2130;
  float _2134;
  int _2135;
  float _2143;
  float _2144;
  float4 _2155;
  float _2159;
  int _2160;
  float _2168;
  float _2169;
  float _2176;
  float _2184;
  float _2192;
  float _2237;
  float _2247;
  float _2249;
  uint _2269;
  bool _2285;
  float _2291;
  float _2340;
  float _2341;
  float _2342;
  float _2344;
  float _2351;
  float _2352;
  float _2353;
  float _2372;
  float _2373;
  float _2374;
  float _2375;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  float _2426;
  float _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2458;
  float _2461;
  float _2468;
  float _2469;
  float _2470;
  float _2499;
  float _2524;
  float _2525;
  float _2526;
  float _2545;
  float _2546;
  float _2547;
  float _2553;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  float _2565;
  float _2590;
  float _2594;
  float _2595;
  float _2596;
  float _2597;
  float _2627;
  float _2649;
  float _2650;
  float _2654;
  float _2698;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _38 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _47 = (_srcTargetSizeAndInv.x / max(_srcTargetSizeAndInv.y, 1.0f)) * TEXCOORD.x;
  _48 = WaveReadLaneFirst(_materialIndex);
  _56 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_48 < (uint)170000), _48, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleScale);
  _57 = max(_56, 0.001f);
  _58 = _57 * _47;
  _59 = _57 * TEXCOORD.y;
  _62 = WaveReadLaneFirst(_materialIndex);
  _70 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleSpeed);
  _71 = _70 * _time.x;
  _108 = WaveReadLaneFirst(_materialIndex);
  _116 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength);
  _117 = max(_116, 0.0f);
  if (!(_117 <= 0.0f)) {
    _120 = WaveReadLaneFirst(_materialIndex);
    _128 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_120 < (uint)170000), _120, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeScale);
    _129 = max(_128, 0.001f);
    _132 = WaveReadLaneFirst(_materialIndex);
    _140 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_132 < (uint)170000), _132, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeSpeed);
    _141 = _140 * _time.x;
    _144 = (_47 * 1.65f) * _129;
    _145 = (TEXCOORD.y * 0.72f) * _129;
    _158 = WaveReadLaneFirst(_materialIndex);
    _166 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_158 < (uint)170000), _158, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture);
    _173 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_166 < (uint)65000), _166, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_141 * 0.035f) + _144), ((_141 * 0.22f) + _145)));
    _177 = WaveReadLaneFirst(_materialIndex);
    _185 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_177 < (uint)170000), _177, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture);
    _192 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_185 < (uint)65000), _185, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_144 * 1.73f) + 0.37f) - (_141 * 0.027f)), (((_145 * 1.21f) + 0.61f) + (_141 * 0.16f))));
    // [sem: expr_sat]
    _214 = saturate((min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) + -0.015f) * 15.384616f);
    _219 = ((_214 * _214) * ((_192.z * 0.32f) + (_173.z * 0.68f))) * (3.0f - (_214 * 2.0f));
    _220 = _219 * _117;
    _226 = _219;
    _227 = (((((_173.x * 1.36f) + -1.0f) + (_192.x * 0.64f)) * 1.3f) * _220);
    _228 = (((((_173.y * 1.36f) + -1.0f) + (_192.y * 0.64f)) * 0.78f) * _220);
  } else {
    _226 = 0.0f;
    _227 = 0.0f;
    _228 = 0.0f;
  }
  _229 = WaveReadLaneFirst(_materialIndex);
  _237 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_229 < (uint)170000), _229, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleStrength);
  _246 = min(max(((_227 + TEXCOORD.x) + (_237 * (((sin((((TEXCOORD.y + _47) * 10.0f) * _57) - (_71 * 1.35f)) * 0.35f) + sin((_71 * 2.0f) + (_59 * 18.0f))) + (cos((_59 * 7.0f) - (_71 * 1.1f)) * 0.2f)))), 0.001f), 0.999f);
  _247 = min(max(((_228 + TEXCOORD.y) + (_237 * (((sin((_71 * 1.2f) + (((_47 - TEXCOORD.y) * 9.0f) * _57)) * 0.3f) + cos((_58 * 16.0f) - (_71 * 1.75f))) + (sin((_71 * 1.05f) + (_58 * 6.0f)) * 0.18f)))), 0.001f), 0.999f);
  _253 = (_246 * 2.0f) + -1.0f;
  _254 = _247 * 2.0f;
  _255 = 1.0f - _254;
  _256 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247))).x));
  _278 = mad((_invViewProj[0].y), _255, ((_invViewProj[0].x) * _253));
  _282 = mad((_invViewProj[1].y), _255, ((_invViewProj[1].x) * _253));
  _286 = mad((_invViewProj[2].y), _255, ((_invViewProj[2].x) * _253));
  _290 = mad((_invViewProj[3].y), _255, ((_invViewProj[3].x) * _253));
  _292 = mad((_invViewProj[3].z), _256, _290) + (_invViewProj[3].w);
  _293 = (mad((_invViewProj[0].z), _256, _278) + (_invViewProj[0].w)) / _292;
  _294 = (mad((_invViewProj[1].z), _256, _282) + (_invViewProj[1].w)) / _292;
  _295 = (mad((_invViewProj[2].z), _256, _286) + (_invViewProj[2].w)) / _292;
  _303 = ((_invViewProj[3].w) + (_invViewProj[3].z)) + _290;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _317 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * _246) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * _247) + -0.5f))), 0));
  _330 = (saturate(_317.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _331 = (saturate(_317.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _332 = (saturate(_317.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _334 = rsqrt(dot(float3(_330, _331, _332), float3(_330, _331, _332)));  // [sem: invLength]
  if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
    _352 = _sunDirection.x;
    _353 = _sunDirection.y;
    _354 = _sunDirection.z;
  } else {
    _352 = _moonDirection.x;
    _353 = _moonDirection.y;
    _354 = _moonDirection.z;
  }
  _356 = rsqrt(dot(float3(_352, _353, _354), float3(_352, _353, _354)));  // [sem: invLength]
  _357 = _356 * _352;
  _358 = _356 * _353;
  _359 = _356 * _354;
  _362 = saturate((_358 + -0.15f) * 3.3333335f);  // [sem: expr_sat]
  _366 = (_362 * _362) * (3.0f - (_362 * 2.0f));
  _368 = saturate(dot(float3((_334 * _330), (_334 * _331), (_332 * _334)), float3(_357, _358, _359)));  // [sem: expr_sat]
  _373 = (float)((uint)((uint)(((uint)((uint)(_underWaterTintColor)) >> 16) & 255)));
  _376 = (float)((uint)((uint)(((uint)((uint)(_underWaterTintColor)) >> 8) & 255)));
  _378 = (float)((uint)((uint)(_underWaterTintColor & 255)));
  _406 = ((((_invViewProj[1].w) + (_invViewProj[1].z)) + _282) / _303) + -0.006f;
  _411 = (((_278 + (_invViewProj[0].z)) + (_invViewProj[0].w)) / _303) - _viewPos.x;
  _413 = ((((_invViewProj[2].w) + (_invViewProj[2].z)) + _286) / _303) - _viewPos.z;
  _417 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
  _420 = abs(_411);
  _422 = abs(_413);
  if ((((_420 - _417) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_406 - _viewPos.y)) < 0.0f)) && ((_422 - _417) < 0.0f)) {
    _436 = _waterDepthFieldSize.w * _413;
    _437 = (_waterDepthFieldSize.z * _411) + 0.5f;
    _438 = _436 + 0.5f;
    if (!((_438 >= 1.0f) || ((_438 <= 0.0f) || ((_437 <= 0.0f) || (_437 >= 1.0f))))) {
      _447 = 0.5f - _436;
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _449 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_437, _447), 0.0f);
      _461 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _463 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if ((_420 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_422 < (_waterDepthDetailFieldSize.z * 0.5f))) {
        _478 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _411) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _413))), 0.0f)).x);
      } else {
        _478 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_437, _447), 0.0f)).x);
      }
      _484 = select((_478 < 1.0f), (_463 - (_478 * _461)), -10000.0f);
      _486 = select((_449.x < 1.0f), (_463 - (_461 * _449.x)), -10000.0f);
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _489 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_437, _447), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _492 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_437, _447), 0.0f);
      _499 = select((_489.x < 1.0f), (_463 - (_489.x * _461)), -10000.0f);
      _501 = select((_492.x < 1.0f), (_463 - (_492.x * _461)), -10000.0f);
      if (((_406 >= _486) && (_406 < _484)) && ((_406 > _499) || (_406 < _501))) {
        _514 = select((_501 < _486), 0.0f, 1.0f) * select((_484 < _499), 0.0f, 1.0f);
        _527 = (_514 * ((_501 - _484) + ((_484 - _501) * select((_406 < _499), 0.0f, 1.0f)))) + _484;
        _535 = true;
        _536 = ((_406 - _527) - (((select((_484 < _501), 0.0f, 1.0f) * select((_499 < _484), 0.0f, 1.0f)) * (1.0f - _514)) * (_501 - _527)));
      } else {
        _535 = false;
        _536 = 0.0f;
      }
    } else {
      _535 = false;
      _536 = 0.0f;
    }
  } else {
    _535 = false;
    _536 = 0.0f;
  }
  if (_535) {
    _539 = saturate(_536 * -166.66667f);  // [sem: expr_sat]
    _550 = ((_539 * (select(((_373 * 0.003921569f) < 0.04045f), (_373 * 0.000303527f), exp2(log2((_373 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _551 = ((_539 * (select(((_376 * 0.003921569f) < 0.04045f), (_376 * 0.000303527f), exp2(log2((_376 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _552 = ((_539 * (select(((_378 * 0.003921569f) < 0.04045f), (_378 * 0.000303527f), exp2(log2((_378 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
  } else {
    _550 = 1.0f;
    _551 = 1.0f;
    _552 = 1.0f;
  }
  if ((_368 <= 0.0f) || (!_535)) {
    _558 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    if (_535) {
      _563 = dot(float3(_558.x, _558.y, _558.z), float3(0.2126f, 0.7152f, 0.0722f));
      _564 = WaveReadLaneFirst(_materialIndex);
      _572 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_564 < (uint)170000), _564, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _573 = max(_572, 0.0f);
      _584 = ((_573 * (_558.x - _563)) + _563);
      _585 = ((_573 * (_558.y - _563)) + _563);
      _586 = ((_573 * (_558.z - _563)) + _563);
    } else {
      _584 = _558.x;
      _585 = _558.y;
      _586 = _558.z;
    }
    _590 = (_584 * _550) + _38.x;
    _591 = (_585 * _551) + _38.y;
    _592 = (_586 * _552) + _38.z;
    if (_535) {
      _596 = 1.0f - saturate(_536 * -25.0f);
      if (_596 > 0.0f) {
        _603 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _607 = dot(float3(_603.x, _603.y, _603.z), float3(0.2126f, 0.7152f, 0.0722f));
        _608 = WaveReadLaneFirst(_materialIndex);
        _616 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_608 < (uint)170000), _608, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _617 = max(_616, 0.0f);
        _624 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _628 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_624 + TEXCOORD.y)));
        _632 = dot(float3(_628.x, _628.y, _628.z), float3(0.2126f, 0.7152f, 0.0722f));
        _633 = WaveReadLaneFirst(_materialIndex);
        _641 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_633 < (uint)170000), _633, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _642 = max(_641, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _652 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _624)));
        _656 = dot(float3(_652.x, _652.y, _652.z), float3(0.2126f, 0.7152f, 0.0722f));
        _657 = WaveReadLaneFirst(_materialIndex);
        _665 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_657 < (uint)170000), _657, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _666 = max(_665, 0.0f);
        _673 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _677 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_673 + TEXCOORD.y)));
        _681 = dot(float3(_677.x, _677.y, _677.z), float3(0.2126f, 0.7152f, 0.0722f));
        _682 = WaveReadLaneFirst(_materialIndex);
        _690 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_682 < (uint)170000), _682, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _691 = max(_690, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _701 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _673)));
        _705 = dot(float3(_701.x, _701.y, _701.z), float3(0.2126f, 0.7152f, 0.0722f));
        _706 = WaveReadLaneFirst(_materialIndex);
        _714 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_706 < (uint)170000), _706, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _715 = max(_714, 0.0f);
        _727 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _731 = dot(float3(_727.x, _727.y, _727.z), float3(0.2126f, 0.7152f, 0.0722f));
        _732 = WaveReadLaneFirst(_materialIndex);
        _740 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_732 < (uint)170000), _732, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _741 = max(_740, 0.0f);
        _748 = _srcTargetSizeAndInv.z * 0.8307693f;
        _749 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _754 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_748 + TEXCOORD.x), (_749 + TEXCOORD.y)));
        _758 = dot(float3(_754.x, _754.y, _754.z), float3(0.2126f, 0.7152f, 0.0722f));
        _759 = WaveReadLaneFirst(_materialIndex);
        _767 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_759 < (uint)170000), _759, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _768 = max(_767, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _779 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _748), (TEXCOORD.y - _749)));
        _783 = dot(float3(_779.x, _779.y, _779.z), float3(0.2126f, 0.7152f, 0.0722f));
        _784 = WaveReadLaneFirst(_materialIndex);
        _792 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_784 < (uint)170000), _784, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _793 = max(_792, 0.0f);
        _800 = _srcTargetSizeAndInv.z * 1.9384615f;
        _801 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _806 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_800 + TEXCOORD.x), (_801 + TEXCOORD.y)));
        _810 = dot(float3(_806.x, _806.y, _806.z), float3(0.2126f, 0.7152f, 0.0722f));
        _811 = WaveReadLaneFirst(_materialIndex);
        _819 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_811 < (uint)170000), _811, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _820 = max(_819, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _831 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _800), (TEXCOORD.y - _801)));
        _835 = dot(float3(_831.x, _831.y, _831.z), float3(0.2126f, 0.7152f, 0.0722f));
        _836 = WaveReadLaneFirst(_materialIndex);
        _844 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_836 < (uint)170000), _836, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _845 = max(_844, 0.0f);
        _852 = _705 + _681;
        _860 = _656 + _632;
        _868 = _731 + _607;
        _913 = sin(_596 * 3.1415927f);
        _923 = saturate(exp2(log2(_913 * ((_596 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _925 = 0.35f - (saturate(pow(_913, 5.0f)) * 0.14999999f);
        _2266 = (((((_925 * _550) * (((((((((_860 + (_642 * (_628.x - _632))) + (_666 * (_652.x - _656))) + _758) + (_768 * (_754.x - _758))) + _783) + (_793 * (_779.x - _783))) * 0.31621623f) + (((_868 + (_617 * (_603.x - _607))) + (_741 * (_727.x - _731))) * 0.22702703f)) + (((((((_852 + (_691 * (_677.x - _681))) + (_715 * (_701.x - _705))) + _810) + (_820 * (_806.x - _810))) + _835) + (_845 * (_831.x - _835))) * 0.07027027f))) - _590) * _923) + _590);
        _2267 = (((((_925 * _551) * (((((((((_860 + (_642 * (_628.y - _632))) + (_666 * (_652.y - _656))) + _758) + (_768 * (_754.y - _758))) + _783) + (_793 * (_779.y - _783))) * 0.31621623f) + (((_868 + (_617 * (_603.y - _607))) + (_741 * (_727.y - _731))) * 0.22702703f)) + (((((((_852 + (_691 * (_677.y - _681))) + (_715 * (_701.y - _705))) + _810) + (_820 * (_806.y - _810))) + _835) + (_845 * (_831.y - _835))) * 0.07027027f))) - _591) * _923) + _591);
        _2268 = (((((_925 * _552) * (((((((((_860 + (_642 * (_628.z - _632))) + (_666 * (_652.z - _656))) + _758) + (_768 * (_754.z - _758))) + _783) + (_793 * (_779.z - _783))) * 0.31621623f) + (((_868 + (_617 * (_603.z - _607))) + (_741 * (_727.z - _731))) * 0.22702703f)) + (((((((_852 + (_691 * (_677.z - _681))) + (_715 * (_701.z - _705))) + _810) + (_820 * (_806.z - _810))) + _835) + (_845 * (_831.z - _835))) * 0.07027027f))) - _592) * _923) + _592);
      } else {
        _2266 = _590;
        _2267 = _591;
        _2268 = _592;
      }
    } else {
      _2266 = _590;
      _2267 = _591;
      _2268 = _592;
    }
  } else {
    _942 = WaveReadLaneFirst(_materialIndex);
    _950 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_942 < (uint)170000), _942, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength);
    _951 = max(_950, 0.0f);
    if (!(_951 <= 0.0f)) {
      _988 = (_951 * 0.00046296295f) * _bufferSizeAndInvSize.y;
      _989 = _254 + -1.0f;
      _994 = (_bufferSizeAndInvSize.x / max(_bufferSizeAndInvSize.y, 1.0f)) * _253;
      _998 = sqrt((_994 * _994) + (_989 * _989));
      _999 = (_998 > 0.0001f);
      _1000 = WaveReadLaneFirst(_materialIndex);
      _1008 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1000 < (uint)170000), _1000, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff);
      _1010 = saturate(saturate(max(abs(_253), abs(_989))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1028 = saturate((min((min(_246, (1.0f - _246)) * _bufferSizeAndInvSize.x), (min(_247, (1.0f - _247)) * _bufferSizeAndInvSize.y)) + -0.5f) / (_988 + 0.5f));
      _1033 = ((_1028 * _1028) * exp2(log2((_1010 * _1010) * (3.0f - (_1010 * 2.0f))) * max(_1008, 0.001f))) * (3.0f - (_1028 * 2.0f));
      if (!(_1033 <= 0.0001f)) {
        _1065 = _1033 * _988;
        _1067 = (_1065 * _bufferSizeAndInvSize.z) * select(_999, (_994 / _998), 0.0f);
        _1069 = (_1065 * _bufferSizeAndInvSize.w) * select(_999, (_989 / _998), 0.0f);
        _1070 = _bufferSizeAndInvSize.z * 0.5f;
        _1071 = _bufferSizeAndInvSize.w * 0.5f;
        _1072 = 1.0f - _1070;
        _1073 = 1.0f - _1071;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1088 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - (_1067 * 2.0f)), _1070), _1072), min(max((_247 - (_1069 * 2.0f)), _1071), _1073)));
        _1092 = dot(float3(_1088.x, _1088.y, _1088.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1093 = WaveReadLaneFirst(_materialIndex);
        _1101 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1093 < (uint)170000), _1093, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1110 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_246, _1070), _1072), min(max(_247, _1071), _1073)));
        _1114 = dot(float3(_1110.x, _1110.y, _1110.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1115 = WaveReadLaneFirst(_materialIndex);
        _1123 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1115 < (uint)170000), _1115, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1124 = max(_1123, 0.0f);
        _1131 = (_1124 * (_1110.x - _1114)) + _1114;
        _1132 = (_1124 * (_1110.y - _1114)) + _1114;
        _1133 = (_1124 * (_1110.z - _1114)) + _1114;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1134 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1067), _1070), _1072), min(max((_247 - _1069), _1071), _1073)));
        _1138 = dot(float3(_1134.x, _1134.y, _1134.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1139 = WaveReadLaneFirst(_materialIndex);
        _1147 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1139 < (uint)170000), _1139, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1153 = ((((max(_1101, 0.0f) * (_1088.x - _1092)) + _1092) - _1131) * 0.65f) + _1131;
        _1157 = (((_1138 - _1133) + (max(_1147, 0.0f) * (_1134.z - _1138))) * 0.65f) + _1133;
        _1164 = min(max(((dot(float3(_1131, _1132, _1133), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1153, _1132, _1157), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1169 = (_1164 * _1153);
        _1170 = (_1164 * _1132);
        _1171 = (_1164 * _1157);
      } else {
        _1036 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1040 = dot(float3(_1036.x, _1036.y, _1036.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1041 = WaveReadLaneFirst(_materialIndex);
        _1049 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1041 < (uint)170000), _1041, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1050 = max(_1049, 0.0f);
        _1169 = ((_1050 * (_1036.x - _1040)) + _1040);
        _1170 = ((_1050 * (_1036.y - _1040)) + _1040);
        _1171 = ((_1050 * (_1036.z - _1040)) + _1040);
      }
    } else {
      _955 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _959 = dot(float3(_955.x, _955.y, _955.z), float3(0.2126f, 0.7152f, 0.0722f));
      _960 = WaveReadLaneFirst(_materialIndex);
      _968 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_960 < (uint)170000), _960, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _969 = max(_968, 0.0f);
      _1169 = ((_969 * (_955.x - _959)) + _959);
      _1170 = ((_969 * (_955.y - _959)) + _959);
      _1171 = ((_969 * (_955.z - _959)) + _959);
    }
    _1175 = sqrt((_228 * _228) + (_227 * _227));
    if (!((_226 <= 0.0001f) || (_1175 <= 1e-06f))) {
      _1180 = WaveReadLaneFirst(_materialIndex);
      _1188 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1180 < (uint)170000), _1180, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength);
      _1193 = max(_1188, 0.0f) * _226;
      _1196 = min(((_1193 * 0.04f) + (_1175 * 0.7f)), 0.0028f);
      _1197 = _1196 * (_227 / _1175);
      _1198 = _1196 * (_228 / _1175);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1213 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1197 + _246), 0.001f), 0.999f), min(max((_1198 + _247), 0.001f), 0.999f)));
      _1217 = dot(float3(_1213.x, _1213.y, _1213.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1218 = WaveReadLaneFirst(_materialIndex);
      _1226 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1218 < (uint)170000), _1218, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1227 = max(_1226, 0.0f);
      _1234 = (_1227 * (_1213.x - _1217)) + _1217;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1238 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1197), 0.001f), 0.999f), min(max((_247 - _1198), 0.001f), 0.999f)));
      _1242 = dot(float3(_1238.x, _1238.y, _1238.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1243 = WaveReadLaneFirst(_materialIndex);
      _1251 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1243 < (uint)170000), _1243, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1252 = max(_1251, 0.0f);
      _1259 = (_1252 * (_1238.z - _1242)) + _1242;
      _1262 = min(max((_1193 * 18.0f), 0.0f), 0.14f);
      _1264 = 1.0f - (_1262 * 2.0f);
      _1277 = (_1264 * _1169) + (((_1242 + _1234) + (_1252 * (_1238.x - _1242))) * _1262);
      _1278 = (_1264 * _1170) + (((((_1227 * (_1213.y - _1217)) + _1217) + _1242) + (_1252 * (_1238.y - _1242))) * _1262);
      _1279 = (_1264 * _1171) + ((((_1227 * (_1213.z - _1217)) + _1217) + _1259) * _1262);
      _1280 = _1262 * 0.45f;
      _1291 = (lerp(_1277, _1234, _1280));  // [sem: blended]
      _1292 = (lerp(_1278, _1170, _1280));  // [sem: blended]
      _1293 = (lerp(_1279, _1259, _1280));  // [sem: blended]
    } else {
      _1291 = _1169;  // [sem: blended]
      _1292 = _1170;  // [sem: blended]
      _1293 = _1171;  // [sem: blended]
    }
    if (!(_358 <= 0.0f)) {
      _1300 = (_seaBaseline - _294) / max(_358, 0.05f);
      _1306 = ((_1300 * _357) + _293);
      _1307 = ((_1300 * _359) + _295);
    } else {
      _1306 = _293;
      _1307 = _295;
    }
    _1308 = WaveReadLaneFirst(_materialIndex);
    _1316 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1308 < (uint)170000), _1308, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed);
    _1317 = WaveReadLaneFirst(_materialIndex);
    _1325 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1317 < (uint)170000), _1317, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale);
    _1326 = max(_1325, 0.001f);
    _1327 = 1.0f / _1326;
    _1330 = _time.x * _1316;
    _1333 = _1327 * _1307;
    _1334 = (_1327 * _1306) + (_1330 * 0.75f);
    _1335 = -1.0f / _1326;
    _1337 = _1335 * _1307;
    _1338 = _1330 + (_1335 * _1306);
    _1339 = ddx_coarse(_1334);
    _1340 = ddx_coarse(_1333);
    _1341 = ddy_coarse(_1334);
    _1342 = ddy_coarse(_1333);
    _1343 = ddx_coarse(_1338);
    _1344 = ddx_coarse(_1337);
    _1345 = ddy_coarse(_1338);
    _1346 = ddy_coarse(_1337);
    _1347 = WaveReadLaneFirst(_materialIndex);
    _1355 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1347 < (uint)170000), _1347, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _1356 = _1355 + _1334;
    _1358 = _1333 - _1355;
    _1360 = WaveReadLaneFirst(_materialIndex);
    _1368 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1360 < (uint)170000), _1360, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1377 = WaveReadLaneFirst(_materialIndex);
    _1385 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1377 < (uint)170000), _1377, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1394 = WaveReadLaneFirst(_materialIndex);
    _1402 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1394 < (uint)170000), _1394, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1411 = WaveReadLaneFirst(_materialIndex);
    _1419 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1411 < (uint)170000), _1411, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _1420 = _1419 + _1338;
    _1422 = _1337 - _1419;
    _1424 = WaveReadLaneFirst(_materialIndex);
    _1432 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1424 < (uint)170000), _1424, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1441 = WaveReadLaneFirst(_materialIndex);
    _1449 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1441 < (uint)170000), _1441, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1458 = WaveReadLaneFirst(_materialIndex);
    _1466 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1458 < (uint)170000), _1458, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1478 = WaveReadLaneFirst(_materialIndex);
    _1486 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1478 < (uint)170000), _1478, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale);
    _1487 = max(_1486, 0.001f);
    _1488 = 1.0f / _1487;
    _1491 = _time.x * _1316;
    _1496 = ((_1491 * 1.15f) + 0.37f) + (_1488 * _1306);
    _1497 = (_1488 * _1307) + 0.61f;
    _1498 = -1.0f / _1487;
    _1503 = ((_1491 * 1.35f) + -0.61f) + (_1498 * _1306);
    _1504 = (_1498 * _1307) + -0.37f;
    _1505 = ddx_coarse(_1496);
    _1506 = ddx_coarse(_1497);
    _1507 = ddy_coarse(_1496);
    _1508 = ddy_coarse(_1497);
    _1509 = ddx_coarse(_1503);
    _1510 = ddx_coarse(_1504);
    _1511 = ddy_coarse(_1503);
    _1512 = ddy_coarse(_1504);
    _1513 = WaveReadLaneFirst(_materialIndex);
    _1521 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1513 < (uint)170000), _1513, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _1522 = _1521 + _1496;
    _1524 = _1497 - _1521;
    _1526 = WaveReadLaneFirst(_materialIndex);
    _1534 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1526 < (uint)170000), _1526, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1543 = WaveReadLaneFirst(_materialIndex);
    _1551 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1543 < (uint)170000), _1543, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1560 = WaveReadLaneFirst(_materialIndex);
    _1568 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1560 < (uint)170000), _1560, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1577 = WaveReadLaneFirst(_materialIndex);
    _1585 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1577 < (uint)170000), _1577, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _1586 = _1585 + _1503;
    _1588 = _1504 - _1585;
    _1590 = WaveReadLaneFirst(_materialIndex);
    _1598 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1590 < (uint)170000), _1590, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1607 = WaveReadLaneFirst(_materialIndex);
    _1615 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1607 < (uint)170000), _1607, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1624 = WaveReadLaneFirst(_materialIndex);
    _1632 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1624 < (uint)170000), _1624, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _1644 = WaveReadLaneFirst(_materialIndex);
    _1652 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1644 < (uint)170000), _1644, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength);
    _1659 = WaveReadLaneFirst(_materialIndex);
    _1667 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1659 < (uint)170000), _1659, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint);
    _1670 = (float)((uint)((uint)(((uint)((uint)(_1667)) >> 16) & 255)));
    _1673 = (float)((uint)((uint)(((uint)((uint)(_1667)) >> 8) & 255)));
    _1675 = (float)((uint)((uint)(_1667 & 255)));
    _1703 = WaveReadLaneFirst(_materialIndex);
    _1711 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1703 < (uint)170000), _1703, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength);
    _1713 = WaveReadLaneFirst(_materialIndex);
    _1721 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1713 < (uint)170000), _1713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength);
    _1726 = (min(max(_1721, 0.0f), 1.0f) * (dot(float3(_1291, _1292, _1293), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _1727 = _294 + 0.1f;
    _1732 = _293 - _viewPos.x;
    _1734 = _295 - _viewPos.z;
    _1738 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _1741 = abs(_1732);
    _1743 = abs(_1734);
    if ((((_1741 - _1738) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_1727 - _viewPos.y)) < 0.0f)) && ((_1743 - _1738) < 0.0f)) {
      _1757 = _waterDepthFieldSize.w * _1734;
      _1758 = (_waterDepthFieldSize.z * _1732) + 0.5f;
      _1759 = _1757 + 0.5f;
      if (!((_1759 >= 1.0f) || ((_1759 <= 0.0f) || ((_1758 <= 0.0f) || (_1758 >= 1.0f))))) {
        _1768 = 0.5f - _1757;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _1771 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1758, _1768), 0.0f);
        _1783 = _waterDepthMinMax.y - _waterDepthMinMax.x;
        _1785 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
        if ((_1741 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_1743 < (_waterDepthDetailFieldSize.z * 0.5f))) {
          _1800 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _1732) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _1734))), 0.0f)).x);
        } else {
          _1800 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1758, _1768), 0.0f)).x);
        }
        _1806 = select((_1800 < 1.0f), (_1785 - (_1800 * _1783)), -10000.0f);
        _1808 = select((_1771.x < 1.0f), (_1785 - (_1783 * _1771.x)), -10000.0f);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _1811 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_1758, _1768), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _1814 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_1758, _1768), 0.0f);
        _1821 = select((_1811.x < 1.0f), (_1785 - (_1811.x * _1783)), -10000.0f);
        _1823 = select((_1814.x < 1.0f), (_1785 - (_1814.x * _1783)), -10000.0f);
        if (((_1727 >= _1808) && (_1727 < _1806)) && ((_1727 > _1821) || (_1727 < _1823))) {
          _1836 = select((_1823 < _1808), 0.0f, 1.0f) * select((_1806 < _1821), 0.0f, 1.0f);
          _1849 = (_1836 * ((_1823 - _1806) + ((_1806 - _1823) * select((_1727 < _1821), 0.0f, 1.0f)))) + _1806;
          _1854 = (((select((_1806 < _1823), 0.0f, 1.0f) * select((_1821 < _1806), 0.0f, 1.0f)) * (1.0f - _1836)) * (_1823 - _1849)) + _1849;
          _1861 = true;
          _1862 = select((abs(_1854 - _1806) < 0.0001f), 0.5f, 16.0f);
          _1863 = (_1727 - _1854);
        } else {
          _1861 = false;
          _1862 = 16.0f;
          _1863 = 0.0f;
        }
      } else {
        _1861 = false;
        _1862 = 16.0f;
        _1863 = 0.0f;
      }
    } else {
      _1861 = false;
      _1862 = 16.0f;
      _1863 = 0.0f;
    }
    _1864 = abs(_1863);
    if (_1861) {
      _1869 = saturate(_1864 * 2.0f);  // [sem: expr_sat]
    } else {
      _1869 = 0.0f;  // [sem: expr_sat]
    }
    _1877 = (_1869 * _368) * exp2(log2(1.0f - saturate(_1864 * 0.02f)) * _1862);
    _1884 = saturate((max((_nearFarProj.x / _256), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _1889 = 1.0f - ((_1884 * _1884) * (3.0f - (_1884 * 2.0f)));
    _1895 = _1711 * ((_366 * _366) * 10.0f);
    _1912 = ((_1291 * _550) + _38.x) + (((((_1895 * ((_1652 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1534 < (uint)65000), _1534, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1522, (_1521 + _1497)), float2(_1505, _1506), float2(_1507, _1508), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1598 < (uint)65000), _1598, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1586, (_1585 + _1504)), float2(_1509, _1510), float2(_1511, _1512), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1368 < (uint)65000), _1368, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1356, (_1355 + _1333)), float2(_1339, _1340), float2(_1341, _1342), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1432 < (uint)65000), _1432, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1420, (_1419 + _1337)), float2(_1343, _1344), float2(_1345, _1346), int2(0, 0)))).x)))) * select(((_1670 * 0.003921569f) < 0.04045f), (_1670 * 0.000303527f), exp2(log2((_1670 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1726) * _1877) * _1889);
    _1914 = ((_1292 * _551) + _38.y) + (((((_1895 * ((_1652 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1551 < (uint)65000), _1551, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1522, _1524), float2(_1505, _1506), float2(_1507, _1508), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1615 < (uint)65000), _1615, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1586, _1588), float2(_1509, _1510), float2(_1511, _1512), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1385 < (uint)65000), _1385, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1356, _1358), float2(_1339, _1340), float2(_1341, _1342), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1449 < (uint)65000), _1449, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1420, _1422), float2(_1343, _1344), float2(_1345, _1346), int2(0, 0)))).x)))) * select(((_1673 * 0.003921569f) < 0.04045f), (_1673 * 0.000303527f), exp2(log2((_1673 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1726) * _1877) * _1889);
    _1916 = ((_1293 * _552) + _38.z) + (((((_1895 * ((_1652 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1568 < (uint)65000), _1568, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1496 - _1521), _1524), float2(_1505, _1506), float2(_1507, _1508), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1632 < (uint)65000), _1632, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1503 - _1585), _1588), float2(_1509, _1510), float2(_1511, _1512), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1402 < (uint)65000), _1402, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1334 - _1355), _1358), float2(_1339, _1340), float2(_1341, _1342), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1466 < (uint)65000), _1466, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1338 - _1419), _1422), float2(_1343, _1344), float2(_1345, _1346), int2(0, 0)))).x)))) * select(((_1675 * 0.003921569f) < 0.04045f), (_1675 * 0.000303527f), exp2(log2((_1675 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1726) * _1877) * _1889);
    if (_535) {
      _1920 = 1.0f - saturate(_536 * -25.0f);
      if (_1920 > 0.0f) {
        _1927 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1931 = dot(float3(_1927.x, _1927.y, _1927.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1932 = WaveReadLaneFirst(_materialIndex);
        _1940 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1932 < (uint)170000), _1932, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1941 = max(_1940, 0.0f);
        _1948 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1952 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_1948 + TEXCOORD.y)));
        _1956 = dot(float3(_1952.x, _1952.y, _1952.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1957 = WaveReadLaneFirst(_materialIndex);
        _1965 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1957 < (uint)170000), _1957, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1966 = max(_1965, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1976 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _1948)));
        _1980 = dot(float3(_1976.x, _1976.y, _1976.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1981 = WaveReadLaneFirst(_materialIndex);
        _1989 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1981 < (uint)170000), _1981, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1990 = max(_1989, 0.0f);
        _1997 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2001 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_1997 + TEXCOORD.y)));
        _2005 = dot(float3(_2001.x, _2001.y, _2001.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2006 = WaveReadLaneFirst(_materialIndex);
        _2014 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2006 < (uint)170000), _2006, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2015 = max(_2014, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2025 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _1997)));
        _2029 = dot(float3(_2025.x, _2025.y, _2025.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2030 = WaveReadLaneFirst(_materialIndex);
        _2038 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2030 < (uint)170000), _2030, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2039 = max(_2038, 0.0f);
        _2051 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2055 = dot(float3(_2051.x, _2051.y, _2051.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2056 = WaveReadLaneFirst(_materialIndex);
        _2064 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2056 < (uint)170000), _2056, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2065 = max(_2064, 0.0f);
        _2072 = _srcTargetSizeAndInv.z * 0.8307693f;
        _2073 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2078 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2072 + TEXCOORD.x), (_2073 + TEXCOORD.y)));
        _2082 = dot(float3(_2078.x, _2078.y, _2078.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2083 = WaveReadLaneFirst(_materialIndex);
        _2091 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2083 < (uint)170000), _2083, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2092 = max(_2091, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2103 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2072), (TEXCOORD.y - _2073)));
        _2107 = dot(float3(_2103.x, _2103.y, _2103.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2108 = WaveReadLaneFirst(_materialIndex);
        _2116 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2108 < (uint)170000), _2108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2117 = max(_2116, 0.0f);
        _2124 = _srcTargetSizeAndInv.z * 1.9384615f;
        _2125 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2130 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2124 + TEXCOORD.x), (_2125 + TEXCOORD.y)));
        _2134 = dot(float3(_2130.x, _2130.y, _2130.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2135 = WaveReadLaneFirst(_materialIndex);
        _2143 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2135 < (uint)170000), _2135, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2144 = max(_2143, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2155 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2124), (TEXCOORD.y - _2125)));
        _2159 = dot(float3(_2155.x, _2155.y, _2155.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2160 = WaveReadLaneFirst(_materialIndex);
        _2168 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2160 < (uint)170000), _2160, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2169 = max(_2168, 0.0f);
        _2176 = _2029 + _2005;
        _2184 = _1980 + _1956;
        _2192 = _2055 + _1931;
        _2237 = sin(_1920 * 3.1415927f);
        _2247 = saturate(exp2(log2(_2237 * ((_1920 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _2249 = 0.35f - (saturate(pow(_2237, 5.0f)) * 0.14999999f);
        _2266 = (((((_2249 * _550) * (((((((((_2184 + (_1966 * (_1952.x - _1956))) + (_1990 * (_1976.x - _1980))) + _2082) + (_2092 * (_2078.x - _2082))) + _2107) + (_2117 * (_2103.x - _2107))) * 0.31621623f) + (((_2192 + (_1941 * (_1927.x - _1931))) + (_2065 * (_2051.x - _2055))) * 0.22702703f)) + (((((((_2176 + (_2015 * (_2001.x - _2005))) + (_2039 * (_2025.x - _2029))) + _2134) + (_2144 * (_2130.x - _2134))) + _2159) + (_2169 * (_2155.x - _2159))) * 0.07027027f))) - _1912) * _2247) + _1912);
        _2267 = (((((_2249 * _551) * (((((((((_2184 + (_1966 * (_1952.y - _1956))) + (_1990 * (_1976.y - _1980))) + _2082) + (_2092 * (_2078.y - _2082))) + _2107) + (_2117 * (_2103.y - _2107))) * 0.31621623f) + (((_2192 + (_1941 * (_1927.y - _1931))) + (_2065 * (_2051.y - _2055))) * 0.22702703f)) + (((((((_2176 + (_2015 * (_2001.y - _2005))) + (_2039 * (_2025.y - _2029))) + _2134) + (_2144 * (_2130.y - _2134))) + _2159) + (_2169 * (_2155.y - _2159))) * 0.07027027f))) - _1914) * _2247) + _1914);
        _2268 = (((((_2249 * _552) * (((((((((_2184 + (_1966 * (_1952.z - _1956))) + (_1990 * (_1976.z - _1980))) + _2082) + (_2092 * (_2078.z - _2082))) + _2107) + (_2117 * (_2103.z - _2107))) * 0.31621623f) + (((_2192 + (_1941 * (_1927.z - _1931))) + (_2065 * (_2051.z - _2055))) * 0.22702703f)) + (((((((_2176 + (_2015 * (_2001.z - _2005))) + (_2039 * (_2025.z - _2029))) + _2134) + (_2144 * (_2130.z - _2134))) + _2159) + (_2169 * (_2155.z - _2159))) * 0.07027027f))) - _1916) * _2247) + _1916);
      } else {
        _2266 = _1912;
        _2267 = _1914;
        _2268 = _1916;
      }
    } else {
      _2266 = _1912;
      _2267 = _1914;
      _2268 = _1916;
    }
  }
  _2269 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _2282 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2269, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2282 = 1.0f;
  }
  _2285 = (_localToneMappingParams.w > 0.0f);
  if (_2285) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_2266, _2267, _2268));
    _2545 = _rndx_tonemapped_color.x;
    _2546 = _rndx_tonemapped_color.y;
    _2547 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _2553 = 1.0f - abs(_etcParams.w);
      _2557 = saturate(_etcParams.w);  // [sem: expr_sat]
      _2558 = (_2553 * _2545) + _2557;
      _2559 = (_2553 * _2546) + _2557;
      _2560 = (_2553 * _2547) + _2557;
      if (_colorGradingParams.w > 0.0f) {
        _2565 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _2582 = (((max(0.0f, (1.0f - _2558)) - _2558) * _2565) + _2558);
        _2583 = (((max(0.0f, (1.0f - _2559)) - _2559) * _2565) + _2559);
        _2584 = (((max(0.0f, (1.0f - _2560)) - _2560) * _2565) + _2560);
      } else {
        _2582 = _2558;
        _2583 = _2559;
        _2584 = _2560;
      }
      _2590 = _userImageAdjust.y + 1.0f;
      _2594 = _userImageAdjust.x + 0.5f;
      _2595 = ((_2582 + -0.5f) * _2590) + _2594;
      _2596 = ((_2583 + -0.5f) * _2590) + _2594;
      _2597 = ((_2584 + -0.5f) * _2590) + _2594;
      _2627 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2638 = exp2(log2(saturate(mad(_colorBlind0.z, _2597, mad(_colorBlind0.y, _2596, (_colorBlind0.x * _2595))))) * _2627);
      _2639 = exp2(log2(saturate(mad(_colorBlind1.z, _2597, mad(_colorBlind1.y, _2596, (_colorBlind1.x * _2595))))) * _2627);
      _2640 = exp2(log2(saturate(mad(_colorBlind2.z, _2597, mad(_colorBlind2.y, _2596, (_colorBlind2.x * _2595))))) * _2627);
    } else {
      _2638 = _2545;
      _2639 = _2546;
      _2640 = _2547;
    }
  } else {
    _2638 = _2266;
    _2639 = _2267;
    _2640 = _2268;
  }
  if (_etcParams.y > 1.0f) {
    _2649 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2650 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2654 = saturate(1.0f - (dot(float2(_2649, _2650), float2(_2649, _2650)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2659 = (_2654 * _2638);
    _2660 = (_2654 * _2639);
    _2661 = (_2654 * _2640);
  } else {
    _2659 = _2638;
    _2660 = _2639;
    _2661 = _2640;
  }
  if (_2285 && (_etcParams.z > 0.0f)) {
    _2691 = select((_2659 <= 0.0031308f), (_2659 * 12.92f), (((pow(_2659, 0.41666666f)) * 1.055f) + -0.055f));
    _2692 = select((_2660 <= 0.0031308f), (_2660 * 12.92f), (((pow(_2660, 0.41666666f)) * 1.055f) + -0.055f));
    _2693 = select((_2661 <= 0.0031308f), (_2661 * 12.92f), (((pow(_2661, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2691 = _2659;
    _2692 = _2660;
    _2693 = _2661;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _2698 = (float)((uint)((uint)(_2269)));
    if (!(_2698 < _viewDir.w)) {
      if (!(_2698 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _2707 = _2691;
        _2708 = _2692;
        _2709 = _2693;
      } else {
        _2707 = 0.0f;
        _2708 = 0.0f;
        _2709 = 0.0f;
      }
    } else {
      _2707 = 0.0f;
      _2708 = 0.0f;
      _2709 = 0.0f;
    }
  } else {
    _2707 = _2691;
    _2708 = _2692;
    _2709 = _2693;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 1.13.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when _etcParams.z == 0 and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2707, _2708, _2709), _sunDirection.y, _moonDirection.y);
    _2707 = _rndx_final_color.x;
    _2708 = _rndx_final_color.y;
    _2709 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2707;
  SV_Target.y = _2708;
  SV_Target.z = _2709;
  SV_Target.w = _2282;
  return SV_Target;
}
