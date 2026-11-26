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
  float _237;
  float _281;
  float _282;
  float _283;
  float _284;
  float _346;
  float _347;
  float _348;
  float _388;
  float _389;
  float _428;
  float _429;
  float _436;
  int _492;
  float _518;
  float _543;
  float _544;
  float _579;
  float _580;
  float _592;
  float _593;
  float _594;
  float _595;
  float _644;
  float _645;
  float _646;
  float _659;
  float _660;
  float _661;
  float _662;
  float _776;
  float _777;
  float _852;
  float _853;
  float _944;
  float _945;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1049;
  float _1050;
  float _1051;
  float _1052;
  float _1066;
  float _1067;
  float _1068;
  float _1069;
  float _1073;
  int _1120;
  float _1147;
  float _1148;
  float _1192;
  float _1193;
  float _1233;
  float _1234;
  float _1242;
  float _1243;
  float _1246;
  float _1252;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  float _1259;
  float _1260;
  float _1261;
  float _1262;
  float _1453;
  float _1454;
  int _1464;
  float _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1617;
  float _1618;
  float _1656;
  float _1657;
  float _1660;
  float _1771;
  float _1772;
  float _1800;
  float _1801;
  float _1827;
  float _1828;
  float _1836;
  float _1837;
  float _1841;
  float _1869;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  float _1887;
  float _1930;
  float _1931;
  float _1932;
  float _1933;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  int _1961;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  float _2026;
  float _2027;
  float _2028;
  float _2055;
  float _2056;
  float _2057;
  float _2058;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2100;
  float _2101;
  float _2102;
  float _2103;
  float _2156;
  float _2157;
  float _2206;
  float _2207;
  float _2215;
  float _2216;
  float _2262;
  float _2263;
  float _2264;
  float _2333;
  float _2366;
  float _2371;
  float _2390;
  float _2524;
  float _2533;
  float _2534;
  float _2535;
  float _2536;
  float _2649;
  float _2699;
  float _2720;
  float _2721;
  float _2722;
  float _2809;
  float _2810;
  float _2811;
  float _2812;
  float _2813;
  float _2814;
  float _2903;
  float _2904;
  float _2905;
  int _2906;
  float _2975;
  float _2978;
  float _3004;
  float _3009;
  float _3010;
  float _3011;
  float _3012;
  float _3048;
  float _3049;
  float _3050;
  float _3051;
  float _3052;
  float _3053;
  float _3167;
  float _3168;
  float _3169;
  float _3170;
  float _3171;
  float _3172;
  float _3173;
  float _3174;
  int _107;
  int _111;
  uint _113;
  uint _114;
  float _115;
  float _116;
  float _118;
  float _122;
  float _123;
  float _128;
  float _129;
  float _131;
  float _132;
  float _133;
  float _134;
  float _136;
  float _137;
  float _138;
  float _139;
  float _147;
  float _149;
  int _150;
  bool _154;
  float _157;
  float _159;
  float _161;
  float _163;
  float _164;
  float _165;
  bool _169;
  half _173;
  half _174;
  half _175;
  half _177;
  half _185;
  float _189;
  float _190;
  float _191;
  half _193;
  float _197;
  float _198;
  float _199;
  float _203;
  int _204;
  float _206;
  int _207;
  int _208;
  int _214;
  float4 _221;
  float _229;
  float _233;
  float _235;
  float _240;
  float _241;
  float _250;
  float _251;
  float _253;
  float _254;
  float _267;
  float _274;
  float _275;
  uint _285;
  uint _286;
  int _287;
  int _288;
  int _295;
  int _296;
  int _297;
  int _304;
  int _305;
  int _309;
  float _316;
  float _317;
  float _318;
  float _325;
  float _339;
  int _351;
  bool _352;
  float _357;
  float _358;
  float _361;
  float _362;
  float _365;
  float _368;
  float _371;
  float _373;
  float _374;
  float _375;
  float _376;
  float _379;
  float _391;
  float _392;
  float _399;
  float _400;
  float _403;
  float _404;
  float _407;
  float _410;
  float _413;
  float _414;
  float _415;
  float _416;
  float _419;
  float _430;
  bool _438;
  bool _442;
  bool _444;
  int _445;
  float _452;
  float _453;
  int _459;
  float _466;
  float _467;
  int _468;
  int _475;
  int _476;
  int _477;
  int _484;
  int _485;
  int _486;
  int _490;
  int _493;
  uint2 _506;
  float _519;
  int _521;
  float4 _528;
  int _532;
  float4 _539;
  float _549;
  float _552;
  float _553;
  int _557;
  float4 _564;
  int _568;
  float4 _575;
  float _586;
  int _596;
  float _603;
  float _604;
  int _610;
  int _617;
  int _618;
  int _620;
  float4 _627;
  int _632;
  float4 _639;
  float _651;
  float _652;
  float _653;
  float _663;
  float _664;
  float _665;
  float _666;
  int _671;
  int _676;
  bool _682;
  bool _683;
  int _688;
  int _695;
  int _696;
  int _702;
  float4 _709;
  int _720;
  float4 _727;
  int _739;
  float4 _746;
  int _757;
  float4 _764;
  float _780;
  float _781;
  float _782;
  float _783;
  int _788;
  float _795;
  float _796;
  float _797;
  float _798;
  int _807;
  float _814;
  float _815;
  float _816;
  float _817;
  float _818;
  float _819;
  int _820;
  int _827;
  int _828;
  int _830;
  float4 _837;
  int _841;
  float4 _848;
  int _856;
  int _863;
  int _864;
  int _870;
  float4 _877;
  int _888;
  float4 _895;
  int _907;
  float4 _914;
  int _925;
  float4 _932;
  int _953;
  int _960;
  int _961;
  int _964;
  float4 _971;
  int _977;
  float4 _984;
  int _990;
  float4 _997;
  int _1010;
  float4 _1017;
  int _1023;
  float4 _1030;
  int _1036;
  float4 _1043;
  int _1080;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  bool _1092;
  int _1093;
  int _1100;
  int _1101;
  int _1102;
  int _1109;
  int _1110;
  int _1114;
  int _1118;
  int _1121;
  uint2 _1134;
  float4 _1143;
  float _1149;
  float _1150;
  float _1153;
  float _1154;
  int _1156;
  float4 _1163;
  int _1170;
  float4 _1177;
  int _1181;
  float4 _1188;
  float _1196;
  float _1197;
  int _1199;
  float4 _1206;
  int _1211;
  float4 _1218;
  int _1222;
  float4 _1229;
  int _1263;
  float _1270;
  float _1271;
  int _1272;
  int _1279;
  int _1280;
  float _1291;
  bool _1293;
  bool _1294;
  int _1296;
  float _1303;
  float _1304;
  float _1305;
  float _1306;
  int _1307;
  float _1314;
  float _1315;
  float _1316;
  float _1317;
  int _1318;
  float _1325;
  float _1326;
  int _1327;
  int _1334;
  int _1335;
  int _1336;
  float _1343;
  float _1344;
  int _1347;
  int _1354;
  int _1355;
  int _1356;
  int _1363;
  int _1364;
  int _1365;
  int _1372;
  int _1373;
  int _1379;
  float4 _1386;
  int _1397;
  float4 _1404;
  int _1416;
  float4 _1423;
  int _1434;
  float4 _1441;
  float _1457;
  int _1458;
  int _1462;
  int _1465;
  uint2 _1478;
  float4 _1487;
  float _1523;
  float _1526;
  float _1529;
  float _1532;
  int _1543;
  float4 _1550;
  int _1561;
  float4 _1568;
  int _1580;
  float4 _1587;
  int _1598;
  float4 _1605;
  float _1629;
  float _1632;
  int _1634;
  float4 _1641;
  int _1645;
  float4 _1652;
  int _1665;
  float _1672;
  float _1673;
  float _1675;
  int _1676;
  float _1683;
  float _1684;
  int _1685;
  int _1692;
  int _1693;
  bool _1697;
  bool _1699;
  int _1700;
  int _1707;
  int _1708;
  int _1709;
  int _1716;
  int _1717;
  int _1718;
  int _1725;
  int _1726;
  int _1727;
  int _1734;
  int _1735;
  float _1739;
  float _1740;
  int _1742;
  float4 _1749;
  int _1754;
  float4 _1761;
  int _1778;
  float4 _1785;
  int _1789;
  float4 _1796;
  int _1805;
  float4 _1812;
  int _1816;
  float4 _1823;
  int _1843;
  float4 _1850;
  int _1856;
  float4 _1863;
  int _1870;
  float4 _1877;
  int _1891;
  float4 _1898;
  int _1904;
  float4 _1911;
  int _1917;
  float4 _1924;
  int _1955;
  int _1959;
  int _1962;
  uint2 _1975;
  float4 _1984;
  float _2015;
  float _2029;
  float _2047;
  float _2064;
  float _2069;
  int _2079;
  float _2086;
  float _2087;
  float _2094;
  bool _2108;
  int _2109;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2122;
  float _2123;
  int _2124;
  int _2131;
  int _2132;
  int _2134;
  float4 _2141;
  int _2145;
  float4 _2152;
  int _2161;
  float _2168;
  float _2169;
  float _2170;
  float _2171;
  float _2172;
  float _2173;
  int _2174;
  int _2181;
  int _2182;
  int _2184;
  float4 _2191;
  int _2195;
  float4 _2202;
  bool _2220;
  bool _2230;
  float _2235;
  float _2236;
  float _2243;
  float _2244;
  float _2253;
  float _2257;
  int _2265;
  float _2272;
  float _2273;
  int _2274;
  float _2281;
  float _2282;
  int _2283;
  float _2290;
  float _2291;
  int _2292;
  int _2299;
  int _2300;
  int _2303;
  int _2310;
  int _2311;
  int _2313;
  int _2323;
  int _2336;
  int _2343;
  int _2344;
  int _2346;
  int _2356;
  int _2375;
  float _2382;
  float _2383;
  float _2384;
  int _2391;
  float _2398;
  float _2399;
  float _2403;
  float _2404;
  float _2405;
  float _2406;
  float _2407;
  float _2408;
  float _2409;
  float _2410;
  bool _2414;
  int _2417;
  float _2421;
  float _2430;
  float _2431;
  float _2448;
  float _2451;
  float _2467;
  float _2487;
  float _2488;
  float _2489;
  float _2502;
  float _2503;
  float _2504;
  bool _2507;
  float _2513;
  float _2528;
  float _2542;
  float _2543;
  float _2544;
  float _2546;
  float _2547;
  float _2548;
  float _2550;
  float _2551;
  float _2552;
  float _2554;
  float _2555;
  float _2556;
  float _2558;
  float _2559;
  float _2560;
  float _2572;
  int _2590;
  float _2593;
  float _2594;
  float _2595;
  float _2606;
  float _2617;
  float _2627;
  float _2628;
  int _2654;
  int _2655;
  int _2656;
  float _2657;
  int _2666;
  int _2668;
  int _2670;
  int _2672;
  float _2675;
  float _2677;
  float _2678;
  float _2700;
  float _2707;
  float _2711;
  float _2714;
  float _2715;
  float _2717;
  float _2718;
  float _2724;
  int _2730;
  float _2734;
  float _2746;
  float _2747;
  float _2748;
  float _2750;
  float _2752;
  float _2753;
  float4 _2758;
  int _2769;
  int _2776;
  int _2777;
  float _2782;
  float _2785;
  float _2788;
  float _2790;
  float _2796;
  float _2799;
  float _2802;
  float _2804;
  int _2819;
  float _2826;
  float _2827;
  int _2830;
  float _2837;
  float _2838;
  uint _2845;
  int _2846;
  float _2853;
  float _2854;
  int _2855;
  float _2862;
  float _2863;
  float _2865;
  int _2870;
  float _2877;
  float _2878;
  int _2879;
  float _2886;
  float _2887;
  bool _2893;
  float _2896;
  float _2899;
  float _2907;
  float _2908;
  int _2909;
  int _2916;
  int _2917;
  int _2922;
  float4 _2929;
  float _2939;
  int _2942;
  float4 _2949;
  float _2966;
  int _2967;
  float _2979;
  int _2994;
  float _2999;
  float4 _3018;
  float _3025;
  float _3026;
  float _3032;
  float _3040;
  float _3043;
  int _3055;
  bool _3060;
  float _3061;
  float _3069;
  float _3085;
  float _3086;
  float _3097;
  float _3104;
  float _3119;
  float4 _3124;
  float _3138;
  float _3142;
  float _3152;
  float _3159;
  float _3160;
  float _3161;
  int __loop_jump_target = -1;
  _33 = (SV_IsFrontFace != 0);
  float _82[4];
  float _83[4];
  float _84[4];
  float _85[4];
  float _86[4];
  float _87[4];
  float _88[4];
  float _89[4];
  float _90[4];
  float _91[4];
  float _92[4];
  float _93[4];
  float _94[4];
  float _95[4];
  float _96[4];
  float _97[4];
  float _98[4];
  float _99[4];
  if (((TEXCOORD_13.y & 2) == 0) && (!_33)) {
    if (true) discard;
  }
  _107 = _useOverdrawCounter;
  [branch]
  if (!(_107 == 0)) {
    __3__39__0__1__gpuEffectRenderCounterUAV.InterlockedAdd(0, 1, _111);
  }
  _113 = (uint)(SV_Position.x);
  _114 = (uint)(SV_Position.y);
  _115 = (float)((uint)((uint)(_113)));
  _116 = (float)((uint)((uint)(_114)));
  _118 = _offScreenParticleViewportRatio;
  _122 = _screenResolutionScale.x;
  _123 = _screenResolutionScale.y;
  _128 = _115 + 0.5f;
  _129 = _116 + 0.5f;
  _131 = _invRenderTargetAndViewportSize.x;
  _132 = _invRenderTargetAndViewportSize.y;
  _133 = _131 * _128;
  _134 = _132 * _129;
  _136 = _invRenderTargetAndViewportSize.z;
  _137 = _invRenderTargetAndViewportSize.w;
  _138 = _136 * _128;
  _139 = _137 * _129;
  _147 = _nearFarProj.x;
  _149 = _147 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)(_122 * (_115 / _118)))), ((int)((uint)(_123 * (_116 / _118)))), 0)))).x) & 16777215)))) * 5.960465e-08f));
  _150 = TEXCOORD_13.y & 458752;
  if (_150 == 0) {
    _154 = ((_149 - SV_Position.w) < 0.0f);
    if (_154) discard;
  }
  _157 = rsqrt(dot(float3(TEXCOORD_4.x, TEXCOORD_4.y, TEXCOORD_4.z), float3(TEXCOORD_4.x, TEXCOORD_4.y, TEXCOORD_4.z)));  // [sem: invLength]
  _159 = -0.0f - (TEXCOORD_4.x * _157);
  _161 = -0.0f - (TEXCOORD_4.y * _157);
  _163 = -0.0f - (TEXCOORD_4.z * _157);
  _164 = float(TEXCOORD_5.x);
  _165 = float(TEXCOORD_5.y);
  _169 = (!(TEXCOORD_1.x == TEXCOORD_1.z)) || (!(TEXCOORD_1.y == TEXCOORD_1.w));
  _173 = select(_33, (half)(TEXCOORD_9.x), ((half)(-0.0h - (half)(TEXCOORD_9.x))));
  _174 = select(_33, (half)(TEXCOORD_9.y), ((half)(-0.0h - (half)(TEXCOORD_9.y))));
  _175 = select(_33, (half)(TEXCOORD_9.z), ((half)(-0.0h - (half)(TEXCOORD_9.z))));
  _177 = rsqrt((half)(dot(half3(_173, _174, _175), half3(_173, _174, _175))));  // [sem: invLength]
  // [sem: invLength]
  _185 = rsqrt((half)(dot(half3((half)(TEXCOORD_10.x), (half)(TEXCOORD_10.y), (half)(TEXCOORD_10.z)), half3((half)(TEXCOORD_10.x), (half)(TEXCOORD_10.y), (half)(TEXCOORD_10.z)))));
  _189 = float(_185 * (half)(TEXCOORD_10.x));
  _190 = float(_185 * (half)(TEXCOORD_10.y));
  _191 = float(_185 * (half)(TEXCOORD_10.z));
  // [sem: invLength]
  _193 = rsqrt((half)(dot(half3((half)(TEXCOORD_11.x), (half)(TEXCOORD_11.y), (half)(TEXCOORD_11.z)), half3((half)(TEXCOORD_11.x), (half)(TEXCOORD_11.y), (half)(TEXCOORD_11.z)))));
  _197 = float(_193 * (half)(TEXCOORD_11.x));
  _198 = float(_193 * (half)(TEXCOORD_11.y));
  _199 = float(_193 * (half)(TEXCOORD_11.z));
  _203 = select((abs(TEXCOORD_3.w + -1.0f) < 0.0001f), 1.0f, TEXCOORD_3.w);
  _204 = TEXCOORD_13.y & 65536;
  _206 = select((_204 != 0), 0.0f, TEXCOORD_2.w);
  _207 = (uint)((uint)(TEXCOORD_23.y)) >> 16;
  _208 = TEXCOORD_23.y & 65535;
  if ((_207 == 6) || ((_207 & 65531) == 0)) {
    _214 = WaveReadLaneFirst(TEXCOORD_23.x);
    _221 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_214 < (uint)65000), _214, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(TEXCOORD_2.x, TEXCOORD_2.y));
    if (!(_208 == 3)) {
      if (_208 == 1) {
        _229 = _noiseScaleFire;
        _237 = _229;
      } else {
        if (_208 == 2) {
          _233 = _noiseScaleSmoke;
          _237 = _233;
        } else {
          _235 = _noiseScale;
          _237 = _235;
        }
      }
    } else {
      _237 = 0.0f;
    }
    _240 = (TEXCOORD_2.x * 2.0f) + -1.0f;
    _241 = (TEXCOORD_2.y * 2.0f) + -1.0f;
    _250 = (_221.x * 2.0f) + -0.99607843f;
    _251 = (_221.y * 2.0f) + -0.99607843f;
    _253 = _globalNoiseOffset.x;
    _254 = _globalNoiseOffset.y;
    _267 = (_237 * 0.16f) * exp2(log2(saturate(1.0f - sqrt((_241 * _241) + (_240 * _240)))) * 0.5f);
    _274 = (((((_253 * _250) + _253) * 0.5f) + _250) * _267) / ((float)((uint)((uint)((int)max((uint)(1), (uint)(TEXCOORD_13.z))))));
    _275 = (((((_254 * _251) + _254) * 0.5f) + _251) * _267) / ((float)((uint)((uint)((int)max((uint)(1), (uint)(TEXCOORD_13.w))))));
    _281 = (TEXCOORD_1.x - _274);
    _282 = (TEXCOORD_1.y - _275);
    _283 = (TEXCOORD_1.z - _274);
    _284 = (TEXCOORD_1.w - _275);
  } else {
    _281 = TEXCOORD_1.x;
    _282 = TEXCOORD_1.y;
    _283 = TEXCOORD_1.z;
    _284 = TEXCOORD_1.w;
  }
  _285 = (uint)(TEXCOORD_14.w);
  _286 = (uint)(TEXCOORD_15.w);
  _287 = (int)(uint)(_169);
  _288 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _295 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_288 < (uint)170000), _288, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
  _296 = WaveReadLaneFirst(_295);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _297 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _304 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_297 < (uint)170000), _297, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags2;
  _305 = WaveReadLaneFirst(_304);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _309 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _316 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_309 < (uint)170000), _309, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._clampToBorder;
  _317 = WaveReadLaneFirst(_316);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _318 = max(_317, select(((_296 & 3) != 0), 0.005f, 0.0f));
  if (_318 > 0.0f) {
    bool __defer_320_329 = false;
    if (((TEXCOORD_2.x < _318) || (TEXCOORD_2.y < _318)) || ((!((TEXCOORD_2.x < _318) || (TEXCOORD_2.y < _318))) && (((1.0f - _318) < TEXCOORD_2.x) || ((1.0f - _318) < TEXCOORD_2.y)))) {
      __defer_320_329 = true;
    } else {
    }
    if (__defer_320_329) {
      if (true) discard;
    }
  }
  if (!((_305 & 128) == 0)) {
    _339 = sqrt(((TEXCOORD_4.y * TEXCOORD_4.y) + (TEXCOORD_4.x * TEXCOORD_4.x)) + (TEXCOORD_4.z * TEXCOORD_4.z));
    if (!(_339 == 0.0f)) {
      _346 = (TEXCOORD_4.x / _339);
      _347 = (TEXCOORD_4.y / _339);
      _348 = (TEXCOORD_4.z / _339);
    } else {
      _346 = TEXCOORD_4.x;
      _347 = TEXCOORD_4.y;
      _348 = TEXCOORD_4.z;
    }
    _351 = _isAirPocketRendered;
    _352 = (_351 == 0);
    if (!_352) {
      _357 = _airPocketDepthFieldSize.z;
      _358 = _airPocketDepthFieldSize.w;
      _361 = (_357 * (TEXCOORD_4.x - _346)) + 0.5f;
      _362 = 0.5f - (_358 * (TEXCOORD_4.z - _348));
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _365 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_361, _362), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _368 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_361, _362), 0.0f);
      _371 = _viewPos.y;
      _373 = _airPocketDepthMinMax.z;
      _374 = _airPocketDepthMinMax.y;
      _375 = _airPocketDepthMinMax.x;
      _376 = _374 - _375;
      _379 = (_373 + _371) - _375;
      _388 = select((_365.x < 1.0f), (_379 - (_376 * _365.x)), -10000.0f);
      _389 = select((_368.x < 1.0f), (_379 - (_376 * _368.x)), -10000.0f);
    } else {
      _388 = -10000.0f;
      _389 = -10000.0f;
    }
    _391 = _viewPos.y;
    _392 = _391 + (TEXCOORD_4.y - _347);
    if ((_392 < _388) && (_392 >= _389)) {
      _436 = 0.0f;
    } else {
      if (!_352) {
        _399 = _airPocketDepthFieldSize.z;
        _400 = _airPocketDepthFieldSize.w;
        _403 = (_399 * TEXCOORD_4.x) + 0.5f;
        _404 = 0.5f - (_400 * TEXCOORD_4.z);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _407 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_403, _404), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _410 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_403, _404), 0.0f);
        _413 = _airPocketDepthMinMax.z;
        _414 = _airPocketDepthMinMax.y;
        _415 = _airPocketDepthMinMax.x;
        _416 = _414 - _415;
        _419 = (_413 + _391) - _415;
        _428 = select((_407.x < 1.0f), (_419 - (_416 * _407.x)), -10000.0f);
        _429 = select((_410.x < 1.0f), (_419 - (_416 * _410.x)), -10000.0f);
      } else {
        _428 = -10000.0f;
        _429 = -10000.0f;
      }
      _430 = _391 + TEXCOORD_4.y;
      if ((_430 < _428) && (_430 >= _429)) {
        _436 = 0.0f;
      } else {
        _436 = _203;
      }
    }
  } else {
    _436 = _203;
  }
  _438 = ((_296 & 32) != 0);
  _442 = ((_296 & 128) != 0);
  _444 = ((_305 & 16) != 0);
  _445 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _452 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_445 < (uint)170000), _445, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrength;
  _453 = WaveReadLaneFirst(_452);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (((_296 & 131072) != 0) && (!(_453 == 0.0f))) {
    _459 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _466 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_459 < (uint)170000), _459, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrength;
    _467 = WaveReadLaneFirst(_466);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _468 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _475 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_468 < (uint)170000), _468, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureOpticalFlow;
    _476 = WaveReadLaneFirst(_475);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _477 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _484 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_477 < (uint)170000), _477, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._opticalFlowStrengthSpline;
    _485 = WaveReadLaneFirst(_484);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _486 = _485 & 128;
    if (!(_486 == 0)) {
      _490 = _splinePresetTextureIndex;
      _492 = _490;
    } else {
      _492 = _286;
    }
    _493 = _485 & 127;
    if ((_493 != 127) && (_492 != -1)) {
      __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_492 < (uint)65000), _492, 0))) + (uint)(0))))].GetDimensions(_506.x, _506.y);
      _518 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_492 < (uint)65000), _492, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD_15.z * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_493)) + (uint)((uint)(select((_486 != 0), 0, _285)))))) + 0.5f) / ((float)((uint)(_506.y))))), 0.0f))).x);
    } else {
      _518 = 1.0f;
    }
    _519 = _518 * _467;
    if (_438) {
      _521 = WaveReadLaneFirst(_476);
      _528 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_521 < (uint)65000), _521, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_281, _282));
      _543 = _528.x;
      _544 = _528.y;
    } else {
      _532 = WaveReadLaneFirst(_476);
      _539 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_532 < (uint)65000), _532, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_281, _282));
      _543 = _539.x;
      _544 = _539.y;
    }
    _549 = _519 * TEXCOORD_2.z;
    _552 = _281 - (((_543 * 2.0f) + -0.99607843f) * _549);
    _553 = _282 - (((_544 * 2.0f) + -0.99607843f) * _549);
    if (!(TEXCOORD_2.z == 0.0f)) {
      if (_438) {
        _557 = WaveReadLaneFirst(_476);
        _564 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_557 < (uint)65000), _557, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_283, _284));
        _579 = _564.x;
        _580 = _564.y;
      } else {
        _568 = WaveReadLaneFirst(_476);
        _575 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_568 < (uint)65000), _568, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_283, _284));
        _579 = _575.x;
        _580 = _575.y;
      }
      _586 = _519 * (1.0f - TEXCOORD_2.z);
      _592 = _552;
      _593 = _553;
      _594 = ((((_579 * 2.0f) + -0.99607843f) * _586) + _283);
      _595 = ((((_580 * 2.0f) + -0.99607843f) * _586) + _284);
    } else {
      _592 = _552;
      _593 = _553;
      _594 = _283;
      _595 = _284;
    }
  } else {
    _592 = _281;
    _593 = _282;
    _594 = _283;
    _595 = _284;
  }
  _596 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _603 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_596 < (uint)170000), _596, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._selfDistortionIntensity;
  _604 = WaveReadLaneFirst(_603);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (((_296 & 8192) != 0) && (_604 > 0.0f)) {
    _610 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _617 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_610 < (uint)170000), _610, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDistortion;
    _618 = WaveReadLaneFirst(_617);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if ((_296 & 16384) == 0) {
      _632 = WaveReadLaneFirst(_618);
      _639 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_632 < (uint)65000), _632, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_164, _165));
      _644 = _639.x;
      _645 = _639.y;
      _646 = _639.w;
    } else {
      _620 = WaveReadLaneFirst(_618);
      _627 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_620 < (uint)65000), _620, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_164, _165));
      _644 = _627.x;
      _645 = _627.y;
      _646 = _627.w;
    }
    _651 = _646 * float(TEXCOORD_5.w);
    _652 = _651 * ((_644 * 2.0f) + -0.99607843f);
    _653 = _651 * ((_645 * 2.0f) + -0.99607843f);
    _659 = (_592 - _652);
    _660 = (_593 - _653);
    _661 = (_594 - _652);
    _662 = (_595 - _653);
  } else {
    _659 = _592;
    _660 = _593;
    _661 = _594;
    _662 = _595;
  }
  _663 = _659 * 2.0f;
  _664 = _660 * 2.0f;
  _665 = _661 * 2.0f;
  _666 = _662 * 2.0f;
  _671 = (int)(select((_660 >= 0.5f), 2, 0)) | (int)((int)(uint)((int)(_659 >= 0.5f)));
  _676 = (int)(select((_662 >= 0.5f), 2, 0)) | (int)((int)(uint)((int)(_661 >= 0.5f)));
  if (!((_296 & 4) == 0)) {
    _682 = (_287 != 0);
    _683 = _682 && ((_296 & 268435456) != 0);
    if (_682 && ((_296 & 1) != 0)) {
      _688 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _695 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_688 < (uint)170000), _688, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureBase;
      _696 = WaveReadLaneFirst(_695);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_444) {
        _702 = WaveReadLaneFirst(_696);
        _709 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_702 < (uint)65000), _702, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_663, _664), -1.0f, int2(0, 0));
        _96[0] = _709.x;
        _96[1] = _709.y;
        _96[2] = _709.z;
        _96[3] = _709.w;
        _720 = WaveReadLaneFirst(_696);
        _727 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_720 < (uint)65000), _720, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_665, _666), -1.0f, int2(0, 0));
        _97[0] = _727.x;
        _97[1] = _727.y;
        _97[2] = _727.z;
        _97[3] = _727.w;
        _776 = (_96[min((uint)(_671), 3u)]);
        _777 = (_97[min((uint)(_676), 3u)]);
      } else {
        _739 = WaveReadLaneFirst(_696);
        _746 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_739 < (uint)65000), _739, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_663, _664), -1.0f, int2(0, 0));
        _98[0] = _746.x;
        _98[1] = _746.y;
        _98[2] = _746.z;
        _98[3] = _746.w;
        _757 = WaveReadLaneFirst(_696);
        _764 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_757 < (uint)65000), _757, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_665, _666), -1.0f, int2(0, 0));
        _99[0] = _764.x;
        _99[1] = _764.y;
        _99[2] = _764.z;
        _99[3] = _764.w;
        _776 = (_98[min((uint)(_671), 3u)]);
        _777 = (_99[min((uint)(_676), 3u)]);
      }
      _780 = ((_777 - _776) * TEXCOORD_2.z) + _776;
      _781 = _780 * TEXCOORD_3.x;
      _782 = _780 * TEXCOORD_3.y;
      _783 = _780 * TEXCOORD_3.z;
      if (!((_296 & 256) == 0)) {
        if (_683) {
          _788 = WaveReadLaneFirst(TEXCOORD_13.x);
          // [sem: bindlessParameters_EffectUberStandard_load]
          _795 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_788 < (uint)170000), _788, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskScale.x;
          // [sem: bindlessParameters_EffectUberStandard_load]
          _796 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_788 < (uint)170000), _788, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskScale.y;
          _797 = WaveReadLaneFirst(_795);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          _798 = WaveReadLaneFirst(_796);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          _807 = WaveReadLaneFirst(TEXCOORD_13.x);
          // [sem: bindlessParameters_EffectUberStandard_load]
          _814 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_807 < (uint)170000), _807, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.x;
          // [sem: bindlessParameters_EffectUberStandard_load]
          _815 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_807 < (uint)170000), _807, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.y;
          _816 = WaveReadLaneFirst(_814);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          _817 = WaveReadLaneFirst(_815);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          _818 = (((TEXCOORD_2.x / _797) + 0.5f) - (0.5f / _797)) + _816;
          _819 = (((TEXCOORD_2.y / _798) + 0.5f) - (0.5f / _798)) + _817;
          _820 = WaveReadLaneFirst(TEXCOORD_13.x);
          // [sem: bindlessParameters_EffectUberStandard_load]
          _827 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_820 < (uint)170000), _820, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
          _828 = WaveReadLaneFirst(_827);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          if (_444) {
            _830 = WaveReadLaneFirst(_828);
            _837 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_830 < (uint)65000), _830, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_818, _819));
            _852 = _837.x;
            _853 = _837.w;
          } else {
            _841 = WaveReadLaneFirst(_828);
            _848 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_841 < (uint)65000), _841, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_818, _819));
            _852 = _848.x;
            _853 = _848.w;
          }
          _1252 = min(_852, _853);  // [sem: blended]
          _1253 = _781;
          _1254 = _782;
          _1255 = _783;
          _1256 = _436;
        } else {
          _856 = WaveReadLaneFirst(TEXCOORD_13.x);
          // [sem: bindlessParameters_EffectUberStandard_load]
          _863 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_856 < (uint)170000), _856, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
          _864 = WaveReadLaneFirst(_863);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          if (_444) {
            _870 = WaveReadLaneFirst(_864);
            _877 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_870 < (uint)65000), _870, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_663, _664), -1.0f, int2(0, 0));
            _92[0] = _877.x;
            _92[1] = _877.y;
            _92[2] = _877.z;
            _92[3] = _877.w;
            _888 = WaveReadLaneFirst(_864);
            _895 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_888 < (uint)65000), _888, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_665, _666), -1.0f, int2(0, 0));
            _93[0] = _895.x;
            _93[1] = _895.y;
            _93[2] = _895.z;
            _93[3] = _895.w;
            _944 = (_92[min((uint)(_671), 3u)]);
            _945 = (_93[min((uint)(_676), 3u)]);
          } else {
            _907 = WaveReadLaneFirst(_864);
            _914 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_907 < (uint)65000), _907, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_663, _664), -1.0f, int2(0, 0));
            _94[0] = _914.x;
            _94[1] = _914.y;
            _94[2] = _914.z;
            _94[3] = _914.w;
            _925 = WaveReadLaneFirst(_864);
            _932 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_925 < (uint)65000), _925, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_665, _666), -1.0f, int2(0, 0));
            _95[0] = _932.x;
            _95[1] = _932.y;
            _95[2] = _932.z;
            _95[3] = _932.w;
            _944 = (_94[min((uint)(_671), 3u)]);
            _945 = (_95[min((uint)(_676), 3u)]);
          }
          _1252 = (lerp(_944, _945, TEXCOORD_2.z));  // [sem: blended]
          _1253 = _781;
          _1254 = _782;
          _1255 = _783;
          _1256 = _436;
        }
      } else {
        _1252 = 1.0f;  // [sem: blended]
        _1253 = _781;
        _1254 = _782;
        _1255 = _783;
        _1256 = _436;
      }
    } else {
      _953 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _960 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_953 < (uint)170000), _953, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureBase;
      _961 = WaveReadLaneFirst(_960);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_444) {
        _990 = WaveReadLaneFirst(_961);
        _997 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_990 < (uint)65000), _990, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_659, _660));
        _1003 = _997.x;
        _1004 = _997.y;
        _1005 = _997.z;
        _1006 = _997.w;
      } else {
        if (_438) {
          _964 = WaveReadLaneFirst(_961);
          _971 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_964 < (uint)65000), _964, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_659, _660));
          _1003 = _971.x;
          _1004 = _971.y;
          _1005 = _971.z;
          _1006 = _971.w;
        } else {
          _977 = WaveReadLaneFirst(_961);
          _984 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_977 < (uint)65000), _977, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_659, _660));
          _1003 = _984.x;
          _1004 = _984.y;
          _1005 = _984.z;
          _1006 = _984.w;
        }
      }
      if (!(_287 == 0)) {
        if (_444) {
          _1036 = WaveReadLaneFirst(_961);
          _1043 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1036 < (uint)65000), _1036, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_661, _662));
          _1049 = _1043.x;
          _1050 = _1043.y;
          _1051 = _1043.z;
          _1052 = _1043.w;
        } else {
          if (_438) {
            _1010 = WaveReadLaneFirst(_961);
            _1017 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1010 < (uint)65000), _1010, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_661, _662));
            _1049 = _1017.x;
            _1050 = _1017.y;
            _1051 = _1017.z;
            _1052 = _1017.w;
          } else {
            _1023 = WaveReadLaneFirst(_961);
            _1030 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1023 < (uint)65000), _1023, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_661, _662));
            _1049 = _1030.x;
            _1050 = _1030.y;
            _1051 = _1030.z;
            _1052 = _1030.w;
          }
        }
        _1066 = (lerp(_1003, _1049, TEXCOORD_2.z));  // [sem: blended]
        _1067 = (lerp(_1004, _1050, TEXCOORD_2.z));  // [sem: blended]
        _1068 = (lerp(_1005, _1051, TEXCOORD_2.z));  // [sem: blended]
        _1069 = (lerp(_1006, _1052, TEXCOORD_2.z));  // [sem: blended]
      } else {
        _1066 = _1003;  // [sem: blended]
        _1067 = _1004;  // [sem: blended]
        _1068 = _1005;  // [sem: blended]
        _1069 = _1006;  // [sem: blended]
      }
      if (!((_296 & 524288) == 0)) {
        _1073 = max(0.0001f, _1069);
      } else {
        _1073 = 1.0f;
      }
      if (!((_296 & 256) == 0)) {
        _1080 = WaveReadLaneFirst(TEXCOORD_13.x);
        // [sem: bindlessParameters_EffectUberStandard_load]
        _1087 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1080 < (uint)170000), _1080, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.x;
        // [sem: bindlessParameters_EffectUberStandard_load]
        _1088 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1080 < (uint)170000), _1080, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.y;
        _1089 = WaveReadLaneFirst(_1087);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
        _1090 = WaveReadLaneFirst(_1088);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
        _1092 = ((_296 & 1048576) != 0);
        _1093 = WaveReadLaneFirst(TEXCOORD_13.x);
        // [sem: bindlessParameters_EffectUberStandard_load]
        _1100 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1093 < (uint)170000), _1093, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
        _1101 = WaveReadLaneFirst(_1100);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
        _1102 = WaveReadLaneFirst(TEXCOORD_13.x);
        // [sem: bindlessParameters_EffectUberStandard_load]
        _1109 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1102 < (uint)170000), _1102, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffsetSpline;
        _1110 = WaveReadLaneFirst(_1109);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
        if (!_683) {
          _1114 = _1110 & 128;
          if (!(_1114 == 0)) {
            _1118 = _splinePresetTextureIndex;
            _1120 = _1118;
          } else {
            _1120 = _286;
          }
          _1121 = _1110 & 127;
          if ((_1121 != 127) && (_1120 != -1)) {
            __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1120 < (uint)65000), _1120, 0))) + (uint)(0))))].GetDimensions(_1134.x, _1134.y);
            _1143 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1120 < (uint)65000), _1120, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD_15.z * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_1121)) + (uint)((uint)(select((_1114 != 0), 0, _285)))))) + 0.5f) / ((float)((uint)(_1134.y))))), 0.0f);
            _1147 = _1143.x;
            _1148 = _1143.y;
          } else {
            _1147 = 1.0f;
            _1148 = 1.0f;
          }
        } else {
          _1147 = 1.0f;
          _1148 = 1.0f;
        }
        _1149 = _1147 * select(_683, 0.0f, _1089);
        _1150 = _1148 * select(_683, 0.0f, _1090);
        _1153 = _1149 + select(_1092, _659, TEXCOORD_2.x);
        _1154 = _1150 + select(_1092, _660, TEXCOORD_2.y);
        if (_444) {
          _1156 = WaveReadLaneFirst(_1101);
          _1163 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1156 < (uint)65000), _1156, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_1153, _1154));
          _1192 = _1163.x;
          _1193 = _1163.w;
        } else {
          if ((_296 & 1048608) == 1048608) {
            _1170 = WaveReadLaneFirst(_1101);
            _1177 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1170 < (uint)65000), _1170, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1153, _1154));
            _1192 = _1177.x;
            _1193 = _1177.w;
          } else {
            _1181 = WaveReadLaneFirst(_1101);
            _1188 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1181 < (uint)65000), _1181, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1153, _1154));
            _1192 = _1188.x;
            _1193 = _1188.w;
          }
        }
        if (_682 && _1092) {
          _1196 = _1149 + _661;
          _1197 = _1150 + _662;
          if (_444) {
            _1199 = WaveReadLaneFirst(_1101);
            _1206 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1199 < (uint)65000), _1199, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_1196, _1197));
            _1233 = _1206.x;
            _1234 = _1206.w;
          } else {
            if (_438) {
              _1211 = WaveReadLaneFirst(_1101);
              _1218 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1211 < (uint)65000), _1211, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1196, _1197));
              _1233 = _1218.x;
              _1234 = _1218.w;
            } else {
              _1222 = WaveReadLaneFirst(_1101);
              _1229 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1222 < (uint)65000), _1222, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1196, _1197));
              _1233 = _1229.x;
              _1234 = _1229.w;
            }
          }
          _1242 = (lerp(_1192, _1233, TEXCOORD_2.z));  // [sem: blended]
          _1243 = (lerp(_1193, _1234, TEXCOORD_2.z));  // [sem: blended]
        } else {
          _1242 = _1192;  // [sem: blended]
          _1243 = _1193;  // [sem: blended]
        }
        _1246 = min(_1242, _1243);
      } else {
        _1246 = 1.0f;
      }
      _1252 = _1246;  // [sem: blended]
      _1253 = ((_1066 / _1073) * TEXCOORD_3.x);
      _1254 = ((_1067 / _1073) * TEXCOORD_3.y);
      _1255 = ((_1068 / _1073) * TEXCOORD_3.z);
      _1256 = (_1069 * _436);
    }
    _1259 = _1253;
    _1260 = _1254;
    _1261 = _1255;
    _1262 = (_1256 * _1252);
  } else {
    _1259 = TEXCOORD_3.x;
    _1260 = TEXCOORD_3.y;
    _1261 = TEXCOORD_3.z;
    _1262 = _436;
  }
  _1263 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1270 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1263 < (uint)170000), _1263, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._transmission;
  _1271 = WaveReadLaneFirst(_1270);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _1272 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _1279 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1272 < (uint)170000), _1272, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureEmissive;
  _1280 = WaveReadLaneFirst(_1279);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!((_296 & 64) == 0)) {
    _1291 = (__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(_1280)) + (uint)(0)))].CalculateLevelOfDetail(__0__4__0__0__g_staticBilinearWrap, float2(_659, _660))) * 0.5f;
    _1293 = ((_296 & 1048576) != 0);
    _1294 = (_287 != 0);
    if ((_296 & 2) == 0) {
      _1665 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1672 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1665 < (uint)170000), _1665, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._emissiveIntensityExponent;
      _1673 = WaveReadLaneFirst(_1672);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1675 = max(1.5f, (_1673 - _1291));
      _1676 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1683 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1676 < (uint)170000), _1676, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureBrightness;
      _1684 = WaveReadLaneFirst(_1683);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1685 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1692 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1685 < (uint)170000), _1685, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColor;
      _1693 = WaveReadLaneFirst(_1692);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1697 = ((_296 & 262144) != 0);
      _1699 = ((_296 & 512) != 0);
      _1700 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1707 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1700 < (uint)170000), _1700, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
      _1708 = WaveReadLaneFirst(_1707);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1709 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1716 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1709 < (uint)170000), _1709, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureTemperature;
      _1717 = WaveReadLaneFirst(_1716);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1718 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1725 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1718 < (uint)170000), _1718, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureEmissive;
      _1726 = WaveReadLaneFirst(_1725);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1727 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1734 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1727 < (uint)170000), _1727, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColorSpline;
      _1735 = WaveReadLaneFirst(_1734);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      bool __defer_1664_1868 = false;
      bool __defer_1664_1840 = false;
      if ((_296 & 536871168) == 536871168) {
        _1739 = select(_1293, _659, TEXCOORD_2.x);
        _1740 = select(_1293, _660, TEXCOORD_2.y);
        if (_444) {
          _1742 = WaveReadLaneFirst(_1708);
          _1749 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1742 < (uint)65000), _1742, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_1739, _1740));
          if (_1294 && _1293) {
            _1754 = WaveReadLaneFirst(_1708);
            _1761 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1754 < (uint)65000), _1754, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_661, _662));
            _1771 = (lerp(_1749.x, _1761.x, TEXCOORD_2.z));  // [sem: blended]
            _1772 = (lerp(_1749.w, _1761.w, TEXCOORD_2.z));  // [sem: blended]
          } else {
            _1771 = _1749.x;  // [sem: blended]
            _1772 = _1749.w;  // [sem: blended]
          }
          _1869 = min(_1771, _1772);
          __defer_1664_1868 = true;
        } else {
          if ((_296 & 1048704) == 1048704) {
            _1778 = WaveReadLaneFirst(_1708);
            _1785 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1778 < (uint)65000), _1778, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_1739, _1740));
            _1800 = _1785.x;
            _1801 = _1785.w;
          } else {
            _1789 = WaveReadLaneFirst(_1708);
            _1796 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1789 < (uint)65000), _1789, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1739, _1740));
            _1800 = _1796.x;
            _1801 = _1796.w;
          }
          if (_1294 && _1293) {
            if (_442) {
              _1805 = WaveReadLaneFirst(_1708);
              _1812 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1805 < (uint)65000), _1805, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_661, _662));
              _1827 = _1812.x;
              _1828 = _1812.w;
            } else {
              _1816 = WaveReadLaneFirst(_1708);
              _1823 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1816 < (uint)65000), _1816, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_661, _662));
              _1827 = _1823.x;
              _1828 = _1823.w;
            }
            _1836 = (lerp(_1800, _1827, TEXCOORD_2.z));  // [sem: blended]
            _1837 = (lerp(_1801, _1828, TEXCOORD_2.z));  // [sem: blended]
          } else {
            _1836 = _1800;  // [sem: blended]
            _1837 = _1801;  // [sem: blended]
          }
          _1841 = min(_1836, _1837);
          __defer_1664_1840 = true;
        }
      } else {
        if (_444) {
          _1869 = 1.0f;
          __defer_1664_1868 = true;
        } else {
          _1841 = 1.0f;
          __defer_1664_1840 = true;
        }
      }
      if (__defer_1664_1840) {
        if (_442) {
          _1843 = WaveReadLaneFirst(_1726);
          _1850 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1843 < (uint)65000), _1843, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_659, _660));
          _1883 = _1841;
          _1884 = _1850.x;
          _1885 = _1850.y;
          _1886 = _1850.z;
          _1887 = _1850.w;
        } else {
          _1856 = WaveReadLaneFirst(_1726);
          _1863 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1856 < (uint)65000), _1856, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_659, _660));
          _1883 = _1841;
          _1884 = _1863.x;
          _1885 = _1863.y;
          _1886 = _1863.z;
          _1887 = _1863.w;
        }
      }
      if (__defer_1664_1868) {
        _1870 = WaveReadLaneFirst(_1726);
        _1877 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1870 < (uint)65000), _1870, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_659, _660));
        _1883 = _1869;
        _1884 = _1877.x;
        _1885 = _1877.y;
        _1886 = _1877.z;
        _1887 = _1877.w;
      }
      if (_1294) {
        if (_444) {
          _1917 = WaveReadLaneFirst(_1726);
          _1924 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1917 < (uint)65000), _1917, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_661, _662));
          _1930 = _1924.x;
          _1931 = _1924.y;
          _1932 = _1924.z;
          _1933 = _1924.w;
        } else {
          if (_442) {
            _1891 = WaveReadLaneFirst(_1726);
            _1898 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1891 < (uint)65000), _1891, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_661, _662));
            _1930 = _1898.x;
            _1931 = _1898.y;
            _1932 = _1898.z;
            _1933 = _1898.w;
          } else {
            _1904 = WaveReadLaneFirst(_1726);
            _1911 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1904 < (uint)65000), _1904, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_661, _662));
            _1930 = _1911.x;
            _1931 = _1911.y;
            _1932 = _1911.z;
            _1933 = _1911.w;
          }
        }
        _1947 = (lerp(_1884, _1930, TEXCOORD_2.z));  // [sem: blended]
        _1948 = (lerp(_1885, _1931, TEXCOORD_2.z));  // [sem: blended]
        _1949 = (lerp(_1886, _1932, TEXCOORD_2.z));  // [sem: blended]
        _1950 = (lerp(_1887, _1933, TEXCOORD_2.z));  // [sem: blended]
      } else {
        _1947 = _1884;  // [sem: blended]
        _1948 = _1885;  // [sem: blended]
        _1949 = _1886;  // [sem: blended]
        _1950 = _1887;  // [sem: blended]
      }
      if (!((_296 & 33554432) == 0)) {
        _1955 = _1735 & 128;
        if (!(_1955 == 0)) {
          _1959 = _splinePresetTextureIndex;
          _1961 = _1959;
        } else {
          _1961 = _286;
        }
        _1962 = _1735 & 127;
        if ((_1962 != 127) && (_1961 != -1)) {
          __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1961 < (uint)65000), _1961, 0))) + (uint)(0))))].GetDimensions(_1975.x, _1975.y);
          _1984 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1961 < (uint)65000), _1961, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_1947 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_1962)) + (uint)((uint)(select((_1955 != 0), 0, _285)))))) + 0.5f) / ((float)((uint)(_1975.y))))), 0.0f);
          _1990 = _1984.x;
          _1991 = _1984.y;
          _1992 = _1984.z;
          _1993 = _1984.w;
        } else {
          _1990 = 1.0f;
          _1991 = 1.0f;
          _1992 = 1.0f;
          _1993 = 1.0f;
        }
        _2015 = (_1684 * _1684) * _1993;
        _2026 = (((_1990 * TEXCOORD_6.x) * _2015) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_1693)) >> 16) & 255)))) * 0.003921569f) * 2.2f));
        _2027 = (((_1991 * TEXCOORD_6.y) * _2015) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_1693)) >> 8) & 255)))) * 0.003921569f) * 2.2f));
        _2028 = (((_1992 * TEXCOORD_6.z) * _2015) * exp2(log2(((float)((uint)((uint)(_1693 & 255)))) * 0.003921569f) * 2.2f));
      } else {
        _2026 = TEXCOORD_6.x;
        _2027 = TEXCOORD_6.y;
        _2028 = TEXCOORD_6.z;
      }
      _2029 = select(_1697, _1675, 1.0f);
      _2047 = saturate(exp2(log2(select(_1699, 1.0f, _1950)) * select(_1697, 1.0f, _1675))) * _1883;
      _2055 = ((saturate(pow(_1947, _2029)) * _2026) * _2047);
      _2056 = ((saturate(exp2(log2(select(_1699, _1947, _1948)) * _2029)) * _2027) * _2047);
      _2057 = ((saturate(exp2(log2(select(_1699, _1947, _1949)) * _2029)) * _2028) * _2047);
      _2058 = _1675;
    } else {
      _1296 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1303 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1296 < (uint)170000), _1296, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.x;
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1304 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1296 < (uint)170000), _1296, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskOffset.y;
      _1305 = WaveReadLaneFirst(_1303);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1306 = WaveReadLaneFirst(_1304);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1307 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1314 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1307 < (uint)170000), _1307, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskScale.x;
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1315 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1307 < (uint)170000), _1307, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMaskScale.y;
      _1316 = WaveReadLaneFirst(_1314);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1317 = WaveReadLaneFirst(_1315);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1318 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1325 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1318 < (uint)170000), _1318, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureBrightness;
      _1326 = WaveReadLaneFirst(_1325);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1327 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1334 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1327 < (uint)170000), _1327, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColor;
      _1335 = WaveReadLaneFirst(_1334);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1336 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1343 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1336 < (uint)170000), _1336, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._emissiveIntensityExponent;
      _1344 = WaveReadLaneFirst(_1343);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1347 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1354 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1347 < (uint)170000), _1347, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
      _1355 = WaveReadLaneFirst(_1354);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1356 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1363 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1356 < (uint)170000), _1356, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureEmissive;
      _1364 = WaveReadLaneFirst(_1363);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _1365 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _1372 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_1365 < (uint)170000), _1365, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._temperatureColorSpline;
      _1373 = WaveReadLaneFirst(_1372);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_444) {
        _1379 = WaveReadLaneFirst(_1364);
        _1386 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1379 < (uint)65000), _1379, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_663, _664), -1.0f, int2(0, 0));
        _88[0] = _1386.x;
        _88[1] = _1386.y;
        _88[2] = _1386.z;
        _88[3] = _1386.w;
        _1397 = WaveReadLaneFirst(_1364);
        _1404 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1397 < (uint)65000), _1397, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_665, _666), -1.0f, int2(0, 0));
        _89[0] = _1404.x;
        _89[1] = _1404.y;
        _89[2] = _1404.z;
        _89[3] = _1404.w;
        _1453 = (_88[min((uint)(_671), 3u)]);
        _1454 = (_89[min((uint)(_676), 3u)]);
      } else {
        _1416 = WaveReadLaneFirst(_1364);
        _1423 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1416 < (uint)65000), _1416, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_663, _664), -1.0f, int2(0, 0));
        _90[0] = _1423.x;
        _90[1] = _1423.y;
        _90[2] = _1423.z;
        _90[3] = _1423.w;
        _1434 = WaveReadLaneFirst(_1364);
        _1441 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1434 < (uint)65000), _1434, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_665, _666), -1.0f, int2(0, 0));
        _91[0] = _1441.x;
        _91[1] = _1441.y;
        _91[2] = _1441.z;
        _91[3] = _1441.w;
        _1453 = (_90[min((uint)(_671), 3u)]);
        _1454 = (_91[min((uint)(_676), 3u)]);
      }
      _1457 = ((_1454 - _1453) * TEXCOORD_2.z) + _1453;
      _1458 = _1373 & 128;
      if (!(_1458 == 0)) {
        _1462 = _splinePresetTextureIndex;
        _1464 = _1462;
      } else {
        _1464 = _286;
      }
      _1465 = _1373 & 127;
      if ((_1465 != 127) && (_1464 != -1)) {
        __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1464 < (uint)65000), _1464, 0))) + (uint)(0))))].GetDimensions(_1478.x, _1478.y);
        _1487 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1464 < (uint)65000), _1464, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_1457 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_1465)) + (uint)((uint)(select((_1458 != 0), 0, _285)))))) + 0.5f) / ((float)((uint)(_1478.y))))), 0.0f);
        _1493 = _1487.x;
        _1494 = _1487.y;
        _1495 = _1487.z;
        _1496 = _1487.w;
      } else {
        _1493 = 1.0f;
        _1494 = 1.0f;
        _1495 = 1.0f;
        _1496 = 1.0f;
      }
      _1523 = saturate(exp2(log2(_1457) * max(1.5f, (_1344 - _1291)))) * ((_1326 * _1326) * _1496);  // [sem: expr_sat]
      _1526 = ((_1523 * TEXCOORD_6.x) * _1493) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_1335)) >> 16) & 255)))) * 0.003921569f) * 2.2f);
      _1529 = ((_1523 * TEXCOORD_6.y) * _1494) * exp2(log2(((float)((uint)((uint)(((uint)((uint)(_1335)) >> 8) & 255)))) * 0.003921569f) * 2.2f);
      _1532 = ((_1523 * TEXCOORD_6.z) * _1495) * exp2(log2(((float)((uint)((uint)(_1335 & 255)))) * 0.003921569f) * 2.2f);
      if ((_296 & 536871168) == 536871168) {
        if (_1294 && _1293) {
          if (_444) {
            _1543 = WaveReadLaneFirst(_1355);
            _1550 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1543 < (uint)65000), _1543, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_663, _664), -1.0f, int2(0, 0));
            _84[0] = _1550.x;
            _84[1] = _1550.y;
            _84[2] = _1550.z;
            _84[3] = _1550.w;
            _1561 = WaveReadLaneFirst(_1355);
            _1568 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1561 < (uint)65000), _1561, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_665, _666), -1.0f, int2(0, 0));
            _85[0] = _1568.x;
            _85[1] = _1568.y;
            _85[2] = _1568.z;
            _85[3] = _1568.w;
            _1617 = (_84[min((uint)(_671), 3u)]);
            _1618 = (_85[min((uint)(_676), 3u)]);
          } else {
            _1580 = WaveReadLaneFirst(_1355);
            _1587 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1580 < (uint)65000), _1580, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_663, _664), -1.0f, int2(0, 0));
            _86[0] = _1587.x;
            _86[1] = _1587.y;
            _86[2] = _1587.z;
            _86[3] = _1587.w;
            _1598 = WaveReadLaneFirst(_1355);
            _1605 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1598 < (uint)65000), _1598, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2(_665, _666), -1.0f, int2(0, 0));
            _87[0] = _1605.x;
            _87[1] = _1605.y;
            _87[2] = _1605.z;
            _87[3] = _1605.w;
            _1617 = (_86[min((uint)(_671), 3u)]);
            _1618 = (_87[min((uint)(_676), 3u)]);
          }
          _1660 = (lerp(_1617, _1618, TEXCOORD_2.z));  // [sem: blended]
        } else {
          _1629 = ((_1305 + 0.5f) + (TEXCOORD_2.x / _1316)) - (0.5f / _1316);
          _1632 = ((_1306 + 0.5f) + (TEXCOORD_2.y / _1317)) - (0.5f / _1317);
          if (_444) {
            _1634 = WaveReadLaneFirst(_1355);
            _1641 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1634 < (uint)65000), _1634, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearBlackBorder, float2(_1629, _1632));
            _1656 = _1641.x;
            _1657 = _1641.w;
          } else {
            _1645 = WaveReadLaneFirst(_1355);
            _1652 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1645 < (uint)65000), _1645, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_1629, _1632));
            _1656 = _1652.x;
            _1657 = _1652.w;
          }
          _1660 = min(_1656, _1657);  // [sem: blended]
        }
        _2055 = (_1660 * _1526);
        _2056 = (_1660 * _1529);
        _2057 = (_1660 * _1532);
        _2058 = 1.0f;
      } else {
        _2055 = _1526;
        _2056 = _1529;
        _2057 = _1532;
        _2058 = 1.0f;
      }
    }
  } else {
    _2055 = 0.0f;
    _2056 = 0.0f;
    _2057 = 0.0f;
    _2058 = 1.0f;
  }
  if (!(TEXCOORD_4.w == 0.0f)) {
    _2064 = abs(dot(float3(float(_177 * _173), float(_177 * _174), float(_177 * _175)), float3(_159, _161, _163)));
    _2069 = exp2(log2(select((TEXCOORD_4.w < 0.0f), (1.0f - _2064), _2064)) * abs(TEXCOORD_4.w));
    _2075 = (_2069 * _2055);
    _2076 = (_2069 * _2056);
    _2077 = (_2069 * _2057);
    _2078 = (_2069 * _1262);
  } else {
    _2075 = _2055;
    _2076 = _2056;
    _2077 = _2057;
    _2078 = _1262;
  }
  _2079 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2086 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2079 < (uint)170000), _2079, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthBiasReverseAlpha;
  _2087 = WaveReadLaneFirst(_2086);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!(_2087 == 0.0f)) {
    _2094 = 1.0f - saturate(abs(_149 - SV_Position.w) / _2087);
    _2100 = (_2094 * _2075);
    _2101 = (_2094 * _2076);
    _2102 = (_2094 * _2077);
    _2103 = (_2094 * _2078);
  } else {
    _2100 = _2075;
    _2101 = _2076;
    _2102 = _2077;
    _2103 = _2078;
  }
  if ((_305 & 4) == 0) {
    _2230 = (max((_2103 - max(_206, 0.001f)), (dot(float3(_2100, _2101, _2102), float3(0.33333334f, 0.33333334f, 0.33333334f)) - max(((_206 + -0.004f) * TEXCOORD_6.w), 1e-05f))) < 0.0f);
    if (_2230) discard;
  } else {
    _2108 = ((_296 & 1048576) != 0);
    _2109 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _2116 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2109 < (uint)170000), _2109, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.x;
    // [sem: bindlessParameters_EffectUberStandard_load]
    _2117 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2109 < (uint)170000), _2109, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.y;
    _2118 = WaveReadLaneFirst(_2116);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _2119 = WaveReadLaneFirst(_2117);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _2122 = _2118 * select(_2108, _659, TEXCOORD_2.x);
    _2123 = _2119 * select(_2108, _660, TEXCOORD_2.y);
    _2124 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _2131 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2124 < (uint)170000), _2124, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMask;
    _2132 = WaveReadLaneFirst(_2131);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if (_438) {
      _2134 = WaveReadLaneFirst(_2132);
      _2141 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2134 < (uint)65000), _2134, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_2122, _2123));
      _2156 = _2141.x;
      _2157 = _2141.w;
    } else {
      _2145 = WaveReadLaneFirst(_2132);
      _2152 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2145 < (uint)65000), _2145, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_2122, _2123));
      _2156 = _2152.x;
      _2157 = _2152.w;
    }
    if ((_287 != 0) && _2108) {
      _2161 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2168 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2161 < (uint)170000), _2161, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.x;
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2169 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2161 < (uint)170000), _2161, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMaskScale.y;
      _2170 = WaveReadLaneFirst(_2168);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _2171 = WaveReadLaneFirst(_2169);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      _2172 = _2170 * _661;
      _2173 = _2171 * _662;
      _2174 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2181 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2174 < (uint)170000), _2174, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureDissolveMask;
      _2182 = WaveReadLaneFirst(_2181);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_438) {
        _2184 = WaveReadLaneFirst(_2182);
        _2191 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2184 < (uint)65000), _2184, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_2172, _2173));
        _2206 = _2191.x;
        _2207 = _2191.w;
      } else {
        _2195 = WaveReadLaneFirst(_2182);
        _2202 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2195 < (uint)65000), _2195, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_2172, _2173));
        _2206 = _2202.x;
        _2207 = _2202.w;
      }
      _2215 = (lerp(_2156, _2206, TEXCOORD_2.z));  // [sem: blended]
      _2216 = (lerp(_2157, _2207, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _2215 = _2156;  // [sem: blended]
      _2216 = _2157;  // [sem: blended]
    }
    _2220 = ((min(_2215, _2216) - max(_206, 0.001f)) < 0.0f);
    if (_2220) discard;
  }
  if (!((_305 & 64) == 0)) {
    _2235 = ddx_coarse(_659);
    _2236 = ddx_coarse(_660);
    _2243 = ddy_coarse(_659);
    _2244 = ddy_coarse(_660);
    _2253 = SV_Position.w * 0.1f;
    _2257 = min(max((_2253 * _2253), 0.1f), 1.0f) * max(0.01f, (saturate(sqrt((_2244 * _2244) + (_2243 * _2243)) * 500.0f) * saturate(sqrt((_2236 * _2236) + (_2235 * _2235)) * 500.0f)));
    _2262 = (_2257 * _2100);
    _2263 = (_2257 * _2101);
    _2264 = (_2257 * _2102);
  } else {
    _2262 = _2100;
    _2263 = _2101;
    _2264 = _2102;
  }
  _2265 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2272 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2265 < (uint)170000), _2265, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthBiasAlpha;
  _2273 = WaveReadLaneFirst(_2272);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _2274 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2281 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2274 < (uint)170000), _2274, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._roughnessScale;
  _2282 = WaveReadLaneFirst(_2281);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _2283 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2290 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2283 < (uint)170000), _2283, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._metallicScale;
  _2291 = WaveReadLaneFirst(_2290);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _2292 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2299 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2292 < (uint)170000), _2292, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._useDepthOffsetTexture;
  _2300 = WaveReadLaneFirst(_2299);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  if (!(_2300 == 0)) {
    _2303 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _2310 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2303 < (uint)170000), _2303, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetTexture;
    _2311 = WaveReadLaneFirst(_2310);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    if (_438) {
      _2313 = WaveReadLaneFirst(_2311);
      _2333 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2313 < (uint)65000), _2313, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_659, _660)))).x);
    } else {
      _2323 = WaveReadLaneFirst(_2311);
      _2333 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2323 < (uint)65000), _2323, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_659, _660)))).x);
    }
    if (!(_287 == 0)) {
      _2336 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2343 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2336 < (uint)170000), _2336, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetTexture;
      _2344 = WaveReadLaneFirst(_2343);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (_438) {
        _2346 = WaveReadLaneFirst(_2344);
        _2366 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2346 < (uint)65000), _2346, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearWrap, float2(_661, _662)))).x);
      } else {
        _2356 = WaveReadLaneFirst(_2344);
        _2366 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2356 < (uint)65000), _2356, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_661, _662)))).x);
      }
      _2371 = (lerp(_2333, _2366, TEXCOORD_2.z));  // [sem: blended]
    } else {
      _2371 = _2333;  // [sem: blended]
    }
  } else {
    _2371 = 1.0f;  // [sem: blended]
  }
  if (!((_305 & 8) == 0)) {
    _2375 = WaveReadLaneFirst(TEXCOORD_13.x);
    // [sem: bindlessParameters_EffectUberStandard_load]
    _2382 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2375 < (uint)170000), _2375, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffsetCurvature;
    _2383 = WaveReadLaneFirst(_2382);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
    _2384 = TEXCOORD_2.x + -0.5f;
    _2390 = (1.0f - (((_2384 * _2384) * 4.0f) * _2383));
  } else {
    _2390 = 1.0f;
  }
  _2391 = WaveReadLaneFirst(TEXCOORD_13.x);
  // [sem: bindlessParameters_EffectUberStandard_load]
  _2398 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2391 < (uint)170000), _2391, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffset;
  _2399 = WaveReadLaneFirst(_2398);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
  _2403 = max(0.0f, _1259);
  _2404 = max(0.0f, _1260);
  _2405 = max(0.0f, _1261);
  _2406 = saturate(_2103);  // [sem: _2103_sat]
  _2407 = max(0.0f, _2262);
  _2408 = max(0.0f, _2263);
  _2409 = max(0.0f, _2264);
  _2410 = SV_Position.w - (((_2371 * TEXCOORD_25.w) * _2390) * _2399);
  if (_150 == 393216) {
    _2414 = ((_149 - _2410) < 0.0f);
    if (_2414) discard;
  }
  _2417 = _useOverdrawCounter;
  bool __defer_2415_2474 = false;
  [branch]
  if ((_2417 == 0) || ((!(_2417 == 0)) && (!((_pixelRate) > 5.0f)))) {
    __defer_2415_2474 = true;
  } else {
    _2430 = ((float)((int)((int)(_115 * 0.04f)))) * 0.5f;
    _2431 = ((float)((int)((int)(_116 * 0.04f)))) * 0.5f;
    _2448 = max(select((_2406 > 0.01f), 1.0f, 0.0f), max(max(_2407, _2408), _2409));
    _2451 = _exposure0.x;
    _2467 = ((9.999999f - (saturate(0.1f / _2451) * 8.999999f)) * ((20.0f - (saturate(_2451) * 19.0f)) / min(max(1e-06f, _2451), 10.0f))) * (select((_2448 > 0.001f), (_2448 * 0.1f), 0.0f) * max(0.01f, _2448));
    _3167 = 0.0f;
    _3168 = 0.0f;
    _3169 = 0.0f;
    _3170 = 0.0f;  // [sem: expr_sat]
    _3171 = ((_2467 * frac(sin(dot(float2(_2430, _2431), float2(127.1f, 311.7f))) * 43758.547f)) + _2407);
    _3172 = ((_2467 * frac(sin(dot(float2(_2430, _2431), float2(269.5f, 183.3f))) * 43758.547f)) + _2408);
    _3173 = ((_2467 * frac(sin(dot(float2(_2430, _2431), float2(419.2f, 371.9f))) * 43758.547f)) + _2409);
    _3174 = _2406;
  }
  if (__defer_2415_2474) {
    _2487 = ((_2404 * 0.33951f) + (_2403 * 0.61312f)) + (_2405 * 0.04737f);
    _2488 = ((_2404 * 0.91636f) + (_2403 * 0.0702f)) + (_2405 * 0.01345f);
    _2489 = ((_2404 * 0.10958f) + (_2403 * 0.02062f)) + (_2405 * 0.8698f);
    _2502 = ((_2408 * 0.33951f) + (_2407 * 0.61312f)) + (_2409 * 0.04737f);
    _2503 = ((_2408 * 0.91636f) + (_2407 * 0.0702f)) + (_2409 * 0.01345f);
    _2504 = ((_2408 * 0.10958f) + (_2407 * 0.02062f)) + (_2409 * 0.8698f);
    _2507 = (_204 == 0);
    if (_2507 && (abs(_2273) > 0.001f)) {
      _2513 = abs(_149 - _2410) * _2273;
      if (_2273 < 0.0f) {
        _2524 = saturate(exp2(_2513 * 1.442695f));  // [sem: expr_sat]
      } else {
        _2524 = (1.0f - saturate(exp2(_2513 * -1.442695f)));  // [sem: expr_sat]
      }
      _2528 = (pow(_2524, _2058));
      _2533 = (_2528 * _2502);
      _2534 = (_2528 * _2503);
      _2535 = (_2528 * _2504);
      _2536 = (_2524 * _2406);
    } else {
      _2533 = _2502;
      _2534 = _2503;
      _2535 = _2504;
      _2536 = _2406;
    }
    if (!_2507) {
      _2542 = _gpuParticleFroxelSize.x;
      _2543 = _gpuParticleFroxelSize.y;
      _2544 = _gpuParticleFroxelSize.z;
      _2546 = _viewProjRelative[0].x;
      _2547 = _viewProjRelative[1].x;
      _2548 = _viewProjRelative[3].x;
      _2550 = _viewProjRelative[0].y;
      _2551 = _viewProjRelative[1].y;
      _2552 = _viewProjRelative[3].y;
      _2554 = _viewProjRelative[0].z;
      _2555 = _viewProjRelative[1].z;
      _2556 = _viewProjRelative[3].z;
      _2558 = _viewProjRelative[0].w;
      _2559 = _viewProjRelative[1].w;
      _2560 = _viewProjRelative[3].w;
      _2572 = mad(_2556, TEXCOORD_4.z, mad(_2552, TEXCOORD_4.y, (_2548 * TEXCOORD_4.x))) + _2560;
      _2590 = _frameNumber.x;
      _2593 = (float)((uint)((uint)(((int)((uint)((uint)(_2590)) * (uint)(3))) & 1023)));
      _2594 = (float)((int)((int)(((((mad(_2554, TEXCOORD_4.z, mad(_2550, TEXCOORD_4.y, (_2546 * TEXCOORD_4.x))) + _2558) / _2572) * 0.5f) + 0.5f) * _2542)));
      _2595 = (float)((int)((int)((0.5f - (((mad(_2555, TEXCOORD_4.z, mad(_2551, TEXCOORD_4.y, (_2547 * TEXCOORD_4.x))) + _2559) / _2572) * 0.5f)) * _2543)));
      _2606 = (float)((uint)((uint)(((int)((uint)((uint)(_2590)) * (uint)(5))) & 1023)));
      _2617 = (float)((uint)((uint)(((int)((uint)((uint)(_2590)) * (uint)(7))) & 1023)));
      _2627 = max(0.0f, (_2544 + -48.0f));
      _2628 = max(0.0f, sqrt(((TEXCOORD_4.y * TEXCOORD_4.y) + (TEXCOORD_4.x * TEXCOORD_4.x)) + (TEXCOORD_4.z * TEXCOORD_4.z)));
      if (!(_2628 <= 128.0f)) {
        if (!(_2627 <= 0.0f)) {
          _2649 = ((log2((((_2628 + -128.0f) * 0.0078125f) * (exp2(_2627 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
        } else {
          _2649 = 48.0f;
        }
      } else {
        _2649 = (log2((_2628 * 0.04351966f) + 1.0f) * 17.673004f);
      }
      _2654 = (int)(frac(frac(dot(float2(((_2593 * 32.665f) + _2594), ((_2593 * 11.815f) + _2595)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + _2594);
      _2655 = (int)(frac(frac(dot(float2(((_2606 * 32.665f) + _2594), ((_2606 * 11.815f) + _2595)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + _2595);
      _2656 = (int)((frac(frac(dot(float2(((_2617 * 32.665f) + _2594), ((_2617 * 11.815f) + _2595)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) + _2649);
      _2657 = _2536 * 5000.0f;
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherR[int3(_2654, _2655, _2656)], ((int)((uint)(saturate(_2487) * _2657))), _2666);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherG[int3(_2654, _2655, _2656)], ((int)((uint)(saturate(_2488) * _2657))), _2668);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherB[int3(_2654, _2655, _2656)], ((int)((uint)(saturate(_2489) * _2657))), _2670);
      InterlockedAdd(__3__38__0__1__g_texFroxelMediaGatherA[int3(_2654, _2655, _2656)], ((int)((uint)(_2657))), _2672);
      if (true) discard;
    }
    _2675 = _gpuParticleFroxelSize.z;
    _2677 = max(0.0f, (_2675 + -48.0f));
    _2678 = max(0.0f, _2410);
    if (!(_2678 <= 128.0f)) {
      if (!(_2677 <= 0.0f)) {
        _2699 = ((log2((((_2678 + -128.0f) * 0.0078125f) * (exp2(_2677 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2699 = 48.0f;
      }
    } else {
      _2699 = (log2((_2678 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2700 = _2699 / _2675;
    if (((TEXCOORD_13.y & 1) != 0) && (_2536 > 0.0f)) {
      _2707 = _sunDirection.y;
      bool __branch_chain_2705;
      if (_2707 > 0.0f) {
        __branch_chain_2705 = true;
      } else {
        _2711 = _moonDirection.y;
        if (_2707 > _2711) {
          __branch_chain_2705 = true;
        } else {
          __branch_chain_2705 = false;
        }
      }
      if (__branch_chain_2705) {
        _2714 = _sunDirection.x;
        _2715 = _sunDirection.z;
        _2720 = _2714;
        _2721 = _2707;
        _2722 = _2715;
      } else {
        _2717 = _moonDirection.x;
        _2718 = _moonDirection.z;
        _2720 = _2717;
        _2721 = _2711;
        _2722 = _2718;
      }
      _2724 = _invRenderTargetAndViewportSize.x;
      _2730 = _frameNumber.x;
      _2734 = (float)((uint)((uint)((uint)((uint)((uint)(1.0f / _2724)) * (uint)((uint)(_114))) + (uint)((uint)(_113))) + (uint)((uint)(((int)((uint)((uint)(_2730)) * (uint)(71))) & 15))));
      _2746 = _offScreenParticleViewportRatio;
      _2747 = _invRenderTargetAndViewportSize.y;
      _2748 = _2746 * _2746;
      _2750 = (((frac((_2734 * 0.7548776f) + 0.5f) * 2.0f) + -1.0f) * _2724) * _2748;
      _2752 = (((frac((_2734 * 0.56984025f) + 0.5f) * 2.0f) + -1.0f) * _2747) * _2748;
      _2753 = saturate(_2487);  // [sem: _2487_sat]
      // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
      _2758 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_138, _139, _2700), 0.0f);
      _2769 = WaveReadLaneFirst(TEXCOORD_13.x);
      // [sem: bindlessParameters_EffectUberStandard_load]
      _2776 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2769 < (uint)170000), _2769, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
      _2777 = WaveReadLaneFirst(_2776);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
      if (!(((int)((uint)(TEXCOORD_15.x))) == 0)) {
        _2782 = (_191 * _161) - (_190 * _163);
        _2785 = (_189 * _163) - (_191 * _159);
        _2788 = (_190 * _159) - (_189 * _161);
        _2790 = rsqrt(dot(float3(_2782, _2785, _2788), float3(_2782, _2785, _2788)));  // [sem: invLength]
        _2796 = (_198 * _163) - (_199 * _161);
        _2799 = (_199 * _159) - (_197 * _163);
        _2802 = (_197 * _161) - (_198 * _159);
        _2804 = rsqrt(dot(float3(_2796, _2799, _2802), float3(_2796, _2799, _2802)));  // [sem: invLength]
        _2809 = (_2790 * _2782);
        _2810 = (_2790 * _2785);
        _2811 = (_2790 * _2788);
        _2812 = (_2804 * _2796);
        _2813 = (_2804 * _2799);
        _2814 = (_2804 * _2802);
      } else {
        _2809 = _189;
        _2810 = _190;
        _2811 = _191;
        _2812 = _197;
        _2813 = _198;
        _2814 = _199;
      }
      if (!(_2536 < 0.1f)) {
        _2819 = WaveReadLaneFirst(TEXCOORD_13.x);
        // [sem: bindlessParameters_EffectUberStandard_load]
        _2826 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2819 < (uint)170000), _2819, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._rayMarchDistance;
        _2827 = WaveReadLaneFirst(_2826);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
        if (_2827 > 0.0f) {
          _2830 = WaveReadLaneFirst(TEXCOORD_13.x);
          // [sem: bindlessParameters_EffectUberStandard_load]
          _2837 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2830 < (uint)170000), _2830, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._particleDensity;
          _2838 = WaveReadLaneFirst(_2837);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
          if (_2838 > 0.0f) {
            _2845 = (uint)((saturate(_2536 * 2.0f) * 3.0f) + 1.0f);
            _2846 = WaveReadLaneFirst(TEXCOORD_13.x);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2853 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2846 < (uint)170000), _2846, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._particleDensity;
            _2854 = WaveReadLaneFirst(_2853);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2855 = WaveReadLaneFirst(TEXCOORD_13.x);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2862 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2855 < (uint)170000), _2855, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._rayMarchDistance;
            _2863 = WaveReadLaneFirst(_2862);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2865 = _2863 / ((float)((uint)((uint)(_2845))));
            _2870 = WaveReadLaneFirst(TEXCOORD_13.x);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2877 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2870 < (uint)170000), _2870, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._rayMarchDistance;
            _2878 = WaveReadLaneFirst(_2877);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2879 = WaveReadLaneFirst(TEXCOORD_13.x);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2886 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2879 < (uint)170000), _2879, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._rayMarchDistance;
            _2887 = WaveReadLaneFirst(_2886);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2893 = (_2845 == 0);
            if (_169 && ((_2777 & 1) != 0)) {
              if (!_2893) {
                _2896 = exp2(_2887 * 25.96851f) * _2878;
                _2899 = _2854 * TEXCOORD_3.w;
                _2903 = (_2896 * _2750);
                _2904 = (_2896 * _2752);
                _2905 = 0.0f;
                _2906 = 0;
                while(true) {
                  _2907 = _2903 + (_2865 * (dot(float3(_2812, _2813, _2814), float3(_2720, _2721, _2722)) + _2750));
                  _2908 = _2904 + (_2865 * (dot(float3(_2809, _2810, _2811), float3(_2720, _2721, _2722)) + _2752));
                  _2909 = WaveReadLaneFirst(TEXCOORD_13.x);
                  // [sem: bindlessParameters_EffectUberStandard_load]
                  _2916 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2909 < (uint)170000), _2909, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._textureMask;
                  _2917 = WaveReadLaneFirst(_2916);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
                  _2922 = WaveReadLaneFirst(_2917);
                  _2929 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2922 < (uint)65000), _2922, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2((_2907 + _663), (_2908 + _664)), -1.0f, int2(0, 0));
                  _82[0] = _2929.x;
                  _82[1] = _2929.y;
                  _82[2] = _2929.z;
                  _82[3] = _2929.w;
                  _2939 = _82[min((uint)(_671), 3u)];
                  _2942 = WaveReadLaneFirst(_2917);
                  _2949 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2942 < (uint)65000), _2942, 0))) + (uint)(0)))].SampleBias(__0__4__0__0__g_staticTrilinearWrap, float2((_2907 + _665), (_2908 + _666)), -1.0f, int2(0, 0));
                  _83[0] = _2949.x;
                  _83[1] = _2949.y;
                  _83[2] = _2949.z;
                  _83[3] = _2949.w;
                  _2966 = (((_2899 * 10.0f) * _2865) * saturate(((((_83[min((uint)(_676), 3u)]) - _2939) * TEXCOORD_2.z) + _2939) * _2899)) + _2905;
                  _2967 = (int)(_2906) + (int)(1);
                  if (!(_2967 == _2845)) {
                    _2903 = _2907;
                    _2904 = _2908;
                    _2905 = _2966;
                    _2906 = _2967;
                    continue;
                  }
                  break;
                  break;
                }
                _2975 = (_2966 * -1.442695f);
              } else {
                _2975 = -0.0f;
              }
            } else {
              if (!_2893) {
                _2975 = -0.0f;
              } else {
                _2975 = -0.0f;
              }
            }
            _2978 = exp2(_2975);
          } else {
            _2978 = 1.0f;
          }
        } else {
          _2978 = 1.0f;
        }
      } else {
        _2978 = 1.0f;
      }
      _2979 = max(_1271, _2978);
      _3009 = _2753;
      _3010 = (-0.0f - ((_2753 * min(0.0f, (-0.0f - _2758.x))) * _2979));
      _3011 = (-0.0f - ((saturate(_2488) * min(0.0f, (-0.0f - _2758.y))) * _2979));
      _3012 = (-0.0f - ((saturate(_2489) * min(0.0f, (-0.0f - _2758.z))) * _2979));
    } else {
      if (!((TEXCOORD_13.y & 32768) == 0) || !(((_gpuParticleRenderCommonFlags) & 2) == 0)) {
        _2999 = _exposure0.x;
        _3004 = (1.0f / min(1e+06f, max(1e-05f, _2999)));
      } else {
        _3004 = 1.0f;
      }
      _3009 = _2487;
      _3010 = (_3004 * _2487);
      _3011 = (_3004 * _2488);
      _3012 = (_3004 * _2489);
    }
    if (!((TEXCOORD_13.y & 1048576) == 0)) {
      // [sem: _3__36__0__0__g_texFroxel_sampleLod]
      _3018 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_138, _139, _2700), 0.0f);
      _3025 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[TEXCOORD_23.w]._scatteringExtinctionScale_reserved.x;
      _3026 = saturate(_3025);  // [sem: _3025_sat]
      _3032 = saturate(_3018.w / max(0.001f, _3026));  // [sem: expr_sat]
      _3040 = _emissiveScatteringExponent;
      _3043 = (pow(_3032, _3040));
      _3048 = (_3043 * _2533);
      _3049 = (_3043 * _2534);
      _3050 = (_3043 * _2535);
      _3051 = ((_3032 * _3010) + (_3026 * _3018.x));
      _3052 = ((_3032 * _3011) + (_3026 * _3018.y));
      _3053 = ((_3032 * _3012) + (_3026 * _3018.z));
    } else {
      _3048 = _2533;
      _3049 = _2534;
      _3050 = _2535;
      _3051 = _3010;
      _3052 = _3011;
      _3053 = _3012;
    }
    _3055 = _isPhotosensitiveMode_isAllolwBlood;
    _3060 = ((TEXCOORD_13.y & 8) != 0) && ((_3055 & 1) == 0);
    _3061 = _3009 * 0.4f;
    _3069 = _exposure0.x;
    _3085 = _invRenderTargetAndViewportSize.x;
    _3086 = _invRenderTargetAndViewportSize.y;
    _3097 = (_3085 * 2.0f) + _133;
    _3104 = (_3086 * 2.0f) + _134;
    _3119 = _nearFarProj.x;
    _3124 = __3__36__0__0__g_offscrenParticle.Sample(__0__4__0__0__g_staticTrilinearClamp, float2(_133, _134));  // [sem: _3__36__0__0__g_offscrenParticle_sample]
    _3138 = saturate(1.0f - (SV_Position.w * 0.028571429f));  // [sem: expr_sat]
    // [sem: expr_sat]
    _3142 = saturate((exp2(log2(saturate(((5.0f - SV_Position.w) + (_3119 / max(1e-07f, ((((max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_3097, _134)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_3097, _134)))).x)) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_133, _134)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_133, _134)))).x))) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_133, _3104)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_133, _3104)))).x))) + max((((float2)(__3__36__0__0__g_offscrenCustomDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_3097, _3104)))).x), (((float2)(__3__36__0__0__g_offscrenCustomDepthQuarter.Sample(__0__4__0__0__g_staticPointClamp, float2(_3097, _3104)))).x))) * 0.25f)))) * 0.2f)) * 2.6f) + _3124.w) + (_3138 * _3138));
    _3152 = _3124.w * (((((9.999999f - (saturate(0.1f / _3069) * 8.999999f)) * ((20.0f - (saturate(_3069) * 19.0f)) / min(max(1e-06f, _3069), 10.0f))) + -1.0f) * TEXCOORD_14.x) + 1.0f);
    _3159 = (((_3142 * (select(_3060, _3061, _3051) - _3124.x)) + _3124.x) * _2536) + (_3152 * select(_3060, 0.0f, _3048));
    _3160 = (((_3142 * (select(_3060, _3061, _3052) - _3124.y)) + _3124.y) * _2536) + (_3152 * select(_3060, 0.0f, _3049));
    _3161 = (((_3142 * (select(_3060, _3061, _3053) - _3124.z)) + _3124.z) * _2536) + (_3152 * select(_3060, 0.0f, _3050));
    _3167 = _3159;
    _3168 = _3160;
    _3169 = _3161;
    _3170 = saturate(max(_2536, (dot(float3(_3159, _3160, _3161), float3(0.212671f, 0.71516f, 0.072169f)) * 0.1f)));  // [sem: expr_sat]
    _3171 = _3159;
    _3172 = _3160;
    _3173 = _3161;
    _3174 = _2536;
  }
  SV_Target.x = _3171;
  SV_Target.y = _3172;
  SV_Target.z = _3173;
  SV_Target.w = _3174;
  SV_Target_1.x = _3167;
  SV_Target_1.y = _3168;
  SV_Target_1.z = _3169;
  SV_Target_1.w = _3170;
  // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
  // Description: Reshapes a sprite the vertex shader marked as a glint and scales the blend factor to match; every other sprite passes through untouched.
  SV_Target_1 *= FineParticleShade(float3(TEXCOORD_25.x, TEXCOORD_25.y, TEXCOORD_25.z), TEXCOORD_14.y, SV_Target);
  // RenoDX: <<< [Patch: FineParticleFix]
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
