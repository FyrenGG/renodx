// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.08]
// Description: Imports the Fine Particle Fix helpers; this declaration changes no native output by itself.
#include "fine_particle_fix.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct EffectUberStandardStruct {
  uint _materialFlags;
  uint _materialFlags2;
  uint _textureBase;
  uint _textureEmissive;
  float _emissiveIntensityExponent;
  float _alphaTest;
  uint _alphaTestSpline;
  float _fresnelAlpha;
  uint _fresnelAlphaSpline;
  float _depthBiasAlpha;
  float _transmission;
  float _clampToBorder;
  uint _textureMask;
  float2 _textureMaskOffset;
  uint _textureMaskOffsetSpline;
  float2 _textureMaskScale;
  uint _textureDissolveMask;
  float2 _textureDissolveMaskScale;
  float _roughnessScale;
  float _metallicScale;
  uint _textureTemperature;
  uint _temperatureColor;
  uint _temperatureColorSpline;
  float _temperatureBrightness;
  uint _textureDistortion;
  float _sceneDistortionIntensity;
  uint _sceneDistortionIntensitySpline;
  float _selfDistortionIntensity;
  uint _textureOpticalFlow;
  float _opticalFlowStrength;
  uint _opticalFlowStrengthSpline;
  float _offsetDirScale;
  uint _offsetDirScaleSpline;
  float _rayMarchDistance;
  float _particleDensity;
  float _depthBiasReverseAlpha;
  float _depthOffset;
  uint _useDepthOffsetTexture;
  uint _depthOffsetTexture;
  float _depthOffsetCurvature;
  float _fadeRatioScale;
  uint _fadeRatioScaleSpline;
  float _targetColorLerpRatio;
  uint _targetBaseColor;
  uint _targetEmissiveColor;
};

struct GPUEmitterRenderVariables {
  uint _renderCBVIndex;
  uint _vertexBindlessSRVIndex;
  float _cameraDistanceAlpha;
  float _externalDistance;
  float _effectOpacity;
  uint _particleRenderCategory;
  float _ribbonFixedUVScale;
  uint _skeletonVolumeIndex;
  float4 _scatteringExtinctionScale_reserved;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture3D<float4> __3__36__0__0__g_texFroxelLight : register(t109, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t110, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t2, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t81, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t72, space36);

Texture2D<float2> __3__36__0__0__g_offscrenCustomDepth : register(t67, space36);

Texture2D<float4> __3__36__0__0__g_offscrenParticle : register(t74, space36);

Texture2D<float2> __3__36__0__0__g_offscrenCustomDepthQuarter : register(t93, space36);

StructuredBuffer<GPUEmitterRenderVariables> __3__37__0__0__gpuEmitterRenderVariablesBuffer : register(t17, space37);

RWTexture3D<uint> __3__38__0__1__g_texFroxelMediaGatherR : register(u15, space38);

RWTexture3D<uint> __3__38__0__1__g_texFroxelMediaGatherG : register(u16, space38);

RWTexture3D<uint> __3__38__0__1__g_texFroxelMediaGatherB : register(u17, space38);

RWTexture3D<uint> __3__38__0__1__g_texFroxelMediaGatherA : register(u18, space38);

RWByteAddressBuffer __3__39__0__1__gpuEffectRenderCounterUAV : register(u0, space39);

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

cbuffer __3__35__0__0__PresetSplineTextureConstBuffer : register(b24, space35) {
  uint _splinePresetTextureIndex : packoffset(c000.x);
  uint _splinePresetReserved1 : packoffset(c000.y);
  uint _splinePresetReserved2 : packoffset(c000.z);
  uint _splinePresetReserved3 : packoffset(c000.w);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b34, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WaterConstantBuffer : register(b53, space35) {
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

cbuffer __3__34__0__0__GPUParticleCommonConstantBuffer : register(b0, space34) {
  float3 _gpuParticleFroxelSize : packoffset(c000.x);
  int _gpuParticleRenderCommonFlags : packoffset(c000.w);
  float4 _invRenderTargetAndViewportSize : packoffset(c001.x);
  float _offScreenParticleViewportRatio : packoffset(c002.x);
  uint _offscreenParticleType : packoffset(c002.y);
  float _emissiveAdaptationRatio : packoffset(c002.z);
  float _globalParticleLightScale : packoffset(c002.w);
  float2 _screenResolutionScale : packoffset(c003.x);
  float _applyScatteringForce : packoffset(c003.z);
  float _minTransmission : packoffset(c003.w);
  uint _useOverdrawCounter : packoffset(c004.x);
  uint _globalShadingRatio : packoffset(c004.y);
  float _pixelRate : packoffset(c004.z);
  float _inverseFadeoutDistance : packoffset(c004.w);
  float _noiseScale : packoffset(c005.x);
  float _noiseScaleFire : packoffset(c005.y);
  float _noiseScaleSmoke : packoffset(c005.z);
  float _fadeoutDistance : packoffset(c005.w);
  float2 _globalNoiseOffset : packoffset(c006.x);
  float _noiseScaleSmokeEdge : packoffset(c006.z);
  float _emissiveScatteringExponent : packoffset(c006.w);
  float2 _reserved : packoffset(c007.x);
  uint _boneCollidableCount : packoffset(c007.z);
  uint _blueNoiseSRVIndex : packoffset(c007.w);
  column_major float4x4 _dummy192 : packoffset(c008.x);
  column_major float4x4 _dummy256 : packoffset(c012.x);
};

struct BindlessParameters_EffectUberStandard {
  EffectUberStandardStruct BindlessParameters_EffectUberStandard;
};

typedef BindlessParameters_EffectUberStandard BindlessParameters_EffectUberStandard_t;
ConstantBuffer<BindlessParameters_EffectUberStandard_t> BindlessParameters_EffectUberStandard[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticTrilinearWrap : register(s5, space4);

SamplerState __0__4__0__0__g_staticTrilinearClamp : register(s6, space4);

SamplerState __0__4__0__0__g_staticTrilinearBlackBorder : register(s7, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  float4 SV_Target : SV_Target;
  float4 SV_Target_1 : SV_Target1;
};

OutputSignature main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float4 TEXCOORD_1 : TEXCOORD1,
  linear float4 TEXCOORD_2 : TEXCOORD2,
  linear float4 TEXCOORD_3 : TEXCOORD3,
  linear float4 TEXCOORD_4 : TEXCOORD4,
  linear half4 TEXCOORD_5 : TEXCOORD5,
  linear float4 TEXCOORD_6 : TEXCOORD6,
  linear half4 TEXCOORD_9 : TEXCOORD9,
  linear half4 TEXCOORD_10 : TEXCOORD10,
  linear half4 TEXCOORD_11 : TEXCOORD11,
  linear half4 TEXCOORD_12 : TEXCOORD12,
  nointerpolation uint4 TEXCOORD_13 : TEXCOORD13,
  nointerpolation float4 TEXCOORD_14 : TEXCOORD14,
  nointerpolation float4 TEXCOORD_15 : TEXCOORD15,
  nointerpolation uint4 TEXCOORD_23 : TEXCOORD23,
  linear float4 TEXCOORD_25 : TEXCOORD25,
  nointerpolation uint SV_ShadingRate : SV_ShadingRate,
  nointerpolation bool SV_IsFrontFace : SV_IsFrontFace
) {
  float4 SV_Target;
  float4 SV_Target_1;
  bool _33;
  float _196;
  float _240;
  float _241;
  float _242;
  float _243;
  float _305;
  float _306;
  float _307;
  float _347;
  float _348;
  float _387;
  float _388;
  float _395;
  int _451;
  float _477;
  float _502;
  float _503;
  float _538;
  float _539;
  float _551;
  float _552;
  float _553;
  float _554;
  float _603;
  float _604;
  float _605;
  float _618;
  float _619;
  float _620;
  float _621;
  float _682;
  float _683;
  float _684;
  float _685;
  float _728;
  float _729;
  float _730;
  float _731;
  float _745;
  float _746;
  float _747;
  float _748;
  float _752;
  int _799;
  float _826;
  float _827;
  float _871;
  float _872;
  float _912;
  float _913;
  float _921;
  float _922;
  float _925;
  float _932;
  float _933;
  float _934;
  float _935;
  float _1072;
  float _1073;
  float _1101;
  float _1102;
  float _1128;
  float _1129;
  float _1137;
  float _1138;
  float _1142;
  float _1170;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1231;
  float _1232;
  float _1233;
  float _1234;
  float _1248;
  float _1249;
  float _1250;
  float _1251;
  int _1262;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1327;
  float _1328;
  float _1329;
  float _1356;
  float _1357;
  float _1358;
  float _1359;
  float _1376;
  float _1377;
  float _1378;
  float _1379;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1457;
  float _1458;
  float _1507;
  float _1508;
  float _1516;
  float _1517;
  float _1563;
  float _1564;
  float _1565;
  float _1634;
  float _1667;
  float _1672;
  float _1691;
  float _1825;
  float _1834;
  float _1835;
  float _1836;
  float _1837;
  float _1950;
  float _2000;
  float _2057;
  float _2062;
  float _2063;
  float _2064;
  float _2065;
  float _2101;
  float _2102;
  float _2103;
  float _2104;
  float _2105;
  float _2106;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  float _2225;
  float _2226;
  float _2227;
  int _82;
  int _86;
  float _90;
  float _91;
  float _93;
  float _97;
  float _98;
  float _103;
  float _104;
  float _106;
  float _107;
  float _108;
  float _109;
  float _111;
  float _112;
  float _113;
  float _114;
  float _122;
  float _124;
  int _125;
  bool _129;
  float _132;
  float _139;
  float _140;
  half _148;
  half _149;
  half _150;
  half _152;
  float _162;
  int _163;
  float _165;
  int _166;
  int _167;
  int _173;
  float4 _180;
  float _188;
  float _192;
  float _194;
  float _199;
  float _200;
  float _209;
  float _210;
  float _212;
  float _213;
  float _226;
  float _233;
  float _234;
  uint _244;
  uint _245;
  int _246;
  int _247;
  int _254;
  int _255;
  int _256;
  int _263;
  int _264;
  int _268;
  float _275;
  float _276;
  float _277;
  float _284;
  float _298;
  int _310;
  bool _311;
  float _316;
  float _317;
  float _320;
  float _321;
  float _324;
  float _327;
  float _330;
  float _332;
  float _333;
  float _334;
  float _335;
  float _338;
  float _350;
  float _351;
  float _358;
  float _359;
  float _362;
  float _363;
  float _366;
  float _369;
  float _372;
  float _373;
  float _374;
  float _375;
  float _378;
  float _389;
  bool _397;
  bool _401;
  bool _403;
  int _404;
  float _411;
  float _412;
  int _418;
  float _425;
  float _426;
  int _427;
  int _434;
  int _435;
  int _436;
  int _443;
  int _444;
  int _445;
  int _449;
  int _452;
  uint2 _465;
  float _478;
  int _480;
  float4 _487;
  int _491;
  float4 _498;
  float _508;
  float _511;
  float _512;
  int _516;
  float4 _523;
  int _527;
  float4 _534;
  float _545;
  int _555;
  float _562;
  float _563;
  int _569;
  int _576;
  int _577;
  int _579;
  float4 _586;
  int _591;
  float4 _598;
  float _610;
  float _611;
  float _612;
  bool _627;
  bool _628;
  int _632;
  int _639;
  int _640;
  int _643;
  float4 _650;
  int _656;
  float4 _663;
  int _669;
  float4 _676;
  int _689;
  float4 _696;
  int _702;
  float4 _709;
  int _715;
  float4 _722;
  int _759;
  float _766;
  float _767;
  float _768;
  float _769;
  bool _771;
  int _772;
  int _779;
  int _780;
  int _781;
  int _788;
  int _789;
  int _793;
  int _797;
  int _800;
  uint2 _813;
  float4 _822;
  float _828;
  float _829;
  float _832;
  float _833;
  int _835;
  float4 _842;
  int _849;
  float4 _856;
  int _860;
  float4 _867;
  float _875;
  float _876;
  int _878;
  float4 _885;
  int _890;
  float4 _897;
  int _901;
  float4 _908;
  int _936;
  float _943;
  float _944;
  int _945;
  int _952;
  int _953;
  int _962;
  float _969;
  float _970;
  float _973;
  int _974;
  float _981;
  float _982;
  int _983;
  int _990;
  int _991;
  bool _993;
  bool _997;
  bool _999;
  bool _1000;
  int _1001;
  int _1008;
  int _1009;
  int _1010;
  int _1017;
  int _1018;
  int _1019;
  int _1026;
  int _1027;
  int _1028;
  int _1035;
  int _1036;
  float _1040;
  float _1041;
  int _1043;
  float4 _1050;
  int _1055;
  float4 _1062;
  int _1079;
  float4 _1086;
  int _1090;
  float4 _1097;
  int _1106;
  float4 _1113;
  int _1117;
  float4 _1124;
  int _1144;
  float4 _1151;
  int _1157;
  float4 _1164;
  int _1171;
  float4 _1178;
  int _1192;
  float4 _1199;
  int _1205;
  float4 _1212;
  int _1218;
  float4 _1225;
  int _1256;
  int _1260;
  int _1263;
  uint2 _1276;
  float4 _1285;
  float _1316;
  float _1330;
  float _1348;
  float _1365;
  float _1370;
  int _1380;
  float _1387;
  float _1388;
  float _1395;
  bool _1409;
  int _1410;
  float _1417;
  float _1418;
  float _1419;
  float _1420;
  float _1423;
  float _1424;
  int _1425;
  int _1432;
  int _1433;
  int _1435;
  float4 _1442;
  int _1446;
  float4 _1453;
  int _1462;
  float _1469;
  float _1470;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  int _1475;
  int _1482;
  int _1483;
  int _1485;
  float4 _1492;
  int _1496;
  float4 _1503;
  bool _1521;
  bool _1531;
  float _1536;
  float _1537;
  float _1544;
  float _1545;
  float _1554;
  float _1558;
  int _1566;
  float _1573;
  float _1574;
  int _1575;
  float _1582;
  float _1583;
  int _1584;
  float _1591;
  float _1592;
  int _1593;
  int _1600;
  int _1601;
  int _1604;
  int _1611;
  int _1612;
  int _1614;
  int _1624;
  int _1637;
  int _1644;
  int _1645;
  int _1647;
  int _1657;
  int _1676;
  float _1683;
  float _1684;
  float _1685;
  int _1692;
  float _1699;
  float _1700;
  float _1704;
  float _1705;
  float _1706;
  float _1707;
  float _1708;
  float _1709;
  float _1710;
  float _1711;
  bool _1715;
  int _1718;
  float _1722;
  float _1731;
  float _1732;
  float _1749;
  float _1752;
  float _1768;
  float _1788;
  float _1789;
  float _1790;
  float _1803;
  float _1804;
  float _1805;
  bool _1808;
  float _1814;
  float _1829;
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
  int _1891;
  float _1894;
  float _1895;
  float _1896;
  float _1907;
  float _1918;
  float _1928;
  float _1929;
  int _1955;
  int _1956;
  int _1957;
  float _1958;
  int _1967;
  int _1969;
  int _1971;
  int _1973;
  float _1976;
  float _1978;
  float _1979;
  float _2001;
  float _2007;
  float4 _2012;
  int _2022;
  int _2029;
  int _2030;
  float _2032;
  int _2047;
  float _2052;
  float4 _2071;
  float _2078;
  float _2079;
  float _2085;
  float _2093;
  float _2096;
  int _2108;
  bool _2113;
  float _2114;
  float _2122;
  float _2138;
  float _2139;
  float _2150;
  float _2157;
  float _2172;
  float4 _2177;
  float _2191;
  float _2195;
  float _2205;
  float _2212;
  float _2213;
  float _2214;
  _33 = (SV_IsFrontFace != 0);
  if (((TEXCOORD_13.y & 2) == 0) && (!_33)) {
    if (true) discard;
  }
  _82 = _useOverdrawCounter;
  [branch]
  if (!(_82 == 0)) {
    __3__39__0__1__gpuEffectRenderCounterUAV.InterlockedAdd(0, 1, _86);
  }
  _90 = (float)((uint)((uint)(SV_Position.x)));
  _91 = (float)((uint)((uint)(SV_Position.y)));
  _93 = _offScreenParticleViewportRatio;
  _97 = _screenResolutionScale.x;
  _98 = _screenResolutionScale.y;
  _103 = _90 + 0.5f;
  _104 = _91 + 0.5f;
  _106 = _invRenderTargetAndViewportSize.x;
  _107 = _invRenderTargetAndViewportSize.y;
  _108 = _106 * _103;
  _109 = _107 * _104;
  _111 = _invRenderTargetAndViewportSize.z;
  _112 = _invRenderTargetAndViewportSize.w;
  _113 = _111 * _103;
  _114 = _112 * _104;
  _122 = _nearFarProj.x;
  _124 = _122 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)(_97 * (_90 / _93)))), ((int)((uint)(_98 * (_91 / _93)))), 0)))).x) & 16777215)))) * 5.960465e-08f));
  _125 = TEXCOORD_13.y & 458752;
  if (_125 == 0) {
    _129 = ((_124 - SV_Position.w) < 0.0f);
    if (_129) discard;
  }
  _132 = rsqrt(dot(float3(TEXCOORD_4.x, TEXCOORD_4.y, TEXCOORD_4.z), float3(TEXCOORD_4.x, TEXCOORD_4.y, TEXCOORD_4.z)));  // [sem: invLength]
  _139 = float(TEXCOORD_5.x);
  _140 = float(TEXCOORD_5.y);
  _148 = select(_33, (half)(TEXCOORD_9.x), ((half)(-0.0h - (half)(TEXCOORD_9.x))));
  _149 = select(_33, (half)(TEXCOORD_9.y), ((half)(-0.0h - (half)(TEXCOORD_9.y))));
  _150 = select(_33, (half)(TEXCOORD_9.z), ((half)(-0.0h - (half)(TEXCOORD_9.z))));
  _152 = rsqrt((half)(dot(half3(_148, _149, _150), half3(_148, _149, _150))));  // [sem: invLength]
  _162 = select((abs(TEXCOORD_3.w + -1.0f) < 0.0001f), 1.0f, TEXCOORD_3.w);
  _163 = TEXCOORD_13.y & 65536;
  _165 = select((_163 != 0), 0.0f, TEXCOORD_2.w);
  _166 = (uint)((uint)(TEXCOORD_23.y)) >> 16;
  _167 = TEXCOORD_23.y & 65535;
  if ((_166 == 6) || ((_166 & 65531) == 0)) {
    _173 = WaveReadLaneFirst(TEXCOORD_23.x);
    _180 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(TEXCOORD_2.x, TEXCOORD_2.y));
    if (!(_167 == 3)) {
      if (_167 == 1) {
        _188 = _noiseScaleFire;
        _196 = _188;
      } else {
        if (_167 == 2) {
          _192 = _noiseScaleSmoke;
          _196 = _192;
        } else {
          _194 = _noiseScale;
          _196 = _194;
        }
      }
    } else {
      _196 = 0.0f;
    }
    _199 = (TEXCOORD_2.x * 2.0f) + -1.0f;
    _200 = (TEXCOORD_2.y * 2.0f) + -1.0f;
    _209 = (_180.x * 2.0f) + -0.99607843f;
    _210 = (_180.y * 2.0f) + -0.99607843f;
    _212 = _globalNoiseOffset.x;
    _213 = _globalNoiseOffset.y;
    _226 = (_196 * 0.16f) * exp2(log2(saturate(1.0f - sqrt((_200 * _200) + (_199 * _199)))) * 0.5f);
    _233 = (((((_212 * _209) + _212) * 0.5f) + _209) * _226) / ((float)((uint)((uint)((int)max((uint)(1), (uint)(TEXCOORD_13.z))))));
    _234 = (((((_213 * _210) + _213) * 0.5f) + _210) * _226) / ((float)((uint)((uint)((int)max((uint)(1), (uint)(TEXCOORD_13.w))))));
    _240 = (TEXCOORD_1.x - _233);
    _241 = (TEXCOORD_1.y - _234);
    _242 = (TEXCOORD_1.z - _233);
    _243 = (TEXCOORD_1.w - _234);
  } else {
    _240 = TEXCOORD_1.x;
    _241 = TEXCOORD_1.y;
    _242 = TEXCOORD_1.z;
    _243 = TEXCOORD_1.w;
  }
  _244 = (uint)(TEXCOORD_14.w);
  _245 = (uint)(TEXCOORD_15.w);
  _246 = (int)(uint)((int)((!(TEXCOORD_1.x == TEXCOORD_1.z)) || (!(TEXCOORD_1.y == TEXCOORD_1.w))));
  _247 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _254 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_247 < (uint)170000), _247, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
  _255 = WaveReadLaneFirst(_254);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _256 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _263 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_256 < (uint)170000), _256, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags2;
  _264 = WaveReadLaneFirst(_263);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _268 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _275 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_268 < (uint)170000), _268, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._clampToBorder;
  _276 = WaveReadLaneFirst(_275);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _277 = max(_276, select(((_255 & 3) != 0), 0.005f, 0.0f));
  if (_277 > 0.0f) {
    bool __defer_279_288 = false;
    if (((TEXCOORD_2.x < _277) || (TEXCOORD_2.y < _277)) || ((!((TEXCOORD_2.x < _277) || (TEXCOORD_2.y < _277))) && (((1.0f - _277) < TEXCOORD_2.x) || ((1.0f - _277) < TEXCOORD_2.y)))) {
      __defer_279_288 = true;
    } else {
    }
    if (__defer_279_288) {
      if (true) discard;
    }
  }
  if (!((_264 & 128) == 0)) {
    _298 = sqrt(((TEXCOORD_4.y * TEXCOORD_4.y) + (TEXCOORD_4.x * TEXCOORD_4.x)) + (TEXCOORD_4.z * TEXCOORD_4.z));
    if (!(_298 == 0.0f)) {
      _305 = (TEXCOORD_4.x / _298);
      _306 = (TEXCOORD_4.y / _298);
      _307 = (TEXCOORD_4.z / _298);
    } else {
      _305 = TEXCOORD_4.x;
      _306 = TEXCOORD_4.y;
      _307 = TEXCOORD_4.z;
    }
    _310 = _isAirPocketRendered;
    _311 = (_310 == 0);
    if (!_311) {
      _316 = _airPocketDepthFieldSize.z;
      _317 = _airPocketDepthFieldSize.w;
      _320 = (_316 * (TEXCOORD_4.x - _305)) + 0.5f;
      _321 = 0.5f - (_317 * (TEXCOORD_4.z - _307));
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _324 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_320, _321), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _327 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_320, _321), 0.0f);
      _330 = _viewPos.y;
      _332 = _airPocketDepthMinMax.z;
      _333 = _airPocketDepthMinMax.y;
      _334 = _airPocketDepthMinMax.x;
      _335 = _333 - _334;
      _338 = (_332 + _330) - _334;
      _347 = select((_324.x < 1.0f), (_338 - (_335 * _324.x)), -10000.0f);
      _348 = select((_327.x < 1.0f), (_338 - (_335 * _327.x)), -10000.0f);
    } else {
      _347 = -10000.0f;
      _348 = -10000.0f;
    }
    _350 = _viewPos.y;
    _351 = _350 + (TEXCOORD_4.y - _306);
    if ((_351 < _347) && (_351 >= _348)) {
      _395 = 0.0f;
    } else {
      if (!_311) {
        _358 = _airPocketDepthFieldSize.z;
        _359 = _airPocketDepthFieldSize.w;
        _362 = (_358 * TEXCOORD_4.x) + 0.5f;
        _363 = 0.5f - (_359 * TEXCOORD_4.z);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _366 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_362, _363), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _369 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_362, _363), 0.0f);
        _372 = _airPocketDepthMinMax.z;
        _373 = _airPocketDepthMinMax.y;
        _374 = _airPocketDepthMinMax.x;
        _375 = _373 - _374;
        _378 = (_372 + _350) - _374;
        _387 = select((_366.x < 1.0f), (_378 - (_375 * _366.x)), -10000.0f);
        _388 = select((_369.x < 1.0f), (_378 - (_375 * _369.x)), -10000.0f);
      } else {
        _387 = -10000.0f;
        _388 = -10000.0f;
      }
      _389 = _350 + TEXCOORD_4.y;
      if ((_389 < _387) && (_389 >= _388)) {
        _395 = 0.0f;
      } else {
        _395 = _162;
      }
    }
  } else {
    _395 = _162;
  }
  _397 = ((_255 & 32) != 0);
  _401 = ((_255 & 128) != 0);
  _403 = ((_264 & 16) != 0);
  _404 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _411 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_404 < (uint)170000), _404, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrength;
  _412 = WaveReadLaneFirst(_411);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (((_255 & 131072) != 0) && (!(_412 == 0.0f))) {
    _418 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _425 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_418 < (uint)170000), _418, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrength;
    _426 = WaveReadLaneFirst(_425);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _427 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _434 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_427 < (uint)170000), _427, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureOpticalFlow;
    _435 = WaveReadLaneFirst(_434);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _436 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _443 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_436 < (uint)170000), _436, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrengthSpline;
    _444 = WaveReadLaneFirst(_443);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _445 = _444 & 128;
    if (!(_445 == 0)) {
      _449 = _splinePresetTextureIndex;
      _451 = _449;
    } else {
      _451 = _245;
    }
    _452 = _444 & 127;
    if ((_452 != 127) && (_451 != -1)) {
      __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_451 < (uint)65000), _451, 0))) + (uint)(0))))].GetDimensions(_465.x, _465.y);
      _477 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_451 < (uint)65000), _451, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD_15.z * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_452)) + (uint)((uint)(select((_445 != 0), 0, _244)))))) + 0.5f) / ((float)((uint)(_465.y))))), 0.0f))).x);
    } else {
      _477 = 1.0f;
    }
    _478 = _477 * _426;
    if (_397) {
      _480 = WaveReadLaneFirst(_435);
      _487 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_480 < (uint)65000), _480, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_240, _241));
      _502 = _487.x;
      _503 = _487.y;
    } else {
      _491 = WaveReadLaneFirst(_435);
      _498 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_491 < (uint)65000), _491, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_240, _241));
      _502 = _498.x;
      _503 = _498.y;
    }
    _508 = _478 * TEXCOORD_2.z;
    _511 = _240 - (((_502 * 2.0f) + -0.99607843f) * _508);
    _512 = _241 - (((_503 * 2.0f) + -0.99607843f) * _508);
    if (!(TEXCOORD_2.z == 0.0f)) {
      if (_397) {
        _516 = WaveReadLaneFirst(_435);
        _523 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_516 < (uint)65000), _516, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_242, _243));
        _538 = _523.x;
        _539 = _523.y;
      } else {
        _527 = WaveReadLaneFirst(_435);
        _534 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_527 < (uint)65000), _527, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_242, _243));
        _538 = _534.x;
        _539 = _534.y;
      }
      _545 = _478 * (1.0f - TEXCOORD_2.z);
      _551 = _511;
      _552 = _512;
      _553 = ((((_538 * 2.0f) + -0.99607843f) * _545) + _242);
      _554 = ((((_539 * 2.0f) + -0.99607843f) * _545) + _243);
    } else {
      _551 = _511;
      _552 = _512;
      _553 = _242;
      _554 = _243;
    }
  } else {
    _551 = _240;
    _552 = _241;
    _553 = _242;
    _554 = _243;
  }
  _555 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _562 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_555 < (uint)170000), _555, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._selfDistortionIntensity;
  _563 = WaveReadLaneFirst(_562);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (((_255 & 8192) != 0) && (_563 > 0.0f)) {
    _569 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _576 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_569 < (uint)170000), _569, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDistortion;
    _577 = WaveReadLaneFirst(_576);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if ((_255 & 16384) == 0) {
      _591 = WaveReadLaneFirst(_577);
      _598 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_591 < (uint)65000), _591, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_139, _140));
      _603 = _598.x;
      _604 = _598.y;
      _605 = _598.w;
    } else {
      _579 = WaveReadLaneFirst(_577);
      _586 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_579 < (uint)65000), _579, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_139, _140));
      _603 = _586.x;
      _604 = _586.y;
      _605 = _586.w;
    }
    _610 = _605 * float(TEXCOORD_5.w);
    _611 = _610 * ((_603 * 2.0f) + -0.99607843f);
    _612 = _610 * ((_604 * 2.0f) + -0.99607843f);
    _618 = (_551 - _611);
    _619 = (_552 - _612);
    _620 = (_553 - _611);
    _621 = (_554 - _612);
  } else {
    _618 = _551;
    _619 = _552;
    _620 = _553;
    _621 = _554;
  }
  if (!((_255 & 4) == 0)) {
    _627 = (_246 != 0);
    _628 = _627 && ((_255 & 268435456) != 0);
    _632 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _639 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_632 < (uint)170000), _632, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureBase;
    _640 = WaveReadLaneFirst(_639);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if (_403) {
      _669 = WaveReadLaneFirst(_640);
      _676 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_669 < (uint)65000), _669, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_618, _619));
      _682 = _676.x;
      _683 = _676.y;
      _684 = _676.z;
      _685 = _676.w;
    } else {
      if (_397) {
        _643 = WaveReadLaneFirst(_640);
        _650 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_643 < (uint)65000), _643, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_618, _619));
        _682 = _650.x;
        _683 = _650.y;
        _684 = _650.z;
        _685 = _650.w;
      } else {
        _656 = WaveReadLaneFirst(_640);
        _663 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_656 < (uint)65000), _656, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_618, _619));
        _682 = _663.x;
        _683 = _663.y;
        _684 = _663.z;
        _685 = _663.w;
      }
    }
    if (!(_246 == 0)) {
      if (_403) {
        _715 = WaveReadLaneFirst(_640);
        _722 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_715 < (uint)65000), _715, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_620, _621));
        _728 = _722.x;
        _729 = _722.y;
        _730 = _722.z;
        _731 = _722.w;
      } else {
        if (_397) {
          _689 = WaveReadLaneFirst(_640);
          _696 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_689 < (uint)65000), _689, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_620, _621));
          _728 = _696.x;
          _729 = _696.y;
          _730 = _696.z;
          _731 = _696.w;
        } else {
          _702 = WaveReadLaneFirst(_640);
          _709 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_702 < (uint)65000), _702, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_620, _621));
          _728 = _709.x;
          _729 = _709.y;
          _730 = _709.z;
          _731 = _709.w;
        }
      }
      _745 = (lerp(_682, _728, TEXCOORD_2.z));  // [sem: blended]
      _746 = (lerp(_683, _729, TEXCOORD_2.z));  // [sem: blended]
      _747 = (lerp(_684, _730, TEXCOORD_2.z));  // [sem: blended]
      _748 = (lerp(_685, _731, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _745 = _682;  // [sem: blended]
      _746 = _683;  // [sem: blended]
      _747 = _684;  // [sem: blended]
      _748 = _685;  // [sem: blended]
    }
    if (!((_255 & 524288) == 0)) {
      _752 = max(0.0001f, _748);
    } else {
      _752 = 1.0f;
    }
    if (!((_255 & 256) == 0)) {
      _759 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _766 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_759 < (uint)170000), _759, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.x;
      // [sem: bindlessParameters_EffectUberStandard_load]
      _767 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_759 < (uint)170000), _759, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.y;
      _768 = WaveReadLaneFirst(_766);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _769 = WaveReadLaneFirst(_767);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _771 = ((_255 & 1048576) != 0);
      _772 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _779 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_772 < (uint)170000), _772, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
      _780 = WaveReadLaneFirst(_779);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _781 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _788 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_781 < (uint)170000), _781, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffsetSpline;
      _789 = WaveReadLaneFirst(_788);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (!_628) {
        _793 = _789 & 128;
        if (!(_793 == 0)) {
          _797 = _splinePresetTextureIndex;
          _799 = _797;
        } else {
          _799 = _245;
        }
        _800 = _789 & 127;
        if ((_800 != 127) && (_799 != -1)) {
          __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_799 < (uint)65000), _799, 0))) + (uint)(0))))].GetDimensions(_813.x, _813.y);
          _822 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_799 < (uint)65000), _799, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD_15.z * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_800)) + (uint)((uint)(select((_793 != 0), 0, _244)))))) + 0.5f) / ((float)((uint)(_813.y))))), 0.0f);
          _826 = _822.x;
          _827 = _822.y;
        } else {
          _826 = 1.0f;
          _827 = 1.0f;
        }
      } else {
        _826 = 1.0f;
        _827 = 1.0f;
      }
      _828 = _826 * select(_628, 0.0f, _768);
      _829 = _827 * select(_628, 0.0f, _769);
      _832 = _828 + select(_771, _618, TEXCOORD_2.x);
      _833 = _829 + select(_771, _619, TEXCOORD_2.y);
      if (_403) {
        _835 = WaveReadLaneFirst(_780);
        _842 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_835 < (uint)65000), _835, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_832, _833));
        _871 = _842.x;
        _872 = _842.w;
      } else {
        if ((_255 & 1048608) == 1048608) {
          _849 = WaveReadLaneFirst(_780);
          _856 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_849 < (uint)65000), _849, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_832, _833));
          _871 = _856.x;
          _872 = _856.w;
        } else {
          _860 = WaveReadLaneFirst(_780);
          _867 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_860 < (uint)65000), _860, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_832, _833));
          _871 = _867.x;
          _872 = _867.w;
        }
      }
      if (_627 && _771) {
        _875 = _828 + _620;
        _876 = _829 + _621;
        if (_403) {
          _878 = WaveReadLaneFirst(_780);
          _885 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_878 < (uint)65000), _878, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_875, _876));
          _912 = _885.x;
          _913 = _885.w;
        } else {
          if (_397) {
            _890 = WaveReadLaneFirst(_780);
            _897 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_890 < (uint)65000), _890, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_875, _876));
            _912 = _897.x;
            _913 = _897.w;
          } else {
            _901 = WaveReadLaneFirst(_780);
            _908 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_901 < (uint)65000), _901, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_875, _876));
            _912 = _908.x;
            _913 = _908.w;
          }
        }
        _921 = (lerp(_871, _912, TEXCOORD_2.z));  // [sem: blended]
        _922 = (lerp(_872, _913, TEXCOORD_2.z));  // [sem: blended]
      } else {
        _921 = _871;  // [sem: blended]
        _922 = _872;  // [sem: blended]
      }
      _925 = min(_921, _922);
    } else {
      _925 = 1.0f;
    }
    _932 = ((_745 / _752) * TEXCOORD_3.x);
    _933 = ((_746 / _752) * TEXCOORD_3.y);
    _934 = ((_747 / _752) * TEXCOORD_3.z);
    _935 = ((_748 * _395) * _925);
  } else {
    _932 = TEXCOORD_3.x;
    _933 = TEXCOORD_3.y;
    _934 = TEXCOORD_3.z;
    _935 = _395;
  }
  _936 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _943 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_936 < (uint)170000), _936, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._transmission;
  _944 = WaveReadLaneFirst(_943);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _945 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _952 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_945 < (uint)170000), _945, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureEmissive;
  _953 = WaveReadLaneFirst(_952);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!((_255 & 64) == 0)) {
    _962 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _969 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_962 < (uint)170000), _962, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._emissiveIntensityExponent;
    _970 = WaveReadLaneFirst(_969);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _973 = max(1.5f, (_970 - ((__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(_953)) + (uint)(0)))].CalculateLevelOfDetail(__0__4__0__0__g_staticBilinearWrap, float2(_618, _619))) * 0.5f)));
    _974 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _981 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_974 < (uint)170000), _974, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureBrightness;
    _982 = WaveReadLaneFirst(_981);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _983 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _990 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_983 < (uint)170000), _983, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColor;
    _991 = WaveReadLaneFirst(_990);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _993 = ((_255 & 1048576) != 0);
    _997 = ((_255 & 262144) != 0);
    _999 = ((_255 & 512) != 0);
    _1000 = (_246 != 0);
    _1001 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1008 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1001 < (uint)170000), _1001, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
    _1009 = WaveReadLaneFirst(_1008);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1010 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1017 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1010 < (uint)170000), _1010, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureTemperature;
    _1018 = WaveReadLaneFirst(_1017);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1019 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1026 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1019 < (uint)170000), _1019, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureEmissive;
    _1027 = WaveReadLaneFirst(_1026);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1028 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1035 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1028 < (uint)170000), _1028, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColorSpline;
    _1036 = WaveReadLaneFirst(_1035);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    bool __defer_956_1169 = false;
    bool __defer_956_1141 = false;
    if ((_255 & 536871168) == 536871168) {
      _1040 = select(_993, _618, TEXCOORD_2.x);
      _1041 = select(_993, _619, TEXCOORD_2.y);
      if (_403) {
        _1043 = WaveReadLaneFirst(_1009);
        _1050 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1043 < (uint)65000), _1043, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_1040, _1041));
        if (_1000 && _993) {
          _1055 = WaveReadLaneFirst(_1009);
          _1062 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1055 < (uint)65000), _1055, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_620, _621));
          _1072 = (lerp(_1050.x, _1062.x, TEXCOORD_2.z));  // [sem: blended]
          _1073 = (lerp(_1050.w, _1062.w, TEXCOORD_2.z));  // [sem: blended]
        } else {
          _1072 = _1050.x;  // [sem: blended]
          _1073 = _1050.w;  // [sem: blended]
        }
        _1170 = min(_1072, _1073);
        __defer_956_1169 = true;
      } else {
        if ((_255 & 1048704) == 1048704) {
          _1079 = WaveReadLaneFirst(_1009);
          _1086 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1079 < (uint)65000), _1079, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1040, _1041));
          _1101 = _1086.x;
          _1102 = _1086.w;
        } else {
          _1090 = WaveReadLaneFirst(_1009);
          _1097 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1090 < (uint)65000), _1090, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1040, _1041));
          _1101 = _1097.x;
          _1102 = _1097.w;
        }
        if (_1000 && _993) {
          if (_401) {
            _1106 = WaveReadLaneFirst(_1009);
            _1113 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1106 < (uint)65000), _1106, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_620, _621));
            _1128 = _1113.x;
            _1129 = _1113.w;
          } else {
            _1117 = WaveReadLaneFirst(_1009);
            _1124 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1117 < (uint)65000), _1117, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_620, _621));
            _1128 = _1124.x;
            _1129 = _1124.w;
          }
          _1137 = (lerp(_1101, _1128, TEXCOORD_2.z));  // [sem: blended]
          _1138 = (lerp(_1102, _1129, TEXCOORD_2.z));  // [sem: blended]
        } else {
          _1137 = _1101;  // [sem: blended]
          _1138 = _1102;  // [sem: blended]
        }
        _1142 = min(_1137, _1138);
        __defer_956_1141 = true;
      }
    } else {
      if (_403) {
        _1170 = 1.0f;
        __defer_956_1169 = true;
      } else {
        _1142 = 1.0f;
        __defer_956_1141 = true;
      }
    }
    if (__defer_956_1141) {
      if (_401) {
        _1144 = WaveReadLaneFirst(_1027);
        _1151 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1144 < (uint)65000), _1144, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_618, _619));
        _1184 = _1142;
        _1185 = _1151.x;
        _1186 = _1151.y;
        _1187 = _1151.z;
        _1188 = _1151.w;
      } else {
        _1157 = WaveReadLaneFirst(_1027);
        _1164 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1157 < (uint)65000), _1157, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_618, _619));
        _1184 = _1142;
        _1185 = _1164.x;
        _1186 = _1164.y;
        _1187 = _1164.z;
        _1188 = _1164.w;
      }
    }
    if (__defer_956_1169) {
      _1171 = WaveReadLaneFirst(_1027);
      _1178 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1171 < (uint)65000), _1171, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_618, _619));
      _1184 = _1170;
      _1185 = _1178.x;
      _1186 = _1178.y;
      _1187 = _1178.z;
      _1188 = _1178.w;
    }
    if (_1000) {
      if (_403) {
        _1218 = WaveReadLaneFirst(_1027);
        _1225 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1218 < (uint)65000), _1218, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_620, _621));
        _1231 = _1225.x;
        _1232 = _1225.y;
        _1233 = _1225.z;
        _1234 = _1225.w;
      } else {
        if (_401) {
          _1192 = WaveReadLaneFirst(_1027);
          _1199 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1192 < (uint)65000), _1192, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_620, _621));
          _1231 = _1199.x;
          _1232 = _1199.y;
          _1233 = _1199.z;
          _1234 = _1199.w;
        } else {
          _1205 = WaveReadLaneFirst(_1027);
          _1212 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1205 < (uint)65000), _1205, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_620, _621));
          _1231 = _1212.x;
          _1232 = _1212.y;
          _1233 = _1212.z;
          _1234 = _1212.w;
        }
      }
      _1248 = (lerp(_1185, _1231, TEXCOORD_2.z));  // [sem: blended]
      _1249 = (lerp(_1186, _1232, TEXCOORD_2.z));  // [sem: blended]
      _1250 = (lerp(_1187, _1233, TEXCOORD_2.z));  // [sem: blended]
      _1251 = (lerp(_1188, _1234, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _1248 = _1185;  // [sem: blended]
      _1249 = _1186;  // [sem: blended]
      _1250 = _1187;  // [sem: blended]
      _1251 = _1188;  // [sem: blended]
    }
    if (!((_255 & 33554432) == 0)) {
      _1256 = _1036 & 128;
      if (!(_1256 == 0)) {
        _1260 = _splinePresetTextureIndex;
        _1262 = _1260;
      } else {
        _1262 = _245;
      }
      _1263 = _1036 & 127;
      if ((_1263 != 127) && (_1262 != -1)) {
        __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1262 < (uint)65000), _1262, 0))) + (uint)(0))))].GetDimensions(_1276.x, _1276.y);
        _1285 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1262 < (uint)65000), _1262, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_1248 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_1263)) + (uint)((uint)(select((_1256 != 0), 0, _244)))))) + 0.5f) / ((float)((uint)(_1276.y))))), 0.0f);
        _1291 = _1285.x;
        _1292 = _1285.y;
        _1293 = _1285.z;
        _1294 = _1285.w;
      } else {
        _1291 = 1.0f;
        _1292 = 1.0f;
        _1293 = 1.0f;
        _1294 = 1.0f;
      }
      _1316 = (_982 * _982) * _1294;
      _1327 = (((_1291 * TEXCOORD_6.x) * _1316) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_991)) >> 16) & 255)))) * 0.003921569f) * 2.2f));
      _1328 = (((_1292 * TEXCOORD_6.y) * _1316) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_991)) >> 8) & 255)))) * 0.003921569f) * 2.2f));
      _1329 = (((_1293 * TEXCOORD_6.z) * _1316) * exp2(log2(((float)((uint)((uint)(_991 & 255)))) * 0.003921569f) * 2.2f));
    } else {
      _1327 = TEXCOORD_6.x;
      _1328 = TEXCOORD_6.y;
      _1329 = TEXCOORD_6.z;
    }
    _1330 = select(_997, _973, 1.0f);
    _1348 = saturate(exp2(log2(select(_999, 1.0f, _1251)) * select(_997, 1.0f, _973))) * _1184;
    _1356 = ((saturate(pow(_1248, _1330)) * _1327) * _1348);
    _1357 = ((saturate(exp2(log2(select(_999, _1248, _1249)) * _1330)) * _1328) * _1348);
    _1358 = ((saturate(exp2(log2(select(_999, _1248, _1250)) * _1330)) * _1329) * _1348);
    _1359 = _973;
  } else {
    _1356 = 0.0f;
    _1357 = 0.0f;
    _1358 = 0.0f;
    _1359 = 1.0f;
  }
  if (!(TEXCOORD_4.w == 0.0f)) {
    _1365 = abs(dot(float3(float(_152 * _148), float(_152 * _149), float(_152 * _150)), float3((-0.0f - (TEXCOORD_4.x * _132)), (-0.0f - (TEXCOORD_4.y * _132)), (-0.0f - (TEXCOORD_4.z * _132)))));
    _1370 = exp2(log2(select((TEXCOORD_4.w < 0.0f), (1.0f - _1365), _1365)) * abs(TEXCOORD_4.w));
    _1376 = (_1370 * _1356);
    _1377 = (_1370 * _1357);
    _1378 = (_1370 * _1358);
    _1379 = (_1370 * _935);
  } else {
    _1376 = _1356;
    _1377 = _1357;
    _1378 = _1358;
    _1379 = _935;
  }
  _1380 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1387 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1380 < (uint)170000), _1380, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthBiasReverseAlpha;
  _1388 = WaveReadLaneFirst(_1387);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!(_1388 == 0.0f)) {
    _1395 = 1.0f - saturate(abs(_124 - SV_Position.w) / _1388);
    _1401 = (_1395 * _1376);
    _1402 = (_1395 * _1377);
    _1403 = (_1395 * _1378);
    _1404 = (_1395 * _1379);
  } else {
    _1401 = _1376;
    _1402 = _1377;
    _1403 = _1378;
    _1404 = _1379;
  }
  if ((_264 & 4) == 0) {
    _1531 = (max((_1404 - max(_165, 0.001f)), (dot(float3(_1401, _1402, _1403), float3(0.33333334f, 0.33333334f, 0.33333334f)) - max(((_165 + -0.004f) * TEXCOORD_6.w), 1e-05f))) < 0.0f);
    if (_1531) discard;
  } else {
    _1409 = ((_255 & 1048576) != 0);
    _1410 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1417 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1410 < (uint)170000), _1410, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.x;
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1418 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1410 < (uint)170000), _1410, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.y;
    _1419 = WaveReadLaneFirst(_1417);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1420 = WaveReadLaneFirst(_1418);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1423 = _1419 * select(_1409, _618, TEXCOORD_2.x);
    _1424 = _1420 * select(_1409, _619, TEXCOORD_2.y);
    _1425 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1432 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1425 < (uint)170000), _1425, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMask;
    _1433 = WaveReadLaneFirst(_1432);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if (_397) {
      _1435 = WaveReadLaneFirst(_1433);
      _1442 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1435 < (uint)65000), _1435, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1423, _1424));
      _1457 = _1442.x;
      _1458 = _1442.w;
    } else {
      _1446 = WaveReadLaneFirst(_1433);
      _1453 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1446 < (uint)65000), _1446, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1423, _1424));
      _1457 = _1453.x;
      _1458 = _1453.w;
    }
    if ((_246 != 0) && _1409) {
      _1462 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1469 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1462 < (uint)170000), _1462, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.x;
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1470 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1462 < (uint)170000), _1462, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.y;
      _1471 = WaveReadLaneFirst(_1469);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1472 = WaveReadLaneFirst(_1470);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1473 = _1471 * _620;
      _1474 = _1472 * _621;
      _1475 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1482 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1475 < (uint)170000), _1475, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMask;
      _1483 = WaveReadLaneFirst(_1482);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_397) {
        _1485 = WaveReadLaneFirst(_1483);
        _1492 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1485 < (uint)65000), _1485, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1473, _1474));
        _1507 = _1492.x;
        _1508 = _1492.w;
      } else {
        _1496 = WaveReadLaneFirst(_1483);
        _1503 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1496 < (uint)65000), _1496, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1473, _1474));
        _1507 = _1503.x;
        _1508 = _1503.w;
      }
      _1516 = (lerp(_1457, _1507, TEXCOORD_2.z));  // [sem: blended]
      _1517 = (lerp(_1458, _1508, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _1516 = _1457;  // [sem: blended]
      _1517 = _1458;  // [sem: blended]
    }
    _1521 = ((min(_1516, _1517) - max(_165, 0.001f)) < 0.0f);
    if (_1521) discard;
  }
  if (!((_264 & 64) == 0)) {
    _1536 = ddx_coarse(_618);
    _1537 = ddx_coarse(_619);
    _1544 = ddy_coarse(_618);
    _1545 = ddy_coarse(_619);
    _1554 = SV_Position.w * 0.1f;
    _1558 = min(max((_1554 * _1554), 0.1f), 1.0f) * max(0.01f, (saturate(sqrt((_1545 * _1545) + (_1544 * _1544)) * 500.0f) * saturate(sqrt((_1537 * _1537) + (_1536 * _1536)) * 500.0f)));
    _1563 = (_1558 * _1401);
    _1564 = (_1558 * _1402);
    _1565 = (_1558 * _1403);
  } else {
    _1563 = _1401;
    _1564 = _1402;
    _1565 = _1403;
  }
  _1566 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1573 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1566 < (uint)170000), _1566, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthBiasAlpha;
  _1574 = WaveReadLaneFirst(_1573);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _1575 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1582 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1575 < (uint)170000), _1575, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._roughnessScale;
  _1583 = WaveReadLaneFirst(_1582);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _1584 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1591 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1584 < (uint)170000), _1584, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._metallicScale;
  _1592 = WaveReadLaneFirst(_1591);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _1593 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1600 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1593 < (uint)170000), _1593, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._useDepthOffsetTexture;
  _1601 = WaveReadLaneFirst(_1600);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!(_1601 == 0)) {
    _1604 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1611 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1604 < (uint)170000), _1604, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetTexture;
    _1612 = WaveReadLaneFirst(_1611);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if (_397) {
      _1614 = WaveReadLaneFirst(_1612);
      _1634 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1614 < (uint)65000), _1614, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_618, _619)))).x);
    } else {
      _1624 = WaveReadLaneFirst(_1612);
      _1634 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1624 < (uint)65000), _1624, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_618, _619)))).x);
    }
    if (!(_246 == 0)) {
      _1637 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1644 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1637 < (uint)170000), _1637, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetTexture;
      _1645 = WaveReadLaneFirst(_1644);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_397) {
        _1647 = WaveReadLaneFirst(_1645);
        _1667 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1647 < (uint)65000), _1647, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_620, _621)))).x);
      } else {
        _1657 = WaveReadLaneFirst(_1645);
        _1667 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1657 < (uint)65000), _1657, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_620, _621)))).x);
      }
      _1672 = (lerp(_1634, _1667, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _1672 = _1634;  // [sem: blended]
    }
  } else {
    _1672 = 1.0f;  // [sem: blended]
  }
  if (!((_264 & 8) == 0)) {
    _1676 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _1683 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1676 < (uint)170000), _1676, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetCurvature;
    _1684 = WaveReadLaneFirst(_1683);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _1685 = TEXCOORD_2.x + -0.5f;
    _1691 = (1.0f - (((_1685 * _1685) * 4.0f) * _1684));
  } else {
    _1691 = 1.0f;
  }
  _1692 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1699 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1692 < (uint)170000), _1692, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffset;
  _1700 = WaveReadLaneFirst(_1699);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _1704 = max(0.0f, _932);
  _1705 = max(0.0f, _933);
  _1706 = max(0.0f, _934);
  _1707 = saturate(_1404);  // [sem: _1404_sat]
  _1708 = max(0.0f, _1563);
  _1709 = max(0.0f, _1564);
  _1710 = max(0.0f, _1565);
  _1711 = SV_Position.w - (((_1672 * TEXCOORD_25.w) * _1691) * _1700);
  if (_125 == 393216) {
    _1715 = ((_124 - _1711) < 0.0f);
    if (_1715) discard;
  }
  _1718 = _useOverdrawCounter;
  bool __defer_1716_1775 = false;
  [branch]
  if ((_1718 == 0) || ((!(_1718 == 0)) && (!((_pixelRate) > 5.0f)))) {
    __defer_1716_1775 = true;
  } else {
    _1731 = ((float)((int)((int)(_90 * 0.04f)))) * 0.5f;
    _1732 = ((float)((int)((int)(_91 * 0.04f)))) * 0.5f;
    _1749 = max(select((_1707 > 0.01f), 1.0f, 0.0f), max(max(_1708, _1709), _1710));
    _1752 = _exposure0.x;
    _1768 = ((9.999999f - (saturate(0.1f / _1752) * 8.999999f)) * ((20.0f - (saturate(_1752) * 19.0f)) / min(max(1e-06f, _1752), 10.0f))) * (select((_1749 > 0.001f), (_1749 * 0.1f), 0.0f) * max(0.01f, _1749));
    _2220 = 0.0f;
    _2221 = 0.0f;
    _2222 = 0.0f;
    _2223 = 0.0f;  // [sem: expr_sat]
    _2224 = ((_1768 * frac(sin(dot(float2(_1731, _1732), float2(127.1f, 311.7f))) * 43758.547f)) + _1708);
    _2225 = ((_1768 * frac(sin(dot(float2(_1731, _1732), float2(269.5f, 183.3f))) * 43758.547f)) + _1709);
    _2226 = ((_1768 * frac(sin(dot(float2(_1731, _1732), float2(419.2f, 371.9f))) * 43758.547f)) + _1710);
    _2227 = _1707;
  }
  if (__defer_1716_1775) {
    _1788 = ((_1705 * 0.33951f) + (_1704 * 0.61312f)) + (_1706 * 0.04737f);
    _1789 = ((_1705 * 0.91636f) + (_1704 * 0.0702f)) + (_1706 * 0.01345f);
    _1790 = ((_1705 * 0.10958f) + (_1704 * 0.02062f)) + (_1706 * 0.8698f);
    _1803 = ((_1709 * 0.33951f) + (_1708 * 0.61312f)) + (_1710 * 0.04737f);
    _1804 = ((_1709 * 0.91636f) + (_1708 * 0.0702f)) + (_1710 * 0.01345f);
    _1805 = ((_1709 * 0.10958f) + (_1708 * 0.02062f)) + (_1710 * 0.8698f);
    _1808 = (_163 == 0);
    if (_1808 && (abs(_1574) > 0.001f)) {
      _1814 = abs(_124 - _1711) * _1574;
      if (_1574 < 0.0f) {
        _1825 = saturate(exp2(_1814 * 1.442695f));  // [sem: expr_sat]
      } else {
        _1825 = (1.0f - saturate(exp2(_1814 * -1.442695f)));  // [sem: expr_sat]
      }
      _1829 = (pow(_1825, _1359));
      _1834 = (_1829 * _1803);
      _1835 = (_1829 * _1804);
      _1836 = (_1829 * _1805);
      _1837 = (_1825 * _1707);
    } else {
      _1834 = _1803;
      _1835 = _1804;
      _1836 = _1805;
      _1837 = _1707;
    }
    if (!_1808) {
      _1843 = _gpuParticleFroxelSize.x;
      _1844 = _gpuParticleFroxelSize.y;
      _1845 = _gpuParticleFroxelSize.z;
      _1847 = _viewProjRelative[0].x;
      _1848 = _viewProjRelative[1].x;
      _1849 = _viewProjRelative[3].x;
      _1851 = _viewProjRelative[0].y;
      _1852 = _viewProjRelative[1].y;
      _1853 = _viewProjRelative[3].y;
      _1855 = _viewProjRelative[0].z;
      _1856 = _viewProjRelative[1].z;
      _1857 = _viewProjRelative[3].z;
      _1859 = _viewProjRelative[0].w;
      _1860 = _viewProjRelative[1].w;
      _1861 = _viewProjRelative[3].w;
      _1873 = mad(_1857, TEXCOORD_4.z, mad(_1853, TEXCOORD_4.y, (_1849 * TEXCOORD_4.x))) + _1861;
      _1891 = _frameNumber.x;
      _1894 = (float)((uint)((uint)(((int)((uint)((uint)(_1891)) * (uint)(3))) & 1023)));
      _1895 = (float)((int)((int)(((((mad(_1855, TEXCOORD_4.z, mad(_1851, TEXCOORD_4.y, (_1847 * TEXCOORD_4.x))) + _1859) / _1873) * 0.5f) + 0.5f) * _1843)));
      _1896 = (float)((int)((int)((0.5f - (((mad(_1856, TEXCOORD_4.z, mad(_1852, TEXCOORD_4.y, (_1848 * TEXCOORD_4.x))) + _1860) / _1873) * 0.5f)) * _1844)));
      _1907 = (float)((uint)((uint)(((int)((uint)((uint)(_1891)) * (uint)(5))) & 1023)));
      _1918 = (float)((uint)((uint)(((int)((uint)((uint)(_1891)) * (uint)(7))) & 1023)));
      _1928 = max(0.0f, (_1845 + -48.0f));
      _1929 = max(0.0f, sqrt(((TEXCOORD_4.y * TEXCOORD_4.y) + (TEXCOORD_4.x * TEXCOORD_4.x)) + (TEXCOORD_4.z * TEXCOORD_4.z)));
      if (!(_1929 <= 128.0f)) {
        if (!(_1928 <= 0.0f)) {
          _1950 = ((log2((((_1929 + -128.0f) * 0.0078125f) * (exp2(_1928 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
        } else {
          _1950 = 48.0f;
        }
      } else {
        _1950 = (log2((_1929 * 0.04351966f) + 1.0f) * 17.673004f);
      }
      _1955 = (int)(frac(frac(dot(float2(((_1894 * 32.665f) + _1895), ((_1894 * 11.815f) + _1896)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + _1895);
      _1956 = (int)(frac(frac(dot(float2(((_1907 * 32.665f) + _1895), ((_1907 * 11.815f) + _1896)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + _1896);
      _1957 = (int)((frac(frac(dot(float2(((_1918 * 32.665f) + _1895), ((_1918 * 11.815f) + _1896)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) + _1950);
      _1958 = _1837 * 5000.0f;
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherR[int3(_1955, _1956, _1957)], ((int)((uint)(saturate(_1788) * _1958))), _1967);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherG[int3(_1955, _1956, _1957)], ((int)((uint)(saturate(_1789) * _1958))), _1969);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherB[int3(_1955, _1956, _1957)], ((int)((uint)(saturate(_1790) * _1958))), _1971);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherA[int3(_1955, _1956, _1957)], ((int)((uint)(_1958))), _1973);
      if (true) discard;
    }
    _1976 = _gpuParticleFroxelSize.z;
    _1978 = max(0.0f, (_1976 + -48.0f));
    _1979 = max(0.0f, _1711);
    if (!(_1979 <= 128.0f)) {
      if (!(_1978 <= 0.0f)) {
        _2000 = ((log2((((_1979 + -128.0f) * 0.0078125f) * (exp2(_1978 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2000 = 48.0f;
      }
    } else {
      _2000 = (log2((_1979 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2001 = _2000 / _1976;
    if (((TEXCOORD_13.y & 1) != 0) && (_1837 > 0.0f)) {
      _2007 = saturate(_1788);  // [sem: _1788_sat]
      // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
      _2012 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_113, _114, _2001), 0.0f);
      _2022 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2029 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2022 < (uint)170000), _2022, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
      _2030 = WaveReadLaneFirst(_2029);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _2032 = max(_944, 1.0f);
      _2062 = _2007;
      _2063 = (-0.0f - ((_2007 * min(0.0f, (-0.0f - _2012.x))) * _2032));
      _2064 = (-0.0f - ((saturate(_1789) * min(0.0f, (-0.0f - _2012.y))) * _2032));
      _2065 = (-0.0f - ((saturate(_1790) * min(0.0f, (-0.0f - _2012.z))) * _2032));
    } else {
      if (!((TEXCOORD_13.y & 32768) == 0) || !(((_gpuParticleRenderCommonFlags) & 2) == 0)) {
        _2052 = _exposure0.x;
        _2057 = (1.0f / min(1e+06f, max(1e-05f, _2052)));
      } else {
        _2057 = 1.0f;
      }
      _2062 = _1788;
      _2063 = (_2057 * _1788);
      _2064 = (_2057 * _1789);
      _2065 = (_2057 * _1790);
    }
    if (!((TEXCOORD_13.y & 1048576) == 0)) {
      // [sem: _3__36__0__0__g_texFroxel_sampleLod]
      _2071 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_113, _114, _2001), 0.0f);
      _2078 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[TEXCOORD_23.w]._scatteringExtinctionScale_reserved.x;
      _2079 = saturate(_2078);  // [sem: _2078_sat]
      _2085 = saturate(_2071.w / max(0.001f, _2079));  // [sem: expr_sat]
      _2093 = _emissiveScatteringExponent;
      _2096 = (pow(_2085, _2093));
      _2101 = (_2096 * _1834);
      _2102 = (_2096 * _1835);
      _2103 = (_2096 * _1836);
      _2104 = ((_2085 * _2063) + (_2079 * _2071.x));
      _2105 = ((_2085 * _2064) + (_2079 * _2071.y));
      _2106 = ((_2085 * _2065) + (_2079 * _2071.z));
    } else {
      _2101 = _1834;
      _2102 = _1835;
      _2103 = _1836;
      _2104 = _2063;
      _2105 = _2064;
      _2106 = _2065;
    }
    _2108 = _isPhotosensitiveMode_isAllolwBlood;
    _2113 = ((TEXCOORD_13.y & 8) != 0) && ((_2108 & 1) == 0);
    _2114 = _2062 * 0.4f;
    _2122 = _exposure0.x;
    _2138 = _invRenderTargetAndViewportSize.x;
    _2139 = _invRenderTargetAndViewportSize.y;
    _2150 = (_2138 * 2.0f) + _108;
    _2157 = (_2139 * 2.0f) + _109;
    _2172 = _nearFarProj.x;
    _2177 = __3__36__0__0__g_offscrenParticle.Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_108, _109));  // [sem: _3__36__0__0__g_offscrenParticle_sample]
    _2191 = saturate(1.0f - (SV_Position.w * 0.028571429f));  // [sem: expr_sat]
    // [sem: expr_sat]
    _2195 = saturate((exp2(log2(saturate(((5.0f - SV_Position.w) + (_2172 / max(1e-07f, ((((max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_2150, _109)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_2150, _109)))).x)) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_108, _109)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_108, _109)))).x))) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_108, _2157)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_108, _2157)))).x))) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_2150, _2157)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_2150, _2157)))).x))) * 0.25f)))) * 0.2f)) * 2.6f) + _2177.w) + (_2191 * _2191));
    _2205 = _2177.w * (((((9.999999f - (saturate(0.1f / _2122) * 8.999999f)) * ((20.0f - (saturate(_2122) * 19.0f)) / min(max(1e-06f, _2122), 10.0f))) + -1.0f) * TEXCOORD_14.x) + 1.0f);
    _2212 = (((_2195 * (select(_2113, _2114, _2104) - _2177.x)) + _2177.x) * _1837) + (_2205 * select(_2113, 0.0f, _2101));
    _2213 = (((_2195 * (select(_2113, _2114, _2105) - _2177.y)) + _2177.y) * _1837) + (_2205 * select(_2113, 0.0f, _2102));
    _2214 = (((_2195 * (select(_2113, _2114, _2106) - _2177.z)) + _2177.z) * _1837) + (_2205 * select(_2113, 0.0f, _2103));
    _2220 = _2212;
    _2221 = _2213;
    _2222 = _2214;
    _2223 = saturate(max(_1837, (dot(float3(_2212, _2213, _2214), float3(0.212671f, 0.71516f, 0.072169f)) * 0.1f)));  // [sem: expr_sat]
    _2224 = _2212;
    _2225 = _2213;
    _2226 = _2214;
    _2227 = _1837;
  }
  SV_Target.x = _2224;
  SV_Target.y = _2225;
  SV_Target.z = _2226;
  SV_Target.w = _2227;
  SV_Target_1.x = _2220;
  SV_Target_1.y = _2221;
  SV_Target_1.z = _2222;
  SV_Target_1.w = _2223;
  // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
  // Description: Reshapes a sprite the vertex shader marked as a glint and scales the blend factor to match; every other sprite passes through untouched.
  SV_Target_1 *= FineParticleShade(float3(TEXCOORD_25.x, TEXCOORD_25.y, TEXCOORD_25.z), TEXCOORD_14.y, SV_Target);
  // RenoDX: <<< [Patch: FineParticleFix]
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
