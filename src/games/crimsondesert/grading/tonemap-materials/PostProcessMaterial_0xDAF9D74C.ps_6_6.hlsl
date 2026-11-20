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


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t96, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t39, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t52, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t97, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t60, space36);

Texture2D<float> __3__36__0__0__g_waterReadbackHeight : register(t104, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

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
  float4 _airPocketDepthFieldSize : packoffset(c042.x);
  float4 _airPocketDepthMinMax : packoffset(c043.x);
  column_major float4x4 _airPocketDepthViewProjRelative : packoffset(c044.x);
  column_major float4x4 _airPocketDepthViewProjRelativeInv : packoffset(c048.x);
  float4 _airPocketDepthFrustumPlanes[6] : packoffset(c052.x);
  float4 _ripplePivot : packoffset(c058.x);
  float4 _rippleFieldSize : packoffset(c059.x);
  float4 _rippleFieldTextureSize : packoffset(c060.x);
  float4 _shallowWaterPivot : packoffset(c061.x);
  float4 _shallowWaterFieldSize : packoffset(c062.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c063.x);
  uint _isAirPocketRendered : packoffset(c064.x);
  float3 _waterPadding : packoffset(c064.y);
};

cbuffer __3__35__0__0__SeaConstantBuffer : register(b0, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeAmplitude1 : packoffset(c001.x);
  float _cascadeAmplitude2 : packoffset(c001.y);
  float _cascadeAmplitude3 : packoffset(c001.z);
  float _cascadeAmplitude4 : packoffset(c001.w);
  float _choppyScale : packoffset(c002.x);
  float _seaExtinctionCoefficient : packoffset(c002.y);
  float _underWaterMossRate : packoffset(c002.z);
  float _underWaterMossScale : packoffset(c002.w);
  uint _scatteringAlbedo : packoffset(c003.x);
  float _waterRatio : packoffset(c003.y);
  float _mossHeightDepth : packoffset(c003.z);
  float _mossFadeRange : packoffset(c003.w);
  float _dirDependency : packoffset(c004.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c004.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c004.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c004.w);
  float4 _underWaterTintParams0 : packoffset(c005.x);
  float4 _underWaterTintParams1 : packoffset(c006.x);
  float2 _seaWaveDetailScroll0 : packoffset(c007.x);
  float2 _seaWaveDetailScroll1 : packoffset(c007.z);
  uint _underWaterTintColor : packoffset(c008.x);
  uint3 _seaShaderConstantReserved : packoffset(c008.y);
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _431;
  float _474;
  float _475;
  bool _509;
  float _510;
  float _520;
  float _551;
  float _552;
  float _553;
  float _646;
  float _658;
  float _659;
  float _660;
  float _1523;
  float _1524;
  float _1525;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  int _1577;
  float _1628;
  float _1629;
  float _1630;
  float _1631;
  float _1645;
  float _1850;
  float _1851;
  float _1852;
  float _1945;
  float _1946;
  float _1947;
  float _2001;
  float _2002;
  float _2003;
  float _2022;
  float _2023;
  float _2024;
  float _2054;
  float _2055;
  float _2056;
  float _2070;
  float _2071;
  float _2072;
  int _53;
  float _70;
  float _72;
  float _73;
  float _109;
  float _111;
  float _117;
  float _118;
  float _119;
  float _147;
  int _161;
  float _169;
  float4 _180;
  int _184;
  float _192;
  float _193;
  float _195;
  float _196;
  float _201;
  float _211;
  float _214;
  float _216;
  float _244;
  float4 _258;
  float _265;
  float4 _267;
  float4 _272;
  float _276;
  float4 _278;
  float4 _283;
  float _292;
  float _298;
  float _304;
  float _315;
  float _317;
  float _318;
  float _354;
  float _356;
  float _358;
  float _363;
  float _365;
  float _369;
  float _372;
  float _374;
  float _388;
  float _389;
  float _390;
  float _399;
  float _401;
  float _413;
  float _415;
  float _437;
  float _439;
  float _449;
  float _450;
  float _453;
  float _456;
  float _462;
  float _465;
  float _488;
  float _501;
  float _514;
  float _526;
  bool _539;
  float _555;
  float _557;
  float _561;
  float _565;
  float4 _568;
  float _583;
  float _585;
  float _586;
  float _622;
  float _630;
  float _631;
  float _632;
  float _634;
  float _641;
  float _661;
  float _662;
  float _663;
  float _691;
  float _696;
  float _697;
  bool _698;
  float _703;
  float _704;
  float _706;
  float _707;
  float _708;
  int _712;
  float _720;
  float _721;
  int _726;
  float _734;
  float4 _737;
  float _744;
  int _748;
  float _756;
  float _757;
  int _762;
  float _770;
  float _773;
  float4 _776;
  float _784;
  int _792;
  float _800;
  float _801;
  int _806;
  float _814;
  float _817;
  float4 _820;
  float _828;
  int _836;
  float _844;
  float _845;
  int _850;
  float _858;
  float _861;
  float4 _864;
  float _872;
  int _880;
  float _888;
  float _889;
  int _894;
  float _902;
  float _905;
  float4 _908;
  float _916;
  int _924;
  float _932;
  float _933;
  int _938;
  float _946;
  float _949;
  float4 _952;
  float _960;
  int _968;
  float _976;
  float _977;
  int _982;
  float _990;
  float _993;
  float4 _996;
  float _1004;
  int _1012;
  float _1020;
  float _1021;
  int _1026;
  float _1034;
  float _1037;
  float4 _1040;
  float _1048;
  int _1056;
  float _1064;
  float _1065;
  int _1070;
  float _1078;
  float _1081;
  float4 _1084;
  float _1092;
  int _1100;
  float _1108;
  float _1109;
  int _1114;
  float _1122;
  float _1125;
  float4 _1128;
  float _1136;
  int _1144;
  float _1152;
  float _1153;
  int _1158;
  float _1166;
  float _1169;
  float4 _1172;
  float _1180;
  int _1188;
  float _1196;
  float _1197;
  int _1202;
  float _1210;
  float _1213;
  float4 _1216;
  float _1224;
  int _1232;
  float _1240;
  float _1241;
  int _1246;
  float _1254;
  float _1257;
  float4 _1260;
  float _1268;
  int _1276;
  float _1284;
  float _1285;
  int _1290;
  float _1298;
  float _1301;
  float4 _1304;
  float _1312;
  int _1320;
  float _1328;
  float _1329;
  int _1334;
  float _1342;
  float _1345;
  float4 _1348;
  float _1356;
  int _1364;
  float _1372;
  int _1377;
  float _1385;
  float _1388;
  float4 _1391;
  float _1399;
  float _1407;
  float _1408;
  float _1409;
  float _1410;
  float _1414;
  float _1418;
  int _1434;
  float _1442;
  float _1447;
  float4 _1458;
  float _1465;
  float4 _1467;
  float4 _1472;
  float _1476;
  float4 _1478;
  float4 _1483;
  float _1526;
  float _1527;
  float _1528;
  float _1556;
  float _1561;
  float _1562;
  bool _1563;
  float _1568;
  float _1569;
  float _1578;
  int _1579;
  float _1587;
  float _1590;
  int _1595;
  float _1603;
  float _1606;
  float4 _1609;
  float _1616;
  float _1617;
  float _1618;
  float _1619;
  int _1620;
  float _1623;
  uint _1632;
  bool _1648;
  float _1654;
  float _1703;
  float _1704;
  float _1705;
  float _1707;
  float _1714;
  float _1715;
  float _1716;
  float _1735;
  float _1736;
  float _1737;
  float _1738;
  float _1739;
  float _1740;
  float _1741;
  float _1742;
  float _1743;
  float _1789;
  float _1790;
  float _1791;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float _1812;
  float _1813;
  float _1814;
  float _1815;
  float _1821;
  float _1824;
  float _1831;
  float _1832;
  float _1833;
  float _1862;
  float _1887;
  float _1888;
  float _1889;
  float _1908;
  float _1909;
  float _1910;
  float _1916;
  float _1920;
  float _1921;
  float _1922;
  float _1923;
  float _1928;
  float _1953;
  float _1957;
  float _1958;
  float _1959;
  float _1960;
  float _1990;
  float _2012;
  float _2013;
  float _2017;
  float _2061;
  int __loop_jump_target = -1;
  if (_passIndex == 0) {
    _53 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
    if ((_53 != 107) && (!(((uint)((int)(_53) + (int)(-27)) < (uint)2) || ((_53 == 26) || ((uint)((int)(_53) + (int)(-105)) < (uint)2))))) {
      _70 = (TEXCOORD.x * 2.0f) + -1.0f;
      _72 = 1.0f - (TEXCOORD.y * 2.0f);
      _73 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _109 = mad((_invViewProj[3].z), _73, mad((_invViewProj[3].y), _72, ((_invViewProj[3].x) * _70))) + (_invViewProj[3].w);
      _111 = (mad((_invViewProj[1].z), _73, mad((_invViewProj[1].y), _72, ((_invViewProj[1].x) * _70))) + (_invViewProj[1].w)) / _109;
      _117 = ((mad((_invViewProj[0].z), _73, mad((_invViewProj[0].y), _72, ((_invViewProj[0].x) * _70))) + (_invViewProj[0].w)) / _109) - _viewPos.x;
      _118 = _111 - _viewPos.y;
      _119 = ((mad((_invViewProj[2].z), _73, mad((_invViewProj[2].y), _72, ((_invViewProj[2].x) * _70))) + (_invViewProj[2].w)) / _109) - _viewPos.z;
      _147 = mad((_waterReadbackViewProjRelative[3].z), _119, mad((_waterReadbackViewProjRelative[3].y), _118, ((_waterReadbackViewProjRelative[3].x) * _117))) + (_waterReadbackViewProjRelative[3].w);
      if (abs(_111 - ((__3__36__0__0__g_waterReadbackHeight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((mad((_waterReadbackViewProjRelative[0].z), _119, mad((_waterReadbackViewProjRelative[0].y), _118, ((_waterReadbackViewProjRelative[0].x) * _117))) + (_waterReadbackViewProjRelative[0].w)) / _147) * 0.5f) + 0.5f), (0.5f - (((mad((_waterReadbackViewProjRelative[1].z), _119, mad((_waterReadbackViewProjRelative[1].y), _118, ((_waterReadbackViewProjRelative[1].x) * _117))) + (_waterReadbackViewProjRelative[1].w)) / _147) * 0.5f))), 0.0f)).x)) < 2.0f) {
        _161 = WaveReadLaneFirst(_materialIndex);
        _169 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_161 < (uint)170000), _161, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._surfaceEdgeWidth);
        _180 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _184 = WaveReadLaneFirst(_materialIndex);
        _192 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_184 < (uint)170000), _184, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._lightThreshHold);
        _193 = dot(float3(_180.x, _180.y, _180.z), float3(0.2126f, 0.7152f, 0.0722f));
        _195 = (_192 * 0.75f) + 1e-05f;
        _196 = _193 - _192;
        _201 = saturate((_196 + _195) / ((_192 * 1.5f) + 2e-05f));  // [sem: expr_sat]
        _211 = (float)((uint)((uint)(((uint)((uint)(_scatteringAlbedo)) >> 16) & 255)));
        _214 = (float)((uint)((uint)(((uint)((uint)(_scatteringAlbedo)) >> 8) & 255)));
        _216 = (float)((uint)((uint)(_scatteringAlbedo & 255)));
        _244 = (max(_196, ((_201 * _201) * _195)) / max(_193, 1e-05f)) * saturate(min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) / max(_169, 0.001f));
        _1628 = ((_244 * _180.x) * select(((_211 * 0.003921569f) < 0.04045f), (_211 * 0.000303527f), exp2(log2((_211 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1629 = ((_244 * _180.y) * select(((_214 * 0.003921569f) < 0.04045f), (_214 * 0.000303527f), exp2(log2((_214 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1630 = ((_244 * _180.z) * select(((_216 * 0.003921569f) < 0.04045f), (_216 * 0.000303527f), exp2(log2((_216 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1631 = 1.0f;  // [sem: expr_sat]
      } else {
        _1628 = 0.0f;
        _1629 = 0.0f;
        _1630 = 0.0f;
        _1631 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1628 = 0.0f;
      _1629 = 0.0f;
      _1630 = 0.0f;
      _1631 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    if (_passIndex == 1) {
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _258 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
      _265 = _srcTargetSizeAndInv.z * 1.3846154f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _267 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_265 + TEXCOORD.x), TEXCOORD.y));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _272 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _265), TEXCOORD.y));
      _276 = _srcTargetSizeAndInv.z * 3.2307692f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _278 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_276 + TEXCOORD.x), TEXCOORD.y));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _283 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _276), TEXCOORD.y));
      _292 = (((_272.x + _267.x) * 0.31621623f) + (_258.x * 0.22702703f)) + ((_283.x + _278.x) * 0.07027027f);
      _298 = (((_272.y + _267.y) * 0.31621623f) + (_258.y * 0.22702703f)) + ((_283.y + _278.y) * 0.07027027f);
      _304 = (((_272.z + _267.z) * 0.31621623f) + (_258.z * 0.22702703f)) + ((_283.z + _278.z) * 0.07027027f);
      if ((TEXCOORD.x == saturate(TEXCOORD.x)) && (TEXCOORD.y == saturate(TEXCOORD.y))) {
        _315 = (TEXCOORD.x * 2.0f) + -1.0f;
        _317 = 1.0f - (TEXCOORD.y * 2.0f);
        _318 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _354 = mad((_invViewProj[3].z), _318, mad((_invViewProj[3].y), _317, ((_invViewProj[3].x) * _315))) + (_invViewProj[3].w);
        _356 = (mad((_invViewProj[1].z), _318, mad((_invViewProj[1].y), _317, ((_invViewProj[1].x) * _315))) + (_invViewProj[1].w)) / _354;
        _358 = _356 + 0.1f;
        _363 = ((mad((_invViewProj[0].z), _318, mad((_invViewProj[0].y), _317, ((_invViewProj[0].x) * _315))) + (_invViewProj[0].w)) / _354) - _viewPos.x;
        _365 = ((mad((_invViewProj[2].z), _318, mad((_invViewProj[2].y), _317, ((_invViewProj[2].x) * _315))) + (_invViewProj[2].w)) / _354) - _viewPos.z;
        _369 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
        _372 = abs(_363);
        _374 = abs(_365);
        if ((((_372 - _369) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_358 - _viewPos.y)) < 0.0f)) && ((_374 - _369) < 0.0f)) {
          _388 = _waterDepthFieldSize.w * _365;
          _389 = (_waterDepthFieldSize.z * _363) + 0.5f;
          _390 = _388 + 0.5f;
          if (!((_390 >= 1.0f) || ((_390 <= 0.0f) || ((_389 <= 0.0f) || (_389 >= 1.0f))))) {
            _399 = 0.5f - _388;
            // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
            _401 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_389, _399), 0.0f);
            _413 = _waterDepthMinMax.y - _waterDepthMinMax.x;
            _415 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
            if ((_372 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_374 < (_waterDepthDetailFieldSize.y * 0.5f))) {
              _431 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _363) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _365))), 0.0f)).x);
            } else {
              _431 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_389, _399), 0.0f)).x);
            }
            _437 = select((_431 < 1.0f), (_415 - (_431 * _413)), -10000.0f);
            _439 = select((_401.x < 1.0f), (_415 - (_413 * _401.x)), -10000.0f);
            if (!(_isAirPocketRendered == 0)) {
              _449 = (_airPocketDepthFieldSize.z * _363) + 0.5f;
              _450 = 0.5f - (_airPocketDepthFieldSize.w * _365);
              // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
              _453 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_449, _450), 0.0f);
              // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
              _456 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_449, _450), 0.0f);
              _462 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
              _465 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
              _474 = select((_453.x < 1.0f), (_465 - (_462 * _453.x)), -10000.0f);
              _475 = select((_456.x < 1.0f), (_465 - (_462 * _456.x)), -10000.0f);
            } else {
              _474 = -10000.0f;
              _475 = -10000.0f;
            }
            if (((_358 >= _439) && (_358 < _437)) && ((_358 > _474) || (_358 < _475))) {
              _488 = select((_475 < _439), 0.0f, 1.0f) * select((_437 < _474), 0.0f, 1.0f);
              _501 = (_488 * ((_475 - _437) + (select((_358 < _474), 0.0f, 1.0f) * (_437 - _475)))) + _437;
              _509 = true;
              _510 = ((_358 - _501) - (((select((_437 < _475), 0.0f, 1.0f) * select((_474 < _437), 0.0f, 1.0f)) * (1.0f - _488)) * (_475 - _501)));
            } else {
              _509 = false;
              _510 = 0.0f;
            }
          } else {
            _509 = false;
            _510 = 0.0f;
          }
        } else {
          _509 = false;
          _510 = 0.0f;
        }
        if (_509) {
          _514 = saturate(abs(_510) * 1.3333334f);  // [sem: expr_sat]
          _520 = ((_514 * _514) * (3.0f - (_514 * 2.0f)));
        } else {
          _520 = 0.0f;
        }
        _526 = saturate(abs(_356 - _seaBaseline) * 0.6666667f);  // [sem: expr_sat]
        _1628 = _292;
        _1629 = _298;
        _1630 = _304;
        _1631 = saturate(max(_520, (1.0f - ((_526 * _526) * (3.0f - (_526 * 2.0f))))));  // [sem: expr_sat]
      } else {
        _1628 = _292;
        _1629 = _298;
        _1630 = _304;
        _1631 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      if (_passIndex == 2) {
        _539 = (_sunDirection.y > 0.0f);
        if ((_539) || ((!(_539)) && (_sunDirection.y > _moonDirection.y))) {
          _551 = _sunDirection.x;
          _552 = _sunDirection.y;
          _553 = _sunDirection.z;
        } else {
          _551 = _moonDirection.x;
          _552 = _moonDirection.y;
          _553 = _moonDirection.z;
        }
        _555 = rsqrt(dot(float3(_551, _552, _553), float3(_551, _552, _553)));  // [sem: invLength]
        _557 = _555 * _552;
        _561 = saturate((_557 + -0.08f) * 3.7037039f);  // [sem: expr_sat]
        _565 = (_561 * _561) * (3.0f - (_561 * 2.0f));
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _568 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));
        if (!(_568.w <= 0.0f)) {
          if ((TEXCOORD.x == saturate(TEXCOORD.x)) && (TEXCOORD.y == saturate(TEXCOORD.y))) {
            _583 = (TEXCOORD.x * 2.0f) + -1.0f;
            _585 = 1.0f - (TEXCOORD.y * 2.0f);
            _586 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
            _622 = mad((_invViewProj[3].z), _586, mad((_invViewProj[3].y), _585, ((_invViewProj[3].x) * _583))) + (_invViewProj[3].w);
            _630 = ((mad((_invViewProj[0].z), _586, mad((_invViewProj[0].y), _585, ((_invViewProj[0].x) * _583))) + (_invViewProj[0].w)) / _622) - _viewPos.x;
            _631 = ((mad((_invViewProj[1].z), _586, mad((_invViewProj[1].y), _585, ((_invViewProj[1].x) * _583))) + (_invViewProj[1].w)) / _622) - _viewPos.y;
            _632 = ((mad((_invViewProj[2].z), _586, mad((_invViewProj[2].y), _585, ((_invViewProj[2].x) * _583))) + (_invViewProj[2].w)) / _622) - _viewPos.z;
            _634 = rsqrt(dot(float3(_630, _631, _632), float3(_630, _631, _632)));  // [sem: invLength]
            // [sem: expr_sat]
            _641 = saturate((dot(float3((_630 * _634), (_631 * _634), (_632 * _634)), float3((_555 * _551), _557, (_555 * _553))) * 0.5f) + 0.5f);
            _646 = (((_641 * _641) * 0.75f) + 0.5f);
          } else {
            _646 = 0.0f;
          }
          if ((_539) || ((!(_539)) && (_sunDirection.y > _moonDirection.y))) {
            _658 = _sunDirection.x;
            _659 = _sunDirection.y;
            _660 = _sunDirection.z;
          } else {
            _658 = _moonDirection.x;
            _659 = _moonDirection.y;
            _660 = _moonDirection.z;
          }
          _661 = _658 * 10000.0f;
          _662 = _659 * 10000.0f;
          _663 = _660 * 10000.0f;
          _691 = mad((_viewProjRelative[3].z), _663, mad((_viewProjRelative[3].y), _662, ((_viewProjRelative[3].x) * _661))) + (_viewProjRelative[3].w);
          _696 = (((mad((_viewProjRelative[0].z), _663, mad((_viewProjRelative[0].y), _662, ((_viewProjRelative[0].x) * _661))) + (_viewProjRelative[0].w)) / _691) * 0.5f) + 0.5f;
          _697 = 0.5f - (((mad((_viewProjRelative[1].z), _663, mad((_viewProjRelative[1].y), _662, ((_viewProjRelative[1].x) * _661))) + (_viewProjRelative[1].w)) / _691) * 0.5f);
          _698 = (_691 <= 0.0f);
          _703 = TEXCOORD.x - select(_698, (-0.0f - _696), _696);
          _704 = TEXCOORD.y - select(_698, (-0.0f - _697), _697);
          _706 = rsqrt(dot(float2(_703, _704), float2(_703, _704)));  // [sem: invLength]
          _707 = _703 * _706;
          _708 = _704 * _706;
          _712 = WaveReadLaneFirst(_materialIndex);
          _720 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_712 < (uint)170000), _712, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _721 = _720 * (pow(0.0f, 1.1f));
          _726 = WaveReadLaneFirst(_materialIndex);
          _734 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_726 < (uint)170000), _726, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _737 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_721 * _707)), (TEXCOORD.y - (_721 * _708))));
          _744 = ((_737.w - _568.w) * 0.35f) + _568.w;
          _748 = WaveReadLaneFirst(_materialIndex);
          _756 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_748 < (uint)170000), _748, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _757 = _756 * 0.05085101f;
          _762 = WaveReadLaneFirst(_materialIndex);
          _770 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_762 < (uint)170000), _762, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _773 = (pow(_770, 0.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _776 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_757 * _707)), (TEXCOORD.y - (_757 * _708))));
          _784 = (lerp(_568.w, _776.w, 0.35f)) * _773;  // [sem: blended]
          _792 = WaveReadLaneFirst(_materialIndex);
          _800 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_792 < (uint)170000), _792, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _801 = _800 * 0.10900152f;
          _806 = WaveReadLaneFirst(_materialIndex);
          _814 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_806 < (uint)170000), _806, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _817 = (pow(_814, 1.8f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _820 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_801 * _707)), (TEXCOORD.y - (_801 * _708))));
          _828 = (lerp(_568.w, _820.w, 0.35f)) * _817;  // [sem: blended]
          _836 = WaveReadLaneFirst(_materialIndex);
          _844 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_836 < (uint)170000), _836, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _845 = _844 * 0.170268f;
          _850 = WaveReadLaneFirst(_materialIndex);
          _858 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_850 < (uint)170000), _850, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _861 = (pow(_858, 2.6999998f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _864 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_845 * _707)), (TEXCOORD.y - (_845 * _708))));
          _872 = (lerp(_568.w, _864.w, 0.35f)) * _861;  // [sem: blended]
          _880 = WaveReadLaneFirst(_materialIndex);
          _888 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_880 < (uint)170000), _880, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _889 = _888 * 0.2336499f;
          _894 = WaveReadLaneFirst(_materialIndex);
          _902 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_894 < (uint)170000), _894, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _905 = (pow(_902, 3.6f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _908 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_889 * _707)), (TEXCOORD.y - (_889 * _708))));
          _916 = (lerp(_568.w, _908.w, 0.35f)) * _905;  // [sem: blended]
          _924 = WaveReadLaneFirst(_materialIndex);
          _932 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_924 < (uint)170000), _924, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _933 = _932 * 0.29865283f;
          _938 = WaveReadLaneFirst(_materialIndex);
          _946 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_938 < (uint)170000), _938, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _949 = (pow(_946, 4.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _952 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_933 * _707)), (TEXCOORD.y - (_933 * _708))));
          _960 = (lerp(_568.w, _952.w, 0.35f)) * _949;  // [sem: blended]
          _968 = WaveReadLaneFirst(_materialIndex);
          _976 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_968 < (uint)170000), _968, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _977 = _976 * 0.36497742f;
          _982 = WaveReadLaneFirst(_materialIndex);
          _990 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_982 < (uint)170000), _982, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _993 = (pow(_990, 5.3999996f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _996 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_977 * _707)), (TEXCOORD.y - (_977 * _708))));
          _1004 = (lerp(_568.w, _996.w, 0.35f)) * _993;  // [sem: blended]
          _1012 = WaveReadLaneFirst(_materialIndex);
          _1020 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1012 < (uint)170000), _1012, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1021 = _1020 * 0.43242165f;
          _1026 = WaveReadLaneFirst(_materialIndex);
          _1034 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1026 < (uint)170000), _1026, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1037 = (pow(_1034, 6.2999997f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1040 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1021 * _707)), (TEXCOORD.y - (_1021 * _708))));
          _1048 = (lerp(_568.w, _1040.w, 0.35f)) * _1037;  // [sem: blended]
          _1056 = WaveReadLaneFirst(_materialIndex);
          _1064 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1056 < (uint)170000), _1056, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1065 = _1064 * 0.50083953f;
          _1070 = WaveReadLaneFirst(_materialIndex);
          _1078 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1070 < (uint)170000), _1070, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1081 = (pow(_1078, 7.2f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1084 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1065 * _707)), (TEXCOORD.y - (_1065 * _708))));
          _1092 = (lerp(_568.w, _1084.w, 0.35f)) * _1081;  // [sem: blended]
          _1100 = WaveReadLaneFirst(_materialIndex);
          _1108 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1100 < (uint)170000), _1100, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1109 = _1108 * 0.57012016f;
          _1114 = WaveReadLaneFirst(_materialIndex);
          _1122 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1114 < (uint)170000), _1114, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1125 = (pow(_1122, 8.099999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1128 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1109 * _707)), (TEXCOORD.y - (_1109 * _708))));
          _1136 = (lerp(_568.w, _1128.w, 0.35f)) * _1125;  // [sem: blended]
          _1144 = WaveReadLaneFirst(_materialIndex);
          _1152 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1144 < (uint)170000), _1144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1153 = _1152 * 0.64017636f;
          _1158 = WaveReadLaneFirst(_materialIndex);
          _1166 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1158 < (uint)170000), _1158, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1169 = (pow(_1166, 9.0f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1172 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1153 * _707)), (TEXCOORD.y - (_1153 * _708))));
          _1180 = (lerp(_568.w, _1172.w, 0.35f)) * _1169;  // [sem: blended]
          _1188 = WaveReadLaneFirst(_materialIndex);
          _1196 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1188 < (uint)170000), _1188, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1197 = _1196 * 0.71093774f;
          _1202 = WaveReadLaneFirst(_materialIndex);
          _1210 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1202 < (uint)170000), _1202, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1213 = (pow(_1210, 9.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1216 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1197 * _707)), (TEXCOORD.y - (_1197 * _708))));
          _1224 = (lerp(_568.w, _1216.w, 0.35f)) * _1213;  // [sem: blended]
          _1232 = WaveReadLaneFirst(_materialIndex);
          _1240 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1232 < (uint)170000), _1232, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1241 = _1240 * 0.7823462f;
          _1246 = WaveReadLaneFirst(_materialIndex);
          _1254 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1246 < (uint)170000), _1246, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1257 = (pow(_1254, 10.799999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1260 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1241 * _707)), (TEXCOORD.y - (_1241 * _708))));
          _1268 = (lerp(_568.w, _1260.w, 0.35f)) * _1257;  // [sem: blended]
          _1276 = WaveReadLaneFirst(_materialIndex);
          _1284 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1276 < (uint)170000), _1276, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1285 = _1284 * 0.8543529f;
          _1290 = WaveReadLaneFirst(_materialIndex);
          _1298 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1290 < (uint)170000), _1290, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1301 = (pow(_1298, 11.7f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1304 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1285 * _707)), (TEXCOORD.y - (_1285 * _708))));
          _1312 = (lerp(_568.w, _1304.w, 0.35f)) * _1301;  // [sem: blended]
          _1320 = WaveReadLaneFirst(_materialIndex);
          _1328 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1320 < (uint)170000), _1320, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1329 = _1328 * 0.9269162f;
          _1334 = WaveReadLaneFirst(_materialIndex);
          _1342 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1334 < (uint)170000), _1334, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1345 = (pow(_1342, 12.599999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1348 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1329 * _707)), (TEXCOORD.y - (_1329 * _708))));
          _1356 = (lerp(_568.w, _1348.w, 0.35f)) * _1345;  // [sem: blended]
          _1364 = WaveReadLaneFirst(_materialIndex);
          _1372 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1364 < (uint)170000), _1364, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength);
          _1377 = WaveReadLaneFirst(_materialIndex);
          _1385 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1377 < (uint)170000), _1377, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay);
          _1388 = (pow(_1385, 13.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1391 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1372 * _707)), (TEXCOORD.y - (_1372 * _708))));
          _1399 = (lerp(_568.w, _1391.w, 0.35f)) * _1388;  // [sem: blended]
          _1407 = max((((((((((((((((_773 + 1.0f) + _817) + _861) + _905) + _949) + _993) + _1037) + _1081) + _1125) + _1169) + _1213) + _1257) + _1301) + _1345) + _1388), 0.0001f);
          _1408 = ((((((((((((((((_784 * _776.x) + (_744 * _737.x)) + (_828 * _820.x)) + (_872 * _864.x)) + (_916 * _908.x)) + (_960 * _952.x)) + (_1004 * _996.x)) + (_1048 * _1040.x)) + (_1092 * _1084.x)) + (_1136 * _1128.x)) + (_1180 * _1172.x)) + (_1224 * _1216.x)) + (_1268 * _1260.x)) + (_1312 * _1304.x)) + (_1356 * _1348.x)) + (_1399 * _1391.x)) / _1407;
          _1409 = ((((((((((((((((_784 * _776.y) + (_744 * _737.y)) + (_828 * _820.y)) + (_872 * _864.y)) + (_916 * _908.y)) + (_960 * _952.y)) + (_1004 * _996.y)) + (_1048 * _1040.y)) + (_1092 * _1084.y)) + (_1136 * _1128.y)) + (_1180 * _1172.y)) + (_1224 * _1216.y)) + (_1268 * _1260.y)) + (_1312 * _1304.y)) + (_1356 * _1348.y)) + (_1399 * _1391.y)) / _1407;
          _1410 = ((((((((((((((((_784 * _776.z) + (_744 * _737.z)) + (_828 * _820.z)) + (_872 * _864.z)) + (_916 * _908.z)) + (_960 * _952.z)) + (_1004 * _996.z)) + (_1048 * _1040.z)) + (_1092 * _1084.z)) + (_1136 * _1128.z)) + (_1180 * _1172.z)) + (_1224 * _1216.z)) + (_1268 * _1260.z)) + (_1312 * _1304.z)) + (_1356 * _1348.z)) + (_1399 * _1391.z)) / _1407;
          _1414 = saturate((dot(float3(_1408, _1409, _1410), float3(0.2126f, 0.7152f, 0.0722f)) + -0.02f) * 10.000001f);  // [sem: expr_sat]
          _1418 = (_1414 * _1414) * (3.0f - (_1414 * 2.0f));
          _1434 = WaveReadLaneFirst(_materialIndex);
          _1442 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1434 < (uint)170000), _1434, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftIntensity);
          _1447 = ((((_565 * _565) * 1.25f) * _568.w) * _646) * _1442;
          _1628 = (_1447 * exp2(log2(max((_1418 * _1408), 0.0f)) * 1.05f));
          _1629 = (_1447 * exp2(log2(max((_1418 * _1409), 0.0f)) * 1.05f));
          _1630 = (_1447 * exp2(log2(max((_1418 * _1410), 0.0f)) * 1.05f));
          _1631 = 1.0f;  // [sem: expr_sat]
        } else {
          _1628 = 0.0f;
          _1629 = 0.0f;
          _1630 = 0.0f;
          _1631 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        if (_passIndex == 3) {
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1458 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
          _1465 = _srcTargetSizeAndInv.z * 1.0384616f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1467 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1465 + TEXCOORD.x), TEXCOORD.y));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1472 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1465), TEXCOORD.y));
          _1476 = _srcTargetSizeAndInv.z * 2.4230769f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1478 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1476 + TEXCOORD.x), TEXCOORD.y));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1483 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1476), TEXCOORD.y));
          _1628 = ((((_1472.x + _1467.x) * 0.31621623f) + (_1458.x * 0.22702703f)) + ((_1483.x + _1478.x) * 0.07027027f));
          _1629 = ((((_1472.y + _1467.y) * 0.31621623f) + (_1458.y * 0.22702703f)) + ((_1483.y + _1478.y) * 0.07027027f));
          _1630 = ((((_1472.z + _1467.z) * 0.31621623f) + (_1458.z * 0.22702703f)) + ((_1483.z + _1478.z) * 0.07027027f));
          _1631 = 1.0f;  // [sem: expr_sat]
        } else {
          if ((_passIndex & -2) == 4) {
            if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
              _1523 = _sunDirection.x;
              _1524 = _sunDirection.y;
              _1525 = _sunDirection.z;
            } else {
              _1523 = _moonDirection.x;
              _1524 = _moonDirection.y;
              _1525 = _moonDirection.z;
            }
            _1526 = _1523 * 10000.0f;
            _1527 = _1524 * 10000.0f;
            _1528 = _1525 * 10000.0f;
            _1556 = mad((_viewProjRelative[3].z), _1528, mad((_viewProjRelative[3].y), _1527, ((_viewProjRelative[3].x) * _1526))) + (_viewProjRelative[3].w);
            _1561 = (((mad((_viewProjRelative[0].z), _1528, mad((_viewProjRelative[0].y), _1527, ((_viewProjRelative[0].x) * _1526))) + (_viewProjRelative[0].w)) / _1556) * 0.5f) + 0.5f;
            _1562 = 0.5f - (((mad((_viewProjRelative[1].z), _1528, mad((_viewProjRelative[1].y), _1527, ((_viewProjRelative[1].x) * _1526))) + (_viewProjRelative[1].w)) / _1556) * 0.5f);
            _1563 = (_1556 <= 0.0f);
            _1568 = TEXCOORD.x - select(_1563, (-0.0f - _1561), _1561);
            _1569 = TEXCOORD.y - select(_1563, (-0.0f - _1562), _1562);
            _1573 = 0.0f;
            _1574 = 0.0f;
            _1575 = 0.0f;
            _1576 = 0.0f;
            _1577 = 0;
            while(true) {
              _1578 = (float)((int)(_1577));
              _1579 = WaveReadLaneFirst(_materialIndex);
              _1587 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1579 < (uint)170000), _1579, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurStrength);
              _1590 = _1587 * ((rsqrt(dot(float2(_1568, _1569), float2(_1568, _1569))) * 0.06666667f) * _1578);
              _1595 = WaveReadLaneFirst(_materialIndex);
              _1603 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1595 < (uint)170000), _1595, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurDecay);
              _1606 = (pow(_1603, _1578));
              // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
              _1609 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1590 * _1568)), (TEXCOORD.y - (_1590 * _1569))));
              _1616 = (_1609.x * _1606) + _1573;
              _1617 = (_1609.y * _1606) + _1574;
              _1618 = (_1609.z * _1606) + _1575;
              _1619 = _1606 + _1576;
              _1620 = (int)(_1577) + (int)(1);
              if (!(_1620 == 16)) {
                _1573 = _1616;
                _1574 = _1617;
                _1575 = _1618;
                _1576 = _1619;
                _1577 = _1620;
                continue;
              }
              break;
              break;
            }
            _1623 = max(_1619, 0.0001f);
            _1628 = (_1616 / _1623);
            _1629 = (_1617 / _1623);
            _1630 = (_1618 / _1623);
            _1631 = 1.0f;  // [sem: expr_sat]
          } else {
            _1628 = 0.0f;
            _1629 = 0.0f;
            _1630 = 0.0f;
            _1631 = 1.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _1632 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1645 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1632, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1645 = _1631;
  }
  _1648 = (_localToneMappingParams.w > 0.0f);
  if (_1648) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1628, _1629, _1630));
    _1908 = _rndx_tonemapped_color.x;
    _1909 = _rndx_tonemapped_color.y;
    _1910 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _1916 = 1.0f - abs(_etcParams.w);
      _1920 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1921 = (_1916 * _1908) + _1920;
      _1922 = (_1916 * _1909) + _1920;
      _1923 = (_1916 * _1910) + _1920;
      if (_colorGradingParams.w > 0.0f) {
        _1928 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1945 = (((max(0.0f, (1.0f - _1921)) - _1921) * _1928) + _1921);
        _1946 = (((max(0.0f, (1.0f - _1922)) - _1922) * _1928) + _1922);
        _1947 = (((max(0.0f, (1.0f - _1923)) - _1923) * _1928) + _1923);
      } else {
        _1945 = _1921;
        _1946 = _1922;
        _1947 = _1923;
      }
      _1953 = _userImageAdjust.y + 1.0f;
      _1957 = _userImageAdjust.x + 0.5f;
      _1958 = ((_1945 + -0.5f) * _1953) + _1957;
      _1959 = ((_1946 + -0.5f) * _1953) + _1957;
      _1960 = ((_1947 + -0.5f) * _1953) + _1957;
      _1990 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2001 = exp2(log2(saturate(mad(_colorBlind0.z, _1960, mad(_colorBlind0.y, _1959, (_colorBlind0.x * _1958))))) * _1990);
      _2002 = exp2(log2(saturate(mad(_colorBlind1.z, _1960, mad(_colorBlind1.y, _1959, (_colorBlind1.x * _1958))))) * _1990);
      _2003 = exp2(log2(saturate(mad(_colorBlind2.z, _1960, mad(_colorBlind2.y, _1959, (_colorBlind2.x * _1958))))) * _1990);
    } else {
      _2001 = _1908;
      _2002 = _1909;
      _2003 = _1910;
    }
  } else {
    _2001 = _1628;
    _2002 = _1629;
    _2003 = _1630;
  }
  if (_etcParams.y > 1.0f) {
    _2012 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2013 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2017 = saturate(1.0f - (dot(float2(_2012, _2013), float2(_2012, _2013)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2022 = (_2017 * _2001);
    _2023 = (_2017 * _2002);
    _2024 = (_2017 * _2003);
  } else {
    _2022 = _2001;
    _2023 = _2002;
    _2024 = _2003;
  }
  if (_1648 && (_etcParams.z > 0.0f)) {
    _2054 = select((_2022 <= 0.0031308f), (_2022 * 12.92f), (((pow(_2022, 0.41666666f)) * 1.055f) + -0.055f));
    _2055 = select((_2023 <= 0.0031308f), (_2023 * 12.92f), (((pow(_2023, 0.41666666f)) * 1.055f) + -0.055f));
    _2056 = select((_2024 <= 0.0031308f), (_2024 * 12.92f), (((pow(_2024, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2054 = _2022;
    _2055 = _2023;
    _2056 = _2024;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _2061 = (float)((uint)((uint)(_1632)));
    if (!(_2061 < _viewDir.w)) {
      if (!(_2061 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _2070 = _2054;
        _2071 = _2055;
        _2072 = _2056;
      } else {
        _2070 = 0.0f;
        _2071 = 0.0f;
        _2072 = 0.0f;
      }
    } else {
      _2070 = 0.0f;
      _2071 = 0.0f;
      _2072 = 0.0f;
    }
  } else {
    _2070 = _2054;
    _2071 = _2055;
    _2072 = _2056;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2070, _2071, _2072), _sunDirection.y, _moonDirection.y);
    _2070 = _rndx_final_color.x;
    _2071 = _rndx_final_color.y;
    _2072 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2070;
  SV_Target.y = _2071;
  SV_Target.z = _2072;
  SV_Target.w = _1645;
  return SV_Target;
}
