// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the exact shared spectral and/or Dawn/Dusk helpers required by this shader's owned patch families.
#include "sky_spectral_common.hlsli"
#include "sky_dawn_dusk_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct CloudDensityVolume {
  column_major float4x4 _relativeWorldToLocal;
  float4 _shapeParameter;
  float4 _macroNoiseParameter;
  float4 _detailNoiseParameter;
  uint4 _modeParameter;
  float4 _vortexParameter;
  float4 _spiralParameter;
  float4 _animationParameter;
  float4 _flowParameter;
  float4 _tornadoParameter;
  float4 _scatteringTint;
};

struct HeightFogDensityVolume {
  column_major float4x4 _relativeWorldToLocal;
  float4 _fogParameter;
  float4 _maskParameter;
  float4 _shapeParameter;
  float4 _scatteringTint;
};


Texture2D<float4> __3__36__0__0__g_climateTex2 : register(t0, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t39, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t79, space36);

StructuredBuffer<CloudDensityVolume> __3__37__0__0__g_cloudDensityVolumes : register(t4, space37);

Texture3D<float2> __3__36__0__0__g_texCloudDensityVolumeShadow : register(t62, space36);

Texture3D<float> __3__36__0__0__g_texCloudDensityVolumeOccupancy : register(t63, space36);

Texture3D<float> __3__36__0__0__g_texCloudBase : register(t64, space36);

Texture3D<float> __3__36__0__0__g_texCloudDetail : register(t65, space36);

Texture2D<float4> __3__36__0__0__g_texCirrus : register(t3, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleRayleigh : register(t66, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleMie : register(t67, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMulti : register(t68, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum : register(t71, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiMie : register(t72, space36);

StructuredBuffer<HeightFogDensityVolume> __3__37__0__0__g_heightFogDensityVolumes : register(t5, space37);

RWStructuredBuffer<float4> __3__39__0__1__g_texPrecomputedAmbientUAV : register(u2, space39);

RWStructuredBuffer<float4> __3__39__0__1__g_precomputedAmbientCacheUAV : register(u3, space39);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b17, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b23, space35) {
  float _rain : packoffset(c000.x);
  float _windSpeed : packoffset(c000.y);
  float _puddleRate : packoffset(c000.z);
  float _humidity : packoffset(c000.w);
  float _puddleScale : packoffset(c001.x);
  float2 _windDir : packoffset(c001.y);
  float _snowAmount : packoffset(c001.w);
  float _snowDetail : packoffset(c002.x);
  float _iceRate : packoffset(c002.y);
  float _snowRate : packoffset(c002.z);
  uint _weatherCheckFlag : packoffset(c002.w);
  float2 _climateTextureOnePixelMeter : packoffset(c003.x);
  float2 _cloudScroll : packoffset(c003.z);
  int2 _climateTextureSize : packoffset(c004.x);
  float _heightScaleMin : packoffset(c004.z);
  float _heightScaleMax : packoffset(c004.w);
  float _temperatureSnowStart : packoffset(c005.x);
  float _temperatureSnowEnd : packoffset(c005.y);
  float _temperatureDeformableSnowStart : packoffset(c005.z);
  float _tempeartureDeformableSnowEnd : packoffset(c005.w);
  float _rainDropletAmount : packoffset(c006.x);
  float _rainDropletRate : packoffset(c006.y);
  float _puddleCloudAltitude : packoffset(c006.z);
  float _puddleCloudThickenss : packoffset(c006.w);
  float _windSpeedExceptAltitude : packoffset(c007.x);
  float3 _weatherConstantBufferDummy : packoffset(c007.y);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b14, space35) {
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

cbuffer __3__35__0__0__CloudDensityVolumeConstantBuffer : register(b0, space35) {
  uint4 _cloudDensityVolumeInfo : packoffset(c000.x);
};

cbuffer __3__35__0__0__HeightFogDensityVolumeConstantBuffer : register(b24, space35) {
  uint4 _heightFogDensityVolumeInfo : packoffset(c000.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _renderFlags : packoffset(c000.x);
  float4 _skyColor : packoffset(c001.x);
  float4 _volumeSize : packoffset(c002.x);
};

SamplerState __0__95__0__0__g_samplerAnisotropicWrap : register(s8, space95);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

groupshared float _global_0[256];
groupshared float _global_1[256];
groupshared float _global_2[256];
groupshared float _global_3[768];
groupshared float _global_4[1024];
groupshared float _global_5[1024];
groupshared float _global_6[1024];
groupshared float _global_7[1024];
groupshared float _global_8[1024];
groupshared float _global_9[1024];

[numthreads(256, 1, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _43;
  int _48;
  int _53;
  int _58;
  float _65;
  float _66;
  float _69;
  float _71;
  float _73;
  float _74;
  float _80;
  float _82;
  bool _83;
  int _85;
  uint _86;
  float _115;
  int _116;
  int _117;
  float _118;
  float _119;
  float _120;
  float _121;
  float _122;
  float _123;
  float _124;
  float _125;
  float _126;
  float _127;
  float _162;
  float _229;
  float _230;
  float _266;
  float _320;
  float _394;
  float _419;
  float _436;
  int _482;
  float _483;
  float _484;
  int _485;
  float _625;
  float _626;
  bool _656;
  float _657;
  float _658;
  float _665;
  float _666;
  int _667;
  float _671;
  float _672;
  int _673;
  float _675;
  float _676;
  int _677;
  int _692;
  float _693;
  float _694;
  int _695;
  float _797;
  float _798;
  int _799;
  float _803;
  float _804;
  int _805;
  float _807;
  float _808;
  int _809;
  int _825;
  float _826;
  float _827;
  float _828;
  float _829;
  float _830;
  float _831;
  float _832;
  float _833;
  float _834;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  int _840;
  int _841;
  float _842;
  float _1042;
  float _1054;
  float _1070;
  int _1071;
  float _1226;
  float _1227;
  float _1349;
  float _1350;
  float _1351;
  float _1352;
  float _1353;
  float _1354;
  float _1355;
  float _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1375;
  float _1376;
  float _1377;
  float _1378;
  float _1379;
  float _1380;
  float _1381;
  float _1406;
  float _1439;
  float _1447;
  float _1465;
  float _1469;
  float _1472;
  bool _1502;
  float _1576;
  float _1615;
  float _1629;
  float _1630;
  float _1631;
  float _1632;
  float _1633;
  float _1634;
  float _1834;
  float _1853;
  float _1863;
  float _1872;
  float _1873;
  float _1874;
  float _1875;
  int _1876;
  float _2034;
  float _2035;
  float _2157;
  float _2158;
  float _2159;
  float _2160;
  float _2161;
  float _2162;
  float _2163;
  float _2168;
  float _2169;
  float _2170;
  float _2171;
  float _2183;
  float _2184;
  float _2185;
  float _2186;
  float _2187;
  float _2188;
  float _2189;
  float _2214;
  float _2247;
  float _2255;
  float _2303;
  float _2314;
  float _2315;
  float _2316;
  float _2317;
  float _2321;
  float _2322;
  float _2323;
  float _2324;
  float _2332;
  float _2333;
  float _2334;
  float _2337;
  float _2338;
  float _2339;
  float _2340;
  float _2355;
  float _2356;
  float _2357;
  float _2424;
  float _2425;
  float _2426;
  float _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  int _2432;
  float _2533;
  float _2543;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2574;
  float _2575;
  float _2576;
  float _2577;
  float _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2594;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2600;
  float _2601;
  float _2670;
  float _2671;
  float _2672;
  float _2715;
  float _2716;
  float _2717;
  int _2761;
  float _2771;
  float _2772;
  int _2773;
  float _2838;
  float _2839;
  float _2843;
  float _2844;
  float _2874;
  int _2886;
  float _2887;
  float _2888;
  int _2889;
  float _3029;
  float _3030;
  bool _3060;
  float _3061;
  float _3062;
  float _3069;
  float _3070;
  int _3071;
  float _3075;
  float _3076;
  int _3077;
  float _3079;
  float _3080;
  int _3081;
  float _3094;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _3101;
  float _3102;
  int _3103;
  float _3331;
  float _3366;
  float _3367;
  float _3379;
  int _3380;
  float _3534;
  float _3535;
  float _3657;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3663;
  float _3668;
  float _3669;
  float _3670;
  float _3671;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3687;
  float _3688;
  float _3689;
  float _3714;
  float _3747;
  float _3755;
  float _3804;
  float _3809;
  float _3813;
  float _3816;
  float _3836;
  float _3848;
  float _4061;
  float _4083;
  float _4095;
  float _4104;
  int _4105;
  float _4258;
  float _4259;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4392;
  float _4393;
  float _4394;
  float _4395;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4438;
  float _4471;
  float _4479;
  float _4529;
  float _4534;
  float _4538;
  float _4541;
  float _4720;
  float _4742;
  float _4752;
  float _4758;
  int _4759;
  float _4912;
  float _4913;
  float _5035;
  float _5036;
  float _5037;
  float _5038;
  float _5039;
  float _5040;
  float _5041;
  float _5046;
  float _5047;
  float _5048;
  float _5049;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5065;
  float _5066;
  float _5067;
  float _5092;
  float _5125;
  float _5133;
  float _5183;
  float _5188;
  float _5192;
  float _5195;
  float _5202;
  float _5203;
  float _5248;
  float _5279;
  float _5303;
  float _5304;
  float _5305;
  float _5317;
  float _5318;
  float _5319;
  float _5332;
  float _5333;
  float _5334;
  float _5734;
  float _5735;
  float _5736;
  float _5737;
  float _5738;
  float _5739;
  float _5753;
  int _5754;
  int _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5761;
  float _5762;
  float _5763;
  float _5764;
  float _5765;
  float _5766;
  float _5767;
  float _5768;
  float _5769;
  int _5770;
  int _5771;
  int _5780;
  float _5781;
  float _5782;
  float _5783;
  float _5784;
  float _5785;
  float _5786;
  float _5787;
  float _5788;
  float _5789;
  float _5790;
  float _5791;
  float _5792;
  float _5793;
  float _5794;
  float _5795;
  int _5796;
  float _5797;
  float _5817;
  float _5829;
  float _6046;
  float _6153;
  float _6193;
  float _6207;
  float _6208;
  float _6209;
  float _6210;
  float _6211;
  float _6212;
  float _6422;
  float _6441;
  float _6453;
  float _6467;
  int _6468;
  float _6622;
  float _6623;
  float _6745;
  float _6746;
  float _6747;
  float _6748;
  float _6749;
  float _6750;
  float _6751;
  float _6756;
  float _6757;
  float _6758;
  float _6759;
  float _6771;
  float _6772;
  float _6773;
  float _6774;
  float _6775;
  float _6776;
  float _6777;
  float _6802;
  float _6835;
  float _6843;
  float _6891;
  float _6896;
  float _6900;
  float _6903;
  float _7001;
  float _7002;
  float _7003;
  int _7048;
  float _7058;
  float _7059;
  int _7060;
  float _7125;
  float _7126;
  float _7130;
  float _7131;
  float _7161;
  int _7173;
  float _7174;
  float _7175;
  int _7176;
  float _7316;
  float _7317;
  bool _7347;
  float _7348;
  float _7349;
  float _7356;
  float _7357;
  int _7358;
  float _7362;
  float _7363;
  int _7364;
  float _7366;
  float _7367;
  int _7368;
  float _7403;
  float _7404;
  float _7405;
  float _7406;
  float _7407;
  float _7408;
  float _7409;
  float _7410;
  float _7411;
  int _7412;
  float _7640;
  float _7675;
  float _7676;
  float _7688;
  int _7689;
  float _7843;
  float _7844;
  float _7966;
  float _7967;
  float _7968;
  float _7969;
  float _7970;
  float _7971;
  float _7972;
  float _7977;
  float _7978;
  float _7979;
  float _7980;
  float _7992;
  float _7993;
  float _7994;
  float _7995;
  float _7996;
  float _7997;
  float _7998;
  float _8023;
  float _8056;
  float _8064;
  float _8113;
  float _8118;
  float _8122;
  float _8125;
  float _8145;
  float _8157;
  float _8370;
  float _8392;
  float _8404;
  float _8413;
  int _8414;
  float _8567;
  float _8568;
  float _8690;
  float _8691;
  float _8692;
  float _8693;
  float _8694;
  float _8695;
  float _8696;
  float _8701;
  float _8702;
  float _8703;
  float _8704;
  float _8716;
  float _8717;
  float _8718;
  float _8719;
  float _8720;
  float _8721;
  float _8722;
  float _8747;
  float _8780;
  float _8788;
  float _8838;
  float _8843;
  float _8847;
  float _8850;
  float _9029;
  float _9051;
  float _9061;
  float _9067;
  int _9068;
  float _9221;
  float _9222;
  float _9344;
  float _9345;
  float _9346;
  float _9347;
  float _9348;
  float _9349;
  float _9350;
  float _9355;
  float _9356;
  float _9357;
  float _9358;
  float _9370;
  float _9371;
  float _9372;
  float _9373;
  float _9374;
  float _9375;
  float _9376;
  float _9401;
  float _9434;
  float _9442;
  float _9492;
  float _9497;
  float _9501;
  float _9504;
  float _9511;
  float _9512;
  float _9557;
  float _9588;
  float _9601;
  float _9893;
  int _9894;
  float _9895;
  float _9896;
  float _9897;
  float _9898;
  float _9899;
  float _9900;
  float _9901;
  float _9902;
  float _9903;
  float _9904;
  float _9905;
  float _9987;
  float _10094;
  float _10190;
  float _10196;
  float _10343;
  float _10403;
  float _10444;
  float _10449;
  float _10485;
  float _10486;
  float _10487;
  float _10488;
  float _10489;
  float _10490;
  float _10596;
  float _10601;
  int _10602;
  float _10603;
  float _10604;
  float _10605;
  float _10606;
  float _10607;
  float _10608;
  float _10609;
  float _10610;
  float _10611;
  float _10612;
  float _10613;
  float _10614;
  float _10615;
  float _10656;
  float _10723;
  float _10724;
  float _10760;
  float _10812;
  float _10886;
  float _10909;
  float _10924;
  int _10967;
  float _10968;
  float _10969;
  int _10970;
  float _11110;
  float _11111;
  bool _11141;
  float _11142;
  float _11143;
  float _11150;
  float _11151;
  int _11152;
  float _11156;
  float _11157;
  int _11158;
  float _11160;
  float _11161;
  int _11162;
  int _11177;
  float _11178;
  float _11179;
  int _11180;
  float _11282;
  float _11283;
  int _11284;
  float _11288;
  float _11289;
  int _11290;
  float _11292;
  float _11293;
  int _11294;
  float _11305;
  float _11306;
  float _11307;
  float _11308;
  float _11309;
  float _11310;
  float _11311;
  float _11312;
  float _11313;
  float _11314;
  int _11315;
  int _11316;
  float _11317;
  int _11318;
  float _11319;
  float _11320;
  float _11321;
  float _11322;
  float _11522;
  float _11534;
  float _11550;
  int _11551;
  float _11706;
  float _11707;
  float _11829;
  float _11830;
  float _11831;
  float _11832;
  float _11833;
  float _11834;
  float _11835;
  float _11840;
  float _11841;
  float _11842;
  float _11843;
  float _11855;
  float _11856;
  float _11857;
  float _11858;
  float _11859;
  float _11860;
  float _11861;
  float _11886;
  float _11919;
  float _11927;
  float _11945;
  float _11949;
  float _11952;
  bool _11982;
  float _12056;
  float _12095;
  float _12109;
  float _12110;
  float _12111;
  float _12112;
  float _12113;
  float _12114;
  float _12314;
  float _12333;
  float _12343;
  float _12352;
  float _12353;
  float _12354;
  float _12355;
  int _12356;
  float _12514;
  float _12515;
  float _12637;
  float _12638;
  float _12639;
  float _12640;
  float _12641;
  float _12642;
  float _12643;
  float _12648;
  float _12649;
  float _12650;
  float _12651;
  float _12663;
  float _12664;
  float _12665;
  float _12666;
  float _12667;
  float _12668;
  float _12669;
  float _12694;
  float _12727;
  float _12735;
  float _12783;
  float _12794;
  float _12795;
  float _12796;
  float _12797;
  float _12801;
  float _12802;
  float _12803;
  float _12804;
  float _12812;
  float _12813;
  float _12814;
  float _12817;
  float _12818;
  float _12819;
  float _12820;
  float _12835;
  float _12836;
  float _12837;
  float _12904;
  float _12905;
  float _12906;
  float _12907;
  float _12908;
  float _12909;
  float _12910;
  float _12911;
  int _12912;
  float _13013;
  float _13023;
  float _13043;
  float _13044;
  float _13045;
  float _13046;
  float _13047;
  float _13048;
  float _13049;
  float _13050;
  float _13054;
  float _13055;
  float _13056;
  float _13057;
  float _13058;
  float _13059;
  float _13060;
  float _13061;
  float _13074;
  float _13075;
  float _13076;
  float _13077;
  float _13078;
  float _13079;
  float _13080;
  float _13081;
  float _13150;
  float _13151;
  float _13152;
  float _13195;
  float _13196;
  float _13197;
  int _13241;
  float _13251;
  float _13252;
  int _13253;
  float _13318;
  float _13319;
  float _13323;
  float _13324;
  float _13354;
  int _13366;
  float _13367;
  float _13368;
  int _13369;
  float _13509;
  float _13510;
  bool _13540;
  float _13541;
  float _13542;
  float _13549;
  float _13550;
  int _13551;
  float _13555;
  float _13556;
  int _13557;
  float _13559;
  float _13560;
  int _13561;
  float _13574;
  float _13575;
  float _13576;
  float _13577;
  float _13578;
  float _13579;
  float _13580;
  float _13581;
  float _13582;
  int _13583;
  float _13811;
  float _13846;
  float _13847;
  float _13859;
  int _13860;
  float _14014;
  float _14015;
  float _14137;
  float _14138;
  float _14139;
  float _14140;
  float _14141;
  float _14142;
  float _14143;
  float _14148;
  float _14149;
  float _14150;
  float _14151;
  float _14163;
  float _14164;
  float _14165;
  float _14166;
  float _14167;
  float _14168;
  float _14169;
  float _14194;
  float _14227;
  float _14235;
  float _14284;
  float _14289;
  float _14293;
  float _14296;
  float _14316;
  float _14328;
  float _14541;
  float _14563;
  float _14575;
  float _14584;
  int _14585;
  float _14738;
  float _14739;
  float _14861;
  float _14862;
  float _14863;
  float _14864;
  float _14865;
  float _14866;
  float _14867;
  float _14872;
  float _14873;
  float _14874;
  float _14875;
  float _14887;
  float _14888;
  float _14889;
  float _14890;
  float _14891;
  float _14892;
  float _14893;
  float _14918;
  float _14951;
  float _14959;
  float _15009;
  float _15014;
  float _15018;
  float _15021;
  float _15200;
  float _15222;
  float _15232;
  float _15238;
  int _15239;
  float _15392;
  float _15393;
  float _15515;
  float _15516;
  float _15517;
  float _15518;
  float _15519;
  float _15520;
  float _15521;
  float _15526;
  float _15527;
  float _15528;
  float _15529;
  float _15541;
  float _15542;
  float _15543;
  float _15544;
  float _15545;
  float _15546;
  float _15547;
  float _15572;
  float _15605;
  float _15613;
  float _15663;
  float _15668;
  float _15672;
  float _15675;
  float _15682;
  float _15683;
  float _15728;
  float _15759;
  float _15783;
  float _15784;
  float _15785;
  float _15797;
  float _15798;
  float _15799;
  float _15812;
  float _15813;
  float _15814;
  float _16214;
  float _16215;
  float _16216;
  float _16217;
  float _16218;
  float _16219;
  float _16233;
  float _16234;
  float _16235;
  float _16236;
  int _16237;
  int _16238;
  float _16239;
  int _16240;
  int _16241;
  float _16242;
  float _16243;
  float _16244;
  float _16245;
  float _16246;
  float _16247;
  float _16248;
  float _16249;
  float _16250;
  float _16251;
  float _16277;
  float _16289;
  float _16506;
  float _16613;
  float _16653;
  float _16667;
  float _16668;
  float _16669;
  float _16670;
  float _16671;
  float _16672;
  float _16882;
  float _16901;
  float _16913;
  float _16927;
  int _16928;
  float _17082;
  float _17083;
  float _17205;
  float _17206;
  float _17207;
  float _17208;
  float _17209;
  float _17210;
  float _17211;
  float _17216;
  float _17217;
  float _17218;
  float _17219;
  float _17231;
  float _17232;
  float _17233;
  float _17234;
  float _17235;
  float _17236;
  float _17237;
  float _17262;
  float _17295;
  float _17303;
  float _17351;
  float _17356;
  float _17360;
  float _17363;
  float _17461;
  float _17462;
  float _17463;
  int _17508;
  float _17518;
  float _17519;
  int _17520;
  float _17585;
  float _17586;
  float _17590;
  float _17591;
  float _17621;
  int _17633;
  float _17634;
  float _17635;
  int _17636;
  float _17776;
  float _17777;
  bool _17807;
  float _17808;
  float _17809;
  float _17816;
  float _17817;
  int _17818;
  float _17822;
  float _17823;
  int _17824;
  float _17826;
  float _17827;
  int _17828;
  float _17853;
  float _17854;
  float _17855;
  float _17856;
  float _17857;
  float _17858;
  float _17859;
  float _17860;
  float _17861;
  int _17862;
  float _18090;
  float _18125;
  float _18126;
  float _18138;
  int _18139;
  float _18293;
  float _18294;
  float _18416;
  float _18417;
  float _18418;
  float _18419;
  float _18420;
  float _18421;
  float _18422;
  float _18427;
  float _18428;
  float _18429;
  float _18430;
  float _18442;
  float _18443;
  float _18444;
  float _18445;
  float _18446;
  float _18447;
  float _18448;
  float _18473;
  float _18506;
  float _18514;
  float _18563;
  float _18568;
  float _18572;
  float _18575;
  float _18595;
  float _18607;
  float _18820;
  float _18842;
  float _18854;
  float _18863;
  int _18864;
  float _19017;
  float _19018;
  float _19140;
  float _19141;
  float _19142;
  float _19143;
  float _19144;
  float _19145;
  float _19146;
  float _19151;
  float _19152;
  float _19153;
  float _19154;
  float _19166;
  float _19167;
  float _19168;
  float _19169;
  float _19170;
  float _19171;
  float _19172;
  float _19197;
  float _19230;
  float _19238;
  float _19288;
  float _19293;
  float _19297;
  float _19300;
  float _19479;
  float _19501;
  float _19511;
  float _19517;
  int _19518;
  float _19671;
  float _19672;
  float _19794;
  float _19795;
  float _19796;
  float _19797;
  float _19798;
  float _19799;
  float _19800;
  float _19805;
  float _19806;
  float _19807;
  float _19808;
  float _19820;
  float _19821;
  float _19822;
  float _19823;
  float _19824;
  float _19825;
  float _19826;
  float _19851;
  float _19884;
  float _19892;
  float _19942;
  float _19947;
  float _19951;
  float _19954;
  float _19961;
  float _19962;
  float _20007;
  float _20038;
  float _20051;
  float _20343;
  float _20344;
  float _20345;
  float _20346;
  float _20347;
  float _20348;
  float _20349;
  float _20350;
  float _20351;
  float _20352;
  float _20353;
  float _20434;
  float _20541;
  float _20637;
  float _20643;
  float _20790;
  float _20850;
  float _20891;
  float _20896;
  float _20932;
  float _20933;
  float _20934;
  float _20935;
  float _20936;
  float _20937;
  float _21042;
  float _21049;
  float _21050;
  float _21051;
  float _22717;
  float _22718;
  float _22719;
  float _22752;
  float _22753;
  float _22754;
  float _22828;
  float _22926;
  float _22927;
  float _22942;
  float _22972;
  float _23006;
  float _23032;
  float _23049;
  float _23075;
  float _23093;
  float _23102;
  float _23103;
  float _23104;
  float _23105;
  float _23116;
  float _23117;
  float _23118;
  float _23119;
  uint _89;
  float _93;
  float _96;
  float _97;
  float _98;
  float _99;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _129;
  float _131;
  float _134;
  float _136;
  float _137;
  float _138;
  float _140;
  float _142;
  float _143;
  float _144;
  float _145;
  float _147;
  float _148;
  float _151;
  float _152;
  float _154;
  float _166;
  float _168;
  float _170;
  float _171;
  float _172;
  float _174;
  float _175;
  float _176;
  float _180;
  float _181;
  float _183;
  float _184;
  float _194;
  float _195;
  float _200;
  float _203;
  float _209;
  float _217;
  float _234;
  float _235;
  float _238;
  float _246;
  float _253;
  bool _254;
  float _268;
  int _274;
  float _287;
  float _291;
  float _292;
  float _293;
  float _294;
  float _306;
  bool _307;
  float _309;
  float _311;
  float _312;
  float _315;
  float _322;
  float _324;
  float _327;
  float _329;
  float _330;
  float _336;
  float _337;
  float _339;
  float _340;
  float _347;
  float _348;
  float _356;
  float _357;
  float _358;
  float _359;
  float _365;
  float _366;
  float _373;
  float _375;
  float _377;
  float _379;
  float _380;
  float _382;
  float _397;
  float _408;
  float _410;
  float _411;
  float _414;
  float _425;
  float _427;
  float _428;
  float _431;
  float _443;
  float _444;
  float _446;
  float _447;
  float _454;
  float _462;
  float _464;
  float _465;
  bool _466;
  int _469;
  int _473;
  float _490;
  float _491;
  float _492;
  float _494;
  float _495;
  float _496;
  float _498;
  float _499;
  float _500;
  float _502;
  float _503;
  float _504;
  float _508;
  float _512;
  float _516;
  float _519;
  float _522;
  float _525;
  float _526;
  float _532;
  float _538;
  float _553;
  float _554;
  float _555;
  float _559;
  float _560;
  float _561;
  float _565;
  float _566;
  float _567;
  float _578;
  float _579;
  float _583;
  float _584;
  float _586;
  int _588;
  float _591;
  float _592;
  float _597;
  float _602;
  float _603;
  float _604;
  float _606;
  float _627;
  float _630;
  float _631;
  float _632;
  float _635;
  float _640;
  float _643;
  float _646;
  float _650;
  float _653;
  int _668;
  int _679;
  int _683;
  float _700;
  float _701;
  float _702;
  float _704;
  float _705;
  float _706;
  float _708;
  float _709;
  float _710;
  float _712;
  float _713;
  float _714;
  float _718;
  float _722;
  float _726;
  float _729;
  float _732;
  float _735;
  float _736;
  float _742;
  float _748;
  float _763;
  float _764;
  float _765;
  float _769;
  float _770;
  float _771;
  float _775;
  float _776;
  float _777;
  float _788;
  float _789;
  int _800;
  float _815;
  uint _821;
  float _844;
  float _854;
  float _855;
  float _857;
  float _859;
  float _861;
  float _862;
  float _866;
  float _867;
  float _868;
  int _870;
  int _871;
  float _874;
  float _875;
  float _877;
  float _878;
  float _883;
  float _884;
  float4 _890;
  int _897;
  int _901;
  int _905;
  float _909;
  float _910;
  float _911;
  float _913;
  float _914;
  float _915;
  float _916;
  float _920;
  float _922;
  float _927;
  float _929;
  float _930;
  float _931;
  float _932;
  float _933;
  float _935;
  float _937;
  float _939;
  float _948;
  float _954;
  float _960;
  float _962;
  float _963;
  float _964;
  float _969;
  float _971;
  float _973;
  float _974;
  float _975;
  float _976;
  float _978;
  float _1005;
  float _1007;
  float _1011;
  float _1012;
  float _1014;
  float _1024;
  float _1031;
  float _1043;
  bool _1044;
  float _1046;
  int _1057;
  int _1059;
  bool _1060;
  int _1064;
  bool _1066;
  float _1080;
  float _1081;
  float _1082;
  float _1084;
  float _1085;
  float _1086;
  float _1088;
  float _1089;
  float _1090;
  float _1092;
  float _1093;
  float _1094;
  float _1098;
  float _1102;
  float _1106;
  float _1108;
  float _1114;
  float _1118;
  float _1121;
  float _1124;
  float _1129;
  float _1158;
  float _1163;
  float _1164;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1171;
  float _1172;
  int _1174;
  int _1175;
  float _1177;
  float _1178;
  float _1179;
  float _1180;
  float _1182;
  float _1183;
  float _1184;
  float _1185;
  float _1187;
  float _1188;
  float _1189;
  float _1191;
  float _1192;
  float _1193;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1204;
  float _1228;
  float _1229;
  float _1237;
  float _1242;
  float _1246;
  float _1247;
  bool _1248;
  bool _1249;
  float _1253;
  float _1259;
  float _1262;
  float _1264;
  bool _1267;
  bool _1268;
  bool _1269;
  bool _1270;
  float _1280;
  float _1281;
  float _1292;
  float _1294;
  float _1295;
  float _1296;
  float _1301;
  float _1310;
  float _1313;
  float _1314;
  float _1315;
  float _1326;
  float _1328;
  float _1332;
  float _1339;
  float _1340;
  float _1341;
  float _1344;
  float _1347;
  float _1364;
  float _1365;
  float _1366;
  float _1384;
  float _1388;
  float _1411;
  bool _1414;
  bool _1415;
  bool _1416;
  bool _1417;
  float _1449;
  float _1455;
  int _1466;
  bool _1475;
  bool _1481;
  int _1483;
  uint _1486;
  float _1488;
  float _1515;
  float _1516;
  float _1518;
  float _1519;
  float _1521;
  float _1522;
  float _1523;
  float _1524;
  float _1525;
  float _1528;
  float _1530;
  float _1531;
  float _1532;
  float _1535;
  float _1538;
  float _1546;
  float _1553;
  bool _1554;
  float _1578;
  float4 _1585;
  float _1590;
  float _1591;
  float _1592;
  float4 _1621;
  float _1636;
  float _1637;
  float _1638;
  float _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1646;
  float _1648;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1659;
  float _1660;
  float _1664;
  float _1665;
  float _1667;
  float _1668;
  float _1669;
  float _1670;
  float _1676;
  float _1682;
  float _1688;
  float _1690;
  float _1691;
  float _1692;
  float _1696;
  float _1697;
  float _1698;
  float _1700;
  float _1701;
  float _1702;
  float _1703;
  float _1704;
  float _1705;
  float _1706;
  float _1713;
  float _1714;
  float _1717;
  float _1720;
  float _1734;
  float _1736;
  float _1740;
  float _1741;
  float _1743;
  float _1753;
  float _1760;
  float _1765;
  float _1767;
  float _1768;
  float _1773;
  float _1782;
  float _1784;
  float _1785;
  float _1786;
  float _1788;
  float _1792;
  float _1793;
  float _1794;
  float _1802;
  float _1809;
  float _1810;
  float _1811;
  float _1835;
  float _1842;
  float _1855;
  float _1864;
  int _1868;
  bool _1870;
  float _1885;
  float _1886;
  float _1887;
  float _1889;
  float _1890;
  float _1891;
  float _1893;
  float _1894;
  float _1895;
  float _1897;
  float _1898;
  float _1899;
  float _1903;
  float _1907;
  float _1911;
  float _1913;
  float _1919;
  float _1923;
  float _1926;
  float _1929;
  float _1934;
  float _1963;
  float _1964;
  float _1965;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  int _1977;
  int _1978;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _1985;
  float _1986;
  float _1987;
  float _1988;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  float _1995;
  float _1996;
  float _1997;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2004;
  float _2005;
  float _2006;
  float _2012;
  float _2036;
  float _2037;
  float _2045;
  float _2050;
  float _2054;
  float _2055;
  bool _2056;
  bool _2057;
  float _2061;
  float _2067;
  float _2070;
  float _2072;
  bool _2075;
  bool _2076;
  bool _2077;
  bool _2078;
  float _2088;
  float _2089;
  float _2100;
  float _2102;
  float _2103;
  float _2104;
  float _2109;
  float _2118;
  float _2121;
  float _2122;
  float _2123;
  float _2134;
  float _2136;
  float _2140;
  float _2147;
  float _2148;
  float _2149;
  float _2152;
  float _2155;
  float _2172;
  float _2173;
  float _2174;
  float _2192;
  float _2196;
  float _2219;
  bool _2222;
  bool _2223;
  bool _2224;
  bool _2225;
  float _2257;
  float _2263;
  float _2268;
  float _2275;
  float _2279;
  float _2305;
  int _2318;
  float _2327;
  float _2341;
  float _2350;
  float _2358;
  float _2359;
  float _2360;
  float _2363;
  float _2367;
  float _2369;
  float _2370;
  float _2371;
  float _2372;
  float _2373;
  float _2374;
  float _2375;
  float _2376;
  float _2378;
  float _2379;
  float _2402;
  float _2408;
  float _2410;
  int _2416;
  int _2418;
  float _2441;
  float _2442;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2449;
  float _2450;
  float _2451;
  float _2453;
  float _2454;
  float _2455;
  float _2457;
  float _2458;
  float _2459;
  float _2460;
  float _2462;
  float _2464;
  float _2465;
  float _2467;
  float _2468;
  float _2469;
  float _2473;
  float _2477;
  float _2481;
  float _2483;
  float _2487;
  float _2488;
  float _2489;
  float _2490;
  float _2491;
  float _2492;
  float _2493;
  float _2504;
  float _2507;
  float _2508;
  float _2511;
  float _2513;
  float _2520;
  float _2530;
  float _2536;
  float _2544;
  int _2571;
  float _2584;
  float _2602;
  float _2604;
  float _2611;
  float _2612;
  float _2613;
  float _2614;
  float _2621;
  float _2627;
  float _2628;
  float _2634;
  float _2642;
  float _2643;
  float _2646;
  float _2647;
  bool _2648;
  float _2674;
  float _2681;
  float _2682;
  float _2684;
  bool _2687;
  float _2688;
  float _2689;
  float _2690;
  bool _2691;
  float _2700;
  float _2703;
  float _2709;
  float _2730;
  float _2731;
  float _2736;
  float _2738;
  float _2740;
  float _2746;
  float _2749;
  float _2750;
  float _2754;
  int _2765;
  float _2782;
  float _2783;
  float _2784;
  float _2786;
  float _2787;
  float _2788;
  float _2790;
  float _2791;
  float _2792;
  float _2794;
  float _2795;
  float _2796;
  float _2800;
  float _2804;
  float _2808;
  float2 _2832;
  int _2840;
  float _2853;
  float _2859;
  float _2894;
  float _2895;
  float _2896;
  float _2898;
  float _2899;
  float _2900;
  float _2902;
  float _2903;
  float _2904;
  float _2906;
  float _2907;
  float _2908;
  float _2912;
  float _2916;
  float _2920;
  float _2923;
  float _2926;
  float _2929;
  float _2930;
  float _2936;
  float _2942;
  float _2957;
  float _2958;
  float _2959;
  float _2963;
  float _2964;
  float _2965;
  float _2969;
  float _2970;
  float _2971;
  float _2982;
  float _2983;
  float _2987;
  float _2988;
  float _2990;
  int _2992;
  float _2995;
  float _2996;
  float _3001;
  float _3006;
  float _3007;
  float _3008;
  float _3010;
  float _3031;
  float _3034;
  float _3035;
  float _3036;
  float _3039;
  float _3044;
  float _3047;
  float _3050;
  float _3054;
  float _3057;
  int _3072;
  float _3082;
  float _3086;
  int _3107;
  float _3108;
  float _3112;
  float _3116;
  float _3117;
  float _3118;
  float _3120;
  float _3121;
  float _3122;
  float _3123;
  float _3127;
  float _3129;
  float _3133;
  float _3137;
  float _3138;
  bool _3139;
  float _3153;
  float _3155;
  float _3157;
  float _3158;
  float _3159;
  float _3160;
  float _3161;
  float _3162;
  float _3163;
  float _3169;
  float _3176;
  float _3182;
  float _3184;
  float _3185;
  float _3186;
  float _3190;
  float _3191;
  float _3192;
  float _3194;
  float _3195;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3208;
  float _3209;
  float _3212;
  float _3215;
  float _3229;
  float _3231;
  float _3235;
  float _3236;
  float _3238;
  float _3248;
  float _3255;
  float _3260;
  float _3262;
  float _3263;
  float _3268;
  float _3277;
  float _3279;
  float _3280;
  float _3281;
  float _3283;
  float _3287;
  float _3288;
  float _3289;
  float _3297;
  float _3305;
  float _3306;
  float _3307;
  float _3308;
  float _3334;
  float _3335;
  float _3340;
  float _3345;
  float _3350;
  int _3369;
  int _3371;
  int _3375;
  bool _3377;
  float _3389;
  float _3390;
  float _3391;
  float _3393;
  float _3394;
  float _3395;
  float _3397;
  float _3398;
  float _3399;
  float _3401;
  float _3402;
  float _3403;
  float _3407;
  float _3411;
  float _3415;
  float _3417;
  float _3423;
  float _3427;
  float _3430;
  float _3433;
  float _3438;
  float _3467;
  float _3468;
  float _3469;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3476;
  float _3477;
  float _3478;
  float _3479;
  int _3481;
  int _3482;
  float _3484;
  float _3485;
  float _3486;
  float _3487;
  float _3489;
  float _3490;
  float _3491;
  float _3492;
  float _3494;
  float _3495;
  float _3496;
  float _3497;
  float _3499;
  float _3500;
  float _3501;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3512;
  float _3536;
  float _3537;
  float _3545;
  float _3550;
  float _3554;
  float _3555;
  bool _3556;
  bool _3557;
  float _3561;
  float _3567;
  float _3570;
  float _3572;
  bool _3575;
  bool _3576;
  bool _3577;
  bool _3578;
  float _3588;
  float _3589;
  float _3600;
  float _3602;
  float _3603;
  float _3604;
  float _3609;
  float _3618;
  float _3621;
  float _3622;
  float _3623;
  float _3634;
  float _3636;
  float _3640;
  float _3647;
  float _3648;
  float _3649;
  float _3652;
  float _3655;
  float _3672;
  float _3673;
  float _3674;
  float _3692;
  float _3696;
  float _3719;
  bool _3722;
  bool _3723;
  bool _3724;
  bool _3725;
  float _3757;
  float _3763;
  float _3768;
  float _3776;
  float _3780;
  int _3810;
  float _3818;
  float _3822;
  float _3823;
  float _3837;
  float _3838;
  float _3839;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3844;
  int _3845;
  float _3850;
  int _3854;
  float _3858;
  float _3859;
  float4 _3867;
  int _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3875;
  float _3879;
  float _3884;
  float _3886;
  float _3888;
  float _3889;
  float _3890;
  float _3891;
  float _3892;
  float _3893;
  float _3894;
  float _3895;
  float _3897;
  float _3903;
  float _3909;
  float _3915;
  float _3917;
  float _3918;
  float _3919;
  float _3923;
  float _3924;
  float _3925;
  float _3927;
  float _3928;
  float _3929;
  float _3930;
  float _3931;
  float _3932;
  float _3933;
  float _3940;
  float _3941;
  float _3944;
  float _3947;
  float _3961;
  float _3963;
  float _3967;
  float _3968;
  float _3970;
  float _3980;
  float _3987;
  float _3992;
  float _3994;
  float _3995;
  float _4000;
  float _4009;
  float _4011;
  float _4012;
  float _4013;
  float _4015;
  float _4019;
  float _4020;
  float _4021;
  float _4029;
  float _4036;
  float _4037;
  float _4038;
  float _4064;
  float _4065;
  float _4072;
  float _4084;
  bool _4085;
  float _4087;
  int _4097;
  bool _4099;
  bool _4102;
  float _4113;
  float _4114;
  float _4115;
  float _4117;
  float _4118;
  float _4119;
  float _4121;
  float _4122;
  float _4123;
  float _4125;
  float _4126;
  float _4127;
  float _4131;
  float _4135;
  float _4139;
  float _4141;
  float _4147;
  float _4151;
  float _4154;
  float _4157;
  float _4162;
  float _4191;
  float _4192;
  float _4193;
  float _4195;
  float _4196;
  float _4197;
  float _4198;
  float _4200;
  float _4201;
  float _4202;
  float _4203;
  int _4205;
  int _4206;
  float _4208;
  float _4209;
  float _4210;
  float _4211;
  float _4213;
  float _4214;
  float _4215;
  float _4216;
  float _4218;
  float _4219;
  float _4220;
  float _4221;
  float _4223;
  float _4224;
  float _4225;
  float _4227;
  float _4228;
  float _4229;
  float _4230;
  float _4236;
  float _4260;
  float _4261;
  float _4269;
  float _4274;
  float _4278;
  float _4279;
  bool _4280;
  bool _4281;
  float _4285;
  float _4291;
  float _4294;
  float _4296;
  bool _4299;
  bool _4300;
  bool _4301;
  bool _4302;
  float _4312;
  float _4313;
  float _4324;
  float _4326;
  float _4327;
  float _4328;
  float _4333;
  float _4342;
  float _4345;
  float _4346;
  float _4347;
  float _4358;
  float _4360;
  float _4364;
  float _4371;
  float _4372;
  float _4373;
  float _4376;
  float _4379;
  float _4396;
  float _4397;
  float _4398;
  float _4416;
  float _4420;
  float _4443;
  bool _4446;
  bool _4447;
  bool _4448;
  bool _4449;
  float _4481;
  float _4487;
  float _4492;
  float _4501;
  float _4505;
  int _4535;
  float _4544;
  float _4545;
  float _4546;
  float _4550;
  float _4555;
  float _4562;
  float _4568;
  float _4574;
  float _4576;
  float _4577;
  float _4578;
  float _4582;
  float _4583;
  float _4584;
  float _4586;
  float _4587;
  float _4588;
  float _4589;
  float _4590;
  float _4591;
  float _4592;
  float _4599;
  float _4600;
  float _4603;
  float _4606;
  float _4620;
  float _4622;
  float _4626;
  float _4627;
  float _4629;
  float _4639;
  float _4646;
  float _4651;
  float _4653;
  float _4654;
  float _4659;
  float _4668;
  float _4670;
  float _4671;
  float _4672;
  float _4674;
  float _4678;
  float _4679;
  float _4680;
  float _4688;
  float _4695;
  float _4696;
  float _4697;
  float _4723;
  float _4724;
  float _4731;
  float _4744;
  bool _4756;
  float _4767;
  float _4768;
  float _4769;
  float _4771;
  float _4772;
  float _4773;
  float _4775;
  float _4776;
  float _4777;
  float _4779;
  float _4780;
  float _4781;
  float _4785;
  float _4789;
  float _4793;
  float _4795;
  float _4801;
  float _4805;
  float _4808;
  float _4811;
  float _4816;
  float _4845;
  float _4846;
  float _4847;
  float _4849;
  float _4850;
  float _4851;
  float _4852;
  float _4854;
  float _4855;
  float _4856;
  float _4857;
  int _4859;
  int _4860;
  float _4862;
  float _4863;
  float _4864;
  float _4865;
  float _4867;
  float _4868;
  float _4869;
  float _4870;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4877;
  float _4878;
  float _4879;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4890;
  float _4914;
  float _4915;
  float _4923;
  float _4928;
  float _4932;
  float _4933;
  bool _4934;
  bool _4935;
  float _4939;
  float _4945;
  float _4948;
  float _4950;
  bool _4953;
  bool _4954;
  bool _4955;
  bool _4956;
  float _4966;
  float _4967;
  float _4978;
  float _4980;
  float _4981;
  float _4982;
  float _4987;
  float _4996;
  float _4999;
  float _5000;
  float _5001;
  float _5012;
  float _5014;
  float _5018;
  float _5025;
  float _5026;
  float _5027;
  float _5030;
  float _5033;
  float _5050;
  float _5051;
  float _5052;
  float _5070;
  float _5074;
  float _5097;
  bool _5100;
  bool _5101;
  bool _5102;
  bool _5103;
  float _5135;
  float _5141;
  float _5146;
  float _5155;
  float _5159;
  int _5189;
  float _5204;
  float _5205;
  float _5208;
  float _5216;
  float _5218;
  float _5225;
  float _5250;
  float2 _5253;
  float _5256;
  float2 _5280;
  float _5284;
  float _5285;
  float _5286;
  bool _5290;
  float _5292;
  float _5306;
  float _5312;
  float _5321;
  float _5339;
  float _5344;
  float _5345;
  float _5346;
  float _5347;
  float _5348;
  float _5349;
  int _5353;
  float _5356;
  float _5359;
  float _5361;
  float _5365;
  float _5366;
  float _5368;
  float _5369;
  float _5370;
  float _5372;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5385;
  float _5386;
  float _5388;
  float _5389;
  float _5394;
  float _5395;
  float _5396;
  float _5412;
  float _5419;
  float _5423;
  float _5425;
  float _5426;
  float _5430;
  float _5432;
  float _5438;
  float _5452;
  float _5461;
  float _5462;
  float _5463;
  float _5476;
  float _5477;
  float _5478;
  float _5479;
  float _5480;
  float _5481;
  float _5491;
  float _5492;
  float _5493;
  float _5500;
  float _5507;
  float _5514;
  float _5515;
  float _5517;
  float _5518;
  float _5519;
  float _5521;
  float _5523;
  float _5528;
  float _5529;
  float _5530;
  float _5547;
  float _5551;
  float _5552;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5572;
  float _5577;
  float _5583;
  float _5605;
  float _5615;
  float _5625;
  float _5628;
  float _5629;
  float _5630;
  float _5643;
  float _5644;
  float _5647;
  float _5648;
  float _5655;
  float _5656;
  float _5657;
  float _5674;
  float _5676;
  float _5677;
  float _5681;
  float _5685;
  float _5698;
  float _5699;
  float _5706;
  float _5707;
  float _5708;
  float _5740;
  uint _5772;
  float _5799;
  float _5802;
  float _5804;
  float _5805;
  float _5809;
  float _5821;
  float _5834;
  float _5835;
  float _5836;
  float _5838;
  float _5839;
  float _5840;
  float _5841;
  float _5845;
  float _5846;
  float _5849;
  float _5850;
  float _5854;
  float _5855;
  float _5858;
  float _5859;
  float _5860;
  float _5861;
  float _5862;
  float _5863;
  float _5864;
  float _5865;
  float _5867;
  float _5869;
  float _5871;
  float _5878;
  float _5883;
  float _5884;
  float _5885;
  float _5886;
  float _5887;
  float _5888;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float4 _5903;
  float _5911;
  float _5913;
  float _5914;
  float _5915;
  float _5916;
  float4 _5925;
  float _5931;
  float _5934;
  float _5935;
  float _5938;
  float _5939;
  float _5940;
  float _5941;
  float4 _5950;
  float _5964;
  float _5965;
  float _5966;
  float _5976;
  float _5977;
  float _5978;
  float _5988;
  float _5989;
  float _5990;
  float _6000;
  float _6001;
  float _6002;
  float _6004;
  float _6009;
  float _6014;
  float _6019;
  float _6023;
  float _6024;
  float _6025;
  float _6031;
  float _6034;
  float _6038;
  float _6047;
  float _6048;
  float _6050;
  float _6051;
  float _6076;
  int _6079;
  float _6088;
  float _6091;
  float _6092;
  float _6093;
  float _6095;
  float _6096;
  float _6098;
  float _6099;
  float _6100;
  float _6101;
  float _6102;
  float _6105;
  float _6107;
  float _6108;
  float _6109;
  float _6112;
  float _6115;
  float _6123;
  float _6130;
  bool _6131;
  float _6155;
  float4 _6163;
  float _6168;
  float _6169;
  float _6170;
  float4 _6199;
  float _6214;
  float _6215;
  float _6216;
  float _6218;
  float _6219;
  float _6220;
  float _6221;
  float _6222;
  float _6224;
  float _6226;
  float _6231;
  float _6232;
  float _6234;
  float _6235;
  float _6236;
  float _6237;
  float _6240;
  float _6241;
  float _6243;
  float _6247;
  float _6248;
  float _6250;
  float _6252;
  float _6253;
  float _6254;
  float _6255;
  float _6256;
  float _6257;
  float _6259;
  float _6260;
  float _6267;
  float _6274;
  float _6279;
  float _6281;
  float _6282;
  float _6283;
  float _6287;
  float _6288;
  float _6289;
  float _6291;
  float _6292;
  float _6293;
  float _6294;
  float _6295;
  float _6302;
  float _6303;
  float _6306;
  float _6309;
  float _6323;
  float _6325;
  float _6329;
  float _6330;
  float _6331;
  float _6341;
  float _6348;
  float _6353;
  float _6355;
  float _6356;
  float _6361;
  float _6370;
  float _6372;
  float _6373;
  float _6374;
  float _6376;
  float _6380;
  float _6381;
  float _6382;
  float _6390;
  float _6397;
  float _6398;
  float _6399;
  float _6423;
  float _6430;
  float _6442;
  float _6445;
  int _6456;
  int _6458;
  int _6463;
  bool _6465;
  float _6477;
  float _6478;
  float _6479;
  float _6481;
  float _6482;
  float _6483;
  float _6485;
  float _6486;
  float _6487;
  float _6489;
  float _6490;
  float _6491;
  float _6495;
  float _6499;
  float _6503;
  float _6505;
  float _6511;
  float _6515;
  float _6518;
  float _6521;
  float _6526;
  float _6555;
  float _6556;
  float _6557;
  float _6559;
  float _6560;
  float _6561;
  float _6562;
  float _6564;
  float _6565;
  float _6566;
  float _6567;
  int _6569;
  int _6570;
  float _6572;
  float _6573;
  float _6574;
  float _6575;
  float _6577;
  float _6578;
  float _6579;
  float _6580;
  float _6582;
  float _6583;
  float _6584;
  float _6585;
  float _6587;
  float _6588;
  float _6589;
  float _6591;
  float _6592;
  float _6593;
  float _6594;
  float _6600;
  float _6624;
  float _6625;
  float _6633;
  float _6638;
  float _6642;
  float _6643;
  bool _6644;
  bool _6645;
  float _6649;
  float _6655;
  float _6658;
  float _6660;
  bool _6663;
  bool _6664;
  bool _6665;
  bool _6666;
  float _6676;
  float _6677;
  float _6688;
  float _6690;
  float _6691;
  float _6692;
  float _6697;
  float _6706;
  float _6709;
  float _6710;
  float _6711;
  float _6722;
  float _6724;
  float _6728;
  float _6735;
  float _6736;
  float _6737;
  float _6740;
  float _6743;
  float _6760;
  float _6761;
  float _6762;
  float _6780;
  float _6784;
  float _6807;
  bool _6810;
  bool _6811;
  bool _6812;
  bool _6813;
  float _6845;
  float _6851;
  float _6856;
  float _6863;
  float _6867;
  int _6897;
  float _6906;
  float _6907;
  float _6910;
  float _6914;
  float _6916;
  float _6917;
  float _6918;
  float _6919;
  float _6920;
  float _6921;
  float _6942;
  float _6948;
  float _6950;
  float _6955;
  float _6958;
  float _6963;
  float _6967;
  float _6968;
  float _6970;
  bool _6973;
  float _6974;
  float _6975;
  float _6976;
  bool _6977;
  float _6986;
  float _6989;
  float _6995;
  float _7016;
  float _7017;
  float _7018;
  float _7023;
  float _7025;
  float _7027;
  float _7033;
  float _7036;
  float _7037;
  float _7041;
  int _7052;
  float _7069;
  float _7070;
  float _7071;
  float _7073;
  float _7074;
  float _7075;
  float _7077;
  float _7078;
  float _7079;
  float _7081;
  float _7082;
  float _7083;
  float _7087;
  float _7091;
  float _7095;
  float2 _7119;
  int _7127;
  float _7140;
  float _7146;
  float _7181;
  float _7182;
  float _7183;
  float _7185;
  float _7186;
  float _7187;
  float _7189;
  float _7190;
  float _7191;
  float _7193;
  float _7194;
  float _7195;
  float _7199;
  float _7203;
  float _7207;
  float _7210;
  float _7213;
  float _7216;
  float _7217;
  float _7223;
  float _7229;
  float _7244;
  float _7245;
  float _7246;
  float _7250;
  float _7251;
  float _7252;
  float _7256;
  float _7257;
  float _7258;
  float _7269;
  float _7270;
  float _7274;
  float _7275;
  float _7277;
  int _7279;
  float _7282;
  float _7283;
  float _7288;
  float _7293;
  float _7294;
  float _7295;
  float _7297;
  float _7318;
  float _7321;
  float _7322;
  float _7323;
  float _7326;
  float _7331;
  float _7334;
  float _7337;
  float _7341;
  float _7344;
  int _7359;
  float _7369;
  float _7373;
  int _7381;
  int _7382;
  float _7385;
  float _7386;
  float _7387;
  float _7388;
  float _7393;
  float _7394;
  int _7416;
  float _7417;
  float _7421;
  float _7425;
  float _7426;
  float _7427;
  float _7429;
  float _7430;
  float _7431;
  float _7432;
  float _7436;
  float _7438;
  float _7442;
  float _7446;
  float _7447;
  bool _7448;
  float _7462;
  float _7464;
  float _7466;
  float _7467;
  float _7468;
  float _7469;
  float _7470;
  float _7471;
  float _7472;
  float _7478;
  float _7485;
  float _7491;
  float _7493;
  float _7494;
  float _7495;
  float _7499;
  float _7500;
  float _7501;
  float _7503;
  float _7504;
  float _7506;
  float _7507;
  float _7508;
  float _7509;
  float _7510;
  float _7517;
  float _7518;
  float _7521;
  float _7524;
  float _7538;
  float _7540;
  float _7544;
  float _7545;
  float _7547;
  float _7557;
  float _7564;
  float _7569;
  float _7571;
  float _7572;
  float _7577;
  float _7586;
  float _7588;
  float _7589;
  float _7590;
  float _7592;
  float _7596;
  float _7597;
  float _7598;
  float _7606;
  float _7614;
  float _7615;
  float _7616;
  float _7617;
  float _7643;
  float _7644;
  float _7649;
  float _7654;
  float _7659;
  int _7678;
  int _7680;
  int _7684;
  bool _7686;
  float _7698;
  float _7699;
  float _7700;
  float _7702;
  float _7703;
  float _7704;
  float _7706;
  float _7707;
  float _7708;
  float _7710;
  float _7711;
  float _7712;
  float _7716;
  float _7720;
  float _7724;
  float _7726;
  float _7732;
  float _7736;
  float _7739;
  float _7742;
  float _7747;
  float _7776;
  float _7777;
  float _7778;
  float _7780;
  float _7781;
  float _7782;
  float _7783;
  float _7785;
  float _7786;
  float _7787;
  float _7788;
  int _7790;
  int _7791;
  float _7793;
  float _7794;
  float _7795;
  float _7796;
  float _7798;
  float _7799;
  float _7800;
  float _7801;
  float _7803;
  float _7804;
  float _7805;
  float _7806;
  float _7808;
  float _7809;
  float _7810;
  float _7812;
  float _7813;
  float _7814;
  float _7815;
  float _7821;
  float _7845;
  float _7846;
  float _7854;
  float _7859;
  float _7863;
  float _7864;
  bool _7865;
  bool _7866;
  float _7870;
  float _7876;
  float _7879;
  float _7881;
  bool _7884;
  bool _7885;
  bool _7886;
  bool _7887;
  float _7897;
  float _7898;
  float _7909;
  float _7911;
  float _7912;
  float _7913;
  float _7918;
  float _7927;
  float _7930;
  float _7931;
  float _7932;
  float _7943;
  float _7945;
  float _7949;
  float _7956;
  float _7957;
  float _7958;
  float _7961;
  float _7964;
  float _7981;
  float _7982;
  float _7983;
  float _8001;
  float _8005;
  float _8028;
  bool _8031;
  bool _8032;
  bool _8033;
  bool _8034;
  float _8066;
  float _8072;
  float _8077;
  float _8085;
  float _8089;
  int _8119;
  float _8127;
  float _8131;
  float _8132;
  float _8146;
  float _8147;
  float _8148;
  float _8149;
  float _8150;
  float _8151;
  float _8152;
  float _8153;
  int _8154;
  float _8159;
  int _8163;
  float _8167;
  float _8168;
  float4 _8176;
  int _8180;
  float _8181;
  float _8182;
  float _8183;
  float _8184;
  float _8188;
  float _8193;
  float _8195;
  float _8197;
  float _8198;
  float _8199;
  float _8200;
  float _8201;
  float _8202;
  float _8203;
  float _8204;
  float _8206;
  float _8212;
  float _8218;
  float _8224;
  float _8226;
  float _8227;
  float _8228;
  float _8232;
  float _8233;
  float _8234;
  float _8236;
  float _8237;
  float _8238;
  float _8239;
  float _8240;
  float _8241;
  float _8242;
  float _8249;
  float _8250;
  float _8253;
  float _8256;
  float _8270;
  float _8272;
  float _8276;
  float _8277;
  float _8279;
  float _8289;
  float _8296;
  float _8301;
  float _8303;
  float _8304;
  float _8309;
  float _8318;
  float _8320;
  float _8321;
  float _8322;
  float _8324;
  float _8328;
  float _8329;
  float _8330;
  float _8338;
  float _8345;
  float _8346;
  float _8347;
  float _8373;
  float _8374;
  float _8381;
  float _8393;
  bool _8394;
  float _8396;
  int _8406;
  bool _8408;
  bool _8411;
  float _8422;
  float _8423;
  float _8424;
  float _8426;
  float _8427;
  float _8428;
  float _8430;
  float _8431;
  float _8432;
  float _8434;
  float _8435;
  float _8436;
  float _8440;
  float _8444;
  float _8448;
  float _8450;
  float _8456;
  float _8460;
  float _8463;
  float _8466;
  float _8471;
  float _8500;
  float _8501;
  float _8502;
  float _8504;
  float _8505;
  float _8506;
  float _8507;
  float _8509;
  float _8510;
  float _8511;
  float _8512;
  int _8514;
  int _8515;
  float _8517;
  float _8518;
  float _8519;
  float _8520;
  float _8522;
  float _8523;
  float _8524;
  float _8525;
  float _8527;
  float _8528;
  float _8529;
  float _8530;
  float _8532;
  float _8533;
  float _8534;
  float _8536;
  float _8537;
  float _8538;
  float _8539;
  float _8545;
  float _8569;
  float _8570;
  float _8578;
  float _8583;
  float _8587;
  float _8588;
  bool _8589;
  bool _8590;
  float _8594;
  float _8600;
  float _8603;
  float _8605;
  bool _8608;
  bool _8609;
  bool _8610;
  bool _8611;
  float _8621;
  float _8622;
  float _8633;
  float _8635;
  float _8636;
  float _8637;
  float _8642;
  float _8651;
  float _8654;
  float _8655;
  float _8656;
  float _8667;
  float _8669;
  float _8673;
  float _8680;
  float _8681;
  float _8682;
  float _8685;
  float _8688;
  float _8705;
  float _8706;
  float _8707;
  float _8725;
  float _8729;
  float _8752;
  bool _8755;
  bool _8756;
  bool _8757;
  bool _8758;
  float _8790;
  float _8796;
  float _8801;
  float _8810;
  float _8814;
  int _8844;
  float _8853;
  float _8854;
  float _8855;
  float _8859;
  float _8864;
  float _8871;
  float _8877;
  float _8883;
  float _8885;
  float _8886;
  float _8887;
  float _8891;
  float _8892;
  float _8893;
  float _8895;
  float _8896;
  float _8897;
  float _8898;
  float _8899;
  float _8900;
  float _8901;
  float _8908;
  float _8909;
  float _8912;
  float _8915;
  float _8929;
  float _8931;
  float _8935;
  float _8936;
  float _8938;
  float _8948;
  float _8955;
  float _8960;
  float _8962;
  float _8963;
  float _8968;
  float _8977;
  float _8979;
  float _8980;
  float _8981;
  float _8983;
  float _8987;
  float _8988;
  float _8989;
  float _8997;
  float _9004;
  float _9005;
  float _9006;
  float _9032;
  float _9033;
  float _9040;
  float _9053;
  bool _9065;
  float _9076;
  float _9077;
  float _9078;
  float _9080;
  float _9081;
  float _9082;
  float _9084;
  float _9085;
  float _9086;
  float _9088;
  float _9089;
  float _9090;
  float _9094;
  float _9098;
  float _9102;
  float _9104;
  float _9110;
  float _9114;
  float _9117;
  float _9120;
  float _9125;
  float _9154;
  float _9155;
  float _9156;
  float _9158;
  float _9159;
  float _9160;
  float _9161;
  float _9163;
  float _9164;
  float _9165;
  float _9166;
  int _9168;
  int _9169;
  float _9171;
  float _9172;
  float _9173;
  float _9174;
  float _9176;
  float _9177;
  float _9178;
  float _9179;
  float _9181;
  float _9182;
  float _9183;
  float _9184;
  float _9186;
  float _9187;
  float _9188;
  float _9190;
  float _9191;
  float _9192;
  float _9193;
  float _9199;
  float _9223;
  float _9224;
  float _9232;
  float _9237;
  float _9241;
  float _9242;
  bool _9243;
  bool _9244;
  float _9248;
  float _9254;
  float _9257;
  float _9259;
  bool _9262;
  bool _9263;
  bool _9264;
  bool _9265;
  float _9275;
  float _9276;
  float _9287;
  float _9289;
  float _9290;
  float _9291;
  float _9296;
  float _9305;
  float _9308;
  float _9309;
  float _9310;
  float _9321;
  float _9323;
  float _9327;
  float _9334;
  float _9335;
  float _9336;
  float _9339;
  float _9342;
  float _9359;
  float _9360;
  float _9361;
  float _9379;
  float _9383;
  float _9406;
  bool _9409;
  bool _9410;
  bool _9411;
  bool _9412;
  float _9444;
  float _9450;
  float _9455;
  float _9464;
  float _9468;
  int _9498;
  float _9513;
  float _9514;
  float _9517;
  float _9525;
  float _9527;
  float _9534;
  float _9559;
  float2 _9562;
  float _9565;
  float2 _9589;
  float _9593;
  float _9594;
  float _9595;
  float _9610;
  float _9611;
  float _9612;
  float _9613;
  float _9614;
  float _9615;
  int _9619;
  float _9622;
  float _9625;
  float _9627;
  float _9631;
  float _9632;
  float _9634;
  float _9635;
  float _9638;
  float _9643;
  float _9644;
  float _9645;
  float _9646;
  float _9647;
  float _9649;
  float _9651;
  float _9654;
  float _9660;
  float _9661;
  float _9662;
  float _9678;
  float _9685;
  float _9689;
  float _9691;
  float _9692;
  float _9696;
  float _9698;
  float _9704;
  float _9711;
  float _9719;
  float _9728;
  float _9729;
  float _9730;
  float _9743;
  float _9744;
  float _9745;
  float _9746;
  float _9747;
  float _9748;
  float _9749;
  float _9750;
  float _9772;
  float _9776;
  float _9785;
  float _9786;
  float _9787;
  float _9800;
  float _9801;
  float _9802;
  float _9803;
  float _9807;
  float _9808;
  float _9822;
  float _9823;
  float _9824;
  float _9825;
  float _9828;
  float _9833;
  float _9839;
  float _9846;
  float _9847;
  float _9848;
  float _9852;
  float _9912;
  float _9913;
  float _9915;
  float _9917;
  float _9921;
  float _9922;
  float _9924;
  float _9925;
  float _9926;
  float _9928;
  float _9929;
  float _9930;
  float _9936;
  float _9937;
  float _9938;
  float _9939;
  float _9942;
  float _9944;
  float _9946;
  float _9947;
  float _9949;
  float _9951;
  float _9957;
  float _9958;
  float _9964;
  bool _9965;
  float _9989;
  float _9994;
  float4 _9997;
  float4 _10002;
  float _10007;
  float _10009;
  float _10010;
  float _10014;
  float _10020;
  float _10021;
  float _10028;
  float _10029;
  float4 _10034;
  float4 _10039;
  float _10043;
  float _10049;
  float _10050;
  float _10051;
  float _10052;
  float _10055;
  float _10058;
  float _10065;
  float _10071;
  bool _10072;
  float _10096;
  float _10101;
  float4 _10102;
  float4 _10106;
  float4 _10116;
  float4 _10120;
  float _10133;
  float _10134;
  float _10135;
  float _10136;
  float _10137;
  float _10138;
  float _10144;
  float _10145;
  float _10146;
  float _10151;
  float _10152;
  float _10154;
  float _10155;
  float _10156;
  float _10157;
  float _10158;
  float _10179;
  float _10180;
  float _10181;
  float _10182;
  float _10183;
  float _10184;
  bool _10185;
  bool _10191;
  float _10227;
  float _10233;
  float _10240;
  float _10245;
  float _10252;
  float _10253;
  float _10254;
  float _10257;
  int _10259;
  float _10271;
  float _10272;
  float _10277;
  float _10278;
  float _10279;
  float _10283;
  float _10286;
  float _10289;
  float _10317;
  float _10318;
  float _10319;
  float _10321;
  float _10348;
  float4 _10349;
  float4 _10353;
  float _10358;
  float _10359;
  float _10369;
  float4 _10373;
  float4 _10377;
  float _10408;
  float4 _10409;
  float4 _10413;
  float4 _10423;
  float4 _10427;
  float _10452;
  float _10453;
  int _10493;
  float _10506;
  float _10507;
  float _10513;
  float _10518;
  float _10519;
  float _10524;
  float _10535;
  float _10536;
  float _10537;
  float _10556;
  float _10557;
  float _10558;
  float _10575;
  float _10577;
  float _10587;
  uint _10616;
  float _10625;
  float _10629;
  float _10631;
  float _10632;
  float _10634;
  float _10636;
  float _10637;
  float _10639;
  float _10640;
  float _10642;
  float _10643;
  float _10646;
  float _10648;
  float _10660;
  float _10662;
  float _10664;
  float _10665;
  float _10666;
  float _10668;
  float _10669;
  float _10670;
  float _10674;
  float _10675;
  float _10677;
  float _10678;
  float _10688;
  float _10689;
  float _10694;
  float _10697;
  float _10703;
  float _10711;
  float _10728;
  float _10729;
  float _10732;
  float _10740;
  float _10747;
  bool _10748;
  float _10762;
  int _10768;
  float _10781;
  float _10785;
  float _10786;
  float _10787;
  float _10788;
  float _10800;
  bool _10801;
  float _10803;
  float _10805;
  float _10807;
  float _10814;
  float _10816;
  float _10819;
  float _10821;
  float _10822;
  float _10828;
  float _10829;
  float _10831;
  float _10832;
  float _10839;
  float _10840;
  float _10848;
  float _10849;
  float _10850;
  float _10851;
  float _10857;
  float _10858;
  float _10865;
  float _10867;
  float _10869;
  float _10871;
  float _10872;
  float _10874;
  float _10889;
  float _10900;
  float _10902;
  float _10904;
  float _10915;
  float _10917;
  float _10919;
  float _10931;
  float _10932;
  float _10934;
  float _10935;
  float _10942;
  float _10950;
  float _10951;
  int _10954;
  int _10958;
  float _10975;
  float _10976;
  float _10977;
  float _10979;
  float _10980;
  float _10981;
  float _10983;
  float _10984;
  float _10985;
  float _10987;
  float _10988;
  float _10989;
  float _10993;
  float _10997;
  float _11001;
  float _11004;
  float _11007;
  float _11010;
  float _11011;
  float _11017;
  float _11023;
  float _11038;
  float _11039;
  float _11040;
  float _11044;
  float _11045;
  float _11046;
  float _11050;
  float _11051;
  float _11052;
  float _11063;
  float _11064;
  float _11068;
  float _11069;
  float _11071;
  int _11073;
  float _11076;
  float _11077;
  float _11082;
  float _11087;
  float _11088;
  float _11089;
  float _11091;
  float _11112;
  float _11115;
  float _11116;
  float _11117;
  float _11120;
  float _11125;
  float _11128;
  float _11131;
  float _11135;
  float _11138;
  int _11153;
  int _11164;
  int _11168;
  float _11185;
  float _11186;
  float _11187;
  float _11189;
  float _11190;
  float _11191;
  float _11193;
  float _11194;
  float _11195;
  float _11197;
  float _11198;
  float _11199;
  float _11203;
  float _11207;
  float _11211;
  float _11214;
  float _11217;
  float _11220;
  float _11221;
  float _11227;
  float _11233;
  float _11248;
  float _11249;
  float _11250;
  float _11254;
  float _11255;
  float _11256;
  float _11260;
  float _11261;
  float _11262;
  float _11273;
  float _11274;
  int _11285;
  float _11300;
  float _11324;
  float _11334;
  float _11335;
  float _11337;
  float _11339;
  float _11341;
  float _11342;
  float _11346;
  float _11347;
  float _11348;
  int _11350;
  int _11351;
  float _11354;
  float _11355;
  float _11357;
  float _11358;
  float _11363;
  float _11364;
  float4 _11370;
  int _11377;
  int _11381;
  int _11385;
  float _11389;
  float _11390;
  float _11391;
  float _11393;
  float _11394;
  float _11395;
  float _11396;
  float _11400;
  float _11402;
  float _11407;
  float _11409;
  float _11410;
  float _11411;
  float _11412;
  float _11413;
  float _11415;
  float _11417;
  float _11419;
  float _11428;
  float _11434;
  float _11440;
  float _11442;
  float _11443;
  float _11444;
  float _11449;
  float _11451;
  float _11453;
  float _11454;
  float _11455;
  float _11456;
  float _11458;
  float _11485;
  float _11487;
  float _11491;
  float _11492;
  float _11494;
  float _11504;
  float _11511;
  float _11523;
  bool _11524;
  float _11526;
  int _11537;
  int _11539;
  bool _11540;
  int _11544;
  bool _11546;
  float _11560;
  float _11561;
  float _11562;
  float _11564;
  float _11565;
  float _11566;
  float _11568;
  float _11569;
  float _11570;
  float _11572;
  float _11573;
  float _11574;
  float _11578;
  float _11582;
  float _11586;
  float _11588;
  float _11594;
  float _11598;
  float _11601;
  float _11604;
  float _11609;
  float _11638;
  float _11643;
  float _11644;
  float _11646;
  float _11647;
  float _11648;
  float _11649;
  float _11651;
  float _11652;
  int _11654;
  int _11655;
  float _11657;
  float _11658;
  float _11659;
  float _11660;
  float _11662;
  float _11663;
  float _11664;
  float _11665;
  float _11667;
  float _11668;
  float _11669;
  float _11671;
  float _11672;
  float _11673;
  float _11675;
  float _11676;
  float _11677;
  float _11678;
  float _11684;
  float _11708;
  float _11709;
  float _11717;
  float _11722;
  float _11726;
  float _11727;
  bool _11728;
  bool _11729;
  float _11733;
  float _11739;
  float _11742;
  float _11744;
  bool _11747;
  bool _11748;
  bool _11749;
  bool _11750;
  float _11760;
  float _11761;
  float _11772;
  float _11774;
  float _11775;
  float _11776;
  float _11781;
  float _11790;
  float _11793;
  float _11794;
  float _11795;
  float _11806;
  float _11808;
  float _11812;
  float _11819;
  float _11820;
  float _11821;
  float _11824;
  float _11827;
  float _11844;
  float _11845;
  float _11846;
  float _11864;
  float _11868;
  float _11891;
  bool _11894;
  bool _11895;
  bool _11896;
  bool _11897;
  float _11929;
  float _11935;
  int _11946;
  bool _11955;
  bool _11961;
  int _11963;
  uint _11966;
  float _11968;
  float _11995;
  float _11996;
  float _11998;
  float _11999;
  float _12001;
  float _12002;
  float _12003;
  float _12004;
  float _12005;
  float _12008;
  float _12010;
  float _12011;
  float _12012;
  float _12015;
  float _12018;
  float _12026;
  float _12033;
  bool _12034;
  float _12058;
  float4 _12065;
  float _12070;
  float _12071;
  float _12072;
  float4 _12101;
  float _12116;
  float _12117;
  float _12118;
  float _12120;
  float _12121;
  float _12122;
  float _12123;
  float _12124;
  float _12126;
  float _12128;
  float _12133;
  float _12134;
  float _12135;
  float _12136;
  float _12139;
  float _12140;
  float _12144;
  float _12145;
  float _12147;
  float _12148;
  float _12149;
  float _12150;
  float _12156;
  float _12162;
  float _12168;
  float _12170;
  float _12171;
  float _12172;
  float _12176;
  float _12177;
  float _12178;
  float _12180;
  float _12181;
  float _12182;
  float _12183;
  float _12184;
  float _12185;
  float _12186;
  float _12193;
  float _12194;
  float _12197;
  float _12200;
  float _12214;
  float _12216;
  float _12220;
  float _12221;
  float _12223;
  float _12233;
  float _12240;
  float _12245;
  float _12247;
  float _12248;
  float _12253;
  float _12262;
  float _12264;
  float _12265;
  float _12266;
  float _12268;
  float _12272;
  float _12273;
  float _12274;
  float _12282;
  float _12289;
  float _12290;
  float _12291;
  float _12315;
  float _12322;
  float _12335;
  float _12344;
  int _12348;
  bool _12350;
  float _12365;
  float _12366;
  float _12367;
  float _12369;
  float _12370;
  float _12371;
  float _12373;
  float _12374;
  float _12375;
  float _12377;
  float _12378;
  float _12379;
  float _12383;
  float _12387;
  float _12391;
  float _12393;
  float _12399;
  float _12403;
  float _12406;
  float _12409;
  float _12414;
  float _12443;
  float _12444;
  float _12445;
  float _12447;
  float _12448;
  float _12449;
  float _12450;
  float _12452;
  float _12453;
  float _12454;
  float _12455;
  int _12457;
  int _12458;
  float _12460;
  float _12461;
  float _12462;
  float _12463;
  float _12465;
  float _12466;
  float _12467;
  float _12468;
  float _12470;
  float _12471;
  float _12472;
  float _12473;
  float _12475;
  float _12476;
  float _12477;
  float _12479;
  float _12480;
  float _12481;
  float _12482;
  float _12484;
  float _12485;
  float _12486;
  float _12492;
  float _12516;
  float _12517;
  float _12525;
  float _12530;
  float _12534;
  float _12535;
  bool _12536;
  bool _12537;
  float _12541;
  float _12547;
  float _12550;
  float _12552;
  bool _12555;
  bool _12556;
  bool _12557;
  bool _12558;
  float _12568;
  float _12569;
  float _12580;
  float _12582;
  float _12583;
  float _12584;
  float _12589;
  float _12598;
  float _12601;
  float _12602;
  float _12603;
  float _12614;
  float _12616;
  float _12620;
  float _12627;
  float _12628;
  float _12629;
  float _12632;
  float _12635;
  float _12652;
  float _12653;
  float _12654;
  float _12672;
  float _12676;
  float _12699;
  bool _12702;
  bool _12703;
  bool _12704;
  bool _12705;
  float _12737;
  float _12743;
  float _12748;
  float _12755;
  float _12759;
  float _12785;
  int _12798;
  float _12807;
  float _12821;
  float _12830;
  float _12838;
  float _12839;
  float _12840;
  float _12843;
  float _12847;
  float _12849;
  float _12850;
  float _12851;
  float _12852;
  float _12853;
  float _12854;
  float _12855;
  float _12856;
  float _12858;
  float _12859;
  float _12882;
  float _12888;
  float _12890;
  int _12896;
  int _12898;
  float _12921;
  float _12922;
  float _12923;
  float _12925;
  float _12926;
  float _12927;
  float _12929;
  float _12930;
  float _12931;
  float _12933;
  float _12934;
  float _12935;
  float _12937;
  float _12938;
  float _12939;
  float _12940;
  float _12942;
  float _12944;
  float _12945;
  float _12947;
  float _12948;
  float _12949;
  float _12953;
  float _12957;
  float _12961;
  float _12963;
  float _12967;
  float _12968;
  float _12969;
  float _12970;
  float _12971;
  float _12972;
  float _12973;
  float _12984;
  float _12987;
  float _12988;
  float _12991;
  float _12993;
  float _13000;
  float _13010;
  float _13016;
  float _13024;
  int _13051;
  float _13064;
  float _13082;
  float _13084;
  float _13091;
  float _13092;
  float _13093;
  float _13094;
  float _13101;
  float _13107;
  float _13108;
  float _13114;
  float _13122;
  float _13123;
  float _13126;
  float _13127;
  bool _13128;
  float _13154;
  float _13161;
  float _13162;
  float _13164;
  bool _13167;
  float _13168;
  float _13169;
  float _13170;
  bool _13171;
  float _13180;
  float _13183;
  float _13189;
  float _13210;
  float _13211;
  float _13216;
  float _13218;
  float _13220;
  float _13226;
  float _13229;
  float _13230;
  float _13234;
  int _13245;
  float _13262;
  float _13263;
  float _13264;
  float _13266;
  float _13267;
  float _13268;
  float _13270;
  float _13271;
  float _13272;
  float _13274;
  float _13275;
  float _13276;
  float _13280;
  float _13284;
  float _13288;
  float2 _13312;
  int _13320;
  float _13333;
  float _13339;
  float _13374;
  float _13375;
  float _13376;
  float _13378;
  float _13379;
  float _13380;
  float _13382;
  float _13383;
  float _13384;
  float _13386;
  float _13387;
  float _13388;
  float _13392;
  float _13396;
  float _13400;
  float _13403;
  float _13406;
  float _13409;
  float _13410;
  float _13416;
  float _13422;
  float _13437;
  float _13438;
  float _13439;
  float _13443;
  float _13444;
  float _13445;
  float _13449;
  float _13450;
  float _13451;
  float _13462;
  float _13463;
  float _13467;
  float _13468;
  float _13470;
  int _13472;
  float _13475;
  float _13476;
  float _13481;
  float _13486;
  float _13487;
  float _13488;
  float _13490;
  float _13511;
  float _13514;
  float _13515;
  float _13516;
  float _13519;
  float _13524;
  float _13527;
  float _13530;
  float _13534;
  float _13537;
  int _13552;
  float _13562;
  float _13566;
  int _13587;
  float _13588;
  float _13592;
  float _13596;
  float _13597;
  float _13598;
  float _13600;
  float _13601;
  float _13602;
  float _13603;
  float _13607;
  float _13609;
  float _13613;
  float _13617;
  float _13618;
  bool _13619;
  float _13633;
  float _13635;
  float _13637;
  float _13638;
  float _13639;
  float _13640;
  float _13641;
  float _13642;
  float _13643;
  float _13649;
  float _13656;
  float _13662;
  float _13664;
  float _13665;
  float _13666;
  float _13670;
  float _13671;
  float _13672;
  float _13674;
  float _13675;
  float _13677;
  float _13678;
  float _13679;
  float _13680;
  float _13681;
  float _13688;
  float _13689;
  float _13692;
  float _13695;
  float _13709;
  float _13711;
  float _13715;
  float _13716;
  float _13718;
  float _13728;
  float _13735;
  float _13740;
  float _13742;
  float _13743;
  float _13748;
  float _13757;
  float _13759;
  float _13760;
  float _13761;
  float _13763;
  float _13767;
  float _13768;
  float _13769;
  float _13777;
  float _13785;
  float _13786;
  float _13787;
  float _13788;
  float _13814;
  float _13815;
  float _13820;
  float _13825;
  float _13830;
  int _13849;
  int _13851;
  int _13855;
  bool _13857;
  float _13869;
  float _13870;
  float _13871;
  float _13873;
  float _13874;
  float _13875;
  float _13877;
  float _13878;
  float _13879;
  float _13881;
  float _13882;
  float _13883;
  float _13887;
  float _13891;
  float _13895;
  float _13897;
  float _13903;
  float _13907;
  float _13910;
  float _13913;
  float _13918;
  float _13947;
  float _13948;
  float _13949;
  float _13951;
  float _13952;
  float _13953;
  float _13954;
  float _13956;
  float _13957;
  float _13958;
  float _13959;
  int _13961;
  int _13962;
  float _13964;
  float _13965;
  float _13966;
  float _13967;
  float _13969;
  float _13970;
  float _13971;
  float _13972;
  float _13974;
  float _13975;
  float _13976;
  float _13977;
  float _13979;
  float _13980;
  float _13981;
  float _13983;
  float _13984;
  float _13985;
  float _13986;
  float _13992;
  float _14016;
  float _14017;
  float _14025;
  float _14030;
  float _14034;
  float _14035;
  bool _14036;
  bool _14037;
  float _14041;
  float _14047;
  float _14050;
  float _14052;
  bool _14055;
  bool _14056;
  bool _14057;
  bool _14058;
  float _14068;
  float _14069;
  float _14080;
  float _14082;
  float _14083;
  float _14084;
  float _14089;
  float _14098;
  float _14101;
  float _14102;
  float _14103;
  float _14114;
  float _14116;
  float _14120;
  float _14127;
  float _14128;
  float _14129;
  float _14132;
  float _14135;
  float _14152;
  float _14153;
  float _14154;
  float _14172;
  float _14176;
  float _14199;
  bool _14202;
  bool _14203;
  bool _14204;
  bool _14205;
  float _14237;
  float _14243;
  float _14248;
  float _14256;
  float _14260;
  int _14290;
  float _14298;
  float _14302;
  float _14303;
  float _14317;
  float _14318;
  float _14319;
  float _14320;
  float _14321;
  float _14322;
  float _14323;
  float _14324;
  int _14325;
  float _14330;
  int _14334;
  float _14338;
  float _14339;
  float4 _14347;
  int _14351;
  float _14352;
  float _14353;
  float _14354;
  float _14355;
  float _14359;
  float _14364;
  float _14366;
  float _14368;
  float _14369;
  float _14370;
  float _14371;
  float _14372;
  float _14373;
  float _14374;
  float _14375;
  float _14377;
  float _14383;
  float _14389;
  float _14395;
  float _14397;
  float _14398;
  float _14399;
  float _14403;
  float _14404;
  float _14405;
  float _14407;
  float _14408;
  float _14409;
  float _14410;
  float _14411;
  float _14412;
  float _14413;
  float _14420;
  float _14421;
  float _14424;
  float _14427;
  float _14441;
  float _14443;
  float _14447;
  float _14448;
  float _14450;
  float _14460;
  float _14467;
  float _14472;
  float _14474;
  float _14475;
  float _14480;
  float _14489;
  float _14491;
  float _14492;
  float _14493;
  float _14495;
  float _14499;
  float _14500;
  float _14501;
  float _14509;
  float _14516;
  float _14517;
  float _14518;
  float _14544;
  float _14545;
  float _14552;
  float _14564;
  bool _14565;
  float _14567;
  int _14577;
  bool _14579;
  bool _14582;
  float _14593;
  float _14594;
  float _14595;
  float _14597;
  float _14598;
  float _14599;
  float _14601;
  float _14602;
  float _14603;
  float _14605;
  float _14606;
  float _14607;
  float _14611;
  float _14615;
  float _14619;
  float _14621;
  float _14627;
  float _14631;
  float _14634;
  float _14637;
  float _14642;
  float _14671;
  float _14672;
  float _14673;
  float _14675;
  float _14676;
  float _14677;
  float _14678;
  float _14680;
  float _14681;
  float _14682;
  float _14683;
  int _14685;
  int _14686;
  float _14688;
  float _14689;
  float _14690;
  float _14691;
  float _14693;
  float _14694;
  float _14695;
  float _14696;
  float _14698;
  float _14699;
  float _14700;
  float _14701;
  float _14703;
  float _14704;
  float _14705;
  float _14707;
  float _14708;
  float _14709;
  float _14710;
  float _14716;
  float _14740;
  float _14741;
  float _14749;
  float _14754;
  float _14758;
  float _14759;
  bool _14760;
  bool _14761;
  float _14765;
  float _14771;
  float _14774;
  float _14776;
  bool _14779;
  bool _14780;
  bool _14781;
  bool _14782;
  float _14792;
  float _14793;
  float _14804;
  float _14806;
  float _14807;
  float _14808;
  float _14813;
  float _14822;
  float _14825;
  float _14826;
  float _14827;
  float _14838;
  float _14840;
  float _14844;
  float _14851;
  float _14852;
  float _14853;
  float _14856;
  float _14859;
  float _14876;
  float _14877;
  float _14878;
  float _14896;
  float _14900;
  float _14923;
  bool _14926;
  bool _14927;
  bool _14928;
  bool _14929;
  float _14961;
  float _14967;
  float _14972;
  float _14981;
  float _14985;
  int _15015;
  float _15024;
  float _15025;
  float _15026;
  float _15030;
  float _15035;
  float _15042;
  float _15048;
  float _15054;
  float _15056;
  float _15057;
  float _15058;
  float _15062;
  float _15063;
  float _15064;
  float _15066;
  float _15067;
  float _15068;
  float _15069;
  float _15070;
  float _15071;
  float _15072;
  float _15079;
  float _15080;
  float _15083;
  float _15086;
  float _15100;
  float _15102;
  float _15106;
  float _15107;
  float _15109;
  float _15119;
  float _15126;
  float _15131;
  float _15133;
  float _15134;
  float _15139;
  float _15148;
  float _15150;
  float _15151;
  float _15152;
  float _15154;
  float _15158;
  float _15159;
  float _15160;
  float _15168;
  float _15175;
  float _15176;
  float _15177;
  float _15203;
  float _15204;
  float _15211;
  float _15224;
  bool _15236;
  float _15247;
  float _15248;
  float _15249;
  float _15251;
  float _15252;
  float _15253;
  float _15255;
  float _15256;
  float _15257;
  float _15259;
  float _15260;
  float _15261;
  float _15265;
  float _15269;
  float _15273;
  float _15275;
  float _15281;
  float _15285;
  float _15288;
  float _15291;
  float _15296;
  float _15325;
  float _15326;
  float _15327;
  float _15329;
  float _15330;
  float _15331;
  float _15332;
  float _15334;
  float _15335;
  float _15336;
  float _15337;
  int _15339;
  int _15340;
  float _15342;
  float _15343;
  float _15344;
  float _15345;
  float _15347;
  float _15348;
  float _15349;
  float _15350;
  float _15352;
  float _15353;
  float _15354;
  float _15355;
  float _15357;
  float _15358;
  float _15359;
  float _15361;
  float _15362;
  float _15363;
  float _15364;
  float _15370;
  float _15394;
  float _15395;
  float _15403;
  float _15408;
  float _15412;
  float _15413;
  bool _15414;
  bool _15415;
  float _15419;
  float _15425;
  float _15428;
  float _15430;
  bool _15433;
  bool _15434;
  bool _15435;
  bool _15436;
  float _15446;
  float _15447;
  float _15458;
  float _15460;
  float _15461;
  float _15462;
  float _15467;
  float _15476;
  float _15479;
  float _15480;
  float _15481;
  float _15492;
  float _15494;
  float _15498;
  float _15505;
  float _15506;
  float _15507;
  float _15510;
  float _15513;
  float _15530;
  float _15531;
  float _15532;
  float _15550;
  float _15554;
  float _15577;
  bool _15580;
  bool _15581;
  bool _15582;
  bool _15583;
  float _15615;
  float _15621;
  float _15626;
  float _15635;
  float _15639;
  int _15669;
  float _15684;
  float _15685;
  float _15688;
  float _15696;
  float _15698;
  float _15705;
  float _15730;
  float2 _15733;
  float _15736;
  float2 _15760;
  float _15764;
  float _15765;
  float _15766;
  bool _15770;
  float _15772;
  float _15786;
  float _15792;
  float _15801;
  float _15819;
  float _15824;
  float _15825;
  float _15826;
  float _15827;
  float _15828;
  float _15829;
  int _15833;
  float _15836;
  float _15839;
  float _15841;
  float _15845;
  float _15846;
  float _15848;
  float _15849;
  float _15850;
  float _15852;
  float _15857;
  float _15858;
  float _15859;
  float _15860;
  float _15861;
  float _15862;
  float _15863;
  float _15865;
  float _15866;
  float _15868;
  float _15869;
  float _15874;
  float _15875;
  float _15876;
  float _15892;
  float _15899;
  float _15903;
  float _15905;
  float _15906;
  float _15910;
  float _15912;
  float _15918;
  float _15932;
  float _15941;
  float _15942;
  float _15943;
  float _15956;
  float _15957;
  float _15958;
  float _15959;
  float _15960;
  float _15961;
  float _15971;
  float _15972;
  float _15973;
  float _15980;
  float _15987;
  float _15994;
  float _15995;
  float _15997;
  float _15998;
  float _15999;
  float _16001;
  float _16003;
  float _16008;
  float _16009;
  float _16010;
  float _16027;
  float _16031;
  float _16032;
  float _16046;
  float _16047;
  float _16048;
  float _16049;
  float _16052;
  float _16057;
  float _16063;
  float _16085;
  float _16095;
  float _16105;
  float _16108;
  float _16109;
  float _16110;
  float _16123;
  float _16124;
  float _16127;
  float _16128;
  float _16135;
  float _16136;
  float _16137;
  float _16154;
  float _16156;
  float _16157;
  float _16161;
  float _16165;
  float _16178;
  float _16179;
  float _16186;
  float _16187;
  float _16188;
  float _16220;
  uint _16252;
  float _16260;
  float _16262;
  float _16264;
  float _16265;
  float _16269;
  float _16281;
  float _16294;
  float _16295;
  float _16296;
  float _16298;
  float _16299;
  float _16300;
  float _16301;
  float _16305;
  float _16306;
  float _16309;
  float _16310;
  float _16314;
  float _16315;
  float _16318;
  float _16319;
  float _16320;
  float _16321;
  float _16322;
  float _16323;
  float _16324;
  float _16325;
  float _16327;
  float _16329;
  float _16331;
  float _16338;
  float _16343;
  float _16344;
  float _16345;
  float _16346;
  float _16347;
  float _16348;
  float _16349;
  float _16350;
  float _16351;
  float _16352;
  float4 _16363;
  float _16371;
  float _16373;
  float _16374;
  float _16375;
  float _16376;
  float4 _16385;
  float _16391;
  float _16394;
  float _16395;
  float _16398;
  float _16399;
  float _16400;
  float _16401;
  float4 _16410;
  float _16424;
  float _16425;
  float _16426;
  float _16436;
  float _16437;
  float _16438;
  float _16448;
  float _16449;
  float _16450;
  float _16460;
  float _16461;
  float _16462;
  float _16464;
  float _16469;
  float _16474;
  float _16479;
  float _16483;
  float _16484;
  float _16485;
  float _16491;
  float _16494;
  float _16498;
  float _16507;
  float _16508;
  float _16510;
  float _16511;
  float _16536;
  int _16539;
  float _16548;
  float _16551;
  float _16552;
  float _16553;
  float _16555;
  float _16556;
  float _16558;
  float _16559;
  float _16560;
  float _16561;
  float _16562;
  float _16565;
  float _16567;
  float _16568;
  float _16569;
  float _16572;
  float _16575;
  float _16583;
  float _16590;
  bool _16591;
  float _16615;
  float4 _16623;
  float _16628;
  float _16629;
  float _16630;
  float4 _16659;
  float _16674;
  float _16675;
  float _16676;
  float _16678;
  float _16679;
  float _16680;
  float _16681;
  float _16682;
  float _16684;
  float _16686;
  float _16691;
  float _16692;
  float _16694;
  float _16695;
  float _16696;
  float _16697;
  float _16700;
  float _16701;
  float _16703;
  float _16707;
  float _16708;
  float _16710;
  float _16712;
  float _16713;
  float _16714;
  float _16715;
  float _16716;
  float _16717;
  float _16719;
  float _16720;
  float _16727;
  float _16734;
  float _16739;
  float _16741;
  float _16742;
  float _16743;
  float _16747;
  float _16748;
  float _16749;
  float _16751;
  float _16752;
  float _16753;
  float _16754;
  float _16755;
  float _16762;
  float _16763;
  float _16766;
  float _16769;
  float _16783;
  float _16785;
  float _16789;
  float _16790;
  float _16791;
  float _16801;
  float _16808;
  float _16813;
  float _16815;
  float _16816;
  float _16821;
  float _16830;
  float _16832;
  float _16833;
  float _16834;
  float _16836;
  float _16840;
  float _16841;
  float _16842;
  float _16850;
  float _16857;
  float _16858;
  float _16859;
  float _16883;
  float _16890;
  float _16902;
  float _16905;
  int _16916;
  int _16918;
  int _16923;
  bool _16925;
  float _16937;
  float _16938;
  float _16939;
  float _16941;
  float _16942;
  float _16943;
  float _16945;
  float _16946;
  float _16947;
  float _16949;
  float _16950;
  float _16951;
  float _16955;
  float _16959;
  float _16963;
  float _16965;
  float _16971;
  float _16975;
  float _16978;
  float _16981;
  float _16986;
  float _17015;
  float _17016;
  float _17017;
  float _17019;
  float _17020;
  float _17021;
  float _17022;
  float _17024;
  float _17025;
  float _17026;
  float _17027;
  int _17029;
  int _17030;
  float _17032;
  float _17033;
  float _17034;
  float _17035;
  float _17037;
  float _17038;
  float _17039;
  float _17040;
  float _17042;
  float _17043;
  float _17044;
  float _17045;
  float _17047;
  float _17048;
  float _17049;
  float _17051;
  float _17052;
  float _17053;
  float _17054;
  float _17060;
  float _17084;
  float _17085;
  float _17093;
  float _17098;
  float _17102;
  float _17103;
  bool _17104;
  bool _17105;
  float _17109;
  float _17115;
  float _17118;
  float _17120;
  bool _17123;
  bool _17124;
  bool _17125;
  bool _17126;
  float _17136;
  float _17137;
  float _17148;
  float _17150;
  float _17151;
  float _17152;
  float _17157;
  float _17166;
  float _17169;
  float _17170;
  float _17171;
  float _17182;
  float _17184;
  float _17188;
  float _17195;
  float _17196;
  float _17197;
  float _17200;
  float _17203;
  float _17220;
  float _17221;
  float _17222;
  float _17240;
  float _17244;
  float _17267;
  bool _17270;
  bool _17271;
  bool _17272;
  bool _17273;
  float _17305;
  float _17311;
  float _17316;
  float _17323;
  float _17327;
  int _17357;
  float _17366;
  float _17367;
  float _17370;
  float _17374;
  float _17376;
  float _17377;
  float _17378;
  float _17379;
  float _17380;
  float _17381;
  float _17402;
  float _17408;
  float _17410;
  float _17415;
  float _17418;
  float _17423;
  float _17427;
  float _17428;
  float _17430;
  bool _17433;
  float _17434;
  float _17435;
  float _17436;
  bool _17437;
  float _17446;
  float _17449;
  float _17455;
  float _17476;
  float _17477;
  float _17478;
  float _17483;
  float _17485;
  float _17487;
  float _17493;
  float _17496;
  float _17497;
  float _17501;
  int _17512;
  float _17529;
  float _17530;
  float _17531;
  float _17533;
  float _17534;
  float _17535;
  float _17537;
  float _17538;
  float _17539;
  float _17541;
  float _17542;
  float _17543;
  float _17547;
  float _17551;
  float _17555;
  float2 _17579;
  int _17587;
  float _17600;
  float _17606;
  float _17641;
  float _17642;
  float _17643;
  float _17645;
  float _17646;
  float _17647;
  float _17649;
  float _17650;
  float _17651;
  float _17653;
  float _17654;
  float _17655;
  float _17659;
  float _17663;
  float _17667;
  float _17670;
  float _17673;
  float _17676;
  float _17677;
  float _17683;
  float _17689;
  float _17704;
  float _17705;
  float _17706;
  float _17710;
  float _17711;
  float _17712;
  float _17716;
  float _17717;
  float _17718;
  float _17729;
  float _17730;
  float _17734;
  float _17735;
  float _17737;
  int _17739;
  float _17742;
  float _17743;
  float _17748;
  float _17753;
  float _17754;
  float _17755;
  float _17757;
  float _17778;
  float _17781;
  float _17782;
  float _17783;
  float _17786;
  float _17791;
  float _17794;
  float _17797;
  float _17801;
  float _17804;
  int _17819;
  float _17829;
  float _17833;
  float _17840;
  float _17841;
  int _17866;
  float _17867;
  float _17871;
  float _17875;
  float _17876;
  float _17877;
  float _17879;
  float _17880;
  float _17881;
  float _17882;
  float _17886;
  float _17888;
  float _17892;
  float _17896;
  float _17897;
  bool _17898;
  float _17912;
  float _17914;
  float _17916;
  float _17917;
  float _17918;
  float _17919;
  float _17920;
  float _17921;
  float _17922;
  float _17928;
  float _17935;
  float _17941;
  float _17943;
  float _17944;
  float _17945;
  float _17949;
  float _17950;
  float _17951;
  float _17953;
  float _17954;
  float _17956;
  float _17957;
  float _17958;
  float _17959;
  float _17960;
  float _17967;
  float _17968;
  float _17971;
  float _17974;
  float _17988;
  float _17990;
  float _17994;
  float _17995;
  float _17997;
  float _18007;
  float _18014;
  float _18019;
  float _18021;
  float _18022;
  float _18027;
  float _18036;
  float _18038;
  float _18039;
  float _18040;
  float _18042;
  float _18046;
  float _18047;
  float _18048;
  float _18056;
  float _18064;
  float _18065;
  float _18066;
  float _18067;
  float _18093;
  float _18094;
  float _18099;
  float _18104;
  float _18109;
  int _18128;
  int _18130;
  int _18134;
  bool _18136;
  float _18148;
  float _18149;
  float _18150;
  float _18152;
  float _18153;
  float _18154;
  float _18156;
  float _18157;
  float _18158;
  float _18160;
  float _18161;
  float _18162;
  float _18166;
  float _18170;
  float _18174;
  float _18176;
  float _18182;
  float _18186;
  float _18189;
  float _18192;
  float _18197;
  float _18226;
  float _18227;
  float _18228;
  float _18230;
  float _18231;
  float _18232;
  float _18233;
  float _18235;
  float _18236;
  float _18237;
  float _18238;
  int _18240;
  int _18241;
  float _18243;
  float _18244;
  float _18245;
  float _18246;
  float _18248;
  float _18249;
  float _18250;
  float _18251;
  float _18253;
  float _18254;
  float _18255;
  float _18256;
  float _18258;
  float _18259;
  float _18260;
  float _18262;
  float _18263;
  float _18264;
  float _18265;
  float _18271;
  float _18295;
  float _18296;
  float _18304;
  float _18309;
  float _18313;
  float _18314;
  bool _18315;
  bool _18316;
  float _18320;
  float _18326;
  float _18329;
  float _18331;
  bool _18334;
  bool _18335;
  bool _18336;
  bool _18337;
  float _18347;
  float _18348;
  float _18359;
  float _18361;
  float _18362;
  float _18363;
  float _18368;
  float _18377;
  float _18380;
  float _18381;
  float _18382;
  float _18393;
  float _18395;
  float _18399;
  float _18406;
  float _18407;
  float _18408;
  float _18411;
  float _18414;
  float _18431;
  float _18432;
  float _18433;
  float _18451;
  float _18455;
  float _18478;
  bool _18481;
  bool _18482;
  bool _18483;
  bool _18484;
  float _18516;
  float _18522;
  float _18527;
  float _18535;
  float _18539;
  int _18569;
  float _18577;
  float _18581;
  float _18582;
  float _18596;
  float _18597;
  float _18598;
  float _18599;
  float _18600;
  float _18601;
  float _18602;
  float _18603;
  int _18604;
  float _18609;
  int _18613;
  float _18617;
  float _18618;
  float4 _18626;
  int _18630;
  float _18631;
  float _18632;
  float _18633;
  float _18634;
  float _18638;
  float _18643;
  float _18645;
  float _18647;
  float _18648;
  float _18649;
  float _18650;
  float _18651;
  float _18652;
  float _18653;
  float _18654;
  float _18656;
  float _18662;
  float _18668;
  float _18674;
  float _18676;
  float _18677;
  float _18678;
  float _18682;
  float _18683;
  float _18684;
  float _18686;
  float _18687;
  float _18688;
  float _18689;
  float _18690;
  float _18691;
  float _18692;
  float _18699;
  float _18700;
  float _18703;
  float _18706;
  float _18720;
  float _18722;
  float _18726;
  float _18727;
  float _18729;
  float _18739;
  float _18746;
  float _18751;
  float _18753;
  float _18754;
  float _18759;
  float _18768;
  float _18770;
  float _18771;
  float _18772;
  float _18774;
  float _18778;
  float _18779;
  float _18780;
  float _18788;
  float _18795;
  float _18796;
  float _18797;
  float _18823;
  float _18824;
  float _18831;
  float _18843;
  bool _18844;
  float _18846;
  int _18856;
  bool _18858;
  bool _18861;
  float _18872;
  float _18873;
  float _18874;
  float _18876;
  float _18877;
  float _18878;
  float _18880;
  float _18881;
  float _18882;
  float _18884;
  float _18885;
  float _18886;
  float _18890;
  float _18894;
  float _18898;
  float _18900;
  float _18906;
  float _18910;
  float _18913;
  float _18916;
  float _18921;
  float _18950;
  float _18951;
  float _18952;
  float _18954;
  float _18955;
  float _18956;
  float _18957;
  float _18959;
  float _18960;
  float _18961;
  float _18962;
  int _18964;
  int _18965;
  float _18967;
  float _18968;
  float _18969;
  float _18970;
  float _18972;
  float _18973;
  float _18974;
  float _18975;
  float _18977;
  float _18978;
  float _18979;
  float _18980;
  float _18982;
  float _18983;
  float _18984;
  float _18986;
  float _18987;
  float _18988;
  float _18989;
  float _18995;
  float _19019;
  float _19020;
  float _19028;
  float _19033;
  float _19037;
  float _19038;
  bool _19039;
  bool _19040;
  float _19044;
  float _19050;
  float _19053;
  float _19055;
  bool _19058;
  bool _19059;
  bool _19060;
  bool _19061;
  float _19071;
  float _19072;
  float _19083;
  float _19085;
  float _19086;
  float _19087;
  float _19092;
  float _19101;
  float _19104;
  float _19105;
  float _19106;
  float _19117;
  float _19119;
  float _19123;
  float _19130;
  float _19131;
  float _19132;
  float _19135;
  float _19138;
  float _19155;
  float _19156;
  float _19157;
  float _19175;
  float _19179;
  float _19202;
  bool _19205;
  bool _19206;
  bool _19207;
  bool _19208;
  float _19240;
  float _19246;
  float _19251;
  float _19260;
  float _19264;
  int _19294;
  float _19303;
  float _19304;
  float _19305;
  float _19309;
  float _19314;
  float _19321;
  float _19327;
  float _19333;
  float _19335;
  float _19336;
  float _19337;
  float _19341;
  float _19342;
  float _19343;
  float _19345;
  float _19346;
  float _19347;
  float _19348;
  float _19349;
  float _19350;
  float _19351;
  float _19358;
  float _19359;
  float _19362;
  float _19365;
  float _19379;
  float _19381;
  float _19385;
  float _19386;
  float _19388;
  float _19398;
  float _19405;
  float _19410;
  float _19412;
  float _19413;
  float _19418;
  float _19427;
  float _19429;
  float _19430;
  float _19431;
  float _19433;
  float _19437;
  float _19438;
  float _19439;
  float _19447;
  float _19454;
  float _19455;
  float _19456;
  float _19482;
  float _19483;
  float _19490;
  float _19503;
  bool _19515;
  float _19526;
  float _19527;
  float _19528;
  float _19530;
  float _19531;
  float _19532;
  float _19534;
  float _19535;
  float _19536;
  float _19538;
  float _19539;
  float _19540;
  float _19544;
  float _19548;
  float _19552;
  float _19554;
  float _19560;
  float _19564;
  float _19567;
  float _19570;
  float _19575;
  float _19604;
  float _19605;
  float _19606;
  float _19608;
  float _19609;
  float _19610;
  float _19611;
  float _19613;
  float _19614;
  float _19615;
  float _19616;
  int _19618;
  int _19619;
  float _19621;
  float _19622;
  float _19623;
  float _19624;
  float _19626;
  float _19627;
  float _19628;
  float _19629;
  float _19631;
  float _19632;
  float _19633;
  float _19634;
  float _19636;
  float _19637;
  float _19638;
  float _19640;
  float _19641;
  float _19642;
  float _19643;
  float _19649;
  float _19673;
  float _19674;
  float _19682;
  float _19687;
  float _19691;
  float _19692;
  bool _19693;
  bool _19694;
  float _19698;
  float _19704;
  float _19707;
  float _19709;
  bool _19712;
  bool _19713;
  bool _19714;
  bool _19715;
  float _19725;
  float _19726;
  float _19737;
  float _19739;
  float _19740;
  float _19741;
  float _19746;
  float _19755;
  float _19758;
  float _19759;
  float _19760;
  float _19771;
  float _19773;
  float _19777;
  float _19784;
  float _19785;
  float _19786;
  float _19789;
  float _19792;
  float _19809;
  float _19810;
  float _19811;
  float _19829;
  float _19833;
  float _19856;
  bool _19859;
  bool _19860;
  bool _19861;
  bool _19862;
  float _19894;
  float _19900;
  float _19905;
  float _19914;
  float _19918;
  int _19948;
  float _19963;
  float _19964;
  float _19967;
  float _19975;
  float _19977;
  float _19984;
  float _20009;
  float2 _20012;
  float _20015;
  float2 _20039;
  float _20043;
  float _20044;
  float _20045;
  float _20060;
  float _20061;
  float _20062;
  float _20063;
  float _20064;
  float _20065;
  int _20069;
  float _20072;
  float _20075;
  float _20077;
  float _20081;
  float _20082;
  float _20084;
  float _20085;
  float _20088;
  float _20093;
  float _20094;
  float _20095;
  float _20096;
  float _20097;
  float _20099;
  float _20101;
  float _20104;
  float _20110;
  float _20111;
  float _20112;
  float _20128;
  float _20135;
  float _20139;
  float _20141;
  float _20142;
  float _20146;
  float _20148;
  float _20154;
  float _20161;
  float _20169;
  float _20178;
  float _20179;
  float _20180;
  float _20193;
  float _20194;
  float _20195;
  float _20196;
  float _20197;
  float _20198;
  float _20199;
  float _20200;
  float _20222;
  float _20226;
  float _20235;
  float _20236;
  float _20237;
  float _20250;
  float _20251;
  float _20252;
  float _20253;
  float _20257;
  float _20258;
  float _20272;
  float _20273;
  float _20274;
  float _20275;
  float _20278;
  float _20283;
  float _20289;
  float _20296;
  float _20297;
  float _20298;
  float _20302;
  float _20359;
  float _20360;
  float _20362;
  float _20364;
  float _20368;
  float _20369;
  float _20371;
  float _20372;
  float _20373;
  float _20375;
  float _20376;
  float _20377;
  float _20383;
  float _20384;
  float _20385;
  float _20386;
  float _20389;
  float _20391;
  float _20393;
  float _20394;
  float _20396;
  float _20398;
  float _20404;
  float _20405;
  float _20411;
  bool _20412;
  float _20436;
  float _20441;
  float4 _20444;
  float4 _20449;
  float _20454;
  float _20456;
  float _20457;
  float _20461;
  float _20467;
  float _20468;
  float _20475;
  float _20476;
  float4 _20481;
  float4 _20486;
  float _20490;
  float _20496;
  float _20497;
  float _20498;
  float _20499;
  float _20502;
  float _20505;
  float _20512;
  float _20518;
  bool _20519;
  float _20543;
  float _20548;
  float4 _20549;
  float4 _20553;
  float4 _20563;
  float4 _20567;
  float _20580;
  float _20581;
  float _20582;
  float _20583;
  float _20584;
  float _20585;
  float _20591;
  float _20592;
  float _20593;
  float _20598;
  float _20599;
  float _20601;
  float _20602;
  float _20603;
  float _20604;
  float _20605;
  float _20626;
  float _20627;
  float _20628;
  float _20629;
  float _20630;
  float _20631;
  bool _20632;
  bool _20638;
  float _20674;
  float _20680;
  float _20687;
  float _20692;
  float _20699;
  float _20700;
  float _20701;
  float _20704;
  int _20706;
  float _20718;
  float _20719;
  float _20724;
  float _20725;
  float _20726;
  float _20730;
  float _20733;
  float _20736;
  float _20764;
  float _20765;
  float _20766;
  float _20768;
  float _20795;
  float4 _20796;
  float4 _20800;
  float _20805;
  float _20806;
  float _20816;
  float4 _20820;
  float4 _20824;
  float _20855;
  float4 _20856;
  float4 _20860;
  float4 _20870;
  float4 _20874;
  float _20899;
  float _20900;
  int _20940;
  float _20953;
  float _20954;
  float _20960;
  float _20965;
  float _20966;
  float _20971;
  float _20982;
  float _20983;
  float _20984;
  float _21003;
  float _21004;
  float _21005;
  float _21022;
  float _21024;
  float _21033;
  float _21052;
  float _21053;
  float _21054;
  float _21055;
  float _21056;
  float _21057;
  float _21059;
  float _21060;
  float _21061;
  float _21064;
  float _21065;
  float _21069;
  float _21173;
  float _21174;
  float _21175;
  float _21176;
  float _21178;
  float _21179;
  float _21196;
  uint _21239;
  uint _21418;
  uint _21597;
  uint _21776;
  uint _21955;
  uint _22134;
  uint _22313;
  uint _22492;
  float _22704;
  float _22708;
  float _22711;
  float _22712;
  float _22714;
  float _22715;
  float _22721;
  float _22722;
  float _22723;
  float _22725;
  float _22733;
  float _22737;
  float _22740;
  float _22746;
  float _22767;
  float _22769;
  float _22777;
  float _22779;
  float _22789;
  float _22790;
  float _22791;
  float _22792;
  float _22794;
  float _22796;
  float _22798;
  float _22806;
  float _22808;
  float _22815;
  bool _22816;
  float _22830;
  int _22836;
  float _22849;
  float _22853;
  float _22854;
  float _22855;
  float _22856;
  float _22867;
  float _22868;
  float _22869;
  float _22871;
  float _22872;
  float _22873;
  float _22877;
  float _22878;
  float _22880;
  float _22881;
  float _22891;
  float _22892;
  float _22897;
  float _22900;
  float _22906;
  float _22914;
  float _22945;
  float _22957;
  bool _22958;
  float _22960;
  float _22962;
  float _22963;
  float _22966;
  float _22974;
  float _22975;
  float _22978;
  float _22980;
  float _22981;
  float _22988;
  float _22989;
  float _22990;
  float _22992;
  float _22994;
  float _23009;
  float _23020;
  float _23022;
  float _23023;
  float _23026;
  float _23052;
  float _23063;
  float _23065;
  float _23066;
  float _23069;
  float _23081;
  float _23083;
  float _23084;
  float _23087;
  int __loop_jump_target = -1;
  float _37[4];
  float _38[4];
  _43 = (int)((int)((uint)(SV_DispatchThreadID.x) << 16)) | (int)((uint)(SV_DispatchThreadID.x) >> 16);
  _48 = (int)(((int)((uint)((uint)(_43)) << 1)) & -1431655766) | (int)(((uint)((uint)(_43)) >> 1) & 1431655765);
  _53 = (int)(((int)((uint)((uint)(_48)) << 2)) & -858993460) | (int)(((uint)((uint)(_48)) >> 2) & 858993459);
  _58 = (int)(((int)((uint)((uint)(_53)) << 4)) & -252645136) | (int)(((uint)((uint)(_53)) >> 4) & 252645135);
  _65 = ((float)((uint)((uint)((int)(((int)((uint)((uint)(_58)) << 8)) & -16711936) | (int)(((uint)((uint)(_58)) >> 8) & 16711935))))) * 1.4629181e-09f;
  _66 = 1.0f - (((float)((int)((int)(SV_DispatchThreadID.x)))) * 0.00390625f);
  _69 = sqrt(1.0f - (_66 * _66));
  _71 = cos(_65) * _69;
  _73 = sin(_65) * _69;
  _74 = (float)((uint)(SV_DispatchThreadID.x));
  _80 = frac(frac(dot(float2((_74 * 32.665f), (_74 * 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _82 = _renderFlags.x;
  _83 = (_82 > 0.5f);
  _85 = _frameNumber.x;
  _86 = (uint)((uint)(_85)) % (uint)(6);
  if (!(_86 == 0)) {
    _89 = (uint)(SV_DispatchThreadID.x) << 2;
    _93 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(1))].w;
    _96 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(2))].x;
    _97 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(2))].y;
    _98 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(2))].z;
    _99 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(2))].w;
    _102 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(3))].x;
    _103 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(3))].y;
    _104 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(3))].z;
    _105 = __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_89) | (int)(3))].w;
    _107 = __3__39__0__1__g_precomputedAmbientCacheUAV[_89].x;
    _108 = __3__39__0__1__g_precomputedAmbientCacheUAV[_89].y;
    _109 = __3__39__0__1__g_precomputedAmbientCacheUAV[_89].z;
    _110 = __3__39__0__1__g_precomputedAmbientCacheUAV[_89].w;
    _115 = _105;
    _116 = ((int)(uint)((int)(_99 > 0.5f)));
    _117 = ((int)((uint)(_93)));
    _118 = _102;
    _119 = _103;
    _120 = _104;
    _121 = _96;
    _122 = _97;
    _123 = _98;
    _124 = _107;
    _125 = _108;
    _126 = _109;
    _127 = _110;
  } else {
    _115 = 128.0f;
    _116 = 0;
    _117 = 0;
    _118 = 0.0f;
    _119 = 0.0f;
    _120 = 0.0f;
    _121 = 0.0f;
    _122 = 0.0f;
    _123 = 0.0f;
    _124 = 0.0f;
    _125 = 0.0f;
    _126 = 0.0f;
    _127 = 0.0f;
  }
  _129 = _earthRadius;
  _131 = _atmosphereThickness;
  _134 = _cloudVisibleRange;
  _136 = _viewPos.x;
  _137 = _viewPos.y;
  _138 = _viewPos.z;
  _140 = _earthRadius;
  _142 = _atmosphereThickness;
  _143 = _142 + _140;
  _144 = _140 + _137;
  _145 = dot(float3(_71, _66, _73), float3(_71, _66, _73));
  _147 = dot(float3(_136, _144, _138), float3(_71, _66, _73)) * 2.0f;
  _148 = dot(float3(_136, _144, _138), float3(_136, _144, _138));
  _151 = _147 * _147;
  _152 = _145 * 4.0f;
  _154 = _151 - ((_148 - (_143 * _143)) * _152);
  if (!(_154 < 0.0f)) {
    _162 = ((sqrt(_154) - _147) / (_145 * 2.0f));
  } else {
    _162 = -1.0f;
  }
  if (!(_162 <= 0.0f)) {
    _166 = _sunSizeAngleCosine;
    _168 = (1.0f - _166) * 6.2831855f;
    _170 = _moonDirection.x;
    _171 = _moonDirection.y;
    _172 = _moonDirection.z;
    _174 = _sunDirection.x;
    _175 = _sunDirection.y;
    _176 = _sunDirection.z;
    _180 = acos(min(max(dot(float3(_174, _175, _176), float3(_170, _171, _172)), -1.0f), 1.0f));
    _181 = _180 * 57.295776f;
    _183 = _moonSizeAngle;
    _184 = _sunSizeAngle;
    if (_181 > (_183 + _184)) {
      _229 = (_184 * _184);
      _230 = 0.0f;
    } else {
      _194 = _183 * _183;
      _195 = _184 * _184;
      if (!(_181 <= (abs(_184 - _183) + 0.05f))) {
        _200 = _181 * _181;
        _203 = _180 * 114.59155f;
        _209 = acos(min(max((((_200 + _195) - _194) / (_203 * _184)), -1.0f), 1.0f)) * 2.0f;
        _217 = acos(min(max((((_200 - _195) + _194) / (_183 * _203)), -1.0f), 1.0f)) * 2.0f;
        _229 = _195;
        _230 = (((((_217 * _194) + (_209 * _195)) - (sin(_209) * _195)) - (sin(_217) * _194)) * 0.5f);
      } else {
        _229 = _195;
        _230 = (min(_195, _194) * 3.1415927f);
      }
    }
    _234 = _sunLightIntensity;
    _235 = _sunLightPreset;
    _238 = min(16.0f, (_142 + -16.0f));
    _246 = max(_238, 0.0f);
    _253 = (-0.0f - sqrt((_246 + (_140 * 2.0f)) * _246)) / (_246 + _140);
    _254 = (_253 < 1.0f);
    if (!_254) {
      _266 = ((exp2(log2(saturate((_253 + -1.0f) / (_253 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    } else {
      _266 = 0.99609375f;
    }
    _268 = (exp2(log2(saturate((_238 + -16.0f) / (_142 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
    _274 = _rayleighScatteringColor;
    _287 = _ozoneRatio;
    // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.13.00]
    // Description: Assembles the Rayleigh beta triple through the shared spectral helper so every site in this shader derives it identically; with Sky Scattering off the helper reproduces the native packed channels exactly.
    float3 _rndx_beta = SkySpectralRayleighBeta(_274);
    _291 = _rndx_beta.r + (_287 * SKY_OZONE_1);
    _292 = _rndx_beta.g + (_287 * SKY_OZONE_2);
    _293 = _rndx_beta.b + (_287 * SKY_OZONE_3);
    // RenoDX: <<< [Patch: SkySpectralRayleigh]
    _294 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_268, _266), 0.0f))).x) * -1.442695f;
    _306 = _underwaterLightExtinction;
    _307 = (_306 == 0.0f);
    if (!_307) {
      _309 = _atmosphereSeaBaseline;
      _311 = _viewPos.y;
      _312 = _underwaterExtinctionStartDepth;
      _315 = _underwaterExtinctionEndDepth;
      _320 = saturate(((_309 - _312) - _311) / (_315 - _312));  // [sem: expr_sat]
    } else {
      _320 = 0.0f;  // [sem: expr_sat]
    }
    _322 = _underwatertExtinctionScale.x;
    _324 = -0.0f - (_322 * _306);
    _327 = _exposure0.x;
    _329 = _inverseExposureBoostMax;
    _330 = min(_329, max(1.0f, _327));
    _336 = (((1.0f - saturate(_230 / (_229 * 3.1415927f))) * _168) * ((_235 * _234) / (dot(float3(exp2(_291 * _294), exp2(_292 * _294), exp2(_293 * _294)), float3(0.299f, 0.587f, 0.114f)) * _168))) * exp2(((_320 * _324) / _330) * 1.442695f);
    _337 = dot(float3(_71, _66, _73), float3(_174, _175, _176));
    _339 = _cloudPhaseConstFront;
    _340 = _339 * _339;
    _347 = (_337 * _337) + 1.0f;
    _348 = _340 + 1.0f;
    _356 = (((1.0f - _340) * 3.0f) / ((_340 + 2.0f) * 2.0f)) * 0.07957747f;
    _357 = (_347 / exp2(log2(_348 - ((_337 * 2.0f) * _339)) * 1.5f)) * _356;
    _358 = _cloudPhaseConstBack;
    _359 = _358 * _358;
    _365 = _359 + 1.0f;
    _366 = _358 * -2.0f;
    _373 = (((1.0f - _359) * 3.0f) / ((_359 + 2.0f) * 2.0f)) * 0.039788734f;
    _375 = ((_347 / exp2(log2(_365 - (_366 * _337)) * 1.5f)) * _373) + _357;
    _377 = _moonSizeAngleCosine;
    _379 = _moonLightIntensity;
    _380 = _moonLightPreset;
    _382 = (1.0f - _377) * 6.2831855f;
    if (!_254) {
      _394 = ((exp2(log2(saturate((_253 + -1.0f) / (_253 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    } else {
      _394 = 0.99609375f;
    }
    _397 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_268, _394), 0.0f))).x) * -1.442695f;
    if (!_307) {
      _408 = _atmosphereSeaBaseline;
      _410 = _viewPos.y;
      _411 = _underwaterExtinctionStartDepth;
      _414 = _underwaterExtinctionEndDepth;
      _419 = saturate(((_408 - _411) - _410) / (_414 - _411));  // [sem: expr_sat]
    } else {
      _419 = 0.0f;  // [sem: expr_sat]
    }
    if (!_307) {
      _425 = _atmosphereSeaBaseline;
      _427 = _viewPos.y;
      _428 = _underwaterExtinctionStartDepth;
      _431 = _underwaterExtinctionEndDepth;
      _436 = saturate(((_425 - _428) - _427) / (_431 - _428));  // [sem: expr_sat]
    } else {
      _436 = 0.0f;  // [sem: expr_sat]
    }
    _443 = ((((_380 * _379) / (dot(float3(exp2(_397 * _291), exp2(_397 * _292), exp2(_397 * _293)), float3(0.299f, 0.587f, 0.114f)) * _382)) * _382) * exp2(((_419 * _324) / _330) * 1.442695f)) * exp2(((_436 * _324) / _330) * 1.442695f);
    _444 = dot(float3(_71, _66, _73), float3(_170, _171, _172));
    _446 = (_444 * _444) + 1.0f;
    _447 = _444 * 2.0f;
    _454 = (_446 / exp2(log2(_348 - (_447 * _339)) * 1.5f)) * _356;
    _462 = ((_446 / exp2(log2(_365 - (_366 * _444)) * 1.5f)) * _373) + _454;
    _464 = _cloudVisibleRange;
    _465 = min(_464, _134);
    _466 = (_86 == 5);
    bool __defer_435_9892 = false;
    if (_83) {
      _469 = _cloudDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_469)) + (uint)(-1))) > (uint)15)) {
        _473 = _cloudDensityVolumeInfo.y;
        if ((_473 & 1) == 0) {
          _675 = 0.0f;
          _676 = 3.4028235e+38f;
          _677 = ((int)((uint)((uint)(1) << (_469 & 31)) + (uint)(-1)));
        } else {
          _482 = 0;
          _483 = 3.4028235e+38f;
          _484 = 0.0f;
          _485 = 0;
          while(true) {
            if ((uint)_482 < (uint)_469) {
              _490 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[0].x;
              _491 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[1].x;
              _492 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[2].x;
              _494 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[0].y;
              _495 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[1].y;
              _496 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[2].y;
              _498 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[0].z;
              _499 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[1].z;
              _500 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[2].z;
              _502 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[0].w;
              _503 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[1].w;
              _504 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_482]._relativeWorldToLocal)[2].w;
              _508 = mad(_498, _138, mad(_494, _137, (_490 * _136))) + _502;
              _512 = mad(_499, _138, mad(_495, _137, (_491 * _136))) + _503;
              _516 = mad(_500, _138, mad(_496, _137, (_492 * _136))) + _504;
              _519 = mad(_498, _73, mad(_494, _66, (_490 * _71)));
              _522 = mad(_499, _73, mad(_495, _66, (_491 * _71)));
              _525 = mad(_500, _73, mad(_496, _66, (_492 * _71)));
              _526 = abs(_519);
              bool __defer_487_531 = false;
              if (!(_526 < 1e-06f) || !(abs(_508) > 0.5f)) {
                __defer_487_531 = true;
              } else {
                _665 = _483;
                _666 = _484;
                _667 = _485;
              }
              if (__defer_487_531) {
                _532 = abs(_522);
                bool __defer_531_537 = false;
                if (!(_532 < 1e-06f) || !(abs(_512) > 0.5f)) {
                  __defer_531_537 = true;
                } else {
                  _665 = _483;
                  _666 = _484;
                  _667 = _485;
                }
                if (__defer_531_537) {
                  _538 = abs(_525);
                  bool __defer_537_543 = false;
                  if (!(_538 < 1e-06f) || !(abs(_516) > 0.5f)) {
                    __defer_537_543 = true;
                  } else {
                    _665 = _483;
                    _666 = _484;
                    _667 = _485;
                  }
                  if (__defer_537_543) {
                    _553 = max(_526, 1e-06f) * select((_519 < 0.0f), -1.0f, 1.0f);
                    _554 = max(_532, 1e-06f) * select((_522 < 0.0f), -1.0f, 1.0f);
                    _555 = max(_538, 1e-06f) * select((_525 < 0.0f), -1.0f, 1.0f);
                    _559 = (-0.5f - _508) / _553;
                    _560 = (-0.5f - _512) / _554;
                    _561 = (-0.5f - _516) / _555;
                    _565 = (0.5f - _508) / _553;
                    _566 = (0.5f - _512) / _554;
                    _567 = (0.5f - _516) / _555;
                    _578 = max(max(max(min(_559, _565), min(_560, _566)), min(_561, _567)), 0.0f);
                    _579 = min(min(min(max(_559, _565), max(_560, _566)), max(_561, _567)), _162);
                    if (!(_579 < _578)) {
                      _583 = __3__37__0__0__g_cloudDensityVolumes[_482]._shapeParameter.z;
                      _584 = __3__37__0__0__g_cloudDensityVolumes[_482]._shapeParameter.w;
                      _586 = __3__37__0__0__g_cloudDensityVolumes[_482]._macroNoiseParameter.y;
                      _588 = __3__37__0__0__g_cloudDensityVolumes[_482]._modeParameter.x;
                      _591 = __3__37__0__0__g_cloudDensityVolumes[_482]._tornadoParameter.x;
                      _592 = __3__37__0__0__g_cloudDensityVolumes[_482]._tornadoParameter.y;
                      _597 = (max(_586, 0.0f) * 0.5f) + (max(_584, 0.0001f) - _583);
                      if (_588 == 1) {
                        _602 = __3__37__0__0__g_cloudDensityVolumes[_482]._animationParameter.x;
                        _603 = __3__37__0__0__g_cloudDensityVolumes[_482]._spiralParameter.z;
                        _604 = __3__37__0__0__g_cloudDensityVolumes[_482]._spiralParameter.y;
                        _606 = __3__37__0__0__g_cloudDensityVolumes[_482]._vortexParameter.w;
                        _625 = (((_597 + 1.001f) + max(_602, 0.0f)) + (max(_606, 0.0f) * 0.5f));
                        _626 = (1.0f / max(max(_604, _603), 0.0001f));
                      } else {
                        if (_588 == 2) {
                          _625 = ((_597 + 0.001f) + max(max(_591, _592), 0.0001f));
                          _626 = 0.0f;
                        } else {
                          _625 = (_597 + 1.001f);
                          _626 = 1.0f;
                        }
                      }
                      _627 = _625 * 0.5f;
                      if (!(_627 <= 0.0f)) {
                        _630 = _626 * _512;
                        _631 = _626 * _522;
                        _632 = dot(float3(_519, _631, _525), float3(_519, _631, _525));
                        _635 = dot(float3(_508, _630, _516), float3(_508, _630, _516)) - (_627 * _627);
                        bool __defer_629_655 = false;
                        if (_632 < 1e-12f) {
                          _656 = (_635 < 0.0f);
                          _657 = _578;
                          _658 = _579;
                          __defer_629_655 = true;
                        } else {
                          _640 = dot(float3(_508, _630, _516), float3(_519, _631, _525));
                          _643 = (_640 * _640) - (_635 * _632);
                          if (!(_643 < 0.0f)) {
                            _646 = sqrt(_643);
                            _650 = max(_578, (((-0.0f - _640) - _646) / _632));
                            _653 = min(_579, ((_646 - _640) / _632));
                            _656 = (_653 >= _650);
                            _657 = _650;
                            _658 = _653;
                            __defer_629_655 = true;
                          } else {
                            _665 = _483;
                            _666 = _484;
                            _667 = _485;
                          }
                        }
                        if (__defer_629_655) {
                          if (_656) {
                            _665 = min(_483, _657);
                            _666 = max(_484, _658);
                            _667 = ((int)(_485) | (int)((int)((uint)(1) << _482)));
                          } else {
                            _665 = _483;
                            _666 = _484;
                            _667 = _485;
                          }
                        }
                      } else {
                        _665 = _483;
                        _666 = _484;
                        _667 = _485;
                      }
                    } else {
                      _665 = _483;
                      _666 = _484;
                      _667 = _485;
                    }
                  }
                }
              }
              _668 = (int)(_482) + (int)(1);
              if ((uint)_668 < (uint)16) {
                _482 = _668;
                _483 = _665;
                _484 = _666;
                _485 = _667;
                continue;
              } else {
                _671 = _665;
                _672 = _666;
                _673 = _667;
              }
            } else {
              _671 = _483;
              _672 = _484;
              _673 = _485;
            }
            _675 = _671;
            _676 = _672;
            _677 = _673;
            break;
          }
        }
      } else {
        _675 = 3.4028235e+38f;
        _676 = 0.0f;
        _677 = 0;
      }
      _679 = _heightFogDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_679)) + (uint)(-1))) > (uint)15)) {
        _683 = _heightFogDensityVolumeInfo.y;
        if ((_683 & 1) == 0) {
          _807 = 0.0f;
          _808 = 3.4028235e+38f;
          _809 = ((int)((uint)((uint)(1) << (_679 & 31)) + (uint)(-1)));
        } else {
          _692 = 0;
          _693 = 3.4028235e+38f;
          _694 = 0.0f;
          _695 = 0;
          while(true) {
            if ((uint)_692 < (uint)_679) {
              _700 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[0].x;
              _701 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[1].x;
              _702 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[2].x;
              _704 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[0].y;
              _705 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[1].y;
              _706 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[2].y;
              _708 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[0].z;
              _709 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[1].z;
              _710 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[2].z;
              _712 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[0].w;
              _713 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[1].w;
              _714 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_692]._relativeWorldToLocal)[2].w;
              _718 = mad(_708, _138, mad(_704, _137, (_700 * _136))) + _712;
              _722 = mad(_709, _138, mad(_705, _137, (_701 * _136))) + _713;
              _726 = mad(_710, _138, mad(_706, _137, (_702 * _136))) + _714;
              _729 = mad(_708, _73, mad(_704, _66, (_700 * _71)));
              _732 = mad(_709, _73, mad(_705, _66, (_701 * _71)));
              _735 = mad(_710, _73, mad(_706, _66, (_702 * _71)));
              _736 = abs(_729);
              bool __defer_697_741 = false;
              if (!(_736 < 1e-06f) || !(abs(_718) > 0.5f)) {
                __defer_697_741 = true;
              } else {
                _797 = _693;
                _798 = _694;
                _799 = _695;
              }
              if (__defer_697_741) {
                _742 = abs(_732);
                bool __defer_741_747 = false;
                if (!(_742 < 1e-06f) || !(abs(_722) > 0.5f)) {
                  __defer_741_747 = true;
                } else {
                  _797 = _693;
                  _798 = _694;
                  _799 = _695;
                }
                if (__defer_741_747) {
                  _748 = abs(_735);
                  bool __defer_747_753 = false;
                  if (!(_748 < 1e-06f) || !(abs(_726) > 0.5f)) {
                    __defer_747_753 = true;
                  } else {
                    _797 = _693;
                    _798 = _694;
                    _799 = _695;
                  }
                  if (__defer_747_753) {
                    _763 = max(_736, 1e-06f) * select((_729 < 0.0f), -1.0f, 1.0f);
                    _764 = max(_742, 1e-06f) * select((_732 < 0.0f), -1.0f, 1.0f);
                    _765 = max(_748, 1e-06f) * select((_735 < 0.0f), -1.0f, 1.0f);
                    _769 = (-0.5f - _718) / _763;
                    _770 = (-0.5f - _722) / _764;
                    _771 = (-0.5f - _726) / _765;
                    _775 = (0.5f - _718) / _763;
                    _776 = (0.5f - _722) / _764;
                    _777 = (0.5f - _726) / _765;
                    _788 = max(max(max(min(_769, _775), min(_770, _776)), min(_771, _777)), 0.0f);
                    _789 = min(min(min(max(_769, _775), max(_770, _776)), max(_771, _777)), _162);
                    if (!(_789 < _788)) {
                      _797 = min(_693, _788);
                      _798 = max(_694, _789);
                      _799 = ((int)(_695) | (int)((int)((uint)(1) << _692)));
                    } else {
                      _797 = _693;
                      _798 = _694;
                      _799 = _695;
                    }
                  }
                }
              }
              _800 = (int)(_692) + (int)(1);
              if ((uint)_800 < (uint)16) {
                _692 = _800;
                _693 = _797;
                _694 = _798;
                _695 = _799;
                continue;
              } else {
                _803 = _797;
                _804 = _798;
                _805 = _799;
              }
            } else {
              _803 = _693;
              _804 = _694;
              _805 = _695;
            }
            _807 = _803;
            _808 = _804;
            _809 = _805;
            break;
          }
        }
      } else {
        _807 = 3.4028235e+38f;
        _808 = 0.0f;
        _809 = 0;
      }
      _815 = log2(exp2(log2(max(1.0f, (_464 * 0.00033333333f))) * 0.0078125f));
      _821 = (uint)((uint)((int)((int)(_86) << 7) + (int)(128))) / (uint)(6);
      if ((uint)_117 < (uint)_821) {
        _825 = 1;
        _826 = 0.0f;
        _827 = 0.0f;
        _828 = 0.0f;
        _829 = 0.0f;
        _830 = _127;
        _831 = _126;
        _832 = _125;
        _833 = _124;
        _834 = _123;
        _835 = _122;
        _836 = _121;
        _837 = _120;
        _838 = _119;
        _839 = _118;
        _840 = _117;
        _841 = _116;
        _842 = _115;
        while(true) {
          _844 = (float)((int)(_840));
          _854 = (((exp2(select(((uint)_840 < (uint)12), (_844 * 0.33f), (_844 + -8.039999f)) * _815) + -1.0f) * (_465 + -128.0f)) / (exp2(_815 * 128.0f) + -1.0f)) + 128.0f;
          _855 = min(_854, _162);
          _857 = max(0.0f, (_855 - _842));
          _859 = (_857 * _80) + _842;
          _861 = _distanceScale;
          _862 = _861 * _857;
          _866 = (_859 * _71) + _136;
          _867 = (_859 * _66) + _137;
          _868 = (_859 * _73) + _138;
          _870 = _climateTextureSize.x;
          _871 = _climateTextureSize.y;
          _874 = (float)((int)((int)(_870) >> 1));
          _875 = (float)((int)((int)(_871) >> 1));
          _877 = _climateTextureOnePixelMeter.x;
          _878 = _climateTextureOnePixelMeter.y;
          _883 = (float)((int)(_870));
          _884 = (float)((int)(_871));
          _890 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_874 + (_866 / _877)) / _883), (1.0f - ((_875 + (_868 / _878)) / _884))), 0.0f);
          _897 = select(and((_859 >= _675), (_859 <= _676)), _677, 0);
          _901 = select(and((_855 >= _675), (_855 <= _676)), _677, 0);
          _905 = select(and((_859 >= _807), (_859 <= _808)), _809, 0);
          _909 = (_855 * _71) + _136;
          _910 = (_855 * _66) + _137;
          _911 = (_855 * _73) + _138;
          _913 = _viewPos.x;
          _914 = _viewPos.z;
          _915 = _909 - _913;
          _916 = _911 - _914;
          _920 = sqrt((_915 * _915) + (_916 * _916));
          _922 = _cloudAltitude;
          _927 = _922 - (max(((_920 * _920) + -400000.0f), 0.0f) * 1e-06f);
          _929 = _cloudAlpha;
          _930 = _cloudBaseScale;
          _931 = _930 * 0.0004f;
          _932 = _cloudBaseContrast;
          _933 = _932 * 10.0f;
          _935 = _cloudThickness;
          _937 = _earthRadius;
          _939 = _937 + _910;
          _948 = ((sqrt(((_911 * _911) + (_909 * _909)) + (_939 * _939)) - _927) - _937) / _935;
          if (!or((_948 < 0.0f), (_948 > 1.0f))) {
            _954 = _cloudBaseDensity;
            _960 = _cloudSeed;
            _962 = _time.x;
            _963 = _cloudFlow;
            _964 = _cloudScrollMultiplier;
            _969 = _931 * _909;
            _971 = _931 * _911;
            _973 = ((_931 * (_910 - _927)) - _960) - (((_964 * 0.001f) * _963) * _962);
            _974 = _cloudScroll.x;
            _975 = _cloudScroll.y;
            _976 = _931 * _974;
            _978 = _931 * _975;
            _1005 = 1.0f - sqrt(saturate((1.0f - _948) * 1.4285715f));
            _1007 = saturate(_948 * 10.0f);  // [sem: expr_sat]
            _1011 = max((_1005 * 0.5f), ((_1005 * _1005) * _1005));
            _1012 = _933 + 1.0f;
            _1014 = (_890.x + -1.55f) + (saturate((_954 * 0.5f) + 0.175f) * 3.0f);
            _1024 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_969 * 0.7f) + 0.37f) - (_978 * 0.3600427f)) - (_976 * 0.9863413f)), (_973 + 0.29f), ((((_971 * 0.7f) + 0.71f) - (_978 * 0.9863413f)) + (_976 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_1014 / _1012)) * ((_932 * 12.857142f) + 1.2857143f)) - _1011) * _1007;
            _1031 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_969 - (_976 * 5.0f)), _973, (_971 - (_978 * 5.0f))), 0.0f)).x) + -0.5f) * _1012) + _1014) - _1011) * _1007;
            if (!and((_1024 <= 0.0f), (_1031 <= 0.0f))) {
              _1042 = ((1.0f - ((1.0f - _1031) * (1.0f - _1024))) * _929);
            } else {
              _1042 = 0.0f;
            }
          } else {
            _1042 = 0.0f;
          }
          _1043 = _cloudFadeRange;
          _1044 = (_1043 > 1e-05f);
          if (_1044) {
            _1046 = _cloudNear;
            _1054 = saturate((((1.0f - _1046) * _920) / max(1e-05f, _1043)) + _1046);  // [sem: expr_sat]
          } else {
            _1054 = 1.0f;  // [sem: expr_sat]
          }
          _1057 = _cloudDensityVolumeInfo.x;
          _1059 = select(((uint)_1057 < (uint)17), _1057, 0);
          _1060 = (_1059 == 0);
          if (!or((_901 == 0), _1060)) {
            _1064 = _cloudDensityVolumeInfo.y;
            _1066 = ((_1064 & 32) != 0);
            _1070 = 0.0f;
            _1071 = 0;
            while(true) {
              if ((uint)_1071 < (uint)_1059) {
                if (!((((int)((uint)(1) << _1071)) & _901) == 0)) {
                  _1080 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[0].x;
                  _1081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[1].x;
                  _1082 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[2].x;
                  _1084 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[0].y;
                  _1085 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[1].y;
                  _1086 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[2].y;
                  _1088 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[0].z;
                  _1089 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[1].z;
                  _1090 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[2].z;
                  _1092 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[0].w;
                  _1093 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[1].w;
                  _1094 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1071]._relativeWorldToLocal)[2].w;
                  _1098 = mad(_1088, _911, mad(_1084, _910, (_1080 * _909))) + _1092;
                  _1102 = mad(_1089, _911, mad(_1085, _910, (_1081 * _909))) + _1093;
                  _1106 = mad(_1090, _911, mad(_1086, _910, (_1082 * _909))) + _1094;
                  _1108 = abs(_1102);
                  _1114 = max((abs(_1098) + -0.5f), max((_1108 + -0.5f), (abs(_1106) + -0.5f)));
                  if (!(_1114 >= 0.0f)) {
                    _1118 = __3__37__0__0__g_cloudDensityVolumes[_1071]._shapeParameter.y;
                    _1121 = max((saturate(_1118) * 0.5f), 0.0001f);
                    _1124 = saturate((_1121 + _1114) / _1121);  // [sem: expr_sat]
                    _1129 = 1.0f - ((_1124 * _1124) * (3.0f - (_1124 * 2.0f)));
                    if (!(_1129 <= 0.0f)) {
                      bool __defer_1131_1157 = false;
                      if (!(_1066) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1098 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1102 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1106 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1071)) << 3))), 0))).x) > 0.5f)) {
                        __defer_1131_1157 = true;
                      } else {
                        _1465 = _1070;
                      }
                      if (__defer_1131_1157) {
                        _1158 = __3__37__0__0__g_cloudDensityVolumes[_1071]._shapeParameter.x;
                        if ((_1064 & 96) == 96) {
                          _1465 = ((_1129 * _1158) + _1070);
                        } else {
                          _1163 = __3__37__0__0__g_cloudDensityVolumes[_1071]._shapeParameter.z;
                          _1164 = __3__37__0__0__g_cloudDensityVolumes[_1071]._shapeParameter.w;
                          _1166 = __3__37__0__0__g_cloudDensityVolumes[_1071]._macroNoiseParameter.x;
                          _1167 = __3__37__0__0__g_cloudDensityVolumes[_1071]._macroNoiseParameter.y;
                          _1168 = __3__37__0__0__g_cloudDensityVolumes[_1071]._macroNoiseParameter.z;
                          _1169 = __3__37__0__0__g_cloudDensityVolumes[_1071]._macroNoiseParameter.w;
                          _1171 = __3__37__0__0__g_cloudDensityVolumes[_1071]._detailNoiseParameter.z;
                          _1172 = __3__37__0__0__g_cloudDensityVolumes[_1071]._detailNoiseParameter.w;
                          _1174 = __3__37__0__0__g_cloudDensityVolumes[_1071]._modeParameter.x;
                          _1175 = __3__37__0__0__g_cloudDensityVolumes[_1071]._modeParameter.y;
                          _1177 = __3__37__0__0__g_cloudDensityVolumes[_1071]._vortexParameter.x;
                          _1178 = __3__37__0__0__g_cloudDensityVolumes[_1071]._vortexParameter.y;
                          _1179 = __3__37__0__0__g_cloudDensityVolumes[_1071]._vortexParameter.z;
                          _1180 = __3__37__0__0__g_cloudDensityVolumes[_1071]._vortexParameter.w;
                          _1182 = __3__37__0__0__g_cloudDensityVolumes[_1071]._spiralParameter.x;
                          _1183 = __3__37__0__0__g_cloudDensityVolumes[_1071]._spiralParameter.y;
                          _1184 = __3__37__0__0__g_cloudDensityVolumes[_1071]._spiralParameter.z;
                          _1185 = __3__37__0__0__g_cloudDensityVolumes[_1071]._spiralParameter.w;
                          _1187 = __3__37__0__0__g_cloudDensityVolumes[_1071]._animationParameter.x;
                          _1188 = __3__37__0__0__g_cloudDensityVolumes[_1071]._animationParameter.y;
                          _1189 = __3__37__0__0__g_cloudDensityVolumes[_1071]._animationParameter.w;
                          _1191 = __3__37__0__0__g_cloudDensityVolumes[_1071]._flowParameter.x;
                          _1192 = __3__37__0__0__g_cloudDensityVolumes[_1071]._flowParameter.y;
                          _1193 = __3__37__0__0__g_cloudDensityVolumes[_1071]._flowParameter.z;
                          _1195 = __3__37__0__0__g_cloudDensityVolumes[_1071]._tornadoParameter.x;
                          _1196 = __3__37__0__0__g_cloudDensityVolumes[_1071]._tornadoParameter.y;
                          _1197 = __3__37__0__0__g_cloudDensityVolumes[_1071]._tornadoParameter.z;
                          _1198 = __3__37__0__0__g_cloudDensityVolumes[_1071]._tornadoParameter.w;
                          bool __defer_1162_1235 = false;
                          if (_1066) {
                            __defer_1162_1235 = true;
                          } else {
                            _1204 = (max(_1167, 0.0f) * 0.5f) + (max(_1164, 0.0001f) - _1163);
                            if (_1174 == 1) {
                              _1226 = (((_1204 + 1.001f) + max(_1187, 0.0f)) + (max(_1180, 0.0f) * 0.5f));
                              _1227 = (1.0f / max(max(_1183, _1184), 0.0001f));
                            } else {
                              if (_1174 == 2) {
                                _1226 = ((_1204 + 0.001f) + max(max(_1195, _1196), 0.0001f));
                                _1227 = 0.0f;
                              } else {
                                _1226 = (_1204 + 1.001f);
                                _1227 = 1.0f;
                              }
                            }
                            _1228 = _1226 * 0.5f;
                            _1229 = _1227 * _1102;
                            if (_1228 > 0.0f) {
                              if (dot(float3(_1098, _1229, _1106), float3(_1098, _1229, _1106)) < (_1228 * _1228)) {
                                __defer_1162_1235 = true;
                              } else {
                                _1465 = _1070;
                              }
                            } else {
                              _1465 = _1070;
                            }
                          }
                          if (__defer_1162_1235) {
                            _1237 = _time.x;
                            _1242 = sqrt((_1106 * _1106) + (_1098 * _1098)) * 2.0f;
                            _1246 = saturate(1.0f - (_1242 / max(_1178, 0.0001f)));  // [sem: expr_sat]
                            _1247 = _1237 * _1189;
                            _1248 = (_1174 == 1);
                            _1249 = (_1174 == 2);
                            bool __defer_1235_1359 = false;
                            bool __defer_1235_1348 = false;
                            if (_1248) {
                              _1326 = exp2(log2(_1246) * max(_1185, 0.0001f));
                              _1328 = max(_1184, 0.0001f);
                              _1332 = _1102 / (((max(_1183, 0.0001f) - _1328) * _1326) + _1328);
                              _1339 = (((_1246 * _1246) * _1177) * ((_1242 * _1179) + _1102)) - (_1246 * _1247);
                              _1340 = sin(_1339);
                              _1341 = cos(_1339);
                              _1344 = (_1341 * _1098) - (_1340 * _1106);
                              _1347 = (_1341 * _1106) + (_1340 * _1098);
                              if (_1249) {
                                _1349 = 0.0f;
                                _1350 = 1.0f;
                                _1351 = _1326;
                                _1352 = _1246;
                                _1353 = _1344;
                                _1354 = _1332;
                                _1355 = _1347;
                                __defer_1235_1348 = true;
                              } else {
                                _1360 = _1326;
                                _1361 = _1344;
                                _1362 = _1332;
                                _1363 = _1347;
                                __defer_1235_1359 = true;
                              }
                            } else {
                              if (_1249) {
                                _1253 = saturate(_1102 + 0.5f);  // [sem: expr_sat]
                                _1259 = max(_1195, 0.0001f);
                                _1262 = ((max(_1196, 0.0001f) - _1259) * exp2(log2(_1253) * max(_1197, 0.0001f))) + _1259;
                                _1264 = atan(_1106 / _1098);
                                _1267 = (_1098 < 0.0f);
                                _1268 = (_1098 == 0.0f);
                                _1269 = (_1106 >= 0.0f);
                                _1270 = (_1106 < 0.0f);
                                _1280 = max(((float)((uint)((uint)(_1175)))), 1.0f);
                                _1281 = _1253 * _1179;
                                _1292 = _1262 * _1172;
                                _1294 = max((_1262 - _1292), 0.0f);
                                _1295 = _1242 - _1294;
                                _1296 = _1294 * (acos(min(max(cos(((((_1281 * -6.2831855f) - _1247) + select(and(_1268, _1269), 1.5707964f, select(and(_1268, _1270), -1.5707964f, select(and(_1267, _1270), (_1264 + -3.1415927f), select(and(_1267, _1269), (_1264 + 3.1415927f), _1264))))) * _1280) + _1182), -1.0f), 1.0f)) / _1280);
                                _1301 = _1242 - _1262;
                                _1310 = saturate(1.0f - (_1242 / _1262));  // [sem: expr_sat]
                                _1313 = ((_1310 + _1281) * _1177) - _1247;
                                _1314 = sin(_1313);
                                _1315 = cos(_1313);
                                _1349 = ((saturate(_1180) * (((-0.0f - _1301) - _1292) + sqrt((_1295 * _1295) + (_1296 * _1296)))) + _1301);
                                _1350 = _1262;
                                _1351 = 0.0f;
                                _1352 = _1310;
                                _1353 = ((_1315 * _1098) - (_1314 * _1106));
                                _1354 = _1102;
                                _1355 = ((_1315 * _1106) + (_1314 * _1098));
                                __defer_1235_1348 = true;
                              } else {
                                _1360 = 0.0f;
                                _1361 = _1098;
                                _1362 = _1102;
                                _1363 = _1106;
                                __defer_1235_1359 = true;
                              }
                            }
                            if (__defer_1235_1348) {
                              _1375 = _1350;
                              _1376 = _1351;
                              _1377 = _1352;
                              _1378 = _1353;
                              _1379 = _1354;
                              _1380 = _1355;
                              _1381 = max(_1349, ((_1108 * 2.0f) + -1.0f));
                            }
                            if (__defer_1235_1359) {
                              _1364 = _1361 * 2.0f;
                              _1365 = _1362 * 2.0f;
                              _1366 = _1363 * 2.0f;
                              _1375 = 1.0f;
                              _1376 = _1360;
                              _1377 = _1246;
                              _1378 = _1361;
                              _1379 = _1362;
                              _1380 = _1363;
                              _1381 = (sqrt(((_1365 * _1365) + (_1364 * _1364)) + (_1366 * _1366)) + -1.0f);
                            }
                            if (_1167 > 0.0f) {
                              _1384 = _1237 * _1188;
                              _1388 = max(_1166, 0.0001f);
                              _1406 = (_1381 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1384 * _1191) + _1168) + (_1388 * _1378)), (((_1384 * _1192) + _1169) + (_1388 * _1379)), (((_1384 * _1193) + _1171) + (_1388 * _1380))), 0.0f)).x) + -0.5f) * _1167));
                            } else {
                              _1406 = _1381;
                            }
                            if (and(_1248, (_1180 > 0.0f))) {
                              _1411 = atan(_1106 / _1098);
                              _1414 = (_1098 < 0.0f);
                              _1415 = (_1098 == 0.0f);
                              _1416 = (_1106 >= 0.0f);
                              _1417 = (_1106 < 0.0f);
                              _1439 = (_1406 - (((_1180 * 0.5f) * _1377) * cos(((((_1242 * _1179) - _1247) + select(and(_1415, _1416), 1.5707964f, select(and(_1415, _1417), -1.5707964f, select(and(_1414, _1417), (_1411 + -3.1415927f), select(and(_1414, _1416), (_1411 + 3.1415927f), _1411))))) * max(((float)((uint)((uint)(_1175)))), 1.0f)) + _1182)));
                            } else {
                              _1439 = _1406;
                            }
                            if (and(_1249, (_1198 > 0.0f))) {
                              _1447 = max(_1439, ((_1375 * _1198) - _1242));
                            } else {
                              _1447 = _1439;
                            }
                            _1449 = max(_1164, 0.0001f);
                            _1455 = saturate((((_1163 - (_1376 * _1187)) + _1447) + _1449) / (_1449 * 2.0f));  // [sem: expr_sat]
                            _1465 = (((_1129 * _1158) * (1.0f - ((_1455 * _1455) * (3.0f - (_1455 * 2.0f))))) + _1070);
                          }
                        }
                      }
                    } else {
                      _1465 = _1070;
                    }
                  } else {
                    _1465 = _1070;
                  }
                } else {
                  _1465 = _1070;
                }
                _1466 = (int)(_1071) + (int)(1);
                if ((uint)_1466 < (uint)16) {
                  _1070 = _1465;
                  _1071 = _1466;
                  continue;
                } else {
                  _1469 = _1465;
                }
              } else {
                _1469 = _1070;
              }
              break;
              break;
            }
            _1472 = saturate(_1469);  // [sem: _1469_sat]
          } else {
            _1472 = 0.0f;  // [sem: _1469_sat]
          }
          _1475 = (saturate(_1472 + (_1054 * _1042)) > 0.001f);
          if (and((_841 != 0), _1475)) {
            _5753 = _842;
            _5754 = 0;
            _5755 = ((int)((uint)((uint)(_840)) + (uint)(-2)));
            _5756 = _839;
            _5757 = _838;
            _5758 = _837;
            _5759 = _836;
            _5760 = _835;
            _5761 = _834;
            _5762 = _833;
            _5763 = _832;
            _5764 = _831;
            _5765 = _830;
            _5766 = _829;
            _5767 = _828;
            _5768 = _827;
            _5769 = _826;
            _5770 = _825;
            _5771 = 0;
          } else {
            _1481 = ((uint)_840 < (uint)126);
            _1483 = ((int)(uint)(_1475)) ^ 1;
            _1486 = (uint)((uint)(_840)) + (uint)((uint)(select(_1481, _1483, 0)));
            _1488 = _935 + _922;
            if (!(_854 < _162) || !(or(and((_809 != 0), (_854 < _808)), or(and((_677 != 0), (_854 < _676)), (_867 < _1488))))) {
              _1502 = (_137 > _1488);
            } else {
              _1502 = true;
            }
            _1515 = _867 + _140;
            _1516 = _866 * _866;
            _1518 = _868 * _868;
            _1519 = _1518 + _1516;
            _1521 = sqrt(_1519 + (_1515 * _1515));
            _1522 = _866 / _1521;
            _1523 = _1515 / _1521;
            _1524 = _868 / _1521;
            _1525 = _1521 - _937;
            if (_1525 > 0.0f) {
              _1528 = dot(float3(_1522, _1523, _1524), float3(_71, _66, _73));
              _1530 = _sunDirection.x;
              _1531 = _sunDirection.y;
              _1532 = _sunDirection.z;
              _1535 = _atmosphereThickness;
              _1538 = min(max(_1525, 16.0f), (_1535 + -16.0f));
              _1546 = max(_1538, 0.0f);
              _1553 = (-0.0f - sqrt((_1546 + (_937 * 2.0f)) * _1546)) / (_1546 + _937);
              _1554 = (_1528 > _1553);
              if (_1554) {
                _1576 = ((exp2(log2(saturate((_1528 - _1553) / (1.0f - _1553))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _1576 = ((exp2(log2(saturate((_1553 - _1528) / (_1553 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _1578 = (exp2(log2(saturate((_1538 + -16.0f) / (_1535 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
              _1585 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1578, _1576, ((1.0f - exp2(-1.1541561f - (dot(float3(_1522, _1523, _1524), float3(_1530, _1531, _1532)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _1590 = _moonDirection.x;
              _1591 = _moonDirection.y;
              _1592 = _moonDirection.z;
              if (_1554) {
                _1615 = ((exp2(log2(saturate((_1528 - _1553) / (1.0f - _1553))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _1615 = ((exp2(log2(saturate((_1553 - _1528) / (_1553 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _1621 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1578, _1615, ((1.0f - exp2(-1.1541561f - (dot(float3(_1522, _1523, _1524), float3(_1590, _1591, _1592)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _1629 = _1585.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1630 = _1585.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1631 = _1585.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1632 = (_1621.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1633 = (_1621.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1634 = (_1621.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _1629 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1630 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1631 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1632 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1633 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _1634 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _1636 = _moonDirection.x;
            _1637 = _moonDirection.y;
            _1638 = _moonDirection.z;
            _1640 = _sunDirection.x;
            _1641 = _sunDirection.y;
            _1642 = _sunDirection.z;
            _1643 = max(_1525, 0.01f);
            _1644 = -0.0f - _1643;
            _1646 = _rayleighScaledHeight;
            _1648 = _mieScaledHeight;
            _1653 = exp2((_1644 / _1646) * 1.442695f);
            _1654 = exp2((_1644 / _1648) * 1.442695f);
            _1655 = _866 - _913;
            _1656 = _868 - _914;
            _1659 = (_1655 * _1655) + (_1656 * _1656);
            _1660 = sqrt(_1659);
            _1664 = max(((_1660 * _1660) + -400000.0f), 0.0f) * 1e-06f;
            _1665 = _922 - _1664;
            _1667 = _cloudDetailScale;
            _1668 = _1667 * 0.004f;
            _1669 = _cloudDetailRatio;
            _1670 = _937 + _867;
            _1676 = (((-0.0f - _937) - _1665) + sqrt((_1670 * _1670) + _1519)) / _935;
            if (!or((_1676 < 0.0f), (_1676 > 1.0f))) {
              _1682 = _cloudBaseDensity;
              _1688 = _cloudSeed;
              _1690 = _time.x;
              _1691 = _cloudFlow;
              _1692 = _cloudScrollMultiplier;
              _1696 = (((_1692 * 0.001f) * _1691) * _1690) + _1688;
              _1697 = _867 - _1665;
              _1698 = _931 * _866;
              _1700 = _931 * _868;
              _1701 = (_1697 * _931) - _1696;
              _1702 = _cloudScroll.x;
              _1703 = _cloudScroll.y;
              _1704 = _930 * -0.0019999999f;
              _1705 = _1704 * _1702;
              _1706 = _1704 * _1703;
              _1713 = _931 * _1702;
              _1714 = _931 * _1703;
              _1717 = (_1713 * -0.9863413f) - (_1714 * 0.3600427f);
              _1720 = (_1713 * 0.3600427f) - (_1714 * 0.9863413f);
              _1734 = 1.0f - sqrt(saturate((1.0f - _1676) * 1.4285715f));
              _1736 = saturate(_1676 * 10.0f);  // [sem: expr_sat]
              _1740 = max((_1734 * 0.5f), ((_1734 * _1734) * _1734));
              _1741 = _933 + 1.0f;
              _1743 = (_890.x + -1.55f) + (saturate((_1682 * 0.5f) + 0.175f) * 3.0f);
              _1753 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1698 * 0.7f) + 0.37f) + _1717), (_1701 + 0.29f), (((_1700 * 0.7f) + 0.71f) + _1720)), 0.0f)).x) + -0.5f) + (_1743 / _1741)) * ((_932 * 12.857142f) + 1.2857143f)) - _1740) * _1736;
              _1760 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_1705 + _1698), _1701, (_1706 + _1700)), 0.0f)).x) + -0.5f) * _1741) + _1743) - _1740) * _1736;
              if (!and((_1753 <= 0.0f), (_1760 <= 0.0f))) {
                _1765 = _1668 * _866;
                _1767 = _1668 * _868;
                _1768 = _1668 / _931;
                _1773 = (_1668 * _1697) - (_1768 * _1696);
                _1782 = saturate(max((_1660 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _1784 = 1.884f - (_1782 * 1.413f);
                _1785 = _1784 * _1668;
                _1786 = _1785 * _866;
                _1788 = _1785 * _868;
                _1792 = -1.2355001f - (_1782 * 0.7065f);
                _1793 = _1713 * _1792;
                _1794 = _1714 * _1792;
                _1802 = (_1785 * _1697) - ((_1696 * 4.355f) * _1768);
                _1809 = (saturate(_1676 * 4.0f) * 0.8f) + 0.2f;
                _1810 = _1717 * 1.4285715f;
                _1811 = _1720 * 1.4285715f;
                [branch]
                if (_1753 > 0.0f) {
                  _1834 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1768 * _1810) + _1765), _1773, ((_1768 * _1811) + _1767)), 0.0f)).x)) * _1809) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1793 + (_1784 * _1810)) * _1768) + _1786), _1802, (((_1794 + (_1784 * _1811)) * _1768) + _1788)), 0.0f)).x));
                } else {
                  _1834 = 0.0f;
                }
                _1835 = _1834 * _1669;
                _1842 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1768 * _1705) + _1765), _1773, ((_1768 * _1706) + _1767)), 0.0f)).x)) * _1669) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1793 + (_1784 * _1705)) * _1768) + _1786), _1802, (((_1794 + (_1784 * _1706)) * _1768) + _1788)), 0.0f)).x)) * _1809;
                _1853 = ((1.0f - ((1.0f - saturate((_1760 - _1842) / (1.0f - _1842))) * (1.0f - saturate((_1753 - _1835) / (1.0f - _1835))))) * _929);
              } else {
                _1853 = 0.0f;
              }
            } else {
              _1853 = 0.0f;
            }
            if (_1044) {
              _1855 = _cloudNear;
              _1863 = saturate(((_1660 * (1.0f - _1855)) / max(1e-05f, _1043)) + _1855);  // [sem: expr_sat]
            } else {
              _1863 = 1.0f;  // [sem: expr_sat]
            }
            _1864 = _1863 * _1853;
            if (!or((_897 == 0), _1060)) {
              _1868 = _cloudDensityVolumeInfo.y;
              _1870 = ((_1868 & 32) != 0);
              _1872 = 0.0f;
              _1873 = 0.0f;
              _1874 = 0.0f;
              _1875 = 0.0f;
              _1876 = 0;
              while(true) {
                if ((uint)_1876 < (uint)_1059) {
                  if (!((((int)((uint)(1) << _1876)) & _897) == 0)) {
                    _1885 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[0].x;
                    _1886 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[1].x;
                    _1887 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[2].x;
                    _1889 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[0].y;
                    _1890 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[1].y;
                    _1891 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[2].y;
                    _1893 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[0].z;
                    _1894 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[1].z;
                    _1895 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[2].z;
                    _1897 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[0].w;
                    _1898 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[1].w;
                    _1899 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1876]._relativeWorldToLocal)[2].w;
                    _1903 = mad(_1893, _868, mad(_1889, _867, (_1885 * _866))) + _1897;
                    _1907 = mad(_1894, _868, mad(_1890, _867, (_1886 * _866))) + _1898;
                    _1911 = mad(_1895, _868, mad(_1891, _867, (_1887 * _866))) + _1899;
                    _1913 = abs(_1907);
                    _1919 = max((abs(_1903) + -0.5f), max((_1913 + -0.5f), (abs(_1911) + -0.5f)));
                    if (!(_1919 >= 0.0f)) {
                      _1923 = __3__37__0__0__g_cloudDensityVolumes[_1876]._shapeParameter.y;
                      _1926 = max((saturate(_1923) * 0.5f), 0.0001f);
                      _1929 = saturate((_1926 + _1919) / _1926);  // [sem: expr_sat]
                      _1934 = 1.0f - ((_1929 * _1929) * (3.0f - (_1929 * 2.0f)));
                      if (!(_1934 <= 0.0f)) {
                        bool __defer_1936_1962 = false;
                        if (!(_1870) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1903 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1907 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1911 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1876)) << 3))), 0))).x) > 0.5f)) {
                          __defer_1936_1962 = true;
                        } else {
                          _2314 = _1872;
                          _2315 = _1873;
                          _2316 = _1874;
                          _2317 = _1875;
                        }
                        if (__defer_1936_1962) {
                          _1963 = __3__37__0__0__g_cloudDensityVolumes[_1876]._shapeParameter.x;
                          _1964 = __3__37__0__0__g_cloudDensityVolumes[_1876]._shapeParameter.z;
                          _1965 = __3__37__0__0__g_cloudDensityVolumes[_1876]._shapeParameter.w;
                          _1967 = __3__37__0__0__g_cloudDensityVolumes[_1876]._macroNoiseParameter.x;
                          _1968 = __3__37__0__0__g_cloudDensityVolumes[_1876]._macroNoiseParameter.y;
                          _1969 = __3__37__0__0__g_cloudDensityVolumes[_1876]._macroNoiseParameter.z;
                          _1970 = __3__37__0__0__g_cloudDensityVolumes[_1876]._macroNoiseParameter.w;
                          _1972 = __3__37__0__0__g_cloudDensityVolumes[_1876]._detailNoiseParameter.x;
                          _1973 = __3__37__0__0__g_cloudDensityVolumes[_1876]._detailNoiseParameter.y;
                          _1974 = __3__37__0__0__g_cloudDensityVolumes[_1876]._detailNoiseParameter.z;
                          _1975 = __3__37__0__0__g_cloudDensityVolumes[_1876]._detailNoiseParameter.w;
                          _1977 = __3__37__0__0__g_cloudDensityVolumes[_1876]._modeParameter.x;
                          _1978 = __3__37__0__0__g_cloudDensityVolumes[_1876]._modeParameter.y;
                          _1980 = __3__37__0__0__g_cloudDensityVolumes[_1876]._vortexParameter.x;
                          _1981 = __3__37__0__0__g_cloudDensityVolumes[_1876]._vortexParameter.y;
                          _1982 = __3__37__0__0__g_cloudDensityVolumes[_1876]._vortexParameter.z;
                          _1983 = __3__37__0__0__g_cloudDensityVolumes[_1876]._vortexParameter.w;
                          _1985 = __3__37__0__0__g_cloudDensityVolumes[_1876]._spiralParameter.x;
                          _1986 = __3__37__0__0__g_cloudDensityVolumes[_1876]._spiralParameter.y;
                          _1987 = __3__37__0__0__g_cloudDensityVolumes[_1876]._spiralParameter.z;
                          _1988 = __3__37__0__0__g_cloudDensityVolumes[_1876]._spiralParameter.w;
                          _1990 = __3__37__0__0__g_cloudDensityVolumes[_1876]._animationParameter.x;
                          _1991 = __3__37__0__0__g_cloudDensityVolumes[_1876]._animationParameter.y;
                          _1992 = __3__37__0__0__g_cloudDensityVolumes[_1876]._animationParameter.z;
                          _1993 = __3__37__0__0__g_cloudDensityVolumes[_1876]._animationParameter.w;
                          _1995 = __3__37__0__0__g_cloudDensityVolumes[_1876]._flowParameter.x;
                          _1996 = __3__37__0__0__g_cloudDensityVolumes[_1876]._flowParameter.y;
                          _1997 = __3__37__0__0__g_cloudDensityVolumes[_1876]._flowParameter.z;
                          _1999 = __3__37__0__0__g_cloudDensityVolumes[_1876]._tornadoParameter.x;
                          _2000 = __3__37__0__0__g_cloudDensityVolumes[_1876]._tornadoParameter.y;
                          _2001 = __3__37__0__0__g_cloudDensityVolumes[_1876]._tornadoParameter.z;
                          _2002 = __3__37__0__0__g_cloudDensityVolumes[_1876]._tornadoParameter.w;
                          _2004 = __3__37__0__0__g_cloudDensityVolumes[_1876]._scatteringTint.x;
                          _2005 = __3__37__0__0__g_cloudDensityVolumes[_1876]._scatteringTint.y;
                          _2006 = __3__37__0__0__g_cloudDensityVolumes[_1876]._scatteringTint.z;
                          bool __defer_1962_2043 = false;
                          if (_1870) {
                            __defer_1962_2043 = true;
                          } else {
                            _2012 = (max(_1968, 0.0f) * 0.5f) + (max(_1965, 0.0001f) - _1964);
                            if (_1977 == 1) {
                              _2034 = (((_2012 + 1.001f) + max(_1990, 0.0f)) + (max(_1983, 0.0f) * 0.5f));
                              _2035 = (1.0f / max(max(_1986, _1987), 0.0001f));
                            } else {
                              if (_1977 == 2) {
                                _2034 = ((_2012 + 0.001f) + max(max(_1999, _2000), 0.0001f));
                                _2035 = 0.0f;
                              } else {
                                _2034 = (_2012 + 1.001f);
                                _2035 = 1.0f;
                              }
                            }
                            _2036 = _2034 * 0.5f;
                            _2037 = _2035 * _1907;
                            if (_2036 > 0.0f) {
                              if (dot(float3(_1903, _2037, _1911), float3(_1903, _2037, _1911)) < (_2036 * _2036)) {
                                __defer_1962_2043 = true;
                              } else {
                                _2314 = _1872;
                                _2315 = _1873;
                                _2316 = _1874;
                                _2317 = _1875;
                              }
                            } else {
                              _2314 = _1872;
                              _2315 = _1873;
                              _2316 = _1874;
                              _2317 = _1875;
                            }
                          }
                          if (__defer_1962_2043) {
                            _2045 = _time.x;
                            _2050 = sqrt((_1911 * _1911) + (_1903 * _1903)) * 2.0f;
                            _2054 = saturate(1.0f - (_2050 / max(_1981, 0.0001f)));  // [sem: expr_sat]
                            _2055 = _2045 * _1993;
                            _2056 = (_1977 == 1);
                            _2057 = (_1977 == 2);
                            bool __defer_2043_2167 = false;
                            bool __defer_2043_2156 = false;
                            if (_2056) {
                              _2134 = exp2(log2(_2054) * max(_1988, 0.0001f));
                              _2136 = max(_1987, 0.0001f);
                              _2140 = _1907 / (((max(_1986, 0.0001f) - _2136) * _2134) + _2136);
                              _2147 = (((_2054 * _2054) * _1980) * ((_2050 * _1982) + _1907)) - (_2054 * _2055);
                              _2148 = sin(_2147);
                              _2149 = cos(_2147);
                              _2152 = (_2149 * _1903) - (_2148 * _1911);
                              _2155 = (_2149 * _1911) + (_2148 * _1903);
                              if (_2057) {
                                _2157 = 0.0f;
                                _2158 = 1.0f;
                                _2159 = _2134;
                                _2160 = _2054;
                                _2161 = _2152;
                                _2162 = _2140;
                                _2163 = _2155;
                                __defer_2043_2156 = true;
                              } else {
                                _2168 = _2134;
                                _2169 = _2152;
                                _2170 = _2140;
                                _2171 = _2155;
                                __defer_2043_2167 = true;
                              }
                            } else {
                              if (_2057) {
                                _2061 = saturate(_1907 + 0.5f);  // [sem: expr_sat]
                                _2067 = max(_1999, 0.0001f);
                                _2070 = ((max(_2000, 0.0001f) - _2067) * exp2(log2(_2061) * max(_2001, 0.0001f))) + _2067;
                                _2072 = atan(_1911 / _1903);
                                _2075 = (_1903 < 0.0f);
                                _2076 = (_1903 == 0.0f);
                                _2077 = (_1911 >= 0.0f);
                                _2078 = (_1911 < 0.0f);
                                _2088 = max(((float)((uint)((uint)(_1978)))), 1.0f);
                                _2089 = _2061 * _1982;
                                _2100 = _2070 * _1975;
                                _2102 = max((_2070 - _2100), 0.0f);
                                _2103 = _2050 - _2102;
                                _2104 = _2102 * (acos(min(max(cos(((((_2089 * -6.2831855f) - _2055) + select(and(_2076, _2077), 1.5707964f, select(and(_2076, _2078), -1.5707964f, select(and(_2075, _2078), (_2072 + -3.1415927f), select(and(_2075, _2077), (_2072 + 3.1415927f), _2072))))) * _2088) + _1985), -1.0f), 1.0f)) / _2088);
                                _2109 = _2050 - _2070;
                                _2118 = saturate(1.0f - (_2050 / _2070));  // [sem: expr_sat]
                                _2121 = ((_2118 + _2089) * _1980) - _2055;
                                _2122 = sin(_2121);
                                _2123 = cos(_2121);
                                _2157 = ((saturate(_1983) * (((-0.0f - _2109) - _2100) + sqrt((_2103 * _2103) + (_2104 * _2104)))) + _2109);
                                _2158 = _2070;
                                _2159 = 0.0f;
                                _2160 = _2118;
                                _2161 = ((_2123 * _1903) - (_2122 * _1911));
                                _2162 = _1907;
                                _2163 = ((_2123 * _1911) + (_2122 * _1903));
                                __defer_2043_2156 = true;
                              } else {
                                _2168 = 0.0f;
                                _2169 = _1903;
                                _2170 = _1907;
                                _2171 = _1911;
                                __defer_2043_2167 = true;
                              }
                            }
                            if (__defer_2043_2156) {
                              _2183 = _2158;
                              _2184 = _2159;
                              _2185 = _2160;
                              _2186 = _2161;
                              _2187 = _2162;
                              _2188 = _2163;
                              _2189 = max(_2157, ((_1913 * 2.0f) + -1.0f));
                            }
                            if (__defer_2043_2167) {
                              _2172 = _2169 * 2.0f;
                              _2173 = _2170 * 2.0f;
                              _2174 = _2171 * 2.0f;
                              _2183 = 1.0f;
                              _2184 = _2168;
                              _2185 = _2054;
                              _2186 = _2169;
                              _2187 = _2170;
                              _2188 = _2171;
                              _2189 = (sqrt(((_2173 * _2173) + (_2172 * _2172)) + (_2174 * _2174)) + -1.0f);
                            }
                            if (_1968 > 0.0f) {
                              _2192 = _2045 * _1991;
                              _2196 = max(_1967, 0.0001f);
                              _2214 = (_2189 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2192 * _1995) + _1969) + (_2196 * _2186)), (((_2192 * _1996) + _1970) + (_2196 * _2187)), (((_2192 * _1997) + _1974) + (_2196 * _2188))), 0.0f)).x) + -0.5f) * _1968));
                            } else {
                              _2214 = _2189;
                            }
                            if (and(_2056, (_1983 > 0.0f))) {
                              _2219 = atan(_1911 / _1903);
                              _2222 = (_1903 < 0.0f);
                              _2223 = (_1903 == 0.0f);
                              _2224 = (_1911 >= 0.0f);
                              _2225 = (_1911 < 0.0f);
                              _2247 = (_2214 - (((_1983 * 0.5f) * _2185) * cos(((((_2050 * _1982) - _2055) + select(and(_2223, _2224), 1.5707964f, select(and(_2223, _2225), -1.5707964f, select(and(_2222, _2225), (_2219 + -3.1415927f), select(and(_2222, _2224), (_2219 + 3.1415927f), _2219))))) * max(((float)((uint)((uint)(_1978)))), 1.0f)) + _1985)));
                            } else {
                              _2247 = _2214;
                            }
                            if (and(_2057, (_2002 > 0.0f))) {
                              _2255 = max(_2247, ((_2183 * _2002) - _2050));
                            } else {
                              _2255 = _2247;
                            }
                            _2257 = max(_1965, 0.0001f);
                            _2263 = saturate((((_1964 - (_2184 * _1990)) + _2255) + _2257) / (_2257 * 2.0f));  // [sem: expr_sat]
                            _2268 = 1.0f - ((_2263 * _2263) * (3.0f - (_2263 * 2.0f)));
                            if (!or((_2268 >= 1.0f), or((_1973 <= 0.0f), (_2268 <= 0.0f)))) {
                              _2275 = _2045 * _1992;
                              _2279 = max(_1972, 0.0001f);
                              _2303 = saturate(_2268 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2275 * _1995) + _1969) + (_2279 * _2186)), (((_2275 * _1996) + _1970) + (_2279 * _2187)), (((_2275 * _1997) + _1974) + (_2279 * _2188))), 0.0f)).x) * _1973) * saturate(1.0f - abs((_2268 * 2.0f) + -1.0f))));
                            } else {
                              _2303 = _2268;  // [sem: expr_sat]
                            }
                            _2305 = (_1934 * _1963) * _2303;
                            _2314 = (_2305 + _1872);
                            _2315 = ((_2305 * _2004) + _1873);
                            _2316 = ((_2305 * _2005) + _1874);
                            _2317 = ((_2305 * _2006) + _1875);
                          }
                        }
                      } else {
                        _2314 = _1872;
                        _2315 = _1873;
                        _2316 = _1874;
                        _2317 = _1875;
                      }
                    } else {
                      _2314 = _1872;
                      _2315 = _1873;
                      _2316 = _1874;
                      _2317 = _1875;
                    }
                  } else {
                    _2314 = _1872;
                    _2315 = _1873;
                    _2316 = _1874;
                    _2317 = _1875;
                  }
                  _2318 = (int)(_1876) + (int)(1);
                  if ((uint)_2318 < (uint)16) {
                    _1872 = _2314;
                    _1873 = _2315;
                    _1874 = _2316;
                    _1875 = _2317;
                    _1876 = _2318;
                    continue;
                  } else {
                    _2321 = _2314;
                    _2322 = _2315;
                    _2323 = _2316;
                    _2324 = _2317;
                  }
                } else {
                  _2321 = _1872;
                  _2322 = _1873;
                  _2323 = _1874;
                  _2324 = _1875;
                }
                break;
                break;
              }
              if (_2321 > 1e-06f) {
                _2327 = max(_2321, 1e-06f);
                _2332 = (_2322 / _2327);
                _2333 = (_2323 / _2327);
                _2334 = (_2324 / _2327);
              } else {
                _2332 = 1.0f;
                _2333 = 1.0f;
                _2334 = 1.0f;
              }
              _2337 = saturate(_2321);  // [sem: _2321_sat]
              _2338 = _2332;
              _2339 = _2333;
              _2340 = _2334;
            } else {
              _2337 = 0.0f;  // [sem: _2321_sat]
              _2338 = 1.0f;
              _2339 = 1.0f;
              _2340 = 1.0f;
            }
            _2341 = _2337 + _1864;
            if (_2341 > 1e-06f) {
              _2350 = max(_2341, 1e-06f);
              _2355 = (((_2338 * _2337) + _1864) / _2350);
              _2356 = (((_2339 * _2337) + _1864) / _2350);
              _2357 = (((_2340 * _2337) + _1864) / _2350);
            } else {
              _2355 = 1.0f;
              _2356 = 1.0f;
              _2357 = 1.0f;
            }
            _2358 = saturate(_2341);  // [sem: _2341_sat]
            _2359 = _viewPos.y;
            _2360 = _867 - _2359;
            _2363 = sqrt(_1659 + (_2360 * _2360));
            _2367 = _heightFogScale;
            _2369 = max(1e-06f, (_2367 * 0.0025f));
            _2370 = _cloudScroll.x;
            _2371 = _cloudScroll.y;
            _2372 = _2369 * _2370;
            _2373 = _2369 * _2371;
            _2374 = _2369 * _866;
            _2375 = _2369 * _867;
            _2376 = _2369 * _868;
            _2378 = _heightScaleMin;
            _2379 = _heightScaleMax;
            _2402 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2374 * 6.393882f) - (_2372 * 1.871f)), (_2375 * 6.393882f), ((_2376 * 6.393882f) - (_2373 * 1.871f))), 0.0f);
            _2408 = _heightFogNoiseRange_reserved.x;
            _2410 = saturate(1.0f - _2408);  // [sem: expr_sat]
            _2416 = _heightFogDensityVolumeInfo.x;
            _2418 = select(((uint)_2416 < (uint)17), _2416, 0);
            if (!or((_905 == 0), (_2418 == 0))) {
              _2424 = 0.0f;
              _2425 = 0.0f;
              _2426 = 0.0f;
              _2427 = 0.0f;
              _2428 = 0.0f;
              _2429 = 0.0f;
              _2430 = 0.0f;
              _2431 = 0.0f;
              _2432 = 0;
              while(true) {
                if ((uint)_2432 < (uint)_2418) {
                  if (!((((int)((uint)(1) << _2432)) & _905) == 0)) {
                    _2441 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[0].x;
                    _2442 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[1].x;
                    _2443 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[2].x;
                    _2445 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[0].y;
                    _2446 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[1].y;
                    _2447 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[2].y;
                    _2449 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[0].z;
                    _2450 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[1].z;
                    _2451 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[2].z;
                    _2453 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[0].w;
                    _2454 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[1].w;
                    _2455 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2432]._relativeWorldToLocal)[2].w;
                    _2457 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._fogParameter.x;
                    _2458 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._fogParameter.y;
                    _2459 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._fogParameter.z;
                    _2460 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._fogParameter.w;
                    _2462 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._maskParameter.y;
                    _2464 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._shapeParameter.x;
                    _2465 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._shapeParameter.z;
                    _2467 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._scatteringTint.x;
                    _2468 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._scatteringTint.y;
                    _2469 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._scatteringTint.z;
                    _2473 = mad(_2449, _868, mad(_2445, _867, (_2441 * _866))) + _2453;
                    _2477 = mad(_2450, _868, mad(_2446, _867, (_2442 * _866))) + _2454;
                    _2481 = mad(_2451, _868, mad(_2447, _867, (_2443 * _866))) + _2455;
                    _2483 = saturate(_2464) * 0.5f;
                    _2487 = 0.5f - _2483;
                    _2488 = abs(_2473) - _2487;
                    _2489 = abs(_2477) - _2487;
                    _2490 = abs(_2481) - _2487;
                    _2491 = max(_2488, 0.0f);
                    _2492 = max(_2489, 0.0f);
                    _2493 = max(_2490, 0.0f);
                    _2504 = min(max(_2488, max(_2489, _2490)), 0.0f) + (sqrt(((_2492 * _2492) + (_2491 * _2491)) + (_2493 * _2493)) - _2483);
                    if (!(_2504 >= 0.0f)) {
                      _2507 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._shapeParameter.y;
                      _2508 = __3__37__0__0__g_heightFogDensityVolumes[_2432]._maskParameter.x;
                      _2511 = max((saturate(_2508) * 0.5f), 0.0001f);
                      _2513 = saturate(_2507) * 0.25f;
                      bool __branch_chain_2506;
                      if (!(_2513 > 0.0f)) {
                        _2533 = _2504;
                        __branch_chain_2506 = true;
                      } else {
                        if (!(_2504 > ((-0.0f - _2511) - _2513))) {
                          _2533 = _2504;
                          __branch_chain_2506 = true;
                        } else {
                          _2520 = max(_2465, 0.0001f);
                          _2530 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2520 * _2473), (_2520 * _2477), (_2520 * _2481)), 0.0f)).x)) * _2513) + _2504;
                          if (!(_2530 >= 0.0f)) {
                            _2533 = _2530;
                            __branch_chain_2506 = true;
                          } else {
                            _2543 = 0.0f;
                            __branch_chain_2506 = false;
                          }
                        }
                      }
                      if (__branch_chain_2506) {
                        _2536 = saturate((_2533 + _2511) / _2511);  // [sem: expr_sat]
                        _2543 = (1.0f - ((_2536 * _2536) * (3.0f - (_2536 * 2.0f))));
                      }
                    } else {
                      _2543 = 0.0f;
                    }
                    _2544 = _2543 * _2462;
                    if (!(_2544 <= 0.0f)) {
                      _2563 = (_2544 + _2424);
                      _2564 = ((_2544 * _2457) + _2425);
                      _2565 = ((_2544 * _2458) + _2426);
                      _2566 = ((_2544 * _2459) + _2427);
                      _2567 = ((_2544 * _2460) + _2428);
                      _2568 = ((_2544 * _2467) + _2429);
                      _2569 = ((_2544 * _2468) + _2430);
                      _2570 = ((_2544 * _2469) + _2431);
                    } else {
                      _2563 = _2424;
                      _2564 = _2425;
                      _2565 = _2426;
                      _2566 = _2427;
                      _2567 = _2428;
                      _2568 = _2429;
                      _2569 = _2430;
                      _2570 = _2431;
                    }
                  } else {
                    _2563 = _2424;
                    _2564 = _2425;
                    _2565 = _2426;
                    _2566 = _2427;
                    _2567 = _2428;
                    _2568 = _2429;
                    _2569 = _2430;
                    _2570 = _2431;
                  }
                  _2571 = (int)(_2432) + (int)(1);
                  if ((uint)_2571 < (uint)16) {
                    _2424 = _2563;
                    _2425 = _2564;
                    _2426 = _2565;
                    _2427 = _2566;
                    _2428 = _2567;
                    _2429 = _2568;
                    _2430 = _2569;
                    _2431 = _2570;
                    _2432 = _2571;
                    continue;
                  } else {
                    _2574 = _2563;
                    _2575 = _2564;
                    _2576 = _2565;
                    _2577 = _2566;
                    _2578 = _2567;
                    _2579 = _2568;
                    _2580 = _2569;
                    _2581 = _2570;
                  }
                } else {
                  _2574 = _2424;
                  _2575 = _2425;
                  _2576 = _2426;
                  _2577 = _2427;
                  _2578 = _2428;
                  _2579 = _2429;
                  _2580 = _2430;
                  _2581 = _2431;
                }
                break;
                break;
              }
              if (_2574 > 1e-06f) {
                _2584 = 1.0f / _2574;
                _2594 = (_2584 * _2579);
                _2595 = (_2584 * _2580);
                _2596 = (_2584 * _2581);
                _2597 = (_2584 * _2578);
                _2598 = (_2584 * _2575);
                _2599 = (_2584 * _2576);
                _2600 = (_2584 * _2577);
                _2601 = saturate(_2574);  // [sem: _2574_sat]
              } else {
                _2594 = 1.0f;
                _2595 = 1.0f;
                _2596 = 1.0f;
                _2597 = 1.0f;
                _2598 = 0.0f;
                _2599 = 0.0f;
                _2600 = 0.0f;
                _2601 = 0.0f;  // [sem: _2574_sat]
              }
            } else {
              _2594 = 1.0f;
              _2595 = 1.0f;
              _2596 = 1.0f;
              _2597 = 1.0f;
              _2598 = 0.0f;
              _2599 = 0.0f;
              _2600 = 0.0f;
              _2601 = 0.0f;  // [sem: _2574_sat]
            }
            _2602 = saturate(_2337);  // [sem: _2321_sat_sat]
            _2604 = (1.0f - _2602) * _2601;
            _2611 = (_2602 * (_2355 - _2594)) + _2594;
            _2612 = (_2602 * (_2356 - _2595)) + _2595;
            _2613 = (_2602 * (_2357 - _2596)) + _2596;
            _2614 = _heightFogFalloff;
            _2621 = _heightFogBaseline;
            _2627 = _heightFogDensity;
            _2628 = exp2((_2614 * -0.14426951f) * max(0.001f, (_1643 - _2621))) * _2627;
            _2634 = exp2((_2600 * -0.14426951f) * max(0.001f, (_1643 - _2599))) * _2598;
            _2642 = (((_2604 * (_2597 + -1.0f)) + 1.0f) * _890.y) * exp2((((_2604 * (_2600 - _2614)) + _2614) * -0.14426951f) * max(0.001f, ((_1643 - _2378) - ((_2379 - _2378) * _890.z))));
            _2643 = _2634 * _2604;
            _2646 = _2642 + (_2628 * (1.0f - _2604));
            _2647 = _2646 + _2643;
            _2648 = (_2647 > 1e-06f);
            if (_2648) {
              _2670 = ((_2646 + (_2643 * _2611)) / _2647);
              _2671 = ((_2646 + (_2643 * _2612)) / _2647);
              _2672 = ((_2646 + (_2643 * _2613)) / _2647);
            } else {
              _2670 = (((_2611 + -1.0f) * _2604) + 1.0f);
              _2671 = (((_2612 + -1.0f) * _2604) + 1.0f);
              _2672 = (((_2613 + -1.0f) * _2604) + 1.0f);
            }
            _2674 = select(_2648, (_2643 / _2647), _2604);
            _2681 = ((saturate(_2363 * 0.0078125f) * 2.0f) * ((((1.0f - _2410) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2374 * 0.5127f) - _2372), (_2375 * 0.5127f), ((_2376 * 0.5127f) - _2373)), 0.0f)).x))) * (((0.5f - _2402.x) * saturate((_2363 + -300.0f) * 0.0025f)) + _2402.x)) + _2410)) * ((lerp(_2628, _2634, _2604)) + _2642);
            _2682 = _867 - _922;
            _2684 = (_1664 + _2682) / _935;
            _2687 = or((_1641 > 0.0f), (_1641 > _1637));
            _2688 = select(_2687, _1640, _1636);
            _2689 = select(_2687, _1641, _1637);
            _2690 = select(_2687, _1642, _1638);
            _2691 = (_2689 > 0.0f);
            _2700 = ((0.5f - (((float)((int)((int)((int)(uint)(_2691)) - (int)((int)(uint)((int)(_2689 < 0.0f)))))) * 0.5f)) * _935) + _1665;
            if (_867 < _1665) {
              _2703 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2688, _2689, _2690));
              _2709 = select((abs(_2703) < 1e-08f), 1e+08f, ((_2700 - dot(float3(0.0f, 1.0f, 0.0f), float3(_866, _867, _868))) / _2703));
              _2715 = ((_2709 * _2688) + _866);
              _2716 = _2700;
              _2717 = ((_2709 * _2690) + _868);
            } else {
              _2715 = _866;
              _2716 = _867;
              _2717 = _868;
            }
            _2730 = _cloudScatteringCoefficient;
            _2731 = _2730 / _861;
            _2736 = abs(_2689);
            _2738 = saturate(_2736 * 4.0f);  // [sem: expr_sat]
            _2740 = (_2738 * _2738) * exp2(((_861 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2715 - _913) * 5e-05f) + 0.5f), ((_2716 - _922) / _935), (((_2717 - _914) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2731);
            _2746 = ((1.0f - _2740) * saturate((_2682 - _935) * 0.1f)) + _2740;
            _2749 = -0.0f - _2731;
            _2750 = (log2(_2746) * 0.6931472f) / _2749;
            _2754 = (log2(max(_2746, 0.5f)) * 0.6931472f) / _2749;
            bool __branch_chain_2714;
            if (and((_2684 >= 0.0f), (_2684 <= 1.0f))) {
              _2761 = 16;
              __branch_chain_2714 = true;
            } else {
              if (_2337 > 0.001f) {
                _2761 = 8;
                __branch_chain_2714 = true;
              } else {
                _5202 = _2750;
                _5203 = _2754;
                __branch_chain_2714 = false;
              }
            }
            if (__branch_chain_2714) {
              if (_2358 > 0.001f) {
                _2765 = _cloudDensityVolumeInfo.y;
                if (or((!(_2337 > 0.001f)), ((_2761 & _2765) == 0))) {
                  _2859 = (_867 - _1665) / _935;
                  if (and(and((_2859 >= 0.0f), (_2859 <= 1.0f)), (_2736 > 0.001f))) {
                    _2874 = min(300.0f, (((_1665 - _867) + select(_2691, _935, 0.0f)) / _2689));
                  } else {
                    _2874 = 300.0f;
                  }
                  if (!((uint)((int)((uint)((uint)(_1057)) + (uint)(-1))) > (uint)15)) {
                    if ((_2765 & 1) == 0) {
                      _3079 = 0.0f;
                      _3080 = 3.4028235e+38f;
                      _3081 = ((int)((uint)((uint)(1) << (_1057 & 31)) + (uint)(-1)));
                    } else {
                      _2886 = 0;
                      _2887 = 3.4028235e+38f;
                      _2888 = 0.0f;
                      _2889 = 0;
                      while(true) {
                        if ((uint)_2886 < (uint)_1057) {
                          _2894 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[0].x;
                          _2895 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[1].x;
                          _2896 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[2].x;
                          _2898 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[0].y;
                          _2899 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[1].y;
                          _2900 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[2].y;
                          _2902 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[0].z;
                          _2903 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[1].z;
                          _2904 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[2].z;
                          _2906 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[0].w;
                          _2907 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[1].w;
                          _2908 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2886]._relativeWorldToLocal)[2].w;
                          _2912 = mad(_2902, _868, mad(_2898, _867, (_2894 * _866))) + _2906;
                          _2916 = mad(_2903, _868, mad(_2899, _867, (_2895 * _866))) + _2907;
                          _2920 = mad(_2904, _868, mad(_2900, _867, (_2896 * _866))) + _2908;
                          _2923 = mad(_2902, _2690, mad(_2898, _2689, (_2894 * _2688)));
                          _2926 = mad(_2903, _2690, mad(_2899, _2689, (_2895 * _2688)));
                          _2929 = mad(_2904, _2690, mad(_2900, _2689, (_2896 * _2688)));
                          _2930 = abs(_2923);
                          bool __defer_2891_2935 = false;
                          if (!(_2930 < 1e-06f) || !(abs(_2912) > 0.5f)) {
                            __defer_2891_2935 = true;
                          } else {
                            _3069 = _2887;
                            _3070 = _2888;
                            _3071 = _2889;
                          }
                          if (__defer_2891_2935) {
                            _2936 = abs(_2926);
                            bool __defer_2935_2941 = false;
                            if (!(_2936 < 1e-06f) || !(abs(_2916) > 0.5f)) {
                              __defer_2935_2941 = true;
                            } else {
                              _3069 = _2887;
                              _3070 = _2888;
                              _3071 = _2889;
                            }
                            if (__defer_2935_2941) {
                              _2942 = abs(_2929);
                              bool __defer_2941_2947 = false;
                              if (!(_2942 < 1e-06f) || !(abs(_2920) > 0.5f)) {
                                __defer_2941_2947 = true;
                              } else {
                                _3069 = _2887;
                                _3070 = _2888;
                                _3071 = _2889;
                              }
                              if (__defer_2941_2947) {
                                _2957 = max(_2930, 1e-06f) * select((_2923 < 0.0f), -1.0f, 1.0f);
                                _2958 = max(_2936, 1e-06f) * select((_2926 < 0.0f), -1.0f, 1.0f);
                                _2959 = max(_2942, 1e-06f) * select((_2929 < 0.0f), -1.0f, 1.0f);
                                _2963 = (-0.5f - _2912) / _2957;
                                _2964 = (-0.5f - _2916) / _2958;
                                _2965 = (-0.5f - _2920) / _2959;
                                _2969 = (0.5f - _2912) / _2957;
                                _2970 = (0.5f - _2916) / _2958;
                                _2971 = (0.5f - _2920) / _2959;
                                _2982 = max(max(max(min(_2963, _2969), min(_2964, _2970)), min(_2965, _2971)), 0.0f);
                                _2983 = min(min(min(max(_2963, _2969), max(_2964, _2970)), max(_2965, _2971)), 3.4028235e+38f);
                                if (!(_2983 < _2982)) {
                                  _2987 = __3__37__0__0__g_cloudDensityVolumes[_2886]._shapeParameter.z;
                                  _2988 = __3__37__0__0__g_cloudDensityVolumes[_2886]._shapeParameter.w;
                                  _2990 = __3__37__0__0__g_cloudDensityVolumes[_2886]._macroNoiseParameter.y;
                                  _2992 = __3__37__0__0__g_cloudDensityVolumes[_2886]._modeParameter.x;
                                  _2995 = __3__37__0__0__g_cloudDensityVolumes[_2886]._tornadoParameter.x;
                                  _2996 = __3__37__0__0__g_cloudDensityVolumes[_2886]._tornadoParameter.y;
                                  _3001 = (max(_2990, 0.0f) * 0.5f) + (max(_2988, 0.0001f) - _2987);
                                  if (_2992 == 1) {
                                    _3006 = __3__37__0__0__g_cloudDensityVolumes[_2886]._animationParameter.x;
                                    _3007 = __3__37__0__0__g_cloudDensityVolumes[_2886]._spiralParameter.z;
                                    _3008 = __3__37__0__0__g_cloudDensityVolumes[_2886]._spiralParameter.y;
                                    _3010 = __3__37__0__0__g_cloudDensityVolumes[_2886]._vortexParameter.w;
                                    _3029 = (((_3001 + 1.001f) + max(_3006, 0.0f)) + (max(_3010, 0.0f) * 0.5f));
                                    _3030 = (1.0f / max(max(_3008, _3007), 0.0001f));
                                  } else {
                                    if (_2992 == 2) {
                                      _3029 = ((_3001 + 0.001f) + max(max(_2995, _2996), 0.0001f));
                                      _3030 = 0.0f;
                                    } else {
                                      _3029 = (_3001 + 1.001f);
                                      _3030 = 1.0f;
                                    }
                                  }
                                  _3031 = _3029 * 0.5f;
                                  if (!(_3031 <= 0.0f)) {
                                    _3034 = _3030 * _2916;
                                    _3035 = _3030 * _2926;
                                    _3036 = dot(float3(_2923, _3035, _2929), float3(_2923, _3035, _2929));
                                    _3039 = dot(float3(_2912, _3034, _2920), float3(_2912, _3034, _2920)) - (_3031 * _3031);
                                    bool __defer_3033_3059 = false;
                                    if (_3036 < 1e-12f) {
                                      _3060 = (_3039 < 0.0f);
                                      _3061 = _2982;
                                      _3062 = _2983;
                                      __defer_3033_3059 = true;
                                    } else {
                                      _3044 = dot(float3(_2912, _3034, _2920), float3(_2923, _3035, _2929));
                                      _3047 = (_3044 * _3044) - (_3039 * _3036);
                                      if (!(_3047 < 0.0f)) {
                                        _3050 = sqrt(_3047);
                                        _3054 = max(_2982, (((-0.0f - _3044) - _3050) / _3036));
                                        _3057 = min(_2983, ((_3050 - _3044) / _3036));
                                        _3060 = (_3057 >= _3054);
                                        _3061 = _3054;
                                        _3062 = _3057;
                                        __defer_3033_3059 = true;
                                      } else {
                                        _3069 = _2887;
                                        _3070 = _2888;
                                        _3071 = _2889;
                                      }
                                    }
                                    if (__defer_3033_3059) {
                                      if (_3060) {
                                        _3069 = min(_2887, _3061);
                                        _3070 = max(_2888, _3062);
                                        _3071 = ((int)(_2889) | (int)((int)((uint)(1) << _2886)));
                                      } else {
                                        _3069 = _2887;
                                        _3070 = _2888;
                                        _3071 = _2889;
                                      }
                                    }
                                  } else {
                                    _3069 = _2887;
                                    _3070 = _2888;
                                    _3071 = _2889;
                                  }
                                } else {
                                  _3069 = _2887;
                                  _3070 = _2888;
                                  _3071 = _2889;
                                }
                              }
                            }
                          }
                          _3072 = (int)(_2886) + (int)(1);
                          if ((uint)_3072 < (uint)16) {
                            _2886 = _3072;
                            _2887 = _3069;
                            _2888 = _3070;
                            _2889 = _3071;
                            continue;
                          } else {
                            _3075 = _3069;
                            _3076 = _3070;
                            _3077 = _3071;
                          }
                        } else {
                          _3075 = _2887;
                          _3076 = _2888;
                          _3077 = _2889;
                        }
                        _3079 = _3075;
                        _3080 = _3076;
                        _3081 = _3077;
                        break;
                      }
                    }
                  } else {
                    _3079 = 3.4028235e+38f;
                    _3080 = 0.0f;
                    _3081 = 0;
                  }
                  _3082 = _2874 * 0.2f;
                  _3086 = _2874 * 0.1f;
                  _3094 = 0.0f;
                  _3095 = _3082;
                  _3096 = (_3082 * _2688);
                  _3097 = (_3082 * _2689);
                  _3098 = (_3082 * _2690);
                  _3099 = _3086;
                  _3100 = ((_3086 * _2688) + _866);
                  _3101 = ((_3086 * _2689) + _867);
                  _3102 = ((_3086 * _2690) + _868);
                  _3103 = 0;
                  while(true) {
                    _3107 = select(and((_3099 >= _3079), (_3099 <= _3080)), _3081, 0);
                    _3108 = _3101 + _937;
                    _3112 = (_3102 * _3102) + (_3100 * _3100);
                    _3116 = _earthRadius;
                    _3117 = -0.0f - _3116;
                    _3118 = sqrt(_3112 + (_3108 * _3108)) - _3116;
                    _3120 = _viewPos.x;
                    _3121 = _viewPos.z;
                    _3122 = _3100 - _3120;
                    _3123 = _3102 - _3121;
                    _3127 = sqrt((_3122 * _3122) + (_3123 * _3123));
                    _3129 = _cloudAltitude;
                    _3133 = max(((_3127 * _3127) + -400000.0f), 0.0f) * 1e-06f;
                    _3137 = _cloudThickness;
                    _3138 = ((_3118 - _3129) + _3133) / _3137;
                    _3139 = (_3107 == 0);
                    bool __defer_3093_3835 = false;
                    bool __defer_3093_3152 = false;
                    if (!(_3139) || ((_3139) && (!(or((_3138 < 0.0f), (_3138 > 1.0f)))))) {
                      __defer_3093_3152 = true;
                    } else {
                      bool __branch_chain_3144;
                      if (!and((_3099 > _3080), (_3118 > (_3137 + _3129)))) {
                        _3836 = _3094;
                        __branch_chain_3144 = true;
                      } else {
                        if (!(dot(float3(_3100, _3108, _3102), float3(_2688, _2689, _2690)) >= 0.0f)) {
                          _3836 = _3094;
                          __branch_chain_3144 = true;
                        } else {
                          _3848 = _3094;
                          __branch_chain_3144 = false;
                        }
                      }
                      if (__branch_chain_3144) {
                        __defer_3093_3835 = true;
                      }
                    }
                    if (__defer_3093_3152) {
                      _3153 = _3129 - _3133;
                      _3155 = _cloudAlpha;
                      _3157 = _cloudDetailScale;
                      _3158 = _3157 * 0.004f;
                      _3159 = _cloudDetailRatio;
                      _3160 = _cloudBaseScale;
                      _3161 = _3160 * 0.0004f;
                      _3162 = _cloudBaseContrast;
                      _3163 = _3116 + _3101;
                      _3169 = ((_3117 - _3153) + sqrt(_3112 + (_3163 * _3163))) / _3137;
                      if (!or((_3169 < 0.0f), (_3169 > 1.0f))) {
                        _3176 = _cloudBaseDensity;
                        _3182 = _cloudSeed;
                        _3184 = _time.x;
                        _3185 = _cloudFlow;
                        _3186 = _cloudScrollMultiplier;
                        _3190 = (((_3186 * 0.001f) * _3185) * _3184) + _3182;
                        _3191 = _3101 - _3153;
                        _3192 = _3161 * _3100;
                        _3194 = _3161 * _3102;
                        _3195 = (_3161 * _3191) - _3190;
                        _3197 = _cloudScroll.x;
                        _3198 = _cloudScroll.y;
                        _3199 = _3160 * -0.0019999999f;
                        _3200 = _3197 * _3199;
                        _3201 = _3198 * _3199;
                        _3208 = _3197 * _3161;
                        _3209 = _3198 * _3161;
                        _3212 = (_3208 * -0.9863413f) - (_3209 * 0.3600427f);
                        _3215 = (_3208 * 0.3600427f) - (_3209 * 0.9863413f);
                        _3229 = 1.0f - sqrt(saturate((1.0f - _3169) * 1.4285715f));
                        _3231 = saturate(_3169 * 10.0f);  // [sem: expr_sat]
                        _3235 = max((_3229 * 0.5f), ((_3229 * _3229) * _3229));
                        _3236 = (_3162 * 10.0f) + 1.0f;
                        _3238 = (_890.x + -1.55f) + (saturate((_3176 * 0.5f) + 0.175f) * 3.0f);
                        _3248 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3192 * 0.7f) + 0.37f) + _3212), (_3195 + 0.29f), (((_3194 * 0.7f) + 0.71f) + _3215)), 0.0f)).x) + -0.5f) + (_3238 / _3236)) * ((_3162 * 12.857142f) + 1.2857143f)) - _3235) * _3231;
                        _3255 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3200 + _3192), _3195, (_3201 + _3194)), 0.0f)).x) + -0.5f) * _3236) + _3238) - _3235) * _3231;
                        if (!and((_3248 <= 0.0f), (_3255 <= 0.0f))) {
                          _3260 = _3158 * _3100;
                          _3262 = _3158 * _3102;
                          _3263 = _3158 / _3161;
                          _3268 = (_3158 * _3191) - (_3263 * _3190);
                          _3277 = saturate(max((_3127 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                          _3279 = 1.884f - (_3277 * 1.413f);
                          _3280 = _3279 * _3158;
                          _3281 = _3280 * _3100;
                          _3283 = _3280 * _3102;
                          _3287 = -1.2355001f - (_3277 * 0.7065f);
                          _3288 = _3208 * _3287;
                          _3289 = _3209 * _3287;
                          _3297 = (_3280 * _3191) - ((_3190 * 4.355f) * _3263);
                          _3305 = (saturate(_3169 * 4.0f) * 0.8f) + 0.2f;
                          _3306 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3288 + (_3279 * _3200)) * _3263) + _3281), _3297, (((_3289 + (_3279 * _3201)) * _3263) + _3283)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3263 * _3200) + _3260), _3268, ((_3263 * _3201) + _3262)), 0.0f)).x))) * _3305;
                          _3307 = _3212 * 1.4285715f;
                          _3308 = _3215 * 1.4285715f;
                          [branch]
                          if (_3248 > 0.0f) {
                            _3331 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3263 * _3307) + _3260), _3268, ((_3263 * _3308) + _3262)), 0.0f)).x)) * _3305) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3288 + (_3279 * _3307)) * _3263) + _3281), _3297, (((_3289 + (_3279 * _3308)) * _3263) + _3283)), 0.0f)).x));
                          } else {
                            _3331 = 0.0f;
                          }
                          _3334 = ((_3277 * 0.4f) + 0.1f) * _3159;
                          _3335 = _3331 * _3334;
                          _3340 = _3306 * _3334;
                          _3345 = _3331 * _3159;
                          _3350 = _3306 * _3159;
                          _3366 = ((1.0f - ((1.0f - saturate((_3255 - _3340) / (1.0f - _3340))) * (1.0f - saturate((_3248 - _3335) / (1.0f - _3335))))) * _3155);
                          _3367 = ((1.0f - ((1.0f - saturate((_3255 - _3350) / (1.0f - _3350))) * (1.0f - saturate((_3248 - _3345) / (1.0f - _3345))))) * _3155);
                        } else {
                          _3366 = 0.0f;
                          _3367 = 0.0f;
                        }
                      } else {
                        _3366 = 0.0f;
                        _3367 = 0.0f;
                      }
                      _3369 = _cloudDensityVolumeInfo.x;
                      _3371 = select(((uint)_3369 < (uint)17), _3369, 0);
                      if (!or(_3139, (_3371 == 0))) {
                        _3375 = _cloudDensityVolumeInfo.y;
                        _3377 = ((_3375 & 32) != 0);
                        _3379 = 0.0f;
                        _3380 = 0;
                        while(true) {
                          if ((uint)_3380 < (uint)_3371) {
                            if (!((((int)((uint)(1) << _3380)) & _3107) == 0)) {
                              _3389 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[0].x;
                              _3390 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[1].x;
                              _3391 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[2].x;
                              _3393 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[0].y;
                              _3394 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[1].y;
                              _3395 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[2].y;
                              _3397 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[0].z;
                              _3398 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[1].z;
                              _3399 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[2].z;
                              _3401 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[0].w;
                              _3402 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[1].w;
                              _3403 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3380]._relativeWorldToLocal)[2].w;
                              _3407 = mad(_3397, _3102, mad(_3393, _3101, (_3389 * _3100))) + _3401;
                              _3411 = mad(_3398, _3102, mad(_3394, _3101, (_3390 * _3100))) + _3402;
                              _3415 = mad(_3399, _3102, mad(_3395, _3101, (_3391 * _3100))) + _3403;
                              _3417 = abs(_3411);
                              _3423 = max((abs(_3407) + -0.5f), max((_3417 + -0.5f), (abs(_3415) + -0.5f)));
                              if (!(_3423 >= 0.0f)) {
                                _3427 = __3__37__0__0__g_cloudDensityVolumes[_3380]._shapeParameter.y;
                                _3430 = max((saturate(_3427) * 0.5f), 0.0001f);
                                _3433 = saturate((_3430 + _3423) / _3430);  // [sem: expr_sat]
                                _3438 = 1.0f - ((_3433 * _3433) * (3.0f - (_3433 * 2.0f)));
                                if (!(_3438 <= 0.0f)) {
                                  bool __defer_3440_3466 = false;
                                  if (!(_3377) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3407 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3411 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3415 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3380)) << 3))), 0))).x) > 0.5f)) {
                                    __defer_3440_3466 = true;
                                  } else {
                                    _3809 = _3379;
                                  }
                                  if (__defer_3440_3466) {
                                    _3467 = __3__37__0__0__g_cloudDensityVolumes[_3380]._shapeParameter.x;
                                    _3468 = __3__37__0__0__g_cloudDensityVolumes[_3380]._shapeParameter.z;
                                    _3469 = __3__37__0__0__g_cloudDensityVolumes[_3380]._shapeParameter.w;
                                    _3471 = __3__37__0__0__g_cloudDensityVolumes[_3380]._macroNoiseParameter.x;
                                    _3472 = __3__37__0__0__g_cloudDensityVolumes[_3380]._macroNoiseParameter.y;
                                    _3473 = __3__37__0__0__g_cloudDensityVolumes[_3380]._macroNoiseParameter.z;
                                    _3474 = __3__37__0__0__g_cloudDensityVolumes[_3380]._macroNoiseParameter.w;
                                    _3476 = __3__37__0__0__g_cloudDensityVolumes[_3380]._detailNoiseParameter.x;
                                    _3477 = __3__37__0__0__g_cloudDensityVolumes[_3380]._detailNoiseParameter.y;
                                    _3478 = __3__37__0__0__g_cloudDensityVolumes[_3380]._detailNoiseParameter.z;
                                    _3479 = __3__37__0__0__g_cloudDensityVolumes[_3380]._detailNoiseParameter.w;
                                    _3481 = __3__37__0__0__g_cloudDensityVolumes[_3380]._modeParameter.x;
                                    _3482 = __3__37__0__0__g_cloudDensityVolumes[_3380]._modeParameter.y;
                                    _3484 = __3__37__0__0__g_cloudDensityVolumes[_3380]._vortexParameter.x;
                                    _3485 = __3__37__0__0__g_cloudDensityVolumes[_3380]._vortexParameter.y;
                                    _3486 = __3__37__0__0__g_cloudDensityVolumes[_3380]._vortexParameter.z;
                                    _3487 = __3__37__0__0__g_cloudDensityVolumes[_3380]._vortexParameter.w;
                                    _3489 = __3__37__0__0__g_cloudDensityVolumes[_3380]._spiralParameter.x;
                                    _3490 = __3__37__0__0__g_cloudDensityVolumes[_3380]._spiralParameter.y;
                                    _3491 = __3__37__0__0__g_cloudDensityVolumes[_3380]._spiralParameter.z;
                                    _3492 = __3__37__0__0__g_cloudDensityVolumes[_3380]._spiralParameter.w;
                                    _3494 = __3__37__0__0__g_cloudDensityVolumes[_3380]._animationParameter.x;
                                    _3495 = __3__37__0__0__g_cloudDensityVolumes[_3380]._animationParameter.y;
                                    _3496 = __3__37__0__0__g_cloudDensityVolumes[_3380]._animationParameter.z;
                                    _3497 = __3__37__0__0__g_cloudDensityVolumes[_3380]._animationParameter.w;
                                    _3499 = __3__37__0__0__g_cloudDensityVolumes[_3380]._flowParameter.x;
                                    _3500 = __3__37__0__0__g_cloudDensityVolumes[_3380]._flowParameter.y;
                                    _3501 = __3__37__0__0__g_cloudDensityVolumes[_3380]._flowParameter.z;
                                    _3503 = __3__37__0__0__g_cloudDensityVolumes[_3380]._tornadoParameter.x;
                                    _3504 = __3__37__0__0__g_cloudDensityVolumes[_3380]._tornadoParameter.y;
                                    _3505 = __3__37__0__0__g_cloudDensityVolumes[_3380]._tornadoParameter.z;
                                    _3506 = __3__37__0__0__g_cloudDensityVolumes[_3380]._tornadoParameter.w;
                                    bool __defer_3466_3543 = false;
                                    if (_3377) {
                                      __defer_3466_3543 = true;
                                    } else {
                                      _3512 = (max(_3472, 0.0f) * 0.5f) + (max(_3469, 0.0001f) - _3468);
                                      if (_3481 == 1) {
                                        _3534 = (((_3512 + 1.001f) + max(_3494, 0.0f)) + (max(_3487, 0.0f) * 0.5f));
                                        _3535 = (1.0f / max(max(_3490, _3491), 0.0001f));
                                      } else {
                                        if (_3481 == 2) {
                                          _3534 = ((_3512 + 0.001f) + max(max(_3503, _3504), 0.0001f));
                                          _3535 = 0.0f;
                                        } else {
                                          _3534 = (_3512 + 1.001f);
                                          _3535 = 1.0f;
                                        }
                                      }
                                      _3536 = _3534 * 0.5f;
                                      _3537 = _3535 * _3411;
                                      if (_3536 > 0.0f) {
                                        if (dot(float3(_3407, _3537, _3415), float3(_3407, _3537, _3415)) < (_3536 * _3536)) {
                                          __defer_3466_3543 = true;
                                        } else {
                                          _3809 = _3379;
                                        }
                                      } else {
                                        _3809 = _3379;
                                      }
                                    }
                                    if (__defer_3466_3543) {
                                      _3545 = _time.x;
                                      _3550 = sqrt((_3415 * _3415) + (_3407 * _3407)) * 2.0f;
                                      _3554 = saturate(1.0f - (_3550 / max(_3485, 0.0001f)));  // [sem: expr_sat]
                                      _3555 = _3545 * _3497;
                                      _3556 = (_3481 == 1);
                                      _3557 = (_3481 == 2);
                                      bool __defer_3543_3667 = false;
                                      bool __defer_3543_3656 = false;
                                      if (_3556) {
                                        _3634 = exp2(log2(_3554) * max(_3492, 0.0001f));
                                        _3636 = max(_3491, 0.0001f);
                                        _3640 = _3411 / (((max(_3490, 0.0001f) - _3636) * _3634) + _3636);
                                        _3647 = (((_3554 * _3554) * _3484) * ((_3550 * _3486) + _3411)) - (_3554 * _3555);
                                        _3648 = sin(_3647);
                                        _3649 = cos(_3647);
                                        _3652 = (_3649 * _3407) - (_3648 * _3415);
                                        _3655 = (_3649 * _3415) + (_3648 * _3407);
                                        if (_3557) {
                                          _3657 = 0.0f;
                                          _3658 = 1.0f;
                                          _3659 = _3634;
                                          _3660 = _3554;
                                          _3661 = _3652;
                                          _3662 = _3640;
                                          _3663 = _3655;
                                          __defer_3543_3656 = true;
                                        } else {
                                          _3668 = _3634;
                                          _3669 = _3652;
                                          _3670 = _3640;
                                          _3671 = _3655;
                                          __defer_3543_3667 = true;
                                        }
                                      } else {
                                        if (_3557) {
                                          _3561 = saturate(_3411 + 0.5f);  // [sem: expr_sat]
                                          _3567 = max(_3503, 0.0001f);
                                          _3570 = ((max(_3504, 0.0001f) - _3567) * exp2(log2(_3561) * max(_3505, 0.0001f))) + _3567;
                                          _3572 = atan(_3415 / _3407);
                                          _3575 = (_3407 < 0.0f);
                                          _3576 = (_3407 == 0.0f);
                                          _3577 = (_3415 >= 0.0f);
                                          _3578 = (_3415 < 0.0f);
                                          _3588 = max(((float)((uint)((uint)(_3482)))), 1.0f);
                                          _3589 = _3561 * _3486;
                                          _3600 = _3570 * _3479;
                                          _3602 = max((_3570 - _3600), 0.0f);
                                          _3603 = _3550 - _3602;
                                          _3604 = _3602 * (acos(min(max(cos(((((_3589 * -6.2831855f) - _3555) + select(and(_3576, _3577), 1.5707964f, select(and(_3576, _3578), -1.5707964f, select(and(_3575, _3578), (_3572 + -3.1415927f), select(and(_3575, _3577), (_3572 + 3.1415927f), _3572))))) * _3588) + _3489), -1.0f), 1.0f)) / _3588);
                                          _3609 = _3550 - _3570;
                                          _3618 = saturate(1.0f - (_3550 / _3570));  // [sem: expr_sat]
                                          _3621 = ((_3618 + _3589) * _3484) - _3555;
                                          _3622 = sin(_3621);
                                          _3623 = cos(_3621);
                                          _3657 = ((saturate(_3487) * (((-0.0f - _3609) - _3600) + sqrt((_3603 * _3603) + (_3604 * _3604)))) + _3609);
                                          _3658 = _3570;
                                          _3659 = 0.0f;
                                          _3660 = _3618;
                                          _3661 = ((_3623 * _3407) - (_3622 * _3415));
                                          _3662 = _3411;
                                          _3663 = ((_3623 * _3415) + (_3622 * _3407));
                                          __defer_3543_3656 = true;
                                        } else {
                                          _3668 = 0.0f;
                                          _3669 = _3407;
                                          _3670 = _3411;
                                          _3671 = _3415;
                                          __defer_3543_3667 = true;
                                        }
                                      }
                                      if (__defer_3543_3656) {
                                        _3683 = _3658;
                                        _3684 = _3659;
                                        _3685 = _3660;
                                        _3686 = _3661;
                                        _3687 = _3662;
                                        _3688 = _3663;
                                        _3689 = max(_3657, ((_3417 * 2.0f) + -1.0f));
                                      }
                                      if (__defer_3543_3667) {
                                        _3672 = _3669 * 2.0f;
                                        _3673 = _3670 * 2.0f;
                                        _3674 = _3671 * 2.0f;
                                        _3683 = 1.0f;
                                        _3684 = _3668;
                                        _3685 = _3554;
                                        _3686 = _3669;
                                        _3687 = _3670;
                                        _3688 = _3671;
                                        _3689 = (sqrt(((_3673 * _3673) + (_3672 * _3672)) + (_3674 * _3674)) + -1.0f);
                                      }
                                      if (_3472 > 0.0f) {
                                        _3692 = _3545 * _3495;
                                        _3696 = max(_3471, 0.0001f);
                                        _3714 = (_3689 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3692 * _3499) + _3473) + (_3696 * _3686)), (((_3692 * _3500) + _3474) + (_3696 * _3687)), (((_3692 * _3501) + _3478) + (_3696 * _3688))), 0.0f)).x) + -0.5f) * _3472));
                                      } else {
                                        _3714 = _3689;
                                      }
                                      if (and(_3556, (_3487 > 0.0f))) {
                                        _3719 = atan(_3415 / _3407);
                                        _3722 = (_3407 < 0.0f);
                                        _3723 = (_3407 == 0.0f);
                                        _3724 = (_3415 >= 0.0f);
                                        _3725 = (_3415 < 0.0f);
                                        _3747 = (_3714 - (((_3487 * 0.5f) * _3685) * cos(((((_3550 * _3486) - _3555) + select(and(_3723, _3724), 1.5707964f, select(and(_3723, _3725), -1.5707964f, select(and(_3722, _3725), (_3719 + -3.1415927f), select(and(_3722, _3724), (_3719 + 3.1415927f), _3719))))) * max(((float)((uint)((uint)(_3482)))), 1.0f)) + _3489)));
                                      } else {
                                        _3747 = _3714;
                                      }
                                      if (and(_3557, (_3506 > 0.0f))) {
                                        _3755 = max(_3747, ((_3683 * _3506) - _3550));
                                      } else {
                                        _3755 = _3747;
                                      }
                                      _3757 = max(_3469, 0.0001f);
                                      _3763 = saturate((((_3468 - (_3684 * _3494)) + _3755) + _3757) / (_3757 * 2.0f));  // [sem: expr_sat]
                                      _3768 = 1.0f - ((_3763 * _3763) * (3.0f - (_3763 * 2.0f)));
                                      if (!or((_3768 >= 1.0f), or(or(((_2765 & 2) != 0), (_3477 <= 0.0f)), (_3768 <= 0.0f)))) {
                                        _3776 = _3545 * _3496;
                                        _3780 = max(_3476, 0.0001f);
                                        _3804 = saturate(_3768 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3776 * _3499) + _3473) + (_3780 * _3686)), (((_3776 * _3500) + _3474) + (_3780 * _3687)), (((_3776 * _3501) + _3478) + (_3780 * _3688))), 0.0f)).x) * _3477) * saturate(1.0f - abs((_3768 * 2.0f) + -1.0f))));
                                      } else {
                                        _3804 = _3768;  // [sem: expr_sat]
                                      }
                                      _3809 = (((_3438 * _3467) * _3804) + _3379);
                                    }
                                  }
                                } else {
                                  _3809 = _3379;
                                }
                              } else {
                                _3809 = _3379;
                              }
                            } else {
                              _3809 = _3379;
                            }
                            _3810 = (int)(_3380) + (int)(1);
                            if ((uint)_3810 < (uint)16) {
                              _3379 = _3809;
                              _3380 = _3810;
                              continue;
                            } else {
                              _3813 = _3809;
                            }
                          } else {
                            _3813 = _3379;
                          }
                          break;
                          break;
                        }
                        _3816 = saturate(_3813);  // [sem: _3813_sat]
                      } else {
                        _3816 = 0.0f;  // [sem: _3813_sat]
                      }
                      _3818 = saturate(_3816 + _3366);  // [sem: expr_sat]
                      _3822 = _distanceScale;
                      _3823 = _cloudScatteringCoefficient;
                      _3836 = ((((exp2((((_3094 * -0.0072134747f) * _3095) * _3822) * (_3823 / _3822)) * (saturate(_3816 + _3367) - _3818)) + _3818) * _3095) + _3094);
                      __defer_3093_3835 = true;
                    }
                    if (__defer_3093_3835) {
                      _3837 = _3099 + _3095;
                      _3838 = _3100 + _3096;
                      _3839 = _3101 + _3097;
                      _3840 = _3102 + _3098;
                      _3841 = _3095 * 1.3f;
                      _3842 = _3096 * 1.3f;
                      _3843 = _3097 * 1.3f;
                      _3844 = _3098 * 1.3f;
                      _3845 = (int)(_3103) + (int)(1);
                      if ((uint)_3845 < (uint)6) {
                        _3094 = _3836;
                        _3095 = _3841;
                        _3096 = _3842;
                        _3097 = _3843;
                        _3098 = _3844;
                        _3099 = _3837;
                        _3100 = _3838;
                        _3101 = _3839;
                        _3102 = _3840;
                        _3103 = _3845;
                        continue;
                      } else {
                        _3848 = _3836;
                      }
                    }
                    break;
                    break;
                  }
                  _3850 = _distanceScale;
                  _3854 = _cloudDensityVolumeInfo.y;
                  _3858 = _climateTextureOnePixelMeter.x;
                  _3859 = _climateTextureOnePixelMeter.y;
                  _3867 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_866 / _3858) + _874) / _883), (1.0f - (((_868 / _3859) + _875) / _884))), 0.0f);
                  _3871 = select(((_3854 & 4) != 0), 1, (((uint)((uint)(_3854)) >> 1) & 1));
                  _3872 = _866 + 50.0f;
                  _3873 = _867 + 200.0f;
                  _3874 = _3872 - _3120;
                  _3875 = _868 - _3121;
                  _3879 = sqrt((_3874 * _3874) + (_3875 * _3875));
                  _3884 = _3129 - (max(((_3879 * _3879) + -400000.0f), 0.0f) * 1e-06f);
                  _3886 = _cloudAlpha;
                  _3888 = _cloudDetailScale;
                  _3889 = _3888 * 0.004f;
                  _3890 = _cloudDetailRatio;
                  _3891 = _cloudBaseScale;
                  _3892 = _3891 * 0.0004f;
                  _3893 = _cloudBaseContrast;
                  _3894 = _3893 * 10.0f;
                  _3895 = _3116 + _3873;
                  _3897 = _3895 * _3895;
                  _3903 = ((_3117 - _3884) + sqrt(((_3872 * _3872) + _1518) + _3897)) / _3137;
                  if (!or((_3903 < 0.0f), (_3903 > 1.0f))) {
                    _3909 = _cloudBaseDensity;
                    _3915 = _cloudSeed;
                    _3917 = _time.x;
                    _3918 = _cloudFlow;
                    _3919 = _cloudScrollMultiplier;
                    _3923 = (((_3919 * 0.001f) * _3918) * _3917) + _3915;
                    _3924 = _3873 - _3884;
                    _3925 = _3892 * _3872;
                    _3927 = _3892 * _868;
                    _3928 = (_3892 * _3924) - _3923;
                    _3929 = _cloudScroll.x;
                    _3930 = _cloudScroll.y;
                    _3931 = _3891 * -0.0019999999f;
                    _3932 = _3931 * _3929;
                    _3933 = _3931 * _3930;
                    _3940 = _3892 * _3929;
                    _3941 = _3892 * _3930;
                    _3944 = (_3940 * -0.9863413f) - (_3941 * 0.3600427f);
                    _3947 = (_3940 * 0.3600427f) - (_3941 * 0.9863413f);
                    _3961 = 1.0f - sqrt(saturate((1.0f - _3903) * 1.4285715f));
                    _3963 = saturate(_3903 * 10.0f);  // [sem: expr_sat]
                    _3967 = max((_3961 * 0.5f), ((_3961 * _3961) * _3961));
                    _3968 = _3894 + 1.0f;
                    _3970 = (_3867.x + -1.55f) + (saturate((_3909 * 0.5f) + 0.175f) * 3.0f);
                    _3980 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3925 * 0.7f) + 0.37f) + _3944), (_3928 + 0.29f), (((_3927 * 0.7f) + 0.71f) + _3947)), 0.0f)).x) + -0.5f) + (_3970 / _3968)) * ((_3893 * 12.857142f) + 1.2857143f)) - _3967) * _3963;
                    _3987 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3932 + _3925), _3928, (_3933 + _3927)), 0.0f)).x) + -0.5f) * _3968) + _3970) - _3967) * _3963;
                    if (!and((_3980 <= 0.0f), (_3987 <= 0.0f))) {
                      _3992 = _3889 * _3872;
                      _3994 = _3889 * _868;
                      _3995 = _3889 / _3892;
                      _4000 = (_3889 * _3924) - (_3995 * _3923);
                      _4009 = saturate(max((_3879 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _4011 = 1.884f - (_4009 * 1.413f);
                      _4012 = _4011 * _3889;
                      _4013 = _4012 * _3872;
                      _4015 = _4012 * _868;
                      _4019 = -1.2355001f - (_4009 * 0.7065f);
                      _4020 = _3940 * _4019;
                      _4021 = _3941 * _4019;
                      _4029 = (_4012 * _3924) - ((_3923 * 4.355f) * _3995);
                      _4036 = (saturate(_3903 * 4.0f) * 0.8f) + 0.2f;
                      _4037 = _3944 * 1.4285715f;
                      _4038 = _3947 * 1.4285715f;
                      [branch]
                      if (_3980 > 0.0f) {
                        _4061 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3995 * _4037) + _3992), _4000, ((_3995 * _4038) + _3994)), 0.0f)).x)) * _4036) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4020 + (_4011 * _4037)) * _3995) + _4013), _4029, (((_4021 + (_4011 * _4038)) * _3995) + _4015)), 0.0f)).x));
                      } else {
                        _4061 = 0.0f;
                      }
                      _4064 = ((_4009 * 0.4f) + 0.1f) * _3890;
                      _4065 = _4061 * _4064;
                      _4072 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4020 + (_4011 * _3932)) * _3995) + _4013), _4029, (((_4021 + (_4011 * _3933)) * _3995) + _4015)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3995 * _3932) + _3992), _4000, ((_3995 * _3933) + _3994)), 0.0f)).x))) * _4064) * _4036;
                      _4083 = ((1.0f - ((1.0f - saturate((_3987 - _4072) / (1.0f - _4072))) * (1.0f - saturate((_3980 - _4065) / (1.0f - _4065))))) * _3886);
                    } else {
                      _4083 = 0.0f;
                    }
                  } else {
                    _4083 = 0.0f;
                  }
                  _4084 = _cloudFadeRange;
                  _4085 = (_4084 > 1e-05f);
                  if (_4085) {
                    _4087 = _cloudNear;
                    _4095 = saturate(((_3879 * (1.0f - _4087)) / max(1e-05f, _4084)) + _4087);  // [sem: expr_sat]
                  } else {
                    _4095 = 1.0f;  // [sem: expr_sat]
                  }
                  _4097 = _cloudDensityVolumeInfo.x;
                  _4099 = ((uint)((int)((uint)((uint)(_4097)) + (uint)(-1))) > (uint)15);
                  if (!_4099) {
                    _4102 = ((_3854 & 32) != 0);
                    _4104 = 0.0f;
                    _4105 = 0;
                    while(true) {
                      if ((uint)_4105 < (uint)_4097) {
                        if (!((uint)(_4105 & 16) > (uint)15)) {
                          _4113 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[0].x;
                          _4114 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[1].x;
                          _4115 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[2].x;
                          _4117 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[0].y;
                          _4118 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[1].y;
                          _4119 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[2].y;
                          _4121 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[0].z;
                          _4122 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[1].z;
                          _4123 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[2].z;
                          _4125 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[0].w;
                          _4126 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[1].w;
                          _4127 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4105]._relativeWorldToLocal)[2].w;
                          _4131 = mad(_4121, _868, mad(_4117, _3873, (_4113 * _3872))) + _4125;
                          _4135 = mad(_4122, _868, mad(_4118, _3873, (_4114 * _3872))) + _4126;
                          _4139 = mad(_4123, _868, mad(_4119, _3873, (_4115 * _3872))) + _4127;
                          _4141 = abs(_4135);
                          _4147 = max((abs(_4131) + -0.5f), max((_4141 + -0.5f), (abs(_4139) + -0.5f)));
                          if (!(_4147 >= 0.0f)) {
                            _4151 = __3__37__0__0__g_cloudDensityVolumes[_4105]._shapeParameter.y;
                            _4154 = max((saturate(_4151) * 0.5f), 0.0001f);
                            _4157 = saturate((_4154 + _4147) / _4154);  // [sem: expr_sat]
                            _4162 = 1.0f - ((_4157 * _4157) * (3.0f - (_4157 * 2.0f)));
                            if (!(_4162 <= 0.0f)) {
                              bool __defer_4164_4190 = false;
                              if (!(_4102) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4131 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4135 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4139 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4105)) << 3))), 0))).x) > 0.5f)) {
                                __defer_4164_4190 = true;
                              } else {
                                _4534 = _4104;
                              }
                              if (__defer_4164_4190) {
                                _4191 = __3__37__0__0__g_cloudDensityVolumes[_4105]._shapeParameter.x;
                                _4192 = __3__37__0__0__g_cloudDensityVolumes[_4105]._shapeParameter.z;
                                _4193 = __3__37__0__0__g_cloudDensityVolumes[_4105]._shapeParameter.w;
                                _4195 = __3__37__0__0__g_cloudDensityVolumes[_4105]._macroNoiseParameter.x;
                                _4196 = __3__37__0__0__g_cloudDensityVolumes[_4105]._macroNoiseParameter.y;
                                _4197 = __3__37__0__0__g_cloudDensityVolumes[_4105]._macroNoiseParameter.z;
                                _4198 = __3__37__0__0__g_cloudDensityVolumes[_4105]._macroNoiseParameter.w;
                                _4200 = __3__37__0__0__g_cloudDensityVolumes[_4105]._detailNoiseParameter.x;
                                _4201 = __3__37__0__0__g_cloudDensityVolumes[_4105]._detailNoiseParameter.y;
                                _4202 = __3__37__0__0__g_cloudDensityVolumes[_4105]._detailNoiseParameter.z;
                                _4203 = __3__37__0__0__g_cloudDensityVolumes[_4105]._detailNoiseParameter.w;
                                _4205 = __3__37__0__0__g_cloudDensityVolumes[_4105]._modeParameter.x;
                                _4206 = __3__37__0__0__g_cloudDensityVolumes[_4105]._modeParameter.y;
                                _4208 = __3__37__0__0__g_cloudDensityVolumes[_4105]._vortexParameter.x;
                                _4209 = __3__37__0__0__g_cloudDensityVolumes[_4105]._vortexParameter.y;
                                _4210 = __3__37__0__0__g_cloudDensityVolumes[_4105]._vortexParameter.z;
                                _4211 = __3__37__0__0__g_cloudDensityVolumes[_4105]._vortexParameter.w;
                                _4213 = __3__37__0__0__g_cloudDensityVolumes[_4105]._spiralParameter.x;
                                _4214 = __3__37__0__0__g_cloudDensityVolumes[_4105]._spiralParameter.y;
                                _4215 = __3__37__0__0__g_cloudDensityVolumes[_4105]._spiralParameter.z;
                                _4216 = __3__37__0__0__g_cloudDensityVolumes[_4105]._spiralParameter.w;
                                _4218 = __3__37__0__0__g_cloudDensityVolumes[_4105]._animationParameter.x;
                                _4219 = __3__37__0__0__g_cloudDensityVolumes[_4105]._animationParameter.y;
                                _4220 = __3__37__0__0__g_cloudDensityVolumes[_4105]._animationParameter.z;
                                _4221 = __3__37__0__0__g_cloudDensityVolumes[_4105]._animationParameter.w;
                                _4223 = __3__37__0__0__g_cloudDensityVolumes[_4105]._flowParameter.x;
                                _4224 = __3__37__0__0__g_cloudDensityVolumes[_4105]._flowParameter.y;
                                _4225 = __3__37__0__0__g_cloudDensityVolumes[_4105]._flowParameter.z;
                                _4227 = __3__37__0__0__g_cloudDensityVolumes[_4105]._tornadoParameter.x;
                                _4228 = __3__37__0__0__g_cloudDensityVolumes[_4105]._tornadoParameter.y;
                                _4229 = __3__37__0__0__g_cloudDensityVolumes[_4105]._tornadoParameter.z;
                                _4230 = __3__37__0__0__g_cloudDensityVolumes[_4105]._tornadoParameter.w;
                                bool __defer_4190_4267 = false;
                                if (_4102) {
                                  __defer_4190_4267 = true;
                                } else {
                                  _4236 = (max(_4196, 0.0f) * 0.5f) + (max(_4193, 0.0001f) - _4192);
                                  if (_4205 == 1) {
                                    _4258 = (((_4236 + 1.001f) + max(_4218, 0.0f)) + (max(_4211, 0.0f) * 0.5f));
                                    _4259 = (1.0f / max(max(_4214, _4215), 0.0001f));
                                  } else {
                                    if (_4205 == 2) {
                                      _4258 = ((_4236 + 0.001f) + max(max(_4227, _4228), 0.0001f));
                                      _4259 = 0.0f;
                                    } else {
                                      _4258 = (_4236 + 1.001f);
                                      _4259 = 1.0f;
                                    }
                                  }
                                  _4260 = _4258 * 0.5f;
                                  _4261 = _4259 * _4135;
                                  if (_4260 > 0.0f) {
                                    if (dot(float3(_4131, _4261, _4139), float3(_4131, _4261, _4139)) < (_4260 * _4260)) {
                                      __defer_4190_4267 = true;
                                    } else {
                                      _4534 = _4104;
                                    }
                                  } else {
                                    _4534 = _4104;
                                  }
                                }
                                if (__defer_4190_4267) {
                                  _4269 = _time.x;
                                  _4274 = sqrt((_4139 * _4139) + (_4131 * _4131)) * 2.0f;
                                  _4278 = saturate(1.0f - (_4274 / max(_4209, 0.0001f)));  // [sem: expr_sat]
                                  _4279 = _4269 * _4221;
                                  _4280 = (_4205 == 1);
                                  _4281 = (_4205 == 2);
                                  bool __defer_4267_4391 = false;
                                  bool __defer_4267_4380 = false;
                                  if (_4280) {
                                    _4358 = exp2(log2(_4278) * max(_4216, 0.0001f));
                                    _4360 = max(_4215, 0.0001f);
                                    _4364 = _4135 / (((max(_4214, 0.0001f) - _4360) * _4358) + _4360);
                                    _4371 = (((_4278 * _4278) * _4208) * ((_4274 * _4210) + _4135)) - (_4278 * _4279);
                                    _4372 = sin(_4371);
                                    _4373 = cos(_4371);
                                    _4376 = (_4373 * _4131) - (_4372 * _4139);
                                    _4379 = (_4373 * _4139) + (_4372 * _4131);
                                    if (_4281) {
                                      _4381 = 0.0f;
                                      _4382 = 1.0f;
                                      _4383 = _4358;
                                      _4384 = _4278;
                                      _4385 = _4376;
                                      _4386 = _4364;
                                      _4387 = _4379;
                                      __defer_4267_4380 = true;
                                    } else {
                                      _4392 = _4358;
                                      _4393 = _4376;
                                      _4394 = _4364;
                                      _4395 = _4379;
                                      __defer_4267_4391 = true;
                                    }
                                  } else {
                                    if (_4281) {
                                      _4285 = saturate(_4135 + 0.5f);  // [sem: expr_sat]
                                      _4291 = max(_4227, 0.0001f);
                                      _4294 = ((max(_4228, 0.0001f) - _4291) * exp2(log2(_4285) * max(_4229, 0.0001f))) + _4291;
                                      _4296 = atan(_4139 / _4131);
                                      _4299 = (_4131 < 0.0f);
                                      _4300 = (_4131 == 0.0f);
                                      _4301 = (_4139 >= 0.0f);
                                      _4302 = (_4139 < 0.0f);
                                      _4312 = max(((float)((uint)((uint)(_4206)))), 1.0f);
                                      _4313 = _4285 * _4210;
                                      _4324 = _4294 * _4203;
                                      _4326 = max((_4294 - _4324), 0.0f);
                                      _4327 = _4274 - _4326;
                                      _4328 = _4326 * (acos(min(max(cos(((((_4313 * -6.2831855f) - _4279) + select(and(_4300, _4301), 1.5707964f, select(and(_4300, _4302), -1.5707964f, select(and(_4299, _4302), (_4296 + -3.1415927f), select(and(_4299, _4301), (_4296 + 3.1415927f), _4296))))) * _4312) + _4213), -1.0f), 1.0f)) / _4312);
                                      _4333 = _4274 - _4294;
                                      _4342 = saturate(1.0f - (_4274 / _4294));  // [sem: expr_sat]
                                      _4345 = ((_4342 + _4313) * _4208) - _4279;
                                      _4346 = sin(_4345);
                                      _4347 = cos(_4345);
                                      _4381 = ((saturate(_4211) * (((-0.0f - _4333) - _4324) + sqrt((_4327 * _4327) + (_4328 * _4328)))) + _4333);
                                      _4382 = _4294;
                                      _4383 = 0.0f;
                                      _4384 = _4342;
                                      _4385 = ((_4347 * _4131) - (_4346 * _4139));
                                      _4386 = _4135;
                                      _4387 = ((_4347 * _4139) + (_4346 * _4131));
                                      __defer_4267_4380 = true;
                                    } else {
                                      _4392 = 0.0f;
                                      _4393 = _4131;
                                      _4394 = _4135;
                                      _4395 = _4139;
                                      __defer_4267_4391 = true;
                                    }
                                  }
                                  if (__defer_4267_4380) {
                                    _4407 = _4382;
                                    _4408 = _4383;
                                    _4409 = _4384;
                                    _4410 = _4385;
                                    _4411 = _4386;
                                    _4412 = _4387;
                                    _4413 = max(_4381, ((_4141 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_4267_4391) {
                                    _4396 = _4393 * 2.0f;
                                    _4397 = _4394 * 2.0f;
                                    _4398 = _4395 * 2.0f;
                                    _4407 = 1.0f;
                                    _4408 = _4392;
                                    _4409 = _4278;
                                    _4410 = _4393;
                                    _4411 = _4394;
                                    _4412 = _4395;
                                    _4413 = (sqrt(((_4397 * _4397) + (_4396 * _4396)) + (_4398 * _4398)) + -1.0f);
                                  }
                                  if (_4196 > 0.0f) {
                                    _4416 = _4269 * _4219;
                                    _4420 = max(_4195, 0.0001f);
                                    _4438 = (_4413 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4416 * _4223) + _4197) + (_4420 * _4410)), (((_4416 * _4224) + _4198) + (_4420 * _4411)), (((_4416 * _4225) + _4202) + (_4420 * _4412))), 0.0f)).x) + -0.5f) * _4196));
                                  } else {
                                    _4438 = _4413;
                                  }
                                  if (and(_4280, (_4211 > 0.0f))) {
                                    _4443 = atan(_4139 / _4131);
                                    _4446 = (_4131 < 0.0f);
                                    _4447 = (_4131 == 0.0f);
                                    _4448 = (_4139 >= 0.0f);
                                    _4449 = (_4139 < 0.0f);
                                    _4471 = (_4438 - (((_4211 * 0.5f) * _4409) * cos(((((_4274 * _4210) - _4279) + select(and(_4447, _4448), 1.5707964f, select(and(_4447, _4449), -1.5707964f, select(and(_4446, _4449), (_4443 + -3.1415927f), select(and(_4446, _4448), (_4443 + 3.1415927f), _4443))))) * max(((float)((uint)((uint)(_4206)))), 1.0f)) + _4213)));
                                  } else {
                                    _4471 = _4438;
                                  }
                                  if (and(_4281, (_4230 > 0.0f))) {
                                    _4479 = max(_4471, ((_4407 * _4230) - _4274));
                                  } else {
                                    _4479 = _4471;
                                  }
                                  _4481 = max(_4193, 0.0001f);
                                  _4487 = saturate((((_4192 - (_4408 * _4218)) + _4479) + _4481) / (_4481 * 2.0f));  // [sem: expr_sat]
                                  _4492 = 1.0f - ((_4487 * _4487) * (3.0f - (_4487 * 2.0f)));
                                  if (!or((_4492 >= 1.0f), or(or((_3871 == 1), (_4201 <= 0.0f)), (_4492 <= 0.0f)))) {
                                    _4501 = _4269 * _4220;
                                    _4505 = max(_4200, 0.0001f);
                                    _4529 = saturate(_4492 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4501 * _4223) + _4197) + (_4505 * _4410)), (((_4501 * _4224) + _4198) + (_4505 * _4411)), (((_4501 * _4225) + _4202) + (_4505 * _4412))), 0.0f)).x) * _4201) * saturate(1.0f - abs((_4492 * 2.0f) + -1.0f))));
                                  } else {
                                    _4529 = _4492;  // [sem: expr_sat]
                                  }
                                  _4534 = (((_4162 * _4191) * _4529) + _4104);
                                }
                              }
                            } else {
                              _4534 = _4104;
                            }
                          } else {
                            _4534 = _4104;
                          }
                        } else {
                          _4534 = _4104;
                        }
                        _4535 = (int)(_4105) + (int)(1);
                        if ((uint)_4535 < (uint)16) {
                          _4104 = _4534;
                          _4105 = _4535;
                          continue;
                        } else {
                          _4538 = _4534;
                        }
                      } else {
                        _4538 = _4104;
                      }
                      break;
                      break;
                    }
                    _4541 = saturate(_4538);  // [sem: _4538_sat]
                  } else {
                    _4541 = 0.0f;  // [sem: _4538_sat]
                  }
                  _4544 = _868 + -50.0f;
                  _4545 = _866 - _3120;
                  _4546 = _4544 - _3121;
                  _4550 = sqrt((_4545 * _4545) + (_4546 * _4546));
                  _4555 = _3129 - (max(((_4550 * _4550) + -400000.0f), 0.0f) * 1e-06f);
                  _4562 = ((sqrt(((_4544 * _4544) + _1516) + _3897) - _3116) - _4555) / _3137;
                  if (!or((_4562 < 0.0f), (_4562 > 1.0f))) {
                    _4568 = _cloudBaseDensity;
                    _4574 = _cloudSeed;
                    _4576 = _time.x;
                    _4577 = _cloudFlow;
                    _4578 = _cloudScrollMultiplier;
                    _4582 = (((_4578 * 0.001f) * _4577) * _4576) + _4574;
                    _4583 = _3873 - _4555;
                    _4584 = _3892 * _866;
                    _4586 = _3892 * _4544;
                    _4587 = (_4583 * _3892) - _4582;
                    _4588 = _cloudScroll.x;
                    _4589 = _cloudScroll.y;
                    _4590 = _3891 * -0.0019999999f;
                    _4591 = _4590 * _4588;
                    _4592 = _4590 * _4589;
                    _4599 = _3892 * _4588;
                    _4600 = _3892 * _4589;
                    _4603 = (_4599 * -0.9863413f) - (_4600 * 0.3600427f);
                    _4606 = (_4599 * 0.3600427f) - (_4600 * 0.9863413f);
                    _4620 = 1.0f - sqrt(saturate((1.0f - _4562) * 1.4285715f));
                    _4622 = saturate(_4562 * 10.0f);  // [sem: expr_sat]
                    _4626 = max((_4620 * 0.5f), ((_4620 * _4620) * _4620));
                    _4627 = _3894 + 1.0f;
                    _4629 = (_3867.x + -1.55f) + (saturate((_4568 * 0.5f) + 0.175f) * 3.0f);
                    _4639 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4584 * 0.7f) + 0.37f) + _4603), (_4587 + 0.29f), (((_4586 * 0.7f) + 0.71f) + _4606)), 0.0f)).x) + -0.5f) + (_4629 / _4627)) * ((_3893 * 12.857142f) + 1.2857143f)) - _4626) * _4622;
                    _4646 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4591 + _4584), _4587, (_4592 + _4586)), 0.0f)).x) + -0.5f) * _4627) + _4629) - _4626) * _4622;
                    if (!and((_4639 <= 0.0f), (_4646 <= 0.0f))) {
                      _4651 = _3889 * _866;
                      _4653 = _3889 * _4544;
                      _4654 = _3889 / _3892;
                      _4659 = (_4583 * _3889) - (_4654 * _4582);
                      _4668 = saturate(max((_4550 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _4670 = 1.884f - (_4668 * 1.413f);
                      _4671 = _4670 * _3889;
                      _4672 = _4671 * _866;
                      _4674 = _4671 * _4544;
                      _4678 = -1.2355001f - (_4668 * 0.7065f);
                      _4679 = _4599 * _4678;
                      _4680 = _4600 * _4678;
                      _4688 = (_4671 * _4583) - ((_4582 * 4.355f) * _4654);
                      _4695 = (saturate(_4562 * 4.0f) * 0.8f) + 0.2f;
                      _4696 = _4603 * 1.4285715f;
                      _4697 = _4606 * 1.4285715f;
                      [branch]
                      if (_4639 > 0.0f) {
                        _4720 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4654 * _4696) + _4651), _4659, ((_4654 * _4697) + _4653)), 0.0f)).x)) * _4695) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4679 + (_4670 * _4696)) * _4654) + _4672), _4688, (((_4680 + (_4670 * _4697)) * _4654) + _4674)), 0.0f)).x));
                      } else {
                        _4720 = 0.0f;
                      }
                      _4723 = ((_4668 * 0.4f) + 0.1f) * _3890;
                      _4724 = _4720 * _4723;
                      _4731 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4679 + (_4670 * _4591)) * _4654) + _4672), _4688, (((_4680 + (_4670 * _4592)) * _4654) + _4674)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4654 * _4591) + _4651), _4659, ((_4654 * _4592) + _4653)), 0.0f)).x))) * _4723) * _4695;
                      _4742 = ((1.0f - ((1.0f - saturate((_4646 - _4731) / (1.0f - _4731))) * (1.0f - saturate((_4639 - _4724) / (1.0f - _4724))))) * _3886);
                    } else {
                      _4742 = 0.0f;
                    }
                  } else {
                    _4742 = 0.0f;
                  }
                  if (_4085) {
                    _4744 = _cloudNear;
                    _4752 = saturate(((_4550 * (1.0f - _4744)) / max(1e-05f, _4084)) + _4744);  // [sem: expr_sat]
                  } else {
                    _4752 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_4099) {
                    _4756 = ((_3854 & 32) != 0);
                    _4758 = 0.0f;
                    _4759 = 0;
                    while(true) {
                      if ((uint)_4759 < (uint)_4097) {
                        if (!((uint)(_4759 & 16) > (uint)15)) {
                          _4767 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[0].x;
                          _4768 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[1].x;
                          _4769 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[2].x;
                          _4771 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[0].y;
                          _4772 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[1].y;
                          _4773 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[2].y;
                          _4775 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[0].z;
                          _4776 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[1].z;
                          _4777 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[2].z;
                          _4779 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[0].w;
                          _4780 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[1].w;
                          _4781 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4759]._relativeWorldToLocal)[2].w;
                          _4785 = mad(_4775, _4544, mad(_4771, _3873, (_4767 * _866))) + _4779;
                          _4789 = mad(_4776, _4544, mad(_4772, _3873, (_4768 * _866))) + _4780;
                          _4793 = mad(_4777, _4544, mad(_4773, _3873, (_4769 * _866))) + _4781;
                          _4795 = abs(_4789);
                          _4801 = max((abs(_4785) + -0.5f), max((_4795 + -0.5f), (abs(_4793) + -0.5f)));
                          if (!(_4801 >= 0.0f)) {
                            _4805 = __3__37__0__0__g_cloudDensityVolumes[_4759]._shapeParameter.y;
                            _4808 = max((saturate(_4805) * 0.5f), 0.0001f);
                            _4811 = saturate((_4808 + _4801) / _4808);  // [sem: expr_sat]
                            _4816 = 1.0f - ((_4811 * _4811) * (3.0f - (_4811 * 2.0f)));
                            if (!(_4816 <= 0.0f)) {
                              bool __defer_4818_4844 = false;
                              if (!(_4756) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4785 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4789 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4793 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4759)) << 3))), 0))).x) > 0.5f)) {
                                __defer_4818_4844 = true;
                              } else {
                                _5188 = _4758;
                              }
                              if (__defer_4818_4844) {
                                _4845 = __3__37__0__0__g_cloudDensityVolumes[_4759]._shapeParameter.x;
                                _4846 = __3__37__0__0__g_cloudDensityVolumes[_4759]._shapeParameter.z;
                                _4847 = __3__37__0__0__g_cloudDensityVolumes[_4759]._shapeParameter.w;
                                _4849 = __3__37__0__0__g_cloudDensityVolumes[_4759]._macroNoiseParameter.x;
                                _4850 = __3__37__0__0__g_cloudDensityVolumes[_4759]._macroNoiseParameter.y;
                                _4851 = __3__37__0__0__g_cloudDensityVolumes[_4759]._macroNoiseParameter.z;
                                _4852 = __3__37__0__0__g_cloudDensityVolumes[_4759]._macroNoiseParameter.w;
                                _4854 = __3__37__0__0__g_cloudDensityVolumes[_4759]._detailNoiseParameter.x;
                                _4855 = __3__37__0__0__g_cloudDensityVolumes[_4759]._detailNoiseParameter.y;
                                _4856 = __3__37__0__0__g_cloudDensityVolumes[_4759]._detailNoiseParameter.z;
                                _4857 = __3__37__0__0__g_cloudDensityVolumes[_4759]._detailNoiseParameter.w;
                                _4859 = __3__37__0__0__g_cloudDensityVolumes[_4759]._modeParameter.x;
                                _4860 = __3__37__0__0__g_cloudDensityVolumes[_4759]._modeParameter.y;
                                _4862 = __3__37__0__0__g_cloudDensityVolumes[_4759]._vortexParameter.x;
                                _4863 = __3__37__0__0__g_cloudDensityVolumes[_4759]._vortexParameter.y;
                                _4864 = __3__37__0__0__g_cloudDensityVolumes[_4759]._vortexParameter.z;
                                _4865 = __3__37__0__0__g_cloudDensityVolumes[_4759]._vortexParameter.w;
                                _4867 = __3__37__0__0__g_cloudDensityVolumes[_4759]._spiralParameter.x;
                                _4868 = __3__37__0__0__g_cloudDensityVolumes[_4759]._spiralParameter.y;
                                _4869 = __3__37__0__0__g_cloudDensityVolumes[_4759]._spiralParameter.z;
                                _4870 = __3__37__0__0__g_cloudDensityVolumes[_4759]._spiralParameter.w;
                                _4872 = __3__37__0__0__g_cloudDensityVolumes[_4759]._animationParameter.x;
                                _4873 = __3__37__0__0__g_cloudDensityVolumes[_4759]._animationParameter.y;
                                _4874 = __3__37__0__0__g_cloudDensityVolumes[_4759]._animationParameter.z;
                                _4875 = __3__37__0__0__g_cloudDensityVolumes[_4759]._animationParameter.w;
                                _4877 = __3__37__0__0__g_cloudDensityVolumes[_4759]._flowParameter.x;
                                _4878 = __3__37__0__0__g_cloudDensityVolumes[_4759]._flowParameter.y;
                                _4879 = __3__37__0__0__g_cloudDensityVolumes[_4759]._flowParameter.z;
                                _4881 = __3__37__0__0__g_cloudDensityVolumes[_4759]._tornadoParameter.x;
                                _4882 = __3__37__0__0__g_cloudDensityVolumes[_4759]._tornadoParameter.y;
                                _4883 = __3__37__0__0__g_cloudDensityVolumes[_4759]._tornadoParameter.z;
                                _4884 = __3__37__0__0__g_cloudDensityVolumes[_4759]._tornadoParameter.w;
                                bool __defer_4844_4921 = false;
                                if (_4756) {
                                  __defer_4844_4921 = true;
                                } else {
                                  _4890 = (max(_4850, 0.0f) * 0.5f) + (max(_4847, 0.0001f) - _4846);
                                  if (_4859 == 1) {
                                    _4912 = (((_4890 + 1.001f) + max(_4872, 0.0f)) + (max(_4865, 0.0f) * 0.5f));
                                    _4913 = (1.0f / max(max(_4868, _4869), 0.0001f));
                                  } else {
                                    if (_4859 == 2) {
                                      _4912 = ((_4890 + 0.001f) + max(max(_4881, _4882), 0.0001f));
                                      _4913 = 0.0f;
                                    } else {
                                      _4912 = (_4890 + 1.001f);
                                      _4913 = 1.0f;
                                    }
                                  }
                                  _4914 = _4912 * 0.5f;
                                  _4915 = _4913 * _4789;
                                  if (_4914 > 0.0f) {
                                    if (dot(float3(_4785, _4915, _4793), float3(_4785, _4915, _4793)) < (_4914 * _4914)) {
                                      __defer_4844_4921 = true;
                                    } else {
                                      _5188 = _4758;
                                    }
                                  } else {
                                    _5188 = _4758;
                                  }
                                }
                                if (__defer_4844_4921) {
                                  _4923 = _time.x;
                                  _4928 = sqrt((_4793 * _4793) + (_4785 * _4785)) * 2.0f;
                                  _4932 = saturate(1.0f - (_4928 / max(_4863, 0.0001f)));  // [sem: expr_sat]
                                  _4933 = _4923 * _4875;
                                  _4934 = (_4859 == 1);
                                  _4935 = (_4859 == 2);
                                  bool __defer_4921_5045 = false;
                                  bool __defer_4921_5034 = false;
                                  if (_4934) {
                                    _5012 = exp2(log2(_4932) * max(_4870, 0.0001f));
                                    _5014 = max(_4869, 0.0001f);
                                    _5018 = _4789 / (((max(_4868, 0.0001f) - _5014) * _5012) + _5014);
                                    _5025 = (((_4932 * _4932) * _4862) * ((_4928 * _4864) + _4789)) - (_4932 * _4933);
                                    _5026 = sin(_5025);
                                    _5027 = cos(_5025);
                                    _5030 = (_5027 * _4785) - (_5026 * _4793);
                                    _5033 = (_5027 * _4793) + (_5026 * _4785);
                                    if (_4935) {
                                      _5035 = 0.0f;
                                      _5036 = 1.0f;
                                      _5037 = _5012;
                                      _5038 = _4932;
                                      _5039 = _5030;
                                      _5040 = _5018;
                                      _5041 = _5033;
                                      __defer_4921_5034 = true;
                                    } else {
                                      _5046 = _5012;
                                      _5047 = _5030;
                                      _5048 = _5018;
                                      _5049 = _5033;
                                      __defer_4921_5045 = true;
                                    }
                                  } else {
                                    if (_4935) {
                                      _4939 = saturate(_4789 + 0.5f);  // [sem: expr_sat]
                                      _4945 = max(_4881, 0.0001f);
                                      _4948 = ((max(_4882, 0.0001f) - _4945) * exp2(log2(_4939) * max(_4883, 0.0001f))) + _4945;
                                      _4950 = atan(_4793 / _4785);
                                      _4953 = (_4785 < 0.0f);
                                      _4954 = (_4785 == 0.0f);
                                      _4955 = (_4793 >= 0.0f);
                                      _4956 = (_4793 < 0.0f);
                                      _4966 = max(((float)((uint)((uint)(_4860)))), 1.0f);
                                      _4967 = _4939 * _4864;
                                      _4978 = _4948 * _4857;
                                      _4980 = max((_4948 - _4978), 0.0f);
                                      _4981 = _4928 - _4980;
                                      _4982 = _4980 * (acos(min(max(cos(((((_4967 * -6.2831855f) - _4933) + select(and(_4954, _4955), 1.5707964f, select(and(_4954, _4956), -1.5707964f, select(and(_4953, _4956), (_4950 + -3.1415927f), select(and(_4953, _4955), (_4950 + 3.1415927f), _4950))))) * _4966) + _4867), -1.0f), 1.0f)) / _4966);
                                      _4987 = _4928 - _4948;
                                      _4996 = saturate(1.0f - (_4928 / _4948));  // [sem: expr_sat]
                                      _4999 = ((_4996 + _4967) * _4862) - _4933;
                                      _5000 = sin(_4999);
                                      _5001 = cos(_4999);
                                      _5035 = ((saturate(_4865) * (((-0.0f - _4987) - _4978) + sqrt((_4981 * _4981) + (_4982 * _4982)))) + _4987);
                                      _5036 = _4948;
                                      _5037 = 0.0f;
                                      _5038 = _4996;
                                      _5039 = ((_5001 * _4785) - (_5000 * _4793));
                                      _5040 = _4789;
                                      _5041 = ((_5001 * _4793) + (_5000 * _4785));
                                      __defer_4921_5034 = true;
                                    } else {
                                      _5046 = 0.0f;
                                      _5047 = _4785;
                                      _5048 = _4789;
                                      _5049 = _4793;
                                      __defer_4921_5045 = true;
                                    }
                                  }
                                  if (__defer_4921_5034) {
                                    _5061 = _5036;
                                    _5062 = _5037;
                                    _5063 = _5038;
                                    _5064 = _5039;
                                    _5065 = _5040;
                                    _5066 = _5041;
                                    _5067 = max(_5035, ((_4795 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_4921_5045) {
                                    _5050 = _5047 * 2.0f;
                                    _5051 = _5048 * 2.0f;
                                    _5052 = _5049 * 2.0f;
                                    _5061 = 1.0f;
                                    _5062 = _5046;
                                    _5063 = _4932;
                                    _5064 = _5047;
                                    _5065 = _5048;
                                    _5066 = _5049;
                                    _5067 = (sqrt(((_5051 * _5051) + (_5050 * _5050)) + (_5052 * _5052)) + -1.0f);
                                  }
                                  if (_4850 > 0.0f) {
                                    _5070 = _4923 * _4873;
                                    _5074 = max(_4849, 0.0001f);
                                    _5092 = (_5067 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5070 * _4877) + _4851) + (_5074 * _5064)), (((_5070 * _4878) + _4852) + (_5074 * _5065)), (((_5070 * _4879) + _4856) + (_5074 * _5066))), 0.0f)).x) + -0.5f) * _4850));
                                  } else {
                                    _5092 = _5067;
                                  }
                                  if (and(_4934, (_4865 > 0.0f))) {
                                    _5097 = atan(_4793 / _4785);
                                    _5100 = (_4785 < 0.0f);
                                    _5101 = (_4785 == 0.0f);
                                    _5102 = (_4793 >= 0.0f);
                                    _5103 = (_4793 < 0.0f);
                                    _5125 = (_5092 - (((_4865 * 0.5f) * _5063) * cos(((((_4928 * _4864) - _4933) + select(and(_5101, _5102), 1.5707964f, select(and(_5101, _5103), -1.5707964f, select(and(_5100, _5103), (_5097 + -3.1415927f), select(and(_5100, _5102), (_5097 + 3.1415927f), _5097))))) * max(((float)((uint)((uint)(_4860)))), 1.0f)) + _4867)));
                                  } else {
                                    _5125 = _5092;
                                  }
                                  if (and(_4935, (_4884 > 0.0f))) {
                                    _5133 = max(_5125, ((_5061 * _4884) - _4928));
                                  } else {
                                    _5133 = _5125;
                                  }
                                  _5135 = max(_4847, 0.0001f);
                                  _5141 = saturate((((_4846 - (_5062 * _4872)) + _5133) + _5135) / (_5135 * 2.0f));  // [sem: expr_sat]
                                  _5146 = 1.0f - ((_5141 * _5141) * (3.0f - (_5141 * 2.0f)));
                                  if (!or((_5146 >= 1.0f), or(or((_3871 == 1), (_4855 <= 0.0f)), (_5146 <= 0.0f)))) {
                                    _5155 = _4923 * _4874;
                                    _5159 = max(_4854, 0.0001f);
                                    _5183 = saturate(_5146 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5155 * _4877) + _4851) + (_5159 * _5064)), (((_5155 * _4878) + _4852) + (_5159 * _5065)), (((_5155 * _4879) + _4856) + (_5159 * _5066))), 0.0f)).x) * _4855) * saturate(1.0f - abs((_5146 * 2.0f) + -1.0f))));
                                  } else {
                                    _5183 = _5146;  // [sem: expr_sat]
                                  }
                                  _5188 = (((_4816 * _4845) * _5183) + _4758);
                                }
                              }
                            } else {
                              _5188 = _4758;
                            }
                          } else {
                            _5188 = _4758;
                          }
                        } else {
                          _5188 = _4758;
                        }
                        _5189 = (int)(_4759) + (int)(1);
                        if ((uint)_5189 < (uint)16) {
                          _4758 = _5188;
                          _4759 = _5189;
                          continue;
                        } else {
                          _5192 = _5188;
                        }
                      } else {
                        _5192 = _4758;
                      }
                      break;
                      break;
                    }
                    _5195 = saturate(_5192);  // [sem: _5192_sat]
                  } else {
                    _5195 = 0.0f;  // [sem: _5192_sat]
                  }
                  _5202 = max(_2750, (_3850 * _3848));
                  _5203 = ((_3850 * 20.0f) * (saturate(_5195 + (_4752 * _4742)) + saturate(_4541 + (_4095 * _4083))));
                } else {
                  _2771 = 0.0f;
                  _2772 = 0.0f;
                  _2773 = 0;
                  while(true) {
                    if ((uint)_2773 < (uint)_1059) {
                      if (!((((int)((uint)(1) << _2773)) & _897) == 0)) {
                        _2782 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[0].x;
                        _2783 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[1].x;
                        _2784 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[2].x;
                        _2786 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[0].y;
                        _2787 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[1].y;
                        _2788 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[2].y;
                        _2790 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[0].z;
                        _2791 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[1].z;
                        _2792 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[2].z;
                        _2794 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[0].w;
                        _2795 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[1].w;
                        _2796 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2773]._relativeWorldToLocal)[2].w;
                        _2800 = mad(_2790, _868, mad(_2786, _867, (_2782 * _866))) + _2794;
                        _2804 = mad(_2791, _868, mad(_2787, _867, (_2783 * _866))) + _2795;
                        _2808 = mad(_2792, _868, mad(_2788, _867, (_2784 * _866))) + _2796;
                        if (!or(or((abs(_2800) >= 0.5f), (abs(_2804) >= 0.5f)), (abs(_2808) >= 0.5f))) {
                          _2832 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2800 + 0.5f), 0.03125f), 0.96875f), min(max((_2804 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2808 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2773))))) * 0.0625f)), 0.0f);
                          _2838 = max(_2771, _2832.x);
                          _2839 = max(_2772, _2832.y);
                        } else {
                          _2838 = _2771;
                          _2839 = _2772;
                        }
                      } else {
                        _2838 = _2771;
                        _2839 = _2772;
                      }
                      _2840 = (int)(_2773) + (int)(1);
                      if ((uint)_2840 < (uint)16) {
                        _2771 = _2838;
                        _2772 = _2839;
                        _2773 = _2840;
                        continue;
                      } else {
                        _2843 = _2838;
                        _2844 = _2839;
                      }
                    } else {
                      _2843 = _2771;
                      _2844 = _2772;
                    }
                    break;
                    break;
                  }
                  _2853 = max(_2731, 1e-20f);
                  _5202 = max(_2750, ((log2(max((1.0f - _2843), 0.0019607844f)) * -1.3862944f) / _2853));
                  _5203 = ((log2(max((1.0f - _2844), 0.0019607844f)) * -1.3862944f) / _2853);
                }
              } else {
                _5202 = _2750;
                _5203 = _2754;
              }
            }
            _5204 = dot(float3(_1522, _1523, _1524), float3(_1640, _1641, _1642));
            _5205 = _atmosphereThickness;
            _5208 = min(max(_1643, 16.0f), (_5205 + -16.0f));
            _5216 = max(_5208, 0.0f);
            _5218 = _earthRadius;
            _5225 = (-0.0f - sqrt(((_5218 * 2.0f) + _5216) * _5216)) / (_5218 + _5216);
            if (_5204 > _5225) {
              _5248 = ((exp2(log2(saturate((_5204 - _5225) / (1.0f - _5225))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5248 = ((exp2(log2(saturate((_5225 - _5204) / (_5225 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _5250 = (exp2(log2(saturate((_5208 + -16.0f) / (_5205 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _5253 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5250, _5248), 0.0f);
            _5256 = dot(float3(_1522, _1523, _1524), float3(_1636, _1637, _1638));
            if (_5256 > _5225) {
              _5279 = ((exp2(log2(saturate((_5256 - _5225) / (1.0f - _5225))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5279 = ((exp2(log2(saturate((_5225 - _5256) / (_5225 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _5280 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5250, _5279), 0.0f);
            _5284 = _volumeFogScatterColor.x;
            _5285 = _volumeFogScatterColor.y;
            _5286 = _volumeFogScatterColor.z;
            _5290 = (_2674 > 0.0f);
            if (_5290) {
              _5292 = 1.0f - _2674;
              _5303 = (((_5284 + -1.0f) * _5292) + _2670);
              _5304 = (((_5285 + -1.0f) * _5292) + _2671);
              _5305 = (((_5286 + -1.0f) * _5292) + _2672);
            } else {
              _5303 = (_5284 * _2670);
              _5304 = (_5285 * _2671);
              _5305 = (_5286 * _2672);
            }
            _5306 = _2358 * saturate((1.0f - saturate(_859 / _465)) * 10.0f);
            if (_5306 > 1e-06f) {
              _5312 = max(_5306, 1e-06f);
              _5317 = ((_5306 * _2355) / _5312);
              _5318 = ((_5306 * _2356) / _5312);
              _5319 = ((_5306 * _2357) / _5312);
            } else {
              _5317 = 1.0f;
              _5318 = 1.0f;
              _5319 = 1.0f;
            }
            if (_5290) {
              _5321 = 1.0f - _2674;
              _5332 = (((_5317 + -1.0f) * _5321) + _2670);
              _5333 = (((_5318 + -1.0f) * _5321) + _2671);
              _5334 = (((_5319 + -1.0f) * _5321) + _2672);
            } else {
              _5332 = _5317;
              _5333 = _5318;
              _5334 = _5319;
            }
            _5339 = _862 * 0.5f;
            _5344 = ((_1653 + _829) * _5339) + _833;
            _5345 = ((_1654 + _828) * _5339) + _832;
            _5346 = ((_5306 + _827) * _5339) + _831;
            _5347 = ((_2681 + _826) * _5339) + _830;
            _5348 = _5347 + _5346;
            _5349 = _5253.x + _5344;
            _5353 = _rayleighScatteringColor;
            _5356 = (float)((uint)((uint)(((uint)((uint)(_5353)) >> 16) & 255)));
            _5359 = (float)((uint)((uint)(((uint)((uint)(_5353)) >> 8) & 255)));
            _5361 = (float)((uint)((uint)(_5353 & 255)));
            _5365 = _mieAerosolDensity;
            _5366 = _mieAerosolAbsorption;
            _5368 = _5365 * 2e-05f;
            _5369 = _5368 * (_5366 + 1.0f);
            _5370 = _5369 * (_5253.y + _5345);
            _5372 = _ozoneRatio;
            _5377 = _cloudScatteringCoefficient;
            _5378 = _distanceScale;
            _5379 = _5377 / _5378;
            _5380 = _5379 * (_5202 + _5348);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _5381 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_5372 * SKY_OZONE_1);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _5382 = _5381 * _5349;
            _5383 = _5380 + _5370;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _5385 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_5372 * SKY_OZONE_2);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _5386 = _5385 * _5349;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _5388 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_5372 * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _5389 = _5388 * _5349;
            _5394 = exp2((_5382 + _5383) * -1.442695f);
            _5395 = exp2((_5386 + _5383) * -1.442695f);
            _5396 = exp2((_5389 + _5383) * -1.442695f);
            _5412 = _5379 * _5378;
            _5419 = exp2(log2(1.0f - exp2((_5412 * -14.42695f) * _5306)) * 1.25f);
            _5423 = 1.0f - exp2((_5412 * -288.539f) * _2681);
            _5425 = _1653 * 1.9607843e-07f;
            _5426 = (_347 * 0.059683103f) * _5425;
            _5430 = _5306 * 64.0f;
            _5432 = _5419 * (_5430 * _357);
            _5438 = _5423 * ((_375 * 2.0f) * _2681);
            _5452 = (_5379 * (_5203 + _5348)) + (_5369 * _5345);
            _5461 = exp2(((_5381 * _5344) + _5452) * -1.442695f);
            _5462 = exp2(((_5385 * _5344) + _5452) * -1.442695f);
            _5463 = exp2(((_5388 * _5344) + _5452) * -1.442695f);
            _5476 = ((_5462 * 0.33951f) + (_5461 * 0.61312f)) + (_5463 * 0.04737f);
            _5477 = ((_5462 * 0.91636f) + (_5461 * 0.0702f)) + (_5463 * 0.01345f);
            _5478 = ((_5462 * 0.10958f) + (_5461 * 0.02062f)) + (_5463 * 0.8698f);
            _5479 = _5356 * _5425;
            _5480 = _5359 * _5425;
            _5481 = _5361 * _5425;
            _5491 = _5379 * ((_5332 * _2681) + (_5317 * _5306));
            _5492 = _5379 * ((_5333 * _2681) + (_5318 * _5306));
            _5493 = _5379 * ((_5334 * _2681) + (_5319 * _5306));
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix instead of collapsing each output row onto its own
            //              channel, the single-scatter term against the view transmittance triple
            //              (_5394/_5395/_5396) and the multi-scatter gather against the sun
            //              transmittance triple (_5461/_5462/_5463), with the per-wavelength gather
            //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
            //              share of the gather carry display-referred colour and keep the vanilla
            //              matrix, as does transmittance. Each Off arm is the complete native
            //              expression.
            _5500 = SPECTRAL_SKY_AMBIENT
              ? (((_5379 * ((_5432 * _5317) + (_5438 * _5303))) * SKY_VAN_DOT(0, _5394, _5395, _5396)) + SKY_RAY_INSCATTER(0, _5394, _5395, _5396, _5356, _5359, _5361, _5426) + SKY_RAY_INSCATTER(0, _5461, _5462, _5463, (_5356 * _1629), (_5359 * _1630), (_5361 * _1631), _5425) + ((_5491 * _1629) * _5476)) * _862
              : (((_5476 * (_5491 + _5479)) * _1629) + ((((_5395 * 0.33951f) + (_5394 * 0.61312f)) + (_5396 * 0.04737f)) * ((_5356 * _5426) + (_5379 * ((_5432 * _5317) + (_5438 * _5303)))))) * _862;
            _5507 = SPECTRAL_SKY_AMBIENT
              ? (((_5379 * ((_5432 * _5318) + (_5438 * _5304))) * SKY_VAN_DOT(1, _5394, _5395, _5396)) + SKY_RAY_INSCATTER(1, _5394, _5395, _5396, _5356, _5359, _5361, _5426) + SKY_RAY_INSCATTER(1, _5461, _5462, _5463, (_5356 * _1629), (_5359 * _1630), (_5361 * _1631), _5425) + ((_5492 * _1630) * _5477)) * _862
              : (((_5477 * (_5492 + _5480)) * _1630) + ((((_5395 * 0.91636f) + (_5394 * 0.0702f)) + (_5396 * 0.01345f)) * ((_5359 * _5426) + (_5379 * ((_5432 * _5318) + (_5438 * _5304)))))) * _862;
            _5514 = SPECTRAL_SKY_AMBIENT
              ? (((_5379 * ((_5432 * _5319) + (_5438 * _5305))) * SKY_VAN_DOT(2, _5394, _5395, _5396)) + SKY_RAY_INSCATTER(2, _5394, _5395, _5396, _5356, _5359, _5361, _5426) + SKY_RAY_INSCATTER(2, _5461, _5462, _5463, (_5356 * _1629), (_5359 * _1630), (_5361 * _1631), _5425) + ((_5493 * _1631) * _5478)) * _862
              : (((_5478 * (_5493 + _5481)) * _1631) + ((((_5395 * 0.10958f) + (_5394 * 0.02062f)) + (_5396 * 0.8698f)) * ((_5379 * ((_5432 * _5319) + (_5438 * _5305))) + (_5361 * _5426)))) * _862;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            _5515 = _5280.x + _5344;
            _5517 = _5369 * (_5280.y + _5345);
            _5518 = _5381 * _5515;
            _5519 = _5380 + _5517;
            _5521 = _5385 * _5515;
            _5523 = _5388 * _5515;
            _5528 = exp2((_5518 + _5519) * -1.442695f);
            _5529 = exp2((_5521 + _5519) * -1.442695f);
            _5530 = exp2((_5523 + _5519) * -1.442695f);
            _5547 = (_446 * 0.059683103f) * _5425;
            _5551 = _miePhaseConst;
            _5552 = _5551 * _5551;
            _5566 = _mieScatterColor.x;
            _5567 = _mieScatterColor.y;
            _5568 = _mieScatterColor.z;
            _5569 = _1654 * _5368;
            _5572 = ((_5569 * 0.07957747f) * (((1.0f - _5552) * 3.0f) / ((_5552 + 2.0f) * 2.0f))) * (_446 / exp2(log2((_5552 + 1.0f) - (_5551 * _447)) * 1.5f));
            _5577 = _5419 * (_5430 * _454);
            _5583 = _5423 * ((_462 * 2.0f) * _2681);
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix, the single-scatter term against the moon transmittance
            //              triple (_5528/_5529/_5530) and the multi-scatter gather against the sun
            //              transmittance triple (_5461/_5462/_5463) the game mixes it with, with the
            //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
            //              the cloud/fog share of the gather keep the vanilla matrix, as does
            //              transmittance. Each Off arm is the complete native expression.
            _5605 = SPECTRAL_SKY_AMBIENT
              ? ((((_5476 * ((_5566 * _5569) + _5491)) * _1632) + (((_5379 * ((_5577 * _5317) + (_5583 * _2670))) + (_5572 * _5566)) * SKY_VAN_DOT(0, _5528, _5529, _5530)) + SKY_RAY_INSCATTER(0, _5528, _5529, _5530, _5356, _5359, _5361, _5547) + SKY_RAY_INSCATTER(0, _5461, _5462, _5463, (_5356 * _1632), (_5359 * _1633), (_5361 * _1634), _5425)) * _862) + _839
              : ((((_5476 * (((_5566 * _5569) + _5479) + _5491)) * _1632) + ((((_5356 * _5547) + (_5379 * ((_5577 * _5317) + (_5583 * _2670)))) + (_5572 * _5566)) * (((_5529 * 0.33951f) + (_5528 * 0.61312f)) + (_5530 * 0.04737f)))) * _862) + _839;
            _5615 = SPECTRAL_SKY_AMBIENT
              ? ((((_5477 * ((_5567 * _5569) + _5492)) * _1633) + (((_5379 * ((_5577 * _5318) + (_5583 * _2671))) + (_5572 * _5567)) * SKY_VAN_DOT(1, _5528, _5529, _5530)) + SKY_RAY_INSCATTER(1, _5528, _5529, _5530, _5356, _5359, _5361, _5547) + SKY_RAY_INSCATTER(1, _5461, _5462, _5463, (_5356 * _1632), (_5359 * _1633), (_5361 * _1634), _5425)) * _862) + _838
              : ((((_5477 * (((_5567 * _5569) + _5480) + _5492)) * _1633) + ((((_5359 * _5547) + (_5379 * ((_5577 * _5318) + (_5583 * _2671)))) + (_5572 * _5567)) * (((_5529 * 0.91636f) + (_5528 * 0.0702f)) + (_5530 * 0.01345f)))) * _862) + _838;
            _5625 = SPECTRAL_SKY_AMBIENT
              ? ((((_5478 * ((_5568 * _5569) + _5493)) * _1634) + (((_5379 * ((_5577 * _5319) + (_5583 * _2672))) + (_5572 * _5568)) * SKY_VAN_DOT(2, _5528, _5529, _5530)) + SKY_RAY_INSCATTER(2, _5528, _5529, _5530, _5356, _5359, _5361, _5547) + SKY_RAY_INSCATTER(2, _5461, _5462, _5463, (_5356 * _1632), (_5359 * _1633), (_5361 * _1634), _5425)) * _862) + _837
              : ((((_5478 * (((_5568 * _5569) + _5481) + _5493)) * _1634) + ((((_5379 * ((_5577 * _5319) + (_5583 * _2672))) + (_5361 * _5547)) + (_5572 * _5568)) * (((_5529 * 0.10958f) + (_5528 * 0.02062f)) + (_5530 * 0.8698f)))) * _862) + _837;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            if (_5306 > 0.001f) {
              _5628 = _cloudPhaseConstFront;
              _5629 = _5628 * 0.5f;
              _5630 = _5629 * _5629;
              _5643 = (((1.0f - _5630) * 3.0f) / ((_5630 + 2.0f) * 2.0f)) * 0.07957747f;
              _5644 = (_347 / exp2(log2((1.0f - (_5628 * _337)) + _5630) * 1.5f)) * _5643;
              _5647 = _5379 * ((_5202 * 0.2f) + _5348);
              _5648 = _5647 + _5370;
              _5655 = exp2((_5382 + _5648) * -1.442695f);
              _5656 = exp2((_5386 + _5648) * -1.442695f);
              _5657 = exp2((_5389 + _5648) * -1.442695f);
              _5674 = (_862 * 51.2f) * _5306;
              _5676 = _5419 * _5379;
              _5677 = _5676 * (_5317 * _5674);
              _5681 = _5676 * (_5318 * _5674);
              _5685 = _5676 * (_5319 * _5674);
              _5698 = (_446 / exp2(log2((1.0f - (_5628 * _444)) + _5630) * 1.5f)) * _5643;
              _5699 = _5647 + _5517;
              _5706 = exp2((_5518 + _5699) * -1.442695f);
              _5707 = exp2((_5521 + _5699) * -1.442695f);
              _5708 = exp2((_5523 + _5699) * -1.442695f);
              _5734 = (((_5677 * _5698) * (((_5707 * 0.33951f) + (_5706 * 0.61312f)) + (_5708 * 0.04737f))) + _5605);
              _5735 = (((_5681 * _5698) * (((_5707 * 0.91636f) + (_5706 * 0.0702f)) + (_5708 * 0.01345f))) + _5615);
              _5736 = (((_5685 * _5698) * (((_5707 * 0.10958f) + (_5706 * 0.02062f)) + (_5708 * 0.8698f))) + _5625);
              _5737 = (((_5677 * _5644) * (((_5656 * 0.33951f) + (_5655 * 0.61312f)) + (_5657 * 0.04737f))) + _5500);
              _5738 = (((_5681 * _5644) * (((_5656 * 0.91636f) + (_5655 * 0.0702f)) + (_5657 * 0.01345f))) + _5507);
              _5739 = (((_5685 * _5644) * (((_5656 * 0.10958f) + (_5655 * 0.02062f)) + (_5657 * 0.8698f))) + _5514);
            } else {
              _5734 = _5605;
              _5735 = _5615;
              _5736 = _5625;
              _5737 = _5500;
              _5738 = _5507;
              _5739 = _5514;
            }
            _5740 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1486)))) * 0.33f)))) + _80) * _336;
            _5753 = _855;
            _5754 = select(_1481, _1483, 0);
            _5755 = _1486;
            _5756 = _5734;
            _5757 = _5735;
            _5758 = _5736;
            _5759 = ((_5737 * _5740) + _836);
            _5760 = ((_5738 * _5740) + _835);
            _5761 = ((_5739 * _5740) + _834);
            _5762 = _5344;
            _5763 = _5345;
            _5764 = _5346;
            _5765 = _5347;
            _5766 = _1653;
            _5767 = _1654;
            _5768 = _5306;
            _5769 = _2681;
            _5770 = ((int)(uint)(_1502));
            _5771 = ((int)(uint)((int)(exp2((_5348 * -1.442695f) * _5379) < 0.001f)));
          }
          _5772 = (uint)((uint)(_5755)) + (uint)(1);
          if (and(and(((uint)_5772 < (uint)_821), (_5770 != 0)), (_5771 == 0))) {
            _825 = _5770;
            _826 = _5769;
            _827 = _5768;
            _828 = _5767;
            _829 = _5766;
            _830 = _5765;
            _831 = _5764;
            _832 = _5763;
            _833 = _5762;
            _834 = _5761;
            _835 = _5760;
            _836 = _5759;
            _837 = _5758;
            _838 = _5757;
            _839 = _5756;
            _840 = _5772;
            _841 = _5754;
            _842 = _5753;
            continue;
          }
          _5780 = _5771;
          _5781 = _854;
          _5782 = _5769;
          _5783 = _5768;
          _5784 = _5767;
          _5785 = _5766;
          _5786 = _5765;
          _5787 = _5764;
          _5788 = _5763;
          _5789 = _5762;
          _5790 = _5761;
          _5791 = _5760;
          _5792 = _5759;
          _5793 = _5758;
          _5794 = _5757;
          _5795 = _5756;
          _5796 = _5754;
          _5797 = _5753;
          break;
        }
      } else {
        _5780 = 0;
        _5781 = 0.0f;
        _5782 = 0.0f;
        _5783 = 0.0f;
        _5784 = 0.0f;
        _5785 = 0.0f;
        _5786 = _127;
        _5787 = _126;
        _5788 = _125;
        _5789 = _124;
        _5790 = _123;
        _5791 = _122;
        _5792 = _121;
        _5793 = _120;
        _5794 = _119;
        _5795 = _118;
        _5796 = _116;
        _5797 = _115;
      }
      _5799 = select((_5780 != 0), 1e+06f, _5787);
      if (_466) {
        _5802 = _earthRadius;
        _5804 = _cloudCirrusAltitude;
        _5805 = _5804 + _5802;
        _5809 = _151 - ((_148 - (_5805 * _5805)) * _152);
        if (!(_5809 < 0.0f)) {
          _5817 = ((sqrt(_5809) - _147) / (_145 * 2.0f));
        } else {
          _5817 = -1.0f;
        }
        _5821 = _151 - ((_148 - (_5802 * _5802)) * _152);
        if (!(_5821 < 0.0f)) {
          _5829 = ((sqrt(_5821) - _147) / (_145 * 2.0f));
        } else {
          _5829 = -1.0f;
        }
        if (and((_5817 >= 0.0f), (_5829 <= 0.0f))) {
          _5834 = _cloudCirrusScale;
          _5835 = _5834 * 5e-05f;
          _5836 = _5817 * _71;
          _5838 = _5817 * _73;
          _5839 = _5836 + _136;
          _5840 = (_5817 * _66) + _137;
          _5841 = _5838 + _138;
          _5845 = _cloudScroll.x;
          _5846 = _cloudScroll.y;
          _5849 = (_5839 * _5835) - (_5846 * 0.0003f);
          _5850 = (_5841 * _5835) - (_5845 * 0.0003f);
          _5854 = ddy_coarse(_5849) * 0.5f;
          _5855 = ddy_coarse(_5850) * 0.5f;
          _5858 = ddx_coarse(_5849) * 0.5f;
          _5859 = ddx_coarse(_5850) * 0.5f;
          _5860 = mad(-0.57735026f, _5850, _5849);
          _5861 = mad(1.1547005f, _5850, 0.0f);
          _5862 = floor(_5860);
          _5863 = floor(_5861);
          _5864 = frac(_5860);
          _5865 = frac(_5861);
          _5867 = (1.0f - _5864) - _5865;
          _5869 = select((_5867 > -0.0f), 0.0f, 1.0f);
          _5871 = (_5869 * 2.0f) + -1.0f;
          _5878 = _5869 + _5862;
          _5883 = frac(_5878 * 0.1031f);
          _5884 = frac((_5869 + _5863) * 0.103f);
          _5885 = frac(_5878 * 0.0973f);
          _5886 = _5884 + 33.33f;
          _5887 = _5885 + 33.33f;
          _5888 = _5883 + 33.33f;
          _5889 = dot(float3(_5883, _5884, _5885), float3(_5886, _5887, _5888));
          _5890 = _5889 + _5883;
          _5891 = _5889 + _5884;
          _5892 = _5889 + _5885;
          _5903 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5890 + _5891) * _5892) + _5849), (frac((_5890 + _5892) * _5891) + _5850)), float2(_5858, _5859), float2(_5854, _5855), int2(0, 0));
          _5911 = frac(((_5863 + 1.0f) - _5869) * 0.103f);
          _5913 = dot(float3(_5883, _5911, _5885), float3((_5911 + 33.33f), _5887, _5888));
          _5914 = _5913 + _5883;
          _5915 = _5913 + _5911;
          _5916 = _5913 + _5885;
          _5925 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5914 + _5915) * _5916) + _5849), (frac((_5914 + _5916) * _5915) + _5850)), float2(_5858, _5859), float2(_5854, _5855), int2(0, 0));
          _5931 = (1.0f - _5869) + _5862;
          _5934 = frac(_5931 * 0.1031f);
          _5935 = frac(_5931 * 0.0973f);
          _5938 = dot(float3(_5934, _5884, _5935), float3(_5886, (_5935 + 33.33f), (_5934 + 33.33f)));
          _5939 = _5938 + _5934;
          _5940 = _5938 + _5884;
          _5941 = _5938 + _5935;
          _5950 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5939 + _5940) * _5941) + _5849), (frac((_5939 + _5941) * _5940) + _5850)), float2(_5858, _5859), float2(_5854, _5855), int2(0, 0));
          _5964 = exp2(log2(max((-0.0f - (_5867 * _5871)), 0.0f)) * 7.0f);
          _5965 = exp2(log2(max((_5869 - (_5871 * _5865)), 0.0f)) * 7.0f);
          _5966 = exp2(log2(max((_5869 - (_5871 * _5864)), 0.0f)) * 7.0f);
          _5976 = _5964 * (((_5903.x + -1.0f) * 0.6f) + 1.0f);
          _5977 = _5965 * (((_5925.x + -1.0f) * 0.6f) + 1.0f);
          _5978 = _5966 * (((_5950.x + -1.0f) * 0.6f) + 1.0f);
          _5988 = _5964 * (((_5903.y + -1.0f) * 0.6f) + 1.0f);
          _5989 = _5965 * (((_5925.y + -1.0f) * 0.6f) + 1.0f);
          _5990 = _5966 * (((_5950.y + -1.0f) * 0.6f) + 1.0f);
          _6000 = _5964 * (((_5903.z + -1.0f) * 0.6f) + 1.0f);
          _6001 = _5965 * (((_5925.z + -1.0f) * 0.6f) + 1.0f);
          _6002 = _5966 * (((_5950.z + -1.0f) * 0.6f) + 1.0f);
          _6004 = max(dot(float3(_5976, _5977, _5978), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6009 = max(dot(float3(_5988, _5989, _5990), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6014 = max(dot(float3(_6000, _6001, _6002), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6019 = max(dot(float3(_5964, _5965, _5966), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6023 = dot(float3(_5903.x, _5925.x, _5950.x), float3((_5976 / _6004), (_5977 / _6004), (_5978 / _6004)));
          _6024 = dot(float3(_5903.y, _5925.y, _5950.y), float3((_5988 / _6009), (_5989 / _6009), (_5990 / _6009)));
          _6025 = dot(float3(_5903.z, _5925.z, _5950.z), float3((_6000 / _6014), (_6001 / _6014), (_6002 / _6014)));
          _38[0] = _6023;
          _38[1] = _6024;
          _38[2] = _6025;
          _38[3] = dot(float3(_5903.w, _5925.w, _5950.w), float3((_5964 / _6019), (_5965 / _6019), (_5966 / _6019)));
          _6031 = _cloudCirrusDensity;
          _6034 = max(0.01f, ((3.0f - _6031) * 20000.0f));
          _6038 = sqrt((_5836 * _5836) + (_5838 * _5838));
          if (!(_6038 > _6034)) {
            _6046 = (1.0f - cos((1.5707964f / _6034) * _6038));
          } else {
            _6046 = 1.0f;
          }
          _6047 = _6046 * _6031;
          _6048 = _cloudCirrusWeightR;
          _6050 = _cloudCirrusWeightG;
          _6051 = _cloudCirrusWeightB;
          _38[0] = ((_6023 * _6048) * _6047);
          _38[1] = ((_6047 * _6024) * _6050);
          _38[2] = ((_6047 * _6025) * _6051);
          _6076 = ((((sin(mad(_5850, -0.6f, (_5849 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5850, 0.8f, (_5849 * 0.6f)) * 3.03f)) + ((sin(_5849 * 1.5f) * 0.5f) * sin(_5850 * 1.5f))) * 1.6000001f) + 1.5f;
          _6079 = (int)(min(max(_6076, 0.0f), 2.0f));
          _6088 = _38[min((uint)(_6079), 3u)];
          _6091 = (((_38[min((uint)(((int)((int)(_6079) + (int)(1)) % (int)(3))), 3u)]) - _6088) * saturate(_6076 - ((float)((int)(_6079))))) + _6088;
          _6092 = _5840 + _140;
          _6093 = _5839 * _5839;
          _6095 = _5841 * _5841;
          _6096 = _6095 + _6093;
          _6098 = sqrt(_6096 + (_6092 * _6092));
          _6099 = _5839 / _6098;
          _6100 = _6092 / _6098;
          _6101 = _5841 / _6098;
          _6102 = _6098 - _5802;
          if (_6102 > 0.0f) {
            _6105 = dot(float3(_6099, _6100, _6101), float3(_71, _66, _73));
            _6107 = _sunDirection.x;
            _6108 = _sunDirection.y;
            _6109 = _sunDirection.z;
            _6112 = _atmosphereThickness;
            _6115 = min(max(_6102, 16.0f), (_6112 + -16.0f));
            _6123 = max(_6115, 0.0f);
            _6130 = (-0.0f - sqrt((_6123 + (_5802 * 2.0f)) * _6123)) / (_6123 + _5802);
            _6131 = (_6105 > _6130);
            if (_6131) {
              _6153 = ((exp2(log2(saturate((_6105 - _6130) / (1.0f - _6130))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6153 = ((exp2(log2(saturate((_6130 - _6105) / (_6130 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _6155 = (exp2(log2(saturate((_6115 + -16.0f) / (_6112 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _6163 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6155, _6153, ((1.0f - exp2(-1.1541561f - (dot(float3(_6099, _6100, _6101), float3(_6107, _6108, _6109)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6168 = _moonDirection.x;
            _6169 = _moonDirection.y;
            _6170 = _moonDirection.z;
            if (_6131) {
              _6193 = ((exp2(log2(saturate((_6105 - _6130) / (1.0f - _6130))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6193 = ((exp2(log2(saturate((_6130 - _6105) / (_6130 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _6199 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6155, _6193, ((1.0f - exp2(-1.1541561f - (dot(float3(_6099, _6100, _6101), float3(_6168, _6169, _6170)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6207 = _6163.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6208 = _6163.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6209 = _6163.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6210 = (_6199.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6211 = (_6199.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6212 = (_6199.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _6207 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6208 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6209 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6210 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6211 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6212 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _6214 = _moonDirection.x;
          _6215 = _moonDirection.y;
          _6216 = _moonDirection.z;
          _6218 = _sunDirection.x;
          _6219 = _sunDirection.y;
          _6220 = _sunDirection.z;
          _6221 = max(_6102, 0.01f);
          _6222 = -0.0f - _6221;
          _6224 = _rayleighScaledHeight;
          _6226 = _mieScaledHeight;
          _6231 = exp2((_6222 / _6224) * 1.442695f);
          _6232 = exp2((_6222 / _6226) * 1.442695f);
          _6234 = _viewPos.x;
          _6235 = _viewPos.z;
          _6236 = _5839 - _6234;
          _6237 = _5841 - _6235;
          _6240 = (_6236 * _6236) + (_6237 * _6237);
          _6241 = sqrt(_6240);
          _6243 = _cloudAltitude;
          _6247 = max(((_6241 * _6241) + -400000.0f), 0.0f) * 1e-06f;
          _6248 = _6243 - _6247;
          _6250 = _cloudAlpha;
          _6252 = _cloudDetailScale;
          _6253 = _6252 * 0.004f;
          _6254 = _cloudDetailRatio;
          _6255 = _cloudBaseScale;
          _6256 = _6255 * 0.0004f;
          _6257 = _cloudBaseContrast;
          _6259 = _cloudThickness;
          _6260 = _5840 + _5802;
          _6267 = (((-0.0f - _5802) - _6248) + sqrt(_6096 + (_6260 * _6260))) / _6259;
          if (!or((_6267 < 0.0f), (_6267 > 1.0f))) {
            _6274 = _cloudBaseDensity;
            _6279 = _cloudSeed;
            _6281 = _time.x;
            _6282 = _cloudFlow;
            _6283 = _cloudScrollMultiplier;
            _6287 = (((_6282 * 0.001f) * _6283) * _6281) + _6279;
            _6288 = _5840 - _6248;
            _6289 = _6256 * _5839;
            _6291 = _6256 * _5841;
            _6292 = (_6256 * _6288) - _6287;
            _6293 = _6255 * -0.0019999999f;
            _6294 = _6293 * _5845;
            _6295 = _6293 * _5846;
            _6302 = _6256 * _5845;
            _6303 = _6256 * _5846;
            _6306 = (_6302 * -0.9863413f) - (_6303 * 0.3600427f);
            _6309 = (_6302 * 0.3600427f) - (_6303 * 0.9863413f);
            _6323 = 1.0f - sqrt(saturate((1.0f - _6267) * 1.4285715f));
            _6325 = saturate(_6267 * 10.0f);  // [sem: expr_sat]
            _6329 = max((_6323 * 0.5f), ((_6323 * _6323) * _6323));
            _6330 = (_6257 * 10.0f) + 1.0f;
            _6331 = (saturate((_6274 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _6341 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6289 * 0.7f) + 0.37f) + _6306), (_6292 + 0.29f), (((_6291 * 0.7f) + 0.71f) + _6309)), 0.0f)).x) + -0.5f) + (_6331 / _6330)) * ((_6257 * 12.857142f) + 1.2857143f)) - _6329) * _6325;
            _6348 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6294 + _6289), _6292, (_6295 + _6291)), 0.0f)).x) + -0.5f) * _6330) + _6331) - _6329) * _6325;
            if (!and((_6341 <= 0.0f), (_6348 <= 0.0f))) {
              _6353 = _6253 * _5839;
              _6355 = _6253 * _5841;
              _6356 = _6253 / _6256;
              _6361 = (_6253 * _6288) - (_6356 * _6287);
              _6370 = saturate(max((_6241 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _6372 = 1.884f - (_6370 * 1.413f);
              _6373 = _6372 * _6253;
              _6374 = _6373 * _5839;
              _6376 = _6373 * _5841;
              _6380 = -1.2355001f - (_6370 * 0.7065f);
              _6381 = _6302 * _6380;
              _6382 = _6303 * _6380;
              _6390 = (_6373 * _6288) - ((_6287 * 4.355f) * _6356);
              _6397 = (saturate(_6267 * 4.0f) * 0.8f) + 0.2f;
              _6398 = _6306 * 1.4285715f;
              _6399 = _6309 * 1.4285715f;
              [branch]
              if (_6341 > 0.0f) {
                _6422 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6356 * _6398) + _6353), _6361, ((_6356 * _6399) + _6355)), 0.0f)).x)) * _6397) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6381 + (_6372 * _6398)) * _6356) + _6374), _6390, (((_6382 + (_6372 * _6399)) * _6356) + _6376)), 0.0f)).x));
              } else {
                _6422 = 0.0f;
              }
              _6423 = _6422 * _6254;
              _6430 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6356 * _6294) + _6353), _6361, ((_6356 * _6295) + _6355)), 0.0f)).x)) * _6254) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6381 + (_6372 * _6294)) * _6356) + _6374), _6390, (((_6382 + (_6372 * _6295)) * _6356) + _6376)), 0.0f)).x)) * _6397;
              _6441 = ((1.0f - ((1.0f - saturate((_6348 - _6430) / (1.0f - _6430))) * (1.0f - saturate((_6341 - _6423) / (1.0f - _6423))))) * _6250);
            } else {
              _6441 = 0.0f;
            }
          } else {
            _6441 = 0.0f;
          }
          _6442 = _cloudFadeRange;
          if (_6442 > 1e-05f) {
            _6445 = _cloudNear;
            _6453 = saturate((((1.0f - _6445) * _6241) / max(1e-05f, _6442)) + _6445);  // [sem: expr_sat]
          } else {
            _6453 = 1.0f;  // [sem: expr_sat]
          }
          _6456 = _cloudDensityVolumeInfo.x;
          _6458 = select(((uint)_6456 < (uint)17), _6456, 0);
          if (!or((_677 == 0), (_6458 == 0))) {
            _6463 = _cloudDensityVolumeInfo.y;
            _6465 = ((_6463 & 32) != 0);
            _6467 = 0.0f;
            _6468 = 0;
            while(true) {
              if ((uint)_6468 < (uint)_6458) {
                if (!((((int)((uint)(1) << _6468)) & _677) == 0)) {
                  _6477 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[0].x;
                  _6478 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[1].x;
                  _6479 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[2].x;
                  _6481 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[0].y;
                  _6482 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[1].y;
                  _6483 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[2].y;
                  _6485 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[0].z;
                  _6486 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[1].z;
                  _6487 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[2].z;
                  _6489 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[0].w;
                  _6490 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[1].w;
                  _6491 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6468]._relativeWorldToLocal)[2].w;
                  _6495 = mad(_6485, _5841, mad(_6481, _5840, (_6477 * _5839))) + _6489;
                  _6499 = mad(_6486, _5841, mad(_6482, _5840, (_6478 * _5839))) + _6490;
                  _6503 = mad(_6487, _5841, mad(_6483, _5840, (_6479 * _5839))) + _6491;
                  _6505 = abs(_6499);
                  _6511 = max((abs(_6495) + -0.5f), max((_6505 + -0.5f), (abs(_6503) + -0.5f)));
                  if (!(_6511 >= 0.0f)) {
                    _6515 = __3__37__0__0__g_cloudDensityVolumes[_6468]._shapeParameter.y;
                    _6518 = max((saturate(_6515) * 0.5f), 0.0001f);
                    _6521 = saturate((_6518 + _6511) / _6518);  // [sem: expr_sat]
                    _6526 = 1.0f - ((_6521 * _6521) * (3.0f - (_6521 * 2.0f)));
                    if (!(_6526 <= 0.0f)) {
                      bool __defer_6528_6554 = false;
                      if (!(_6465) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6495 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6499 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6503 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6468)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6528_6554 = true;
                      } else {
                        _6896 = _6467;
                      }
                      if (__defer_6528_6554) {
                        _6555 = __3__37__0__0__g_cloudDensityVolumes[_6468]._shapeParameter.x;
                        _6556 = __3__37__0__0__g_cloudDensityVolumes[_6468]._shapeParameter.z;
                        _6557 = __3__37__0__0__g_cloudDensityVolumes[_6468]._shapeParameter.w;
                        _6559 = __3__37__0__0__g_cloudDensityVolumes[_6468]._macroNoiseParameter.x;
                        _6560 = __3__37__0__0__g_cloudDensityVolumes[_6468]._macroNoiseParameter.y;
                        _6561 = __3__37__0__0__g_cloudDensityVolumes[_6468]._macroNoiseParameter.z;
                        _6562 = __3__37__0__0__g_cloudDensityVolumes[_6468]._macroNoiseParameter.w;
                        _6564 = __3__37__0__0__g_cloudDensityVolumes[_6468]._detailNoiseParameter.x;
                        _6565 = __3__37__0__0__g_cloudDensityVolumes[_6468]._detailNoiseParameter.y;
                        _6566 = __3__37__0__0__g_cloudDensityVolumes[_6468]._detailNoiseParameter.z;
                        _6567 = __3__37__0__0__g_cloudDensityVolumes[_6468]._detailNoiseParameter.w;
                        _6569 = __3__37__0__0__g_cloudDensityVolumes[_6468]._modeParameter.x;
                        _6570 = __3__37__0__0__g_cloudDensityVolumes[_6468]._modeParameter.y;
                        _6572 = __3__37__0__0__g_cloudDensityVolumes[_6468]._vortexParameter.x;
                        _6573 = __3__37__0__0__g_cloudDensityVolumes[_6468]._vortexParameter.y;
                        _6574 = __3__37__0__0__g_cloudDensityVolumes[_6468]._vortexParameter.z;
                        _6575 = __3__37__0__0__g_cloudDensityVolumes[_6468]._vortexParameter.w;
                        _6577 = __3__37__0__0__g_cloudDensityVolumes[_6468]._spiralParameter.x;
                        _6578 = __3__37__0__0__g_cloudDensityVolumes[_6468]._spiralParameter.y;
                        _6579 = __3__37__0__0__g_cloudDensityVolumes[_6468]._spiralParameter.z;
                        _6580 = __3__37__0__0__g_cloudDensityVolumes[_6468]._spiralParameter.w;
                        _6582 = __3__37__0__0__g_cloudDensityVolumes[_6468]._animationParameter.x;
                        _6583 = __3__37__0__0__g_cloudDensityVolumes[_6468]._animationParameter.y;
                        _6584 = __3__37__0__0__g_cloudDensityVolumes[_6468]._animationParameter.z;
                        _6585 = __3__37__0__0__g_cloudDensityVolumes[_6468]._animationParameter.w;
                        _6587 = __3__37__0__0__g_cloudDensityVolumes[_6468]._flowParameter.x;
                        _6588 = __3__37__0__0__g_cloudDensityVolumes[_6468]._flowParameter.y;
                        _6589 = __3__37__0__0__g_cloudDensityVolumes[_6468]._flowParameter.z;
                        _6591 = __3__37__0__0__g_cloudDensityVolumes[_6468]._tornadoParameter.x;
                        _6592 = __3__37__0__0__g_cloudDensityVolumes[_6468]._tornadoParameter.y;
                        _6593 = __3__37__0__0__g_cloudDensityVolumes[_6468]._tornadoParameter.z;
                        _6594 = __3__37__0__0__g_cloudDensityVolumes[_6468]._tornadoParameter.w;
                        bool __defer_6554_6631 = false;
                        if (_6465) {
                          __defer_6554_6631 = true;
                        } else {
                          _6600 = (max(_6560, 0.0f) * 0.5f) + (max(_6557, 0.0001f) - _6556);
                          if (_6569 == 1) {
                            _6622 = (((_6600 + 1.001f) + max(_6582, 0.0f)) + (max(_6575, 0.0f) * 0.5f));
                            _6623 = (1.0f / max(max(_6578, _6579), 0.0001f));
                          } else {
                            if (_6569 == 2) {
                              _6622 = ((_6600 + 0.001f) + max(max(_6591, _6592), 0.0001f));
                              _6623 = 0.0f;
                            } else {
                              _6622 = (_6600 + 1.001f);
                              _6623 = 1.0f;
                            }
                          }
                          _6624 = _6622 * 0.5f;
                          _6625 = _6623 * _6499;
                          if (_6624 > 0.0f) {
                            if (dot(float3(_6495, _6625, _6503), float3(_6495, _6625, _6503)) < (_6624 * _6624)) {
                              __defer_6554_6631 = true;
                            } else {
                              _6896 = _6467;
                            }
                          } else {
                            _6896 = _6467;
                          }
                        }
                        if (__defer_6554_6631) {
                          _6633 = _time.x;
                          _6638 = sqrt((_6503 * _6503) + (_6495 * _6495)) * 2.0f;
                          _6642 = saturate(1.0f - (_6638 / max(_6573, 0.0001f)));  // [sem: expr_sat]
                          _6643 = _6633 * _6585;
                          _6644 = (_6569 == 1);
                          _6645 = (_6569 == 2);
                          bool __defer_6631_6755 = false;
                          bool __defer_6631_6744 = false;
                          if (_6644) {
                            _6722 = exp2(log2(_6642) * max(_6580, 0.0001f));
                            _6724 = max(_6579, 0.0001f);
                            _6728 = _6499 / (((max(_6578, 0.0001f) - _6724) * _6722) + _6724);
                            _6735 = (((_6642 * _6642) * _6572) * ((_6638 * _6574) + _6499)) - (_6642 * _6643);
                            _6736 = sin(_6735);
                            _6737 = cos(_6735);
                            _6740 = (_6737 * _6495) - (_6736 * _6503);
                            _6743 = (_6737 * _6503) + (_6736 * _6495);
                            if (_6645) {
                              _6745 = 0.0f;
                              _6746 = 1.0f;
                              _6747 = _6722;
                              _6748 = _6642;
                              _6749 = _6740;
                              _6750 = _6728;
                              _6751 = _6743;
                              __defer_6631_6744 = true;
                            } else {
                              _6756 = _6722;
                              _6757 = _6740;
                              _6758 = _6728;
                              _6759 = _6743;
                              __defer_6631_6755 = true;
                            }
                          } else {
                            if (_6645) {
                              _6649 = saturate(_6499 + 0.5f);  // [sem: expr_sat]
                              _6655 = max(_6591, 0.0001f);
                              _6658 = ((max(_6592, 0.0001f) - _6655) * exp2(log2(_6649) * max(_6593, 0.0001f))) + _6655;
                              _6660 = atan(_6503 / _6495);
                              _6663 = (_6495 < 0.0f);
                              _6664 = (_6495 == 0.0f);
                              _6665 = (_6503 >= 0.0f);
                              _6666 = (_6503 < 0.0f);
                              _6676 = max(((float)((uint)((uint)(_6570)))), 1.0f);
                              _6677 = _6649 * _6574;
                              _6688 = _6658 * _6567;
                              _6690 = max((_6658 - _6688), 0.0f);
                              _6691 = _6638 - _6690;
                              _6692 = _6690 * (acos(min(max(cos(((((_6677 * -6.2831855f) - _6643) + select(and(_6664, _6665), 1.5707964f, select(and(_6664, _6666), -1.5707964f, select(and(_6663, _6666), (_6660 + -3.1415927f), select(and(_6663, _6665), (_6660 + 3.1415927f), _6660))))) * _6676) + _6577), -1.0f), 1.0f)) / _6676);
                              _6697 = _6638 - _6658;
                              _6706 = saturate(1.0f - (_6638 / _6658));  // [sem: expr_sat]
                              _6709 = ((_6706 + _6677) * _6572) - _6643;
                              _6710 = sin(_6709);
                              _6711 = cos(_6709);
                              _6745 = ((saturate(_6575) * (((-0.0f - _6697) - _6688) + sqrt((_6691 * _6691) + (_6692 * _6692)))) + _6697);
                              _6746 = _6658;
                              _6747 = 0.0f;
                              _6748 = _6706;
                              _6749 = ((_6711 * _6495) - (_6710 * _6503));
                              _6750 = _6499;
                              _6751 = ((_6711 * _6503) + (_6710 * _6495));
                              __defer_6631_6744 = true;
                            } else {
                              _6756 = 0.0f;
                              _6757 = _6495;
                              _6758 = _6499;
                              _6759 = _6503;
                              __defer_6631_6755 = true;
                            }
                          }
                          if (__defer_6631_6744) {
                            _6771 = _6746;
                            _6772 = _6747;
                            _6773 = _6748;
                            _6774 = _6749;
                            _6775 = _6750;
                            _6776 = _6751;
                            _6777 = max(_6745, ((_6505 * 2.0f) + -1.0f));
                          }
                          if (__defer_6631_6755) {
                            _6760 = _6757 * 2.0f;
                            _6761 = _6758 * 2.0f;
                            _6762 = _6759 * 2.0f;
                            _6771 = 1.0f;
                            _6772 = _6756;
                            _6773 = _6642;
                            _6774 = _6757;
                            _6775 = _6758;
                            _6776 = _6759;
                            _6777 = (sqrt(((_6761 * _6761) + (_6760 * _6760)) + (_6762 * _6762)) + -1.0f);
                          }
                          if (_6560 > 0.0f) {
                            _6780 = _6633 * _6583;
                            _6784 = max(_6559, 0.0001f);
                            _6802 = (_6777 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6780 * _6587) + _6561) + (_6784 * _6774)), (((_6780 * _6588) + _6562) + (_6784 * _6775)), (((_6780 * _6589) + _6566) + (_6784 * _6776))), 0.0f)).x) + -0.5f) * _6560));
                          } else {
                            _6802 = _6777;
                          }
                          if (and(_6644, (_6575 > 0.0f))) {
                            _6807 = atan(_6503 / _6495);
                            _6810 = (_6495 < 0.0f);
                            _6811 = (_6495 == 0.0f);
                            _6812 = (_6503 >= 0.0f);
                            _6813 = (_6503 < 0.0f);
                            _6835 = (_6802 - (((_6575 * 0.5f) * _6773) * cos(((((_6638 * _6574) - _6643) + select(and(_6811, _6812), 1.5707964f, select(and(_6811, _6813), -1.5707964f, select(and(_6810, _6813), (_6807 + -3.1415927f), select(and(_6810, _6812), (_6807 + 3.1415927f), _6807))))) * max(((float)((uint)((uint)(_6570)))), 1.0f)) + _6577)));
                          } else {
                            _6835 = _6802;
                          }
                          if (and(_6645, (_6594 > 0.0f))) {
                            _6843 = max(_6835, ((_6771 * _6594) - _6638));
                          } else {
                            _6843 = _6835;
                          }
                          _6845 = max(_6557, 0.0001f);
                          _6851 = saturate((((_6556 - (_6772 * _6582)) + _6843) + _6845) / (_6845 * 2.0f));  // [sem: expr_sat]
                          _6856 = 1.0f - ((_6851 * _6851) * (3.0f - (_6851 * 2.0f)));
                          if (!or((_6856 >= 1.0f), or((_6565 <= 0.0f), (_6856 <= 0.0f)))) {
                            _6863 = _6633 * _6584;
                            _6867 = max(_6564, 0.0001f);
                            _6891 = saturate(_6856 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6863 * _6587) + _6561) + (_6867 * _6774)), (((_6863 * _6588) + _6562) + (_6867 * _6775)), (((_6863 * _6589) + _6566) + (_6867 * _6776))), 0.0f)).x) * _6565) * saturate(1.0f - abs((_6856 * 2.0f) + -1.0f))));
                          } else {
                            _6891 = _6856;  // [sem: expr_sat]
                          }
                          _6896 = (((_6526 * _6555) * _6891) + _6467);
                        }
                      }
                    } else {
                      _6896 = _6467;
                    }
                  } else {
                    _6896 = _6467;
                  }
                } else {
                  _6896 = _6467;
                }
                _6897 = (int)(_6468) + (int)(1);
                if ((uint)_6897 < (uint)16) {
                  _6467 = _6896;
                  _6468 = _6897;
                  continue;
                } else {
                  _6900 = _6896;
                }
              } else {
                _6900 = _6467;
              }
              break;
              break;
            }
            _6903 = saturate(_6900);  // [sem: _6900_sat]
          } else {
            _6903 = 0.0f;  // [sem: _6900_sat]
          }
          _6906 = _viewPos.y;
          _6907 = _5840 - _6906;
          _6910 = sqrt(_6240 + (_6907 * _6907));
          _6914 = _heightFogScale;
          _6916 = max(1e-06f, (_6914 * 0.0025f));
          _6917 = _6916 * _5845;
          _6918 = _6916 * _5846;
          _6919 = _6916 * _5839;
          _6920 = _6916 * _5840;
          _6921 = _6916 * _5841;
          _6942 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6919 * 6.393882f) - (_6917 * 1.871f)), (_6920 * 6.393882f), ((_6921 * 6.393882f) - (_6918 * 1.871f))), 0.0f);
          _6948 = _heightFogNoiseRange_reserved.x;
          _6950 = saturate(1.0f - _6948);  // [sem: expr_sat]
          _6955 = _heightFogBaseline;
          _6958 = _heightFogFalloff;
          _6963 = _heightFogDensity;
          _6967 = (((saturate(_6910 * 0.0078125f) * 2.0f) * exp2((_6958 * -0.14426951f) * max(0.001f, (_6221 - _6955)))) * ((((1.0f - _6950) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6919 * 0.5127f) - _6917), (_6920 * 0.5127f), ((_6921 * 0.5127f) - _6918)), 0.0f)).x))) * (((0.5f - _6942.x) * saturate((_6910 + -300.0f) * 0.0025f)) + _6942.x)) + _6950)) * _6963;
          _6968 = _5840 - _6243;
          _6970 = (_6968 + _6247) / _6259;
          _6973 = or((_6219 > 0.0f), (_6219 > _6215));
          _6974 = select(_6973, _6218, _6214);
          _6975 = select(_6973, _6219, _6215);
          _6976 = select(_6973, _6220, _6216);
          _6977 = (_6975 > 0.0f);
          _6986 = ((0.5f - (((float)((int)((int)((int)(uint)(_6977)) - (int)((int)(uint)((int)(_6975 < 0.0f)))))) * 0.5f)) * _6259) + _6248;
          if (_5840 < _6248) {
            _6989 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6974, _6975, _6976));
            _6995 = select((abs(_6989) < 1e-08f), 1e+08f, ((_6986 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5839, _5840, _5841))) / _6989));
            _7001 = ((_6995 * _6974) + _5839);
            _7002 = _6986;
            _7003 = ((_6995 * _6976) + _5841);
          } else {
            _7001 = _5839;
            _7002 = _5840;
            _7003 = _5841;
          }
          _7016 = _cloudScatteringCoefficient;
          _7017 = _distanceScale;
          _7018 = _7016 / _7017;
          _7023 = abs(_6975);
          _7025 = saturate(_7023 * 4.0f);  // [sem: expr_sat]
          _7027 = (_7025 * _7025) * exp2(((_7017 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_7001 - _6234) * 5e-05f) + 0.5f), ((_7002 - _6243) / _6259), (((_7003 - _6235) * 5e-05f) + 0.5f)), 0.0f)).x)) * _7018);
          _7033 = ((1.0f - _7027) * saturate((_6968 - _6259) * 0.1f)) + _7027;
          _7036 = -0.0f - _7018;
          _7037 = (log2(_7033) * 0.6931472f) / _7036;
          _7041 = (log2(max(_7033, 0.5f)) * 0.6931472f) / _7036;
          bool __branch_chain_7000;
          if (and((_6970 >= 0.0f), (_6970 <= 1.0f))) {
            _7048 = 16;
            __branch_chain_7000 = true;
          } else {
            if (_6903 > 0.001f) {
              _7048 = 8;
              __branch_chain_7000 = true;
            } else {
              _9511 = _7037;
              _9512 = _7041;
              __branch_chain_7000 = false;
            }
          }
          if (__branch_chain_7000) {
            if (saturate(_6903 + (_6453 * _6441)) > 0.001f) {
              _7052 = _cloudDensityVolumeInfo.y;
              if (or((!(_6903 > 0.001f)), ((_7048 & _7052) == 0))) {
                _7146 = (_5840 - _6248) / _6259;
                if (and(and((_7146 >= 0.0f), (_7146 <= 1.0f)), (_7023 > 0.001f))) {
                  _7161 = min(300.0f, (((_6248 - _5840) + select(_6977, _6259, 0.0f)) / _6975));
                } else {
                  _7161 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6456)) + (uint)(-1))) > (uint)15)) {
                  if ((_7052 & 1) == 0) {
                    _7366 = 0.0f;
                    _7367 = 3.4028235e+38f;
                    _7368 = ((int)((uint)((uint)(1) << (_6456 & 31)) + (uint)(-1)));
                  } else {
                    _7173 = 0;
                    _7174 = 3.4028235e+38f;
                    _7175 = 0.0f;
                    _7176 = 0;
                    while(true) {
                      if ((uint)_7173 < (uint)_6456) {
                        _7181 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[0].x;
                        _7182 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[1].x;
                        _7183 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[2].x;
                        _7185 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[0].y;
                        _7186 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[1].y;
                        _7187 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[2].y;
                        _7189 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[0].z;
                        _7190 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[1].z;
                        _7191 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[2].z;
                        _7193 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[0].w;
                        _7194 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[1].w;
                        _7195 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7173]._relativeWorldToLocal)[2].w;
                        _7199 = mad(_7189, _5841, mad(_7185, _5840, (_7181 * _5839))) + _7193;
                        _7203 = mad(_7190, _5841, mad(_7186, _5840, (_7182 * _5839))) + _7194;
                        _7207 = mad(_7191, _5841, mad(_7187, _5840, (_7183 * _5839))) + _7195;
                        _7210 = mad(_7189, _6976, mad(_7185, _6975, (_7181 * _6974)));
                        _7213 = mad(_7190, _6976, mad(_7186, _6975, (_7182 * _6974)));
                        _7216 = mad(_7191, _6976, mad(_7187, _6975, (_7183 * _6974)));
                        _7217 = abs(_7210);
                        bool __defer_7178_7222 = false;
                        if (!(_7217 < 1e-06f) || !(abs(_7199) > 0.5f)) {
                          __defer_7178_7222 = true;
                        } else {
                          _7356 = _7174;
                          _7357 = _7175;
                          _7358 = _7176;
                        }
                        if (__defer_7178_7222) {
                          _7223 = abs(_7213);
                          bool __defer_7222_7228 = false;
                          if (!(_7223 < 1e-06f) || !(abs(_7203) > 0.5f)) {
                            __defer_7222_7228 = true;
                          } else {
                            _7356 = _7174;
                            _7357 = _7175;
                            _7358 = _7176;
                          }
                          if (__defer_7222_7228) {
                            _7229 = abs(_7216);
                            bool __defer_7228_7234 = false;
                            if (!(_7229 < 1e-06f) || !(abs(_7207) > 0.5f)) {
                              __defer_7228_7234 = true;
                            } else {
                              _7356 = _7174;
                              _7357 = _7175;
                              _7358 = _7176;
                            }
                            if (__defer_7228_7234) {
                              _7244 = max(_7217, 1e-06f) * select((_7210 < 0.0f), -1.0f, 1.0f);
                              _7245 = max(_7223, 1e-06f) * select((_7213 < 0.0f), -1.0f, 1.0f);
                              _7246 = max(_7229, 1e-06f) * select((_7216 < 0.0f), -1.0f, 1.0f);
                              _7250 = (-0.5f - _7199) / _7244;
                              _7251 = (-0.5f - _7203) / _7245;
                              _7252 = (-0.5f - _7207) / _7246;
                              _7256 = (0.5f - _7199) / _7244;
                              _7257 = (0.5f - _7203) / _7245;
                              _7258 = (0.5f - _7207) / _7246;
                              _7269 = max(max(max(min(_7250, _7256), min(_7251, _7257)), min(_7252, _7258)), 0.0f);
                              _7270 = min(min(min(max(_7250, _7256), max(_7251, _7257)), max(_7252, _7258)), 3.4028235e+38f);
                              if (!(_7270 < _7269)) {
                                _7274 = __3__37__0__0__g_cloudDensityVolumes[_7173]._shapeParameter.z;
                                _7275 = __3__37__0__0__g_cloudDensityVolumes[_7173]._shapeParameter.w;
                                _7277 = __3__37__0__0__g_cloudDensityVolumes[_7173]._macroNoiseParameter.y;
                                _7279 = __3__37__0__0__g_cloudDensityVolumes[_7173]._modeParameter.x;
                                _7282 = __3__37__0__0__g_cloudDensityVolumes[_7173]._tornadoParameter.x;
                                _7283 = __3__37__0__0__g_cloudDensityVolumes[_7173]._tornadoParameter.y;
                                _7288 = (max(_7277, 0.0f) * 0.5f) + (max(_7275, 0.0001f) - _7274);
                                if (_7279 == 1) {
                                  _7293 = __3__37__0__0__g_cloudDensityVolumes[_7173]._animationParameter.x;
                                  _7294 = __3__37__0__0__g_cloudDensityVolumes[_7173]._spiralParameter.z;
                                  _7295 = __3__37__0__0__g_cloudDensityVolumes[_7173]._spiralParameter.y;
                                  _7297 = __3__37__0__0__g_cloudDensityVolumes[_7173]._vortexParameter.w;
                                  _7316 = (((_7288 + 1.001f) + max(_7293, 0.0f)) + (max(_7297, 0.0f) * 0.5f));
                                  _7317 = (1.0f / max(max(_7295, _7294), 0.0001f));
                                } else {
                                  if (_7279 == 2) {
                                    _7316 = ((_7288 + 0.001f) + max(max(_7282, _7283), 0.0001f));
                                    _7317 = 0.0f;
                                  } else {
                                    _7316 = (_7288 + 1.001f);
                                    _7317 = 1.0f;
                                  }
                                }
                                _7318 = _7316 * 0.5f;
                                if (!(_7318 <= 0.0f)) {
                                  _7321 = _7317 * _7203;
                                  _7322 = _7317 * _7213;
                                  _7323 = dot(float3(_7210, _7322, _7216), float3(_7210, _7322, _7216));
                                  _7326 = dot(float3(_7199, _7321, _7207), float3(_7199, _7321, _7207)) - (_7318 * _7318);
                                  bool __defer_7320_7346 = false;
                                  if (_7323 < 1e-12f) {
                                    _7347 = (_7326 < 0.0f);
                                    _7348 = _7269;
                                    _7349 = _7270;
                                    __defer_7320_7346 = true;
                                  } else {
                                    _7331 = dot(float3(_7199, _7321, _7207), float3(_7210, _7322, _7216));
                                    _7334 = (_7331 * _7331) - (_7326 * _7323);
                                    if (!(_7334 < 0.0f)) {
                                      _7337 = sqrt(_7334);
                                      _7341 = max(_7269, (((-0.0f - _7331) - _7337) / _7323));
                                      _7344 = min(_7270, ((_7337 - _7331) / _7323));
                                      _7347 = (_7344 >= _7341);
                                      _7348 = _7341;
                                      _7349 = _7344;
                                      __defer_7320_7346 = true;
                                    } else {
                                      _7356 = _7174;
                                      _7357 = _7175;
                                      _7358 = _7176;
                                    }
                                  }
                                  if (__defer_7320_7346) {
                                    if (_7347) {
                                      _7356 = min(_7174, _7348);
                                      _7357 = max(_7175, _7349);
                                      _7358 = ((int)(_7176) | (int)((int)((uint)(1) << _7173)));
                                    } else {
                                      _7356 = _7174;
                                      _7357 = _7175;
                                      _7358 = _7176;
                                    }
                                  }
                                } else {
                                  _7356 = _7174;
                                  _7357 = _7175;
                                  _7358 = _7176;
                                }
                              } else {
                                _7356 = _7174;
                                _7357 = _7175;
                                _7358 = _7176;
                              }
                            }
                          }
                        }
                        _7359 = (int)(_7173) + (int)(1);
                        if ((uint)_7359 < (uint)16) {
                          _7173 = _7359;
                          _7174 = _7356;
                          _7175 = _7357;
                          _7176 = _7358;
                          continue;
                        } else {
                          _7362 = _7356;
                          _7363 = _7357;
                          _7364 = _7358;
                        }
                      } else {
                        _7362 = _7174;
                        _7363 = _7175;
                        _7364 = _7176;
                      }
                      _7366 = _7362;
                      _7367 = _7363;
                      _7368 = _7364;
                      break;
                    }
                  }
                } else {
                  _7366 = 3.4028235e+38f;
                  _7367 = 0.0f;
                  _7368 = 0;
                }
                _7369 = _7161 * 0.2f;
                _7373 = _7161 * 0.1f;
                _7381 = _climateTextureSize.x;
                _7382 = _climateTextureSize.y;
                _7385 = (float)((int)((int)(_7381) >> 1));
                _7386 = (float)((int)((int)(_7382) >> 1));
                _7387 = _climateTextureOnePixelMeter.x;
                _7388 = _climateTextureOnePixelMeter.y;
                _7393 = (float)((int)(_7381));
                _7394 = (float)((int)(_7382));
                _7403 = 0.0f;
                _7404 = _7369;
                _7405 = (_7369 * _6974);
                _7406 = (_7369 * _6975);
                _7407 = (_7369 * _6976);
                _7408 = _7373;
                _7409 = ((_7373 * _6974) + _5839);
                _7410 = ((_7373 * _6975) + _5840);
                _7411 = ((_7373 * _6976) + _5841);
                _7412 = 0;
                while(true) {
                  _7416 = select(and((_7408 >= _7366), (_7408 <= _7367)), _7368, 0);
                  _7417 = _7410 + _5802;
                  _7421 = (_7411 * _7411) + (_7409 * _7409);
                  _7425 = _earthRadius;
                  _7426 = -0.0f - _7425;
                  _7427 = sqrt(_7421 + (_7417 * _7417)) - _7425;
                  _7429 = _viewPos.x;
                  _7430 = _viewPos.z;
                  _7431 = _7409 - _7429;
                  _7432 = _7411 - _7430;
                  _7436 = sqrt((_7431 * _7431) + (_7432 * _7432));
                  _7438 = _cloudAltitude;
                  _7442 = max(((_7436 * _7436) + -400000.0f), 0.0f) * 1e-06f;
                  _7446 = _cloudThickness;
                  _7447 = ((_7427 - _7438) + _7442) / _7446;
                  _7448 = (_7416 == 0);
                  bool __defer_7402_8144 = false;
                  bool __defer_7402_7461 = false;
                  if (!(_7448) || ((_7448) && (!(or((_7447 < 0.0f), (_7447 > 1.0f)))))) {
                    __defer_7402_7461 = true;
                  } else {
                    bool __branch_chain_7453;
                    if (!and((_7408 > _7367), (_7427 > (_7446 + _7438)))) {
                      _8145 = _7403;
                      __branch_chain_7453 = true;
                    } else {
                      if (!(dot(float3(_7409, _7417, _7411), float3(_6974, _6975, _6976)) >= 0.0f)) {
                        _8145 = _7403;
                        __branch_chain_7453 = true;
                      } else {
                        _8157 = _7403;
                        __branch_chain_7453 = false;
                      }
                    }
                    if (__branch_chain_7453) {
                      __defer_7402_8144 = true;
                    }
                  }
                  if (__defer_7402_7461) {
                    _7462 = _7438 - _7442;
                    _7464 = _cloudAlpha;
                    _7466 = _cloudDetailScale;
                    _7467 = _7466 * 0.004f;
                    _7468 = _cloudDetailRatio;
                    _7469 = _cloudBaseScale;
                    _7470 = _7469 * 0.0004f;
                    _7471 = _cloudBaseContrast;
                    _7472 = _7425 + _7410;
                    _7478 = ((_7426 - _7462) + sqrt(_7421 + (_7472 * _7472))) / _7446;
                    if (!or((_7478 < 0.0f), (_7478 > 1.0f))) {
                      _7485 = _cloudBaseDensity;
                      _7491 = _cloudSeed;
                      _7493 = _time.x;
                      _7494 = _cloudFlow;
                      _7495 = _cloudScrollMultiplier;
                      _7499 = (((_7495 * 0.001f) * _7494) * _7493) + _7491;
                      _7500 = _7410 - _7462;
                      _7501 = _7470 * _7409;
                      _7503 = _7470 * _7411;
                      _7504 = (_7470 * _7500) - _7499;
                      _7506 = _cloudScroll.x;
                      _7507 = _cloudScroll.y;
                      _7508 = _7469 * -0.0019999999f;
                      _7509 = _7506 * _7508;
                      _7510 = _7507 * _7508;
                      _7517 = _7506 * _7470;
                      _7518 = _7507 * _7470;
                      _7521 = (_7517 * -0.9863413f) - (_7518 * 0.3600427f);
                      _7524 = (_7517 * 0.3600427f) - (_7518 * 0.9863413f);
                      _7538 = 1.0f - sqrt(saturate((1.0f - _7478) * 1.4285715f));
                      _7540 = saturate(_7478 * 10.0f);  // [sem: expr_sat]
                      _7544 = max((_7538 * 0.5f), ((_7538 * _7538) * _7538));
                      _7545 = (_7471 * 10.0f) + 1.0f;
                      _7547 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_7385 + (_5839 / _7387)) / _7393), (1.0f - ((_7386 + (_5841 / _7388)) / _7394))), 0.0f))).x) + -1.55f) + (saturate((_7485 * 0.5f) + 0.175f) * 3.0f);
                      _7557 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7501 * 0.7f) + 0.37f) + _7521), (_7504 + 0.29f), (((_7503 * 0.7f) + 0.71f) + _7524)), 0.0f)).x) + -0.5f) + (_7547 / _7545)) * ((_7471 * 12.857142f) + 1.2857143f)) - _7544) * _7540;
                      _7564 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7509 + _7501), _7504, (_7510 + _7503)), 0.0f)).x) + -0.5f) * _7545) + _7547) - _7544) * _7540;
                      if (!and((_7557 <= 0.0f), (_7564 <= 0.0f))) {
                        _7569 = _7467 * _7409;
                        _7571 = _7467 * _7411;
                        _7572 = _7467 / _7470;
                        _7577 = (_7467 * _7500) - (_7572 * _7499);
                        _7586 = saturate(max((_7436 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7588 = 1.884f - (_7586 * 1.413f);
                        _7589 = _7588 * _7467;
                        _7590 = _7589 * _7409;
                        _7592 = _7589 * _7411;
                        _7596 = -1.2355001f - (_7586 * 0.7065f);
                        _7597 = _7517 * _7596;
                        _7598 = _7518 * _7596;
                        _7606 = (_7589 * _7500) - ((_7499 * 4.355f) * _7572);
                        _7614 = (saturate(_7478 * 4.0f) * 0.8f) + 0.2f;
                        _7615 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7597 + (_7588 * _7509)) * _7572) + _7590), _7606, (((_7598 + (_7588 * _7510)) * _7572) + _7592)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7572 * _7509) + _7569), _7577, ((_7572 * _7510) + _7571)), 0.0f)).x))) * _7614;
                        _7616 = _7521 * 1.4285715f;
                        _7617 = _7524 * 1.4285715f;
                        [branch]
                        if (_7557 > 0.0f) {
                          _7640 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7572 * _7616) + _7569), _7577, ((_7572 * _7617) + _7571)), 0.0f)).x)) * _7614) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7597 + (_7588 * _7616)) * _7572) + _7590), _7606, (((_7598 + (_7588 * _7617)) * _7572) + _7592)), 0.0f)).x));
                        } else {
                          _7640 = 0.0f;
                        }
                        _7643 = ((_7586 * 0.4f) + 0.1f) * _7468;
                        _7644 = _7640 * _7643;
                        _7649 = _7615 * _7643;
                        _7654 = _7640 * _7468;
                        _7659 = _7615 * _7468;
                        _7675 = ((1.0f - ((1.0f - saturate((_7564 - _7649) / (1.0f - _7649))) * (1.0f - saturate((_7557 - _7644) / (1.0f - _7644))))) * _7464);
                        _7676 = ((1.0f - ((1.0f - saturate((_7564 - _7659) / (1.0f - _7659))) * (1.0f - saturate((_7557 - _7654) / (1.0f - _7654))))) * _7464);
                      } else {
                        _7675 = 0.0f;
                        _7676 = 0.0f;
                      }
                    } else {
                      _7675 = 0.0f;
                      _7676 = 0.0f;
                    }
                    _7678 = _cloudDensityVolumeInfo.x;
                    _7680 = select(((uint)_7678 < (uint)17), _7678, 0);
                    if (!or(_7448, (_7680 == 0))) {
                      _7684 = _cloudDensityVolumeInfo.y;
                      _7686 = ((_7684 & 32) != 0);
                      _7688 = 0.0f;
                      _7689 = 0;
                      while(true) {
                        if ((uint)_7689 < (uint)_7680) {
                          if (!((((int)((uint)(1) << _7689)) & _7416) == 0)) {
                            _7698 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[0].x;
                            _7699 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[1].x;
                            _7700 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[2].x;
                            _7702 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[0].y;
                            _7703 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[1].y;
                            _7704 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[2].y;
                            _7706 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[0].z;
                            _7707 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[1].z;
                            _7708 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[2].z;
                            _7710 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[0].w;
                            _7711 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[1].w;
                            _7712 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7689]._relativeWorldToLocal)[2].w;
                            _7716 = mad(_7706, _7411, mad(_7702, _7410, (_7698 * _7409))) + _7710;
                            _7720 = mad(_7707, _7411, mad(_7703, _7410, (_7699 * _7409))) + _7711;
                            _7724 = mad(_7708, _7411, mad(_7704, _7410, (_7700 * _7409))) + _7712;
                            _7726 = abs(_7720);
                            _7732 = max((abs(_7716) + -0.5f), max((_7726 + -0.5f), (abs(_7724) + -0.5f)));
                            if (!(_7732 >= 0.0f)) {
                              _7736 = __3__37__0__0__g_cloudDensityVolumes[_7689]._shapeParameter.y;
                              _7739 = max((saturate(_7736) * 0.5f), 0.0001f);
                              _7742 = saturate((_7739 + _7732) / _7739);  // [sem: expr_sat]
                              _7747 = 1.0f - ((_7742 * _7742) * (3.0f - (_7742 * 2.0f)));
                              if (!(_7747 <= 0.0f)) {
                                bool __defer_7749_7775 = false;
                                if (!(_7686) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7716 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7720 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7724 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7689)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7749_7775 = true;
                                } else {
                                  _8118 = _7688;
                                }
                                if (__defer_7749_7775) {
                                  _7776 = __3__37__0__0__g_cloudDensityVolumes[_7689]._shapeParameter.x;
                                  _7777 = __3__37__0__0__g_cloudDensityVolumes[_7689]._shapeParameter.z;
                                  _7778 = __3__37__0__0__g_cloudDensityVolumes[_7689]._shapeParameter.w;
                                  _7780 = __3__37__0__0__g_cloudDensityVolumes[_7689]._macroNoiseParameter.x;
                                  _7781 = __3__37__0__0__g_cloudDensityVolumes[_7689]._macroNoiseParameter.y;
                                  _7782 = __3__37__0__0__g_cloudDensityVolumes[_7689]._macroNoiseParameter.z;
                                  _7783 = __3__37__0__0__g_cloudDensityVolumes[_7689]._macroNoiseParameter.w;
                                  _7785 = __3__37__0__0__g_cloudDensityVolumes[_7689]._detailNoiseParameter.x;
                                  _7786 = __3__37__0__0__g_cloudDensityVolumes[_7689]._detailNoiseParameter.y;
                                  _7787 = __3__37__0__0__g_cloudDensityVolumes[_7689]._detailNoiseParameter.z;
                                  _7788 = __3__37__0__0__g_cloudDensityVolumes[_7689]._detailNoiseParameter.w;
                                  _7790 = __3__37__0__0__g_cloudDensityVolumes[_7689]._modeParameter.x;
                                  _7791 = __3__37__0__0__g_cloudDensityVolumes[_7689]._modeParameter.y;
                                  _7793 = __3__37__0__0__g_cloudDensityVolumes[_7689]._vortexParameter.x;
                                  _7794 = __3__37__0__0__g_cloudDensityVolumes[_7689]._vortexParameter.y;
                                  _7795 = __3__37__0__0__g_cloudDensityVolumes[_7689]._vortexParameter.z;
                                  _7796 = __3__37__0__0__g_cloudDensityVolumes[_7689]._vortexParameter.w;
                                  _7798 = __3__37__0__0__g_cloudDensityVolumes[_7689]._spiralParameter.x;
                                  _7799 = __3__37__0__0__g_cloudDensityVolumes[_7689]._spiralParameter.y;
                                  _7800 = __3__37__0__0__g_cloudDensityVolumes[_7689]._spiralParameter.z;
                                  _7801 = __3__37__0__0__g_cloudDensityVolumes[_7689]._spiralParameter.w;
                                  _7803 = __3__37__0__0__g_cloudDensityVolumes[_7689]._animationParameter.x;
                                  _7804 = __3__37__0__0__g_cloudDensityVolumes[_7689]._animationParameter.y;
                                  _7805 = __3__37__0__0__g_cloudDensityVolumes[_7689]._animationParameter.z;
                                  _7806 = __3__37__0__0__g_cloudDensityVolumes[_7689]._animationParameter.w;
                                  _7808 = __3__37__0__0__g_cloudDensityVolumes[_7689]._flowParameter.x;
                                  _7809 = __3__37__0__0__g_cloudDensityVolumes[_7689]._flowParameter.y;
                                  _7810 = __3__37__0__0__g_cloudDensityVolumes[_7689]._flowParameter.z;
                                  _7812 = __3__37__0__0__g_cloudDensityVolumes[_7689]._tornadoParameter.x;
                                  _7813 = __3__37__0__0__g_cloudDensityVolumes[_7689]._tornadoParameter.y;
                                  _7814 = __3__37__0__0__g_cloudDensityVolumes[_7689]._tornadoParameter.z;
                                  _7815 = __3__37__0__0__g_cloudDensityVolumes[_7689]._tornadoParameter.w;
                                  bool __defer_7775_7852 = false;
                                  if (_7686) {
                                    __defer_7775_7852 = true;
                                  } else {
                                    _7821 = (max(_7781, 0.0f) * 0.5f) + (max(_7778, 0.0001f) - _7777);
                                    if (_7790 == 1) {
                                      _7843 = (((_7821 + 1.001f) + max(_7803, 0.0f)) + (max(_7796, 0.0f) * 0.5f));
                                      _7844 = (1.0f / max(max(_7799, _7800), 0.0001f));
                                    } else {
                                      if (_7790 == 2) {
                                        _7843 = ((_7821 + 0.001f) + max(max(_7812, _7813), 0.0001f));
                                        _7844 = 0.0f;
                                      } else {
                                        _7843 = (_7821 + 1.001f);
                                        _7844 = 1.0f;
                                      }
                                    }
                                    _7845 = _7843 * 0.5f;
                                    _7846 = _7844 * _7720;
                                    if (_7845 > 0.0f) {
                                      if (dot(float3(_7716, _7846, _7724), float3(_7716, _7846, _7724)) < (_7845 * _7845)) {
                                        __defer_7775_7852 = true;
                                      } else {
                                        _8118 = _7688;
                                      }
                                    } else {
                                      _8118 = _7688;
                                    }
                                  }
                                  if (__defer_7775_7852) {
                                    _7854 = _time.x;
                                    _7859 = sqrt((_7724 * _7724) + (_7716 * _7716)) * 2.0f;
                                    _7863 = saturate(1.0f - (_7859 / max(_7794, 0.0001f)));  // [sem: expr_sat]
                                    _7864 = _7854 * _7806;
                                    _7865 = (_7790 == 1);
                                    _7866 = (_7790 == 2);
                                    bool __defer_7852_7976 = false;
                                    bool __defer_7852_7965 = false;
                                    if (_7865) {
                                      _7943 = exp2(log2(_7863) * max(_7801, 0.0001f));
                                      _7945 = max(_7800, 0.0001f);
                                      _7949 = _7720 / (((max(_7799, 0.0001f) - _7945) * _7943) + _7945);
                                      _7956 = (((_7863 * _7863) * _7793) * ((_7859 * _7795) + _7720)) - (_7863 * _7864);
                                      _7957 = sin(_7956);
                                      _7958 = cos(_7956);
                                      _7961 = (_7958 * _7716) - (_7957 * _7724);
                                      _7964 = (_7958 * _7724) + (_7957 * _7716);
                                      if (_7866) {
                                        _7966 = 0.0f;
                                        _7967 = 1.0f;
                                        _7968 = _7943;
                                        _7969 = _7863;
                                        _7970 = _7961;
                                        _7971 = _7949;
                                        _7972 = _7964;
                                        __defer_7852_7965 = true;
                                      } else {
                                        _7977 = _7943;
                                        _7978 = _7961;
                                        _7979 = _7949;
                                        _7980 = _7964;
                                        __defer_7852_7976 = true;
                                      }
                                    } else {
                                      if (_7866) {
                                        _7870 = saturate(_7720 + 0.5f);  // [sem: expr_sat]
                                        _7876 = max(_7812, 0.0001f);
                                        _7879 = ((max(_7813, 0.0001f) - _7876) * exp2(log2(_7870) * max(_7814, 0.0001f))) + _7876;
                                        _7881 = atan(_7724 / _7716);
                                        _7884 = (_7716 < 0.0f);
                                        _7885 = (_7716 == 0.0f);
                                        _7886 = (_7724 >= 0.0f);
                                        _7887 = (_7724 < 0.0f);
                                        _7897 = max(((float)((uint)((uint)(_7791)))), 1.0f);
                                        _7898 = _7870 * _7795;
                                        _7909 = _7879 * _7788;
                                        _7911 = max((_7879 - _7909), 0.0f);
                                        _7912 = _7859 - _7911;
                                        _7913 = _7911 * (acos(min(max(cos(((((_7898 * -6.2831855f) - _7864) + select(and(_7885, _7886), 1.5707964f, select(and(_7885, _7887), -1.5707964f, select(and(_7884, _7887), (_7881 + -3.1415927f), select(and(_7884, _7886), (_7881 + 3.1415927f), _7881))))) * _7897) + _7798), -1.0f), 1.0f)) / _7897);
                                        _7918 = _7859 - _7879;
                                        _7927 = saturate(1.0f - (_7859 / _7879));  // [sem: expr_sat]
                                        _7930 = ((_7927 + _7898) * _7793) - _7864;
                                        _7931 = sin(_7930);
                                        _7932 = cos(_7930);
                                        _7966 = ((saturate(_7796) * (((-0.0f - _7918) - _7909) + sqrt((_7912 * _7912) + (_7913 * _7913)))) + _7918);
                                        _7967 = _7879;
                                        _7968 = 0.0f;
                                        _7969 = _7927;
                                        _7970 = ((_7932 * _7716) - (_7931 * _7724));
                                        _7971 = _7720;
                                        _7972 = ((_7932 * _7724) + (_7931 * _7716));
                                        __defer_7852_7965 = true;
                                      } else {
                                        _7977 = 0.0f;
                                        _7978 = _7716;
                                        _7979 = _7720;
                                        _7980 = _7724;
                                        __defer_7852_7976 = true;
                                      }
                                    }
                                    if (__defer_7852_7965) {
                                      _7992 = _7967;
                                      _7993 = _7968;
                                      _7994 = _7969;
                                      _7995 = _7970;
                                      _7996 = _7971;
                                      _7997 = _7972;
                                      _7998 = max(_7966, ((_7726 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7852_7976) {
                                      _7981 = _7978 * 2.0f;
                                      _7982 = _7979 * 2.0f;
                                      _7983 = _7980 * 2.0f;
                                      _7992 = 1.0f;
                                      _7993 = _7977;
                                      _7994 = _7863;
                                      _7995 = _7978;
                                      _7996 = _7979;
                                      _7997 = _7980;
                                      _7998 = (sqrt(((_7982 * _7982) + (_7981 * _7981)) + (_7983 * _7983)) + -1.0f);
                                    }
                                    if (_7781 > 0.0f) {
                                      _8001 = _7854 * _7804;
                                      _8005 = max(_7780, 0.0001f);
                                      _8023 = (_7998 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8001 * _7808) + _7782) + (_8005 * _7995)), (((_8001 * _7809) + _7783) + (_8005 * _7996)), (((_8001 * _7810) + _7787) + (_8005 * _7997))), 0.0f)).x) + -0.5f) * _7781));
                                    } else {
                                      _8023 = _7998;
                                    }
                                    if (and(_7865, (_7796 > 0.0f))) {
                                      _8028 = atan(_7724 / _7716);
                                      _8031 = (_7716 < 0.0f);
                                      _8032 = (_7716 == 0.0f);
                                      _8033 = (_7724 >= 0.0f);
                                      _8034 = (_7724 < 0.0f);
                                      _8056 = (_8023 - (((_7796 * 0.5f) * _7994) * cos(((((_7859 * _7795) - _7864) + select(and(_8032, _8033), 1.5707964f, select(and(_8032, _8034), -1.5707964f, select(and(_8031, _8034), (_8028 + -3.1415927f), select(and(_8031, _8033), (_8028 + 3.1415927f), _8028))))) * max(((float)((uint)((uint)(_7791)))), 1.0f)) + _7798)));
                                    } else {
                                      _8056 = _8023;
                                    }
                                    if (and(_7866, (_7815 > 0.0f))) {
                                      _8064 = max(_8056, ((_7992 * _7815) - _7859));
                                    } else {
                                      _8064 = _8056;
                                    }
                                    _8066 = max(_7778, 0.0001f);
                                    _8072 = saturate((((_7777 - (_7993 * _7803)) + _8064) + _8066) / (_8066 * 2.0f));  // [sem: expr_sat]
                                    _8077 = 1.0f - ((_8072 * _8072) * (3.0f - (_8072 * 2.0f)));
                                    if (!or((_8077 >= 1.0f), or(or(((_7052 & 2) != 0), (_7786 <= 0.0f)), (_8077 <= 0.0f)))) {
                                      _8085 = _7854 * _7805;
                                      _8089 = max(_7785, 0.0001f);
                                      _8113 = saturate(_8077 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8085 * _7808) + _7782) + (_8089 * _7995)), (((_8085 * _7809) + _7783) + (_8089 * _7996)), (((_8085 * _7810) + _7787) + (_8089 * _7997))), 0.0f)).x) * _7786) * saturate(1.0f - abs((_8077 * 2.0f) + -1.0f))));
                                    } else {
                                      _8113 = _8077;  // [sem: expr_sat]
                                    }
                                    _8118 = (((_7747 * _7776) * _8113) + _7688);
                                  }
                                }
                              } else {
                                _8118 = _7688;
                              }
                            } else {
                              _8118 = _7688;
                            }
                          } else {
                            _8118 = _7688;
                          }
                          _8119 = (int)(_7689) + (int)(1);
                          if ((uint)_8119 < (uint)16) {
                            _7688 = _8118;
                            _7689 = _8119;
                            continue;
                          } else {
                            _8122 = _8118;
                          }
                        } else {
                          _8122 = _7688;
                        }
                        break;
                        break;
                      }
                      _8125 = saturate(_8122);  // [sem: _8122_sat]
                    } else {
                      _8125 = 0.0f;  // [sem: _8122_sat]
                    }
                    _8127 = saturate(_8125 + _7675);  // [sem: expr_sat]
                    _8131 = _distanceScale;
                    _8132 = _cloudScatteringCoefficient;
                    _8145 = ((((exp2((((_7403 * -0.0072134747f) * _7404) * _8131) * (_8132 / _8131)) * (saturate(_8125 + _7676) - _8127)) + _8127) * _7404) + _7403);
                    __defer_7402_8144 = true;
                  }
                  if (__defer_7402_8144) {
                    _8146 = _7408 + _7404;
                    _8147 = _7409 + _7405;
                    _8148 = _7410 + _7406;
                    _8149 = _7411 + _7407;
                    _8150 = _7404 * 1.3f;
                    _8151 = _7405 * 1.3f;
                    _8152 = _7406 * 1.3f;
                    _8153 = _7407 * 1.3f;
                    _8154 = (int)(_7412) + (int)(1);
                    if ((uint)_8154 < (uint)6) {
                      _7403 = _8145;
                      _7404 = _8150;
                      _7405 = _8151;
                      _7406 = _8152;
                      _7407 = _8153;
                      _7408 = _8146;
                      _7409 = _8147;
                      _7410 = _8148;
                      _7411 = _8149;
                      _7412 = _8154;
                      continue;
                    } else {
                      _8157 = _8145;
                    }
                  }
                  break;
                  break;
                }
                _8159 = _distanceScale;
                _8163 = _cloudDensityVolumeInfo.y;
                _8167 = _climateTextureOnePixelMeter.x;
                _8168 = _climateTextureOnePixelMeter.y;
                _8176 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5839 / _8167) + _7385) / _7393), (1.0f - (((_5841 / _8168) + _7386) / _7394))), 0.0f);
                _8180 = select(((_8163 & 4) != 0), 1, (((uint)((uint)(_8163)) >> 1) & 1));
                _8181 = _5839 + 50.0f;
                _8182 = _5840 + 200.0f;
                _8183 = _8181 - _7429;
                _8184 = _5841 - _7430;
                _8188 = sqrt((_8183 * _8183) + (_8184 * _8184));
                _8193 = _7438 - (max(((_8188 * _8188) + -400000.0f), 0.0f) * 1e-06f);
                _8195 = _cloudAlpha;
                _8197 = _cloudDetailScale;
                _8198 = _8197 * 0.004f;
                _8199 = _cloudDetailRatio;
                _8200 = _cloudBaseScale;
                _8201 = _8200 * 0.0004f;
                _8202 = _cloudBaseContrast;
                _8203 = _8202 * 10.0f;
                _8204 = _7425 + _8182;
                _8206 = _8204 * _8204;
                _8212 = ((_7426 - _8193) + sqrt(((_8181 * _8181) + _6095) + _8206)) / _7446;
                if (!or((_8212 < 0.0f), (_8212 > 1.0f))) {
                  _8218 = _cloudBaseDensity;
                  _8224 = _cloudSeed;
                  _8226 = _time.x;
                  _8227 = _cloudFlow;
                  _8228 = _cloudScrollMultiplier;
                  _8232 = (((_8228 * 0.001f) * _8227) * _8226) + _8224;
                  _8233 = _8182 - _8193;
                  _8234 = _8201 * _8181;
                  _8236 = _8201 * _5841;
                  _8237 = (_8201 * _8233) - _8232;
                  _8238 = _cloudScroll.x;
                  _8239 = _cloudScroll.y;
                  _8240 = _8200 * -0.0019999999f;
                  _8241 = _8240 * _8238;
                  _8242 = _8240 * _8239;
                  _8249 = _8201 * _8238;
                  _8250 = _8201 * _8239;
                  _8253 = (_8249 * -0.9863413f) - (_8250 * 0.3600427f);
                  _8256 = (_8249 * 0.3600427f) - (_8250 * 0.9863413f);
                  _8270 = 1.0f - sqrt(saturate((1.0f - _8212) * 1.4285715f));
                  _8272 = saturate(_8212 * 10.0f);  // [sem: expr_sat]
                  _8276 = max((_8270 * 0.5f), ((_8270 * _8270) * _8270));
                  _8277 = _8203 + 1.0f;
                  _8279 = (_8176.x + -1.55f) + (saturate((_8218 * 0.5f) + 0.175f) * 3.0f);
                  _8289 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8234 * 0.7f) + 0.37f) + _8253), (_8237 + 0.29f), (((_8236 * 0.7f) + 0.71f) + _8256)), 0.0f)).x) + -0.5f) + (_8279 / _8277)) * ((_8202 * 12.857142f) + 1.2857143f)) - _8276) * _8272;
                  _8296 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8241 + _8234), _8237, (_8242 + _8236)), 0.0f)).x) + -0.5f) * _8277) + _8279) - _8276) * _8272;
                  if (!and((_8289 <= 0.0f), (_8296 <= 0.0f))) {
                    _8301 = _8198 * _8181;
                    _8303 = _8198 * _5841;
                    _8304 = _8198 / _8201;
                    _8309 = (_8198 * _8233) - (_8304 * _8232);
                    _8318 = saturate(max((_8188 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8320 = 1.884f - (_8318 * 1.413f);
                    _8321 = _8320 * _8198;
                    _8322 = _8321 * _8181;
                    _8324 = _8321 * _5841;
                    _8328 = -1.2355001f - (_8318 * 0.7065f);
                    _8329 = _8249 * _8328;
                    _8330 = _8250 * _8328;
                    _8338 = (_8321 * _8233) - ((_8232 * 4.355f) * _8304);
                    _8345 = (saturate(_8212 * 4.0f) * 0.8f) + 0.2f;
                    _8346 = _8253 * 1.4285715f;
                    _8347 = _8256 * 1.4285715f;
                    [branch]
                    if (_8289 > 0.0f) {
                      _8370 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8304 * _8346) + _8301), _8309, ((_8304 * _8347) + _8303)), 0.0f)).x)) * _8345) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8329 + (_8320 * _8346)) * _8304) + _8322), _8338, (((_8330 + (_8320 * _8347)) * _8304) + _8324)), 0.0f)).x));
                    } else {
                      _8370 = 0.0f;
                    }
                    _8373 = ((_8318 * 0.4f) + 0.1f) * _8199;
                    _8374 = _8370 * _8373;
                    _8381 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8329 + (_8320 * _8241)) * _8304) + _8322), _8338, (((_8330 + (_8320 * _8242)) * _8304) + _8324)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8304 * _8241) + _8301), _8309, ((_8304 * _8242) + _8303)), 0.0f)).x))) * _8373) * _8345;
                    _8392 = ((1.0f - ((1.0f - saturate((_8296 - _8381) / (1.0f - _8381))) * (1.0f - saturate((_8289 - _8374) / (1.0f - _8374))))) * _8195);
                  } else {
                    _8392 = 0.0f;
                  }
                } else {
                  _8392 = 0.0f;
                }
                _8393 = _cloudFadeRange;
                _8394 = (_8393 > 1e-05f);
                if (_8394) {
                  _8396 = _cloudNear;
                  _8404 = saturate(((_8188 * (1.0f - _8396)) / max(1e-05f, _8393)) + _8396);  // [sem: expr_sat]
                } else {
                  _8404 = 1.0f;  // [sem: expr_sat]
                }
                _8406 = _cloudDensityVolumeInfo.x;
                _8408 = ((uint)((int)((uint)((uint)(_8406)) + (uint)(-1))) > (uint)15);
                if (!_8408) {
                  _8411 = ((_8163 & 32) != 0);
                  _8413 = 0.0f;
                  _8414 = 0;
                  while(true) {
                    if ((uint)_8414 < (uint)_8406) {
                      if (!((uint)(_8414 & 16) > (uint)15)) {
                        _8422 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[0].x;
                        _8423 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[1].x;
                        _8424 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[2].x;
                        _8426 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[0].y;
                        _8427 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[1].y;
                        _8428 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[2].y;
                        _8430 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[0].z;
                        _8431 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[1].z;
                        _8432 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[2].z;
                        _8434 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[0].w;
                        _8435 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[1].w;
                        _8436 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8414]._relativeWorldToLocal)[2].w;
                        _8440 = mad(_8430, _5841, mad(_8426, _8182, (_8422 * _8181))) + _8434;
                        _8444 = mad(_8431, _5841, mad(_8427, _8182, (_8423 * _8181))) + _8435;
                        _8448 = mad(_8432, _5841, mad(_8428, _8182, (_8424 * _8181))) + _8436;
                        _8450 = abs(_8444);
                        _8456 = max((abs(_8440) + -0.5f), max((_8450 + -0.5f), (abs(_8448) + -0.5f)));
                        if (!(_8456 >= 0.0f)) {
                          _8460 = __3__37__0__0__g_cloudDensityVolumes[_8414]._shapeParameter.y;
                          _8463 = max((saturate(_8460) * 0.5f), 0.0001f);
                          _8466 = saturate((_8463 + _8456) / _8463);  // [sem: expr_sat]
                          _8471 = 1.0f - ((_8466 * _8466) * (3.0f - (_8466 * 2.0f)));
                          if (!(_8471 <= 0.0f)) {
                            bool __defer_8473_8499 = false;
                            if (!(_8411) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8440 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8444 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8448 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8414)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8473_8499 = true;
                            } else {
                              _8843 = _8413;
                            }
                            if (__defer_8473_8499) {
                              _8500 = __3__37__0__0__g_cloudDensityVolumes[_8414]._shapeParameter.x;
                              _8501 = __3__37__0__0__g_cloudDensityVolumes[_8414]._shapeParameter.z;
                              _8502 = __3__37__0__0__g_cloudDensityVolumes[_8414]._shapeParameter.w;
                              _8504 = __3__37__0__0__g_cloudDensityVolumes[_8414]._macroNoiseParameter.x;
                              _8505 = __3__37__0__0__g_cloudDensityVolumes[_8414]._macroNoiseParameter.y;
                              _8506 = __3__37__0__0__g_cloudDensityVolumes[_8414]._macroNoiseParameter.z;
                              _8507 = __3__37__0__0__g_cloudDensityVolumes[_8414]._macroNoiseParameter.w;
                              _8509 = __3__37__0__0__g_cloudDensityVolumes[_8414]._detailNoiseParameter.x;
                              _8510 = __3__37__0__0__g_cloudDensityVolumes[_8414]._detailNoiseParameter.y;
                              _8511 = __3__37__0__0__g_cloudDensityVolumes[_8414]._detailNoiseParameter.z;
                              _8512 = __3__37__0__0__g_cloudDensityVolumes[_8414]._detailNoiseParameter.w;
                              _8514 = __3__37__0__0__g_cloudDensityVolumes[_8414]._modeParameter.x;
                              _8515 = __3__37__0__0__g_cloudDensityVolumes[_8414]._modeParameter.y;
                              _8517 = __3__37__0__0__g_cloudDensityVolumes[_8414]._vortexParameter.x;
                              _8518 = __3__37__0__0__g_cloudDensityVolumes[_8414]._vortexParameter.y;
                              _8519 = __3__37__0__0__g_cloudDensityVolumes[_8414]._vortexParameter.z;
                              _8520 = __3__37__0__0__g_cloudDensityVolumes[_8414]._vortexParameter.w;
                              _8522 = __3__37__0__0__g_cloudDensityVolumes[_8414]._spiralParameter.x;
                              _8523 = __3__37__0__0__g_cloudDensityVolumes[_8414]._spiralParameter.y;
                              _8524 = __3__37__0__0__g_cloudDensityVolumes[_8414]._spiralParameter.z;
                              _8525 = __3__37__0__0__g_cloudDensityVolumes[_8414]._spiralParameter.w;
                              _8527 = __3__37__0__0__g_cloudDensityVolumes[_8414]._animationParameter.x;
                              _8528 = __3__37__0__0__g_cloudDensityVolumes[_8414]._animationParameter.y;
                              _8529 = __3__37__0__0__g_cloudDensityVolumes[_8414]._animationParameter.z;
                              _8530 = __3__37__0__0__g_cloudDensityVolumes[_8414]._animationParameter.w;
                              _8532 = __3__37__0__0__g_cloudDensityVolumes[_8414]._flowParameter.x;
                              _8533 = __3__37__0__0__g_cloudDensityVolumes[_8414]._flowParameter.y;
                              _8534 = __3__37__0__0__g_cloudDensityVolumes[_8414]._flowParameter.z;
                              _8536 = __3__37__0__0__g_cloudDensityVolumes[_8414]._tornadoParameter.x;
                              _8537 = __3__37__0__0__g_cloudDensityVolumes[_8414]._tornadoParameter.y;
                              _8538 = __3__37__0__0__g_cloudDensityVolumes[_8414]._tornadoParameter.z;
                              _8539 = __3__37__0__0__g_cloudDensityVolumes[_8414]._tornadoParameter.w;
                              bool __defer_8499_8576 = false;
                              if (_8411) {
                                __defer_8499_8576 = true;
                              } else {
                                _8545 = (max(_8505, 0.0f) * 0.5f) + (max(_8502, 0.0001f) - _8501);
                                if (_8514 == 1) {
                                  _8567 = (((_8545 + 1.001f) + max(_8527, 0.0f)) + (max(_8520, 0.0f) * 0.5f));
                                  _8568 = (1.0f / max(max(_8523, _8524), 0.0001f));
                                } else {
                                  if (_8514 == 2) {
                                    _8567 = ((_8545 + 0.001f) + max(max(_8536, _8537), 0.0001f));
                                    _8568 = 0.0f;
                                  } else {
                                    _8567 = (_8545 + 1.001f);
                                    _8568 = 1.0f;
                                  }
                                }
                                _8569 = _8567 * 0.5f;
                                _8570 = _8568 * _8444;
                                if (_8569 > 0.0f) {
                                  if (dot(float3(_8440, _8570, _8448), float3(_8440, _8570, _8448)) < (_8569 * _8569)) {
                                    __defer_8499_8576 = true;
                                  } else {
                                    _8843 = _8413;
                                  }
                                } else {
                                  _8843 = _8413;
                                }
                              }
                              if (__defer_8499_8576) {
                                _8578 = _time.x;
                                _8583 = sqrt((_8448 * _8448) + (_8440 * _8440)) * 2.0f;
                                _8587 = saturate(1.0f - (_8583 / max(_8518, 0.0001f)));  // [sem: expr_sat]
                                _8588 = _8578 * _8530;
                                _8589 = (_8514 == 1);
                                _8590 = (_8514 == 2);
                                bool __defer_8576_8700 = false;
                                bool __defer_8576_8689 = false;
                                if (_8589) {
                                  _8667 = exp2(log2(_8587) * max(_8525, 0.0001f));
                                  _8669 = max(_8524, 0.0001f);
                                  _8673 = _8444 / (((max(_8523, 0.0001f) - _8669) * _8667) + _8669);
                                  _8680 = (((_8587 * _8587) * _8517) * ((_8583 * _8519) + _8444)) - (_8587 * _8588);
                                  _8681 = sin(_8680);
                                  _8682 = cos(_8680);
                                  _8685 = (_8682 * _8440) - (_8681 * _8448);
                                  _8688 = (_8682 * _8448) + (_8681 * _8440);
                                  if (_8590) {
                                    _8690 = 0.0f;
                                    _8691 = 1.0f;
                                    _8692 = _8667;
                                    _8693 = _8587;
                                    _8694 = _8685;
                                    _8695 = _8673;
                                    _8696 = _8688;
                                    __defer_8576_8689 = true;
                                  } else {
                                    _8701 = _8667;
                                    _8702 = _8685;
                                    _8703 = _8673;
                                    _8704 = _8688;
                                    __defer_8576_8700 = true;
                                  }
                                } else {
                                  if (_8590) {
                                    _8594 = saturate(_8444 + 0.5f);  // [sem: expr_sat]
                                    _8600 = max(_8536, 0.0001f);
                                    _8603 = ((max(_8537, 0.0001f) - _8600) * exp2(log2(_8594) * max(_8538, 0.0001f))) + _8600;
                                    _8605 = atan(_8448 / _8440);
                                    _8608 = (_8440 < 0.0f);
                                    _8609 = (_8440 == 0.0f);
                                    _8610 = (_8448 >= 0.0f);
                                    _8611 = (_8448 < 0.0f);
                                    _8621 = max(((float)((uint)((uint)(_8515)))), 1.0f);
                                    _8622 = _8594 * _8519;
                                    _8633 = _8603 * _8512;
                                    _8635 = max((_8603 - _8633), 0.0f);
                                    _8636 = _8583 - _8635;
                                    _8637 = _8635 * (acos(min(max(cos(((((_8622 * -6.2831855f) - _8588) + select(and(_8609, _8610), 1.5707964f, select(and(_8609, _8611), -1.5707964f, select(and(_8608, _8611), (_8605 + -3.1415927f), select(and(_8608, _8610), (_8605 + 3.1415927f), _8605))))) * _8621) + _8522), -1.0f), 1.0f)) / _8621);
                                    _8642 = _8583 - _8603;
                                    _8651 = saturate(1.0f - (_8583 / _8603));  // [sem: expr_sat]
                                    _8654 = ((_8651 + _8622) * _8517) - _8588;
                                    _8655 = sin(_8654);
                                    _8656 = cos(_8654);
                                    _8690 = ((saturate(_8520) * (((-0.0f - _8642) - _8633) + sqrt((_8636 * _8636) + (_8637 * _8637)))) + _8642);
                                    _8691 = _8603;
                                    _8692 = 0.0f;
                                    _8693 = _8651;
                                    _8694 = ((_8656 * _8440) - (_8655 * _8448));
                                    _8695 = _8444;
                                    _8696 = ((_8656 * _8448) + (_8655 * _8440));
                                    __defer_8576_8689 = true;
                                  } else {
                                    _8701 = 0.0f;
                                    _8702 = _8440;
                                    _8703 = _8444;
                                    _8704 = _8448;
                                    __defer_8576_8700 = true;
                                  }
                                }
                                if (__defer_8576_8689) {
                                  _8716 = _8691;
                                  _8717 = _8692;
                                  _8718 = _8693;
                                  _8719 = _8694;
                                  _8720 = _8695;
                                  _8721 = _8696;
                                  _8722 = max(_8690, ((_8450 * 2.0f) + -1.0f));
                                }
                                if (__defer_8576_8700) {
                                  _8705 = _8702 * 2.0f;
                                  _8706 = _8703 * 2.0f;
                                  _8707 = _8704 * 2.0f;
                                  _8716 = 1.0f;
                                  _8717 = _8701;
                                  _8718 = _8587;
                                  _8719 = _8702;
                                  _8720 = _8703;
                                  _8721 = _8704;
                                  _8722 = (sqrt(((_8706 * _8706) + (_8705 * _8705)) + (_8707 * _8707)) + -1.0f);
                                }
                                if (_8505 > 0.0f) {
                                  _8725 = _8578 * _8528;
                                  _8729 = max(_8504, 0.0001f);
                                  _8747 = (_8722 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8725 * _8532) + _8506) + (_8729 * _8719)), (((_8725 * _8533) + _8507) + (_8729 * _8720)), (((_8725 * _8534) + _8511) + (_8729 * _8721))), 0.0f)).x) + -0.5f) * _8505));
                                } else {
                                  _8747 = _8722;
                                }
                                if (and(_8589, (_8520 > 0.0f))) {
                                  _8752 = atan(_8448 / _8440);
                                  _8755 = (_8440 < 0.0f);
                                  _8756 = (_8440 == 0.0f);
                                  _8757 = (_8448 >= 0.0f);
                                  _8758 = (_8448 < 0.0f);
                                  _8780 = (_8747 - (((_8520 * 0.5f) * _8718) * cos(((((_8583 * _8519) - _8588) + select(and(_8756, _8757), 1.5707964f, select(and(_8756, _8758), -1.5707964f, select(and(_8755, _8758), (_8752 + -3.1415927f), select(and(_8755, _8757), (_8752 + 3.1415927f), _8752))))) * max(((float)((uint)((uint)(_8515)))), 1.0f)) + _8522)));
                                } else {
                                  _8780 = _8747;
                                }
                                if (and(_8590, (_8539 > 0.0f))) {
                                  _8788 = max(_8780, ((_8716 * _8539) - _8583));
                                } else {
                                  _8788 = _8780;
                                }
                                _8790 = max(_8502, 0.0001f);
                                _8796 = saturate((((_8501 - (_8717 * _8527)) + _8788) + _8790) / (_8790 * 2.0f));  // [sem: expr_sat]
                                _8801 = 1.0f - ((_8796 * _8796) * (3.0f - (_8796 * 2.0f)));
                                if (!or((_8801 >= 1.0f), or(or((_8180 == 1), (_8510 <= 0.0f)), (_8801 <= 0.0f)))) {
                                  _8810 = _8578 * _8529;
                                  _8814 = max(_8509, 0.0001f);
                                  _8838 = saturate(_8801 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8810 * _8532) + _8506) + (_8814 * _8719)), (((_8810 * _8533) + _8507) + (_8814 * _8720)), (((_8810 * _8534) + _8511) + (_8814 * _8721))), 0.0f)).x) * _8510) * saturate(1.0f - abs((_8801 * 2.0f) + -1.0f))));
                                } else {
                                  _8838 = _8801;  // [sem: expr_sat]
                                }
                                _8843 = (((_8471 * _8500) * _8838) + _8413);
                              }
                            }
                          } else {
                            _8843 = _8413;
                          }
                        } else {
                          _8843 = _8413;
                        }
                      } else {
                        _8843 = _8413;
                      }
                      _8844 = (int)(_8414) + (int)(1);
                      if ((uint)_8844 < (uint)16) {
                        _8413 = _8843;
                        _8414 = _8844;
                        continue;
                      } else {
                        _8847 = _8843;
                      }
                    } else {
                      _8847 = _8413;
                    }
                    break;
                    break;
                  }
                  _8850 = saturate(_8847);  // [sem: _8847_sat]
                } else {
                  _8850 = 0.0f;  // [sem: _8847_sat]
                }
                _8853 = _5841 + -50.0f;
                _8854 = _5839 - _7429;
                _8855 = _8853 - _7430;
                _8859 = sqrt((_8854 * _8854) + (_8855 * _8855));
                _8864 = _7438 - (max(((_8859 * _8859) + -400000.0f), 0.0f) * 1e-06f);
                _8871 = ((sqrt(((_8853 * _8853) + _6093) + _8206) - _7425) - _8864) / _7446;
                if (!or((_8871 < 0.0f), (_8871 > 1.0f))) {
                  _8877 = _cloudBaseDensity;
                  _8883 = _cloudSeed;
                  _8885 = _time.x;
                  _8886 = _cloudFlow;
                  _8887 = _cloudScrollMultiplier;
                  _8891 = (((_8887 * 0.001f) * _8886) * _8885) + _8883;
                  _8892 = _8182 - _8864;
                  _8893 = _8201 * _5839;
                  _8895 = _8201 * _8853;
                  _8896 = (_8892 * _8201) - _8891;
                  _8897 = _cloudScroll.x;
                  _8898 = _cloudScroll.y;
                  _8899 = _8200 * -0.0019999999f;
                  _8900 = _8899 * _8897;
                  _8901 = _8899 * _8898;
                  _8908 = _8201 * _8897;
                  _8909 = _8201 * _8898;
                  _8912 = (_8908 * -0.9863413f) - (_8909 * 0.3600427f);
                  _8915 = (_8908 * 0.3600427f) - (_8909 * 0.9863413f);
                  _8929 = 1.0f - sqrt(saturate((1.0f - _8871) * 1.4285715f));
                  _8931 = saturate(_8871 * 10.0f);  // [sem: expr_sat]
                  _8935 = max((_8929 * 0.5f), ((_8929 * _8929) * _8929));
                  _8936 = _8203 + 1.0f;
                  _8938 = (_8176.x + -1.55f) + (saturate((_8877 * 0.5f) + 0.175f) * 3.0f);
                  _8948 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8893 * 0.7f) + 0.37f) + _8912), (_8896 + 0.29f), (((_8895 * 0.7f) + 0.71f) + _8915)), 0.0f)).x) + -0.5f) + (_8938 / _8936)) * ((_8202 * 12.857142f) + 1.2857143f)) - _8935) * _8931;
                  _8955 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8900 + _8893), _8896, (_8901 + _8895)), 0.0f)).x) + -0.5f) * _8936) + _8938) - _8935) * _8931;
                  if (!and((_8948 <= 0.0f), (_8955 <= 0.0f))) {
                    _8960 = _8198 * _5839;
                    _8962 = _8198 * _8853;
                    _8963 = _8198 / _8201;
                    _8968 = (_8892 * _8198) - (_8963 * _8891);
                    _8977 = saturate(max((_8859 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8979 = 1.884f - (_8977 * 1.413f);
                    _8980 = _8979 * _8198;
                    _8981 = _8980 * _5839;
                    _8983 = _8980 * _8853;
                    _8987 = -1.2355001f - (_8977 * 0.7065f);
                    _8988 = _8908 * _8987;
                    _8989 = _8909 * _8987;
                    _8997 = (_8980 * _8892) - ((_8891 * 4.355f) * _8963);
                    _9004 = (saturate(_8871 * 4.0f) * 0.8f) + 0.2f;
                    _9005 = _8912 * 1.4285715f;
                    _9006 = _8915 * 1.4285715f;
                    [branch]
                    if (_8948 > 0.0f) {
                      _9029 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8963 * _9005) + _8960), _8968, ((_8963 * _9006) + _8962)), 0.0f)).x)) * _9004) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8988 + (_8979 * _9005)) * _8963) + _8981), _8997, (((_8989 + (_8979 * _9006)) * _8963) + _8983)), 0.0f)).x));
                    } else {
                      _9029 = 0.0f;
                    }
                    _9032 = ((_8977 * 0.4f) + 0.1f) * _8199;
                    _9033 = _9029 * _9032;
                    _9040 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8988 + (_8979 * _8900)) * _8963) + _8981), _8997, (((_8989 + (_8979 * _8901)) * _8963) + _8983)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8963 * _8900) + _8960), _8968, ((_8963 * _8901) + _8962)), 0.0f)).x))) * _9032) * _9004;
                    _9051 = ((1.0f - ((1.0f - saturate((_8955 - _9040) / (1.0f - _9040))) * (1.0f - saturate((_8948 - _9033) / (1.0f - _9033))))) * _8195);
                  } else {
                    _9051 = 0.0f;
                  }
                } else {
                  _9051 = 0.0f;
                }
                if (_8394) {
                  _9053 = _cloudNear;
                  _9061 = saturate(((_8859 * (1.0f - _9053)) / max(1e-05f, _8393)) + _9053);  // [sem: expr_sat]
                } else {
                  _9061 = 1.0f;  // [sem: expr_sat]
                }
                if (!_8408) {
                  _9065 = ((_8163 & 32) != 0);
                  _9067 = 0.0f;
                  _9068 = 0;
                  while(true) {
                    if ((uint)_9068 < (uint)_8406) {
                      if (!((uint)(_9068 & 16) > (uint)15)) {
                        _9076 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[0].x;
                        _9077 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[1].x;
                        _9078 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[2].x;
                        _9080 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[0].y;
                        _9081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[1].y;
                        _9082 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[2].y;
                        _9084 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[0].z;
                        _9085 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[1].z;
                        _9086 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[2].z;
                        _9088 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[0].w;
                        _9089 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[1].w;
                        _9090 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9068]._relativeWorldToLocal)[2].w;
                        _9094 = mad(_9084, _8853, mad(_9080, _8182, (_9076 * _5839))) + _9088;
                        _9098 = mad(_9085, _8853, mad(_9081, _8182, (_9077 * _5839))) + _9089;
                        _9102 = mad(_9086, _8853, mad(_9082, _8182, (_9078 * _5839))) + _9090;
                        _9104 = abs(_9098);
                        _9110 = max((abs(_9094) + -0.5f), max((_9104 + -0.5f), (abs(_9102) + -0.5f)));
                        if (!(_9110 >= 0.0f)) {
                          _9114 = __3__37__0__0__g_cloudDensityVolumes[_9068]._shapeParameter.y;
                          _9117 = max((saturate(_9114) * 0.5f), 0.0001f);
                          _9120 = saturate((_9117 + _9110) / _9117);  // [sem: expr_sat]
                          _9125 = 1.0f - ((_9120 * _9120) * (3.0f - (_9120 * 2.0f)));
                          if (!(_9125 <= 0.0f)) {
                            bool __defer_9127_9153 = false;
                            if (!(_9065) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_9094 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_9098 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_9102 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_9068)) << 3))), 0))).x) > 0.5f)) {
                              __defer_9127_9153 = true;
                            } else {
                              _9497 = _9067;
                            }
                            if (__defer_9127_9153) {
                              _9154 = __3__37__0__0__g_cloudDensityVolumes[_9068]._shapeParameter.x;
                              _9155 = __3__37__0__0__g_cloudDensityVolumes[_9068]._shapeParameter.z;
                              _9156 = __3__37__0__0__g_cloudDensityVolumes[_9068]._shapeParameter.w;
                              _9158 = __3__37__0__0__g_cloudDensityVolumes[_9068]._macroNoiseParameter.x;
                              _9159 = __3__37__0__0__g_cloudDensityVolumes[_9068]._macroNoiseParameter.y;
                              _9160 = __3__37__0__0__g_cloudDensityVolumes[_9068]._macroNoiseParameter.z;
                              _9161 = __3__37__0__0__g_cloudDensityVolumes[_9068]._macroNoiseParameter.w;
                              _9163 = __3__37__0__0__g_cloudDensityVolumes[_9068]._detailNoiseParameter.x;
                              _9164 = __3__37__0__0__g_cloudDensityVolumes[_9068]._detailNoiseParameter.y;
                              _9165 = __3__37__0__0__g_cloudDensityVolumes[_9068]._detailNoiseParameter.z;
                              _9166 = __3__37__0__0__g_cloudDensityVolumes[_9068]._detailNoiseParameter.w;
                              _9168 = __3__37__0__0__g_cloudDensityVolumes[_9068]._modeParameter.x;
                              _9169 = __3__37__0__0__g_cloudDensityVolumes[_9068]._modeParameter.y;
                              _9171 = __3__37__0__0__g_cloudDensityVolumes[_9068]._vortexParameter.x;
                              _9172 = __3__37__0__0__g_cloudDensityVolumes[_9068]._vortexParameter.y;
                              _9173 = __3__37__0__0__g_cloudDensityVolumes[_9068]._vortexParameter.z;
                              _9174 = __3__37__0__0__g_cloudDensityVolumes[_9068]._vortexParameter.w;
                              _9176 = __3__37__0__0__g_cloudDensityVolumes[_9068]._spiralParameter.x;
                              _9177 = __3__37__0__0__g_cloudDensityVolumes[_9068]._spiralParameter.y;
                              _9178 = __3__37__0__0__g_cloudDensityVolumes[_9068]._spiralParameter.z;
                              _9179 = __3__37__0__0__g_cloudDensityVolumes[_9068]._spiralParameter.w;
                              _9181 = __3__37__0__0__g_cloudDensityVolumes[_9068]._animationParameter.x;
                              _9182 = __3__37__0__0__g_cloudDensityVolumes[_9068]._animationParameter.y;
                              _9183 = __3__37__0__0__g_cloudDensityVolumes[_9068]._animationParameter.z;
                              _9184 = __3__37__0__0__g_cloudDensityVolumes[_9068]._animationParameter.w;
                              _9186 = __3__37__0__0__g_cloudDensityVolumes[_9068]._flowParameter.x;
                              _9187 = __3__37__0__0__g_cloudDensityVolumes[_9068]._flowParameter.y;
                              _9188 = __3__37__0__0__g_cloudDensityVolumes[_9068]._flowParameter.z;
                              _9190 = __3__37__0__0__g_cloudDensityVolumes[_9068]._tornadoParameter.x;
                              _9191 = __3__37__0__0__g_cloudDensityVolumes[_9068]._tornadoParameter.y;
                              _9192 = __3__37__0__0__g_cloudDensityVolumes[_9068]._tornadoParameter.z;
                              _9193 = __3__37__0__0__g_cloudDensityVolumes[_9068]._tornadoParameter.w;
                              bool __defer_9153_9230 = false;
                              if (_9065) {
                                __defer_9153_9230 = true;
                              } else {
                                _9199 = (max(_9159, 0.0f) * 0.5f) + (max(_9156, 0.0001f) - _9155);
                                if (_9168 == 1) {
                                  _9221 = (((_9199 + 1.001f) + max(_9181, 0.0f)) + (max(_9174, 0.0f) * 0.5f));
                                  _9222 = (1.0f / max(max(_9177, _9178), 0.0001f));
                                } else {
                                  if (_9168 == 2) {
                                    _9221 = ((_9199 + 0.001f) + max(max(_9190, _9191), 0.0001f));
                                    _9222 = 0.0f;
                                  } else {
                                    _9221 = (_9199 + 1.001f);
                                    _9222 = 1.0f;
                                  }
                                }
                                _9223 = _9221 * 0.5f;
                                _9224 = _9222 * _9098;
                                if (_9223 > 0.0f) {
                                  if (dot(float3(_9094, _9224, _9102), float3(_9094, _9224, _9102)) < (_9223 * _9223)) {
                                    __defer_9153_9230 = true;
                                  } else {
                                    _9497 = _9067;
                                  }
                                } else {
                                  _9497 = _9067;
                                }
                              }
                              if (__defer_9153_9230) {
                                _9232 = _time.x;
                                _9237 = sqrt((_9102 * _9102) + (_9094 * _9094)) * 2.0f;
                                _9241 = saturate(1.0f - (_9237 / max(_9172, 0.0001f)));  // [sem: expr_sat]
                                _9242 = _9232 * _9184;
                                _9243 = (_9168 == 1);
                                _9244 = (_9168 == 2);
                                bool __defer_9230_9354 = false;
                                bool __defer_9230_9343 = false;
                                if (_9243) {
                                  _9321 = exp2(log2(_9241) * max(_9179, 0.0001f));
                                  _9323 = max(_9178, 0.0001f);
                                  _9327 = _9098 / (((max(_9177, 0.0001f) - _9323) * _9321) + _9323);
                                  _9334 = (((_9241 * _9241) * _9171) * ((_9237 * _9173) + _9098)) - (_9241 * _9242);
                                  _9335 = sin(_9334);
                                  _9336 = cos(_9334);
                                  _9339 = (_9336 * _9094) - (_9335 * _9102);
                                  _9342 = (_9336 * _9102) + (_9335 * _9094);
                                  if (_9244) {
                                    _9344 = 0.0f;
                                    _9345 = 1.0f;
                                    _9346 = _9321;
                                    _9347 = _9241;
                                    _9348 = _9339;
                                    _9349 = _9327;
                                    _9350 = _9342;
                                    __defer_9230_9343 = true;
                                  } else {
                                    _9355 = _9321;
                                    _9356 = _9339;
                                    _9357 = _9327;
                                    _9358 = _9342;
                                    __defer_9230_9354 = true;
                                  }
                                } else {
                                  if (_9244) {
                                    _9248 = saturate(_9098 + 0.5f);  // [sem: expr_sat]
                                    _9254 = max(_9190, 0.0001f);
                                    _9257 = ((max(_9191, 0.0001f) - _9254) * exp2(log2(_9248) * max(_9192, 0.0001f))) + _9254;
                                    _9259 = atan(_9102 / _9094);
                                    _9262 = (_9094 < 0.0f);
                                    _9263 = (_9094 == 0.0f);
                                    _9264 = (_9102 >= 0.0f);
                                    _9265 = (_9102 < 0.0f);
                                    _9275 = max(((float)((uint)((uint)(_9169)))), 1.0f);
                                    _9276 = _9248 * _9173;
                                    _9287 = _9257 * _9166;
                                    _9289 = max((_9257 - _9287), 0.0f);
                                    _9290 = _9237 - _9289;
                                    _9291 = _9289 * (acos(min(max(cos(((((_9276 * -6.2831855f) - _9242) + select(and(_9263, _9264), 1.5707964f, select(and(_9263, _9265), -1.5707964f, select(and(_9262, _9265), (_9259 + -3.1415927f), select(and(_9262, _9264), (_9259 + 3.1415927f), _9259))))) * _9275) + _9176), -1.0f), 1.0f)) / _9275);
                                    _9296 = _9237 - _9257;
                                    _9305 = saturate(1.0f - (_9237 / _9257));  // [sem: expr_sat]
                                    _9308 = ((_9305 + _9276) * _9171) - _9242;
                                    _9309 = sin(_9308);
                                    _9310 = cos(_9308);
                                    _9344 = ((saturate(_9174) * (((-0.0f - _9296) - _9287) + sqrt((_9290 * _9290) + (_9291 * _9291)))) + _9296);
                                    _9345 = _9257;
                                    _9346 = 0.0f;
                                    _9347 = _9305;
                                    _9348 = ((_9310 * _9094) - (_9309 * _9102));
                                    _9349 = _9098;
                                    _9350 = ((_9310 * _9102) + (_9309 * _9094));
                                    __defer_9230_9343 = true;
                                  } else {
                                    _9355 = 0.0f;
                                    _9356 = _9094;
                                    _9357 = _9098;
                                    _9358 = _9102;
                                    __defer_9230_9354 = true;
                                  }
                                }
                                if (__defer_9230_9343) {
                                  _9370 = _9345;
                                  _9371 = _9346;
                                  _9372 = _9347;
                                  _9373 = _9348;
                                  _9374 = _9349;
                                  _9375 = _9350;
                                  _9376 = max(_9344, ((_9104 * 2.0f) + -1.0f));
                                }
                                if (__defer_9230_9354) {
                                  _9359 = _9356 * 2.0f;
                                  _9360 = _9357 * 2.0f;
                                  _9361 = _9358 * 2.0f;
                                  _9370 = 1.0f;
                                  _9371 = _9355;
                                  _9372 = _9241;
                                  _9373 = _9356;
                                  _9374 = _9357;
                                  _9375 = _9358;
                                  _9376 = (sqrt(((_9360 * _9360) + (_9359 * _9359)) + (_9361 * _9361)) + -1.0f);
                                }
                                if (_9159 > 0.0f) {
                                  _9379 = _9232 * _9182;
                                  _9383 = max(_9158, 0.0001f);
                                  _9401 = (_9376 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9379 * _9186) + _9160) + (_9383 * _9373)), (((_9379 * _9187) + _9161) + (_9383 * _9374)), (((_9379 * _9188) + _9165) + (_9383 * _9375))), 0.0f)).x) + -0.5f) * _9159));
                                } else {
                                  _9401 = _9376;
                                }
                                if (and(_9243, (_9174 > 0.0f))) {
                                  _9406 = atan(_9102 / _9094);
                                  _9409 = (_9094 < 0.0f);
                                  _9410 = (_9094 == 0.0f);
                                  _9411 = (_9102 >= 0.0f);
                                  _9412 = (_9102 < 0.0f);
                                  _9434 = (_9401 - (((_9174 * 0.5f) * _9372) * cos(((((_9237 * _9173) - _9242) + select(and(_9410, _9411), 1.5707964f, select(and(_9410, _9412), -1.5707964f, select(and(_9409, _9412), (_9406 + -3.1415927f), select(and(_9409, _9411), (_9406 + 3.1415927f), _9406))))) * max(((float)((uint)((uint)(_9169)))), 1.0f)) + _9176)));
                                } else {
                                  _9434 = _9401;
                                }
                                if (and(_9244, (_9193 > 0.0f))) {
                                  _9442 = max(_9434, ((_9370 * _9193) - _9237));
                                } else {
                                  _9442 = _9434;
                                }
                                _9444 = max(_9156, 0.0001f);
                                _9450 = saturate((((_9155 - (_9371 * _9181)) + _9442) + _9444) / (_9444 * 2.0f));  // [sem: expr_sat]
                                _9455 = 1.0f - ((_9450 * _9450) * (3.0f - (_9450 * 2.0f)));
                                if (!or((_9455 >= 1.0f), or(or((_8180 == 1), (_9164 <= 0.0f)), (_9455 <= 0.0f)))) {
                                  _9464 = _9232 * _9183;
                                  _9468 = max(_9163, 0.0001f);
                                  _9492 = saturate(_9455 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9464 * _9186) + _9160) + (_9468 * _9373)), (((_9464 * _9187) + _9161) + (_9468 * _9374)), (((_9464 * _9188) + _9165) + (_9468 * _9375))), 0.0f)).x) * _9164) * saturate(1.0f - abs((_9455 * 2.0f) + -1.0f))));
                                } else {
                                  _9492 = _9455;  // [sem: expr_sat]
                                }
                                _9497 = (((_9125 * _9154) * _9492) + _9067);
                              }
                            }
                          } else {
                            _9497 = _9067;
                          }
                        } else {
                          _9497 = _9067;
                        }
                      } else {
                        _9497 = _9067;
                      }
                      _9498 = (int)(_9068) + (int)(1);
                      if ((uint)_9498 < (uint)16) {
                        _9067 = _9497;
                        _9068 = _9498;
                        continue;
                      } else {
                        _9501 = _9497;
                      }
                    } else {
                      _9501 = _9067;
                    }
                    break;
                    break;
                  }
                  _9504 = saturate(_9501);  // [sem: _9501_sat]
                } else {
                  _9504 = 0.0f;  // [sem: _9501_sat]
                }
                _9511 = max(_7037, (_8159 * _8157));
                _9512 = ((_8159 * 20.0f) * (saturate(_9504 + (_9061 * _9051)) + saturate(_8850 + (_8404 * _8392))));
              } else {
                _7058 = 0.0f;
                _7059 = 0.0f;
                _7060 = 0;
                while(true) {
                  if ((uint)_7060 < (uint)_6458) {
                    if (!((((int)((uint)(1) << _7060)) & _677) == 0)) {
                      _7069 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[0].x;
                      _7070 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[1].x;
                      _7071 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[2].x;
                      _7073 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[0].y;
                      _7074 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[1].y;
                      _7075 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[2].y;
                      _7077 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[0].z;
                      _7078 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[1].z;
                      _7079 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[2].z;
                      _7081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[0].w;
                      _7082 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[1].w;
                      _7083 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7060]._relativeWorldToLocal)[2].w;
                      _7087 = mad(_7077, _5841, mad(_7073, _5840, (_7069 * _5839))) + _7081;
                      _7091 = mad(_7078, _5841, mad(_7074, _5840, (_7070 * _5839))) + _7082;
                      _7095 = mad(_7079, _5841, mad(_7075, _5840, (_7071 * _5839))) + _7083;
                      if (!or(or((abs(_7087) >= 0.5f), (abs(_7091) >= 0.5f)), (abs(_7095) >= 0.5f))) {
                        _7119 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_7087 + 0.5f), 0.03125f), 0.96875f), min(max((_7091 + 0.5f), 0.03125f), 0.96875f), ((min(max((_7095 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_7060))))) * 0.0625f)), 0.0f);
                        _7125 = max(_7058, _7119.x);
                        _7126 = max(_7059, _7119.y);
                      } else {
                        _7125 = _7058;
                        _7126 = _7059;
                      }
                    } else {
                      _7125 = _7058;
                      _7126 = _7059;
                    }
                    _7127 = (int)(_7060) + (int)(1);
                    if ((uint)_7127 < (uint)16) {
                      _7058 = _7125;
                      _7059 = _7126;
                      _7060 = _7127;
                      continue;
                    } else {
                      _7130 = _7125;
                      _7131 = _7126;
                    }
                  } else {
                    _7130 = _7058;
                    _7131 = _7059;
                  }
                  break;
                  break;
                }
                _7140 = max(_7018, 1e-20f);
                _9511 = max(_7037, ((log2(max((1.0f - _7130), 0.0019607844f)) * -1.3862944f) / _7140));
                _9512 = ((log2(max((1.0f - _7131), 0.0019607844f)) * -1.3862944f) / _7140);
              }
            } else {
              _9511 = _7037;
              _9512 = _7041;
            }
          }
          _9513 = dot(float3(_6099, _6100, _6101), float3(_6218, _6219, _6220));
          _9514 = _atmosphereThickness;
          _9517 = min(max(_6221, 16.0f), (_9514 + -16.0f));
          _9525 = max(_9517, 0.0f);
          _9527 = _earthRadius;
          _9534 = (-0.0f - sqrt(((_9527 * 2.0f) + _9525) * _9525)) / (_9527 + _9525);
          if (_9513 > _9534) {
            _9557 = ((exp2(log2(saturate((_9513 - _9534) / (1.0f - _9534))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9557 = ((exp2(log2(saturate((_9534 - _9513) / (_9534 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9559 = (exp2(log2(saturate((_9517 + -16.0f) / (_9514 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _9562 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9559, _9557), 0.0f);
          _9565 = dot(float3(_6099, _6100, _6101), float3(_6214, _6215, _6216));
          if (_9565 > _9534) {
            _9588 = ((exp2(log2(saturate((_9565 - _9534) / (1.0f - _9534))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9588 = ((exp2(log2(saturate((_9534 - _9565) / (_9534 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9589 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9559, _9588), 0.0f);
          _9593 = _volumeFogScatterColor.x;
          _9594 = _volumeFogScatterColor.y;
          _9595 = _volumeFogScatterColor.z;
          if (_6091 > 1e-06f) {
            _9601 = (_6091 / max(_6091, 1e-06f));
          } else {
            _9601 = 1.0f;
          }
          _9610 = ((_6231 + _5785) * 12.5f) + _5789;
          _9611 = ((_6232 + _5784) * 12.5f) + _5788;
          _9612 = ((_6091 + _5783) * 12.5f) + _5799;
          _9613 = ((_6967 + _5782) * 12.5f) + _5786;
          _9614 = _9613 + _9612;
          _9615 = _9562.x + _9610;
          _9619 = _rayleighScatteringColor;
          _9622 = (float)((uint)((uint)(((uint)((uint)(_9619)) >> 16) & 255)));
          _9625 = (float)((uint)((uint)(((uint)((uint)(_9619)) >> 8) & 255)));
          _9627 = (float)((uint)((uint)(_9619 & 255)));
          _9631 = _mieAerosolDensity;
          _9632 = _mieAerosolAbsorption;
          _9634 = _9631 * 2e-05f;
          _9635 = _9634 * (_9632 + 1.0f);
          _9638 = _ozoneRatio;
          _9643 = _cloudScatteringCoefficient;
          _9644 = _distanceScale;
          _9645 = _9643 / _9644;
          _9646 = _9645 * (_9511 + _9614);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9647 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_9638 * SKY_OZONE_1);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9649 = _9646 + (_9635 * (_9562.y + _9611));
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9651 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_9638 * SKY_OZONE_2);
          _9654 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_9638 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9660 = exp2(((_9647 * _9615) + _9649) * -1.442695f);
          _9661 = exp2(((_9651 * _9615) + _9649) * -1.442695f);
          _9662 = exp2(((_9654 * _9615) + _9649) * -1.442695f);
          _9678 = _9645 * _9644;
          _9685 = exp2(log2(1.0f - exp2((_9678 * -14.42695f) * _6091)) * 1.25f);
          _9689 = 1.0f - exp2((_9678 * -288.539f) * _6967);
          _9691 = _6231 * 4.901961e-06f;
          _9692 = (_347 * 0.059683103f) * _9691;
          _9696 = _6091 * 64.0f;
          _9698 = _9685 * (_9696 * _357);
          _9704 = _9689 * ((_375 * 2.0f) * _6967);
          _9711 = _9645 * 25.0f;
          _9719 = (_9645 * (_9512 + _9614)) + (_9635 * _9611);
          _9728 = exp2(((_9647 * _9610) + _9719) * -1.442695f);
          _9729 = exp2(((_9651 * _9610) + _9719) * -1.442695f);
          _9730 = exp2(((_9654 * _9610) + _9719) * -1.442695f);
          _9743 = ((_9729 * 0.33951f) + (_9728 * 0.61312f)) + (_9730 * 0.04737f);
          _9744 = ((_9729 * 0.91636f) + (_9728 * 0.0702f)) + (_9730 * 0.01345f);
          _9745 = ((_9729 * 0.10958f) + (_9728 * 0.02062f)) + (_9730 * 0.8698f);
          _9746 = _9622 * _9691;
          _9747 = _9625 * _9691;
          _9748 = _9627 * _9691;
          _9749 = _6967 + _6091;
          _9750 = _9711 * _9749;
          _9772 = _9589.x + _9610;
          _9776 = _9646 + (_9635 * (_9589.y + _9611));
          _9785 = exp2(((_9647 * _9772) + _9776) * -1.442695f);
          _9786 = exp2(((_9651 * _9772) + _9776) * -1.442695f);
          _9787 = exp2(((_9654 * _9772) + _9776) * -1.442695f);
          _9800 = ((_9786 * 0.33951f) + (_9785 * 0.61312f)) + (_9787 * 0.04737f);
          _9801 = ((_9786 * 0.91636f) + (_9785 * 0.0702f)) + (_9787 * 0.01345f);
          _9802 = ((_9786 * 0.10958f) + (_9785 * 0.02062f)) + (_9787 * 0.8698f);
          _9803 = _446 * 0.059683103f;
          _9807 = _miePhaseConst;
          _9808 = _9807 * _9807;
          _9822 = _mieScatterColor.x;
          _9823 = _mieScatterColor.y;
          _9824 = _mieScatterColor.z;
          _9825 = _6232 * _9634;
          _9828 = ((_9825 * 0.07957747f) * (((1.0f - _9808) * 3.0f) / ((_9808 + 2.0f) * 2.0f))) * (_446 / exp2(log2((_9808 + 1.0f) - (_9807 * _447)) * 1.5f));
          _9833 = _9685 * (_9696 * _454);
          _9839 = ((_462 * 2.0f) * _6967) * _9689;
          _9846 = _9743 * _6210;
          _9847 = _9744 * _6211;
          _9848 = _9745 * _6212;
          _9852 = _9645 * _9749;
          _9893 = _5797;
          _9894 = _5796;
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix, the single-scatter term against the moon transmittance
          //              triple (_9785/_9786/_9787) and the multi-scatter gather against the sun
          //              transmittance triple (_9728/_9729/_9730) the game mixes it with, with the
          //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
          //              the cloud/fog share of the gather keep the vanilla matrix, as does
          //              transmittance. Each Off arm is the complete native expression.
          _9895 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(0, _9785, _9786, _9787, _9622, _9625, _9627, (_9803 * _9691)) + SKY_RAY_INSCATTER(0, _9728, _9729, _9730, (_9622 * _6210), (_9625 * _6211), (_9627 * _6212), _9691)) + _5795) + (((((_9828 * _9822) + ((_9839 + (_9833 * _9601)) * _9645)) * _9800) + (_9846 * ((_9822 * _9825) + (_9852 * _9601)))) * 25.0f))
            : (((_9746 * ((_9800 * _9803) + _9846)) + _5795) + (((((_9828 * _9822) + ((_9839 + (_9833 * _9601)) * _9645)) * _9800) + (_9846 * ((_9822 * _9825) + (_9852 * _9601)))) * 25.0f));
          _9896 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(1, _9785, _9786, _9787, _9622, _9625, _9627, (_9803 * _9691)) + SKY_RAY_INSCATTER(1, _9728, _9729, _9730, (_9622 * _6210), (_9625 * _6211), (_9627 * _6212), _9691)) + _5794) + (((((_9828 * _9823) + ((_9839 + (_9833 * _9601)) * _9645)) * _9801) + (_9847 * ((_9823 * _9825) + (_9852 * _9601)))) * 25.0f))
            : (((_9747 * ((_9801 * _9803) + _9847)) + _5794) + (((((_9828 * _9823) + ((_9839 + (_9833 * _9601)) * _9645)) * _9801) + (_9847 * ((_9823 * _9825) + (_9852 * _9601)))) * 25.0f));
          _9897 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(2, _9785, _9786, _9787, _9622, _9625, _9627, (_9803 * _9691)) + SKY_RAY_INSCATTER(2, _9728, _9729, _9730, (_9622 * _6210), (_9625 * _6211), (_9627 * _6212), _9691)) + _5793) + (((((_9828 * _9824) + ((_9839 + (_9833 * _9601)) * _9645)) * _9802) + (_9848 * ((_9824 * _9825) + (_9852 * _9601)))) * 25.0f))
            : (((_9748 * ((_9802 * _9803) + _9848)) + _5793) + (((((_9828 * _9824) + ((_9839 + (_9833 * _9601)) * _9645)) * _9802) + (_9848 * ((_9824 * _9825) + (_9852 * _9601)))) * 25.0f));
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix instead of collapsing each output row onto its own
          //              channel, the single-scatter term against the view transmittance triple
          //              (_9660/_9661/_9662) and the multi-scatter gather against the sun
          //              transmittance triple (_9728/_9729/_9730), with the per-wavelength gather
          //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
          //              share of the gather carry display-referred colour and keep the vanilla
          //              matrix, as does transmittance. Each Off arm is the complete native
          //              expression.
          _9898 = SPECTRAL_SKY_AMBIENT
            ? (((((_9711 * ((_9698 * _9601) + (_9704 * _9593))) * SKY_VAN_DOT(0, _9660, _9661, _9662)) + SKY_RAY_INSCATTER(0, _9660, _9661, _9662, _9622, _9625, _9627, _9692) + SKY_RAY_INSCATTER(0, _9728, _9729, _9730, (_9622 * _6207), (_9625 * _6208), (_9627 * _6209), _9691) + (((_9750 * _9601) * _6207) * _9743)) * _336) + _5792)
            : (((((((_9750 * _9601) + _9746) * _6207) * _9743) + ((((_9661 * 0.33951f) + (_9660 * 0.61312f)) + (_9662 * 0.04737f)) * ((_9711 * ((_9698 * _9601) + (_9704 * _9593))) + (_9622 * _9692)))) * _336) + _5792);
          _9899 = SPECTRAL_SKY_AMBIENT
            ? (((((_9711 * ((_9698 * _9601) + (_9704 * _9594))) * SKY_VAN_DOT(1, _9660, _9661, _9662)) + SKY_RAY_INSCATTER(1, _9660, _9661, _9662, _9622, _9625, _9627, _9692) + SKY_RAY_INSCATTER(1, _9728, _9729, _9730, (_9622 * _6207), (_9625 * _6208), (_9627 * _6209), _9691) + (((_9750 * _9601) * _6208) * _9744)) * _336) + _5791)
            : (((((((_9750 * _9601) + _9747) * _6208) * _9744) + ((((_9661 * 0.91636f) + (_9660 * 0.0702f)) + (_9662 * 0.01345f)) * ((_9711 * ((_9698 * _9601) + (_9704 * _9594))) + (_9625 * _9692)))) * _336) + _5791);
          _9900 = SPECTRAL_SKY_AMBIENT
            ? (((((_9711 * ((_9698 * _9601) + (_9704 * _9595))) * SKY_VAN_DOT(2, _9660, _9661, _9662)) + SKY_RAY_INSCATTER(2, _9660, _9661, _9662, _9622, _9625, _9627, _9692) + SKY_RAY_INSCATTER(2, _9728, _9729, _9730, (_9622 * _6207), (_9625 * _6208), (_9627 * _6209), _9691) + (((_9750 * _9601) * _6209) * _9745)) * _336) + _5790)
            : (((((((_9750 * _9601) + _9748) * _6209) * _9745) + ((((_9661 * 0.10958f) + (_9660 * 0.02062f)) + (_9662 * 0.8698f)) * ((_9711 * ((_9698 * _9601) + (_9704 * _9595))) + (_9627 * _9692)))) * _336) + _5790);
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          _9901 = _9610;
          _9902 = _9611;
          _9903 = _9612;
          _9904 = _9613;
          _9905 = _5781;
        } else {
          _9893 = _5797;
          _9894 = _5796;
          _9895 = _5795;
          _9896 = _5794;
          _9897 = _5793;
          _9898 = _5792;
          _9899 = _5791;
          _9900 = _5790;
          _9901 = _5789;
          _9902 = _5788;
          _9903 = _5799;
          _9904 = _5786;
          _9905 = _5781;
        }
        __defer_435_9892 = true;
      } else {
        _10601 = _5797;
        _10602 = _5796;
        _10603 = _5795;
        _10604 = _5794;
        _10605 = _5793;
        _10606 = _5792;
        _10607 = _5791;
        _10608 = _5790;
        _10609 = _5789;
        _10610 = _5788;
        _10611 = _5799;
        _10612 = _5786;
        _10613 = 0.0f;
        _10614 = 0.0f;
        _10615 = 0.0f;
      }
    } else {
      _9893 = _115;
      _9894 = _116;
      _9895 = _118;
      _9896 = _119;
      _9897 = _120;
      _9898 = _121;
      _9899 = _122;
      _9900 = _123;
      _9901 = _124;
      _9902 = _125;
      _9903 = _126;
      _9904 = _127;
      _9905 = 0.0f;
      __defer_435_9892 = true;
    }
    if (__defer_435_9892) {
      if (_466) {
        if (_9905 < _162) {
          _9912 = (_162 * _71) + _136;
          _9913 = (_162 * _73) + _138;
          _9915 = _distanceScale;
          _9917 = min((_9915 * _9905), _162);
          _9921 = (_9917 * _71) + _136;
          _9922 = (_9917 * _73) + _138;
          _9924 = _sunDirection.x;
          _9925 = _sunDirection.y;
          _9926 = _sunDirection.z;
          _9928 = _earthRadius;
          _9929 = _9928 + _137;
          _9930 = _9929 + (_9917 * _66);
          _9936 = sqrt(((_9922 * _9922) + (_9921 * _9921)) + (_9930 * _9930));
          _9937 = _9921 / _9936;
          _9938 = _9930 / _9936;
          _9939 = _9922 / _9936;
          _9942 = dot(float3(_9937, _9938, _9939), float3(_71, _66, _73));
          _9944 = dot(float3(_71, _66, _73), float3(_9924, _9925, _9926));
          _9946 = _atmosphereThickness;
          _9947 = _9946 + -16.0f;
          _9949 = min(max(max((_9936 - _9928), 0.01f), 16.0f), _9947);
          _9951 = _9946 + -32.0f;
          _9957 = max(_9949, 0.0f);
          _9958 = _9928 * 2.0f;
          _9964 = (-0.0f - sqrt((_9957 + _9958) * _9957)) / (_9957 + _9928);
          _9965 = (_9942 > _9964);
          if (_9965) {
            _9987 = ((exp2(log2(saturate((_9942 - _9964) / (1.0f - _9964))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9987 = ((exp2(log2(saturate((_9964 - _9942) / (_9964 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9989 = (exp2(log2(saturate((_9949 + -16.0f) / _9951)) * 0.5f) * 0.96875f) + 0.015625f;
          _9994 = (1.0f - exp2(-1.1541561f - (dot(float3(_9937, _9938, _9939), float3(_9924, _9925, _9926)) * 4.039546f))) * 1.0280913f;
          _9997 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _9987, _9994), 0.0f);
          _10002 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _9987, _9994), 0.0f);
          _10007 = _miePhaseConst;
          _10009 = (_9944 * _9944) + 1.0f;
          _10010 = _10009 * 0.059683103f;
          _10014 = _10007 * _10007;
          _10020 = _10014 + 1.0f;
          _10021 = _10007 * 2.0f;
          _10028 = (((1.0f - _10014) * 3.0f) / ((_10014 + 2.0f) * 2.0f)) * 0.07957747f;
          _10029 = (_10009 / exp2(log2(_10020 - (_10021 * _9944)) * 1.5f)) * _10028;
          _10034 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _9987, _9994), 0.0f);
          _10039 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _9987, _9994), 0.0f);
          _10043 = _9929 + (_162 * _66);
          _10049 = sqrt(((_9913 * _9913) + (_9912 * _9912)) + (_10043 * _10043));
          _10050 = _9912 / _10049;
          _10051 = _10043 / _10049;
          _10052 = _9913 / _10049;
          _10055 = dot(float3(_10050, _10051, _10052), float3(_71, _66, _73));
          _10058 = min(max(max((_10049 - _9928), 0.01f), 16.0f), _9947);
          _10065 = max(_10058, 0.0f);
          _10071 = (-0.0f - sqrt((_10065 + _9958) * _10065)) / (_10065 + _9928);
          _10072 = (_10055 > _10071);
          if (_10072) {
            _10094 = ((exp2(log2(saturate((_10055 - _10071) / (1.0f - _10071))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _10094 = ((exp2(log2(saturate((_10071 - _10055) / (_10071 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _10096 = (exp2(log2(saturate((_10058 + -16.0f) / _9951)) * 0.5f) * 0.96875f) + 0.015625f;
          _10101 = (1.0f - exp2(-1.1541561f - (dot(float3(_10050, _10051, _10052), float3(_9924, _9925, _9926)) * 4.039546f))) * 1.0280913f;
          _10102 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10094, _10101), 0.0f);
          _10106 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10094, _10101), 0.0f);
          _10116 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10094, _10101), 0.0f);
          _10120 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10094, _10101), 0.0f);
          _10133 = dot(float3(_9921, _9930, _9922), float3(_71, _66, _73));
          _10134 = _10133 / _9936;
          _10135 = _9917 - _162;
          _10136 = _10135 * _71;
          _10137 = _10135 * _66;
          _10138 = _10135 * _73;
          _10144 = sqrt(((_10136 * _10136) + (_10137 * _10137)) + (_10138 * _10138));
          _10145 = _rayleighScaledHeight;
          _10146 = _mieScaledHeight;
          _10151 = sqrt((0.5f / _10145) * _9936);
          _10152 = sqrt((0.5f / _10146) * _9936);
          _10154 = (_10144 + _10133) / _9936;
          _10155 = _10151 * _10134;
          _10156 = _10154 * _10151;
          _10157 = _10152 * _10134;
          _10158 = _10154 * _10152;
          _10179 = (float)((int)((int)((int)(uint)((int)(_10155 > 0.0f))) - (int)((int)(uint)((int)(_10155 < 0.0f)))));
          _10180 = (float)((int)((int)((int)(uint)((int)(_10156 > 0.0f))) - (int)((int)(uint)((int)(_10156 < 0.0f)))));
          _10181 = (float)((int)((int)((int)(uint)((int)(_10157 > 0.0f))) - (int)((int)(uint)((int)(_10157 < 0.0f)))));
          _10182 = (float)((int)((int)((int)(uint)((int)(_10158 > 0.0f))) - (int)((int)(uint)((int)(_10158 < 0.0f)))));
          _10183 = _10155 * _10155;
          _10184 = _10157 * _10157;
          _10185 = (_10180 > _10179);
          if (_10185) {
            _10190 = exp2(_10183 * 1.442695f);
          } else {
            _10190 = 0.0f;
          }
          _10191 = (_10182 > _10181);
          if (_10191) {
            _10196 = exp2(_10184 * 1.442695f);
          } else {
            _10196 = 0.0f;
          }
          _10227 = -0.0f - _10144;
          _10233 = ((_10144 / (_9936 * 2.0f)) + _10134) * 1.442695f;
          _10240 = _9936 * 6.2831f;
          _10245 = _9928 - _9936;
          _10252 = exp2((_10245 / _10145) * 1.442695f) * sqrt(_10145 * _10240);
          _10253 = dot(float2((_10179 / (sqrt((_10183 * 1.52f) + 4.0f) + (abs(_10155) * 2.3193f))), (exp2(_10233 * (_10227 / _10145)) * (_10180 / (sqrt(((_10156 * _10156) * 1.52f) + 4.0f) + (abs(_10156) * 2.3193f))))), float2(1.0f, -1.0f));
          _10254 = dot(float2((_10181 / (sqrt((_10184 * 1.52f) + 4.0f) + (abs(_10157) * 2.3193f))), (exp2(_10233 * (_10227 / _10146)) * (_10182 / (sqrt(((_10158 * _10158) * 1.52f) + 4.0f) + (abs(_10158) * 2.3193f))))), float2(1.0f, -1.0f));
          _10257 = (_10253 + _10190) * _10252;
          _10259 = _rayleighScatteringColor;
          _10271 = _mieAerosolDensity;
          _10272 = _mieAerosolAbsorption;
          _10277 = ((_10272 + 1.0f) * _10271) * ((sqrt(_10146 * _10240) * 2e-05f) * exp2((_10245 / _10146) * 1.442695f));
          _10278 = _10277 * (_10254 + _10196);
          _10279 = _ozoneRatio;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          float3 _rndx_beta_8339 = SkySpectralRayleighBeta(_10259);
          _10283 = _rndx_beta_8339.r + (_10279 * SKY_OZONE_1);
          _10286 = _rndx_beta_8339.g + (_10279 * SKY_OZONE_2);
          _10289 = _rndx_beta_8339.b + (_10279 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _10317 = _moonDirection.x;
          _10318 = _moonDirection.y;
          _10319 = _moonDirection.z;
          _10321 = dot(float3(_71, _66, _73), float3(_10317, _10318, _10319));
          if (_9965) {
            _10343 = ((exp2(log2(saturate((_9942 - _9964) / (1.0f - _9964))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _10343 = ((exp2(log2(saturate((_9964 - _9942) / (_9964 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _10348 = (1.0f - exp2(-1.1541561f - (dot(float3(_9937, _9938, _9939), float3(_10317, _10318, _10319)) * 4.039546f))) * 1.0280913f;
          _10349 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _10343, _10348), 0.0f);
          _10353 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _10343, _10348), 0.0f);
          _10358 = (_10321 * _10321) + 1.0f;
          _10359 = _10358 * 0.059683103f;
          _10369 = (_10358 / exp2(log2(_10020 - (_10021 * _10321)) * 1.5f)) * _10028;
          _10373 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _10343, _10348), 0.0f);
          _10377 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9989, _10343, _10348), 0.0f);
          if (_10072) {
            _10403 = ((exp2(log2(saturate((_10055 - _10071) / (1.0f - _10071))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _10403 = ((exp2(log2(saturate((_10071 - _10055) / (_10071 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _10408 = (1.0f - exp2(-1.1541561f - (dot(float3(_10050, _10051, _10052), float3(_10317, _10318, _10319)) * 4.039546f))) * 1.0280913f;
          _10409 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10403, _10408), 0.0f);
          _10413 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10403, _10408), 0.0f);
          _10423 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10403, _10408), 0.0f);
          _10427 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10096, _10403, _10408), 0.0f);
          if (_10185) {
            _10444 = exp2(_10183 * 1.442695f);
          } else {
            _10444 = 0.0f;
          }
          if (_10191) {
            _10449 = exp2(_10184 * 1.442695f);
          } else {
            _10449 = 0.0f;
          }
          _10452 = (_10444 + _10253) * _10252;
          _10453 = _10277 * (_10449 + _10254);
          _10485 = max(0.0f, (((((_10029 * _10002.x) + (_9997.x * _10010)) + _10034.x) + _10039.x) - (exp2(((_10283 * _10257) + _10278) * -1.442695f) * ((((_10106.x * _10029) + (_10102.x * _10010)) + _10116.x) + _10120.x))));
          _10486 = max(0.0f, (((((_10029 * _10002.y) + (_9997.y * _10010)) + _10034.y) + _10039.y) - (exp2(((_10286 * _10257) + _10278) * -1.442695f) * ((((_10106.y * _10029) + (_10102.y * _10010)) + _10116.y) + _10120.y))));
          _10487 = max(0.0f, (((((_10029 * _10002.z) + (_9997.z * _10010)) + _10034.z) + _10039.z) - (exp2(((_10289 * _10257) + _10278) * -1.442695f) * ((((_10106.z * _10029) + (_10102.z * _10010)) + _10116.z) + _10120.z))));
          _10488 = max(0.0f, (((((_10369 * _10353.x) + (_10349.x * _10359)) + _10373.x) + _10377.x) - (exp2((_10453 + (_10452 * _10283)) * -1.442695f) * ((((_10413.x * _10369) + (_10409.x * _10359)) + _10423.x) + _10427.x))));
          _10489 = max(0.0f, (((((_10369 * _10353.y) + (_10349.y * _10359)) + _10373.y) + _10377.y) - (exp2((_10453 + (_10452 * _10286)) * -1.442695f) * ((((_10413.y * _10369) + (_10409.y * _10359)) + _10423.y) + _10427.y))));
          _10490 = max(0.0f, (((((_10369 * _10353.z) + (_10349.z * _10359)) + _10373.z) + _10377.z) - (exp2((_10453 + (_10452 * _10289)) * -1.442695f) * ((((_10413.z * _10369) + (_10409.z * _10359)) + _10423.z) + _10427.z))));
        } else {
          _10485 = 0.0f;
          _10486 = 0.0f;
          _10487 = 0.0f;
          _10488 = 0.0f;
          _10489 = 0.0f;
          _10490 = 0.0f;
        }
        _10493 = _rayleighScatteringColor;
        _10506 = _mieAerosolDensity;
        _10507 = _mieAerosolAbsorption;
        _10513 = _ozoneRatio;
        _10518 = _cloudScatteringCoefficient;
        _10519 = _distanceScale;
        _10524 = ((_10518 / _10519) * (_9904 + _9903)) + (((_9902 * 2e-05f) * _10506) * (_10507 + 1.0f));
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        float3 _rndx_beta_8116 = SkySpectralRayleighBeta(_10493);
        _10535 = exp2((((_rndx_beta_8116.r + (_10513 * SKY_OZONE_1)) * _9901) + _10524) * -1.442695f);
        _10536 = exp2((((_rndx_beta_8116.g + (_10513 * SKY_OZONE_2)) * _9901) + _10524) * -1.442695f);
        _10537 = exp2((_10524 + (((_10513 * SKY_OZONE_3) + _rndx_beta_8116.b) * _9901)) * -1.442695f);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _10556 = (((_10485 * _336) * _10535) + _9898) + (((_10535 * _10488) + _9895) * _443);
        _10557 = (((_10486 * _336) * _10536) + _9899) + (((_10536 * _10489) + _9896) * _443);
        _10558 = (((_10487 * _336) * _10537) + _9900) + (((_10537 * _10490) + _9897) * _443);
        _10575 = _atmosphereSeaBaseline;
        _10577 = _viewPos.y;
        if (!((_10575 - _10577) <= 0.0f)) {
          _10587 = saturate(max(0.0f, (((-0.0f - (_66 * (_131 + _129))) - _137) + _10575)) * 2.0f);  // [sem: expr_sat]
          _10596 = (((1.0f - ((_10587 * _10587) * (3.0f - (_10587 * 2.0f)))) * 0.98f) + 0.02f);
        } else {
          _10596 = 1.0f;
        }
        _10601 = _9893;
        _10602 = _9894;
        _10603 = _9895;
        _10604 = _9896;
        _10605 = _9897;
        _10606 = _9898;
        _10607 = _9899;
        _10608 = _9900;
        _10609 = _9901;
        _10610 = _9902;
        _10611 = _9903;
        _10612 = _9904;
        _10613 = (_10596 * (((_10557 * 0.33951f) + (_10556 * 0.61312f)) + (_10558 * 0.04737f)));
        _10614 = (_10596 * (((_10557 * 0.91636f) + (_10556 * 0.0702f)) + (_10558 * 0.01345f)));
        _10615 = (_10596 * (((_10557 * 0.10958f) + (_10556 * 0.02062f)) + (_10558 * 0.8698f)));
      } else {
        _10601 = _9893;
        _10602 = _9894;
        _10603 = _9895;
        _10604 = _9896;
        _10605 = _9897;
        _10606 = _9898;
        _10607 = _9899;
        _10608 = _9900;
        _10609 = _9901;
        _10610 = _9902;
        _10611 = _9903;
        _10612 = _9904;
        _10613 = 0.0f;
        _10614 = 0.0f;
        _10615 = 0.0f;
      }
    }
  } else {
    _10601 = _115;
    _10602 = _116;
    _10603 = _118;
    _10604 = _119;
    _10605 = _120;
    _10606 = _121;
    _10607 = _122;
    _10608 = _123;
    _10609 = _124;
    _10610 = _125;
    _10611 = _126;
    _10612 = _127;
    _10613 = 0.0f;
    _10614 = 0.0f;
    _10615 = 0.0f;
  }
  _10616 = (uint)(SV_DispatchThreadID.x) << 2;
  __3__39__0__1__g_precomputedAmbientCacheUAV[_10616] = float4(_10609, _10610, _10611, _10612);
  __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_10616) | (int)(2))] = float4(_10606, _10607, _10608, select((_10602 != 0), 0.0f, 1.0f));
  __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_10616) | (int)(3))] = float4(_10603, _10604, _10605, _10601);
  _10625 = _temporalReprojectionParams.w;
  bool __defer_10600_21048 = false;
  if (_10625 > 0.5f) {
    _10629 = _earthRadius;
    _10631 = _atmosphereThickness;
    _10632 = _10631 + _10629;
    _10634 = _cloudVisibleRange;
    _10636 = _viewPos.x;
    _10637 = _viewPos.y;
    _10639 = _viewPos.z;
    _10640 = _10637 + _10629;
    _10642 = dot(float3(_10636, _10640, _10639), float3(_71, _66, _73)) * 2.0f;
    _10643 = dot(float3(_10636, _10640, _10639), float3(_10636, _10640, _10639));
    _10646 = _10642 * _10642;
    _10648 = _10646 - ((_10643 - (_10632 * _10632)) * _152);
    if (!(_10648 < 0.0f)) {
      _10656 = ((sqrt(_10648) - _10642) / (_145 * 2.0f));
    } else {
      _10656 = -1.0f;
    }
    if (!(_10656 <= 0.0f)) {
      _10660 = _sunSizeAngleCosine;
      _10662 = (1.0f - _10660) * 6.2831855f;
      _10664 = _moonDirection.x;
      _10665 = _moonDirection.y;
      _10666 = _moonDirection.z;
      _10668 = _sunDirection.x;
      _10669 = _sunDirection.y;
      _10670 = _sunDirection.z;
      _10674 = acos(min(max(dot(float3(_10668, _10669, _10670), float3(_10664, _10665, _10666)), -1.0f), 1.0f));
      _10675 = _10674 * 57.295776f;
      _10677 = _moonSizeAngle;
      _10678 = _sunSizeAngle;
      if (_10675 > (_10677 + _10678)) {
        _10723 = (_10678 * _10678);
        _10724 = 0.0f;
      } else {
        _10688 = _10677 * _10677;
        _10689 = _10678 * _10678;
        if (!(_10675 <= (abs(_10678 - _10677) + 0.05f))) {
          _10694 = _10675 * _10675;
          _10697 = _10674 * 114.59155f;
          _10703 = acos(min(max((((_10694 + _10689) - _10688) / (_10697 * _10678)), -1.0f), 1.0f)) * 2.0f;
          _10711 = acos(min(max((((_10694 - _10689) + _10688) / (_10677 * _10697)), -1.0f), 1.0f)) * 2.0f;
          _10723 = _10689;
          _10724 = (((((_10711 * _10688) + (_10703 * _10689)) - (sin(_10703) * _10689)) - (sin(_10711) * _10688)) * 0.5f);
        } else {
          _10723 = _10689;
          _10724 = (min(_10689, _10688) * 3.1415927f);
        }
      }
      _10728 = _sunLightIntensity;
      _10729 = _sunLightPreset;
      _10732 = min(16.0f, (_10631 + -16.0f));
      _10740 = max(_10732, 0.0f);
      _10747 = (-0.0f - sqrt((_10740 + (_10629 * 2.0f)) * _10740)) / (_10740 + _10629);
      _10748 = (_10747 < 1.0f);
      if (!_10748) {
        _10760 = ((exp2(log2(saturate((_10747 + -1.0f) / (_10747 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      } else {
        _10760 = 0.99609375f;
      }
      _10762 = (exp2(log2(saturate((_10732 + -16.0f) / (_10631 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
      _10768 = _rayleighScatteringColor;
      _10781 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      float3 _rndx_beta_8910 = SkySpectralRayleighBeta(_10768);
      _10785 = _rndx_beta_8910.r + (_10781 * SKY_OZONE_1);
      _10786 = _rndx_beta_8910.g + (_10781 * SKY_OZONE_2);
      _10787 = _rndx_beta_8910.b + (_10781 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10788 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10762, _10760), 0.0f))).x) * -1.442695f;
      _10800 = _underwaterLightExtinction;
      _10801 = (_10800 == 0.0f);
      if (!_10801) {
        _10803 = _atmosphereSeaBaseline;
        _10805 = _underwaterExtinctionStartDepth;
        _10807 = _underwaterExtinctionEndDepth;
        _10812 = saturate(((_10803 - _10637) - _10805) / (_10807 - _10805));  // [sem: expr_sat]
      } else {
        _10812 = 0.0f;  // [sem: expr_sat]
      }
      _10814 = _underwatertExtinctionScale.x;
      _10816 = -0.0f - (_10814 * _10800);
      _10819 = _exposure0.x;
      _10821 = _inverseExposureBoostMax;
      _10822 = min(_10821, max(1.0f, _10819));
      _10828 = (((1.0f - saturate(_10724 / (_10723 * 3.1415927f))) * _10662) * ((_10729 * _10728) / (dot(float3(exp2(_10785 * _10788), exp2(_10786 * _10788), exp2(_10787 * _10788)), float3(0.299f, 0.587f, 0.114f)) * _10662))) * exp2(((_10812 * _10816) / _10822) * 1.442695f);
      _10829 = dot(float3(_71, _66, _73), float3(_10668, _10669, _10670));
      _10831 = _cloudPhaseConstFront;
      _10832 = _10831 * _10831;
      _10839 = (_10829 * _10829) + 1.0f;
      _10840 = _10832 + 1.0f;
      _10848 = (((1.0f - _10832) * 3.0f) / ((_10832 + 2.0f) * 2.0f)) * 0.07957747f;
      _10849 = (_10839 / exp2(log2(_10840 - ((_10829 * 2.0f) * _10831)) * 1.5f)) * _10848;
      _10850 = _cloudPhaseConstBack;
      _10851 = _10850 * _10850;
      _10857 = _10851 + 1.0f;
      _10858 = _10850 * -2.0f;
      _10865 = (((1.0f - _10851) * 3.0f) / ((_10851 + 2.0f) * 2.0f)) * 0.039788734f;
      _10867 = ((_10839 / exp2(log2(_10857 - (_10858 * _10829)) * 1.5f)) * _10865) + _10849;
      _10869 = _moonSizeAngleCosine;
      _10871 = _moonLightIntensity;
      _10872 = _moonLightPreset;
      _10874 = (1.0f - _10869) * 6.2831855f;
      if (!_10748) {
        _10886 = ((exp2(log2(saturate((_10747 + -1.0f) / (_10747 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      } else {
        _10886 = 0.99609375f;
      }
      _10889 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10762, _10886), 0.0f))).x) * -1.442695f;
      if (!_10801) {
        _10900 = _atmosphereSeaBaseline;
        _10902 = _underwaterExtinctionStartDepth;
        _10904 = _underwaterExtinctionEndDepth;
        _10909 = saturate(((_10900 - _10637) - _10902) / (_10904 - _10902));  // [sem: expr_sat]
      } else {
        _10909 = 0.0f;  // [sem: expr_sat]
      }
      if (!_10801) {
        _10915 = _atmosphereSeaBaseline;
        _10917 = _underwaterExtinctionStartDepth;
        _10919 = _underwaterExtinctionEndDepth;
        _10924 = saturate(((_10915 - _10637) - _10917) / (_10919 - _10917));  // [sem: expr_sat]
      } else {
        _10924 = 0.0f;  // [sem: expr_sat]
      }
      _10931 = ((((_10872 * _10871) / (dot(float3(exp2(_10889 * _10785), exp2(_10889 * _10786), exp2(_10889 * _10787)), float3(0.299f, 0.587f, 0.114f)) * _10874)) * _10874) * exp2(((_10909 * _10816) / _10822) * 1.442695f)) * exp2(((_10924 * _10816) / _10822) * 1.442695f);
      _10932 = dot(float3(_71, _66, _73), float3(_10664, _10665, _10666));
      _10934 = (_10932 * _10932) + 1.0f;
      _10935 = _10932 * 2.0f;
      _10942 = (_10934 / exp2(log2(_10840 - (_10935 * _10831)) * 1.5f)) * _10848;
      _10950 = ((_10934 / exp2(log2(_10857 - (_10858 * _10932)) * 1.5f)) * _10865) + _10942;
      _10951 = min(_10634, _10634);
      if (_83) {
        _10954 = _cloudDensityVolumeInfo.x;
        if (!((uint)((int)((uint)((uint)(_10954)) + (uint)(-1))) > (uint)15)) {
          _10958 = _cloudDensityVolumeInfo.y;
          if ((_10958 & 1) == 0) {
            _11160 = 0.0f;
            _11161 = 3.4028235e+38f;
            _11162 = ((int)((uint)((uint)(1) << (_10954 & 31)) + (uint)(-1)));
          } else {
            _10967 = 0;
            _10968 = 3.4028235e+38f;
            _10969 = 0.0f;
            _10970 = 0;
            while(true) {
              if ((uint)_10967 < (uint)_10954) {
                _10975 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[0].x;
                _10976 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[1].x;
                _10977 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[2].x;
                _10979 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[0].y;
                _10980 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[1].y;
                _10981 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[2].y;
                _10983 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[0].z;
                _10984 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[1].z;
                _10985 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[2].z;
                _10987 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[0].w;
                _10988 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[1].w;
                _10989 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10967]._relativeWorldToLocal)[2].w;
                _10993 = mad(_10983, _10639, mad(_10979, _10637, (_10975 * _10636))) + _10987;
                _10997 = mad(_10984, _10639, mad(_10980, _10637, (_10976 * _10636))) + _10988;
                _11001 = mad(_10985, _10639, mad(_10981, _10637, (_10977 * _10636))) + _10989;
                _11004 = mad(_10983, _73, mad(_10979, _66, (_10975 * _71)));
                _11007 = mad(_10984, _73, mad(_10980, _66, (_10976 * _71)));
                _11010 = mad(_10985, _73, mad(_10981, _66, (_10977 * _71)));
                _11011 = abs(_11004);
                bool __defer_10972_11016 = false;
                if (!(_11011 < 1e-06f) || !(abs(_10993) > 0.5f)) {
                  __defer_10972_11016 = true;
                } else {
                  _11150 = _10968;
                  _11151 = _10969;
                  _11152 = _10970;
                }
                if (__defer_10972_11016) {
                  _11017 = abs(_11007);
                  bool __defer_11016_11022 = false;
                  if (!(_11017 < 1e-06f) || !(abs(_10997) > 0.5f)) {
                    __defer_11016_11022 = true;
                  } else {
                    _11150 = _10968;
                    _11151 = _10969;
                    _11152 = _10970;
                  }
                  if (__defer_11016_11022) {
                    _11023 = abs(_11010);
                    bool __defer_11022_11028 = false;
                    if (!(_11023 < 1e-06f) || !(abs(_11001) > 0.5f)) {
                      __defer_11022_11028 = true;
                    } else {
                      _11150 = _10968;
                      _11151 = _10969;
                      _11152 = _10970;
                    }
                    if (__defer_11022_11028) {
                      _11038 = max(_11011, 1e-06f) * select((_11004 < 0.0f), -1.0f, 1.0f);
                      _11039 = max(_11017, 1e-06f) * select((_11007 < 0.0f), -1.0f, 1.0f);
                      _11040 = max(_11023, 1e-06f) * select((_11010 < 0.0f), -1.0f, 1.0f);
                      _11044 = (-0.5f - _10993) / _11038;
                      _11045 = (-0.5f - _10997) / _11039;
                      _11046 = (-0.5f - _11001) / _11040;
                      _11050 = (0.5f - _10993) / _11038;
                      _11051 = (0.5f - _10997) / _11039;
                      _11052 = (0.5f - _11001) / _11040;
                      _11063 = max(max(max(min(_11044, _11050), min(_11045, _11051)), min(_11046, _11052)), 0.0f);
                      _11064 = min(min(min(max(_11044, _11050), max(_11045, _11051)), max(_11046, _11052)), _10656);
                      if (!(_11064 < _11063)) {
                        _11068 = __3__37__0__0__g_cloudDensityVolumes[_10967]._shapeParameter.z;
                        _11069 = __3__37__0__0__g_cloudDensityVolumes[_10967]._shapeParameter.w;
                        _11071 = __3__37__0__0__g_cloudDensityVolumes[_10967]._macroNoiseParameter.y;
                        _11073 = __3__37__0__0__g_cloudDensityVolumes[_10967]._modeParameter.x;
                        _11076 = __3__37__0__0__g_cloudDensityVolumes[_10967]._tornadoParameter.x;
                        _11077 = __3__37__0__0__g_cloudDensityVolumes[_10967]._tornadoParameter.y;
                        _11082 = (max(_11071, 0.0f) * 0.5f) + (max(_11069, 0.0001f) - _11068);
                        if (_11073 == 1) {
                          _11087 = __3__37__0__0__g_cloudDensityVolumes[_10967]._animationParameter.x;
                          _11088 = __3__37__0__0__g_cloudDensityVolumes[_10967]._spiralParameter.z;
                          _11089 = __3__37__0__0__g_cloudDensityVolumes[_10967]._spiralParameter.y;
                          _11091 = __3__37__0__0__g_cloudDensityVolumes[_10967]._vortexParameter.w;
                          _11110 = (((_11082 + 1.001f) + max(_11087, 0.0f)) + (max(_11091, 0.0f) * 0.5f));
                          _11111 = (1.0f / max(max(_11089, _11088), 0.0001f));
                        } else {
                          if (_11073 == 2) {
                            _11110 = ((_11082 + 0.001f) + max(max(_11076, _11077), 0.0001f));
                            _11111 = 0.0f;
                          } else {
                            _11110 = (_11082 + 1.001f);
                            _11111 = 1.0f;
                          }
                        }
                        _11112 = _11110 * 0.5f;
                        if (!(_11112 <= 0.0f)) {
                          _11115 = _11111 * _10997;
                          _11116 = _11111 * _11007;
                          _11117 = dot(float3(_11004, _11116, _11010), float3(_11004, _11116, _11010));
                          _11120 = dot(float3(_10993, _11115, _11001), float3(_10993, _11115, _11001)) - (_11112 * _11112);
                          bool __defer_11114_11140 = false;
                          if (_11117 < 1e-12f) {
                            _11141 = (_11120 < 0.0f);
                            _11142 = _11063;
                            _11143 = _11064;
                            __defer_11114_11140 = true;
                          } else {
                            _11125 = dot(float3(_10993, _11115, _11001), float3(_11004, _11116, _11010));
                            _11128 = (_11125 * _11125) - (_11120 * _11117);
                            if (!(_11128 < 0.0f)) {
                              _11131 = sqrt(_11128);
                              _11135 = max(_11063, (((-0.0f - _11125) - _11131) / _11117));
                              _11138 = min(_11064, ((_11131 - _11125) / _11117));
                              _11141 = (_11138 >= _11135);
                              _11142 = _11135;
                              _11143 = _11138;
                              __defer_11114_11140 = true;
                            } else {
                              _11150 = _10968;
                              _11151 = _10969;
                              _11152 = _10970;
                            }
                          }
                          if (__defer_11114_11140) {
                            if (_11141) {
                              _11150 = min(_10968, _11142);
                              _11151 = max(_10969, _11143);
                              _11152 = ((int)(_10970) | (int)((int)((uint)(1) << _10967)));
                            } else {
                              _11150 = _10968;
                              _11151 = _10969;
                              _11152 = _10970;
                            }
                          }
                        } else {
                          _11150 = _10968;
                          _11151 = _10969;
                          _11152 = _10970;
                        }
                      } else {
                        _11150 = _10968;
                        _11151 = _10969;
                        _11152 = _10970;
                      }
                    }
                  }
                }
                _11153 = (int)(_10967) + (int)(1);
                if ((uint)_11153 < (uint)16) {
                  _10967 = _11153;
                  _10968 = _11150;
                  _10969 = _11151;
                  _10970 = _11152;
                  continue;
                } else {
                  _11156 = _11150;
                  _11157 = _11151;
                  _11158 = _11152;
                }
              } else {
                _11156 = _10968;
                _11157 = _10969;
                _11158 = _10970;
              }
              _11160 = _11156;
              _11161 = _11157;
              _11162 = _11158;
              break;
            }
          }
        } else {
          _11160 = 3.4028235e+38f;
          _11161 = 0.0f;
          _11162 = 0;
        }
        _11164 = _heightFogDensityVolumeInfo.x;
        if (!((uint)((int)((uint)((uint)(_11164)) + (uint)(-1))) > (uint)15)) {
          _11168 = _heightFogDensityVolumeInfo.y;
          if ((_11168 & 1) == 0) {
            _11292 = 0.0f;
            _11293 = 3.4028235e+38f;
            _11294 = ((int)((uint)((uint)(1) << (_11164 & 31)) + (uint)(-1)));
          } else {
            _11177 = 0;
            _11178 = 3.4028235e+38f;
            _11179 = 0.0f;
            _11180 = 0;
            while(true) {
              if ((uint)_11177 < (uint)_11164) {
                _11185 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[0].x;
                _11186 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[1].x;
                _11187 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[2].x;
                _11189 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[0].y;
                _11190 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[1].y;
                _11191 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[2].y;
                _11193 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[0].z;
                _11194 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[1].z;
                _11195 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[2].z;
                _11197 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[0].w;
                _11198 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[1].w;
                _11199 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11177]._relativeWorldToLocal)[2].w;
                _11203 = mad(_11193, _10639, mad(_11189, _10637, (_11185 * _10636))) + _11197;
                _11207 = mad(_11194, _10639, mad(_11190, _10637, (_11186 * _10636))) + _11198;
                _11211 = mad(_11195, _10639, mad(_11191, _10637, (_11187 * _10636))) + _11199;
                _11214 = mad(_11193, _73, mad(_11189, _66, (_11185 * _71)));
                _11217 = mad(_11194, _73, mad(_11190, _66, (_11186 * _71)));
                _11220 = mad(_11195, _73, mad(_11191, _66, (_11187 * _71)));
                _11221 = abs(_11214);
                bool __defer_11182_11226 = false;
                if (!(_11221 < 1e-06f) || !(abs(_11203) > 0.5f)) {
                  __defer_11182_11226 = true;
                } else {
                  _11282 = _11178;
                  _11283 = _11179;
                  _11284 = _11180;
                }
                if (__defer_11182_11226) {
                  _11227 = abs(_11217);
                  bool __defer_11226_11232 = false;
                  if (!(_11227 < 1e-06f) || !(abs(_11207) > 0.5f)) {
                    __defer_11226_11232 = true;
                  } else {
                    _11282 = _11178;
                    _11283 = _11179;
                    _11284 = _11180;
                  }
                  if (__defer_11226_11232) {
                    _11233 = abs(_11220);
                    bool __defer_11232_11238 = false;
                    if (!(_11233 < 1e-06f) || !(abs(_11211) > 0.5f)) {
                      __defer_11232_11238 = true;
                    } else {
                      _11282 = _11178;
                      _11283 = _11179;
                      _11284 = _11180;
                    }
                    if (__defer_11232_11238) {
                      _11248 = max(_11221, 1e-06f) * select((_11214 < 0.0f), -1.0f, 1.0f);
                      _11249 = max(_11227, 1e-06f) * select((_11217 < 0.0f), -1.0f, 1.0f);
                      _11250 = max(_11233, 1e-06f) * select((_11220 < 0.0f), -1.0f, 1.0f);
                      _11254 = (-0.5f - _11203) / _11248;
                      _11255 = (-0.5f - _11207) / _11249;
                      _11256 = (-0.5f - _11211) / _11250;
                      _11260 = (0.5f - _11203) / _11248;
                      _11261 = (0.5f - _11207) / _11249;
                      _11262 = (0.5f - _11211) / _11250;
                      _11273 = max(max(max(min(_11254, _11260), min(_11255, _11261)), min(_11256, _11262)), 0.0f);
                      _11274 = min(min(min(max(_11254, _11260), max(_11255, _11261)), max(_11256, _11262)), _10656);
                      if (!(_11274 < _11273)) {
                        _11282 = min(_11178, _11273);
                        _11283 = max(_11179, _11274);
                        _11284 = ((int)(_11180) | (int)((int)((uint)(1) << _11177)));
                      } else {
                        _11282 = _11178;
                        _11283 = _11179;
                        _11284 = _11180;
                      }
                    }
                  }
                }
                _11285 = (int)(_11177) + (int)(1);
                if ((uint)_11285 < (uint)16) {
                  _11177 = _11285;
                  _11178 = _11282;
                  _11179 = _11283;
                  _11180 = _11284;
                  continue;
                } else {
                  _11288 = _11282;
                  _11289 = _11283;
                  _11290 = _11284;
                }
              } else {
                _11288 = _11178;
                _11289 = _11179;
                _11290 = _11180;
              }
              _11292 = _11288;
              _11293 = _11289;
              _11294 = _11290;
              break;
            }
          }
        } else {
          _11292 = 3.4028235e+38f;
          _11293 = 0.0f;
          _11294 = 0;
        }
        _11300 = log2(exp2(log2(max(1.0f, (_10634 * 0.00033333333f))) * 0.0078125f));
        _11305 = 0.0f;
        _11306 = 0.0f;
        _11307 = 0.0f;
        _11308 = 0.0f;
        _11309 = 0.0f;
        _11310 = 0.0f;
        _11311 = 0.0f;
        _11312 = 0.0f;
        _11313 = 0.0f;
        _11314 = 0.0f;
        _11315 = 0;
        _11316 = 0;
        _11317 = 128.0f;
        _11318 = 1;
        _11319 = 0.0f;
        _11320 = 0.0f;
        _11321 = 0.0f;
        _11322 = 0.0f;
        while(true) {
          _11324 = (float)((int)(_11315));
          _11334 = (((exp2(select(((uint)_11315 < (uint)12), (_11324 * 0.33f), (_11324 + -8.039999f)) * _11300) + -1.0f) * (_10951 + -128.0f)) / (exp2(_11300 * 128.0f) + -1.0f)) + 128.0f;
          _11335 = min(_11334, _10656);
          _11337 = max(0.0f, (_11335 - _11317));
          _11339 = (_11337 * _80) + _11317;
          _11341 = _distanceScale;
          _11342 = _11341 * _11337;
          _11346 = (_11339 * _71) + _10636;
          _11347 = (_11339 * _66) + _10637;
          _11348 = (_11339 * _73) + _10639;
          _11350 = _climateTextureSize.x;
          _11351 = _climateTextureSize.y;
          _11354 = (float)((int)((int)(_11350) >> 1));
          _11355 = (float)((int)((int)(_11351) >> 1));
          _11357 = _climateTextureOnePixelMeter.x;
          _11358 = _climateTextureOnePixelMeter.y;
          _11363 = (float)((int)(_11350));
          _11364 = (float)((int)(_11351));
          _11370 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_11354 + (_11346 / _11357)) / _11363), (1.0f - ((_11355 + (_11348 / _11358)) / _11364))), 0.0f);
          _11377 = select(and((_11339 >= _11160), (_11339 <= _11161)), _11162, 0);
          _11381 = select(and((_11335 >= _11160), (_11335 <= _11161)), _11162, 0);
          _11385 = select(and((_11339 >= _11292), (_11339 <= _11293)), _11294, 0);
          _11389 = (_11335 * _71) + _10636;
          _11390 = (_11335 * _66) + _10637;
          _11391 = (_11335 * _73) + _10639;
          _11393 = _viewPos.x;
          _11394 = _viewPos.z;
          _11395 = _11389 - _11393;
          _11396 = _11391 - _11394;
          _11400 = sqrt((_11395 * _11395) + (_11396 * _11396));
          _11402 = _cloudAltitude;
          _11407 = _11402 - (max(((_11400 * _11400) + -400000.0f), 0.0f) * 1e-06f);
          _11409 = _cloudAlpha;
          _11410 = _cloudBaseScale;
          _11411 = _11410 * 0.0004f;
          _11412 = _cloudBaseContrast;
          _11413 = _11412 * 10.0f;
          _11415 = _cloudThickness;
          _11417 = _earthRadius;
          _11419 = _11417 + _11390;
          _11428 = ((sqrt(((_11391 * _11391) + (_11389 * _11389)) + (_11419 * _11419)) - _11407) - _11417) / _11415;
          if (!or((_11428 < 0.0f), (_11428 > 1.0f))) {
            _11434 = _cloudBaseDensity;
            _11440 = _cloudSeed;
            _11442 = _time.x;
            _11443 = _cloudFlow;
            _11444 = _cloudScrollMultiplier;
            _11449 = _11411 * _11389;
            _11451 = _11411 * _11391;
            _11453 = ((_11411 * (_11390 - _11407)) - _11440) - (((_11444 * 0.001f) * _11443) * _11442);
            _11454 = _cloudScroll.x;
            _11455 = _cloudScroll.y;
            _11456 = _11411 * _11454;
            _11458 = _11411 * _11455;
            _11485 = 1.0f - sqrt(saturate((1.0f - _11428) * 1.4285715f));
            _11487 = saturate(_11428 * 10.0f);  // [sem: expr_sat]
            _11491 = max((_11485 * 0.5f), ((_11485 * _11485) * _11485));
            _11492 = _11413 + 1.0f;
            _11494 = (_11370.x + -1.55f) + (saturate((_11434 * 0.5f) + 0.175f) * 3.0f);
            _11504 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_11449 * 0.7f) + 0.37f) - (_11458 * 0.3600427f)) - (_11456 * 0.9863413f)), (_11453 + 0.29f), ((((_11451 * 0.7f) + 0.71f) - (_11458 * 0.9863413f)) + (_11456 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_11494 / _11492)) * ((_11412 * 12.857142f) + 1.2857143f)) - _11491) * _11487;
            _11511 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_11449 - (_11456 * 5.0f)), _11453, (_11451 - (_11458 * 5.0f))), 0.0f)).x) + -0.5f) * _11492) + _11494) - _11491) * _11487;
            if (!and((_11504 <= 0.0f), (_11511 <= 0.0f))) {
              _11522 = ((1.0f - ((1.0f - _11511) * (1.0f - _11504))) * _11409);
            } else {
              _11522 = 0.0f;
            }
          } else {
            _11522 = 0.0f;
          }
          _11523 = _cloudFadeRange;
          _11524 = (_11523 > 1e-05f);
          if (_11524) {
            _11526 = _cloudNear;
            _11534 = saturate((((1.0f - _11526) * _11400) / max(1e-05f, _11523)) + _11526);  // [sem: expr_sat]
          } else {
            _11534 = 1.0f;  // [sem: expr_sat]
          }
          _11537 = _cloudDensityVolumeInfo.x;
          _11539 = select(((uint)_11537 < (uint)17), _11537, 0);
          _11540 = (_11539 == 0);
          if (!or((_11381 == 0), _11540)) {
            _11544 = _cloudDensityVolumeInfo.y;
            _11546 = ((_11544 & 32) != 0);
            _11550 = 0.0f;
            _11551 = 0;
            while(true) {
              if ((uint)_11551 < (uint)_11539) {
                if (!((((int)((uint)(1) << _11551)) & _11381) == 0)) {
                  _11560 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[0].x;
                  _11561 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[1].x;
                  _11562 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[2].x;
                  _11564 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[0].y;
                  _11565 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[1].y;
                  _11566 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[2].y;
                  _11568 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[0].z;
                  _11569 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[1].z;
                  _11570 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[2].z;
                  _11572 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[0].w;
                  _11573 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[1].w;
                  _11574 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11551]._relativeWorldToLocal)[2].w;
                  _11578 = mad(_11568, _11391, mad(_11564, _11390, (_11560 * _11389))) + _11572;
                  _11582 = mad(_11569, _11391, mad(_11565, _11390, (_11561 * _11389))) + _11573;
                  _11586 = mad(_11570, _11391, mad(_11566, _11390, (_11562 * _11389))) + _11574;
                  _11588 = abs(_11582);
                  _11594 = max((abs(_11578) + -0.5f), max((_11588 + -0.5f), (abs(_11586) + -0.5f)));
                  if (!(_11594 >= 0.0f)) {
                    _11598 = __3__37__0__0__g_cloudDensityVolumes[_11551]._shapeParameter.y;
                    _11601 = max((saturate(_11598) * 0.5f), 0.0001f);
                    _11604 = saturate((_11601 + _11594) / _11601);  // [sem: expr_sat]
                    _11609 = 1.0f - ((_11604 * _11604) * (3.0f - (_11604 * 2.0f)));
                    if (!(_11609 <= 0.0f)) {
                      bool __defer_11611_11637 = false;
                      if (!(_11546) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_11578 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_11582 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_11586 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_11551)) << 3))), 0))).x) > 0.5f)) {
                        __defer_11611_11637 = true;
                      } else {
                        _11945 = _11550;
                      }
                      if (__defer_11611_11637) {
                        _11638 = __3__37__0__0__g_cloudDensityVolumes[_11551]._shapeParameter.x;
                        if ((_11544 & 96) == 96) {
                          _11945 = ((_11609 * _11638) + _11550);
                        } else {
                          _11643 = __3__37__0__0__g_cloudDensityVolumes[_11551]._shapeParameter.z;
                          _11644 = __3__37__0__0__g_cloudDensityVolumes[_11551]._shapeParameter.w;
                          _11646 = __3__37__0__0__g_cloudDensityVolumes[_11551]._macroNoiseParameter.x;
                          _11647 = __3__37__0__0__g_cloudDensityVolumes[_11551]._macroNoiseParameter.y;
                          _11648 = __3__37__0__0__g_cloudDensityVolumes[_11551]._macroNoiseParameter.z;
                          _11649 = __3__37__0__0__g_cloudDensityVolumes[_11551]._macroNoiseParameter.w;
                          _11651 = __3__37__0__0__g_cloudDensityVolumes[_11551]._detailNoiseParameter.z;
                          _11652 = __3__37__0__0__g_cloudDensityVolumes[_11551]._detailNoiseParameter.w;
                          _11654 = __3__37__0__0__g_cloudDensityVolumes[_11551]._modeParameter.x;
                          _11655 = __3__37__0__0__g_cloudDensityVolumes[_11551]._modeParameter.y;
                          _11657 = __3__37__0__0__g_cloudDensityVolumes[_11551]._vortexParameter.x;
                          _11658 = __3__37__0__0__g_cloudDensityVolumes[_11551]._vortexParameter.y;
                          _11659 = __3__37__0__0__g_cloudDensityVolumes[_11551]._vortexParameter.z;
                          _11660 = __3__37__0__0__g_cloudDensityVolumes[_11551]._vortexParameter.w;
                          _11662 = __3__37__0__0__g_cloudDensityVolumes[_11551]._spiralParameter.x;
                          _11663 = __3__37__0__0__g_cloudDensityVolumes[_11551]._spiralParameter.y;
                          _11664 = __3__37__0__0__g_cloudDensityVolumes[_11551]._spiralParameter.z;
                          _11665 = __3__37__0__0__g_cloudDensityVolumes[_11551]._spiralParameter.w;
                          _11667 = __3__37__0__0__g_cloudDensityVolumes[_11551]._animationParameter.x;
                          _11668 = __3__37__0__0__g_cloudDensityVolumes[_11551]._animationParameter.y;
                          _11669 = __3__37__0__0__g_cloudDensityVolumes[_11551]._animationParameter.w;
                          _11671 = __3__37__0__0__g_cloudDensityVolumes[_11551]._flowParameter.x;
                          _11672 = __3__37__0__0__g_cloudDensityVolumes[_11551]._flowParameter.y;
                          _11673 = __3__37__0__0__g_cloudDensityVolumes[_11551]._flowParameter.z;
                          _11675 = __3__37__0__0__g_cloudDensityVolumes[_11551]._tornadoParameter.x;
                          _11676 = __3__37__0__0__g_cloudDensityVolumes[_11551]._tornadoParameter.y;
                          _11677 = __3__37__0__0__g_cloudDensityVolumes[_11551]._tornadoParameter.z;
                          _11678 = __3__37__0__0__g_cloudDensityVolumes[_11551]._tornadoParameter.w;
                          bool __defer_11642_11715 = false;
                          if (_11546) {
                            __defer_11642_11715 = true;
                          } else {
                            _11684 = (max(_11647, 0.0f) * 0.5f) + (max(_11644, 0.0001f) - _11643);
                            if (_11654 == 1) {
                              _11706 = (((_11684 + 1.001f) + max(_11667, 0.0f)) + (max(_11660, 0.0f) * 0.5f));
                              _11707 = (1.0f / max(max(_11663, _11664), 0.0001f));
                            } else {
                              if (_11654 == 2) {
                                _11706 = ((_11684 + 0.001f) + max(max(_11675, _11676), 0.0001f));
                                _11707 = 0.0f;
                              } else {
                                _11706 = (_11684 + 1.001f);
                                _11707 = 1.0f;
                              }
                            }
                            _11708 = _11706 * 0.5f;
                            _11709 = _11707 * _11582;
                            if (_11708 > 0.0f) {
                              if (dot(float3(_11578, _11709, _11586), float3(_11578, _11709, _11586)) < (_11708 * _11708)) {
                                __defer_11642_11715 = true;
                              } else {
                                _11945 = _11550;
                              }
                            } else {
                              _11945 = _11550;
                            }
                          }
                          if (__defer_11642_11715) {
                            _11717 = _time.x;
                            _11722 = sqrt((_11586 * _11586) + (_11578 * _11578)) * 2.0f;
                            _11726 = saturate(1.0f - (_11722 / max(_11658, 0.0001f)));  // [sem: expr_sat]
                            _11727 = _11717 * _11669;
                            _11728 = (_11654 == 1);
                            _11729 = (_11654 == 2);
                            bool __defer_11715_11839 = false;
                            bool __defer_11715_11828 = false;
                            if (_11728) {
                              _11806 = exp2(log2(_11726) * max(_11665, 0.0001f));
                              _11808 = max(_11664, 0.0001f);
                              _11812 = _11582 / (((max(_11663, 0.0001f) - _11808) * _11806) + _11808);
                              _11819 = (((_11726 * _11726) * _11657) * ((_11722 * _11659) + _11582)) - (_11726 * _11727);
                              _11820 = sin(_11819);
                              _11821 = cos(_11819);
                              _11824 = (_11821 * _11578) - (_11820 * _11586);
                              _11827 = (_11821 * _11586) + (_11820 * _11578);
                              if (_11729) {
                                _11829 = 0.0f;
                                _11830 = 1.0f;
                                _11831 = _11806;
                                _11832 = _11726;
                                _11833 = _11824;
                                _11834 = _11812;
                                _11835 = _11827;
                                __defer_11715_11828 = true;
                              } else {
                                _11840 = _11806;
                                _11841 = _11824;
                                _11842 = _11812;
                                _11843 = _11827;
                                __defer_11715_11839 = true;
                              }
                            } else {
                              if (_11729) {
                                _11733 = saturate(_11582 + 0.5f);  // [sem: expr_sat]
                                _11739 = max(_11675, 0.0001f);
                                _11742 = ((max(_11676, 0.0001f) - _11739) * exp2(log2(_11733) * max(_11677, 0.0001f))) + _11739;
                                _11744 = atan(_11586 / _11578);
                                _11747 = (_11578 < 0.0f);
                                _11748 = (_11578 == 0.0f);
                                _11749 = (_11586 >= 0.0f);
                                _11750 = (_11586 < 0.0f);
                                _11760 = max(((float)((uint)((uint)(_11655)))), 1.0f);
                                _11761 = _11733 * _11659;
                                _11772 = _11742 * _11652;
                                _11774 = max((_11742 - _11772), 0.0f);
                                _11775 = _11722 - _11774;
                                _11776 = _11774 * (acos(min(max(cos(((((_11761 * -6.2831855f) - _11727) + select(and(_11748, _11749), 1.5707964f, select(and(_11748, _11750), -1.5707964f, select(and(_11747, _11750), (_11744 + -3.1415927f), select(and(_11747, _11749), (_11744 + 3.1415927f), _11744))))) * _11760) + _11662), -1.0f), 1.0f)) / _11760);
                                _11781 = _11722 - _11742;
                                _11790 = saturate(1.0f - (_11722 / _11742));  // [sem: expr_sat]
                                _11793 = ((_11790 + _11761) * _11657) - _11727;
                                _11794 = sin(_11793);
                                _11795 = cos(_11793);
                                _11829 = ((saturate(_11660) * (((-0.0f - _11781) - _11772) + sqrt((_11775 * _11775) + (_11776 * _11776)))) + _11781);
                                _11830 = _11742;
                                _11831 = 0.0f;
                                _11832 = _11790;
                                _11833 = ((_11795 * _11578) - (_11794 * _11586));
                                _11834 = _11582;
                                _11835 = ((_11795 * _11586) + (_11794 * _11578));
                                __defer_11715_11828 = true;
                              } else {
                                _11840 = 0.0f;
                                _11841 = _11578;
                                _11842 = _11582;
                                _11843 = _11586;
                                __defer_11715_11839 = true;
                              }
                            }
                            if (__defer_11715_11828) {
                              _11855 = _11830;
                              _11856 = _11831;
                              _11857 = _11832;
                              _11858 = _11833;
                              _11859 = _11834;
                              _11860 = _11835;
                              _11861 = max(_11829, ((_11588 * 2.0f) + -1.0f));
                            }
                            if (__defer_11715_11839) {
                              _11844 = _11841 * 2.0f;
                              _11845 = _11842 * 2.0f;
                              _11846 = _11843 * 2.0f;
                              _11855 = 1.0f;
                              _11856 = _11840;
                              _11857 = _11726;
                              _11858 = _11841;
                              _11859 = _11842;
                              _11860 = _11843;
                              _11861 = (sqrt(((_11845 * _11845) + (_11844 * _11844)) + (_11846 * _11846)) + -1.0f);
                            }
                            if (_11647 > 0.0f) {
                              _11864 = _11717 * _11668;
                              _11868 = max(_11646, 0.0001f);
                              _11886 = (_11861 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_11864 * _11671) + _11648) + (_11868 * _11858)), (((_11864 * _11672) + _11649) + (_11868 * _11859)), (((_11864 * _11673) + _11651) + (_11868 * _11860))), 0.0f)).x) + -0.5f) * _11647));
                            } else {
                              _11886 = _11861;
                            }
                            if (and(_11728, (_11660 > 0.0f))) {
                              _11891 = atan(_11586 / _11578);
                              _11894 = (_11578 < 0.0f);
                              _11895 = (_11578 == 0.0f);
                              _11896 = (_11586 >= 0.0f);
                              _11897 = (_11586 < 0.0f);
                              _11919 = (_11886 - (((_11660 * 0.5f) * _11857) * cos(((((_11722 * _11659) - _11727) + select(and(_11895, _11896), 1.5707964f, select(and(_11895, _11897), -1.5707964f, select(and(_11894, _11897), (_11891 + -3.1415927f), select(and(_11894, _11896), (_11891 + 3.1415927f), _11891))))) * max(((float)((uint)((uint)(_11655)))), 1.0f)) + _11662)));
                            } else {
                              _11919 = _11886;
                            }
                            if (and(_11729, (_11678 > 0.0f))) {
                              _11927 = max(_11919, ((_11855 * _11678) - _11722));
                            } else {
                              _11927 = _11919;
                            }
                            _11929 = max(_11644, 0.0001f);
                            _11935 = saturate((((_11643 - (_11856 * _11667)) + _11927) + _11929) / (_11929 * 2.0f));  // [sem: expr_sat]
                            _11945 = (((_11609 * _11638) * (1.0f - ((_11935 * _11935) * (3.0f - (_11935 * 2.0f))))) + _11550);
                          }
                        }
                      }
                    } else {
                      _11945 = _11550;
                    }
                  } else {
                    _11945 = _11550;
                  }
                } else {
                  _11945 = _11550;
                }
                _11946 = (int)(_11551) + (int)(1);
                if ((uint)_11946 < (uint)16) {
                  _11550 = _11945;
                  _11551 = _11946;
                  continue;
                } else {
                  _11949 = _11945;
                }
              } else {
                _11949 = _11550;
              }
              break;
              break;
            }
            _11952 = saturate(_11949);  // [sem: _11949_sat]
          } else {
            _11952 = 0.0f;  // [sem: _11949_sat]
          }
          _11955 = (saturate(_11952 + (_11534 * _11522)) > 0.001f);
          if (and((_11316 != 0), _11955)) {
            _16233 = _11322;
            _16234 = _11321;
            _16235 = _11320;
            _16236 = _11319;
            _16237 = _11318;
            _16238 = 0;
            _16239 = _11317;
            _16240 = 0;
            _16241 = ((int)((uint)((uint)(_11315)) + (uint)(-2)));
            _16242 = _11314;
            _16243 = _11313;
            _16244 = _11312;
            _16245 = _11311;
            _16246 = _11310;
            _16247 = _11309;
            _16248 = _11308;
            _16249 = _11307;
            _16250 = _11306;
            _16251 = _11305;
          } else {
            _11961 = ((uint)_11315 < (uint)126);
            _11963 = ((int)(uint)(_11955)) ^ 1;
            _11966 = (uint)((uint)(_11315)) + (uint)((uint)(select(_11961, _11963, 0)));
            _11968 = _11415 + _11402;
            if (!(_11334 < _10656) || !(or(and((_11294 != 0), (_11334 < _11293)), or(and((_11162 != 0), (_11334 < _11161)), (_11347 < _11968))))) {
              _11982 = (_10637 > _11968);
            } else {
              _11982 = true;
            }
            _11995 = _11347 + _10629;
            _11996 = _11346 * _11346;
            _11998 = _11348 * _11348;
            _11999 = _11998 + _11996;
            _12001 = sqrt(_11999 + (_11995 * _11995));
            _12002 = _11346 / _12001;
            _12003 = _11995 / _12001;
            _12004 = _11348 / _12001;
            _12005 = _12001 - _11417;
            if (_12005 > 0.0f) {
              _12008 = dot(float3(_12002, _12003, _12004), float3(_71, _66, _73));
              _12010 = _sunDirection.x;
              _12011 = _sunDirection.y;
              _12012 = _sunDirection.z;
              _12015 = _atmosphereThickness;
              _12018 = min(max(_12005, 16.0f), (_12015 + -16.0f));
              _12026 = max(_12018, 0.0f);
              _12033 = (-0.0f - sqrt((_12026 + (_11417 * 2.0f)) * _12026)) / (_12026 + _11417);
              _12034 = (_12008 > _12033);
              if (_12034) {
                _12056 = ((exp2(log2(saturate((_12008 - _12033) / (1.0f - _12033))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _12056 = ((exp2(log2(saturate((_12033 - _12008) / (_12033 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _12058 = (exp2(log2(saturate((_12018 + -16.0f) / (_12015 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
              _12065 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_12058, _12056, ((1.0f - exp2(-1.1541561f - (dot(float3(_12002, _12003, _12004), float3(_12010, _12011, _12012)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _12070 = _moonDirection.x;
              _12071 = _moonDirection.y;
              _12072 = _moonDirection.z;
              if (_12034) {
                _12095 = ((exp2(log2(saturate((_12008 - _12033) / (1.0f - _12033))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _12095 = ((exp2(log2(saturate((_12033 - _12008) / (_12033 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _12101 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_12058, _12095, ((1.0f - exp2(-1.1541561f - (dot(float3(_12002, _12003, _12004), float3(_12070, _12071, _12072)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _12109 = _12065.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12110 = _12065.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12111 = _12065.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12112 = (_12101.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12113 = (_12101.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12114 = (_12101.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _12109 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12110 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12111 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12112 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12113 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _12114 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _12116 = _moonDirection.x;
            _12117 = _moonDirection.y;
            _12118 = _moonDirection.z;
            _12120 = _sunDirection.x;
            _12121 = _sunDirection.y;
            _12122 = _sunDirection.z;
            _12123 = max(_12005, 0.01f);
            _12124 = -0.0f - _12123;
            _12126 = _rayleighScaledHeight;
            _12128 = _mieScaledHeight;
            _12133 = exp2((_12124 / _12126) * 1.442695f);
            _12134 = exp2((_12124 / _12128) * 1.442695f);
            _12135 = _11346 - _11393;
            _12136 = _11348 - _11394;
            _12139 = (_12135 * _12135) + (_12136 * _12136);
            _12140 = sqrt(_12139);
            _12144 = max(((_12140 * _12140) + -400000.0f), 0.0f) * 1e-06f;
            _12145 = _11402 - _12144;
            _12147 = _cloudDetailScale;
            _12148 = _12147 * 0.004f;
            _12149 = _cloudDetailRatio;
            _12150 = _11417 + _11347;
            _12156 = (((-0.0f - _11417) - _12145) + sqrt((_12150 * _12150) + _11999)) / _11415;
            if (!or((_12156 < 0.0f), (_12156 > 1.0f))) {
              _12162 = _cloudBaseDensity;
              _12168 = _cloudSeed;
              _12170 = _time.x;
              _12171 = _cloudFlow;
              _12172 = _cloudScrollMultiplier;
              _12176 = (((_12172 * 0.001f) * _12171) * _12170) + _12168;
              _12177 = _11347 - _12145;
              _12178 = _11411 * _11346;
              _12180 = _11411 * _11348;
              _12181 = (_12177 * _11411) - _12176;
              _12182 = _cloudScroll.x;
              _12183 = _cloudScroll.y;
              _12184 = _11410 * -0.0019999999f;
              _12185 = _12184 * _12182;
              _12186 = _12184 * _12183;
              _12193 = _11411 * _12182;
              _12194 = _11411 * _12183;
              _12197 = (_12193 * -0.9863413f) - (_12194 * 0.3600427f);
              _12200 = (_12193 * 0.3600427f) - (_12194 * 0.9863413f);
              _12214 = 1.0f - sqrt(saturate((1.0f - _12156) * 1.4285715f));
              _12216 = saturate(_12156 * 10.0f);  // [sem: expr_sat]
              _12220 = max((_12214 * 0.5f), ((_12214 * _12214) * _12214));
              _12221 = _11413 + 1.0f;
              _12223 = (_11370.x + -1.55f) + (saturate((_12162 * 0.5f) + 0.175f) * 3.0f);
              _12233 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12178 * 0.7f) + 0.37f) + _12197), (_12181 + 0.29f), (((_12180 * 0.7f) + 0.71f) + _12200)), 0.0f)).x) + -0.5f) + (_12223 / _12221)) * ((_11412 * 12.857142f) + 1.2857143f)) - _12220) * _12216;
              _12240 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_12185 + _12178), _12181, (_12186 + _12180)), 0.0f)).x) + -0.5f) * _12221) + _12223) - _12220) * _12216;
              if (!and((_12233 <= 0.0f), (_12240 <= 0.0f))) {
                _12245 = _12148 * _11346;
                _12247 = _12148 * _11348;
                _12248 = _12148 / _11411;
                _12253 = (_12148 * _12177) - (_12248 * _12176);
                _12262 = saturate(max((_12140 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _12264 = 1.884f - (_12262 * 1.413f);
                _12265 = _12264 * _12148;
                _12266 = _12265 * _11346;
                _12268 = _12265 * _11348;
                _12272 = -1.2355001f - (_12262 * 0.7065f);
                _12273 = _12193 * _12272;
                _12274 = _12194 * _12272;
                _12282 = (_12265 * _12177) - ((_12176 * 4.355f) * _12248);
                _12289 = (saturate(_12156 * 4.0f) * 0.8f) + 0.2f;
                _12290 = _12197 * 1.4285715f;
                _12291 = _12200 * 1.4285715f;
                [branch]
                if (_12233 > 0.0f) {
                  _12314 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12248 * _12290) + _12245), _12253, ((_12248 * _12291) + _12247)), 0.0f)).x)) * _12289) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12273 + (_12264 * _12290)) * _12248) + _12266), _12282, (((_12274 + (_12264 * _12291)) * _12248) + _12268)), 0.0f)).x));
                } else {
                  _12314 = 0.0f;
                }
                _12315 = _12314 * _12149;
                _12322 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12248 * _12185) + _12245), _12253, ((_12248 * _12186) + _12247)), 0.0f)).x)) * _12149) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12273 + (_12264 * _12185)) * _12248) + _12266), _12282, (((_12274 + (_12264 * _12186)) * _12248) + _12268)), 0.0f)).x)) * _12289;
                _12333 = ((1.0f - ((1.0f - saturate((_12240 - _12322) / (1.0f - _12322))) * (1.0f - saturate((_12233 - _12315) / (1.0f - _12315))))) * _11409);
              } else {
                _12333 = 0.0f;
              }
            } else {
              _12333 = 0.0f;
            }
            if (_11524) {
              _12335 = _cloudNear;
              _12343 = saturate(((_12140 * (1.0f - _12335)) / max(1e-05f, _11523)) + _12335);  // [sem: expr_sat]
            } else {
              _12343 = 1.0f;  // [sem: expr_sat]
            }
            _12344 = _12343 * _12333;
            if (!or((_11377 == 0), _11540)) {
              _12348 = _cloudDensityVolumeInfo.y;
              _12350 = ((_12348 & 32) != 0);
              _12352 = 0.0f;
              _12353 = 0.0f;
              _12354 = 0.0f;
              _12355 = 0.0f;
              _12356 = 0;
              while(true) {
                if ((uint)_12356 < (uint)_11539) {
                  if (!((((int)((uint)(1) << _12356)) & _11377) == 0)) {
                    _12365 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[0].x;
                    _12366 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[1].x;
                    _12367 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[2].x;
                    _12369 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[0].y;
                    _12370 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[1].y;
                    _12371 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[2].y;
                    _12373 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[0].z;
                    _12374 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[1].z;
                    _12375 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[2].z;
                    _12377 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[0].w;
                    _12378 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[1].w;
                    _12379 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12356]._relativeWorldToLocal)[2].w;
                    _12383 = mad(_12373, _11348, mad(_12369, _11347, (_12365 * _11346))) + _12377;
                    _12387 = mad(_12374, _11348, mad(_12370, _11347, (_12366 * _11346))) + _12378;
                    _12391 = mad(_12375, _11348, mad(_12371, _11347, (_12367 * _11346))) + _12379;
                    _12393 = abs(_12387);
                    _12399 = max((abs(_12383) + -0.5f), max((_12393 + -0.5f), (abs(_12391) + -0.5f)));
                    if (!(_12399 >= 0.0f)) {
                      _12403 = __3__37__0__0__g_cloudDensityVolumes[_12356]._shapeParameter.y;
                      _12406 = max((saturate(_12403) * 0.5f), 0.0001f);
                      _12409 = saturate((_12406 + _12399) / _12406);  // [sem: expr_sat]
                      _12414 = 1.0f - ((_12409 * _12409) * (3.0f - (_12409 * 2.0f)));
                      if (!(_12414 <= 0.0f)) {
                        bool __defer_12416_12442 = false;
                        if (!(_12350) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_12383 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_12387 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_12391 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_12356)) << 3))), 0))).x) > 0.5f)) {
                          __defer_12416_12442 = true;
                        } else {
                          _12794 = _12352;
                          _12795 = _12353;
                          _12796 = _12354;
                          _12797 = _12355;
                        }
                        if (__defer_12416_12442) {
                          _12443 = __3__37__0__0__g_cloudDensityVolumes[_12356]._shapeParameter.x;
                          _12444 = __3__37__0__0__g_cloudDensityVolumes[_12356]._shapeParameter.z;
                          _12445 = __3__37__0__0__g_cloudDensityVolumes[_12356]._shapeParameter.w;
                          _12447 = __3__37__0__0__g_cloudDensityVolumes[_12356]._macroNoiseParameter.x;
                          _12448 = __3__37__0__0__g_cloudDensityVolumes[_12356]._macroNoiseParameter.y;
                          _12449 = __3__37__0__0__g_cloudDensityVolumes[_12356]._macroNoiseParameter.z;
                          _12450 = __3__37__0__0__g_cloudDensityVolumes[_12356]._macroNoiseParameter.w;
                          _12452 = __3__37__0__0__g_cloudDensityVolumes[_12356]._detailNoiseParameter.x;
                          _12453 = __3__37__0__0__g_cloudDensityVolumes[_12356]._detailNoiseParameter.y;
                          _12454 = __3__37__0__0__g_cloudDensityVolumes[_12356]._detailNoiseParameter.z;
                          _12455 = __3__37__0__0__g_cloudDensityVolumes[_12356]._detailNoiseParameter.w;
                          _12457 = __3__37__0__0__g_cloudDensityVolumes[_12356]._modeParameter.x;
                          _12458 = __3__37__0__0__g_cloudDensityVolumes[_12356]._modeParameter.y;
                          _12460 = __3__37__0__0__g_cloudDensityVolumes[_12356]._vortexParameter.x;
                          _12461 = __3__37__0__0__g_cloudDensityVolumes[_12356]._vortexParameter.y;
                          _12462 = __3__37__0__0__g_cloudDensityVolumes[_12356]._vortexParameter.z;
                          _12463 = __3__37__0__0__g_cloudDensityVolumes[_12356]._vortexParameter.w;
                          _12465 = __3__37__0__0__g_cloudDensityVolumes[_12356]._spiralParameter.x;
                          _12466 = __3__37__0__0__g_cloudDensityVolumes[_12356]._spiralParameter.y;
                          _12467 = __3__37__0__0__g_cloudDensityVolumes[_12356]._spiralParameter.z;
                          _12468 = __3__37__0__0__g_cloudDensityVolumes[_12356]._spiralParameter.w;
                          _12470 = __3__37__0__0__g_cloudDensityVolumes[_12356]._animationParameter.x;
                          _12471 = __3__37__0__0__g_cloudDensityVolumes[_12356]._animationParameter.y;
                          _12472 = __3__37__0__0__g_cloudDensityVolumes[_12356]._animationParameter.z;
                          _12473 = __3__37__0__0__g_cloudDensityVolumes[_12356]._animationParameter.w;
                          _12475 = __3__37__0__0__g_cloudDensityVolumes[_12356]._flowParameter.x;
                          _12476 = __3__37__0__0__g_cloudDensityVolumes[_12356]._flowParameter.y;
                          _12477 = __3__37__0__0__g_cloudDensityVolumes[_12356]._flowParameter.z;
                          _12479 = __3__37__0__0__g_cloudDensityVolumes[_12356]._tornadoParameter.x;
                          _12480 = __3__37__0__0__g_cloudDensityVolumes[_12356]._tornadoParameter.y;
                          _12481 = __3__37__0__0__g_cloudDensityVolumes[_12356]._tornadoParameter.z;
                          _12482 = __3__37__0__0__g_cloudDensityVolumes[_12356]._tornadoParameter.w;
                          _12484 = __3__37__0__0__g_cloudDensityVolumes[_12356]._scatteringTint.x;
                          _12485 = __3__37__0__0__g_cloudDensityVolumes[_12356]._scatteringTint.y;
                          _12486 = __3__37__0__0__g_cloudDensityVolumes[_12356]._scatteringTint.z;
                          bool __defer_12442_12523 = false;
                          if (_12350) {
                            __defer_12442_12523 = true;
                          } else {
                            _12492 = (max(_12448, 0.0f) * 0.5f) + (max(_12445, 0.0001f) - _12444);
                            if (_12457 == 1) {
                              _12514 = (((_12492 + 1.001f) + max(_12470, 0.0f)) + (max(_12463, 0.0f) * 0.5f));
                              _12515 = (1.0f / max(max(_12466, _12467), 0.0001f));
                            } else {
                              if (_12457 == 2) {
                                _12514 = ((_12492 + 0.001f) + max(max(_12479, _12480), 0.0001f));
                                _12515 = 0.0f;
                              } else {
                                _12514 = (_12492 + 1.001f);
                                _12515 = 1.0f;
                              }
                            }
                            _12516 = _12514 * 0.5f;
                            _12517 = _12515 * _12387;
                            if (_12516 > 0.0f) {
                              if (dot(float3(_12383, _12517, _12391), float3(_12383, _12517, _12391)) < (_12516 * _12516)) {
                                __defer_12442_12523 = true;
                              } else {
                                _12794 = _12352;
                                _12795 = _12353;
                                _12796 = _12354;
                                _12797 = _12355;
                              }
                            } else {
                              _12794 = _12352;
                              _12795 = _12353;
                              _12796 = _12354;
                              _12797 = _12355;
                            }
                          }
                          if (__defer_12442_12523) {
                            _12525 = _time.x;
                            _12530 = sqrt((_12391 * _12391) + (_12383 * _12383)) * 2.0f;
                            _12534 = saturate(1.0f - (_12530 / max(_12461, 0.0001f)));  // [sem: expr_sat]
                            _12535 = _12525 * _12473;
                            _12536 = (_12457 == 1);
                            _12537 = (_12457 == 2);
                            bool __defer_12523_12647 = false;
                            bool __defer_12523_12636 = false;
                            if (_12536) {
                              _12614 = exp2(log2(_12534) * max(_12468, 0.0001f));
                              _12616 = max(_12467, 0.0001f);
                              _12620 = _12387 / (((max(_12466, 0.0001f) - _12616) * _12614) + _12616);
                              _12627 = (((_12534 * _12534) * _12460) * ((_12530 * _12462) + _12387)) - (_12534 * _12535);
                              _12628 = sin(_12627);
                              _12629 = cos(_12627);
                              _12632 = (_12629 * _12383) - (_12628 * _12391);
                              _12635 = (_12629 * _12391) + (_12628 * _12383);
                              if (_12537) {
                                _12637 = 0.0f;
                                _12638 = 1.0f;
                                _12639 = _12614;
                                _12640 = _12534;
                                _12641 = _12632;
                                _12642 = _12620;
                                _12643 = _12635;
                                __defer_12523_12636 = true;
                              } else {
                                _12648 = _12614;
                                _12649 = _12632;
                                _12650 = _12620;
                                _12651 = _12635;
                                __defer_12523_12647 = true;
                              }
                            } else {
                              if (_12537) {
                                _12541 = saturate(_12387 + 0.5f);  // [sem: expr_sat]
                                _12547 = max(_12479, 0.0001f);
                                _12550 = ((max(_12480, 0.0001f) - _12547) * exp2(log2(_12541) * max(_12481, 0.0001f))) + _12547;
                                _12552 = atan(_12391 / _12383);
                                _12555 = (_12383 < 0.0f);
                                _12556 = (_12383 == 0.0f);
                                _12557 = (_12391 >= 0.0f);
                                _12558 = (_12391 < 0.0f);
                                _12568 = max(((float)((uint)((uint)(_12458)))), 1.0f);
                                _12569 = _12541 * _12462;
                                _12580 = _12550 * _12455;
                                _12582 = max((_12550 - _12580), 0.0f);
                                _12583 = _12530 - _12582;
                                _12584 = _12582 * (acos(min(max(cos(((((_12569 * -6.2831855f) - _12535) + select(and(_12556, _12557), 1.5707964f, select(and(_12556, _12558), -1.5707964f, select(and(_12555, _12558), (_12552 + -3.1415927f), select(and(_12555, _12557), (_12552 + 3.1415927f), _12552))))) * _12568) + _12465), -1.0f), 1.0f)) / _12568);
                                _12589 = _12530 - _12550;
                                _12598 = saturate(1.0f - (_12530 / _12550));  // [sem: expr_sat]
                                _12601 = ((_12598 + _12569) * _12460) - _12535;
                                _12602 = sin(_12601);
                                _12603 = cos(_12601);
                                _12637 = ((saturate(_12463) * (((-0.0f - _12589) - _12580) + sqrt((_12583 * _12583) + (_12584 * _12584)))) + _12589);
                                _12638 = _12550;
                                _12639 = 0.0f;
                                _12640 = _12598;
                                _12641 = ((_12603 * _12383) - (_12602 * _12391));
                                _12642 = _12387;
                                _12643 = ((_12603 * _12391) + (_12602 * _12383));
                                __defer_12523_12636 = true;
                              } else {
                                _12648 = 0.0f;
                                _12649 = _12383;
                                _12650 = _12387;
                                _12651 = _12391;
                                __defer_12523_12647 = true;
                              }
                            }
                            if (__defer_12523_12636) {
                              _12663 = _12638;
                              _12664 = _12639;
                              _12665 = _12640;
                              _12666 = _12641;
                              _12667 = _12642;
                              _12668 = _12643;
                              _12669 = max(_12637, ((_12393 * 2.0f) + -1.0f));
                            }
                            if (__defer_12523_12647) {
                              _12652 = _12649 * 2.0f;
                              _12653 = _12650 * 2.0f;
                              _12654 = _12651 * 2.0f;
                              _12663 = 1.0f;
                              _12664 = _12648;
                              _12665 = _12534;
                              _12666 = _12649;
                              _12667 = _12650;
                              _12668 = _12651;
                              _12669 = (sqrt(((_12653 * _12653) + (_12652 * _12652)) + (_12654 * _12654)) + -1.0f);
                            }
                            if (_12448 > 0.0f) {
                              _12672 = _12525 * _12471;
                              _12676 = max(_12447, 0.0001f);
                              _12694 = (_12669 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12672 * _12475) + _12449) + (_12676 * _12666)), (((_12672 * _12476) + _12450) + (_12676 * _12667)), (((_12672 * _12477) + _12454) + (_12676 * _12668))), 0.0f)).x) + -0.5f) * _12448));
                            } else {
                              _12694 = _12669;
                            }
                            if (and(_12536, (_12463 > 0.0f))) {
                              _12699 = atan(_12391 / _12383);
                              _12702 = (_12383 < 0.0f);
                              _12703 = (_12383 == 0.0f);
                              _12704 = (_12391 >= 0.0f);
                              _12705 = (_12391 < 0.0f);
                              _12727 = (_12694 - (((_12463 * 0.5f) * _12665) * cos(((((_12530 * _12462) - _12535) + select(and(_12703, _12704), 1.5707964f, select(and(_12703, _12705), -1.5707964f, select(and(_12702, _12705), (_12699 + -3.1415927f), select(and(_12702, _12704), (_12699 + 3.1415927f), _12699))))) * max(((float)((uint)((uint)(_12458)))), 1.0f)) + _12465)));
                            } else {
                              _12727 = _12694;
                            }
                            if (and(_12537, (_12482 > 0.0f))) {
                              _12735 = max(_12727, ((_12663 * _12482) - _12530));
                            } else {
                              _12735 = _12727;
                            }
                            _12737 = max(_12445, 0.0001f);
                            _12743 = saturate((((_12444 - (_12664 * _12470)) + _12735) + _12737) / (_12737 * 2.0f));  // [sem: expr_sat]
                            _12748 = 1.0f - ((_12743 * _12743) * (3.0f - (_12743 * 2.0f)));
                            if (!or((_12748 >= 1.0f), or((_12453 <= 0.0f), (_12748 <= 0.0f)))) {
                              _12755 = _12525 * _12472;
                              _12759 = max(_12452, 0.0001f);
                              _12783 = saturate(_12748 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12755 * _12475) + _12449) + (_12759 * _12666)), (((_12755 * _12476) + _12450) + (_12759 * _12667)), (((_12755 * _12477) + _12454) + (_12759 * _12668))), 0.0f)).x) * _12453) * saturate(1.0f - abs((_12748 * 2.0f) + -1.0f))));
                            } else {
                              _12783 = _12748;  // [sem: expr_sat]
                            }
                            _12785 = (_12414 * _12443) * _12783;
                            _12794 = (_12785 + _12352);
                            _12795 = ((_12785 * _12484) + _12353);
                            _12796 = ((_12785 * _12485) + _12354);
                            _12797 = ((_12785 * _12486) + _12355);
                          }
                        }
                      } else {
                        _12794 = _12352;
                        _12795 = _12353;
                        _12796 = _12354;
                        _12797 = _12355;
                      }
                    } else {
                      _12794 = _12352;
                      _12795 = _12353;
                      _12796 = _12354;
                      _12797 = _12355;
                    }
                  } else {
                    _12794 = _12352;
                    _12795 = _12353;
                    _12796 = _12354;
                    _12797 = _12355;
                  }
                  _12798 = (int)(_12356) + (int)(1);
                  if ((uint)_12798 < (uint)16) {
                    _12352 = _12794;
                    _12353 = _12795;
                    _12354 = _12796;
                    _12355 = _12797;
                    _12356 = _12798;
                    continue;
                  } else {
                    _12801 = _12794;
                    _12802 = _12795;
                    _12803 = _12796;
                    _12804 = _12797;
                  }
                } else {
                  _12801 = _12352;
                  _12802 = _12353;
                  _12803 = _12354;
                  _12804 = _12355;
                }
                break;
                break;
              }
              if (_12801 > 1e-06f) {
                _12807 = max(_12801, 1e-06f);
                _12812 = (_12802 / _12807);
                _12813 = (_12803 / _12807);
                _12814 = (_12804 / _12807);
              } else {
                _12812 = 1.0f;
                _12813 = 1.0f;
                _12814 = 1.0f;
              }
              _12817 = saturate(_12801);  // [sem: _12801_sat]
              _12818 = _12812;
              _12819 = _12813;
              _12820 = _12814;
            } else {
              _12817 = 0.0f;  // [sem: _12801_sat]
              _12818 = 1.0f;
              _12819 = 1.0f;
              _12820 = 1.0f;
            }
            _12821 = _12817 + _12344;
            if (_12821 > 1e-06f) {
              _12830 = max(_12821, 1e-06f);
              _12835 = (((_12818 * _12817) + _12344) / _12830);
              _12836 = (((_12819 * _12817) + _12344) / _12830);
              _12837 = (((_12820 * _12817) + _12344) / _12830);
            } else {
              _12835 = 1.0f;
              _12836 = 1.0f;
              _12837 = 1.0f;
            }
            _12838 = saturate(_12821);  // [sem: _12821_sat]
            _12839 = _viewPos.y;
            _12840 = _11347 - _12839;
            _12843 = sqrt(_12139 + (_12840 * _12840));
            _12847 = _heightFogScale;
            _12849 = max(1e-06f, (_12847 * 0.0025f));
            _12850 = _cloudScroll.x;
            _12851 = _cloudScroll.y;
            _12852 = _12849 * _12850;
            _12853 = _12849 * _12851;
            _12854 = _12849 * _11346;
            _12855 = _12849 * _11347;
            _12856 = _12849 * _11348;
            _12858 = _heightScaleMin;
            _12859 = _heightScaleMax;
            _12882 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12854 * 6.393882f) - (_12852 * 1.871f)), (_12855 * 6.393882f), ((_12856 * 6.393882f) - (_12853 * 1.871f))), 0.0f);
            _12888 = _heightFogNoiseRange_reserved.x;
            _12890 = saturate(1.0f - _12888);  // [sem: expr_sat]
            _12896 = _heightFogDensityVolumeInfo.x;
            _12898 = select(((uint)_12896 < (uint)17), _12896, 0);
            if (!or((_11385 == 0), (_12898 == 0))) {
              _12904 = 0.0f;
              _12905 = 0.0f;
              _12906 = 0.0f;
              _12907 = 0.0f;
              _12908 = 0.0f;
              _12909 = 0.0f;
              _12910 = 0.0f;
              _12911 = 0.0f;
              _12912 = 0;
              while(true) {
                if ((uint)_12912 < (uint)_12898) {
                  if (!((((int)((uint)(1) << _12912)) & _11385) == 0)) {
                    _12921 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[0].x;
                    _12922 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[1].x;
                    _12923 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[2].x;
                    _12925 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[0].y;
                    _12926 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[1].y;
                    _12927 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[2].y;
                    _12929 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[0].z;
                    _12930 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[1].z;
                    _12931 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[2].z;
                    _12933 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[0].w;
                    _12934 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[1].w;
                    _12935 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12912]._relativeWorldToLocal)[2].w;
                    _12937 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._fogParameter.x;
                    _12938 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._fogParameter.y;
                    _12939 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._fogParameter.z;
                    _12940 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._fogParameter.w;
                    _12942 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._maskParameter.y;
                    _12944 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._shapeParameter.x;
                    _12945 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._shapeParameter.z;
                    _12947 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._scatteringTint.x;
                    _12948 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._scatteringTint.y;
                    _12949 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._scatteringTint.z;
                    _12953 = mad(_12929, _11348, mad(_12925, _11347, (_12921 * _11346))) + _12933;
                    _12957 = mad(_12930, _11348, mad(_12926, _11347, (_12922 * _11346))) + _12934;
                    _12961 = mad(_12931, _11348, mad(_12927, _11347, (_12923 * _11346))) + _12935;
                    _12963 = saturate(_12944) * 0.5f;
                    _12967 = 0.5f - _12963;
                    _12968 = abs(_12953) - _12967;
                    _12969 = abs(_12957) - _12967;
                    _12970 = abs(_12961) - _12967;
                    _12971 = max(_12968, 0.0f);
                    _12972 = max(_12969, 0.0f);
                    _12973 = max(_12970, 0.0f);
                    _12984 = min(max(_12968, max(_12969, _12970)), 0.0f) + (sqrt(((_12972 * _12972) + (_12971 * _12971)) + (_12973 * _12973)) - _12963);
                    if (!(_12984 >= 0.0f)) {
                      _12987 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._shapeParameter.y;
                      _12988 = __3__37__0__0__g_heightFogDensityVolumes[_12912]._maskParameter.x;
                      _12991 = max((saturate(_12988) * 0.5f), 0.0001f);
                      _12993 = saturate(_12987) * 0.25f;
                      bool __branch_chain_12986;
                      if (!(_12993 > 0.0f)) {
                        _13013 = _12984;
                        __branch_chain_12986 = true;
                      } else {
                        if (!(_12984 > ((-0.0f - _12991) - _12993))) {
                          _13013 = _12984;
                          __branch_chain_12986 = true;
                        } else {
                          _13000 = max(_12945, 0.0001f);
                          _13010 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_13000 * _12953), (_13000 * _12957), (_13000 * _12961)), 0.0f)).x)) * _12993) + _12984;
                          if (!(_13010 >= 0.0f)) {
                            _13013 = _13010;
                            __branch_chain_12986 = true;
                          } else {
                            _13023 = 0.0f;
                            __branch_chain_12986 = false;
                          }
                        }
                      }
                      if (__branch_chain_12986) {
                        _13016 = saturate((_13013 + _12991) / _12991);  // [sem: expr_sat]
                        _13023 = (1.0f - ((_13016 * _13016) * (3.0f - (_13016 * 2.0f))));
                      }
                    } else {
                      _13023 = 0.0f;
                    }
                    _13024 = _13023 * _12942;
                    if (!(_13024 <= 0.0f)) {
                      _13043 = (_13024 + _12904);
                      _13044 = ((_13024 * _12937) + _12905);
                      _13045 = ((_13024 * _12938) + _12906);
                      _13046 = ((_13024 * _12939) + _12907);
                      _13047 = ((_13024 * _12940) + _12908);
                      _13048 = ((_13024 * _12947) + _12909);
                      _13049 = ((_13024 * _12948) + _12910);
                      _13050 = ((_13024 * _12949) + _12911);
                    } else {
                      _13043 = _12904;
                      _13044 = _12905;
                      _13045 = _12906;
                      _13046 = _12907;
                      _13047 = _12908;
                      _13048 = _12909;
                      _13049 = _12910;
                      _13050 = _12911;
                    }
                  } else {
                    _13043 = _12904;
                    _13044 = _12905;
                    _13045 = _12906;
                    _13046 = _12907;
                    _13047 = _12908;
                    _13048 = _12909;
                    _13049 = _12910;
                    _13050 = _12911;
                  }
                  _13051 = (int)(_12912) + (int)(1);
                  if ((uint)_13051 < (uint)16) {
                    _12904 = _13043;
                    _12905 = _13044;
                    _12906 = _13045;
                    _12907 = _13046;
                    _12908 = _13047;
                    _12909 = _13048;
                    _12910 = _13049;
                    _12911 = _13050;
                    _12912 = _13051;
                    continue;
                  } else {
                    _13054 = _13043;
                    _13055 = _13044;
                    _13056 = _13045;
                    _13057 = _13046;
                    _13058 = _13047;
                    _13059 = _13048;
                    _13060 = _13049;
                    _13061 = _13050;
                  }
                } else {
                  _13054 = _12904;
                  _13055 = _12905;
                  _13056 = _12906;
                  _13057 = _12907;
                  _13058 = _12908;
                  _13059 = _12909;
                  _13060 = _12910;
                  _13061 = _12911;
                }
                break;
                break;
              }
              if (_13054 > 1e-06f) {
                _13064 = 1.0f / _13054;
                _13074 = (_13064 * _13059);
                _13075 = (_13064 * _13060);
                _13076 = (_13064 * _13061);
                _13077 = (_13064 * _13058);
                _13078 = (_13064 * _13055);
                _13079 = (_13064 * _13056);
                _13080 = (_13064 * _13057);
                _13081 = saturate(_13054);  // [sem: _13054_sat]
              } else {
                _13074 = 1.0f;
                _13075 = 1.0f;
                _13076 = 1.0f;
                _13077 = 1.0f;
                _13078 = 0.0f;
                _13079 = 0.0f;
                _13080 = 0.0f;
                _13081 = 0.0f;  // [sem: _13054_sat]
              }
            } else {
              _13074 = 1.0f;
              _13075 = 1.0f;
              _13076 = 1.0f;
              _13077 = 1.0f;
              _13078 = 0.0f;
              _13079 = 0.0f;
              _13080 = 0.0f;
              _13081 = 0.0f;  // [sem: _13054_sat]
            }
            _13082 = saturate(_12817);  // [sem: _12801_sat_sat]
            _13084 = (1.0f - _13082) * _13081;
            _13091 = (_13082 * (_12835 - _13074)) + _13074;
            _13092 = (_13082 * (_12836 - _13075)) + _13075;
            _13093 = (_13082 * (_12837 - _13076)) + _13076;
            _13094 = _heightFogFalloff;
            _13101 = _heightFogBaseline;
            _13107 = _heightFogDensity;
            _13108 = exp2((_13094 * -0.14426951f) * max(0.001f, (_12123 - _13101))) * _13107;
            _13114 = exp2((_13080 * -0.14426951f) * max(0.001f, (_12123 - _13079))) * _13078;
            _13122 = (((_13084 * (_13077 + -1.0f)) + 1.0f) * _11370.y) * exp2((((_13084 * (_13080 - _13094)) + _13094) * -0.14426951f) * max(0.001f, ((_12123 - _12858) - ((_12859 - _12858) * _11370.z))));
            _13123 = _13114 * _13084;
            _13126 = _13122 + (_13108 * (1.0f - _13084));
            _13127 = _13126 + _13123;
            _13128 = (_13127 > 1e-06f);
            if (_13128) {
              _13150 = ((_13126 + (_13123 * _13091)) / _13127);
              _13151 = ((_13126 + (_13123 * _13092)) / _13127);
              _13152 = ((_13126 + (_13123 * _13093)) / _13127);
            } else {
              _13150 = (((_13091 + -1.0f) * _13084) + 1.0f);
              _13151 = (((_13092 + -1.0f) * _13084) + 1.0f);
              _13152 = (((_13093 + -1.0f) * _13084) + 1.0f);
            }
            _13154 = select(_13128, (_13123 / _13127), _13084);
            _13161 = ((saturate(_12843 * 0.0078125f) * 2.0f) * ((((1.0f - _12890) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12854 * 0.5127f) - _12852), (_12855 * 0.5127f), ((_12856 * 0.5127f) - _12853)), 0.0f)).x))) * (((0.5f - _12882.x) * saturate((_12843 + -300.0f) * 0.0025f)) + _12882.x)) + _12890)) * ((lerp(_13108, _13114, _13084)) + _13122);
            _13162 = _11347 - _11402;
            _13164 = (_12144 + _13162) / _11415;
            _13167 = or((_12121 > 0.0f), (_12121 > _12117));
            _13168 = select(_13167, _12120, _12116);
            _13169 = select(_13167, _12121, _12117);
            _13170 = select(_13167, _12122, _12118);
            _13171 = (_13169 > 0.0f);
            _13180 = ((0.5f - (((float)((int)((int)((int)(uint)(_13171)) - (int)((int)(uint)((int)(_13169 < 0.0f)))))) * 0.5f)) * _11415) + _12145;
            if (_11347 < _12145) {
              _13183 = dot(float3(0.0f, 1.0f, 0.0f), float3(_13168, _13169, _13170));
              _13189 = select((abs(_13183) < 1e-08f), 1e+08f, ((_13180 - dot(float3(0.0f, 1.0f, 0.0f), float3(_11346, _11347, _11348))) / _13183));
              _13195 = ((_13189 * _13168) + _11346);
              _13196 = _13180;
              _13197 = ((_13189 * _13170) + _11348);
            } else {
              _13195 = _11346;
              _13196 = _11347;
              _13197 = _11348;
            }
            _13210 = _cloudScatteringCoefficient;
            _13211 = _13210 / _11341;
            _13216 = abs(_13169);
            _13218 = saturate(_13216 * 4.0f);  // [sem: expr_sat]
            _13220 = (_13218 * _13218) * exp2(((_11341 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_13195 - _11393) * 5e-05f) + 0.5f), ((_13196 - _11402) / _11415), (((_13197 - _11394) * 5e-05f) + 0.5f)), 0.0f)).x)) * _13211);
            _13226 = ((1.0f - _13220) * saturate((_13162 - _11415) * 0.1f)) + _13220;
            _13229 = -0.0f - _13211;
            _13230 = (log2(_13226) * 0.6931472f) / _13229;
            _13234 = (log2(max(_13226, 0.5f)) * 0.6931472f) / _13229;
            bool __branch_chain_13194;
            if (and((_13164 >= 0.0f), (_13164 <= 1.0f))) {
              _13241 = 16;
              __branch_chain_13194 = true;
            } else {
              if (_12817 > 0.001f) {
                _13241 = 8;
                __branch_chain_13194 = true;
              } else {
                _15682 = _13230;
                _15683 = _13234;
                __branch_chain_13194 = false;
              }
            }
            if (__branch_chain_13194) {
              if (_12838 > 0.001f) {
                _13245 = _cloudDensityVolumeInfo.y;
                if (or((!(_12817 > 0.001f)), ((_13241 & _13245) == 0))) {
                  _13339 = (_11347 - _12145) / _11415;
                  if (and(and((_13339 >= 0.0f), (_13339 <= 1.0f)), (_13216 > 0.001f))) {
                    _13354 = min(300.0f, (((_12145 - _11347) + select(_13171, _11415, 0.0f)) / _13169));
                  } else {
                    _13354 = 300.0f;
                  }
                  if (!((uint)((int)((uint)((uint)(_11537)) + (uint)(-1))) > (uint)15)) {
                    if ((_13245 & 1) == 0) {
                      _13559 = 0.0f;
                      _13560 = 3.4028235e+38f;
                      _13561 = ((int)((uint)((uint)(1) << (_11537 & 31)) + (uint)(-1)));
                    } else {
                      _13366 = 0;
                      _13367 = 3.4028235e+38f;
                      _13368 = 0.0f;
                      _13369 = 0;
                      while(true) {
                        if ((uint)_13366 < (uint)_11537) {
                          _13374 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[0].x;
                          _13375 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[1].x;
                          _13376 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[2].x;
                          _13378 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[0].y;
                          _13379 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[1].y;
                          _13380 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[2].y;
                          _13382 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[0].z;
                          _13383 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[1].z;
                          _13384 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[2].z;
                          _13386 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[0].w;
                          _13387 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[1].w;
                          _13388 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13366]._relativeWorldToLocal)[2].w;
                          _13392 = mad(_13382, _11348, mad(_13378, _11347, (_13374 * _11346))) + _13386;
                          _13396 = mad(_13383, _11348, mad(_13379, _11347, (_13375 * _11346))) + _13387;
                          _13400 = mad(_13384, _11348, mad(_13380, _11347, (_13376 * _11346))) + _13388;
                          _13403 = mad(_13382, _13170, mad(_13378, _13169, (_13374 * _13168)));
                          _13406 = mad(_13383, _13170, mad(_13379, _13169, (_13375 * _13168)));
                          _13409 = mad(_13384, _13170, mad(_13380, _13169, (_13376 * _13168)));
                          _13410 = abs(_13403);
                          bool __defer_13371_13415 = false;
                          if (!(_13410 < 1e-06f) || !(abs(_13392) > 0.5f)) {
                            __defer_13371_13415 = true;
                          } else {
                            _13549 = _13367;
                            _13550 = _13368;
                            _13551 = _13369;
                          }
                          if (__defer_13371_13415) {
                            _13416 = abs(_13406);
                            bool __defer_13415_13421 = false;
                            if (!(_13416 < 1e-06f) || !(abs(_13396) > 0.5f)) {
                              __defer_13415_13421 = true;
                            } else {
                              _13549 = _13367;
                              _13550 = _13368;
                              _13551 = _13369;
                            }
                            if (__defer_13415_13421) {
                              _13422 = abs(_13409);
                              bool __defer_13421_13427 = false;
                              if (!(_13422 < 1e-06f) || !(abs(_13400) > 0.5f)) {
                                __defer_13421_13427 = true;
                              } else {
                                _13549 = _13367;
                                _13550 = _13368;
                                _13551 = _13369;
                              }
                              if (__defer_13421_13427) {
                                _13437 = max(_13410, 1e-06f) * select((_13403 < 0.0f), -1.0f, 1.0f);
                                _13438 = max(_13416, 1e-06f) * select((_13406 < 0.0f), -1.0f, 1.0f);
                                _13439 = max(_13422, 1e-06f) * select((_13409 < 0.0f), -1.0f, 1.0f);
                                _13443 = (-0.5f - _13392) / _13437;
                                _13444 = (-0.5f - _13396) / _13438;
                                _13445 = (-0.5f - _13400) / _13439;
                                _13449 = (0.5f - _13392) / _13437;
                                _13450 = (0.5f - _13396) / _13438;
                                _13451 = (0.5f - _13400) / _13439;
                                _13462 = max(max(max(min(_13443, _13449), min(_13444, _13450)), min(_13445, _13451)), 0.0f);
                                _13463 = min(min(min(max(_13443, _13449), max(_13444, _13450)), max(_13445, _13451)), 3.4028235e+38f);
                                if (!(_13463 < _13462)) {
                                  _13467 = __3__37__0__0__g_cloudDensityVolumes[_13366]._shapeParameter.z;
                                  _13468 = __3__37__0__0__g_cloudDensityVolumes[_13366]._shapeParameter.w;
                                  _13470 = __3__37__0__0__g_cloudDensityVolumes[_13366]._macroNoiseParameter.y;
                                  _13472 = __3__37__0__0__g_cloudDensityVolumes[_13366]._modeParameter.x;
                                  _13475 = __3__37__0__0__g_cloudDensityVolumes[_13366]._tornadoParameter.x;
                                  _13476 = __3__37__0__0__g_cloudDensityVolumes[_13366]._tornadoParameter.y;
                                  _13481 = (max(_13470, 0.0f) * 0.5f) + (max(_13468, 0.0001f) - _13467);
                                  if (_13472 == 1) {
                                    _13486 = __3__37__0__0__g_cloudDensityVolumes[_13366]._animationParameter.x;
                                    _13487 = __3__37__0__0__g_cloudDensityVolumes[_13366]._spiralParameter.z;
                                    _13488 = __3__37__0__0__g_cloudDensityVolumes[_13366]._spiralParameter.y;
                                    _13490 = __3__37__0__0__g_cloudDensityVolumes[_13366]._vortexParameter.w;
                                    _13509 = (((_13481 + 1.001f) + max(_13486, 0.0f)) + (max(_13490, 0.0f) * 0.5f));
                                    _13510 = (1.0f / max(max(_13488, _13487), 0.0001f));
                                  } else {
                                    if (_13472 == 2) {
                                      _13509 = ((_13481 + 0.001f) + max(max(_13475, _13476), 0.0001f));
                                      _13510 = 0.0f;
                                    } else {
                                      _13509 = (_13481 + 1.001f);
                                      _13510 = 1.0f;
                                    }
                                  }
                                  _13511 = _13509 * 0.5f;
                                  if (!(_13511 <= 0.0f)) {
                                    _13514 = _13510 * _13396;
                                    _13515 = _13510 * _13406;
                                    _13516 = dot(float3(_13403, _13515, _13409), float3(_13403, _13515, _13409));
                                    _13519 = dot(float3(_13392, _13514, _13400), float3(_13392, _13514, _13400)) - (_13511 * _13511);
                                    bool __defer_13513_13539 = false;
                                    if (_13516 < 1e-12f) {
                                      _13540 = (_13519 < 0.0f);
                                      _13541 = _13462;
                                      _13542 = _13463;
                                      __defer_13513_13539 = true;
                                    } else {
                                      _13524 = dot(float3(_13392, _13514, _13400), float3(_13403, _13515, _13409));
                                      _13527 = (_13524 * _13524) - (_13519 * _13516);
                                      if (!(_13527 < 0.0f)) {
                                        _13530 = sqrt(_13527);
                                        _13534 = max(_13462, (((-0.0f - _13524) - _13530) / _13516));
                                        _13537 = min(_13463, ((_13530 - _13524) / _13516));
                                        _13540 = (_13537 >= _13534);
                                        _13541 = _13534;
                                        _13542 = _13537;
                                        __defer_13513_13539 = true;
                                      } else {
                                        _13549 = _13367;
                                        _13550 = _13368;
                                        _13551 = _13369;
                                      }
                                    }
                                    if (__defer_13513_13539) {
                                      if (_13540) {
                                        _13549 = min(_13367, _13541);
                                        _13550 = max(_13368, _13542);
                                        _13551 = ((int)(_13369) | (int)((int)((uint)(1) << _13366)));
                                      } else {
                                        _13549 = _13367;
                                        _13550 = _13368;
                                        _13551 = _13369;
                                      }
                                    }
                                  } else {
                                    _13549 = _13367;
                                    _13550 = _13368;
                                    _13551 = _13369;
                                  }
                                } else {
                                  _13549 = _13367;
                                  _13550 = _13368;
                                  _13551 = _13369;
                                }
                              }
                            }
                          }
                          _13552 = (int)(_13366) + (int)(1);
                          if ((uint)_13552 < (uint)16) {
                            _13366 = _13552;
                            _13367 = _13549;
                            _13368 = _13550;
                            _13369 = _13551;
                            continue;
                          } else {
                            _13555 = _13549;
                            _13556 = _13550;
                            _13557 = _13551;
                          }
                        } else {
                          _13555 = _13367;
                          _13556 = _13368;
                          _13557 = _13369;
                        }
                        _13559 = _13555;
                        _13560 = _13556;
                        _13561 = _13557;
                        break;
                      }
                    }
                  } else {
                    _13559 = 3.4028235e+38f;
                    _13560 = 0.0f;
                    _13561 = 0;
                  }
                  _13562 = _13354 * 0.2f;
                  _13566 = _13354 * 0.1f;
                  _13574 = 0.0f;
                  _13575 = _13562;
                  _13576 = (_13562 * _13168);
                  _13577 = (_13562 * _13169);
                  _13578 = (_13562 * _13170);
                  _13579 = _13566;
                  _13580 = ((_13566 * _13168) + _11346);
                  _13581 = ((_13566 * _13169) + _11347);
                  _13582 = ((_13566 * _13170) + _11348);
                  _13583 = 0;
                  while(true) {
                    _13587 = select(and((_13579 >= _13559), (_13579 <= _13560)), _13561, 0);
                    _13588 = _13581 + _11417;
                    _13592 = (_13582 * _13582) + (_13580 * _13580);
                    _13596 = _earthRadius;
                    _13597 = -0.0f - _13596;
                    _13598 = sqrt(_13592 + (_13588 * _13588)) - _13596;
                    _13600 = _viewPos.x;
                    _13601 = _viewPos.z;
                    _13602 = _13580 - _13600;
                    _13603 = _13582 - _13601;
                    _13607 = sqrt((_13602 * _13602) + (_13603 * _13603));
                    _13609 = _cloudAltitude;
                    _13613 = max(((_13607 * _13607) + -400000.0f), 0.0f) * 1e-06f;
                    _13617 = _cloudThickness;
                    _13618 = ((_13598 - _13609) + _13613) / _13617;
                    _13619 = (_13587 == 0);
                    bool __defer_13573_14315 = false;
                    bool __defer_13573_13632 = false;
                    if (!(_13619) || ((_13619) && (!(or((_13618 < 0.0f), (_13618 > 1.0f)))))) {
                      __defer_13573_13632 = true;
                    } else {
                      bool __branch_chain_13624;
                      if (!and((_13579 > _13560), (_13598 > (_13617 + _13609)))) {
                        _14316 = _13574;
                        __branch_chain_13624 = true;
                      } else {
                        if (!(dot(float3(_13580, _13588, _13582), float3(_13168, _13169, _13170)) >= 0.0f)) {
                          _14316 = _13574;
                          __branch_chain_13624 = true;
                        } else {
                          _14328 = _13574;
                          __branch_chain_13624 = false;
                        }
                      }
                      if (__branch_chain_13624) {
                        __defer_13573_14315 = true;
                      }
                    }
                    if (__defer_13573_13632) {
                      _13633 = _13609 - _13613;
                      _13635 = _cloudAlpha;
                      _13637 = _cloudDetailScale;
                      _13638 = _13637 * 0.004f;
                      _13639 = _cloudDetailRatio;
                      _13640 = _cloudBaseScale;
                      _13641 = _13640 * 0.0004f;
                      _13642 = _cloudBaseContrast;
                      _13643 = _13596 + _13581;
                      _13649 = ((_13597 - _13633) + sqrt(_13592 + (_13643 * _13643))) / _13617;
                      if (!or((_13649 < 0.0f), (_13649 > 1.0f))) {
                        _13656 = _cloudBaseDensity;
                        _13662 = _cloudSeed;
                        _13664 = _time.x;
                        _13665 = _cloudFlow;
                        _13666 = _cloudScrollMultiplier;
                        _13670 = (((_13666 * 0.001f) * _13665) * _13664) + _13662;
                        _13671 = _13581 - _13633;
                        _13672 = _13641 * _13580;
                        _13674 = _13641 * _13582;
                        _13675 = (_13641 * _13671) - _13670;
                        _13677 = _cloudScroll.x;
                        _13678 = _cloudScroll.y;
                        _13679 = _13640 * -0.0019999999f;
                        _13680 = _13677 * _13679;
                        _13681 = _13678 * _13679;
                        _13688 = _13677 * _13641;
                        _13689 = _13678 * _13641;
                        _13692 = (_13688 * -0.9863413f) - (_13689 * 0.3600427f);
                        _13695 = (_13688 * 0.3600427f) - (_13689 * 0.9863413f);
                        _13709 = 1.0f - sqrt(saturate((1.0f - _13649) * 1.4285715f));
                        _13711 = saturate(_13649 * 10.0f);  // [sem: expr_sat]
                        _13715 = max((_13709 * 0.5f), ((_13709 * _13709) * _13709));
                        _13716 = (_13642 * 10.0f) + 1.0f;
                        _13718 = (_11370.x + -1.55f) + (saturate((_13656 * 0.5f) + 0.175f) * 3.0f);
                        _13728 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13672 * 0.7f) + 0.37f) + _13692), (_13675 + 0.29f), (((_13674 * 0.7f) + 0.71f) + _13695)), 0.0f)).x) + -0.5f) + (_13718 / _13716)) * ((_13642 * 12.857142f) + 1.2857143f)) - _13715) * _13711;
                        _13735 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_13680 + _13672), _13675, (_13681 + _13674)), 0.0f)).x) + -0.5f) * _13716) + _13718) - _13715) * _13711;
                        if (!and((_13728 <= 0.0f), (_13735 <= 0.0f))) {
                          _13740 = _13638 * _13580;
                          _13742 = _13638 * _13582;
                          _13743 = _13638 / _13641;
                          _13748 = (_13638 * _13671) - (_13743 * _13670);
                          _13757 = saturate(max((_13607 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                          _13759 = 1.884f - (_13757 * 1.413f);
                          _13760 = _13759 * _13638;
                          _13761 = _13760 * _13580;
                          _13763 = _13760 * _13582;
                          _13767 = -1.2355001f - (_13757 * 0.7065f);
                          _13768 = _13688 * _13767;
                          _13769 = _13689 * _13767;
                          _13777 = (_13760 * _13671) - ((_13670 * 4.355f) * _13743);
                          _13785 = (saturate(_13649 * 4.0f) * 0.8f) + 0.2f;
                          _13786 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13768 + (_13759 * _13680)) * _13743) + _13761), _13777, (((_13769 + (_13759 * _13681)) * _13743) + _13763)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_13743 * _13680) + _13740), _13748, ((_13743 * _13681) + _13742)), 0.0f)).x))) * _13785;
                          _13787 = _13692 * 1.4285715f;
                          _13788 = _13695 * 1.4285715f;
                          [branch]
                          if (_13728 > 0.0f) {
                            _13811 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_13743 * _13787) + _13740), _13748, ((_13743 * _13788) + _13742)), 0.0f)).x)) * _13785) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13768 + (_13759 * _13787)) * _13743) + _13761), _13777, (((_13769 + (_13759 * _13788)) * _13743) + _13763)), 0.0f)).x));
                          } else {
                            _13811 = 0.0f;
                          }
                          _13814 = ((_13757 * 0.4f) + 0.1f) * _13639;
                          _13815 = _13811 * _13814;
                          _13820 = _13786 * _13814;
                          _13825 = _13811 * _13639;
                          _13830 = _13786 * _13639;
                          _13846 = ((1.0f - ((1.0f - saturate((_13735 - _13820) / (1.0f - _13820))) * (1.0f - saturate((_13728 - _13815) / (1.0f - _13815))))) * _13635);
                          _13847 = ((1.0f - ((1.0f - saturate((_13735 - _13830) / (1.0f - _13830))) * (1.0f - saturate((_13728 - _13825) / (1.0f - _13825))))) * _13635);
                        } else {
                          _13846 = 0.0f;
                          _13847 = 0.0f;
                        }
                      } else {
                        _13846 = 0.0f;
                        _13847 = 0.0f;
                      }
                      _13849 = _cloudDensityVolumeInfo.x;
                      _13851 = select(((uint)_13849 < (uint)17), _13849, 0);
                      if (!or(_13619, (_13851 == 0))) {
                        _13855 = _cloudDensityVolumeInfo.y;
                        _13857 = ((_13855 & 32) != 0);
                        _13859 = 0.0f;
                        _13860 = 0;
                        while(true) {
                          if ((uint)_13860 < (uint)_13851) {
                            if (!((((int)((uint)(1) << _13860)) & _13587) == 0)) {
                              _13869 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[0].x;
                              _13870 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[1].x;
                              _13871 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[2].x;
                              _13873 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[0].y;
                              _13874 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[1].y;
                              _13875 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[2].y;
                              _13877 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[0].z;
                              _13878 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[1].z;
                              _13879 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[2].z;
                              _13881 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[0].w;
                              _13882 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[1].w;
                              _13883 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13860]._relativeWorldToLocal)[2].w;
                              _13887 = mad(_13877, _13582, mad(_13873, _13581, (_13869 * _13580))) + _13881;
                              _13891 = mad(_13878, _13582, mad(_13874, _13581, (_13870 * _13580))) + _13882;
                              _13895 = mad(_13879, _13582, mad(_13875, _13581, (_13871 * _13580))) + _13883;
                              _13897 = abs(_13891);
                              _13903 = max((abs(_13887) + -0.5f), max((_13897 + -0.5f), (abs(_13895) + -0.5f)));
                              if (!(_13903 >= 0.0f)) {
                                _13907 = __3__37__0__0__g_cloudDensityVolumes[_13860]._shapeParameter.y;
                                _13910 = max((saturate(_13907) * 0.5f), 0.0001f);
                                _13913 = saturate((_13910 + _13903) / _13910);  // [sem: expr_sat]
                                _13918 = 1.0f - ((_13913 * _13913) * (3.0f - (_13913 * 2.0f)));
                                if (!(_13918 <= 0.0f)) {
                                  bool __defer_13920_13946 = false;
                                  if (!(_13857) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_13887 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_13891 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_13895 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_13860)) << 3))), 0))).x) > 0.5f)) {
                                    __defer_13920_13946 = true;
                                  } else {
                                    _14289 = _13859;
                                  }
                                  if (__defer_13920_13946) {
                                    _13947 = __3__37__0__0__g_cloudDensityVolumes[_13860]._shapeParameter.x;
                                    _13948 = __3__37__0__0__g_cloudDensityVolumes[_13860]._shapeParameter.z;
                                    _13949 = __3__37__0__0__g_cloudDensityVolumes[_13860]._shapeParameter.w;
                                    _13951 = __3__37__0__0__g_cloudDensityVolumes[_13860]._macroNoiseParameter.x;
                                    _13952 = __3__37__0__0__g_cloudDensityVolumes[_13860]._macroNoiseParameter.y;
                                    _13953 = __3__37__0__0__g_cloudDensityVolumes[_13860]._macroNoiseParameter.z;
                                    _13954 = __3__37__0__0__g_cloudDensityVolumes[_13860]._macroNoiseParameter.w;
                                    _13956 = __3__37__0__0__g_cloudDensityVolumes[_13860]._detailNoiseParameter.x;
                                    _13957 = __3__37__0__0__g_cloudDensityVolumes[_13860]._detailNoiseParameter.y;
                                    _13958 = __3__37__0__0__g_cloudDensityVolumes[_13860]._detailNoiseParameter.z;
                                    _13959 = __3__37__0__0__g_cloudDensityVolumes[_13860]._detailNoiseParameter.w;
                                    _13961 = __3__37__0__0__g_cloudDensityVolumes[_13860]._modeParameter.x;
                                    _13962 = __3__37__0__0__g_cloudDensityVolumes[_13860]._modeParameter.y;
                                    _13964 = __3__37__0__0__g_cloudDensityVolumes[_13860]._vortexParameter.x;
                                    _13965 = __3__37__0__0__g_cloudDensityVolumes[_13860]._vortexParameter.y;
                                    _13966 = __3__37__0__0__g_cloudDensityVolumes[_13860]._vortexParameter.z;
                                    _13967 = __3__37__0__0__g_cloudDensityVolumes[_13860]._vortexParameter.w;
                                    _13969 = __3__37__0__0__g_cloudDensityVolumes[_13860]._spiralParameter.x;
                                    _13970 = __3__37__0__0__g_cloudDensityVolumes[_13860]._spiralParameter.y;
                                    _13971 = __3__37__0__0__g_cloudDensityVolumes[_13860]._spiralParameter.z;
                                    _13972 = __3__37__0__0__g_cloudDensityVolumes[_13860]._spiralParameter.w;
                                    _13974 = __3__37__0__0__g_cloudDensityVolumes[_13860]._animationParameter.x;
                                    _13975 = __3__37__0__0__g_cloudDensityVolumes[_13860]._animationParameter.y;
                                    _13976 = __3__37__0__0__g_cloudDensityVolumes[_13860]._animationParameter.z;
                                    _13977 = __3__37__0__0__g_cloudDensityVolumes[_13860]._animationParameter.w;
                                    _13979 = __3__37__0__0__g_cloudDensityVolumes[_13860]._flowParameter.x;
                                    _13980 = __3__37__0__0__g_cloudDensityVolumes[_13860]._flowParameter.y;
                                    _13981 = __3__37__0__0__g_cloudDensityVolumes[_13860]._flowParameter.z;
                                    _13983 = __3__37__0__0__g_cloudDensityVolumes[_13860]._tornadoParameter.x;
                                    _13984 = __3__37__0__0__g_cloudDensityVolumes[_13860]._tornadoParameter.y;
                                    _13985 = __3__37__0__0__g_cloudDensityVolumes[_13860]._tornadoParameter.z;
                                    _13986 = __3__37__0__0__g_cloudDensityVolumes[_13860]._tornadoParameter.w;
                                    bool __defer_13946_14023 = false;
                                    if (_13857) {
                                      __defer_13946_14023 = true;
                                    } else {
                                      _13992 = (max(_13952, 0.0f) * 0.5f) + (max(_13949, 0.0001f) - _13948);
                                      if (_13961 == 1) {
                                        _14014 = (((_13992 + 1.001f) + max(_13974, 0.0f)) + (max(_13967, 0.0f) * 0.5f));
                                        _14015 = (1.0f / max(max(_13970, _13971), 0.0001f));
                                      } else {
                                        if (_13961 == 2) {
                                          _14014 = ((_13992 + 0.001f) + max(max(_13983, _13984), 0.0001f));
                                          _14015 = 0.0f;
                                        } else {
                                          _14014 = (_13992 + 1.001f);
                                          _14015 = 1.0f;
                                        }
                                      }
                                      _14016 = _14014 * 0.5f;
                                      _14017 = _14015 * _13891;
                                      if (_14016 > 0.0f) {
                                        if (dot(float3(_13887, _14017, _13895), float3(_13887, _14017, _13895)) < (_14016 * _14016)) {
                                          __defer_13946_14023 = true;
                                        } else {
                                          _14289 = _13859;
                                        }
                                      } else {
                                        _14289 = _13859;
                                      }
                                    }
                                    if (__defer_13946_14023) {
                                      _14025 = _time.x;
                                      _14030 = sqrt((_13895 * _13895) + (_13887 * _13887)) * 2.0f;
                                      _14034 = saturate(1.0f - (_14030 / max(_13965, 0.0001f)));  // [sem: expr_sat]
                                      _14035 = _14025 * _13977;
                                      _14036 = (_13961 == 1);
                                      _14037 = (_13961 == 2);
                                      bool __defer_14023_14147 = false;
                                      bool __defer_14023_14136 = false;
                                      if (_14036) {
                                        _14114 = exp2(log2(_14034) * max(_13972, 0.0001f));
                                        _14116 = max(_13971, 0.0001f);
                                        _14120 = _13891 / (((max(_13970, 0.0001f) - _14116) * _14114) + _14116);
                                        _14127 = (((_14034 * _14034) * _13964) * ((_14030 * _13966) + _13891)) - (_14034 * _14035);
                                        _14128 = sin(_14127);
                                        _14129 = cos(_14127);
                                        _14132 = (_14129 * _13887) - (_14128 * _13895);
                                        _14135 = (_14129 * _13895) + (_14128 * _13887);
                                        if (_14037) {
                                          _14137 = 0.0f;
                                          _14138 = 1.0f;
                                          _14139 = _14114;
                                          _14140 = _14034;
                                          _14141 = _14132;
                                          _14142 = _14120;
                                          _14143 = _14135;
                                          __defer_14023_14136 = true;
                                        } else {
                                          _14148 = _14114;
                                          _14149 = _14132;
                                          _14150 = _14120;
                                          _14151 = _14135;
                                          __defer_14023_14147 = true;
                                        }
                                      } else {
                                        if (_14037) {
                                          _14041 = saturate(_13891 + 0.5f);  // [sem: expr_sat]
                                          _14047 = max(_13983, 0.0001f);
                                          _14050 = ((max(_13984, 0.0001f) - _14047) * exp2(log2(_14041) * max(_13985, 0.0001f))) + _14047;
                                          _14052 = atan(_13895 / _13887);
                                          _14055 = (_13887 < 0.0f);
                                          _14056 = (_13887 == 0.0f);
                                          _14057 = (_13895 >= 0.0f);
                                          _14058 = (_13895 < 0.0f);
                                          _14068 = max(((float)((uint)((uint)(_13962)))), 1.0f);
                                          _14069 = _14041 * _13966;
                                          _14080 = _14050 * _13959;
                                          _14082 = max((_14050 - _14080), 0.0f);
                                          _14083 = _14030 - _14082;
                                          _14084 = _14082 * (acos(min(max(cos(((((_14069 * -6.2831855f) - _14035) + select(and(_14056, _14057), 1.5707964f, select(and(_14056, _14058), -1.5707964f, select(and(_14055, _14058), (_14052 + -3.1415927f), select(and(_14055, _14057), (_14052 + 3.1415927f), _14052))))) * _14068) + _13969), -1.0f), 1.0f)) / _14068);
                                          _14089 = _14030 - _14050;
                                          _14098 = saturate(1.0f - (_14030 / _14050));  // [sem: expr_sat]
                                          _14101 = ((_14098 + _14069) * _13964) - _14035;
                                          _14102 = sin(_14101);
                                          _14103 = cos(_14101);
                                          _14137 = ((saturate(_13967) * (((-0.0f - _14089) - _14080) + sqrt((_14083 * _14083) + (_14084 * _14084)))) + _14089);
                                          _14138 = _14050;
                                          _14139 = 0.0f;
                                          _14140 = _14098;
                                          _14141 = ((_14103 * _13887) - (_14102 * _13895));
                                          _14142 = _13891;
                                          _14143 = ((_14103 * _13895) + (_14102 * _13887));
                                          __defer_14023_14136 = true;
                                        } else {
                                          _14148 = 0.0f;
                                          _14149 = _13887;
                                          _14150 = _13891;
                                          _14151 = _13895;
                                          __defer_14023_14147 = true;
                                        }
                                      }
                                      if (__defer_14023_14136) {
                                        _14163 = _14138;
                                        _14164 = _14139;
                                        _14165 = _14140;
                                        _14166 = _14141;
                                        _14167 = _14142;
                                        _14168 = _14143;
                                        _14169 = max(_14137, ((_13897 * 2.0f) + -1.0f));
                                      }
                                      if (__defer_14023_14147) {
                                        _14152 = _14149 * 2.0f;
                                        _14153 = _14150 * 2.0f;
                                        _14154 = _14151 * 2.0f;
                                        _14163 = 1.0f;
                                        _14164 = _14148;
                                        _14165 = _14034;
                                        _14166 = _14149;
                                        _14167 = _14150;
                                        _14168 = _14151;
                                        _14169 = (sqrt(((_14153 * _14153) + (_14152 * _14152)) + (_14154 * _14154)) + -1.0f);
                                      }
                                      if (_13952 > 0.0f) {
                                        _14172 = _14025 * _13975;
                                        _14176 = max(_13951, 0.0001f);
                                        _14194 = (_14169 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14172 * _13979) + _13953) + (_14176 * _14166)), (((_14172 * _13980) + _13954) + (_14176 * _14167)), (((_14172 * _13981) + _13958) + (_14176 * _14168))), 0.0f)).x) + -0.5f) * _13952));
                                      } else {
                                        _14194 = _14169;
                                      }
                                      if (and(_14036, (_13967 > 0.0f))) {
                                        _14199 = atan(_13895 / _13887);
                                        _14202 = (_13887 < 0.0f);
                                        _14203 = (_13887 == 0.0f);
                                        _14204 = (_13895 >= 0.0f);
                                        _14205 = (_13895 < 0.0f);
                                        _14227 = (_14194 - (((_13967 * 0.5f) * _14165) * cos(((((_14030 * _13966) - _14035) + select(and(_14203, _14204), 1.5707964f, select(and(_14203, _14205), -1.5707964f, select(and(_14202, _14205), (_14199 + -3.1415927f), select(and(_14202, _14204), (_14199 + 3.1415927f), _14199))))) * max(((float)((uint)((uint)(_13962)))), 1.0f)) + _13969)));
                                      } else {
                                        _14227 = _14194;
                                      }
                                      if (and(_14037, (_13986 > 0.0f))) {
                                        _14235 = max(_14227, ((_14163 * _13986) - _14030));
                                      } else {
                                        _14235 = _14227;
                                      }
                                      _14237 = max(_13949, 0.0001f);
                                      _14243 = saturate((((_13948 - (_14164 * _13974)) + _14235) + _14237) / (_14237 * 2.0f));
                                      _14248 = 1.0f - ((_14243 * _14243) * (3.0f - (_14243 * 2.0f)));
                                      if (!or((_14248 >= 1.0f), or(or(((_13245 & 2) != 0), (_13957 <= 0.0f)), (_14248 <= 0.0f)))) {
                                        _14256 = _14025 * _13976;
                                        _14260 = max(_13956, 0.0001f);
                                        _14284 = saturate(_14248 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14256 * _13979) + _13953) + (_14260 * _14166)), (((_14256 * _13980) + _13954) + (_14260 * _14167)), (((_14256 * _13981) + _13958) + (_14260 * _14168))), 0.0f)).x) * _13957) * saturate(1.0f - abs((_14248 * 2.0f) + -1.0f))));
                                      } else {
                                        _14284 = _14248;  // [sem: expr_sat]
                                      }
                                      _14289 = (((_13918 * _13947) * _14284) + _13859);
                                    }
                                  }
                                } else {
                                  _14289 = _13859;
                                }
                              } else {
                                _14289 = _13859;
                              }
                            } else {
                              _14289 = _13859;
                            }
                            _14290 = (int)(_13860) + (int)(1);
                            if ((uint)_14290 < (uint)16) {
                              _13859 = _14289;
                              _13860 = _14290;
                              continue;
                            } else {
                              _14293 = _14289;
                            }
                          } else {
                            _14293 = _13859;
                          }
                          break;
                          break;
                        }
                        _14296 = saturate(_14293);  // [sem: _14293_sat]
                      } else {
                        _14296 = 0.0f;  // [sem: _14293_sat]
                      }
                      _14298 = saturate(_14296 + _13846);  // [sem: expr_sat]
                      _14302 = _distanceScale;
                      _14303 = _cloudScatteringCoefficient;
                      _14316 = ((((exp2((((_13574 * -0.0072134747f) * _13575) * _14302) * (_14303 / _14302)) * (saturate(_14296 + _13847) - _14298)) + _14298) * _13575) + _13574);
                      __defer_13573_14315 = true;
                    }
                    if (__defer_13573_14315) {
                      _14317 = _13579 + _13575;
                      _14318 = _13580 + _13576;
                      _14319 = _13581 + _13577;
                      _14320 = _13582 + _13578;
                      _14321 = _13575 * 1.3f;
                      _14322 = _13576 * 1.3f;
                      _14323 = _13577 * 1.3f;
                      _14324 = _13578 * 1.3f;
                      _14325 = (int)(_13583) + (int)(1);
                      if ((uint)_14325 < (uint)6) {
                        _13574 = _14316;
                        _13575 = _14321;
                        _13576 = _14322;
                        _13577 = _14323;
                        _13578 = _14324;
                        _13579 = _14317;
                        _13580 = _14318;
                        _13581 = _14319;
                        _13582 = _14320;
                        _13583 = _14325;
                        continue;
                      } else {
                        _14328 = _14316;
                      }
                    }
                    break;
                    break;
                  }
                  _14330 = _distanceScale;
                  _14334 = _cloudDensityVolumeInfo.y;
                  _14338 = _climateTextureOnePixelMeter.x;
                  _14339 = _climateTextureOnePixelMeter.y;
                  _14347 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_11346 / _14338) + _11354) / _11363), (1.0f - (((_11348 / _14339) + _11355) / _11364))), 0.0f);
                  _14351 = select(((_14334 & 4) != 0), 1, (((uint)((uint)(_14334)) >> 1) & 1));
                  _14352 = _11346 + 50.0f;
                  _14353 = _11347 + 200.0f;
                  _14354 = _14352 - _13600;
                  _14355 = _11348 - _13601;
                  _14359 = sqrt((_14354 * _14354) + (_14355 * _14355));
                  _14364 = _13609 - (max(((_14359 * _14359) + -400000.0f), 0.0f) * 1e-06f);
                  _14366 = _cloudAlpha;
                  _14368 = _cloudDetailScale;
                  _14369 = _14368 * 0.004f;
                  _14370 = _cloudDetailRatio;
                  _14371 = _cloudBaseScale;
                  _14372 = _14371 * 0.0004f;
                  _14373 = _cloudBaseContrast;
                  _14374 = _14373 * 10.0f;
                  _14375 = _13596 + _14353;
                  _14377 = _14375 * _14375;
                  _14383 = ((_13597 - _14364) + sqrt(((_14352 * _14352) + _11998) + _14377)) / _13617;
                  if (!or((_14383 < 0.0f), (_14383 > 1.0f))) {
                    _14389 = _cloudBaseDensity;
                    _14395 = _cloudSeed;
                    _14397 = _time.x;
                    _14398 = _cloudFlow;
                    _14399 = _cloudScrollMultiplier;
                    _14403 = (((_14399 * 0.001f) * _14398) * _14397) + _14395;
                    _14404 = _14353 - _14364;
                    _14405 = _14372 * _14352;
                    _14407 = _14372 * _11348;
                    _14408 = (_14372 * _14404) - _14403;
                    _14409 = _cloudScroll.x;
                    _14410 = _cloudScroll.y;
                    _14411 = _14371 * -0.0019999999f;
                    _14412 = _14411 * _14409;
                    _14413 = _14411 * _14410;
                    _14420 = _14372 * _14409;
                    _14421 = _14372 * _14410;
                    _14424 = (_14420 * -0.9863413f) - (_14421 * 0.3600427f);
                    _14427 = (_14420 * 0.3600427f) - (_14421 * 0.9863413f);
                    _14441 = 1.0f - sqrt(saturate((1.0f - _14383) * 1.4285715f));
                    _14443 = saturate(_14383 * 10.0f);  // [sem: expr_sat]
                    _14447 = max((_14441 * 0.5f), ((_14441 * _14441) * _14441));
                    _14448 = _14374 + 1.0f;
                    _14450 = (_14347.x + -1.55f) + (saturate((_14389 * 0.5f) + 0.175f) * 3.0f);
                    _14460 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14405 * 0.7f) + 0.37f) + _14424), (_14408 + 0.29f), (((_14407 * 0.7f) + 0.71f) + _14427)), 0.0f)).x) + -0.5f) + (_14450 / _14448)) * ((_14373 * 12.857142f) + 1.2857143f)) - _14447) * _14443;
                    _14467 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_14412 + _14405), _14408, (_14413 + _14407)), 0.0f)).x) + -0.5f) * _14448) + _14450) - _14447) * _14443;
                    if (!and((_14460 <= 0.0f), (_14467 <= 0.0f))) {
                      _14472 = _14369 * _14352;
                      _14474 = _14369 * _11348;
                      _14475 = _14369 / _14372;
                      _14480 = (_14369 * _14404) - (_14475 * _14403);
                      _14489 = saturate(max((_14359 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _14491 = 1.884f - (_14489 * 1.413f);
                      _14492 = _14491 * _14369;
                      _14493 = _14492 * _14352;
                      _14495 = _14492 * _11348;
                      _14499 = -1.2355001f - (_14489 * 0.7065f);
                      _14500 = _14420 * _14499;
                      _14501 = _14421 * _14499;
                      _14509 = (_14492 * _14404) - ((_14403 * 4.355f) * _14475);
                      _14516 = (saturate(_14383 * 4.0f) * 0.8f) + 0.2f;
                      _14517 = _14424 * 1.4285715f;
                      _14518 = _14427 * 1.4285715f;
                      [branch]
                      if (_14460 > 0.0f) {
                        _14541 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14475 * _14517) + _14472), _14480, ((_14475 * _14518) + _14474)), 0.0f)).x)) * _14516) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14500 + (_14491 * _14517)) * _14475) + _14493), _14509, (((_14501 + (_14491 * _14518)) * _14475) + _14495)), 0.0f)).x));
                      } else {
                        _14541 = 0.0f;
                      }
                      _14544 = ((_14489 * 0.4f) + 0.1f) * _14370;
                      _14545 = _14541 * _14544;
                      _14552 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14500 + (_14491 * _14412)) * _14475) + _14493), _14509, (((_14501 + (_14491 * _14413)) * _14475) + _14495)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14475 * _14412) + _14472), _14480, ((_14475 * _14413) + _14474)), 0.0f)).x))) * _14544) * _14516;
                      _14563 = ((1.0f - ((1.0f - saturate((_14467 - _14552) / (1.0f - _14552))) * (1.0f - saturate((_14460 - _14545) / (1.0f - _14545))))) * _14366);
                    } else {
                      _14563 = 0.0f;
                    }
                  } else {
                    _14563 = 0.0f;
                  }
                  _14564 = _cloudFadeRange;
                  _14565 = (_14564 > 1e-05f);
                  if (_14565) {
                    _14567 = _cloudNear;
                    _14575 = saturate(((_14359 * (1.0f - _14567)) / max(1e-05f, _14564)) + _14567);  // [sem: expr_sat]
                  } else {
                    _14575 = 1.0f;  // [sem: expr_sat]
                  }
                  _14577 = _cloudDensityVolumeInfo.x;
                  _14579 = ((uint)((int)((uint)((uint)(_14577)) + (uint)(-1))) > (uint)15);
                  if (!_14579) {
                    _14582 = ((_14334 & 32) != 0);
                    _14584 = 0.0f;
                    _14585 = 0;
                    while(true) {
                      if ((uint)_14585 < (uint)_14577) {
                        if (!((uint)(_14585 & 16) > (uint)15)) {
                          _14593 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[0].x;
                          _14594 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[1].x;
                          _14595 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[2].x;
                          _14597 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[0].y;
                          _14598 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[1].y;
                          _14599 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[2].y;
                          _14601 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[0].z;
                          _14602 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[1].z;
                          _14603 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[2].z;
                          _14605 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[0].w;
                          _14606 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[1].w;
                          _14607 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14585]._relativeWorldToLocal)[2].w;
                          _14611 = mad(_14601, _11348, mad(_14597, _14353, (_14593 * _14352))) + _14605;
                          _14615 = mad(_14602, _11348, mad(_14598, _14353, (_14594 * _14352))) + _14606;
                          _14619 = mad(_14603, _11348, mad(_14599, _14353, (_14595 * _14352))) + _14607;
                          _14621 = abs(_14615);
                          _14627 = max((abs(_14611) + -0.5f), max((_14621 + -0.5f), (abs(_14619) + -0.5f)));
                          if (!(_14627 >= 0.0f)) {
                            _14631 = __3__37__0__0__g_cloudDensityVolumes[_14585]._shapeParameter.y;
                            _14634 = max((saturate(_14631) * 0.5f), 0.0001f);
                            _14637 = saturate((_14634 + _14627) / _14634);  // [sem: expr_sat]
                            _14642 = 1.0f - ((_14637 * _14637) * (3.0f - (_14637 * 2.0f)));
                            if (!(_14642 <= 0.0f)) {
                              bool __defer_14644_14670 = false;
                              if (!(_14582) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_14611 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_14615 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_14619 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_14585)) << 3))), 0))).x) > 0.5f)) {
                                __defer_14644_14670 = true;
                              } else {
                                _15014 = _14584;
                              }
                              if (__defer_14644_14670) {
                                _14671 = __3__37__0__0__g_cloudDensityVolumes[_14585]._shapeParameter.x;
                                _14672 = __3__37__0__0__g_cloudDensityVolumes[_14585]._shapeParameter.z;
                                _14673 = __3__37__0__0__g_cloudDensityVolumes[_14585]._shapeParameter.w;
                                _14675 = __3__37__0__0__g_cloudDensityVolumes[_14585]._macroNoiseParameter.x;
                                _14676 = __3__37__0__0__g_cloudDensityVolumes[_14585]._macroNoiseParameter.y;
                                _14677 = __3__37__0__0__g_cloudDensityVolumes[_14585]._macroNoiseParameter.z;
                                _14678 = __3__37__0__0__g_cloudDensityVolumes[_14585]._macroNoiseParameter.w;
                                _14680 = __3__37__0__0__g_cloudDensityVolumes[_14585]._detailNoiseParameter.x;
                                _14681 = __3__37__0__0__g_cloudDensityVolumes[_14585]._detailNoiseParameter.y;
                                _14682 = __3__37__0__0__g_cloudDensityVolumes[_14585]._detailNoiseParameter.z;
                                _14683 = __3__37__0__0__g_cloudDensityVolumes[_14585]._detailNoiseParameter.w;
                                _14685 = __3__37__0__0__g_cloudDensityVolumes[_14585]._modeParameter.x;
                                _14686 = __3__37__0__0__g_cloudDensityVolumes[_14585]._modeParameter.y;
                                _14688 = __3__37__0__0__g_cloudDensityVolumes[_14585]._vortexParameter.x;
                                _14689 = __3__37__0__0__g_cloudDensityVolumes[_14585]._vortexParameter.y;
                                _14690 = __3__37__0__0__g_cloudDensityVolumes[_14585]._vortexParameter.z;
                                _14691 = __3__37__0__0__g_cloudDensityVolumes[_14585]._vortexParameter.w;
                                _14693 = __3__37__0__0__g_cloudDensityVolumes[_14585]._spiralParameter.x;
                                _14694 = __3__37__0__0__g_cloudDensityVolumes[_14585]._spiralParameter.y;
                                _14695 = __3__37__0__0__g_cloudDensityVolumes[_14585]._spiralParameter.z;
                                _14696 = __3__37__0__0__g_cloudDensityVolumes[_14585]._spiralParameter.w;
                                _14698 = __3__37__0__0__g_cloudDensityVolumes[_14585]._animationParameter.x;
                                _14699 = __3__37__0__0__g_cloudDensityVolumes[_14585]._animationParameter.y;
                                _14700 = __3__37__0__0__g_cloudDensityVolumes[_14585]._animationParameter.z;
                                _14701 = __3__37__0__0__g_cloudDensityVolumes[_14585]._animationParameter.w;
                                _14703 = __3__37__0__0__g_cloudDensityVolumes[_14585]._flowParameter.x;
                                _14704 = __3__37__0__0__g_cloudDensityVolumes[_14585]._flowParameter.y;
                                _14705 = __3__37__0__0__g_cloudDensityVolumes[_14585]._flowParameter.z;
                                _14707 = __3__37__0__0__g_cloudDensityVolumes[_14585]._tornadoParameter.x;
                                _14708 = __3__37__0__0__g_cloudDensityVolumes[_14585]._tornadoParameter.y;
                                _14709 = __3__37__0__0__g_cloudDensityVolumes[_14585]._tornadoParameter.z;
                                _14710 = __3__37__0__0__g_cloudDensityVolumes[_14585]._tornadoParameter.w;
                                bool __defer_14670_14747 = false;
                                if (_14582) {
                                  __defer_14670_14747 = true;
                                } else {
                                  _14716 = (max(_14676, 0.0f) * 0.5f) + (max(_14673, 0.0001f) - _14672);
                                  if (_14685 == 1) {
                                    _14738 = (((_14716 + 1.001f) + max(_14698, 0.0f)) + (max(_14691, 0.0f) * 0.5f));
                                    _14739 = (1.0f / max(max(_14694, _14695), 0.0001f));
                                  } else {
                                    if (_14685 == 2) {
                                      _14738 = ((_14716 + 0.001f) + max(max(_14707, _14708), 0.0001f));
                                      _14739 = 0.0f;
                                    } else {
                                      _14738 = (_14716 + 1.001f);
                                      _14739 = 1.0f;
                                    }
                                  }
                                  _14740 = _14738 * 0.5f;
                                  _14741 = _14739 * _14615;
                                  if (_14740 > 0.0f) {
                                    if (dot(float3(_14611, _14741, _14619), float3(_14611, _14741, _14619)) < (_14740 * _14740)) {
                                      __defer_14670_14747 = true;
                                    } else {
                                      _15014 = _14584;
                                    }
                                  } else {
                                    _15014 = _14584;
                                  }
                                }
                                if (__defer_14670_14747) {
                                  _14749 = _time.x;
                                  _14754 = sqrt((_14619 * _14619) + (_14611 * _14611)) * 2.0f;
                                  _14758 = saturate(1.0f - (_14754 / max(_14689, 0.0001f)));  // [sem: expr_sat]
                                  _14759 = _14749 * _14701;
                                  _14760 = (_14685 == 1);
                                  _14761 = (_14685 == 2);
                                  bool __defer_14747_14871 = false;
                                  bool __defer_14747_14860 = false;
                                  if (_14760) {
                                    _14838 = exp2(log2(_14758) * max(_14696, 0.0001f));
                                    _14840 = max(_14695, 0.0001f);
                                    _14844 = _14615 / (((max(_14694, 0.0001f) - _14840) * _14838) + _14840);
                                    _14851 = (((_14758 * _14758) * _14688) * ((_14754 * _14690) + _14615)) - (_14758 * _14759);
                                    _14852 = sin(_14851);
                                    _14853 = cos(_14851);
                                    _14856 = (_14853 * _14611) - (_14852 * _14619);
                                    _14859 = (_14853 * _14619) + (_14852 * _14611);
                                    if (_14761) {
                                      _14861 = 0.0f;
                                      _14862 = 1.0f;
                                      _14863 = _14838;
                                      _14864 = _14758;
                                      _14865 = _14856;
                                      _14866 = _14844;
                                      _14867 = _14859;
                                      __defer_14747_14860 = true;
                                    } else {
                                      _14872 = _14838;
                                      _14873 = _14856;
                                      _14874 = _14844;
                                      _14875 = _14859;
                                      __defer_14747_14871 = true;
                                    }
                                  } else {
                                    if (_14761) {
                                      _14765 = saturate(_14615 + 0.5f);  // [sem: expr_sat]
                                      _14771 = max(_14707, 0.0001f);
                                      _14774 = ((max(_14708, 0.0001f) - _14771) * exp2(log2(_14765) * max(_14709, 0.0001f))) + _14771;
                                      _14776 = atan(_14619 / _14611);
                                      _14779 = (_14611 < 0.0f);
                                      _14780 = (_14611 == 0.0f);
                                      _14781 = (_14619 >= 0.0f);
                                      _14782 = (_14619 < 0.0f);
                                      _14792 = max(((float)((uint)((uint)(_14686)))), 1.0f);
                                      _14793 = _14765 * _14690;
                                      _14804 = _14774 * _14683;
                                      _14806 = max((_14774 - _14804), 0.0f);
                                      _14807 = _14754 - _14806;
                                      _14808 = _14806 * (acos(min(max(cos(((((_14793 * -6.2831855f) - _14759) + select(and(_14780, _14781), 1.5707964f, select(and(_14780, _14782), -1.5707964f, select(and(_14779, _14782), (_14776 + -3.1415927f), select(and(_14779, _14781), (_14776 + 3.1415927f), _14776))))) * _14792) + _14693), -1.0f), 1.0f)) / _14792);
                                      _14813 = _14754 - _14774;
                                      _14822 = saturate(1.0f - (_14754 / _14774));  // [sem: expr_sat]
                                      _14825 = ((_14822 + _14793) * _14688) - _14759;
                                      _14826 = sin(_14825);
                                      _14827 = cos(_14825);
                                      _14861 = ((saturate(_14691) * (((-0.0f - _14813) - _14804) + sqrt((_14807 * _14807) + (_14808 * _14808)))) + _14813);
                                      _14862 = _14774;
                                      _14863 = 0.0f;
                                      _14864 = _14822;
                                      _14865 = ((_14827 * _14611) - (_14826 * _14619));
                                      _14866 = _14615;
                                      _14867 = ((_14827 * _14619) + (_14826 * _14611));
                                      __defer_14747_14860 = true;
                                    } else {
                                      _14872 = 0.0f;
                                      _14873 = _14611;
                                      _14874 = _14615;
                                      _14875 = _14619;
                                      __defer_14747_14871 = true;
                                    }
                                  }
                                  if (__defer_14747_14860) {
                                    _14887 = _14862;
                                    _14888 = _14863;
                                    _14889 = _14864;
                                    _14890 = _14865;
                                    _14891 = _14866;
                                    _14892 = _14867;
                                    _14893 = max(_14861, ((_14621 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_14747_14871) {
                                    _14876 = _14873 * 2.0f;
                                    _14877 = _14874 * 2.0f;
                                    _14878 = _14875 * 2.0f;
                                    _14887 = 1.0f;
                                    _14888 = _14872;
                                    _14889 = _14758;
                                    _14890 = _14873;
                                    _14891 = _14874;
                                    _14892 = _14875;
                                    _14893 = (sqrt(((_14877 * _14877) + (_14876 * _14876)) + (_14878 * _14878)) + -1.0f);
                                  }
                                  if (_14676 > 0.0f) {
                                    _14896 = _14749 * _14699;
                                    _14900 = max(_14675, 0.0001f);
                                    _14918 = (_14893 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14896 * _14703) + _14677) + (_14900 * _14890)), (((_14896 * _14704) + _14678) + (_14900 * _14891)), (((_14896 * _14705) + _14682) + (_14900 * _14892))), 0.0f)).x) + -0.5f) * _14676));
                                  } else {
                                    _14918 = _14893;
                                  }
                                  if (and(_14760, (_14691 > 0.0f))) {
                                    _14923 = atan(_14619 / _14611);
                                    _14926 = (_14611 < 0.0f);
                                    _14927 = (_14611 == 0.0f);
                                    _14928 = (_14619 >= 0.0f);
                                    _14929 = (_14619 < 0.0f);
                                    _14951 = (_14918 - (((_14691 * 0.5f) * _14889) * cos(((((_14754 * _14690) - _14759) + select(and(_14927, _14928), 1.5707964f, select(and(_14927, _14929), -1.5707964f, select(and(_14926, _14929), (_14923 + -3.1415927f), select(and(_14926, _14928), (_14923 + 3.1415927f), _14923))))) * max(((float)((uint)((uint)(_14686)))), 1.0f)) + _14693)));
                                  } else {
                                    _14951 = _14918;
                                  }
                                  if (and(_14761, (_14710 > 0.0f))) {
                                    _14959 = max(_14951, ((_14887 * _14710) - _14754));
                                  } else {
                                    _14959 = _14951;
                                  }
                                  _14961 = max(_14673, 0.0001f);
                                  _14967 = saturate((((_14672 - (_14888 * _14698)) + _14959) + _14961) / (_14961 * 2.0f));
                                  _14972 = 1.0f - ((_14967 * _14967) * (3.0f - (_14967 * 2.0f)));
                                  if (!or((_14972 >= 1.0f), or(or((_14351 == 1), (_14681 <= 0.0f)), (_14972 <= 0.0f)))) {
                                    _14981 = _14749 * _14700;
                                    _14985 = max(_14680, 0.0001f);
                                    _15009 = saturate(_14972 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14981 * _14703) + _14677) + (_14985 * _14890)), (((_14981 * _14704) + _14678) + (_14985 * _14891)), (((_14981 * _14705) + _14682) + (_14985 * _14892))), 0.0f)).x) * _14681) * saturate(1.0f - abs((_14972 * 2.0f) + -1.0f))));
                                  } else {
                                    _15009 = _14972;  // [sem: expr_sat]
                                  }
                                  _15014 = (((_14642 * _14671) * _15009) + _14584);
                                }
                              }
                            } else {
                              _15014 = _14584;
                            }
                          } else {
                            _15014 = _14584;
                          }
                        } else {
                          _15014 = _14584;
                        }
                        _15015 = (int)(_14585) + (int)(1);
                        if ((uint)_15015 < (uint)16) {
                          _14584 = _15014;
                          _14585 = _15015;
                          continue;
                        } else {
                          _15018 = _15014;
                        }
                      } else {
                        _15018 = _14584;
                      }
                      break;
                      break;
                    }
                    _15021 = saturate(_15018);  // [sem: _15018_sat]
                  } else {
                    _15021 = 0.0f;  // [sem: _15018_sat]
                  }
                  _15024 = _11348 + -50.0f;
                  _15025 = _11346 - _13600;
                  _15026 = _15024 - _13601;
                  _15030 = sqrt((_15025 * _15025) + (_15026 * _15026));
                  _15035 = _13609 - (max(((_15030 * _15030) + -400000.0f), 0.0f) * 1e-06f);
                  _15042 = ((sqrt(((_15024 * _15024) + _11996) + _14377) - _13596) - _15035) / _13617;
                  if (!or((_15042 < 0.0f), (_15042 > 1.0f))) {
                    _15048 = _cloudBaseDensity;
                    _15054 = _cloudSeed;
                    _15056 = _time.x;
                    _15057 = _cloudFlow;
                    _15058 = _cloudScrollMultiplier;
                    _15062 = (((_15058 * 0.001f) * _15057) * _15056) + _15054;
                    _15063 = _14353 - _15035;
                    _15064 = _14372 * _11346;
                    _15066 = _14372 * _15024;
                    _15067 = (_15063 * _14372) - _15062;
                    _15068 = _cloudScroll.x;
                    _15069 = _cloudScroll.y;
                    _15070 = _14371 * -0.0019999999f;
                    _15071 = _15070 * _15068;
                    _15072 = _15070 * _15069;
                    _15079 = _14372 * _15068;
                    _15080 = _14372 * _15069;
                    _15083 = (_15079 * -0.9863413f) - (_15080 * 0.3600427f);
                    _15086 = (_15079 * 0.3600427f) - (_15080 * 0.9863413f);
                    _15100 = 1.0f - sqrt(saturate((1.0f - _15042) * 1.4285715f));
                    _15102 = saturate(_15042 * 10.0f);  // [sem: expr_sat]
                    _15106 = max((_15100 * 0.5f), ((_15100 * _15100) * _15100));
                    _15107 = _14374 + 1.0f;
                    _15109 = (_14347.x + -1.55f) + (saturate((_15048 * 0.5f) + 0.175f) * 3.0f);
                    _15119 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15064 * 0.7f) + 0.37f) + _15083), (_15067 + 0.29f), (((_15066 * 0.7f) + 0.71f) + _15086)), 0.0f)).x) + -0.5f) + (_15109 / _15107)) * ((_14373 * 12.857142f) + 1.2857143f)) - _15106) * _15102;
                    _15126 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_15071 + _15064), _15067, (_15072 + _15066)), 0.0f)).x) + -0.5f) * _15107) + _15109) - _15106) * _15102;
                    if (!and((_15119 <= 0.0f), (_15126 <= 0.0f))) {
                      _15131 = _14369 * _11346;
                      _15133 = _14369 * _15024;
                      _15134 = _14369 / _14372;
                      _15139 = (_15063 * _14369) - (_15134 * _15062);
                      _15148 = saturate(max((_15030 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _15150 = 1.884f - (_15148 * 1.413f);
                      _15151 = _15150 * _14369;
                      _15152 = _15151 * _11346;
                      _15154 = _15151 * _15024;
                      _15158 = -1.2355001f - (_15148 * 0.7065f);
                      _15159 = _15079 * _15158;
                      _15160 = _15080 * _15158;
                      _15168 = (_15151 * _15063) - ((_15062 * 4.355f) * _15134);
                      _15175 = (saturate(_15042 * 4.0f) * 0.8f) + 0.2f;
                      _15176 = _15083 * 1.4285715f;
                      _15177 = _15086 * 1.4285715f;
                      [branch]
                      if (_15119 > 0.0f) {
                        _15200 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_15134 * _15176) + _15131), _15139, ((_15134 * _15177) + _15133)), 0.0f)).x)) * _15175) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15159 + (_15150 * _15176)) * _15134) + _15152), _15168, (((_15160 + (_15150 * _15177)) * _15134) + _15154)), 0.0f)).x));
                      } else {
                        _15200 = 0.0f;
                      }
                      _15203 = ((_15148 * 0.4f) + 0.1f) * _14370;
                      _15204 = _15200 * _15203;
                      _15211 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15159 + (_15150 * _15071)) * _15134) + _15152), _15168, (((_15160 + (_15150 * _15072)) * _15134) + _15154)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_15134 * _15071) + _15131), _15139, ((_15134 * _15072) + _15133)), 0.0f)).x))) * _15203) * _15175;
                      _15222 = ((1.0f - ((1.0f - saturate((_15126 - _15211) / (1.0f - _15211))) * (1.0f - saturate((_15119 - _15204) / (1.0f - _15204))))) * _14366);
                    } else {
                      _15222 = 0.0f;
                    }
                  } else {
                    _15222 = 0.0f;
                  }
                  if (_14565) {
                    _15224 = _cloudNear;
                    _15232 = saturate(((_15030 * (1.0f - _15224)) / max(1e-05f, _14564)) + _15224);  // [sem: expr_sat]
                  } else {
                    _15232 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_14579) {
                    _15236 = ((_14334 & 32) != 0);
                    _15238 = 0.0f;
                    _15239 = 0;
                    while(true) {
                      if ((uint)_15239 < (uint)_14577) {
                        if (!((uint)(_15239 & 16) > (uint)15)) {
                          _15247 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[0].x;
                          _15248 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[1].x;
                          _15249 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[2].x;
                          _15251 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[0].y;
                          _15252 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[1].y;
                          _15253 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[2].y;
                          _15255 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[0].z;
                          _15256 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[1].z;
                          _15257 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[2].z;
                          _15259 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[0].w;
                          _15260 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[1].w;
                          _15261 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15239]._relativeWorldToLocal)[2].w;
                          _15265 = mad(_15255, _15024, mad(_15251, _14353, (_15247 * _11346))) + _15259;
                          _15269 = mad(_15256, _15024, mad(_15252, _14353, (_15248 * _11346))) + _15260;
                          _15273 = mad(_15257, _15024, mad(_15253, _14353, (_15249 * _11346))) + _15261;
                          _15275 = abs(_15269);
                          _15281 = max((abs(_15265) + -0.5f), max((_15275 + -0.5f), (abs(_15273) + -0.5f)));
                          if (!(_15281 >= 0.0f)) {
                            _15285 = __3__37__0__0__g_cloudDensityVolumes[_15239]._shapeParameter.y;
                            _15288 = max((saturate(_15285) * 0.5f), 0.0001f);
                            _15291 = saturate((_15288 + _15281) / _15288);  // [sem: expr_sat]
                            _15296 = 1.0f - ((_15291 * _15291) * (3.0f - (_15291 * 2.0f)));
                            if (!(_15296 <= 0.0f)) {
                              bool __defer_15298_15324 = false;
                              if (!(_15236) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_15265 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_15269 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_15273 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_15239)) << 3))), 0))).x) > 0.5f)) {
                                __defer_15298_15324 = true;
                              } else {
                                _15668 = _15238;
                              }
                              if (__defer_15298_15324) {
                                _15325 = __3__37__0__0__g_cloudDensityVolumes[_15239]._shapeParameter.x;
                                _15326 = __3__37__0__0__g_cloudDensityVolumes[_15239]._shapeParameter.z;
                                _15327 = __3__37__0__0__g_cloudDensityVolumes[_15239]._shapeParameter.w;
                                _15329 = __3__37__0__0__g_cloudDensityVolumes[_15239]._macroNoiseParameter.x;
                                _15330 = __3__37__0__0__g_cloudDensityVolumes[_15239]._macroNoiseParameter.y;
                                _15331 = __3__37__0__0__g_cloudDensityVolumes[_15239]._macroNoiseParameter.z;
                                _15332 = __3__37__0__0__g_cloudDensityVolumes[_15239]._macroNoiseParameter.w;
                                _15334 = __3__37__0__0__g_cloudDensityVolumes[_15239]._detailNoiseParameter.x;
                                _15335 = __3__37__0__0__g_cloudDensityVolumes[_15239]._detailNoiseParameter.y;
                                _15336 = __3__37__0__0__g_cloudDensityVolumes[_15239]._detailNoiseParameter.z;
                                _15337 = __3__37__0__0__g_cloudDensityVolumes[_15239]._detailNoiseParameter.w;
                                _15339 = __3__37__0__0__g_cloudDensityVolumes[_15239]._modeParameter.x;
                                _15340 = __3__37__0__0__g_cloudDensityVolumes[_15239]._modeParameter.y;
                                _15342 = __3__37__0__0__g_cloudDensityVolumes[_15239]._vortexParameter.x;
                                _15343 = __3__37__0__0__g_cloudDensityVolumes[_15239]._vortexParameter.y;
                                _15344 = __3__37__0__0__g_cloudDensityVolumes[_15239]._vortexParameter.z;
                                _15345 = __3__37__0__0__g_cloudDensityVolumes[_15239]._vortexParameter.w;
                                _15347 = __3__37__0__0__g_cloudDensityVolumes[_15239]._spiralParameter.x;
                                _15348 = __3__37__0__0__g_cloudDensityVolumes[_15239]._spiralParameter.y;
                                _15349 = __3__37__0__0__g_cloudDensityVolumes[_15239]._spiralParameter.z;
                                _15350 = __3__37__0__0__g_cloudDensityVolumes[_15239]._spiralParameter.w;
                                _15352 = __3__37__0__0__g_cloudDensityVolumes[_15239]._animationParameter.x;
                                _15353 = __3__37__0__0__g_cloudDensityVolumes[_15239]._animationParameter.y;
                                _15354 = __3__37__0__0__g_cloudDensityVolumes[_15239]._animationParameter.z;
                                _15355 = __3__37__0__0__g_cloudDensityVolumes[_15239]._animationParameter.w;
                                _15357 = __3__37__0__0__g_cloudDensityVolumes[_15239]._flowParameter.x;
                                _15358 = __3__37__0__0__g_cloudDensityVolumes[_15239]._flowParameter.y;
                                _15359 = __3__37__0__0__g_cloudDensityVolumes[_15239]._flowParameter.z;
                                _15361 = __3__37__0__0__g_cloudDensityVolumes[_15239]._tornadoParameter.x;
                                _15362 = __3__37__0__0__g_cloudDensityVolumes[_15239]._tornadoParameter.y;
                                _15363 = __3__37__0__0__g_cloudDensityVolumes[_15239]._tornadoParameter.z;
                                _15364 = __3__37__0__0__g_cloudDensityVolumes[_15239]._tornadoParameter.w;
                                bool __defer_15324_15401 = false;
                                if (_15236) {
                                  __defer_15324_15401 = true;
                                } else {
                                  _15370 = (max(_15330, 0.0f) * 0.5f) + (max(_15327, 0.0001f) - _15326);
                                  if (_15339 == 1) {
                                    _15392 = (((_15370 + 1.001f) + max(_15352, 0.0f)) + (max(_15345, 0.0f) * 0.5f));
                                    _15393 = (1.0f / max(max(_15348, _15349), 0.0001f));
                                  } else {
                                    if (_15339 == 2) {
                                      _15392 = ((_15370 + 0.001f) + max(max(_15361, _15362), 0.0001f));
                                      _15393 = 0.0f;
                                    } else {
                                      _15392 = (_15370 + 1.001f);
                                      _15393 = 1.0f;
                                    }
                                  }
                                  _15394 = _15392 * 0.5f;
                                  _15395 = _15393 * _15269;
                                  if (_15394 > 0.0f) {
                                    if (dot(float3(_15265, _15395, _15273), float3(_15265, _15395, _15273)) < (_15394 * _15394)) {
                                      __defer_15324_15401 = true;
                                    } else {
                                      _15668 = _15238;
                                    }
                                  } else {
                                    _15668 = _15238;
                                  }
                                }
                                if (__defer_15324_15401) {
                                  _15403 = _time.x;
                                  _15408 = sqrt((_15273 * _15273) + (_15265 * _15265)) * 2.0f;
                                  _15412 = saturate(1.0f - (_15408 / max(_15343, 0.0001f)));  // [sem: expr_sat]
                                  _15413 = _15403 * _15355;
                                  _15414 = (_15339 == 1);
                                  _15415 = (_15339 == 2);
                                  bool __defer_15401_15525 = false;
                                  bool __defer_15401_15514 = false;
                                  if (_15414) {
                                    _15492 = exp2(log2(_15412) * max(_15350, 0.0001f));
                                    _15494 = max(_15349, 0.0001f);
                                    _15498 = _15269 / (((max(_15348, 0.0001f) - _15494) * _15492) + _15494);
                                    _15505 = (((_15412 * _15412) * _15342) * ((_15408 * _15344) + _15269)) - (_15412 * _15413);
                                    _15506 = sin(_15505);
                                    _15507 = cos(_15505);
                                    _15510 = (_15507 * _15265) - (_15506 * _15273);
                                    _15513 = (_15507 * _15273) + (_15506 * _15265);
                                    if (_15415) {
                                      _15515 = 0.0f;
                                      _15516 = 1.0f;
                                      _15517 = _15492;
                                      _15518 = _15412;
                                      _15519 = _15510;
                                      _15520 = _15498;
                                      _15521 = _15513;
                                      __defer_15401_15514 = true;
                                    } else {
                                      _15526 = _15492;
                                      _15527 = _15510;
                                      _15528 = _15498;
                                      _15529 = _15513;
                                      __defer_15401_15525 = true;
                                    }
                                  } else {
                                    if (_15415) {
                                      _15419 = saturate(_15269 + 0.5f);  // [sem: expr_sat]
                                      _15425 = max(_15361, 0.0001f);
                                      _15428 = ((max(_15362, 0.0001f) - _15425) * exp2(log2(_15419) * max(_15363, 0.0001f))) + _15425;
                                      _15430 = atan(_15273 / _15265);
                                      _15433 = (_15265 < 0.0f);
                                      _15434 = (_15265 == 0.0f);
                                      _15435 = (_15273 >= 0.0f);
                                      _15436 = (_15273 < 0.0f);
                                      _15446 = max(((float)((uint)((uint)(_15340)))), 1.0f);
                                      _15447 = _15419 * _15344;
                                      _15458 = _15428 * _15337;
                                      _15460 = max((_15428 - _15458), 0.0f);
                                      _15461 = _15408 - _15460;
                                      _15462 = _15460 * (acos(min(max(cos(((((_15447 * -6.2831855f) - _15413) + select(and(_15434, _15435), 1.5707964f, select(and(_15434, _15436), -1.5707964f, select(and(_15433, _15436), (_15430 + -3.1415927f), select(and(_15433, _15435), (_15430 + 3.1415927f), _15430))))) * _15446) + _15347), -1.0f), 1.0f)) / _15446);
                                      _15467 = _15408 - _15428;
                                      _15476 = saturate(1.0f - (_15408 / _15428));  // [sem: expr_sat]
                                      _15479 = ((_15476 + _15447) * _15342) - _15413;
                                      _15480 = sin(_15479);
                                      _15481 = cos(_15479);
                                      _15515 = ((saturate(_15345) * (((-0.0f - _15467) - _15458) + sqrt((_15461 * _15461) + (_15462 * _15462)))) + _15467);
                                      _15516 = _15428;
                                      _15517 = 0.0f;
                                      _15518 = _15476;
                                      _15519 = ((_15481 * _15265) - (_15480 * _15273));
                                      _15520 = _15269;
                                      _15521 = ((_15481 * _15273) + (_15480 * _15265));
                                      __defer_15401_15514 = true;
                                    } else {
                                      _15526 = 0.0f;
                                      _15527 = _15265;
                                      _15528 = _15269;
                                      _15529 = _15273;
                                      __defer_15401_15525 = true;
                                    }
                                  }
                                  if (__defer_15401_15514) {
                                    _15541 = _15516;
                                    _15542 = _15517;
                                    _15543 = _15518;
                                    _15544 = _15519;
                                    _15545 = _15520;
                                    _15546 = _15521;
                                    _15547 = max(_15515, ((_15275 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_15401_15525) {
                                    _15530 = _15527 * 2.0f;
                                    _15531 = _15528 * 2.0f;
                                    _15532 = _15529 * 2.0f;
                                    _15541 = 1.0f;
                                    _15542 = _15526;
                                    _15543 = _15412;
                                    _15544 = _15527;
                                    _15545 = _15528;
                                    _15546 = _15529;
                                    _15547 = (sqrt(((_15531 * _15531) + (_15530 * _15530)) + (_15532 * _15532)) + -1.0f);
                                  }
                                  if (_15330 > 0.0f) {
                                    _15550 = _15403 * _15353;
                                    _15554 = max(_15329, 0.0001f);
                                    _15572 = (_15547 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15550 * _15357) + _15331) + (_15554 * _15544)), (((_15550 * _15358) + _15332) + (_15554 * _15545)), (((_15550 * _15359) + _15336) + (_15554 * _15546))), 0.0f)).x) + -0.5f) * _15330));
                                  } else {
                                    _15572 = _15547;
                                  }
                                  if (and(_15414, (_15345 > 0.0f))) {
                                    _15577 = atan(_15273 / _15265);
                                    _15580 = (_15265 < 0.0f);
                                    _15581 = (_15265 == 0.0f);
                                    _15582 = (_15273 >= 0.0f);
                                    _15583 = (_15273 < 0.0f);
                                    _15605 = (_15572 - (((_15345 * 0.5f) * _15543) * cos(((((_15408 * _15344) - _15413) + select(and(_15581, _15582), 1.5707964f, select(and(_15581, _15583), -1.5707964f, select(and(_15580, _15583), (_15577 + -3.1415927f), select(and(_15580, _15582), (_15577 + 3.1415927f), _15577))))) * max(((float)((uint)((uint)(_15340)))), 1.0f)) + _15347)));
                                  } else {
                                    _15605 = _15572;
                                  }
                                  if (and(_15415, (_15364 > 0.0f))) {
                                    _15613 = max(_15605, ((_15541 * _15364) - _15408));
                                  } else {
                                    _15613 = _15605;
                                  }
                                  _15615 = max(_15327, 0.0001f);
                                  _15621 = saturate((((_15326 - (_15542 * _15352)) + _15613) + _15615) / (_15615 * 2.0f));
                                  _15626 = 1.0f - ((_15621 * _15621) * (3.0f - (_15621 * 2.0f)));
                                  if (!or((_15626 >= 1.0f), or(or((_14351 == 1), (_15335 <= 0.0f)), (_15626 <= 0.0f)))) {
                                    _15635 = _15403 * _15354;
                                    _15639 = max(_15334, 0.0001f);
                                    _15663 = saturate(_15626 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15635 * _15357) + _15331) + (_15639 * _15544)), (((_15635 * _15358) + _15332) + (_15639 * _15545)), (((_15635 * _15359) + _15336) + (_15639 * _15546))), 0.0f)).x) * _15335) * saturate(1.0f - abs((_15626 * 2.0f) + -1.0f))));
                                  } else {
                                    _15663 = _15626;  // [sem: expr_sat]
                                  }
                                  _15668 = (((_15296 * _15325) * _15663) + _15238);
                                }
                              }
                            } else {
                              _15668 = _15238;
                            }
                          } else {
                            _15668 = _15238;
                          }
                        } else {
                          _15668 = _15238;
                        }
                        _15669 = (int)(_15239) + (int)(1);
                        if ((uint)_15669 < (uint)16) {
                          _15238 = _15668;
                          _15239 = _15669;
                          continue;
                        } else {
                          _15672 = _15668;
                        }
                      } else {
                        _15672 = _15238;
                      }
                      break;
                      break;
                    }
                    _15675 = saturate(_15672);  // [sem: _15672_sat]
                  } else {
                    _15675 = 0.0f;  // [sem: _15672_sat]
                  }
                  _15682 = max(_13230, (_14330 * _14328));
                  _15683 = ((_14330 * 20.0f) * (saturate(_15675 + (_15232 * _15222)) + saturate(_15021 + (_14575 * _14563))));
                } else {
                  _13251 = 0.0f;
                  _13252 = 0.0f;
                  _13253 = 0;
                  while(true) {
                    if ((uint)_13253 < (uint)_11539) {
                      if (!((((int)((uint)(1) << _13253)) & _11377) == 0)) {
                        _13262 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[0].x;
                        _13263 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[1].x;
                        _13264 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[2].x;
                        _13266 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[0].y;
                        _13267 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[1].y;
                        _13268 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[2].y;
                        _13270 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[0].z;
                        _13271 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[1].z;
                        _13272 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[2].z;
                        _13274 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[0].w;
                        _13275 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[1].w;
                        _13276 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13253]._relativeWorldToLocal)[2].w;
                        _13280 = mad(_13270, _11348, mad(_13266, _11347, (_13262 * _11346))) + _13274;
                        _13284 = mad(_13271, _11348, mad(_13267, _11347, (_13263 * _11346))) + _13275;
                        _13288 = mad(_13272, _11348, mad(_13268, _11347, (_13264 * _11346))) + _13276;
                        if (!or(or((abs(_13280) >= 0.5f), (abs(_13284) >= 0.5f)), (abs(_13288) >= 0.5f))) {
                          _13312 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_13280 + 0.5f), 0.03125f), 0.96875f), min(max((_13284 + 0.5f), 0.03125f), 0.96875f), ((min(max((_13288 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_13253))))) * 0.0625f)), 0.0f);
                          _13318 = max(_13251, _13312.x);
                          _13319 = max(_13252, _13312.y);
                        } else {
                          _13318 = _13251;
                          _13319 = _13252;
                        }
                      } else {
                        _13318 = _13251;
                        _13319 = _13252;
                      }
                      _13320 = (int)(_13253) + (int)(1);
                      if ((uint)_13320 < (uint)16) {
                        _13251 = _13318;
                        _13252 = _13319;
                        _13253 = _13320;
                        continue;
                      } else {
                        _13323 = _13318;
                        _13324 = _13319;
                      }
                    } else {
                      _13323 = _13251;
                      _13324 = _13252;
                    }
                    break;
                    break;
                  }
                  _13333 = max(_13211, 1e-20f);
                  _15682 = max(_13230, ((log2(max((1.0f - _13323), 0.0019607844f)) * -1.3862944f) / _13333));
                  _15683 = ((log2(max((1.0f - _13324), 0.0019607844f)) * -1.3862944f) / _13333);
                }
              } else {
                _15682 = _13230;
                _15683 = _13234;
              }
            }
            _15684 = dot(float3(_12002, _12003, _12004), float3(_12120, _12121, _12122));
            _15685 = _atmosphereThickness;
            _15688 = min(max(_12123, 16.0f), (_15685 + -16.0f));
            _15696 = max(_15688, 0.0f);
            _15698 = _earthRadius;
            _15705 = (-0.0f - sqrt(((_15698 * 2.0f) + _15696) * _15696)) / (_15698 + _15696);
            if (_15684 > _15705) {
              _15728 = ((exp2(log2(saturate((_15684 - _15705) / (1.0f - _15705))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _15728 = ((exp2(log2(saturate((_15705 - _15684) / (_15705 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _15730 = (exp2(log2(saturate((_15688 + -16.0f) / (_15685 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _15733 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_15730, _15728), 0.0f);
            _15736 = dot(float3(_12002, _12003, _12004), float3(_12116, _12117, _12118));
            if (_15736 > _15705) {
              _15759 = ((exp2(log2(saturate((_15736 - _15705) / (1.0f - _15705))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _15759 = ((exp2(log2(saturate((_15705 - _15736) / (_15705 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _15760 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_15730, _15759), 0.0f);
            _15764 = _volumeFogScatterColor.x;
            _15765 = _volumeFogScatterColor.y;
            _15766 = _volumeFogScatterColor.z;
            _15770 = (_13154 > 0.0f);
            if (_15770) {
              _15772 = 1.0f - _13154;
              _15783 = (((_15764 + -1.0f) * _15772) + _13150);
              _15784 = (((_15765 + -1.0f) * _15772) + _13151);
              _15785 = (((_15766 + -1.0f) * _15772) + _13152);
            } else {
              _15783 = (_15764 * _13150);
              _15784 = (_15765 * _13151);
              _15785 = (_15766 * _13152);
            }
            _15786 = _12838 * saturate((1.0f - saturate(_11339 / _10951)) * 10.0f);
            if (_15786 > 1e-06f) {
              _15792 = max(_15786, 1e-06f);
              _15797 = ((_15786 * _12835) / _15792);
              _15798 = ((_15786 * _12836) / _15792);
              _15799 = ((_15786 * _12837) / _15792);
            } else {
              _15797 = 1.0f;
              _15798 = 1.0f;
              _15799 = 1.0f;
            }
            if (_15770) {
              _15801 = 1.0f - _13154;
              _15812 = (((_15797 + -1.0f) * _15801) + _13150);
              _15813 = (((_15798 + -1.0f) * _15801) + _13151);
              _15814 = (((_15799 + -1.0f) * _15801) + _13152);
            } else {
              _15812 = _15797;
              _15813 = _15798;
              _15814 = _15799;
            }
            _15819 = _11342 * 0.5f;
            _15824 = ((_12133 + _11322) * _15819) + _11308;
            _15825 = ((_12134 + _11321) * _15819) + _11307;
            _15826 = ((_15786 + _11320) * _15819) + _11306;
            _15827 = ((_13161 + _11319) * _15819) + _11305;
            _15828 = _15827 + _15826;
            _15829 = _15733.x + _15824;
            _15833 = _rayleighScatteringColor;
            _15836 = (float)((uint)((uint)(((uint)((uint)(_15833)) >> 16) & 255)));
            _15839 = (float)((uint)((uint)(((uint)((uint)(_15833)) >> 8) & 255)));
            _15841 = (float)((uint)((uint)(_15833 & 255)));
            _15845 = _mieAerosolDensity;
            _15846 = _mieAerosolAbsorption;
            _15848 = _15845 * 2e-05f;
            _15849 = _15848 * (_15846 + 1.0f);
            _15850 = _15849 * (_15733.y + _15825);
            _15852 = _ozoneRatio;
            _15857 = _cloudScatteringCoefficient;
            _15858 = _distanceScale;
            _15859 = _15857 / _15858;
            _15860 = _15859 * (_15682 + _15828);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15861 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_15852 * SKY_OZONE_1);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15862 = _15861 * _15829;
            _15863 = _15860 + _15850;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15865 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_15852 * SKY_OZONE_2);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15866 = _15865 * _15829;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15868 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_15852 * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15869 = _15868 * _15829;
            _15874 = exp2((_15862 + _15863) * -1.442695f);
            _15875 = exp2((_15866 + _15863) * -1.442695f);
            _15876 = exp2((_15869 + _15863) * -1.442695f);
            _15892 = _15859 * _15858;
            _15899 = exp2(log2(1.0f - exp2((_15892 * -14.42695f) * _15786)) * 1.25f);
            _15903 = 1.0f - exp2((_15892 * -288.539f) * _13161);
            _15905 = _12133 * 1.9607843e-07f;
            _15906 = (_10839 * 0.059683103f) * _15905;
            _15910 = _15786 * 64.0f;
            _15912 = _15899 * (_15910 * _10849);
            _15918 = _15903 * ((_10867 * 2.0f) * _13161);
            _15932 = (_15859 * (_15683 + _15828)) + (_15849 * _15825);
            _15941 = exp2(((_15861 * _15824) + _15932) * -1.442695f);
            _15942 = exp2(((_15865 * _15824) + _15932) * -1.442695f);
            _15943 = exp2(((_15868 * _15824) + _15932) * -1.442695f);
            _15956 = ((_15942 * 0.33951f) + (_15941 * 0.61312f)) + (_15943 * 0.04737f);
            _15957 = ((_15942 * 0.91636f) + (_15941 * 0.0702f)) + (_15943 * 0.01345f);
            _15958 = ((_15942 * 0.10958f) + (_15941 * 0.02062f)) + (_15943 * 0.8698f);
            _15959 = _15836 * _15905;
            _15960 = _15839 * _15905;
            _15961 = _15841 * _15905;
            _15971 = _15859 * ((_15812 * _13161) + (_15797 * _15786));
            _15972 = _15859 * ((_15813 * _13161) + (_15798 * _15786));
            _15973 = _15859 * ((_15814 * _13161) + (_15799 * _15786));
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix instead of collapsing each output row onto its own
            //              channel, the single-scatter term against the view transmittance triple
            //              (_15874/_15875/_15876) and the multi-scatter gather against the sun
            //              transmittance triple (_15941/_15942/_15943), with the per-wavelength gather
            //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
            //              share of the gather carry display-referred colour and keep the vanilla
            //              matrix, as does transmittance. Each Off arm is the complete native
            //              expression.
            _15980 = SPECTRAL_SKY_AMBIENT
              ? (((_15859 * ((_15912 * _15797) + (_15918 * _15783))) * SKY_VAN_DOT(0, _15874, _15875, _15876)) + SKY_RAY_INSCATTER(0, _15874, _15875, _15876, _15836, _15839, _15841, _15906) + SKY_RAY_INSCATTER(0, _15941, _15942, _15943, (_15836 * _12109), (_15839 * _12110), (_15841 * _12111), _15905) + ((_15971 * _12109) * _15956)) * _11342
              : (((_15956 * (_15971 + _15959)) * _12109) + ((((_15875 * 0.33951f) + (_15874 * 0.61312f)) + (_15876 * 0.04737f)) * ((_15836 * _15906) + (_15859 * ((_15912 * _15797) + (_15918 * _15783)))))) * _11342;
            _15987 = SPECTRAL_SKY_AMBIENT
              ? (((_15859 * ((_15912 * _15798) + (_15918 * _15784))) * SKY_VAN_DOT(1, _15874, _15875, _15876)) + SKY_RAY_INSCATTER(1, _15874, _15875, _15876, _15836, _15839, _15841, _15906) + SKY_RAY_INSCATTER(1, _15941, _15942, _15943, (_15836 * _12109), (_15839 * _12110), (_15841 * _12111), _15905) + ((_15972 * _12110) * _15957)) * _11342
              : (((_15957 * (_15972 + _15960)) * _12110) + ((((_15875 * 0.91636f) + (_15874 * 0.0702f)) + (_15876 * 0.01345f)) * ((_15839 * _15906) + (_15859 * ((_15912 * _15798) + (_15918 * _15784)))))) * _11342;
            _15994 = SPECTRAL_SKY_AMBIENT
              ? (((_15859 * ((_15912 * _15799) + (_15918 * _15785))) * SKY_VAN_DOT(2, _15874, _15875, _15876)) + SKY_RAY_INSCATTER(2, _15874, _15875, _15876, _15836, _15839, _15841, _15906) + SKY_RAY_INSCATTER(2, _15941, _15942, _15943, (_15836 * _12109), (_15839 * _12110), (_15841 * _12111), _15905) + ((_15973 * _12111) * _15958)) * _11342
              : (((_15958 * (_15973 + _15961)) * _12111) + ((((_15875 * 0.10958f) + (_15874 * 0.02062f)) + (_15876 * 0.8698f)) * ((_15859 * ((_15912 * _15799) + (_15918 * _15785))) + (_15841 * _15906)))) * _11342;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            _15995 = _15760.x + _15824;
            _15997 = _15849 * (_15760.y + _15825);
            _15998 = _15861 * _15995;
            _15999 = _15860 + _15997;
            _16001 = _15865 * _15995;
            _16003 = _15868 * _15995;
            _16008 = exp2((_15998 + _15999) * -1.442695f);
            _16009 = exp2((_16001 + _15999) * -1.442695f);
            _16010 = exp2((_16003 + _15999) * -1.442695f);
            _16027 = (_10934 * 0.059683103f) * _15905;
            _16031 = _miePhaseConst;
            _16032 = _16031 * _16031;
            _16046 = _mieScatterColor.x;
            _16047 = _mieScatterColor.y;
            _16048 = _mieScatterColor.z;
            _16049 = _12134 * _15848;
            _16052 = ((_16049 * 0.07957747f) * (((1.0f - _16032) * 3.0f) / ((_16032 + 2.0f) * 2.0f))) * (_10934 / exp2(log2((_16032 + 1.0f) - (_16031 * _10935)) * 1.5f));
            _16057 = _15899 * (_15910 * _10942);
            _16063 = _15903 * ((_10950 * 2.0f) * _13161);
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix, the single-scatter term against the moon transmittance
            //              triple (_16008/_16009/_16010) and the multi-scatter gather against the sun
            //              transmittance triple (_15941/_15942/_15943) the game mixes it with, with the
            //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
            //              the cloud/fog share of the gather keep the vanilla matrix, as does
            //              transmittance. Each Off arm is the complete native expression.
            _16085 = SPECTRAL_SKY_AMBIENT
              ? ((((_15956 * ((_16046 * _16049) + _15971)) * _12112) + (((_15859 * ((_16057 * _15797) + (_16063 * _13150))) + (_16052 * _16046)) * SKY_VAN_DOT(0, _16008, _16009, _16010)) + SKY_RAY_INSCATTER(0, _16008, _16009, _16010, _15836, _15839, _15841, _16027) + SKY_RAY_INSCATTER(0, _15941, _15942, _15943, (_15836 * _12112), (_15839 * _12113), (_15841 * _12114), _15905)) * _11342) + _11314
              : ((((_15956 * (((_16046 * _16049) + _15959) + _15971)) * _12112) + ((((_15836 * _16027) + (_15859 * ((_16057 * _15797) + (_16063 * _13150)))) + (_16052 * _16046)) * (((_16009 * 0.33951f) + (_16008 * 0.61312f)) + (_16010 * 0.04737f)))) * _11342) + _11314;
            _16095 = SPECTRAL_SKY_AMBIENT
              ? ((((_15957 * ((_16047 * _16049) + _15972)) * _12113) + (((_15859 * ((_16057 * _15798) + (_16063 * _13151))) + (_16052 * _16047)) * SKY_VAN_DOT(1, _16008, _16009, _16010)) + SKY_RAY_INSCATTER(1, _16008, _16009, _16010, _15836, _15839, _15841, _16027) + SKY_RAY_INSCATTER(1, _15941, _15942, _15943, (_15836 * _12112), (_15839 * _12113), (_15841 * _12114), _15905)) * _11342) + _11313
              : ((((_15957 * (((_16047 * _16049) + _15960) + _15972)) * _12113) + ((((_15839 * _16027) + (_15859 * ((_16057 * _15798) + (_16063 * _13151)))) + (_16052 * _16047)) * (((_16009 * 0.91636f) + (_16008 * 0.0702f)) + (_16010 * 0.01345f)))) * _11342) + _11313;
            _16105 = SPECTRAL_SKY_AMBIENT
              ? ((((_15958 * ((_16048 * _16049) + _15973)) * _12114) + (((_15859 * ((_16057 * _15799) + (_16063 * _13152))) + (_16052 * _16048)) * SKY_VAN_DOT(2, _16008, _16009, _16010)) + SKY_RAY_INSCATTER(2, _16008, _16009, _16010, _15836, _15839, _15841, _16027) + SKY_RAY_INSCATTER(2, _15941, _15942, _15943, (_15836 * _12112), (_15839 * _12113), (_15841 * _12114), _15905)) * _11342) + _11312
              : ((((_15958 * (((_16048 * _16049) + _15961) + _15973)) * _12114) + ((((_15859 * ((_16057 * _15799) + (_16063 * _13152))) + (_15841 * _16027)) + (_16052 * _16048)) * (((_16009 * 0.10958f) + (_16008 * 0.02062f)) + (_16010 * 0.8698f)))) * _11342) + _11312;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            if (_15786 > 0.001f) {
              _16108 = _cloudPhaseConstFront;
              _16109 = _16108 * 0.5f;
              _16110 = _16109 * _16109;
              _16123 = (((1.0f - _16110) * 3.0f) / ((_16110 + 2.0f) * 2.0f)) * 0.07957747f;
              _16124 = (_10839 / exp2(log2((1.0f - (_16108 * _10829)) + _16110) * 1.5f)) * _16123;
              _16127 = _15859 * ((_15682 * 0.2f) + _15828);
              _16128 = _16127 + _15850;
              _16135 = exp2((_15862 + _16128) * -1.442695f);
              _16136 = exp2((_15866 + _16128) * -1.442695f);
              _16137 = exp2((_15869 + _16128) * -1.442695f);
              _16154 = (_11342 * 51.2f) * _15786;
              _16156 = _15899 * _15859;
              _16157 = _16156 * (_15797 * _16154);
              _16161 = _16156 * (_15798 * _16154);
              _16165 = _16156 * (_15799 * _16154);
              _16178 = (_10934 / exp2(log2((1.0f - (_16108 * _10932)) + _16110) * 1.5f)) * _16123;
              _16179 = _16127 + _15997;
              _16186 = exp2((_15998 + _16179) * -1.442695f);
              _16187 = exp2((_16001 + _16179) * -1.442695f);
              _16188 = exp2((_16003 + _16179) * -1.442695f);
              _16214 = (((_16157 * _16124) * (((_16136 * 0.33951f) + (_16135 * 0.61312f)) + (_16137 * 0.04737f))) + _15980);
              _16215 = (((_16161 * _16124) * (((_16136 * 0.91636f) + (_16135 * 0.0702f)) + (_16137 * 0.01345f))) + _15987);
              _16216 = (((_16165 * _16124) * (((_16136 * 0.10958f) + (_16135 * 0.02062f)) + (_16137 * 0.8698f))) + _15994);
              _16217 = (((_16157 * _16178) * (((_16187 * 0.33951f) + (_16186 * 0.61312f)) + (_16188 * 0.04737f))) + _16085);
              _16218 = (((_16161 * _16178) * (((_16187 * 0.91636f) + (_16186 * 0.0702f)) + (_16188 * 0.01345f))) + _16095);
              _16219 = (((_16165 * _16178) * (((_16187 * 0.10958f) + (_16186 * 0.02062f)) + (_16188 * 0.8698f))) + _16105);
            } else {
              _16214 = _15980;
              _16215 = _15987;
              _16216 = _15994;
              _16217 = _16085;
              _16218 = _16095;
              _16219 = _16105;
            }
            _16220 = saturate(((float)((int)((int)(((float)((uint)((uint)(_11966)))) * 0.33f)))) + _80) * _10828;
            _16233 = _12133;
            _16234 = _12134;
            _16235 = _15786;
            _16236 = _13161;
            _16237 = ((int)(uint)(_11982));
            _16238 = ((int)(uint)((int)(exp2((_15828 * -1.442695f) * _15859) < 0.001f)));
            _16239 = _11335;
            _16240 = select(_11961, _11963, 0);
            _16241 = _11966;
            _16242 = _16217;
            _16243 = _16218;
            _16244 = _16219;
            _16245 = ((_16214 * _16220) + _11311);
            _16246 = ((_16215 * _16220) + _11310);
            _16247 = ((_16216 * _16220) + _11309);
            _16248 = _15824;
            _16249 = _15825;
            _16250 = _15826;
            _16251 = _15827;
          }
          _16252 = (uint)((uint)(_16241)) + (uint)(1);
          if (and((_16238 == 0), and((_16237 != 0), ((uint)_16252 < (uint)128)))) {
            _11305 = _16251;
            _11306 = _16250;
            _11307 = _16249;
            _11308 = _16248;
            _11309 = _16247;
            _11310 = _16246;
            _11311 = _16245;
            _11312 = _16244;
            _11313 = _16243;
            _11314 = _16242;
            _11315 = _16252;
            _11316 = _16240;
            _11317 = _16239;
            _11318 = _16237;
            _11319 = _16236;
            _11320 = _16235;
            _11321 = _16234;
            _11322 = _16233;
            continue;
          }
          break;
          break;
        }
        _16260 = select((_16238 != 0), 1e+06f, _16250);
        _16262 = _earthRadius;
        _16264 = _cloudCirrusAltitude;
        _16265 = _16264 + _16262;
        _16269 = _10646 - ((_10643 - (_16265 * _16265)) * _152);
        if (!(_16269 < 0.0f)) {
          _16277 = ((sqrt(_16269) - _10642) / (_145 * 2.0f));
        } else {
          _16277 = -1.0f;
        }
        _16281 = _10646 - ((_10643 - (_16262 * _16262)) * _152);
        if (!(_16281 < 0.0f)) {
          _16289 = ((sqrt(_16281) - _10642) / (_145 * 2.0f));
        } else {
          _16289 = -1.0f;
        }
        if (and((_16277 >= 0.0f), (_16289 <= 0.0f))) {
          _16294 = _cloudCirrusScale;
          _16295 = _16294 * 5e-05f;
          _16296 = _16277 * _71;
          _16298 = _16277 * _73;
          _16299 = _16296 + _10636;
          _16300 = (_16277 * _66) + _10637;
          _16301 = _16298 + _10639;
          _16305 = _cloudScroll.x;
          _16306 = _cloudScroll.y;
          _16309 = (_16299 * _16295) - (_16306 * 0.0003f);
          _16310 = (_16301 * _16295) - (_16305 * 0.0003f);
          _16314 = ddy_coarse(_16309) * 0.5f;
          _16315 = ddy_coarse(_16310) * 0.5f;
          _16318 = ddx_coarse(_16309) * 0.5f;
          _16319 = ddx_coarse(_16310) * 0.5f;
          _16320 = mad(-0.57735026f, _16310, _16309);
          _16321 = mad(1.1547005f, _16310, 0.0f);
          _16322 = floor(_16320);
          _16323 = floor(_16321);
          _16324 = frac(_16320);
          _16325 = frac(_16321);
          _16327 = (1.0f - _16324) - _16325;
          _16329 = select((_16327 > -0.0f), 0.0f, 1.0f);
          _16331 = (_16329 * 2.0f) + -1.0f;
          _16338 = _16329 + _16322;
          _16343 = frac(_16338 * 0.1031f);
          _16344 = frac((_16329 + _16323) * 0.103f);
          _16345 = frac(_16338 * 0.0973f);
          _16346 = _16344 + 33.33f;
          _16347 = _16345 + 33.33f;
          _16348 = _16343 + 33.33f;
          _16349 = dot(float3(_16343, _16344, _16345), float3(_16346, _16347, _16348));
          _16350 = _16349 + _16343;
          _16351 = _16349 + _16344;
          _16352 = _16349 + _16345;
          _16363 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_16350 + _16351) * _16352) + _16309), (frac((_16350 + _16352) * _16351) + _16310)), float2(_16318, _16319), float2(_16314, _16315), int2(0, 0));
          _16371 = frac(((_16323 + 1.0f) - _16329) * 0.103f);
          _16373 = dot(float3(_16343, _16371, _16345), float3((_16371 + 33.33f), _16347, _16348));
          _16374 = _16373 + _16343;
          _16375 = _16373 + _16371;
          _16376 = _16373 + _16345;
          _16385 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_16374 + _16375) * _16376) + _16309), (frac((_16374 + _16376) * _16375) + _16310)), float2(_16318, _16319), float2(_16314, _16315), int2(0, 0));
          _16391 = (1.0f - _16329) + _16322;
          _16394 = frac(_16391 * 0.1031f);
          _16395 = frac(_16391 * 0.0973f);
          _16398 = dot(float3(_16394, _16344, _16395), float3(_16346, (_16395 + 33.33f), (_16394 + 33.33f)));
          _16399 = _16398 + _16394;
          _16400 = _16398 + _16344;
          _16401 = _16398 + _16395;
          _16410 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_16399 + _16400) * _16401) + _16309), (frac((_16399 + _16401) * _16400) + _16310)), float2(_16318, _16319), float2(_16314, _16315), int2(0, 0));
          _16424 = exp2(log2(max((-0.0f - (_16327 * _16331)), 0.0f)) * 7.0f);
          _16425 = exp2(log2(max((_16329 - (_16331 * _16325)), 0.0f)) * 7.0f);
          _16426 = exp2(log2(max((_16329 - (_16331 * _16324)), 0.0f)) * 7.0f);
          _16436 = _16424 * (((_16363.x + -1.0f) * 0.6f) + 1.0f);
          _16437 = _16425 * (((_16385.x + -1.0f) * 0.6f) + 1.0f);
          _16438 = _16426 * (((_16410.x + -1.0f) * 0.6f) + 1.0f);
          _16448 = _16424 * (((_16363.y + -1.0f) * 0.6f) + 1.0f);
          _16449 = _16425 * (((_16385.y + -1.0f) * 0.6f) + 1.0f);
          _16450 = _16426 * (((_16410.y + -1.0f) * 0.6f) + 1.0f);
          _16460 = _16424 * (((_16363.z + -1.0f) * 0.6f) + 1.0f);
          _16461 = _16425 * (((_16385.z + -1.0f) * 0.6f) + 1.0f);
          _16462 = _16426 * (((_16410.z + -1.0f) * 0.6f) + 1.0f);
          _16464 = max(dot(float3(_16436, _16437, _16438), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _16469 = max(dot(float3(_16448, _16449, _16450), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _16474 = max(dot(float3(_16460, _16461, _16462), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _16479 = max(dot(float3(_16424, _16425, _16426), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _16483 = dot(float3(_16363.x, _16385.x, _16410.x), float3((_16436 / _16464), (_16437 / _16464), (_16438 / _16464)));
          _16484 = dot(float3(_16363.y, _16385.y, _16410.y), float3((_16448 / _16469), (_16449 / _16469), (_16450 / _16469)));
          _16485 = dot(float3(_16363.z, _16385.z, _16410.z), float3((_16460 / _16474), (_16461 / _16474), (_16462 / _16474)));
          _37[0] = _16483;
          _37[1] = _16484;
          _37[2] = _16485;
          _37[3] = dot(float3(_16363.w, _16385.w, _16410.w), float3((_16424 / _16479), (_16425 / _16479), (_16426 / _16479)));
          _16491 = _cloudCirrusDensity;
          _16494 = max(0.01f, ((3.0f - _16491) * 20000.0f));
          _16498 = sqrt((_16296 * _16296) + (_16298 * _16298));
          if (!(_16498 > _16494)) {
            _16506 = (1.0f - cos((1.5707964f / _16494) * _16498));
          } else {
            _16506 = 1.0f;
          }
          _16507 = _16506 * _16491;
          _16508 = _cloudCirrusWeightR;
          _16510 = _cloudCirrusWeightG;
          _16511 = _cloudCirrusWeightB;
          _37[0] = ((_16483 * _16508) * _16507);
          _37[1] = ((_16507 * _16484) * _16510);
          _37[2] = ((_16507 * _16485) * _16511);
          _16536 = ((((sin(mad(_16310, -0.6f, (_16309 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_16310, 0.8f, (_16309 * 0.6f)) * 3.03f)) + ((sin(_16309 * 1.5f) * 0.5f) * sin(_16310 * 1.5f))) * 1.6000001f) + 1.5f;
          _16539 = (int)(min(max(_16536, 0.0f), 2.0f));
          _16548 = _37[min((uint)(_16539), 3u)];
          _16551 = (((_37[min((uint)(((int)((int)(_16539) + (int)(1)) % (int)(3))), 3u)]) - _16548) * saturate(_16536 - ((float)((int)(_16539))))) + _16548;
          _16552 = _16300 + _10629;
          _16553 = _16299 * _16299;
          _16555 = _16301 * _16301;
          _16556 = _16555 + _16553;
          _16558 = sqrt(_16556 + (_16552 * _16552));
          _16559 = _16299 / _16558;
          _16560 = _16552 / _16558;
          _16561 = _16301 / _16558;
          _16562 = _16558 - _16262;
          if (_16562 > 0.0f) {
            _16565 = dot(float3(_16559, _16560, _16561), float3(_71, _66, _73));
            _16567 = _sunDirection.x;
            _16568 = _sunDirection.y;
            _16569 = _sunDirection.z;
            _16572 = _atmosphereThickness;
            _16575 = min(max(_16562, 16.0f), (_16572 + -16.0f));
            _16583 = max(_16575, 0.0f);
            _16590 = (-0.0f - sqrt((_16583 + (_16262 * 2.0f)) * _16583)) / (_16583 + _16262);
            _16591 = (_16565 > _16590);
            if (_16591) {
              _16613 = ((exp2(log2(saturate((_16565 - _16590) / (1.0f - _16590))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _16613 = ((exp2(log2(saturate((_16590 - _16565) / (_16590 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _16615 = (exp2(log2(saturate((_16575 + -16.0f) / (_16572 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _16623 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_16615, _16613, ((1.0f - exp2(-1.1541561f - (dot(float3(_16559, _16560, _16561), float3(_16567, _16568, _16569)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _16628 = _moonDirection.x;
            _16629 = _moonDirection.y;
            _16630 = _moonDirection.z;
            if (_16591) {
              _16653 = ((exp2(log2(saturate((_16565 - _16590) / (1.0f - _16590))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _16653 = ((exp2(log2(saturate((_16590 - _16565) / (_16590 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _16659 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_16615, _16653, ((1.0f - exp2(-1.1541561f - (dot(float3(_16559, _16560, _16561), float3(_16628, _16629, _16630)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _16667 = _16623.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16668 = _16623.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16669 = _16623.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16670 = (_16659.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16671 = (_16659.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16672 = (_16659.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _16667 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16668 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16669 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16670 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16671 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16672 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _16674 = _moonDirection.x;
          _16675 = _moonDirection.y;
          _16676 = _moonDirection.z;
          _16678 = _sunDirection.x;
          _16679 = _sunDirection.y;
          _16680 = _sunDirection.z;
          _16681 = max(_16562, 0.01f);
          _16682 = -0.0f - _16681;
          _16684 = _rayleighScaledHeight;
          _16686 = _mieScaledHeight;
          _16691 = exp2((_16682 / _16684) * 1.442695f);
          _16692 = exp2((_16682 / _16686) * 1.442695f);
          _16694 = _viewPos.x;
          _16695 = _viewPos.z;
          _16696 = _16299 - _16694;
          _16697 = _16301 - _16695;
          _16700 = (_16696 * _16696) + (_16697 * _16697);
          _16701 = sqrt(_16700);
          _16703 = _cloudAltitude;
          _16707 = max(((_16701 * _16701) + -400000.0f), 0.0f) * 1e-06f;
          _16708 = _16703 - _16707;
          _16710 = _cloudAlpha;
          _16712 = _cloudDetailScale;
          _16713 = _16712 * 0.004f;
          _16714 = _cloudDetailRatio;
          _16715 = _cloudBaseScale;
          _16716 = _16715 * 0.0004f;
          _16717 = _cloudBaseContrast;
          _16719 = _cloudThickness;
          _16720 = _16300 + _16262;
          _16727 = (((-0.0f - _16262) - _16708) + sqrt(_16556 + (_16720 * _16720))) / _16719;
          if (!or((_16727 < 0.0f), (_16727 > 1.0f))) {
            _16734 = _cloudBaseDensity;
            _16739 = _cloudSeed;
            _16741 = _time.x;
            _16742 = _cloudFlow;
            _16743 = _cloudScrollMultiplier;
            _16747 = (((_16742 * 0.001f) * _16743) * _16741) + _16739;
            _16748 = _16300 - _16708;
            _16749 = _16716 * _16299;
            _16751 = _16716 * _16301;
            _16752 = (_16716 * _16748) - _16747;
            _16753 = _16715 * -0.0019999999f;
            _16754 = _16753 * _16305;
            _16755 = _16753 * _16306;
            _16762 = _16716 * _16305;
            _16763 = _16716 * _16306;
            _16766 = (_16762 * -0.9863413f) - (_16763 * 0.3600427f);
            _16769 = (_16762 * 0.3600427f) - (_16763 * 0.9863413f);
            _16783 = 1.0f - sqrt(saturate((1.0f - _16727) * 1.4285715f));
            _16785 = saturate(_16727 * 10.0f);  // [sem: expr_sat]
            _16789 = max((_16783 * 0.5f), ((_16783 * _16783) * _16783));
            _16790 = (_16717 * 10.0f) + 1.0f;
            _16791 = (saturate((_16734 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _16801 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16749 * 0.7f) + 0.37f) + _16766), (_16752 + 0.29f), (((_16751 * 0.7f) + 0.71f) + _16769)), 0.0f)).x) + -0.5f) + (_16791 / _16790)) * ((_16717 * 12.857142f) + 1.2857143f)) - _16789) * _16785;
            _16808 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_16754 + _16749), _16752, (_16755 + _16751)), 0.0f)).x) + -0.5f) * _16790) + _16791) - _16789) * _16785;
            if (!and((_16801 <= 0.0f), (_16808 <= 0.0f))) {
              _16813 = _16713 * _16299;
              _16815 = _16713 * _16301;
              _16816 = _16713 / _16716;
              _16821 = (_16713 * _16748) - (_16816 * _16747);
              _16830 = saturate(max((_16701 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _16832 = 1.884f - (_16830 * 1.413f);
              _16833 = _16832 * _16713;
              _16834 = _16833 * _16299;
              _16836 = _16833 * _16301;
              _16840 = -1.2355001f - (_16830 * 0.7065f);
              _16841 = _16762 * _16840;
              _16842 = _16763 * _16840;
              _16850 = (_16833 * _16748) - ((_16747 * 4.355f) * _16816);
              _16857 = (saturate(_16727 * 4.0f) * 0.8f) + 0.2f;
              _16858 = _16766 * 1.4285715f;
              _16859 = _16769 * 1.4285715f;
              [branch]
              if (_16801 > 0.0f) {
                _16882 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_16816 * _16858) + _16813), _16821, ((_16816 * _16859) + _16815)), 0.0f)).x)) * _16857) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16841 + (_16832 * _16858)) * _16816) + _16834), _16850, (((_16842 + (_16832 * _16859)) * _16816) + _16836)), 0.0f)).x));
              } else {
                _16882 = 0.0f;
              }
              _16883 = _16882 * _16714;
              _16890 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_16816 * _16754) + _16813), _16821, ((_16816 * _16755) + _16815)), 0.0f)).x)) * _16714) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16841 + (_16832 * _16754)) * _16816) + _16834), _16850, (((_16842 + (_16832 * _16755)) * _16816) + _16836)), 0.0f)).x)) * _16857;
              _16901 = ((1.0f - ((1.0f - saturate((_16808 - _16890) / (1.0f - _16890))) * (1.0f - saturate((_16801 - _16883) / (1.0f - _16883))))) * _16710);
            } else {
              _16901 = 0.0f;
            }
          } else {
            _16901 = 0.0f;
          }
          _16902 = _cloudFadeRange;
          if (_16902 > 1e-05f) {
            _16905 = _cloudNear;
            _16913 = saturate((((1.0f - _16905) * _16701) / max(1e-05f, _16902)) + _16905);  // [sem: expr_sat]
          } else {
            _16913 = 1.0f;  // [sem: expr_sat]
          }
          _16916 = _cloudDensityVolumeInfo.x;
          _16918 = select(((uint)_16916 < (uint)17), _16916, 0);
          if (!or((_11162 == 0), (_16918 == 0))) {
            _16923 = _cloudDensityVolumeInfo.y;
            _16925 = ((_16923 & 32) != 0);
            _16927 = 0.0f;
            _16928 = 0;
            while(true) {
              if ((uint)_16928 < (uint)_16918) {
                if (!((((int)((uint)(1) << _16928)) & _11162) == 0)) {
                  _16937 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[0].x;
                  _16938 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[1].x;
                  _16939 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[2].x;
                  _16941 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[0].y;
                  _16942 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[1].y;
                  _16943 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[2].y;
                  _16945 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[0].z;
                  _16946 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[1].z;
                  _16947 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[2].z;
                  _16949 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[0].w;
                  _16950 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[1].w;
                  _16951 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16928]._relativeWorldToLocal)[2].w;
                  _16955 = mad(_16945, _16301, mad(_16941, _16300, (_16937 * _16299))) + _16949;
                  _16959 = mad(_16946, _16301, mad(_16942, _16300, (_16938 * _16299))) + _16950;
                  _16963 = mad(_16947, _16301, mad(_16943, _16300, (_16939 * _16299))) + _16951;
                  _16965 = abs(_16959);
                  _16971 = max((abs(_16955) + -0.5f), max((_16965 + -0.5f), (abs(_16963) + -0.5f)));
                  if (!(_16971 >= 0.0f)) {
                    _16975 = __3__37__0__0__g_cloudDensityVolumes[_16928]._shapeParameter.y;
                    _16978 = max((saturate(_16975) * 0.5f), 0.0001f);
                    _16981 = saturate((_16978 + _16971) / _16978);  // [sem: expr_sat]
                    _16986 = 1.0f - ((_16981 * _16981) * (3.0f - (_16981 * 2.0f)));
                    if (!(_16986 <= 0.0f)) {
                      bool __defer_16988_17014 = false;
                      if (!(_16925) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_16955 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_16959 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_16963 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_16928)) << 3))), 0))).x) > 0.5f)) {
                        __defer_16988_17014 = true;
                      } else {
                        _17356 = _16927;
                      }
                      if (__defer_16988_17014) {
                        _17015 = __3__37__0__0__g_cloudDensityVolumes[_16928]._shapeParameter.x;
                        _17016 = __3__37__0__0__g_cloudDensityVolumes[_16928]._shapeParameter.z;
                        _17017 = __3__37__0__0__g_cloudDensityVolumes[_16928]._shapeParameter.w;
                        _17019 = __3__37__0__0__g_cloudDensityVolumes[_16928]._macroNoiseParameter.x;
                        _17020 = __3__37__0__0__g_cloudDensityVolumes[_16928]._macroNoiseParameter.y;
                        _17021 = __3__37__0__0__g_cloudDensityVolumes[_16928]._macroNoiseParameter.z;
                        _17022 = __3__37__0__0__g_cloudDensityVolumes[_16928]._macroNoiseParameter.w;
                        _17024 = __3__37__0__0__g_cloudDensityVolumes[_16928]._detailNoiseParameter.x;
                        _17025 = __3__37__0__0__g_cloudDensityVolumes[_16928]._detailNoiseParameter.y;
                        _17026 = __3__37__0__0__g_cloudDensityVolumes[_16928]._detailNoiseParameter.z;
                        _17027 = __3__37__0__0__g_cloudDensityVolumes[_16928]._detailNoiseParameter.w;
                        _17029 = __3__37__0__0__g_cloudDensityVolumes[_16928]._modeParameter.x;
                        _17030 = __3__37__0__0__g_cloudDensityVolumes[_16928]._modeParameter.y;
                        _17032 = __3__37__0__0__g_cloudDensityVolumes[_16928]._vortexParameter.x;
                        _17033 = __3__37__0__0__g_cloudDensityVolumes[_16928]._vortexParameter.y;
                        _17034 = __3__37__0__0__g_cloudDensityVolumes[_16928]._vortexParameter.z;
                        _17035 = __3__37__0__0__g_cloudDensityVolumes[_16928]._vortexParameter.w;
                        _17037 = __3__37__0__0__g_cloudDensityVolumes[_16928]._spiralParameter.x;
                        _17038 = __3__37__0__0__g_cloudDensityVolumes[_16928]._spiralParameter.y;
                        _17039 = __3__37__0__0__g_cloudDensityVolumes[_16928]._spiralParameter.z;
                        _17040 = __3__37__0__0__g_cloudDensityVolumes[_16928]._spiralParameter.w;
                        _17042 = __3__37__0__0__g_cloudDensityVolumes[_16928]._animationParameter.x;
                        _17043 = __3__37__0__0__g_cloudDensityVolumes[_16928]._animationParameter.y;
                        _17044 = __3__37__0__0__g_cloudDensityVolumes[_16928]._animationParameter.z;
                        _17045 = __3__37__0__0__g_cloudDensityVolumes[_16928]._animationParameter.w;
                        _17047 = __3__37__0__0__g_cloudDensityVolumes[_16928]._flowParameter.x;
                        _17048 = __3__37__0__0__g_cloudDensityVolumes[_16928]._flowParameter.y;
                        _17049 = __3__37__0__0__g_cloudDensityVolumes[_16928]._flowParameter.z;
                        _17051 = __3__37__0__0__g_cloudDensityVolumes[_16928]._tornadoParameter.x;
                        _17052 = __3__37__0__0__g_cloudDensityVolumes[_16928]._tornadoParameter.y;
                        _17053 = __3__37__0__0__g_cloudDensityVolumes[_16928]._tornadoParameter.z;
                        _17054 = __3__37__0__0__g_cloudDensityVolumes[_16928]._tornadoParameter.w;
                        bool __defer_17014_17091 = false;
                        if (_16925) {
                          __defer_17014_17091 = true;
                        } else {
                          _17060 = (max(_17020, 0.0f) * 0.5f) + (max(_17017, 0.0001f) - _17016);
                          if (_17029 == 1) {
                            _17082 = (((_17060 + 1.001f) + max(_17042, 0.0f)) + (max(_17035, 0.0f) * 0.5f));
                            _17083 = (1.0f / max(max(_17038, _17039), 0.0001f));
                          } else {
                            if (_17029 == 2) {
                              _17082 = ((_17060 + 0.001f) + max(max(_17051, _17052), 0.0001f));
                              _17083 = 0.0f;
                            } else {
                              _17082 = (_17060 + 1.001f);
                              _17083 = 1.0f;
                            }
                          }
                          _17084 = _17082 * 0.5f;
                          _17085 = _17083 * _16959;
                          if (_17084 > 0.0f) {
                            if (dot(float3(_16955, _17085, _16963), float3(_16955, _17085, _16963)) < (_17084 * _17084)) {
                              __defer_17014_17091 = true;
                            } else {
                              _17356 = _16927;
                            }
                          } else {
                            _17356 = _16927;
                          }
                        }
                        if (__defer_17014_17091) {
                          _17093 = _time.x;
                          _17098 = sqrt((_16963 * _16963) + (_16955 * _16955)) * 2.0f;
                          _17102 = saturate(1.0f - (_17098 / max(_17033, 0.0001f)));  // [sem: expr_sat]
                          _17103 = _17093 * _17045;
                          _17104 = (_17029 == 1);
                          _17105 = (_17029 == 2);
                          bool __defer_17091_17215 = false;
                          bool __defer_17091_17204 = false;
                          if (_17104) {
                            _17182 = exp2(log2(_17102) * max(_17040, 0.0001f));
                            _17184 = max(_17039, 0.0001f);
                            _17188 = _16959 / (((max(_17038, 0.0001f) - _17184) * _17182) + _17184);
                            _17195 = (((_17102 * _17102) * _17032) * ((_17098 * _17034) + _16959)) - (_17102 * _17103);
                            _17196 = sin(_17195);
                            _17197 = cos(_17195);
                            _17200 = (_17197 * _16955) - (_17196 * _16963);
                            _17203 = (_17197 * _16963) + (_17196 * _16955);
                            if (_17105) {
                              _17205 = 0.0f;
                              _17206 = 1.0f;
                              _17207 = _17182;
                              _17208 = _17102;
                              _17209 = _17200;
                              _17210 = _17188;
                              _17211 = _17203;
                              __defer_17091_17204 = true;
                            } else {
                              _17216 = _17182;
                              _17217 = _17200;
                              _17218 = _17188;
                              _17219 = _17203;
                              __defer_17091_17215 = true;
                            }
                          } else {
                            if (_17105) {
                              _17109 = saturate(_16959 + 0.5f);  // [sem: expr_sat]
                              _17115 = max(_17051, 0.0001f);
                              _17118 = ((max(_17052, 0.0001f) - _17115) * exp2(log2(_17109) * max(_17053, 0.0001f))) + _17115;
                              _17120 = atan(_16963 / _16955);
                              _17123 = (_16955 < 0.0f);
                              _17124 = (_16955 == 0.0f);
                              _17125 = (_16963 >= 0.0f);
                              _17126 = (_16963 < 0.0f);
                              _17136 = max(((float)((uint)((uint)(_17030)))), 1.0f);
                              _17137 = _17109 * _17034;
                              _17148 = _17118 * _17027;
                              _17150 = max((_17118 - _17148), 0.0f);
                              _17151 = _17098 - _17150;
                              _17152 = _17150 * (acos(min(max(cos(((((_17137 * -6.2831855f) - _17103) + select(and(_17124, _17125), 1.5707964f, select(and(_17124, _17126), -1.5707964f, select(and(_17123, _17126), (_17120 + -3.1415927f), select(and(_17123, _17125), (_17120 + 3.1415927f), _17120))))) * _17136) + _17037), -1.0f), 1.0f)) / _17136);
                              _17157 = _17098 - _17118;
                              _17166 = saturate(1.0f - (_17098 / _17118));  // [sem: expr_sat]
                              _17169 = ((_17166 + _17137) * _17032) - _17103;
                              _17170 = sin(_17169);
                              _17171 = cos(_17169);
                              _17205 = ((saturate(_17035) * (((-0.0f - _17157) - _17148) + sqrt((_17151 * _17151) + (_17152 * _17152)))) + _17157);
                              _17206 = _17118;
                              _17207 = 0.0f;
                              _17208 = _17166;
                              _17209 = ((_17171 * _16955) - (_17170 * _16963));
                              _17210 = _16959;
                              _17211 = ((_17171 * _16963) + (_17170 * _16955));
                              __defer_17091_17204 = true;
                            } else {
                              _17216 = 0.0f;
                              _17217 = _16955;
                              _17218 = _16959;
                              _17219 = _16963;
                              __defer_17091_17215 = true;
                            }
                          }
                          if (__defer_17091_17204) {
                            _17231 = _17206;
                            _17232 = _17207;
                            _17233 = _17208;
                            _17234 = _17209;
                            _17235 = _17210;
                            _17236 = _17211;
                            _17237 = max(_17205, ((_16965 * 2.0f) + -1.0f));
                          }
                          if (__defer_17091_17215) {
                            _17220 = _17217 * 2.0f;
                            _17221 = _17218 * 2.0f;
                            _17222 = _17219 * 2.0f;
                            _17231 = 1.0f;
                            _17232 = _17216;
                            _17233 = _17102;
                            _17234 = _17217;
                            _17235 = _17218;
                            _17236 = _17219;
                            _17237 = (sqrt(((_17221 * _17221) + (_17220 * _17220)) + (_17222 * _17222)) + -1.0f);
                          }
                          if (_17020 > 0.0f) {
                            _17240 = _17093 * _17043;
                            _17244 = max(_17019, 0.0001f);
                            _17262 = (_17237 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17240 * _17047) + _17021) + (_17244 * _17234)), (((_17240 * _17048) + _17022) + (_17244 * _17235)), (((_17240 * _17049) + _17026) + (_17244 * _17236))), 0.0f)).x) + -0.5f) * _17020));
                          } else {
                            _17262 = _17237;
                          }
                          if (and(_17104, (_17035 > 0.0f))) {
                            _17267 = atan(_16963 / _16955);
                            _17270 = (_16955 < 0.0f);
                            _17271 = (_16955 == 0.0f);
                            _17272 = (_16963 >= 0.0f);
                            _17273 = (_16963 < 0.0f);
                            _17295 = (_17262 - (((_17035 * 0.5f) * _17233) * cos(((((_17098 * _17034) - _17103) + select(and(_17271, _17272), 1.5707964f, select(and(_17271, _17273), -1.5707964f, select(and(_17270, _17273), (_17267 + -3.1415927f), select(and(_17270, _17272), (_17267 + 3.1415927f), _17267))))) * max(((float)((uint)((uint)(_17030)))), 1.0f)) + _17037)));
                          } else {
                            _17295 = _17262;
                          }
                          if (and(_17105, (_17054 > 0.0f))) {
                            _17303 = max(_17295, ((_17231 * _17054) - _17098));
                          } else {
                            _17303 = _17295;
                          }
                          _17305 = max(_17017, 0.0001f);
                          _17311 = saturate((((_17016 - (_17232 * _17042)) + _17303) + _17305) / (_17305 * 2.0f));  // [sem: expr_sat]
                          _17316 = 1.0f - ((_17311 * _17311) * (3.0f - (_17311 * 2.0f)));
                          if (!or((_17316 >= 1.0f), or((_17025 <= 0.0f), (_17316 <= 0.0f)))) {
                            _17323 = _17093 * _17044;
                            _17327 = max(_17024, 0.0001f);
                            _17351 = saturate(_17316 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17323 * _17047) + _17021) + (_17327 * _17234)), (((_17323 * _17048) + _17022) + (_17327 * _17235)), (((_17323 * _17049) + _17026) + (_17327 * _17236))), 0.0f)).x) * _17025) * saturate(1.0f - abs((_17316 * 2.0f) + -1.0f))));
                          } else {
                            _17351 = _17316;  // [sem: expr_sat]
                          }
                          _17356 = (((_16986 * _17015) * _17351) + _16927);
                        }
                      }
                    } else {
                      _17356 = _16927;
                    }
                  } else {
                    _17356 = _16927;
                  }
                } else {
                  _17356 = _16927;
                }
                _17357 = (int)(_16928) + (int)(1);
                if ((uint)_17357 < (uint)16) {
                  _16927 = _17356;
                  _16928 = _17357;
                  continue;
                } else {
                  _17360 = _17356;
                }
              } else {
                _17360 = _16927;
              }
              break;
              break;
            }
            _17363 = saturate(_17360);  // [sem: _17360_sat]
          } else {
            _17363 = 0.0f;  // [sem: _17360_sat]
          }
          _17366 = _viewPos.y;
          _17367 = _16300 - _17366;
          _17370 = sqrt(_16700 + (_17367 * _17367));
          _17374 = _heightFogScale;
          _17376 = max(1e-06f, (_17374 * 0.0025f));
          _17377 = _17376 * _16305;
          _17378 = _17376 * _16306;
          _17379 = _17376 * _16299;
          _17380 = _17376 * _16300;
          _17381 = _17376 * _16301;
          _17402 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17379 * 6.393882f) - (_17377 * 1.871f)), (_17380 * 6.393882f), ((_17381 * 6.393882f) - (_17378 * 1.871f))), 0.0f);
          _17408 = _heightFogNoiseRange_reserved.x;
          _17410 = saturate(1.0f - _17408);  // [sem: expr_sat]
          _17415 = _heightFogBaseline;
          _17418 = _heightFogFalloff;
          _17423 = _heightFogDensity;
          _17427 = (((saturate(_17370 * 0.0078125f) * 2.0f) * exp2((_17418 * -0.14426951f) * max(0.001f, (_16681 - _17415)))) * ((((1.0f - _17410) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17379 * 0.5127f) - _17377), (_17380 * 0.5127f), ((_17381 * 0.5127f) - _17378)), 0.0f)).x))) * (((0.5f - _17402.x) * saturate((_17370 + -300.0f) * 0.0025f)) + _17402.x)) + _17410)) * _17423;
          _17428 = _16300 - _16703;
          _17430 = (_17428 + _16707) / _16719;
          _17433 = or((_16679 > 0.0f), (_16679 > _16675));
          _17434 = select(_17433, _16678, _16674);
          _17435 = select(_17433, _16679, _16675);
          _17436 = select(_17433, _16680, _16676);
          _17437 = (_17435 > 0.0f);
          _17446 = ((0.5f - (((float)((int)((int)((int)(uint)(_17437)) - (int)((int)(uint)((int)(_17435 < 0.0f)))))) * 0.5f)) * _16719) + _16708;
          if (_16300 < _16708) {
            _17449 = dot(float3(0.0f, 1.0f, 0.0f), float3(_17434, _17435, _17436));
            _17455 = select((abs(_17449) < 1e-08f), 1e+08f, ((_17446 - dot(float3(0.0f, 1.0f, 0.0f), float3(_16299, _16300, _16301))) / _17449));
            _17461 = ((_17455 * _17434) + _16299);
            _17462 = _17446;
            _17463 = ((_17455 * _17436) + _16301);
          } else {
            _17461 = _16299;
            _17462 = _16300;
            _17463 = _16301;
          }
          _17476 = _cloudScatteringCoefficient;
          _17477 = _distanceScale;
          _17478 = _17476 / _17477;
          _17483 = abs(_17435);
          _17485 = saturate(_17483 * 4.0f);  // [sem: expr_sat]
          _17487 = (_17485 * _17485) * exp2(((_17477 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_17461 - _16694) * 5e-05f) + 0.5f), ((_17462 - _16703) / _16719), (((_17463 - _16695) * 5e-05f) + 0.5f)), 0.0f)).x)) * _17478);
          _17493 = ((1.0f - _17487) * saturate((_17428 - _16719) * 0.1f)) + _17487;
          _17496 = -0.0f - _17478;
          _17497 = (log2(_17493) * 0.6931472f) / _17496;
          _17501 = (log2(max(_17493, 0.5f)) * 0.6931472f) / _17496;
          bool __branch_chain_17460;
          if (and((_17430 >= 0.0f), (_17430 <= 1.0f))) {
            _17508 = 16;
            __branch_chain_17460 = true;
          } else {
            if (_17363 > 0.001f) {
              _17508 = 8;
              __branch_chain_17460 = true;
            } else {
              _19961 = _17497;
              _19962 = _17501;
              __branch_chain_17460 = false;
            }
          }
          if (__branch_chain_17460) {
            if (saturate(_17363 + (_16913 * _16901)) > 0.001f) {
              _17512 = _cloudDensityVolumeInfo.y;
              if (or((!(_17363 > 0.001f)), ((_17508 & _17512) == 0))) {
                _17606 = (_16300 - _16708) / _16719;
                if (and(and((_17606 >= 0.0f), (_17606 <= 1.0f)), (_17483 > 0.001f))) {
                  _17621 = min(300.0f, (((_16708 - _16300) + select(_17437, _16719, 0.0f)) / _17435));
                } else {
                  _17621 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_16916)) + (uint)(-1))) > (uint)15)) {
                  if ((_17512 & 1) == 0) {
                    _17826 = 0.0f;
                    _17827 = 3.4028235e+38f;
                    _17828 = ((int)((uint)((uint)(1) << (_16916 & 31)) + (uint)(-1)));
                  } else {
                    _17633 = 0;
                    _17634 = 3.4028235e+38f;
                    _17635 = 0.0f;
                    _17636 = 0;
                    while(true) {
                      if ((uint)_17633 < (uint)_16916) {
                        _17641 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[0].x;
                        _17642 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[1].x;
                        _17643 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[2].x;
                        _17645 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[0].y;
                        _17646 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[1].y;
                        _17647 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[2].y;
                        _17649 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[0].z;
                        _17650 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[1].z;
                        _17651 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[2].z;
                        _17653 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[0].w;
                        _17654 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[1].w;
                        _17655 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17633]._relativeWorldToLocal)[2].w;
                        _17659 = mad(_17649, _16301, mad(_17645, _16300, (_17641 * _16299))) + _17653;
                        _17663 = mad(_17650, _16301, mad(_17646, _16300, (_17642 * _16299))) + _17654;
                        _17667 = mad(_17651, _16301, mad(_17647, _16300, (_17643 * _16299))) + _17655;
                        _17670 = mad(_17649, _17436, mad(_17645, _17435, (_17641 * _17434)));
                        _17673 = mad(_17650, _17436, mad(_17646, _17435, (_17642 * _17434)));
                        _17676 = mad(_17651, _17436, mad(_17647, _17435, (_17643 * _17434)));
                        _17677 = abs(_17670);
                        bool __defer_17638_17682 = false;
                        if (!(_17677 < 1e-06f) || !(abs(_17659) > 0.5f)) {
                          __defer_17638_17682 = true;
                        } else {
                          _17816 = _17634;
                          _17817 = _17635;
                          _17818 = _17636;
                        }
                        if (__defer_17638_17682) {
                          _17683 = abs(_17673);
                          bool __defer_17682_17688 = false;
                          if (!(_17683 < 1e-06f) || !(abs(_17663) > 0.5f)) {
                            __defer_17682_17688 = true;
                          } else {
                            _17816 = _17634;
                            _17817 = _17635;
                            _17818 = _17636;
                          }
                          if (__defer_17682_17688) {
                            _17689 = abs(_17676);
                            bool __defer_17688_17694 = false;
                            if (!(_17689 < 1e-06f) || !(abs(_17667) > 0.5f)) {
                              __defer_17688_17694 = true;
                            } else {
                              _17816 = _17634;
                              _17817 = _17635;
                              _17818 = _17636;
                            }
                            if (__defer_17688_17694) {
                              _17704 = max(_17677, 1e-06f) * select((_17670 < 0.0f), -1.0f, 1.0f);
                              _17705 = max(_17683, 1e-06f) * select((_17673 < 0.0f), -1.0f, 1.0f);
                              _17706 = max(_17689, 1e-06f) * select((_17676 < 0.0f), -1.0f, 1.0f);
                              _17710 = (-0.5f - _17659) / _17704;
                              _17711 = (-0.5f - _17663) / _17705;
                              _17712 = (-0.5f - _17667) / _17706;
                              _17716 = (0.5f - _17659) / _17704;
                              _17717 = (0.5f - _17663) / _17705;
                              _17718 = (0.5f - _17667) / _17706;
                              _17729 = max(max(max(min(_17710, _17716), min(_17711, _17717)), min(_17712, _17718)), 0.0f);
                              _17730 = min(min(min(max(_17710, _17716), max(_17711, _17717)), max(_17712, _17718)), 3.4028235e+38f);
                              if (!(_17730 < _17729)) {
                                _17734 = __3__37__0__0__g_cloudDensityVolumes[_17633]._shapeParameter.z;
                                _17735 = __3__37__0__0__g_cloudDensityVolumes[_17633]._shapeParameter.w;
                                _17737 = __3__37__0__0__g_cloudDensityVolumes[_17633]._macroNoiseParameter.y;
                                _17739 = __3__37__0__0__g_cloudDensityVolumes[_17633]._modeParameter.x;
                                _17742 = __3__37__0__0__g_cloudDensityVolumes[_17633]._tornadoParameter.x;
                                _17743 = __3__37__0__0__g_cloudDensityVolumes[_17633]._tornadoParameter.y;
                                _17748 = (max(_17737, 0.0f) * 0.5f) + (max(_17735, 0.0001f) - _17734);
                                if (_17739 == 1) {
                                  _17753 = __3__37__0__0__g_cloudDensityVolumes[_17633]._animationParameter.x;
                                  _17754 = __3__37__0__0__g_cloudDensityVolumes[_17633]._spiralParameter.z;
                                  _17755 = __3__37__0__0__g_cloudDensityVolumes[_17633]._spiralParameter.y;
                                  _17757 = __3__37__0__0__g_cloudDensityVolumes[_17633]._vortexParameter.w;
                                  _17776 = (((_17748 + 1.001f) + max(_17753, 0.0f)) + (max(_17757, 0.0f) * 0.5f));
                                  _17777 = (1.0f / max(max(_17755, _17754), 0.0001f));
                                } else {
                                  if (_17739 == 2) {
                                    _17776 = ((_17748 + 0.001f) + max(max(_17742, _17743), 0.0001f));
                                    _17777 = 0.0f;
                                  } else {
                                    _17776 = (_17748 + 1.001f);
                                    _17777 = 1.0f;
                                  }
                                }
                                _17778 = _17776 * 0.5f;
                                if (!(_17778 <= 0.0f)) {
                                  _17781 = _17777 * _17663;
                                  _17782 = _17777 * _17673;
                                  _17783 = dot(float3(_17670, _17782, _17676), float3(_17670, _17782, _17676));
                                  _17786 = dot(float3(_17659, _17781, _17667), float3(_17659, _17781, _17667)) - (_17778 * _17778);
                                  bool __defer_17780_17806 = false;
                                  if (_17783 < 1e-12f) {
                                    _17807 = (_17786 < 0.0f);
                                    _17808 = _17729;
                                    _17809 = _17730;
                                    __defer_17780_17806 = true;
                                  } else {
                                    _17791 = dot(float3(_17659, _17781, _17667), float3(_17670, _17782, _17676));
                                    _17794 = (_17791 * _17791) - (_17786 * _17783);
                                    if (!(_17794 < 0.0f)) {
                                      _17797 = sqrt(_17794);
                                      _17801 = max(_17729, (((-0.0f - _17791) - _17797) / _17783));
                                      _17804 = min(_17730, ((_17797 - _17791) / _17783));
                                      _17807 = (_17804 >= _17801);
                                      _17808 = _17801;
                                      _17809 = _17804;
                                      __defer_17780_17806 = true;
                                    } else {
                                      _17816 = _17634;
                                      _17817 = _17635;
                                      _17818 = _17636;
                                    }
                                  }
                                  if (__defer_17780_17806) {
                                    if (_17807) {
                                      _17816 = min(_17634, _17808);
                                      _17817 = max(_17635, _17809);
                                      _17818 = ((int)(_17636) | (int)((int)((uint)(1) << _17633)));
                                    } else {
                                      _17816 = _17634;
                                      _17817 = _17635;
                                      _17818 = _17636;
                                    }
                                  }
                                } else {
                                  _17816 = _17634;
                                  _17817 = _17635;
                                  _17818 = _17636;
                                }
                              } else {
                                _17816 = _17634;
                                _17817 = _17635;
                                _17818 = _17636;
                              }
                            }
                          }
                        }
                        _17819 = (int)(_17633) + (int)(1);
                        if ((uint)_17819 < (uint)16) {
                          _17633 = _17819;
                          _17634 = _17816;
                          _17635 = _17817;
                          _17636 = _17818;
                          continue;
                        } else {
                          _17822 = _17816;
                          _17823 = _17817;
                          _17824 = _17818;
                        }
                      } else {
                        _17822 = _17634;
                        _17823 = _17635;
                        _17824 = _17636;
                      }
                      _17826 = _17822;
                      _17827 = _17823;
                      _17828 = _17824;
                      break;
                    }
                  }
                } else {
                  _17826 = 3.4028235e+38f;
                  _17827 = 0.0f;
                  _17828 = 0;
                }
                _17829 = _17621 * 0.2f;
                _17833 = _17621 * 0.1f;
                _17840 = _climateTextureOnePixelMeter.x;
                _17841 = _climateTextureOnePixelMeter.y;
                _17853 = 0.0f;
                _17854 = _17829;
                _17855 = (_17829 * _17434);
                _17856 = (_17829 * _17435);
                _17857 = (_17829 * _17436);
                _17858 = _17833;
                _17859 = ((_17833 * _17434) + _16299);
                _17860 = ((_17833 * _17435) + _16300);
                _17861 = ((_17833 * _17436) + _16301);
                _17862 = 0;
                while(true) {
                  _17866 = select(and((_17858 >= _17826), (_17858 <= _17827)), _17828, 0);
                  _17867 = _17860 + _16262;
                  _17871 = (_17861 * _17861) + (_17859 * _17859);
                  _17875 = _earthRadius;
                  _17876 = -0.0f - _17875;
                  _17877 = sqrt(_17871 + (_17867 * _17867)) - _17875;
                  _17879 = _viewPos.x;
                  _17880 = _viewPos.z;
                  _17881 = _17859 - _17879;
                  _17882 = _17861 - _17880;
                  _17886 = sqrt((_17881 * _17881) + (_17882 * _17882));
                  _17888 = _cloudAltitude;
                  _17892 = max(((_17886 * _17886) + -400000.0f), 0.0f) * 1e-06f;
                  _17896 = _cloudThickness;
                  _17897 = ((_17877 - _17888) + _17892) / _17896;
                  _17898 = (_17866 == 0);
                  bool __defer_17852_18594 = false;
                  bool __defer_17852_17911 = false;
                  if (!(_17898) || ((_17898) && (!(or((_17897 < 0.0f), (_17897 > 1.0f)))))) {
                    __defer_17852_17911 = true;
                  } else {
                    bool __branch_chain_17903;
                    if (!and((_17858 > _17827), (_17877 > (_17896 + _17888)))) {
                      _18595 = _17853;
                      __branch_chain_17903 = true;
                    } else {
                      if (!(dot(float3(_17859, _17867, _17861), float3(_17434, _17435, _17436)) >= 0.0f)) {
                        _18595 = _17853;
                        __branch_chain_17903 = true;
                      } else {
                        _18607 = _17853;
                        __branch_chain_17903 = false;
                      }
                    }
                    if (__branch_chain_17903) {
                      __defer_17852_18594 = true;
                    }
                  }
                  if (__defer_17852_17911) {
                    _17912 = _17888 - _17892;
                    _17914 = _cloudAlpha;
                    _17916 = _cloudDetailScale;
                    _17917 = _17916 * 0.004f;
                    _17918 = _cloudDetailRatio;
                    _17919 = _cloudBaseScale;
                    _17920 = _17919 * 0.0004f;
                    _17921 = _cloudBaseContrast;
                    _17922 = _17875 + _17860;
                    _17928 = ((_17876 - _17912) + sqrt(_17871 + (_17922 * _17922))) / _17896;
                    if (!or((_17928 < 0.0f), (_17928 > 1.0f))) {
                      _17935 = _cloudBaseDensity;
                      _17941 = _cloudSeed;
                      _17943 = _time.x;
                      _17944 = _cloudFlow;
                      _17945 = _cloudScrollMultiplier;
                      _17949 = (((_17945 * 0.001f) * _17944) * _17943) + _17941;
                      _17950 = _17860 - _17912;
                      _17951 = _17920 * _17859;
                      _17953 = _17920 * _17861;
                      _17954 = (_17920 * _17950) - _17949;
                      _17956 = _cloudScroll.x;
                      _17957 = _cloudScroll.y;
                      _17958 = _17919 * -0.0019999999f;
                      _17959 = _17956 * _17958;
                      _17960 = _17957 * _17958;
                      _17967 = _17956 * _17920;
                      _17968 = _17957 * _17920;
                      _17971 = (_17967 * -0.9863413f) - (_17968 * 0.3600427f);
                      _17974 = (_17967 * 0.3600427f) - (_17968 * 0.9863413f);
                      _17988 = 1.0f - sqrt(saturate((1.0f - _17928) * 1.4285715f));
                      _17990 = saturate(_17928 * 10.0f);  // [sem: expr_sat]
                      _17994 = max((_17988 * 0.5f), ((_17988 * _17988) * _17988));
                      _17995 = (_17921 * 10.0f) + 1.0f;
                      _17997 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_16299 / _17840) + _11354) / _11363), (1.0f - (((_16301 / _17841) + _11355) / _11364))), 0.0f))).x) + -1.55f) + (saturate((_17935 * 0.5f) + 0.175f) * 3.0f);
                      _18007 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17951 * 0.7f) + 0.37f) + _17971), (_17954 + 0.29f), (((_17953 * 0.7f) + 0.71f) + _17974)), 0.0f)).x) + -0.5f) + (_17997 / _17995)) * ((_17921 * 12.857142f) + 1.2857143f)) - _17994) * _17990;
                      _18014 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_17959 + _17951), _17954, (_17960 + _17953)), 0.0f)).x) + -0.5f) * _17995) + _17997) - _17994) * _17990;
                      if (!and((_18007 <= 0.0f), (_18014 <= 0.0f))) {
                        _18019 = _17917 * _17859;
                        _18021 = _17917 * _17861;
                        _18022 = _17917 / _17920;
                        _18027 = (_17917 * _17950) - (_18022 * _17949);
                        _18036 = saturate(max((_17886 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _18038 = 1.884f - (_18036 * 1.413f);
                        _18039 = _18038 * _17917;
                        _18040 = _18039 * _17859;
                        _18042 = _18039 * _17861;
                        _18046 = -1.2355001f - (_18036 * 0.7065f);
                        _18047 = _17967 * _18046;
                        _18048 = _17968 * _18046;
                        _18056 = (_18039 * _17950) - ((_17949 * 4.355f) * _18022);
                        _18064 = (saturate(_17928 * 4.0f) * 0.8f) + 0.2f;
                        _18065 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18047 + (_18038 * _17959)) * _18022) + _18040), _18056, (((_18048 + (_18038 * _17960)) * _18022) + _18042)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18022 * _17959) + _18019), _18027, ((_18022 * _17960) + _18021)), 0.0f)).x))) * _18064;
                        _18066 = _17971 * 1.4285715f;
                        _18067 = _17974 * 1.4285715f;
                        [branch]
                        if (_18007 > 0.0f) {
                          _18090 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18022 * _18066) + _18019), _18027, ((_18022 * _18067) + _18021)), 0.0f)).x)) * _18064) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18047 + (_18038 * _18066)) * _18022) + _18040), _18056, (((_18048 + (_18038 * _18067)) * _18022) + _18042)), 0.0f)).x));
                        } else {
                          _18090 = 0.0f;
                        }
                        _18093 = ((_18036 * 0.4f) + 0.1f) * _17918;
                        _18094 = _18090 * _18093;
                        _18099 = _18065 * _18093;
                        _18104 = _18090 * _17918;
                        _18109 = _18065 * _17918;
                        _18125 = ((1.0f - ((1.0f - saturate((_18014 - _18099) / (1.0f - _18099))) * (1.0f - saturate((_18007 - _18094) / (1.0f - _18094))))) * _17914);
                        _18126 = ((1.0f - ((1.0f - saturate((_18014 - _18109) / (1.0f - _18109))) * (1.0f - saturate((_18007 - _18104) / (1.0f - _18104))))) * _17914);
                      } else {
                        _18125 = 0.0f;
                        _18126 = 0.0f;
                      }
                    } else {
                      _18125 = 0.0f;
                      _18126 = 0.0f;
                    }
                    _18128 = _cloudDensityVolumeInfo.x;
                    _18130 = select(((uint)_18128 < (uint)17), _18128, 0);
                    if (!or(_17898, (_18130 == 0))) {
                      _18134 = _cloudDensityVolumeInfo.y;
                      _18136 = ((_18134 & 32) != 0);
                      _18138 = 0.0f;
                      _18139 = 0;
                      while(true) {
                        if ((uint)_18139 < (uint)_18130) {
                          if (!((((int)((uint)(1) << _18139)) & _17866) == 0)) {
                            _18148 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[0].x;
                            _18149 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[1].x;
                            _18150 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[2].x;
                            _18152 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[0].y;
                            _18153 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[1].y;
                            _18154 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[2].y;
                            _18156 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[0].z;
                            _18157 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[1].z;
                            _18158 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[2].z;
                            _18160 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[0].w;
                            _18161 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[1].w;
                            _18162 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18139]._relativeWorldToLocal)[2].w;
                            _18166 = mad(_18156, _17861, mad(_18152, _17860, (_18148 * _17859))) + _18160;
                            _18170 = mad(_18157, _17861, mad(_18153, _17860, (_18149 * _17859))) + _18161;
                            _18174 = mad(_18158, _17861, mad(_18154, _17860, (_18150 * _17859))) + _18162;
                            _18176 = abs(_18170);
                            _18182 = max((abs(_18166) + -0.5f), max((_18176 + -0.5f), (abs(_18174) + -0.5f)));
                            if (!(_18182 >= 0.0f)) {
                              _18186 = __3__37__0__0__g_cloudDensityVolumes[_18139]._shapeParameter.y;
                              _18189 = max((saturate(_18186) * 0.5f), 0.0001f);
                              _18192 = saturate((_18189 + _18182) / _18189);  // [sem: expr_sat]
                              _18197 = 1.0f - ((_18192 * _18192) * (3.0f - (_18192 * 2.0f)));
                              if (!(_18197 <= 0.0f)) {
                                bool __defer_18199_18225 = false;
                                if (!(_18136) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_18166 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_18170 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_18174 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_18139)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_18199_18225 = true;
                                } else {
                                  _18568 = _18138;
                                }
                                if (__defer_18199_18225) {
                                  _18226 = __3__37__0__0__g_cloudDensityVolumes[_18139]._shapeParameter.x;
                                  _18227 = __3__37__0__0__g_cloudDensityVolumes[_18139]._shapeParameter.z;
                                  _18228 = __3__37__0__0__g_cloudDensityVolumes[_18139]._shapeParameter.w;
                                  _18230 = __3__37__0__0__g_cloudDensityVolumes[_18139]._macroNoiseParameter.x;
                                  _18231 = __3__37__0__0__g_cloudDensityVolumes[_18139]._macroNoiseParameter.y;
                                  _18232 = __3__37__0__0__g_cloudDensityVolumes[_18139]._macroNoiseParameter.z;
                                  _18233 = __3__37__0__0__g_cloudDensityVolumes[_18139]._macroNoiseParameter.w;
                                  _18235 = __3__37__0__0__g_cloudDensityVolumes[_18139]._detailNoiseParameter.x;
                                  _18236 = __3__37__0__0__g_cloudDensityVolumes[_18139]._detailNoiseParameter.y;
                                  _18237 = __3__37__0__0__g_cloudDensityVolumes[_18139]._detailNoiseParameter.z;
                                  _18238 = __3__37__0__0__g_cloudDensityVolumes[_18139]._detailNoiseParameter.w;
                                  _18240 = __3__37__0__0__g_cloudDensityVolumes[_18139]._modeParameter.x;
                                  _18241 = __3__37__0__0__g_cloudDensityVolumes[_18139]._modeParameter.y;
                                  _18243 = __3__37__0__0__g_cloudDensityVolumes[_18139]._vortexParameter.x;
                                  _18244 = __3__37__0__0__g_cloudDensityVolumes[_18139]._vortexParameter.y;
                                  _18245 = __3__37__0__0__g_cloudDensityVolumes[_18139]._vortexParameter.z;
                                  _18246 = __3__37__0__0__g_cloudDensityVolumes[_18139]._vortexParameter.w;
                                  _18248 = __3__37__0__0__g_cloudDensityVolumes[_18139]._spiralParameter.x;
                                  _18249 = __3__37__0__0__g_cloudDensityVolumes[_18139]._spiralParameter.y;
                                  _18250 = __3__37__0__0__g_cloudDensityVolumes[_18139]._spiralParameter.z;
                                  _18251 = __3__37__0__0__g_cloudDensityVolumes[_18139]._spiralParameter.w;
                                  _18253 = __3__37__0__0__g_cloudDensityVolumes[_18139]._animationParameter.x;
                                  _18254 = __3__37__0__0__g_cloudDensityVolumes[_18139]._animationParameter.y;
                                  _18255 = __3__37__0__0__g_cloudDensityVolumes[_18139]._animationParameter.z;
                                  _18256 = __3__37__0__0__g_cloudDensityVolumes[_18139]._animationParameter.w;
                                  _18258 = __3__37__0__0__g_cloudDensityVolumes[_18139]._flowParameter.x;
                                  _18259 = __3__37__0__0__g_cloudDensityVolumes[_18139]._flowParameter.y;
                                  _18260 = __3__37__0__0__g_cloudDensityVolumes[_18139]._flowParameter.z;
                                  _18262 = __3__37__0__0__g_cloudDensityVolumes[_18139]._tornadoParameter.x;
                                  _18263 = __3__37__0__0__g_cloudDensityVolumes[_18139]._tornadoParameter.y;
                                  _18264 = __3__37__0__0__g_cloudDensityVolumes[_18139]._tornadoParameter.z;
                                  _18265 = __3__37__0__0__g_cloudDensityVolumes[_18139]._tornadoParameter.w;
                                  bool __defer_18225_18302 = false;
                                  if (_18136) {
                                    __defer_18225_18302 = true;
                                  } else {
                                    _18271 = (max(_18231, 0.0f) * 0.5f) + (max(_18228, 0.0001f) - _18227);
                                    if (_18240 == 1) {
                                      _18293 = (((_18271 + 1.001f) + max(_18253, 0.0f)) + (max(_18246, 0.0f) * 0.5f));
                                      _18294 = (1.0f / max(max(_18249, _18250), 0.0001f));
                                    } else {
                                      if (_18240 == 2) {
                                        _18293 = ((_18271 + 0.001f) + max(max(_18262, _18263), 0.0001f));
                                        _18294 = 0.0f;
                                      } else {
                                        _18293 = (_18271 + 1.001f);
                                        _18294 = 1.0f;
                                      }
                                    }
                                    _18295 = _18293 * 0.5f;
                                    _18296 = _18294 * _18170;
                                    if (_18295 > 0.0f) {
                                      if (dot(float3(_18166, _18296, _18174), float3(_18166, _18296, _18174)) < (_18295 * _18295)) {
                                        __defer_18225_18302 = true;
                                      } else {
                                        _18568 = _18138;
                                      }
                                    } else {
                                      _18568 = _18138;
                                    }
                                  }
                                  if (__defer_18225_18302) {
                                    _18304 = _time.x;
                                    _18309 = sqrt((_18174 * _18174) + (_18166 * _18166)) * 2.0f;
                                    _18313 = saturate(1.0f - (_18309 / max(_18244, 0.0001f)));  // [sem: expr_sat]
                                    _18314 = _18304 * _18256;
                                    _18315 = (_18240 == 1);
                                    _18316 = (_18240 == 2);
                                    bool __defer_18302_18426 = false;
                                    bool __defer_18302_18415 = false;
                                    if (_18315) {
                                      _18393 = exp2(log2(_18313) * max(_18251, 0.0001f));
                                      _18395 = max(_18250, 0.0001f);
                                      _18399 = _18170 / (((max(_18249, 0.0001f) - _18395) * _18393) + _18395);
                                      _18406 = (((_18313 * _18313) * _18243) * ((_18309 * _18245) + _18170)) - (_18313 * _18314);
                                      _18407 = sin(_18406);
                                      _18408 = cos(_18406);
                                      _18411 = (_18408 * _18166) - (_18407 * _18174);
                                      _18414 = (_18408 * _18174) + (_18407 * _18166);
                                      if (_18316) {
                                        _18416 = 0.0f;
                                        _18417 = 1.0f;
                                        _18418 = _18393;
                                        _18419 = _18313;
                                        _18420 = _18411;
                                        _18421 = _18399;
                                        _18422 = _18414;
                                        __defer_18302_18415 = true;
                                      } else {
                                        _18427 = _18393;
                                        _18428 = _18411;
                                        _18429 = _18399;
                                        _18430 = _18414;
                                        __defer_18302_18426 = true;
                                      }
                                    } else {
                                      if (_18316) {
                                        _18320 = saturate(_18170 + 0.5f);  // [sem: expr_sat]
                                        _18326 = max(_18262, 0.0001f);
                                        _18329 = ((max(_18263, 0.0001f) - _18326) * exp2(log2(_18320) * max(_18264, 0.0001f))) + _18326;
                                        _18331 = atan(_18174 / _18166);
                                        _18334 = (_18166 < 0.0f);
                                        _18335 = (_18166 == 0.0f);
                                        _18336 = (_18174 >= 0.0f);
                                        _18337 = (_18174 < 0.0f);
                                        _18347 = max(((float)((uint)((uint)(_18241)))), 1.0f);
                                        _18348 = _18320 * _18245;
                                        _18359 = _18329 * _18238;
                                        _18361 = max((_18329 - _18359), 0.0f);
                                        _18362 = _18309 - _18361;
                                        _18363 = _18361 * (acos(min(max(cos(((((_18348 * -6.2831855f) - _18314) + select(and(_18335, _18336), 1.5707964f, select(and(_18335, _18337), -1.5707964f, select(and(_18334, _18337), (_18331 + -3.1415927f), select(and(_18334, _18336), (_18331 + 3.1415927f), _18331))))) * _18347) + _18248), -1.0f), 1.0f)) / _18347);
                                        _18368 = _18309 - _18329;
                                        _18377 = saturate(1.0f - (_18309 / _18329));  // [sem: expr_sat]
                                        _18380 = ((_18377 + _18348) * _18243) - _18314;
                                        _18381 = sin(_18380);
                                        _18382 = cos(_18380);
                                        _18416 = ((saturate(_18246) * (((-0.0f - _18368) - _18359) + sqrt((_18362 * _18362) + (_18363 * _18363)))) + _18368);
                                        _18417 = _18329;
                                        _18418 = 0.0f;
                                        _18419 = _18377;
                                        _18420 = ((_18382 * _18166) - (_18381 * _18174));
                                        _18421 = _18170;
                                        _18422 = ((_18382 * _18174) + (_18381 * _18166));
                                        __defer_18302_18415 = true;
                                      } else {
                                        _18427 = 0.0f;
                                        _18428 = _18166;
                                        _18429 = _18170;
                                        _18430 = _18174;
                                        __defer_18302_18426 = true;
                                      }
                                    }
                                    if (__defer_18302_18415) {
                                      _18442 = _18417;
                                      _18443 = _18418;
                                      _18444 = _18419;
                                      _18445 = _18420;
                                      _18446 = _18421;
                                      _18447 = _18422;
                                      _18448 = max(_18416, ((_18176 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_18302_18426) {
                                      _18431 = _18428 * 2.0f;
                                      _18432 = _18429 * 2.0f;
                                      _18433 = _18430 * 2.0f;
                                      _18442 = 1.0f;
                                      _18443 = _18427;
                                      _18444 = _18313;
                                      _18445 = _18428;
                                      _18446 = _18429;
                                      _18447 = _18430;
                                      _18448 = (sqrt(((_18432 * _18432) + (_18431 * _18431)) + (_18433 * _18433)) + -1.0f);
                                    }
                                    if (_18231 > 0.0f) {
                                      _18451 = _18304 * _18254;
                                      _18455 = max(_18230, 0.0001f);
                                      _18473 = (_18448 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18451 * _18258) + _18232) + (_18455 * _18445)), (((_18451 * _18259) + _18233) + (_18455 * _18446)), (((_18451 * _18260) + _18237) + (_18455 * _18447))), 0.0f)).x) + -0.5f) * _18231));
                                    } else {
                                      _18473 = _18448;
                                    }
                                    if (and(_18315, (_18246 > 0.0f))) {
                                      _18478 = atan(_18174 / _18166);
                                      _18481 = (_18166 < 0.0f);
                                      _18482 = (_18166 == 0.0f);
                                      _18483 = (_18174 >= 0.0f);
                                      _18484 = (_18174 < 0.0f);
                                      _18506 = (_18473 - (((_18246 * 0.5f) * _18444) * cos(((((_18309 * _18245) - _18314) + select(and(_18482, _18483), 1.5707964f, select(and(_18482, _18484), -1.5707964f, select(and(_18481, _18484), (_18478 + -3.1415927f), select(and(_18481, _18483), (_18478 + 3.1415927f), _18478))))) * max(((float)((uint)((uint)(_18241)))), 1.0f)) + _18248)));
                                    } else {
                                      _18506 = _18473;
                                    }
                                    if (and(_18316, (_18265 > 0.0f))) {
                                      _18514 = max(_18506, ((_18442 * _18265) - _18309));
                                    } else {
                                      _18514 = _18506;
                                    }
                                    _18516 = max(_18228, 0.0001f);
                                    _18522 = saturate((((_18227 - (_18443 * _18253)) + _18514) + _18516) / (_18516 * 2.0f));
                                    _18527 = 1.0f - ((_18522 * _18522) * (3.0f - (_18522 * 2.0f)));
                                    if (!or((_18527 >= 1.0f), or(or(((_17512 & 2) != 0), (_18236 <= 0.0f)), (_18527 <= 0.0f)))) {
                                      _18535 = _18304 * _18255;
                                      _18539 = max(_18235, 0.0001f);
                                      _18563 = saturate(_18527 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18535 * _18258) + _18232) + (_18539 * _18445)), (((_18535 * _18259) + _18233) + (_18539 * _18446)), (((_18535 * _18260) + _18237) + (_18539 * _18447))), 0.0f)).x) * _18236) * saturate(1.0f - abs((_18527 * 2.0f) + -1.0f))));
                                    } else {
                                      _18563 = _18527;  // [sem: expr_sat]
                                    }
                                    _18568 = (((_18197 * _18226) * _18563) + _18138);
                                  }
                                }
                              } else {
                                _18568 = _18138;
                              }
                            } else {
                              _18568 = _18138;
                            }
                          } else {
                            _18568 = _18138;
                          }
                          _18569 = (int)(_18139) + (int)(1);
                          if ((uint)_18569 < (uint)16) {
                            _18138 = _18568;
                            _18139 = _18569;
                            continue;
                          } else {
                            _18572 = _18568;
                          }
                        } else {
                          _18572 = _18138;
                        }
                        break;
                        break;
                      }
                      _18575 = saturate(_18572);  // [sem: _18572_sat]
                    } else {
                      _18575 = 0.0f;  // [sem: _18572_sat]
                    }
                    _18577 = saturate(_18575 + _18125);  // [sem: expr_sat]
                    _18581 = _distanceScale;
                    _18582 = _cloudScatteringCoefficient;
                    _18595 = ((((exp2((((_17853 * -0.0072134747f) * _17854) * _18581) * (_18582 / _18581)) * (saturate(_18575 + _18126) - _18577)) + _18577) * _17854) + _17853);
                    __defer_17852_18594 = true;
                  }
                  if (__defer_17852_18594) {
                    _18596 = _17858 + _17854;
                    _18597 = _17859 + _17855;
                    _18598 = _17860 + _17856;
                    _18599 = _17861 + _17857;
                    _18600 = _17854 * 1.3f;
                    _18601 = _17855 * 1.3f;
                    _18602 = _17856 * 1.3f;
                    _18603 = _17857 * 1.3f;
                    _18604 = (int)(_17862) + (int)(1);
                    if ((uint)_18604 < (uint)6) {
                      _17853 = _18595;
                      _17854 = _18600;
                      _17855 = _18601;
                      _17856 = _18602;
                      _17857 = _18603;
                      _17858 = _18596;
                      _17859 = _18597;
                      _17860 = _18598;
                      _17861 = _18599;
                      _17862 = _18604;
                      continue;
                    } else {
                      _18607 = _18595;
                    }
                  }
                  break;
                  break;
                }
                _18609 = _distanceScale;
                _18613 = _cloudDensityVolumeInfo.y;
                _18617 = _climateTextureOnePixelMeter.x;
                _18618 = _climateTextureOnePixelMeter.y;
                _18626 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_16299 / _18617) + _11354) / _11363), (1.0f - (((_16301 / _18618) + _11355) / _11364))), 0.0f);
                _18630 = select(((_18613 & 4) != 0), 1, (((uint)((uint)(_18613)) >> 1) & 1));
                _18631 = _16299 + 50.0f;
                _18632 = _16300 + 200.0f;
                _18633 = _18631 - _17879;
                _18634 = _16301 - _17880;
                _18638 = sqrt((_18633 * _18633) + (_18634 * _18634));
                _18643 = _17888 - (max(((_18638 * _18638) + -400000.0f), 0.0f) * 1e-06f);
                _18645 = _cloudAlpha;
                _18647 = _cloudDetailScale;
                _18648 = _18647 * 0.004f;
                _18649 = _cloudDetailRatio;
                _18650 = _cloudBaseScale;
                _18651 = _18650 * 0.0004f;
                _18652 = _cloudBaseContrast;
                _18653 = _18652 * 10.0f;
                _18654 = _17875 + _18632;
                _18656 = _18654 * _18654;
                _18662 = ((_17876 - _18643) + sqrt(((_18631 * _18631) + _16555) + _18656)) / _17896;
                if (!or((_18662 < 0.0f), (_18662 > 1.0f))) {
                  _18668 = _cloudBaseDensity;
                  _18674 = _cloudSeed;
                  _18676 = _time.x;
                  _18677 = _cloudFlow;
                  _18678 = _cloudScrollMultiplier;
                  _18682 = (((_18678 * 0.001f) * _18677) * _18676) + _18674;
                  _18683 = _18632 - _18643;
                  _18684 = _18651 * _18631;
                  _18686 = _18651 * _16301;
                  _18687 = (_18651 * _18683) - _18682;
                  _18688 = _cloudScroll.x;
                  _18689 = _cloudScroll.y;
                  _18690 = _18650 * -0.0019999999f;
                  _18691 = _18690 * _18688;
                  _18692 = _18690 * _18689;
                  _18699 = _18651 * _18688;
                  _18700 = _18651 * _18689;
                  _18703 = (_18699 * -0.9863413f) - (_18700 * 0.3600427f);
                  _18706 = (_18699 * 0.3600427f) - (_18700 * 0.9863413f);
                  _18720 = 1.0f - sqrt(saturate((1.0f - _18662) * 1.4285715f));
                  _18722 = saturate(_18662 * 10.0f);  // [sem: expr_sat]
                  _18726 = max((_18720 * 0.5f), ((_18720 * _18720) * _18720));
                  _18727 = _18653 + 1.0f;
                  _18729 = (_18626.x + -1.55f) + (saturate((_18668 * 0.5f) + 0.175f) * 3.0f);
                  _18739 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18684 * 0.7f) + 0.37f) + _18703), (_18687 + 0.29f), (((_18686 * 0.7f) + 0.71f) + _18706)), 0.0f)).x) + -0.5f) + (_18729 / _18727)) * ((_18652 * 12.857142f) + 1.2857143f)) - _18726) * _18722;
                  _18746 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_18691 + _18684), _18687, (_18692 + _18686)), 0.0f)).x) + -0.5f) * _18727) + _18729) - _18726) * _18722;
                  if (!and((_18739 <= 0.0f), (_18746 <= 0.0f))) {
                    _18751 = _18648 * _18631;
                    _18753 = _18648 * _16301;
                    _18754 = _18648 / _18651;
                    _18759 = (_18648 * _18683) - (_18754 * _18682);
                    _18768 = saturate(max((_18638 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _18770 = 1.884f - (_18768 * 1.413f);
                    _18771 = _18770 * _18648;
                    _18772 = _18771 * _18631;
                    _18774 = _18771 * _16301;
                    _18778 = -1.2355001f - (_18768 * 0.7065f);
                    _18779 = _18699 * _18778;
                    _18780 = _18700 * _18778;
                    _18788 = (_18771 * _18683) - ((_18682 * 4.355f) * _18754);
                    _18795 = (saturate(_18662 * 4.0f) * 0.8f) + 0.2f;
                    _18796 = _18703 * 1.4285715f;
                    _18797 = _18706 * 1.4285715f;
                    [branch]
                    if (_18739 > 0.0f) {
                      _18820 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18754 * _18796) + _18751), _18759, ((_18754 * _18797) + _18753)), 0.0f)).x)) * _18795) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18779 + (_18770 * _18796)) * _18754) + _18772), _18788, (((_18780 + (_18770 * _18797)) * _18754) + _18774)), 0.0f)).x));
                    } else {
                      _18820 = 0.0f;
                    }
                    _18823 = ((_18768 * 0.4f) + 0.1f) * _18649;
                    _18824 = _18820 * _18823;
                    _18831 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18779 + (_18770 * _18691)) * _18754) + _18772), _18788, (((_18780 + (_18770 * _18692)) * _18754) + _18774)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18754 * _18691) + _18751), _18759, ((_18754 * _18692) + _18753)), 0.0f)).x))) * _18823) * _18795;
                    _18842 = ((1.0f - ((1.0f - saturate((_18746 - _18831) / (1.0f - _18831))) * (1.0f - saturate((_18739 - _18824) / (1.0f - _18824))))) * _18645);
                  } else {
                    _18842 = 0.0f;
                  }
                } else {
                  _18842 = 0.0f;
                }
                _18843 = _cloudFadeRange;
                _18844 = (_18843 > 1e-05f);
                if (_18844) {
                  _18846 = _cloudNear;
                  _18854 = saturate(((_18638 * (1.0f - _18846)) / max(1e-05f, _18843)) + _18846);  // [sem: expr_sat]
                } else {
                  _18854 = 1.0f;  // [sem: expr_sat]
                }
                _18856 = _cloudDensityVolumeInfo.x;
                _18858 = ((uint)((int)((uint)((uint)(_18856)) + (uint)(-1))) > (uint)15);
                if (!_18858) {
                  _18861 = ((_18613 & 32) != 0);
                  _18863 = 0.0f;
                  _18864 = 0;
                  while(true) {
                    if ((uint)_18864 < (uint)_18856) {
                      if (!((uint)(_18864 & 16) > (uint)15)) {
                        _18872 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[0].x;
                        _18873 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[1].x;
                        _18874 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[2].x;
                        _18876 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[0].y;
                        _18877 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[1].y;
                        _18878 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[2].y;
                        _18880 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[0].z;
                        _18881 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[1].z;
                        _18882 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[2].z;
                        _18884 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[0].w;
                        _18885 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[1].w;
                        _18886 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18864]._relativeWorldToLocal)[2].w;
                        _18890 = mad(_18880, _16301, mad(_18876, _18632, (_18872 * _18631))) + _18884;
                        _18894 = mad(_18881, _16301, mad(_18877, _18632, (_18873 * _18631))) + _18885;
                        _18898 = mad(_18882, _16301, mad(_18878, _18632, (_18874 * _18631))) + _18886;
                        _18900 = abs(_18894);
                        _18906 = max((abs(_18890) + -0.5f), max((_18900 + -0.5f), (abs(_18898) + -0.5f)));
                        if (!(_18906 >= 0.0f)) {
                          _18910 = __3__37__0__0__g_cloudDensityVolumes[_18864]._shapeParameter.y;
                          _18913 = max((saturate(_18910) * 0.5f), 0.0001f);
                          _18916 = saturate((_18913 + _18906) / _18913);  // [sem: expr_sat]
                          _18921 = 1.0f - ((_18916 * _18916) * (3.0f - (_18916 * 2.0f)));
                          if (!(_18921 <= 0.0f)) {
                            bool __defer_18923_18949 = false;
                            if (!(_18861) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_18890 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_18894 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_18898 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_18864)) << 3))), 0))).x) > 0.5f)) {
                              __defer_18923_18949 = true;
                            } else {
                              _19293 = _18863;
                            }
                            if (__defer_18923_18949) {
                              _18950 = __3__37__0__0__g_cloudDensityVolumes[_18864]._shapeParameter.x;
                              _18951 = __3__37__0__0__g_cloudDensityVolumes[_18864]._shapeParameter.z;
                              _18952 = __3__37__0__0__g_cloudDensityVolumes[_18864]._shapeParameter.w;
                              _18954 = __3__37__0__0__g_cloudDensityVolumes[_18864]._macroNoiseParameter.x;
                              _18955 = __3__37__0__0__g_cloudDensityVolumes[_18864]._macroNoiseParameter.y;
                              _18956 = __3__37__0__0__g_cloudDensityVolumes[_18864]._macroNoiseParameter.z;
                              _18957 = __3__37__0__0__g_cloudDensityVolumes[_18864]._macroNoiseParameter.w;
                              _18959 = __3__37__0__0__g_cloudDensityVolumes[_18864]._detailNoiseParameter.x;
                              _18960 = __3__37__0__0__g_cloudDensityVolumes[_18864]._detailNoiseParameter.y;
                              _18961 = __3__37__0__0__g_cloudDensityVolumes[_18864]._detailNoiseParameter.z;
                              _18962 = __3__37__0__0__g_cloudDensityVolumes[_18864]._detailNoiseParameter.w;
                              _18964 = __3__37__0__0__g_cloudDensityVolumes[_18864]._modeParameter.x;
                              _18965 = __3__37__0__0__g_cloudDensityVolumes[_18864]._modeParameter.y;
                              _18967 = __3__37__0__0__g_cloudDensityVolumes[_18864]._vortexParameter.x;
                              _18968 = __3__37__0__0__g_cloudDensityVolumes[_18864]._vortexParameter.y;
                              _18969 = __3__37__0__0__g_cloudDensityVolumes[_18864]._vortexParameter.z;
                              _18970 = __3__37__0__0__g_cloudDensityVolumes[_18864]._vortexParameter.w;
                              _18972 = __3__37__0__0__g_cloudDensityVolumes[_18864]._spiralParameter.x;
                              _18973 = __3__37__0__0__g_cloudDensityVolumes[_18864]._spiralParameter.y;
                              _18974 = __3__37__0__0__g_cloudDensityVolumes[_18864]._spiralParameter.z;
                              _18975 = __3__37__0__0__g_cloudDensityVolumes[_18864]._spiralParameter.w;
                              _18977 = __3__37__0__0__g_cloudDensityVolumes[_18864]._animationParameter.x;
                              _18978 = __3__37__0__0__g_cloudDensityVolumes[_18864]._animationParameter.y;
                              _18979 = __3__37__0__0__g_cloudDensityVolumes[_18864]._animationParameter.z;
                              _18980 = __3__37__0__0__g_cloudDensityVolumes[_18864]._animationParameter.w;
                              _18982 = __3__37__0__0__g_cloudDensityVolumes[_18864]._flowParameter.x;
                              _18983 = __3__37__0__0__g_cloudDensityVolumes[_18864]._flowParameter.y;
                              _18984 = __3__37__0__0__g_cloudDensityVolumes[_18864]._flowParameter.z;
                              _18986 = __3__37__0__0__g_cloudDensityVolumes[_18864]._tornadoParameter.x;
                              _18987 = __3__37__0__0__g_cloudDensityVolumes[_18864]._tornadoParameter.y;
                              _18988 = __3__37__0__0__g_cloudDensityVolumes[_18864]._tornadoParameter.z;
                              _18989 = __3__37__0__0__g_cloudDensityVolumes[_18864]._tornadoParameter.w;
                              bool __defer_18949_19026 = false;
                              if (_18861) {
                                __defer_18949_19026 = true;
                              } else {
                                _18995 = (max(_18955, 0.0f) * 0.5f) + (max(_18952, 0.0001f) - _18951);
                                if (_18964 == 1) {
                                  _19017 = (((_18995 + 1.001f) + max(_18977, 0.0f)) + (max(_18970, 0.0f) * 0.5f));
                                  _19018 = (1.0f / max(max(_18973, _18974), 0.0001f));
                                } else {
                                  if (_18964 == 2) {
                                    _19017 = ((_18995 + 0.001f) + max(max(_18986, _18987), 0.0001f));
                                    _19018 = 0.0f;
                                  } else {
                                    _19017 = (_18995 + 1.001f);
                                    _19018 = 1.0f;
                                  }
                                }
                                _19019 = _19017 * 0.5f;
                                _19020 = _19018 * _18894;
                                if (_19019 > 0.0f) {
                                  if (dot(float3(_18890, _19020, _18898), float3(_18890, _19020, _18898)) < (_19019 * _19019)) {
                                    __defer_18949_19026 = true;
                                  } else {
                                    _19293 = _18863;
                                  }
                                } else {
                                  _19293 = _18863;
                                }
                              }
                              if (__defer_18949_19026) {
                                _19028 = _time.x;
                                _19033 = sqrt((_18898 * _18898) + (_18890 * _18890)) * 2.0f;
                                _19037 = saturate(1.0f - (_19033 / max(_18968, 0.0001f)));  // [sem: expr_sat]
                                _19038 = _19028 * _18980;
                                _19039 = (_18964 == 1);
                                _19040 = (_18964 == 2);
                                bool __defer_19026_19150 = false;
                                bool __defer_19026_19139 = false;
                                if (_19039) {
                                  _19117 = exp2(log2(_19037) * max(_18975, 0.0001f));
                                  _19119 = max(_18974, 0.0001f);
                                  _19123 = _18894 / (((max(_18973, 0.0001f) - _19119) * _19117) + _19119);
                                  _19130 = (((_19037 * _19037) * _18967) * ((_19033 * _18969) + _18894)) - (_19037 * _19038);
                                  _19131 = sin(_19130);
                                  _19132 = cos(_19130);
                                  _19135 = (_19132 * _18890) - (_19131 * _18898);
                                  _19138 = (_19132 * _18898) + (_19131 * _18890);
                                  if (_19040) {
                                    _19140 = 0.0f;
                                    _19141 = 1.0f;
                                    _19142 = _19117;
                                    _19143 = _19037;
                                    _19144 = _19135;
                                    _19145 = _19123;
                                    _19146 = _19138;
                                    __defer_19026_19139 = true;
                                  } else {
                                    _19151 = _19117;
                                    _19152 = _19135;
                                    _19153 = _19123;
                                    _19154 = _19138;
                                    __defer_19026_19150 = true;
                                  }
                                } else {
                                  if (_19040) {
                                    _19044 = saturate(_18894 + 0.5f);  // [sem: expr_sat]
                                    _19050 = max(_18986, 0.0001f);
                                    _19053 = ((max(_18987, 0.0001f) - _19050) * exp2(log2(_19044) * max(_18988, 0.0001f))) + _19050;
                                    _19055 = atan(_18898 / _18890);
                                    _19058 = (_18890 < 0.0f);
                                    _19059 = (_18890 == 0.0f);
                                    _19060 = (_18898 >= 0.0f);
                                    _19061 = (_18898 < 0.0f);
                                    _19071 = max(((float)((uint)((uint)(_18965)))), 1.0f);
                                    _19072 = _19044 * _18969;
                                    _19083 = _19053 * _18962;
                                    _19085 = max((_19053 - _19083), 0.0f);
                                    _19086 = _19033 - _19085;
                                    _19087 = _19085 * (acos(min(max(cos(((((_19072 * -6.2831855f) - _19038) + select(and(_19059, _19060), 1.5707964f, select(and(_19059, _19061), -1.5707964f, select(and(_19058, _19061), (_19055 + -3.1415927f), select(and(_19058, _19060), (_19055 + 3.1415927f), _19055))))) * _19071) + _18972), -1.0f), 1.0f)) / _19071);
                                    _19092 = _19033 - _19053;
                                    _19101 = saturate(1.0f - (_19033 / _19053));  // [sem: expr_sat]
                                    _19104 = ((_19101 + _19072) * _18967) - _19038;
                                    _19105 = sin(_19104);
                                    _19106 = cos(_19104);
                                    _19140 = ((saturate(_18970) * (((-0.0f - _19092) - _19083) + sqrt((_19086 * _19086) + (_19087 * _19087)))) + _19092);
                                    _19141 = _19053;
                                    _19142 = 0.0f;
                                    _19143 = _19101;
                                    _19144 = ((_19106 * _18890) - (_19105 * _18898));
                                    _19145 = _18894;
                                    _19146 = ((_19106 * _18898) + (_19105 * _18890));
                                    __defer_19026_19139 = true;
                                  } else {
                                    _19151 = 0.0f;
                                    _19152 = _18890;
                                    _19153 = _18894;
                                    _19154 = _18898;
                                    __defer_19026_19150 = true;
                                  }
                                }
                                if (__defer_19026_19139) {
                                  _19166 = _19141;
                                  _19167 = _19142;
                                  _19168 = _19143;
                                  _19169 = _19144;
                                  _19170 = _19145;
                                  _19171 = _19146;
                                  _19172 = max(_19140, ((_18900 * 2.0f) + -1.0f));
                                }
                                if (__defer_19026_19150) {
                                  _19155 = _19152 * 2.0f;
                                  _19156 = _19153 * 2.0f;
                                  _19157 = _19154 * 2.0f;
                                  _19166 = 1.0f;
                                  _19167 = _19151;
                                  _19168 = _19037;
                                  _19169 = _19152;
                                  _19170 = _19153;
                                  _19171 = _19154;
                                  _19172 = (sqrt(((_19156 * _19156) + (_19155 * _19155)) + (_19157 * _19157)) + -1.0f);
                                }
                                if (_18955 > 0.0f) {
                                  _19175 = _19028 * _18978;
                                  _19179 = max(_18954, 0.0001f);
                                  _19197 = (_19172 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19175 * _18982) + _18956) + (_19179 * _19169)), (((_19175 * _18983) + _18957) + (_19179 * _19170)), (((_19175 * _18984) + _18961) + (_19179 * _19171))), 0.0f)).x) + -0.5f) * _18955));
                                } else {
                                  _19197 = _19172;
                                }
                                if (and(_19039, (_18970 > 0.0f))) {
                                  _19202 = atan(_18898 / _18890);
                                  _19205 = (_18890 < 0.0f);
                                  _19206 = (_18890 == 0.0f);
                                  _19207 = (_18898 >= 0.0f);
                                  _19208 = (_18898 < 0.0f);
                                  _19230 = (_19197 - (((_18970 * 0.5f) * _19168) * cos(((((_19033 * _18969) - _19038) + select(and(_19206, _19207), 1.5707964f, select(and(_19206, _19208), -1.5707964f, select(and(_19205, _19208), (_19202 + -3.1415927f), select(and(_19205, _19207), (_19202 + 3.1415927f), _19202))))) * max(((float)((uint)((uint)(_18965)))), 1.0f)) + _18972)));
                                } else {
                                  _19230 = _19197;
                                }
                                if (and(_19040, (_18989 > 0.0f))) {
                                  _19238 = max(_19230, ((_19166 * _18989) - _19033));
                                } else {
                                  _19238 = _19230;
                                }
                                _19240 = max(_18952, 0.0001f);
                                _19246 = saturate((((_18951 - (_19167 * _18977)) + _19238) + _19240) / (_19240 * 2.0f));  // [sem: expr_sat]
                                _19251 = 1.0f - ((_19246 * _19246) * (3.0f - (_19246 * 2.0f)));
                                if (!or((_19251 >= 1.0f), or(or((_18630 == 1), (_18960 <= 0.0f)), (_19251 <= 0.0f)))) {
                                  _19260 = _19028 * _18979;
                                  _19264 = max(_18959, 0.0001f);
                                  _19288 = saturate(_19251 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19260 * _18982) + _18956) + (_19264 * _19169)), (((_19260 * _18983) + _18957) + (_19264 * _19170)), (((_19260 * _18984) + _18961) + (_19264 * _19171))), 0.0f)).x) * _18960) * saturate(1.0f - abs((_19251 * 2.0f) + -1.0f))));
                                } else {
                                  _19288 = _19251;  // [sem: expr_sat]
                                }
                                _19293 = (((_18921 * _18950) * _19288) + _18863);
                              }
                            }
                          } else {
                            _19293 = _18863;
                          }
                        } else {
                          _19293 = _18863;
                        }
                      } else {
                        _19293 = _18863;
                      }
                      _19294 = (int)(_18864) + (int)(1);
                      if ((uint)_19294 < (uint)16) {
                        _18863 = _19293;
                        _18864 = _19294;
                        continue;
                      } else {
                        _19297 = _19293;
                      }
                    } else {
                      _19297 = _18863;
                    }
                    break;
                    break;
                  }
                  _19300 = saturate(_19297);  // [sem: _19297_sat]
                } else {
                  _19300 = 0.0f;  // [sem: _19297_sat]
                }
                _19303 = _16301 + -50.0f;
                _19304 = _16299 - _17879;
                _19305 = _19303 - _17880;
                _19309 = sqrt((_19304 * _19304) + (_19305 * _19305));
                _19314 = _17888 - (max(((_19309 * _19309) + -400000.0f), 0.0f) * 1e-06f);
                _19321 = ((sqrt(((_19303 * _19303) + _16553) + _18656) - _17875) - _19314) / _17896;
                if (!or((_19321 < 0.0f), (_19321 > 1.0f))) {
                  _19327 = _cloudBaseDensity;
                  _19333 = _cloudSeed;
                  _19335 = _time.x;
                  _19336 = _cloudFlow;
                  _19337 = _cloudScrollMultiplier;
                  _19341 = (((_19337 * 0.001f) * _19336) * _19335) + _19333;
                  _19342 = _18632 - _19314;
                  _19343 = _18651 * _16299;
                  _19345 = _18651 * _19303;
                  _19346 = (_19342 * _18651) - _19341;
                  _19347 = _cloudScroll.x;
                  _19348 = _cloudScroll.y;
                  _19349 = _18650 * -0.0019999999f;
                  _19350 = _19349 * _19347;
                  _19351 = _19349 * _19348;
                  _19358 = _18651 * _19347;
                  _19359 = _18651 * _19348;
                  _19362 = (_19358 * -0.9863413f) - (_19359 * 0.3600427f);
                  _19365 = (_19358 * 0.3600427f) - (_19359 * 0.9863413f);
                  _19379 = 1.0f - sqrt(saturate((1.0f - _19321) * 1.4285715f));
                  _19381 = saturate(_19321 * 10.0f);  // [sem: expr_sat]
                  _19385 = max((_19379 * 0.5f), ((_19379 * _19379) * _19379));
                  _19386 = _18653 + 1.0f;
                  _19388 = (_18626.x + -1.55f) + (saturate((_19327 * 0.5f) + 0.175f) * 3.0f);
                  _19398 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19343 * 0.7f) + 0.37f) + _19362), (_19346 + 0.29f), (((_19345 * 0.7f) + 0.71f) + _19365)), 0.0f)).x) + -0.5f) + (_19388 / _19386)) * ((_18652 * 12.857142f) + 1.2857143f)) - _19385) * _19381;
                  _19405 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_19350 + _19343), _19346, (_19351 + _19345)), 0.0f)).x) + -0.5f) * _19386) + _19388) - _19385) * _19381;
                  if (!and((_19398 <= 0.0f), (_19405 <= 0.0f))) {
                    _19410 = _18648 * _16299;
                    _19412 = _18648 * _19303;
                    _19413 = _18648 / _18651;
                    _19418 = (_19342 * _18648) - (_19413 * _19341);
                    _19427 = saturate(max((_19309 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _19429 = 1.884f - (_19427 * 1.413f);
                    _19430 = _19429 * _18648;
                    _19431 = _19430 * _16299;
                    _19433 = _19430 * _19303;
                    _19437 = -1.2355001f - (_19427 * 0.7065f);
                    _19438 = _19358 * _19437;
                    _19439 = _19359 * _19437;
                    _19447 = (_19430 * _19342) - ((_19341 * 4.355f) * _19413);
                    _19454 = (saturate(_19321 * 4.0f) * 0.8f) + 0.2f;
                    _19455 = _19362 * 1.4285715f;
                    _19456 = _19365 * 1.4285715f;
                    [branch]
                    if (_19398 > 0.0f) {
                      _19479 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_19413 * _19455) + _19410), _19418, ((_19413 * _19456) + _19412)), 0.0f)).x)) * _19454) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19438 + (_19429 * _19455)) * _19413) + _19431), _19447, (((_19439 + (_19429 * _19456)) * _19413) + _19433)), 0.0f)).x));
                    } else {
                      _19479 = 0.0f;
                    }
                    _19482 = ((_19427 * 0.4f) + 0.1f) * _18649;
                    _19483 = _19479 * _19482;
                    _19490 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19438 + (_19429 * _19350)) * _19413) + _19431), _19447, (((_19439 + (_19429 * _19351)) * _19413) + _19433)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_19413 * _19350) + _19410), _19418, ((_19413 * _19351) + _19412)), 0.0f)).x))) * _19482) * _19454;
                    _19501 = ((1.0f - ((1.0f - saturate((_19405 - _19490) / (1.0f - _19490))) * (1.0f - saturate((_19398 - _19483) / (1.0f - _19483))))) * _18645);
                  } else {
                    _19501 = 0.0f;
                  }
                } else {
                  _19501 = 0.0f;
                }
                if (_18844) {
                  _19503 = _cloudNear;
                  _19511 = saturate(((_19309 * (1.0f - _19503)) / max(1e-05f, _18843)) + _19503);  // [sem: expr_sat]
                } else {
                  _19511 = 1.0f;  // [sem: expr_sat]
                }
                if (!_18858) {
                  _19515 = ((_18613 & 32) != 0);
                  _19517 = 0.0f;
                  _19518 = 0;
                  while(true) {
                    if ((uint)_19518 < (uint)_18856) {
                      if (!((uint)(_19518 & 16) > (uint)15)) {
                        _19526 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[0].x;
                        _19527 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[1].x;
                        _19528 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[2].x;
                        _19530 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[0].y;
                        _19531 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[1].y;
                        _19532 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[2].y;
                        _19534 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[0].z;
                        _19535 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[1].z;
                        _19536 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[2].z;
                        _19538 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[0].w;
                        _19539 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[1].w;
                        _19540 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19518]._relativeWorldToLocal)[2].w;
                        _19544 = mad(_19534, _19303, mad(_19530, _18632, (_19526 * _16299))) + _19538;
                        _19548 = mad(_19535, _19303, mad(_19531, _18632, (_19527 * _16299))) + _19539;
                        _19552 = mad(_19536, _19303, mad(_19532, _18632, (_19528 * _16299))) + _19540;
                        _19554 = abs(_19548);
                        _19560 = max((abs(_19544) + -0.5f), max((_19554 + -0.5f), (abs(_19552) + -0.5f)));
                        if (!(_19560 >= 0.0f)) {
                          _19564 = __3__37__0__0__g_cloudDensityVolumes[_19518]._shapeParameter.y;
                          _19567 = max((saturate(_19564) * 0.5f), 0.0001f);
                          _19570 = saturate((_19567 + _19560) / _19567);  // [sem: expr_sat]
                          _19575 = 1.0f - ((_19570 * _19570) * (3.0f - (_19570 * 2.0f)));
                          if (!(_19575 <= 0.0f)) {
                            bool __defer_19577_19603 = false;
                            if (!(_19515) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_19544 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_19548 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_19552 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_19518)) << 3))), 0))).x) > 0.5f)) {
                              __defer_19577_19603 = true;
                            } else {
                              _19947 = _19517;
                            }
                            if (__defer_19577_19603) {
                              _19604 = __3__37__0__0__g_cloudDensityVolumes[_19518]._shapeParameter.x;
                              _19605 = __3__37__0__0__g_cloudDensityVolumes[_19518]._shapeParameter.z;
                              _19606 = __3__37__0__0__g_cloudDensityVolumes[_19518]._shapeParameter.w;
                              _19608 = __3__37__0__0__g_cloudDensityVolumes[_19518]._macroNoiseParameter.x;
                              _19609 = __3__37__0__0__g_cloudDensityVolumes[_19518]._macroNoiseParameter.y;
                              _19610 = __3__37__0__0__g_cloudDensityVolumes[_19518]._macroNoiseParameter.z;
                              _19611 = __3__37__0__0__g_cloudDensityVolumes[_19518]._macroNoiseParameter.w;
                              _19613 = __3__37__0__0__g_cloudDensityVolumes[_19518]._detailNoiseParameter.x;
                              _19614 = __3__37__0__0__g_cloudDensityVolumes[_19518]._detailNoiseParameter.y;
                              _19615 = __3__37__0__0__g_cloudDensityVolumes[_19518]._detailNoiseParameter.z;
                              _19616 = __3__37__0__0__g_cloudDensityVolumes[_19518]._detailNoiseParameter.w;
                              _19618 = __3__37__0__0__g_cloudDensityVolumes[_19518]._modeParameter.x;
                              _19619 = __3__37__0__0__g_cloudDensityVolumes[_19518]._modeParameter.y;
                              _19621 = __3__37__0__0__g_cloudDensityVolumes[_19518]._vortexParameter.x;
                              _19622 = __3__37__0__0__g_cloudDensityVolumes[_19518]._vortexParameter.y;
                              _19623 = __3__37__0__0__g_cloudDensityVolumes[_19518]._vortexParameter.z;
                              _19624 = __3__37__0__0__g_cloudDensityVolumes[_19518]._vortexParameter.w;
                              _19626 = __3__37__0__0__g_cloudDensityVolumes[_19518]._spiralParameter.x;
                              _19627 = __3__37__0__0__g_cloudDensityVolumes[_19518]._spiralParameter.y;
                              _19628 = __3__37__0__0__g_cloudDensityVolumes[_19518]._spiralParameter.z;
                              _19629 = __3__37__0__0__g_cloudDensityVolumes[_19518]._spiralParameter.w;
                              _19631 = __3__37__0__0__g_cloudDensityVolumes[_19518]._animationParameter.x;
                              _19632 = __3__37__0__0__g_cloudDensityVolumes[_19518]._animationParameter.y;
                              _19633 = __3__37__0__0__g_cloudDensityVolumes[_19518]._animationParameter.z;
                              _19634 = __3__37__0__0__g_cloudDensityVolumes[_19518]._animationParameter.w;
                              _19636 = __3__37__0__0__g_cloudDensityVolumes[_19518]._flowParameter.x;
                              _19637 = __3__37__0__0__g_cloudDensityVolumes[_19518]._flowParameter.y;
                              _19638 = __3__37__0__0__g_cloudDensityVolumes[_19518]._flowParameter.z;
                              _19640 = __3__37__0__0__g_cloudDensityVolumes[_19518]._tornadoParameter.x;
                              _19641 = __3__37__0__0__g_cloudDensityVolumes[_19518]._tornadoParameter.y;
                              _19642 = __3__37__0__0__g_cloudDensityVolumes[_19518]._tornadoParameter.z;
                              _19643 = __3__37__0__0__g_cloudDensityVolumes[_19518]._tornadoParameter.w;
                              bool __defer_19603_19680 = false;
                              if (_19515) {
                                __defer_19603_19680 = true;
                              } else {
                                _19649 = (max(_19609, 0.0f) * 0.5f) + (max(_19606, 0.0001f) - _19605);
                                if (_19618 == 1) {
                                  _19671 = (((_19649 + 1.001f) + max(_19631, 0.0f)) + (max(_19624, 0.0f) * 0.5f));
                                  _19672 = (1.0f / max(max(_19627, _19628), 0.0001f));
                                } else {
                                  if (_19618 == 2) {
                                    _19671 = ((_19649 + 0.001f) + max(max(_19640, _19641), 0.0001f));
                                    _19672 = 0.0f;
                                  } else {
                                    _19671 = (_19649 + 1.001f);
                                    _19672 = 1.0f;
                                  }
                                }
                                _19673 = _19671 * 0.5f;
                                _19674 = _19672 * _19548;
                                if (_19673 > 0.0f) {
                                  if (dot(float3(_19544, _19674, _19552), float3(_19544, _19674, _19552)) < (_19673 * _19673)) {
                                    __defer_19603_19680 = true;
                                  } else {
                                    _19947 = _19517;
                                  }
                                } else {
                                  _19947 = _19517;
                                }
                              }
                              if (__defer_19603_19680) {
                                _19682 = _time.x;
                                _19687 = sqrt((_19552 * _19552) + (_19544 * _19544)) * 2.0f;
                                _19691 = saturate(1.0f - (_19687 / max(_19622, 0.0001f)));  // [sem: expr_sat]
                                _19692 = _19682 * _19634;
                                _19693 = (_19618 == 1);
                                _19694 = (_19618 == 2);
                                bool __defer_19680_19804 = false;
                                bool __defer_19680_19793 = false;
                                if (_19693) {
                                  _19771 = exp2(log2(_19691) * max(_19629, 0.0001f));
                                  _19773 = max(_19628, 0.0001f);
                                  _19777 = _19548 / (((max(_19627, 0.0001f) - _19773) * _19771) + _19773);
                                  _19784 = (((_19691 * _19691) * _19621) * ((_19687 * _19623) + _19548)) - (_19691 * _19692);
                                  _19785 = sin(_19784);
                                  _19786 = cos(_19784);
                                  _19789 = (_19786 * _19544) - (_19785 * _19552);
                                  _19792 = (_19786 * _19552) + (_19785 * _19544);
                                  if (_19694) {
                                    _19794 = 0.0f;
                                    _19795 = 1.0f;
                                    _19796 = _19771;
                                    _19797 = _19691;
                                    _19798 = _19789;
                                    _19799 = _19777;
                                    _19800 = _19792;
                                    __defer_19680_19793 = true;
                                  } else {
                                    _19805 = _19771;
                                    _19806 = _19789;
                                    _19807 = _19777;
                                    _19808 = _19792;
                                    __defer_19680_19804 = true;
                                  }
                                } else {
                                  if (_19694) {
                                    _19698 = saturate(_19548 + 0.5f);  // [sem: expr_sat]
                                    _19704 = max(_19640, 0.0001f);
                                    _19707 = ((max(_19641, 0.0001f) - _19704) * exp2(log2(_19698) * max(_19642, 0.0001f))) + _19704;
                                    _19709 = atan(_19552 / _19544);
                                    _19712 = (_19544 < 0.0f);
                                    _19713 = (_19544 == 0.0f);
                                    _19714 = (_19552 >= 0.0f);
                                    _19715 = (_19552 < 0.0f);
                                    _19725 = max(((float)((uint)((uint)(_19619)))), 1.0f);
                                    _19726 = _19698 * _19623;
                                    _19737 = _19707 * _19616;
                                    _19739 = max((_19707 - _19737), 0.0f);
                                    _19740 = _19687 - _19739;
                                    _19741 = _19739 * (acos(min(max(cos(((((_19726 * -6.2831855f) - _19692) + select(and(_19713, _19714), 1.5707964f, select(and(_19713, _19715), -1.5707964f, select(and(_19712, _19715), (_19709 + -3.1415927f), select(and(_19712, _19714), (_19709 + 3.1415927f), _19709))))) * _19725) + _19626), -1.0f), 1.0f)) / _19725);
                                    _19746 = _19687 - _19707;
                                    _19755 = saturate(1.0f - (_19687 / _19707));  // [sem: expr_sat]
                                    _19758 = ((_19755 + _19726) * _19621) - _19692;
                                    _19759 = sin(_19758);
                                    _19760 = cos(_19758);
                                    _19794 = ((saturate(_19624) * (((-0.0f - _19746) - _19737) + sqrt((_19740 * _19740) + (_19741 * _19741)))) + _19746);
                                    _19795 = _19707;
                                    _19796 = 0.0f;
                                    _19797 = _19755;
                                    _19798 = ((_19760 * _19544) - (_19759 * _19552));
                                    _19799 = _19548;
                                    _19800 = ((_19760 * _19552) + (_19759 * _19544));
                                    __defer_19680_19793 = true;
                                  } else {
                                    _19805 = 0.0f;
                                    _19806 = _19544;
                                    _19807 = _19548;
                                    _19808 = _19552;
                                    __defer_19680_19804 = true;
                                  }
                                }
                                if (__defer_19680_19793) {
                                  _19820 = _19795;
                                  _19821 = _19796;
                                  _19822 = _19797;
                                  _19823 = _19798;
                                  _19824 = _19799;
                                  _19825 = _19800;
                                  _19826 = max(_19794, ((_19554 * 2.0f) + -1.0f));
                                }
                                if (__defer_19680_19804) {
                                  _19809 = _19806 * 2.0f;
                                  _19810 = _19807 * 2.0f;
                                  _19811 = _19808 * 2.0f;
                                  _19820 = 1.0f;
                                  _19821 = _19805;
                                  _19822 = _19691;
                                  _19823 = _19806;
                                  _19824 = _19807;
                                  _19825 = _19808;
                                  _19826 = (sqrt(((_19810 * _19810) + (_19809 * _19809)) + (_19811 * _19811)) + -1.0f);
                                }
                                if (_19609 > 0.0f) {
                                  _19829 = _19682 * _19632;
                                  _19833 = max(_19608, 0.0001f);
                                  _19851 = (_19826 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19829 * _19636) + _19610) + (_19833 * _19823)), (((_19829 * _19637) + _19611) + (_19833 * _19824)), (((_19829 * _19638) + _19615) + (_19833 * _19825))), 0.0f)).x) + -0.5f) * _19609));
                                } else {
                                  _19851 = _19826;
                                }
                                if (and(_19693, (_19624 > 0.0f))) {
                                  _19856 = atan(_19552 / _19544);
                                  _19859 = (_19544 < 0.0f);
                                  _19860 = (_19544 == 0.0f);
                                  _19861 = (_19552 >= 0.0f);
                                  _19862 = (_19552 < 0.0f);
                                  _19884 = (_19851 - (((_19624 * 0.5f) * _19822) * cos(((((_19687 * _19623) - _19692) + select(and(_19860, _19861), 1.5707964f, select(and(_19860, _19862), -1.5707964f, select(and(_19859, _19862), (_19856 + -3.1415927f), select(and(_19859, _19861), (_19856 + 3.1415927f), _19856))))) * max(((float)((uint)((uint)(_19619)))), 1.0f)) + _19626)));
                                } else {
                                  _19884 = _19851;
                                }
                                if (and(_19694, (_19643 > 0.0f))) {
                                  _19892 = max(_19884, ((_19820 * _19643) - _19687));
                                } else {
                                  _19892 = _19884;
                                }
                                _19894 = max(_19606, 0.0001f);
                                _19900 = saturate((((_19605 - (_19821 * _19631)) + _19892) + _19894) / (_19894 * 2.0f));  // [sem: expr_sat]
                                _19905 = 1.0f - ((_19900 * _19900) * (3.0f - (_19900 * 2.0f)));
                                if (!or((_19905 >= 1.0f), or(or((_18630 == 1), (_19614 <= 0.0f)), (_19905 <= 0.0f)))) {
                                  _19914 = _19682 * _19633;
                                  _19918 = max(_19613, 0.0001f);
                                  _19942 = saturate(_19905 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19914 * _19636) + _19610) + (_19918 * _19823)), (((_19914 * _19637) + _19611) + (_19918 * _19824)), (((_19914 * _19638) + _19615) + (_19918 * _19825))), 0.0f)).x) * _19614) * saturate(1.0f - abs((_19905 * 2.0f) + -1.0f))));
                                } else {
                                  _19942 = _19905;  // [sem: expr_sat]
                                }
                                _19947 = (((_19575 * _19604) * _19942) + _19517);
                              }
                            }
                          } else {
                            _19947 = _19517;
                          }
                        } else {
                          _19947 = _19517;
                        }
                      } else {
                        _19947 = _19517;
                      }
                      _19948 = (int)(_19518) + (int)(1);
                      if ((uint)_19948 < (uint)16) {
                        _19517 = _19947;
                        _19518 = _19948;
                        continue;
                      } else {
                        _19951 = _19947;
                      }
                    } else {
                      _19951 = _19517;
                    }
                    break;
                    break;
                  }
                  _19954 = saturate(_19951);  // [sem: _19951_sat]
                } else {
                  _19954 = 0.0f;  // [sem: _19951_sat]
                }
                _19961 = max(_17497, (_18609 * _18607));
                _19962 = ((_18609 * 20.0f) * (saturate(_19954 + (_19511 * _19501)) + saturate(_19300 + (_18854 * _18842))));
              } else {
                _17518 = 0.0f;
                _17519 = 0.0f;
                _17520 = 0;
                while(true) {
                  if ((uint)_17520 < (uint)_16918) {
                    if (!((((int)((uint)(1) << _17520)) & _11162) == 0)) {
                      _17529 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[0].x;
                      _17530 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[1].x;
                      _17531 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[2].x;
                      _17533 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[0].y;
                      _17534 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[1].y;
                      _17535 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[2].y;
                      _17537 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[0].z;
                      _17538 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[1].z;
                      _17539 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[2].z;
                      _17541 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[0].w;
                      _17542 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[1].w;
                      _17543 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17520]._relativeWorldToLocal)[2].w;
                      _17547 = mad(_17537, _16301, mad(_17533, _16300, (_17529 * _16299))) + _17541;
                      _17551 = mad(_17538, _16301, mad(_17534, _16300, (_17530 * _16299))) + _17542;
                      _17555 = mad(_17539, _16301, mad(_17535, _16300, (_17531 * _16299))) + _17543;
                      if (!or(or((abs(_17547) >= 0.5f), (abs(_17551) >= 0.5f)), (abs(_17555) >= 0.5f))) {
                        _17579 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_17547 + 0.5f), 0.03125f), 0.96875f), min(max((_17551 + 0.5f), 0.03125f), 0.96875f), ((min(max((_17555 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_17520))))) * 0.0625f)), 0.0f);
                        _17585 = max(_17518, _17579.x);
                        _17586 = max(_17519, _17579.y);
                      } else {
                        _17585 = _17518;
                        _17586 = _17519;
                      }
                    } else {
                      _17585 = _17518;
                      _17586 = _17519;
                    }
                    _17587 = (int)(_17520) + (int)(1);
                    if ((uint)_17587 < (uint)16) {
                      _17518 = _17585;
                      _17519 = _17586;
                      _17520 = _17587;
                      continue;
                    } else {
                      _17590 = _17585;
                      _17591 = _17586;
                    }
                  } else {
                    _17590 = _17518;
                    _17591 = _17519;
                  }
                  break;
                  break;
                }
                _17600 = max(_17478, 1e-20f);
                _19961 = max(_17497, ((log2(max((1.0f - _17590), 0.0019607844f)) * -1.3862944f) / _17600));
                _19962 = ((log2(max((1.0f - _17591), 0.0019607844f)) * -1.3862944f) / _17600);
              }
            } else {
              _19961 = _17497;
              _19962 = _17501;
            }
          }
          _19963 = dot(float3(_16559, _16560, _16561), float3(_16678, _16679, _16680));
          _19964 = _atmosphereThickness;
          _19967 = min(max(_16681, 16.0f), (_19964 + -16.0f));
          _19975 = max(_19967, 0.0f);
          _19977 = _earthRadius;
          _19984 = (-0.0f - sqrt(((_19977 * 2.0f) + _19975) * _19975)) / (_19977 + _19975);
          if (_19963 > _19984) {
            _20007 = ((exp2(log2(saturate((_19963 - _19984) / (1.0f - _19984))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _20007 = ((exp2(log2(saturate((_19984 - _19963) / (_19984 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _20009 = (exp2(log2(saturate((_19967 + -16.0f) / (_19964 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _20012 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_20009, _20007), 0.0f);
          _20015 = dot(float3(_16559, _16560, _16561), float3(_16674, _16675, _16676));
          if (_20015 > _19984) {
            _20038 = ((exp2(log2(saturate((_20015 - _19984) / (1.0f - _19984))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _20038 = ((exp2(log2(saturate((_19984 - _20015) / (_19984 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _20039 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_20009, _20038), 0.0f);
          _20043 = _volumeFogScatterColor.x;
          _20044 = _volumeFogScatterColor.y;
          _20045 = _volumeFogScatterColor.z;
          if (_16551 > 1e-06f) {
            _20051 = (_16551 / max(_16551, 1e-06f));
          } else {
            _20051 = 1.0f;
          }
          _20060 = ((_16691 + _16233) * 12.5f) + _16248;
          _20061 = ((_16692 + _16234) * 12.5f) + _16249;
          _20062 = ((_16551 + _16235) * 12.5f) + _16260;
          _20063 = ((_17427 + _16236) * 12.5f) + _16251;
          _20064 = _20063 + _20062;
          _20065 = _20012.x + _20060;
          _20069 = _rayleighScatteringColor;
          _20072 = (float)((uint)((uint)(((uint)((uint)(_20069)) >> 16) & 255)));
          _20075 = (float)((uint)((uint)(((uint)((uint)(_20069)) >> 8) & 255)));
          _20077 = (float)((uint)((uint)(_20069 & 255)));
          _20081 = _mieAerosolDensity;
          _20082 = _mieAerosolAbsorption;
          _20084 = _20081 * 2e-05f;
          _20085 = _20084 * (_20082 + 1.0f);
          _20088 = _ozoneRatio;
          _20093 = _cloudScatteringCoefficient;
          _20094 = _distanceScale;
          _20095 = _20093 / _20094;
          _20096 = _20095 * (_19961 + _20064);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _20097 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_20088 * SKY_OZONE_1);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _20099 = _20096 + (_20085 * (_20012.y + _20061));
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _20101 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_20088 * SKY_OZONE_2);
          _20104 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_20088 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _20110 = exp2(((_20097 * _20065) + _20099) * -1.442695f);
          _20111 = exp2(((_20101 * _20065) + _20099) * -1.442695f);
          _20112 = exp2(((_20104 * _20065) + _20099) * -1.442695f);
          _20128 = _20095 * _20094;
          _20135 = exp2(log2(1.0f - exp2((_20128 * -14.42695f) * _16551)) * 1.25f);
          _20139 = 1.0f - exp2((_20128 * -288.539f) * _17427);
          _20141 = _16691 * 4.901961e-06f;
          _20142 = (_10839 * 0.059683103f) * _20141;
          _20146 = _16551 * 64.0f;
          _20148 = _20135 * (_20146 * _10849);
          _20154 = _20139 * ((_10867 * 2.0f) * _17427);
          _20161 = _20095 * 25.0f;
          _20169 = (_20095 * (_19962 + _20064)) + (_20085 * _20061);
          _20178 = exp2(((_20097 * _20060) + _20169) * -1.442695f);
          _20179 = exp2(((_20101 * _20060) + _20169) * -1.442695f);
          _20180 = exp2(((_20104 * _20060) + _20169) * -1.442695f);
          _20193 = ((_20179 * 0.33951f) + (_20178 * 0.61312f)) + (_20180 * 0.04737f);
          _20194 = ((_20179 * 0.91636f) + (_20178 * 0.0702f)) + (_20180 * 0.01345f);
          _20195 = ((_20179 * 0.10958f) + (_20178 * 0.02062f)) + (_20180 * 0.8698f);
          _20196 = _20072 * _20141;
          _20197 = _20075 * _20141;
          _20198 = _20077 * _20141;
          _20199 = _17427 + _16551;
          _20200 = _20161 * _20199;
          _20222 = _20039.x + _20060;
          _20226 = _20096 + (_20085 * (_20039.y + _20061));
          _20235 = exp2(((_20097 * _20222) + _20226) * -1.442695f);
          _20236 = exp2(((_20101 * _20222) + _20226) * -1.442695f);
          _20237 = exp2(((_20104 * _20222) + _20226) * -1.442695f);
          _20250 = ((_20236 * 0.33951f) + (_20235 * 0.61312f)) + (_20237 * 0.04737f);
          _20251 = ((_20236 * 0.91636f) + (_20235 * 0.0702f)) + (_20237 * 0.01345f);
          _20252 = ((_20236 * 0.10958f) + (_20235 * 0.02062f)) + (_20237 * 0.8698f);
          _20253 = _10934 * 0.059683103f;
          _20257 = _miePhaseConst;
          _20258 = _20257 * _20257;
          _20272 = _mieScatterColor.x;
          _20273 = _mieScatterColor.y;
          _20274 = _mieScatterColor.z;
          _20275 = _16692 * _20084;
          _20278 = ((_20275 * 0.07957747f) * (((1.0f - _20258) * 3.0f) / ((_20258 + 2.0f) * 2.0f))) * (_10934 / exp2(log2((_20258 + 1.0f) - (_20257 * _10935)) * 1.5f));
          _20283 = _20135 * (_20146 * _10942);
          _20289 = ((_10950 * 2.0f) * _17427) * _20139;
          _20296 = _20193 * _16670;
          _20297 = _20194 * _16671;
          _20298 = _20195 * _16672;
          _20302 = _20095 * _20199;
          _20343 = _11334;
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix, the single-scatter term against the moon transmittance
          //              triple (_20235/_20236/_20237) and the multi-scatter gather against the sun
          //              transmittance triple (_20178/_20179/_20180) the game mixes it with, with the
          //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
          //              the cloud/fog share of the gather keep the vanilla matrix, as does
          //              transmittance. Each Off arm is the complete native expression.
          _20344 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(0, _20235, _20236, _20237, _20072, _20075, _20077, (_20253 * _20141)) + SKY_RAY_INSCATTER(0, _20178, _20179, _20180, (_20072 * _16670), (_20075 * _16671), (_20077 * _16672), _20141)) + _16242) + (((((_20278 * _20272) + ((_20289 + (_20283 * _20051)) * _20095)) * _20250) + (_20296 * ((_20272 * _20275) + (_20302 * _20051)))) * 25.0f))
            : (((_20196 * ((_20250 * _20253) + _20296)) + _16242) + (((((_20278 * _20272) + ((_20289 + (_20283 * _20051)) * _20095)) * _20250) + (_20296 * ((_20272 * _20275) + (_20302 * _20051)))) * 25.0f));
          _20345 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(1, _20235, _20236, _20237, _20072, _20075, _20077, (_20253 * _20141)) + SKY_RAY_INSCATTER(1, _20178, _20179, _20180, (_20072 * _16670), (_20075 * _16671), (_20077 * _16672), _20141)) + _16243) + (((((_20278 * _20273) + ((_20289 + (_20283 * _20051)) * _20095)) * _20251) + (_20297 * ((_20273 * _20275) + (_20302 * _20051)))) * 25.0f))
            : (((_20197 * ((_20251 * _20253) + _20297)) + _16243) + (((((_20278 * _20273) + ((_20289 + (_20283 * _20051)) * _20095)) * _20251) + (_20297 * ((_20273 * _20275) + (_20302 * _20051)))) * 25.0f));
          _20346 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(2, _20235, _20236, _20237, _20072, _20075, _20077, (_20253 * _20141)) + SKY_RAY_INSCATTER(2, _20178, _20179, _20180, (_20072 * _16670), (_20075 * _16671), (_20077 * _16672), _20141)) + _16244) + (((((_20278 * _20274) + ((_20289 + (_20283 * _20051)) * _20095)) * _20252) + (_20298 * ((_20274 * _20275) + (_20302 * _20051)))) * 25.0f))
            : (((_20198 * ((_20252 * _20253) + _20298)) + _16244) + (((((_20278 * _20274) + ((_20289 + (_20283 * _20051)) * _20095)) * _20252) + (_20298 * ((_20274 * _20275) + (_20302 * _20051)))) * 25.0f));
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix instead of collapsing each output row onto its own
          //              channel, the single-scatter term against the view transmittance triple
          //              (_20110/_20111/_20112) and the multi-scatter gather against the sun
          //              transmittance triple (_20178/_20179/_20180), with the per-wavelength gather
          //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
          //              share of the gather carry display-referred colour and keep the vanilla
          //              matrix, as does transmittance. Each Off arm is the complete native
          //              expression.
          _20347 = SPECTRAL_SKY_AMBIENT
            ? (((((_20161 * ((_20148 * _20051) + (_20154 * _20043))) * SKY_VAN_DOT(0, _20110, _20111, _20112)) + SKY_RAY_INSCATTER(0, _20110, _20111, _20112, _20072, _20075, _20077, _20142) + SKY_RAY_INSCATTER(0, _20178, _20179, _20180, (_20072 * _16667), (_20075 * _16668), (_20077 * _16669), _20141) + (((_20200 * _20051) * _16667) * _20193)) * _10828) + _16245)
            : (((((((_20200 * _20051) + _20196) * _16667) * _20193) + ((((_20111 * 0.33951f) + (_20110 * 0.61312f)) + (_20112 * 0.04737f)) * ((_20161 * ((_20148 * _20051) + (_20154 * _20043))) + (_20072 * _20142)))) * _10828) + _16245);
          _20348 = SPECTRAL_SKY_AMBIENT
            ? (((((_20161 * ((_20148 * _20051) + (_20154 * _20044))) * SKY_VAN_DOT(1, _20110, _20111, _20112)) + SKY_RAY_INSCATTER(1, _20110, _20111, _20112, _20072, _20075, _20077, _20142) + SKY_RAY_INSCATTER(1, _20178, _20179, _20180, (_20072 * _16667), (_20075 * _16668), (_20077 * _16669), _20141) + (((_20200 * _20051) * _16668) * _20194)) * _10828) + _16246)
            : (((((((_20200 * _20051) + _20197) * _16668) * _20194) + ((((_20111 * 0.91636f) + (_20110 * 0.0702f)) + (_20112 * 0.01345f)) * ((_20161 * ((_20148 * _20051) + (_20154 * _20044))) + (_20075 * _20142)))) * _10828) + _16246);
          _20349 = SPECTRAL_SKY_AMBIENT
            ? (((((_20161 * ((_20148 * _20051) + (_20154 * _20045))) * SKY_VAN_DOT(2, _20110, _20111, _20112)) + SKY_RAY_INSCATTER(2, _20110, _20111, _20112, _20072, _20075, _20077, _20142) + SKY_RAY_INSCATTER(2, _20178, _20179, _20180, (_20072 * _16667), (_20075 * _16668), (_20077 * _16669), _20141) + (((_20200 * _20051) * _16669) * _20195)) * _10828) + _16247)
            : (((((((_20200 * _20051) + _20198) * _16669) * _20195) + ((((_20111 * 0.10958f) + (_20110 * 0.02062f)) + (_20112 * 0.8698f)) * ((_20161 * ((_20148 * _20051) + (_20154 * _20045))) + (_20077 * _20142)))) * _10828) + _16247);
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          _20350 = _20060;
          _20351 = _20061;
          _20352 = _20062;
          _20353 = _20063;
        } else {
          _20343 = _11334;
          _20344 = _16242;
          _20345 = _16243;
          _20346 = _16244;
          _20347 = _16245;
          _20348 = _16246;
          _20349 = _16247;
          _20350 = _16248;
          _20351 = _16249;
          _20352 = _16260;
          _20353 = _16251;
        }
      } else {
        _20343 = 0.0f;
        _20344 = 0.0f;
        _20345 = 0.0f;
        _20346 = 0.0f;
        _20347 = 0.0f;
        _20348 = 0.0f;
        _20349 = 0.0f;
        _20350 = 0.0f;
        _20351 = 0.0f;
        _20352 = 0.0f;
        _20353 = 0.0f;
      }
      if (_20343 < _10656) {
        _20359 = (_10656 * _71) + _10636;
        _20360 = (_10656 * _73) + _10639;
        _20362 = _distanceScale;
        _20364 = min((_20362 * _20343), _10656);
        _20368 = (_20364 * _71) + _10636;
        _20369 = (_20364 * _73) + _10639;
        _20371 = _sunDirection.x;
        _20372 = _sunDirection.y;
        _20373 = _sunDirection.z;
        _20375 = _earthRadius;
        _20376 = _20375 + _10637;
        _20377 = _20376 + (_20364 * _66);
        _20383 = sqrt(((_20369 * _20369) + (_20368 * _20368)) + (_20377 * _20377));
        _20384 = _20368 / _20383;
        _20385 = _20377 / _20383;
        _20386 = _20369 / _20383;
        _20389 = dot(float3(_20384, _20385, _20386), float3(_71, _66, _73));
        _20391 = dot(float3(_71, _66, _73), float3(_20371, _20372, _20373));
        _20393 = _atmosphereThickness;
        _20394 = _20393 + -16.0f;
        _20396 = min(max(max((_20383 - _20375), 0.01f), 16.0f), _20394);
        _20398 = _20393 + -32.0f;
        _20404 = max(_20396, 0.0f);
        _20405 = _20375 * 2.0f;
        _20411 = (-0.0f - sqrt((_20404 + _20405) * _20404)) / (_20404 + _20375);
        _20412 = (_20389 > _20411);
        if (_20412) {
          _20434 = ((exp2(log2(saturate((_20389 - _20411) / (1.0f - _20411))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20434 = ((exp2(log2(saturate((_20411 - _20389) / (_20411 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20436 = (exp2(log2(saturate((_20396 + -16.0f) / _20398)) * 0.5f) * 0.96875f) + 0.015625f;
        _20441 = (1.0f - exp2(-1.1541561f - (dot(float3(_20384, _20385, _20386), float3(_20371, _20372, _20373)) * 4.039546f))) * 1.0280913f;
        _20444 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20434, _20441), 0.0f);
        _20449 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20434, _20441), 0.0f);
        _20454 = _miePhaseConst;
        _20456 = (_20391 * _20391) + 1.0f;
        _20457 = _20456 * 0.059683103f;
        _20461 = _20454 * _20454;
        _20467 = _20461 + 1.0f;
        _20468 = _20454 * 2.0f;
        _20475 = (((1.0f - _20461) * 3.0f) / ((_20461 + 2.0f) * 2.0f)) * 0.07957747f;
        _20476 = (_20456 / exp2(log2(_20467 - (_20468 * _20391)) * 1.5f)) * _20475;
        _20481 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20434, _20441), 0.0f);
        _20486 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20434, _20441), 0.0f);
        _20490 = _20376 + (_10656 * _66);
        _20496 = sqrt(((_20360 * _20360) + (_20359 * _20359)) + (_20490 * _20490));
        _20497 = _20359 / _20496;
        _20498 = _20490 / _20496;
        _20499 = _20360 / _20496;
        _20502 = dot(float3(_20497, _20498, _20499), float3(_71, _66, _73));
        _20505 = min(max(max((_20496 - _20375), 0.01f), 16.0f), _20394);
        _20512 = max(_20505, 0.0f);
        _20518 = (-0.0f - sqrt((_20512 + _20405) * _20512)) / (_20512 + _20375);
        _20519 = (_20502 > _20518);
        if (_20519) {
          _20541 = ((exp2(log2(saturate((_20502 - _20518) / (1.0f - _20518))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20541 = ((exp2(log2(saturate((_20518 - _20502) / (_20518 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20543 = (exp2(log2(saturate((_20505 + -16.0f) / _20398)) * 0.5f) * 0.96875f) + 0.015625f;
        _20548 = (1.0f - exp2(-1.1541561f - (dot(float3(_20497, _20498, _20499), float3(_20371, _20372, _20373)) * 4.039546f))) * 1.0280913f;
        _20549 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20541, _20548), 0.0f);
        _20553 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20541, _20548), 0.0f);
        _20563 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20541, _20548), 0.0f);
        _20567 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20541, _20548), 0.0f);
        _20580 = dot(float3(_20368, _20377, _20369), float3(_71, _66, _73));
        _20581 = _20580 / _20383;
        _20582 = _20364 - _10656;
        _20583 = _20582 * _71;
        _20584 = _20582 * _66;
        _20585 = _20582 * _73;
        _20591 = sqrt(((_20583 * _20583) + (_20584 * _20584)) + (_20585 * _20585));
        _20592 = _rayleighScaledHeight;
        _20593 = _mieScaledHeight;
        _20598 = sqrt((0.5f / _20592) * _20383);
        _20599 = sqrt((0.5f / _20593) * _20383);
        _20601 = (_20591 + _20580) / _20383;
        _20602 = _20598 * _20581;
        _20603 = _20601 * _20598;
        _20604 = _20599 * _20581;
        _20605 = _20601 * _20599;
        _20626 = (float)((int)((int)((int)(uint)((int)(_20602 > 0.0f))) - (int)((int)(uint)((int)(_20602 < 0.0f)))));
        _20627 = (float)((int)((int)((int)(uint)((int)(_20603 > 0.0f))) - (int)((int)(uint)((int)(_20603 < 0.0f)))));
        _20628 = (float)((int)((int)((int)(uint)((int)(_20604 > 0.0f))) - (int)((int)(uint)((int)(_20604 < 0.0f)))));
        _20629 = (float)((int)((int)((int)(uint)((int)(_20605 > 0.0f))) - (int)((int)(uint)((int)(_20605 < 0.0f)))));
        _20630 = _20602 * _20602;
        _20631 = _20604 * _20604;
        _20632 = (_20627 > _20626);
        if (_20632) {
          _20637 = exp2(_20630 * 1.442695f);
        } else {
          _20637 = 0.0f;
        }
        _20638 = (_20629 > _20628);
        if (_20638) {
          _20643 = exp2(_20631 * 1.442695f);
        } else {
          _20643 = 0.0f;
        }
        _20674 = -0.0f - _20591;
        _20680 = ((_20591 / (_20383 * 2.0f)) + _20581) * 1.442695f;
        _20687 = _20383 * 6.2831f;
        _20692 = _20375 - _20383;
        _20699 = exp2((_20692 / _20592) * 1.442695f) * sqrt(_20592 * _20687);
        _20700 = dot(float2((_20626 / (sqrt((_20630 * 1.52f) + 4.0f) + (abs(_20602) * 2.3193f))), (exp2(_20680 * (_20674 / _20592)) * (_20627 / (sqrt(((_20603 * _20603) * 1.52f) + 4.0f) + (abs(_20603) * 2.3193f))))), float2(1.0f, -1.0f));
        _20701 = dot(float2((_20628 / (sqrt((_20631 * 1.52f) + 4.0f) + (abs(_20604) * 2.3193f))), (exp2(_20680 * (_20674 / _20593)) * (_20629 / (sqrt(((_20605 * _20605) * 1.52f) + 4.0f) + (abs(_20605) * 2.3193f))))), float2(1.0f, -1.0f));
        _20704 = (_20700 + _20637) * _20699;
        _20706 = _rayleighScatteringColor;
        _20718 = _mieAerosolDensity;
        _20719 = _mieAerosolAbsorption;
        _20724 = ((_20719 + 1.0f) * _20718) * ((sqrt(_20593 * _20687) * 2e-05f) * exp2((_20692 / _20593) * 1.442695f));
        _20725 = _20724 * (_20701 + _20643);
        _20726 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        float3 _rndx_beta_16787 = SkySpectralRayleighBeta(_20706);
        _20730 = _rndx_beta_16787.r + (_20726 * SKY_OZONE_1);
        _20733 = _rndx_beta_16787.g + (_20726 * SKY_OZONE_2);
        _20736 = _rndx_beta_16787.b + (_20726 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _20764 = _moonDirection.x;
        _20765 = _moonDirection.y;
        _20766 = _moonDirection.z;
        _20768 = dot(float3(_71, _66, _73), float3(_20764, _20765, _20766));
        if (_20412) {
          _20790 = ((exp2(log2(saturate((_20389 - _20411) / (1.0f - _20411))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20790 = ((exp2(log2(saturate((_20411 - _20389) / (_20411 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20795 = (1.0f - exp2(-1.1541561f - (dot(float3(_20384, _20385, _20386), float3(_20764, _20765, _20766)) * 4.039546f))) * 1.0280913f;
        _20796 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20790, _20795), 0.0f);
        _20800 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20790, _20795), 0.0f);
        _20805 = (_20768 * _20768) + 1.0f;
        _20806 = _20805 * 0.059683103f;
        _20816 = (_20805 / exp2(log2(_20467 - (_20468 * _20768)) * 1.5f)) * _20475;
        _20820 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20790, _20795), 0.0f);
        _20824 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20436, _20790, _20795), 0.0f);
        if (_20519) {
          _20850 = ((exp2(log2(saturate((_20502 - _20518) / (1.0f - _20518))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20850 = ((exp2(log2(saturate((_20518 - _20502) / (_20518 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20855 = (1.0f - exp2(-1.1541561f - (dot(float3(_20497, _20498, _20499), float3(_20764, _20765, _20766)) * 4.039546f))) * 1.0280913f;
        _20856 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20850, _20855), 0.0f);
        _20860 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20850, _20855), 0.0f);
        _20870 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20850, _20855), 0.0f);
        _20874 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20543, _20850, _20855), 0.0f);
        if (_20632) {
          _20891 = exp2(_20630 * 1.442695f);
        } else {
          _20891 = 0.0f;
        }
        if (_20638) {
          _20896 = exp2(_20631 * 1.442695f);
        } else {
          _20896 = 0.0f;
        }
        _20899 = (_20891 + _20700) * _20699;
        _20900 = _20724 * (_20896 + _20701);
        _20932 = max(0.0f, (((((_20476 * _20449.x) + (_20444.x * _20457)) + _20481.x) + _20486.x) - (exp2(((_20730 * _20704) + _20725) * -1.442695f) * ((((_20553.x * _20476) + (_20549.x * _20457)) + _20563.x) + _20567.x))));
        _20933 = max(0.0f, (((((_20476 * _20449.y) + (_20444.y * _20457)) + _20481.y) + _20486.y) - (exp2(((_20733 * _20704) + _20725) * -1.442695f) * ((((_20553.y * _20476) + (_20549.y * _20457)) + _20563.y) + _20567.y))));
        _20934 = max(0.0f, (((((_20476 * _20449.z) + (_20444.z * _20457)) + _20481.z) + _20486.z) - (exp2(((_20736 * _20704) + _20725) * -1.442695f) * ((((_20553.z * _20476) + (_20549.z * _20457)) + _20563.z) + _20567.z))));
        _20935 = max(0.0f, (((((_20816 * _20800.x) + (_20796.x * _20806)) + _20820.x) + _20824.x) - (exp2((_20900 + (_20899 * _20730)) * -1.442695f) * ((((_20860.x * _20816) + (_20856.x * _20806)) + _20870.x) + _20874.x))));
        _20936 = max(0.0f, (((((_20816 * _20800.y) + (_20796.y * _20806)) + _20820.y) + _20824.y) - (exp2((_20900 + (_20899 * _20733)) * -1.442695f) * ((((_20860.y * _20816) + (_20856.y * _20806)) + _20870.y) + _20874.y))));
        _20937 = max(0.0f, (((((_20816 * _20800.z) + (_20796.z * _20806)) + _20820.z) + _20824.z) - (exp2((_20900 + (_20899 * _20736)) * -1.442695f) * ((((_20860.z * _20816) + (_20856.z * _20806)) + _20870.z) + _20874.z))));
      } else {
        _20932 = 0.0f;
        _20933 = 0.0f;
        _20934 = 0.0f;
        _20935 = 0.0f;
        _20936 = 0.0f;
        _20937 = 0.0f;
      }
      _20940 = _rayleighScatteringColor;
      _20953 = _mieAerosolDensity;
      _20954 = _mieAerosolAbsorption;
      _20960 = _ozoneRatio;
      _20965 = _cloudScatteringCoefficient;
      _20966 = _distanceScale;
      _20971 = ((_20965 / _20966) * (_20353 + _20352)) + (((_20351 * 2e-05f) * _20953) * (_20954 + 1.0f));
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      float3 _rndx_beta_16166 = SkySpectralRayleighBeta(_20940);
      _20982 = exp2((((_rndx_beta_16166.r + (_20960 * SKY_OZONE_1)) * _20350) + _20971) * -1.442695f);
      _20983 = exp2((((_rndx_beta_16166.g + (_20960 * SKY_OZONE_2)) * _20350) + _20971) * -1.442695f);
      _20984 = exp2((_20971 + (((_20960 * SKY_OZONE_3) + _rndx_beta_16166.b) * _20350)) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _21003 = (((_20932 * _10828) * _20982) + _20347) + (((_20982 * _20935) + _20344) * _10931);
      _21004 = (((_20933 * _10828) * _20983) + _20348) + (((_20983 * _20936) + _20345) * _10931);
      _21005 = (((_20934 * _10828) * _20984) + _20349) + (((_20984 * _20937) + _20346) * _10931);
      _21022 = _atmosphereSeaBaseline;
      _21024 = _viewPos.y;
      if (!((_21022 - _21024) <= 0.0f)) {
        _21033 = saturate(max(0.0f, (((-0.0f - _10637) - (_66 * _10632)) + _21022)) * 2.0f);  // [sem: expr_sat]
        _21042 = (((1.0f - ((_21033 * _21033) * (3.0f - (_21033 * 2.0f)))) * 0.98f) + 0.02f);
      } else {
        _21042 = 1.0f;
      }
      _21049 = (_21042 * (((_21004 * 0.33951f) + (_21003 * 0.61312f)) + (_21005 * 0.04737f)));
      _21050 = (_21042 * (((_21004 * 0.91636f) + (_21003 * 0.0702f)) + (_21005 * 0.01345f)));
      _21051 = (_21042 * (((_21004 * 0.10958f) + (_21003 * 0.02062f)) + (_21005 * 0.8698f)));
    } else {
      _21049 = 0.0f;
      _21050 = 0.0f;
      _21051 = 0.0f;
    }
    __defer_10600_21048 = true;
  } else {
    if (_86 == 5) {
      _21049 = _10613;
      _21050 = _10614;
      _21051 = _10615;
      __defer_10600_21048 = true;
    }
  }
  if (__defer_10600_21048) {
    _21052 = max(0.0f, _21049);
    _21053 = max(0.0f, _21050);
    _21054 = max(0.0f, _21051);
    _21055 = _66 * -0.488603f;
    _21056 = _73 * 0.488603f;
    _21057 = _71 * -0.488603f;
    _21059 = (_71 * 1.092548f) * _66;
    _21060 = _73 * -1.092548f;
    _21061 = _21060 * _66;
    _21064 = ((_73 * _73) * 0.94617593f) + -0.315392f;
    _21065 = _21060 * _71;
    _21069 = ((_71 * _71) - (_66 * _66)) * 0.546274f;
    _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * 0.282095f);
    _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21055);
    _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21056);
    _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21057);
    _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21059);
    _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21061);
    _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21064);
    _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21052 * _21065);
    _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_21052 * _21069);
    _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * 0.282095f);
    _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21055);
    _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21056);
    _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21057);
    _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21059);
    _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21061);
    _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21064);
    _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21053 * _21065);
    _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_21053 * _21069);
    _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * 0.282095f);
    _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21055);
    _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21056);
    _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21057);
    _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21059);
    _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21061);
    _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21064);
    _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_21054 * _21065);
    _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_21054 * _21069);
    _21173 = _viewDir.x;
    _21174 = _viewDir.y;
    _21175 = _viewDir.z;
    _21176 = dot(float3(_21173, _21174, _21175), float3(_71, _66, _73));
    _21178 = _miePhaseConst;
    _21179 = _21178 * _21178;
    _21196 = ((((1.0f - _21179) * 3.0f) / ((_21179 + 2.0f) * 2.0f)) * 0.07957747f) * (((_21176 * _21176) + 1.0f) / exp2(log2((_21179 + 1.0f) - ((_21176 * 2.0f) * _21178)) * 1.5f));
    _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_21196 * _21049);
    _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_21196 * _21050);
    _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_21196 * _21051);
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 1) == 0) {
      _21239 = (uint)(SV_DispatchThreadID.x) + (uint)(1);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21239), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21239), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21239)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21239), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21239)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21239)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21239)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 3) == 0) {
      _21418 = (uint)(SV_DispatchThreadID.x) + (uint)(2);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21418), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21418), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21418)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21418), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21418)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21418)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21418)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 7) == 0) {
      _21597 = (uint)(SV_DispatchThreadID.x) + (uint)(4);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21597), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21597), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21597)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21597), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21597)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21597)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21597)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 15) == 0) {
      _21776 = (uint)(SV_DispatchThreadID.x) + (uint)(8);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21776), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21776), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21776)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21776), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21776)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21776)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21776)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 31) == 0) {
      _21955 = (uint)(SV_DispatchThreadID.x) + (uint)(16);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21955), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21955), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21955)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21955), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21955)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21955)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21955)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 63) == 0) {
      _22134 = (uint)(SV_DispatchThreadID.x) + (uint)(32);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_22134), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_22134), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22134)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_22134), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22134)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22134)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22134)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 127) == 0) {
      _22313 = (uint)(SV_DispatchThreadID.x) + (uint)(64);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_22313), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_22313), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22313)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_22313), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22313)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22313)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22313)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 255) == 0) {
      _22492 = (uint)(SV_DispatchThreadID.x) + (uint)(128);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_22492), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_22492), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22492)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_22492), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22492)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22492)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22492)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (!((uint)(int)(SV_DispatchThreadID.x) > (uint)8)) {
      // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
      // Description: Builds R/G/B directional biases from the three per-channel L0 slots before the native row switch; a disabled Dawn/Dusk gate returns three zero vectors.
      float _rndx_dawn_dusk_factor = DawnDuskFactor(_sunDirection.y);
      float3 _rndx_sh_bias_R, _rndx_sh_bias_G, _rndx_sh_bias_B;
      SHDirectionalBias(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z),
                        _rndx_dawn_dusk_factor,
                        float3(((_global_4[0]) * 0.0078125f), ((_global_6[0]) * 0.0078125f), ((_global_8[0]) * 0.0078125f)),
                        _rndx_sh_bias_R, _rndx_sh_bias_G, _rndx_sh_bias_B);
      // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
      bool __defer_22642_23115 = false;
      bool __defer_22642_23107 = false;
      bool __defer_22642_23101 = false;
      switch ((uint)(SV_DispatchThreadID.x)) {
        case 0: {
          _23116 = ((_global_4[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _23117 = ((_global_4[1]) * 0.0078125f) - _rndx_sh_bias_R.y;
          _23118 = ((_global_4[2]) * 0.0078125f) + _rndx_sh_bias_R.z;
          _23119 = ((_global_4[3]) * 0.0078125f) - _rndx_sh_bias_R.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22642_23115 = true;
          break;
        }
        case 1: {
          _23116 = ((_global_5[0]) * 0.0078125f);
          _23117 = ((_global_5[1]) * 0.0078125f);
          _23118 = ((_global_5[2]) * 0.0078125f);
          _23119 = ((_global_5[3]) * 0.0078125f);
          __defer_22642_23115 = true;
          break;
        }
        case 2: {
          _23116 = ((_global_6[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _23117 = ((_global_6[1]) * 0.0078125f) - _rndx_sh_bias_G.y;
          _23118 = ((_global_6[2]) * 0.0078125f) + _rndx_sh_bias_G.z;
          _23119 = ((_global_6[3]) * 0.0078125f) - _rndx_sh_bias_G.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22642_23115 = true;
          break;
        }
        case 3: {
          _23116 = ((_global_7[0]) * 0.0078125f);
          _23117 = ((_global_7[1]) * 0.0078125f);
          _23118 = ((_global_7[2]) * 0.0078125f);
          _23119 = ((_global_7[3]) * 0.0078125f);
          __defer_22642_23115 = true;
          break;
        }
        case 4: {
          _23116 = ((_global_8[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _23117 = ((_global_8[1]) * 0.0078125f) - _rndx_sh_bias_B.y;
          _23118 = ((_global_8[2]) * 0.0078125f) + _rndx_sh_bias_B.z;
          _23119 = ((_global_8[3]) * 0.0078125f) - _rndx_sh_bias_B.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22642_23115 = true;
          break;
        }
        case 5: {
          _23116 = ((_global_9[0]) * 0.0078125f);
          _23117 = ((_global_9[1]) * 0.0078125f);
          _23118 = ((_global_9[2]) * 0.0078125f);
          _23119 = ((_global_9[3]) * 0.0078125f);
          __defer_22642_23115 = true;
          break;
        }
        case 6: {
          _22704 = _sunDirection.y;
          bool __branch_chain_22702;
          if (_22704 > 0.0f) {
            __branch_chain_22702 = true;
          } else {
            _22708 = _moonDirection.y;
            if (_22704 > _22708) {
              __branch_chain_22702 = true;
            } else {
              __branch_chain_22702 = false;
            }
          }
          if (__branch_chain_22702) {
            _22711 = _sunDirection.x;
            _22712 = _sunDirection.z;
            _22717 = _22711;
            _22718 = _22704;
            _22719 = _22712;
          } else {
            _22714 = _moonDirection.x;
            _22715 = _moonDirection.z;
            _22717 = _22714;
            _22718 = _22708;
            _22719 = _22715;
          }
          _22721 = _viewPos.x;
          _22722 = _viewPos.y;
          _22723 = _viewPos.z;
          _22725 = _cloudAltitude;
          _22733 = _cloudThickness;
          _22737 = ((0.5f - (((float)((int)((int)((int)(uint)((int)(_22718 > 0.0f))) - (int)((int)(uint)((int)(_22718 < 0.0f)))))) * 0.5f)) * _22733) + _22725;
          if (_22722 < _22725) {
            _22740 = dot(float3(0.0f, 1.0f, 0.0f), float3(_22717, _22718, _22719));
            _22746 = select((abs(_22740) < 1e-08f), 1e+08f, ((_22737 - dot(float3(0.0f, 1.0f, 0.0f), float3(_22721, _22722, _22723))) / _22740));
            _22752 = ((_22746 * _22717) + _22721);
            _22753 = _22737;
            _22754 = ((_22746 * _22719) + _22723);
          } else {
            _22752 = _22721;
            _22753 = _22722;
            _22754 = _22723;
          }
          _22767 = _cloudScatteringCoefficient;
          _22769 = _distanceScale;
          _22777 = saturate(abs(_22718) * 4.0f);  // [sem: expr_sat]
          _22779 = (_22777 * _22777) * exp2(((((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_22752 - _22721) * 5e-05f) + 0.5f), ((_22753 - _22725) / _22733), (((_22754 - _22723) * 5e-05f) + 0.5f)), 0.0f)).x) * -1.442695f) * (_22767 / _22769)) * _22769);
          _23102 = ((_global_0[0]) * 0.0078125f);
          _23103 = ((_global_1[0]) * 0.0078125f);
          _23104 = ((_global_2[0]) * 0.0078125f);
          _23105 = (((1.0f - _22779) * saturate(((_22722 - _22725) - _22733) * 0.1f)) + _22779);
          __defer_22642_23101 = true;
          break;
        }
        case 7: {
          _22789 = _sunLightIntensity;
          _22790 = _sunLightPreset;
          _22791 = _22790 * _22789;
          _22792 = _sunSizeAngleCosine;
          _22794 = (1.0f - _22792) * 6.2831855f;
          _22796 = _atmosphereThickness;
          _22798 = min(16.0f, (_22796 + -16.0f));
          _22806 = max(_22798, 0.0f);
          _22808 = _earthRadius;
          _22815 = (-0.0f - sqrt(((_22808 * 2.0f) + _22806) * _22806)) / (_22808 + _22806);
          _22816 = (_22815 < 1.0f);
          if (!_22816) {
            _22828 = ((exp2(log2(saturate((_22815 + -1.0f) / (_22815 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22828 = 0.99609375f;
          }
          _22830 = (exp2(log2(saturate((_22798 + -16.0f) / (_22796 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _22836 = _rayleighScatteringColor;
          _22849 = _ozoneRatio;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          float3 _rndx_beta_18002 = SkySpectralRayleighBeta(_22836);
          _22853 = _rndx_beta_18002.r + (_22849 * SKY_OZONE_1);
          _22854 = _rndx_beta_18002.g + (_22849 * SKY_OZONE_2);
          _22855 = _rndx_beta_18002.b + (_22849 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _22856 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22830, _22828), 0.0f))).x) * -1.442695f;
          _22867 = _moonDirection.x;
          _22868 = _moonDirection.y;
          _22869 = _moonDirection.z;
          _22871 = _sunDirection.x;
          _22872 = _sunDirection.y;
          _22873 = _sunDirection.z;
          _22877 = acos(min(max(dot(float3(_22871, _22872, _22873), float3(_22867, _22868, _22869)), -1.0f), 1.0f));
          _22878 = _22877 * 57.295776f;
          _22880 = _moonSizeAngle;
          _22881 = _sunSizeAngle;
          if (_22878 > (_22880 + _22881)) {
            _22926 = (_22881 * _22881);
            _22927 = 0.0f;
          } else {
            _22891 = _22880 * _22880;
            _22892 = _22881 * _22881;
            if (!(_22878 <= (abs(_22881 - _22880) + 0.05f))) {
              _22897 = _22878 * _22878;
              _22900 = _22877 * 114.59155f;
              _22906 = acos(min(max((((_22897 + _22892) - _22891) / (_22900 * _22881)), -1.0f), 1.0f)) * 2.0f;
              _22914 = acos(min(max((((_22897 - _22892) + _22891) / (_22880 * _22900)), -1.0f), 1.0f)) * 2.0f;
              _22926 = _22892;
              _22927 = (((((_22914 * _22891) + (_22906 * _22892)) - (sin(_22906) * _22892)) - (sin(_22914) * _22891)) * 0.5f);
            } else {
              _22926 = _22892;
              _22927 = (min(_22892, _22891) * 3.1415927f);
            }
          }
          if (!_22816) {
            _22942 = ((exp2(log2(saturate((_22815 + -1.0f) / (_22815 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22942 = 0.99609375f;
          }
          _22945 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22830, _22942), 0.0f))).x) * -1.442695f;
          _22957 = _underwaterLightExtinction;
          _22958 = (_22957 == 0.0f);
          if (!_22958) {
            _22960 = _atmosphereSeaBaseline;
            _22962 = _viewPos.y;
            _22963 = _underwaterExtinctionStartDepth;
            _22966 = _underwaterExtinctionEndDepth;
            _22972 = (-0.0f - saturate(((_22960 - _22963) - _22962) / (_22966 - _22963)));
          } else {
            _22972 = -0.0f;
          }
          _22974 = _underwatertExtinctionScale.x;
          _22975 = _22974 * _22957;
          _22978 = _exposure0.x;
          _22980 = _inverseExposureBoostMax;
          _22981 = min(_22980, max(1.0f, _22978));
          _22988 = _moonLightIntensity;
          _22989 = _moonLightPreset;
          _22990 = _22989 * _22988;
          _22992 = _moonSizeAngleCosine;
          _22994 = (1.0f - _22992) * 6.2831855f;
          if (!_22816) {
            _23006 = ((exp2(log2(saturate((_22815 + -1.0f) / (_22815 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _23006 = 0.99609375f;
          }
          _23009 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22830, _23006), 0.0f))).x) * -1.442695f;
          if (!_22958) {
            _23020 = _atmosphereSeaBaseline;
            _23022 = _viewPos.y;
            _23023 = _underwaterExtinctionStartDepth;
            _23026 = _underwaterExtinctionEndDepth;
            _23032 = (-0.0f - saturate(((_23020 - _23023) - _23022) / (_23026 - _23023)));
          } else {
            _23032 = -0.0f;
          }
          if (!_22816) {
            _23049 = ((exp2(log2(saturate((_22815 + -1.0f) / (_22815 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _23049 = 0.99609375f;
          }
          _23052 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22830, _23049), 0.0f))).x) * -1.442695f;
          if (!_22958) {
            _23063 = _atmosphereSeaBaseline;
            _23065 = _viewPos.y;
            _23066 = _underwaterExtinctionStartDepth;
            _23069 = _underwaterExtinctionEndDepth;
            _23075 = (-0.0f - saturate(((_23063 - _23066) - _23065) / (_23069 - _23066)));
          } else {
            _23075 = -0.0f;
          }
          if (!_22958) {
            _23081 = _atmosphereSeaBaseline;
            _23083 = _viewPos.y;
            _23084 = _underwaterExtinctionStartDepth;
            _23087 = _underwaterExtinctionEndDepth;
            _23093 = (-0.0f - saturate(((_23081 - _23084) - _23083) / (_23087 - _23084)));
          } else {
            _23093 = -0.0f;
          }
          _23102 = (_22791 / (dot(float3(exp2(_22853 * _22856), exp2(_22854 * _22856), exp2(_22855 * _22856)), float3(0.299f, 0.587f, 0.114f)) * _22794));
          _23103 = ((((1.0f - saturate(_22927 / (_22926 * 3.1415927f))) * _22794) * (_22791 / (dot(float3(exp2(_22945 * _22853), exp2(_22945 * _22854), exp2(_22945 * _22855)), float3(0.299f, 0.587f, 0.114f)) * _22794))) * exp2(((_22975 * _22972) / _22981) * 1.442695f));
          _23104 = (exp2(((_22975 * _23032) / _22981) * 1.442695f) * (_22990 / (dot(float3(exp2(_23009 * _22853), exp2(_23009 * _22854), exp2(_23009 * _22855)), float3(0.299f, 0.587f, 0.114f)) * _22994)));
          _23105 = ((((_22990 / (dot(float3(exp2(_23052 * _22853), exp2(_23052 * _22854), exp2(_23052 * _22855)), float3(0.299f, 0.587f, 0.114f)) * _22994)) * _22994) * exp2(((_22975 * _23075) / _22981) * 1.442695f)) * exp2(((_22975 * _23093) / _22981) * 1.442695f));
          __defer_22642_23101 = true;
          break;
        }
        default: {
          __defer_22642_23107 = true;
          break;
        }
      }
      if (__defer_22642_23101) {
        if ((int)(SV_DispatchThreadID.x) == 8) {
          __defer_22642_23107 = true;
        } else {
          _23116 = _23102;
          _23117 = _23103;
          _23118 = _23104;
          _23119 = _23105;
          __defer_22642_23115 = true;
        }
      }
      if (__defer_22642_23107) {
        __3__39__0__1__g_texPrecomputedAmbientUAV[56] = float4(((_global_3[0]) * 0.049087387f), ((_global_3[1]) * 0.049087387f), ((_global_3[2]) * 0.049087387f), 0.0f);
      }
      if (__defer_22642_23115) {
        __3__39__0__1__g_texPrecomputedAmbientUAV[(int)(SV_DispatchThreadID.x)] = float4(_23116, _23117, _23118, _23119);
      }
    }
  }
}
