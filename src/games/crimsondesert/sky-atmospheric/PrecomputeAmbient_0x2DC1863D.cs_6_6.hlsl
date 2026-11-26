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


Texture2D<float4> __3__36__0__0__g_climateTex2 : register(t1, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t78, space36);

StructuredBuffer<CloudDensityVolume> __3__37__0__0__g_cloudDensityVolumes : register(t6, space37);

Texture3D<float2> __3__36__0__0__g_texCloudDensityVolumeShadow : register(t61, space36);

Texture3D<float> __3__36__0__0__g_texCloudDensityVolumeOccupancy : register(t62, space36);

Texture3D<float> __3__36__0__0__g_texCloudBase : register(t63, space36);

Texture3D<float> __3__36__0__0__g_texCloudDetail : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_texCirrus : register(t6, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleRayleigh : register(t65, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleMie : register(t66, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMulti : register(t67, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum : register(t70, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiMie : register(t71, space36);

StructuredBuffer<HeightFogDensityVolume> __3__37__0__0__g_heightFogDensityVolumes : register(t7, space37);

RWStructuredBuffer<float4> __3__39__0__1__g_texPrecomputedAmbientUAV : register(u2, space39);

RWStructuredBuffer<float4> __3__39__0__1__g_precomputedAmbientCacheUAV : register(u3, space39);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b3, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b15, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b13, space35) {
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

cbuffer __3__35__0__0__HeightFogDensityVolumeConstantBuffer : register(b25, space35) {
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
  float _5878;
  float _5985;
  float _6025;
  float _6039;
  float _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6044;
  float _6254;
  float _6273;
  float _6285;
  float _6299;
  int _6300;
  float _6454;
  float _6455;
  float _6577;
  float _6578;
  float _6579;
  float _6580;
  float _6581;
  float _6582;
  float _6583;
  float _6588;
  float _6589;
  float _6590;
  float _6591;
  float _6603;
  float _6604;
  float _6605;
  float _6606;
  float _6607;
  float _6608;
  float _6609;
  float _6634;
  float _6667;
  float _6675;
  float _6723;
  float _6728;
  float _6732;
  float _6735;
  float _6833;
  float _6834;
  float _6835;
  int _6880;
  float _6890;
  float _6891;
  int _6892;
  float _6957;
  float _6958;
  float _6962;
  float _6963;
  float _6993;
  int _7005;
  float _7006;
  float _7007;
  int _7008;
  float _7148;
  float _7149;
  bool _7179;
  float _7180;
  float _7181;
  float _7188;
  float _7189;
  int _7190;
  float _7194;
  float _7195;
  int _7196;
  float _7198;
  float _7199;
  int _7200;
  float _7235;
  float _7236;
  float _7237;
  float _7238;
  float _7239;
  float _7240;
  float _7241;
  float _7242;
  float _7243;
  int _7244;
  float _7472;
  float _7507;
  float _7508;
  float _7520;
  int _7521;
  float _7675;
  float _7676;
  float _7798;
  float _7799;
  float _7800;
  float _7801;
  float _7802;
  float _7803;
  float _7804;
  float _7809;
  float _7810;
  float _7811;
  float _7812;
  float _7824;
  float _7825;
  float _7826;
  float _7827;
  float _7828;
  float _7829;
  float _7830;
  float _7855;
  float _7888;
  float _7896;
  float _7945;
  float _7950;
  float _7954;
  float _7957;
  float _7977;
  float _7989;
  float _8202;
  float _8224;
  float _8236;
  float _8245;
  int _8246;
  float _8399;
  float _8400;
  float _8522;
  float _8523;
  float _8524;
  float _8525;
  float _8526;
  float _8527;
  float _8528;
  float _8533;
  float _8534;
  float _8535;
  float _8536;
  float _8548;
  float _8549;
  float _8550;
  float _8551;
  float _8552;
  float _8553;
  float _8554;
  float _8579;
  float _8612;
  float _8620;
  float _8670;
  float _8675;
  float _8679;
  float _8682;
  float _8861;
  float _8883;
  float _8893;
  float _8899;
  int _8900;
  float _9053;
  float _9054;
  float _9176;
  float _9177;
  float _9178;
  float _9179;
  float _9180;
  float _9181;
  float _9182;
  float _9187;
  float _9188;
  float _9189;
  float _9190;
  float _9202;
  float _9203;
  float _9204;
  float _9205;
  float _9206;
  float _9207;
  float _9208;
  float _9233;
  float _9266;
  float _9274;
  float _9324;
  float _9329;
  float _9333;
  float _9336;
  float _9343;
  float _9344;
  float _9389;
  float _9420;
  float _9433;
  float _9725;
  int _9726;
  float _9727;
  float _9728;
  float _9729;
  float _9730;
  float _9731;
  float _9732;
  float _9733;
  float _9734;
  float _9735;
  float _9736;
  float _9737;
  float _9819;
  float _9926;
  float _10022;
  float _10028;
  float _10175;
  float _10235;
  float _10276;
  float _10281;
  float _10317;
  float _10318;
  float _10319;
  float _10320;
  float _10321;
  float _10322;
  float _10428;
  float _10433;
  int _10434;
  float _10435;
  float _10436;
  float _10437;
  float _10438;
  float _10439;
  float _10440;
  float _10441;
  float _10442;
  float _10443;
  float _10444;
  float _10445;
  float _10446;
  float _10447;
  float _10488;
  float _10555;
  float _10556;
  float _10592;
  float _10644;
  float _10718;
  float _10741;
  float _10756;
  int _10799;
  float _10800;
  float _10801;
  int _10802;
  float _10942;
  float _10943;
  bool _10973;
  float _10974;
  float _10975;
  float _10982;
  float _10983;
  int _10984;
  float _10988;
  float _10989;
  int _10990;
  float _10992;
  float _10993;
  int _10994;
  int _11009;
  float _11010;
  float _11011;
  int _11012;
  float _11114;
  float _11115;
  int _11116;
  float _11120;
  float _11121;
  int _11122;
  float _11124;
  float _11125;
  int _11126;
  float _11137;
  float _11138;
  float _11139;
  float _11140;
  float _11141;
  float _11142;
  float _11143;
  float _11144;
  float _11145;
  float _11146;
  int _11147;
  int _11148;
  float _11149;
  int _11150;
  float _11151;
  float _11152;
  float _11153;
  float _11154;
  float _11354;
  float _11366;
  float _11382;
  int _11383;
  float _11538;
  float _11539;
  float _11661;
  float _11662;
  float _11663;
  float _11664;
  float _11665;
  float _11666;
  float _11667;
  float _11672;
  float _11673;
  float _11674;
  float _11675;
  float _11687;
  float _11688;
  float _11689;
  float _11690;
  float _11691;
  float _11692;
  float _11693;
  float _11718;
  float _11751;
  float _11759;
  float _11777;
  float _11781;
  float _11784;
  bool _11814;
  float _11888;
  float _11927;
  float _11941;
  float _11942;
  float _11943;
  float _11944;
  float _11945;
  float _11946;
  float _12146;
  float _12165;
  float _12175;
  float _12184;
  float _12185;
  float _12186;
  float _12187;
  int _12188;
  float _12346;
  float _12347;
  float _12469;
  float _12470;
  float _12471;
  float _12472;
  float _12473;
  float _12474;
  float _12475;
  float _12480;
  float _12481;
  float _12482;
  float _12483;
  float _12495;
  float _12496;
  float _12497;
  float _12498;
  float _12499;
  float _12500;
  float _12501;
  float _12526;
  float _12559;
  float _12567;
  float _12615;
  float _12626;
  float _12627;
  float _12628;
  float _12629;
  float _12633;
  float _12634;
  float _12635;
  float _12636;
  float _12644;
  float _12645;
  float _12646;
  float _12649;
  float _12650;
  float _12651;
  float _12652;
  float _12667;
  float _12668;
  float _12669;
  float _12736;
  float _12737;
  float _12738;
  float _12739;
  float _12740;
  float _12741;
  float _12742;
  float _12743;
  int _12744;
  float _12845;
  float _12855;
  float _12875;
  float _12876;
  float _12877;
  float _12878;
  float _12879;
  float _12880;
  float _12881;
  float _12882;
  float _12886;
  float _12887;
  float _12888;
  float _12889;
  float _12890;
  float _12891;
  float _12892;
  float _12893;
  float _12906;
  float _12907;
  float _12908;
  float _12909;
  float _12910;
  float _12911;
  float _12912;
  float _12913;
  float _12982;
  float _12983;
  float _12984;
  float _13027;
  float _13028;
  float _13029;
  int _13073;
  float _13083;
  float _13084;
  int _13085;
  float _13150;
  float _13151;
  float _13155;
  float _13156;
  float _13186;
  int _13198;
  float _13199;
  float _13200;
  int _13201;
  float _13341;
  float _13342;
  bool _13372;
  float _13373;
  float _13374;
  float _13381;
  float _13382;
  int _13383;
  float _13387;
  float _13388;
  int _13389;
  float _13391;
  float _13392;
  int _13393;
  float _13406;
  float _13407;
  float _13408;
  float _13409;
  float _13410;
  float _13411;
  float _13412;
  float _13413;
  float _13414;
  int _13415;
  float _13643;
  float _13678;
  float _13679;
  float _13691;
  int _13692;
  float _13846;
  float _13847;
  float _13969;
  float _13970;
  float _13971;
  float _13972;
  float _13973;
  float _13974;
  float _13975;
  float _13980;
  float _13981;
  float _13982;
  float _13983;
  float _13995;
  float _13996;
  float _13997;
  float _13998;
  float _13999;
  float _14000;
  float _14001;
  float _14026;
  float _14059;
  float _14067;
  float _14116;
  float _14121;
  float _14125;
  float _14128;
  float _14148;
  float _14160;
  float _14373;
  float _14395;
  float _14407;
  float _14416;
  int _14417;
  float _14570;
  float _14571;
  float _14693;
  float _14694;
  float _14695;
  float _14696;
  float _14697;
  float _14698;
  float _14699;
  float _14704;
  float _14705;
  float _14706;
  float _14707;
  float _14719;
  float _14720;
  float _14721;
  float _14722;
  float _14723;
  float _14724;
  float _14725;
  float _14750;
  float _14783;
  float _14791;
  float _14841;
  float _14846;
  float _14850;
  float _14853;
  float _15032;
  float _15054;
  float _15064;
  float _15070;
  int _15071;
  float _15224;
  float _15225;
  float _15347;
  float _15348;
  float _15349;
  float _15350;
  float _15351;
  float _15352;
  float _15353;
  float _15358;
  float _15359;
  float _15360;
  float _15361;
  float _15373;
  float _15374;
  float _15375;
  float _15376;
  float _15377;
  float _15378;
  float _15379;
  float _15404;
  float _15437;
  float _15445;
  float _15495;
  float _15500;
  float _15504;
  float _15507;
  float _15514;
  float _15515;
  float _15560;
  float _15591;
  float _15615;
  float _15616;
  float _15617;
  float _15629;
  float _15630;
  float _15631;
  float _15644;
  float _15645;
  float _15646;
  float _16046;
  float _16047;
  float _16048;
  float _16049;
  float _16050;
  float _16051;
  float _16065;
  float _16066;
  float _16067;
  float _16068;
  int _16069;
  int _16070;
  float _16071;
  int _16072;
  int _16073;
  float _16074;
  float _16075;
  float _16076;
  float _16077;
  float _16078;
  float _16079;
  float _16080;
  float _16081;
  float _16082;
  float _16083;
  float _16109;
  float _16121;
  float _16170;
  float _16277;
  float _16317;
  float _16331;
  float _16332;
  float _16333;
  float _16334;
  float _16335;
  float _16336;
  float _16546;
  float _16565;
  float _16577;
  float _16591;
  int _16592;
  float _16746;
  float _16747;
  float _16869;
  float _16870;
  float _16871;
  float _16872;
  float _16873;
  float _16874;
  float _16875;
  float _16880;
  float _16881;
  float _16882;
  float _16883;
  float _16895;
  float _16896;
  float _16897;
  float _16898;
  float _16899;
  float _16900;
  float _16901;
  float _16926;
  float _16959;
  float _16967;
  float _17015;
  float _17020;
  float _17024;
  float _17027;
  float _17125;
  float _17126;
  float _17127;
  int _17172;
  float _17182;
  float _17183;
  int _17184;
  float _17249;
  float _17250;
  float _17254;
  float _17255;
  float _17285;
  int _17297;
  float _17298;
  float _17299;
  int _17300;
  float _17440;
  float _17441;
  bool _17471;
  float _17472;
  float _17473;
  float _17480;
  float _17481;
  int _17482;
  float _17486;
  float _17487;
  int _17488;
  float _17490;
  float _17491;
  int _17492;
  float _17517;
  float _17518;
  float _17519;
  float _17520;
  float _17521;
  float _17522;
  float _17523;
  float _17524;
  float _17525;
  int _17526;
  float _17754;
  float _17789;
  float _17790;
  float _17802;
  int _17803;
  float _17957;
  float _17958;
  float _18080;
  float _18081;
  float _18082;
  float _18083;
  float _18084;
  float _18085;
  float _18086;
  float _18091;
  float _18092;
  float _18093;
  float _18094;
  float _18106;
  float _18107;
  float _18108;
  float _18109;
  float _18110;
  float _18111;
  float _18112;
  float _18137;
  float _18170;
  float _18178;
  float _18227;
  float _18232;
  float _18236;
  float _18239;
  float _18259;
  float _18271;
  float _18484;
  float _18506;
  float _18518;
  float _18527;
  int _18528;
  float _18681;
  float _18682;
  float _18804;
  float _18805;
  float _18806;
  float _18807;
  float _18808;
  float _18809;
  float _18810;
  float _18815;
  float _18816;
  float _18817;
  float _18818;
  float _18830;
  float _18831;
  float _18832;
  float _18833;
  float _18834;
  float _18835;
  float _18836;
  float _18861;
  float _18894;
  float _18902;
  float _18952;
  float _18957;
  float _18961;
  float _18964;
  float _19143;
  float _19165;
  float _19175;
  float _19181;
  int _19182;
  float _19335;
  float _19336;
  float _19458;
  float _19459;
  float _19460;
  float _19461;
  float _19462;
  float _19463;
  float _19464;
  float _19469;
  float _19470;
  float _19471;
  float _19472;
  float _19484;
  float _19485;
  float _19486;
  float _19487;
  float _19488;
  float _19489;
  float _19490;
  float _19515;
  float _19548;
  float _19556;
  float _19606;
  float _19611;
  float _19615;
  float _19618;
  float _19625;
  float _19626;
  float _19671;
  float _19702;
  float _19715;
  float _20007;
  float _20008;
  float _20009;
  float _20010;
  float _20011;
  float _20012;
  float _20013;
  float _20014;
  float _20015;
  float _20016;
  float _20017;
  float _20098;
  float _20205;
  float _20301;
  float _20307;
  float _20454;
  float _20514;
  float _20555;
  float _20560;
  float _20596;
  float _20597;
  float _20598;
  float _20599;
  float _20600;
  float _20601;
  float _20706;
  float _20713;
  float _20714;
  float _20715;
  float _22381;
  float _22382;
  float _22383;
  float _22416;
  float _22417;
  float _22418;
  float _22492;
  float _22590;
  float _22591;
  float _22606;
  float _22636;
  float _22670;
  float _22696;
  float _22713;
  float _22739;
  float _22757;
  float _22766;
  float _22767;
  float _22768;
  float _22769;
  float _22780;
  float _22781;
  float _22782;
  float _22783;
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
  float4 _5854;
  float _5863;
  float _5866;
  float _5870;
  float _5879;
  float _5880;
  float _5882;
  float _5883;
  float _5908;
  int _5911;
  float _5920;
  float _5923;
  float _5924;
  float _5925;
  float _5927;
  float _5928;
  float _5930;
  float _5931;
  float _5932;
  float _5933;
  float _5934;
  float _5937;
  float _5939;
  float _5940;
  float _5941;
  float _5944;
  float _5947;
  float _5955;
  float _5962;
  bool _5963;
  float _5987;
  float4 _5995;
  float _6000;
  float _6001;
  float _6002;
  float4 _6031;
  float _6046;
  float _6047;
  float _6048;
  float _6050;
  float _6051;
  float _6052;
  float _6053;
  float _6054;
  float _6056;
  float _6058;
  float _6063;
  float _6064;
  float _6066;
  float _6067;
  float _6068;
  float _6069;
  float _6072;
  float _6073;
  float _6075;
  float _6079;
  float _6080;
  float _6082;
  float _6084;
  float _6085;
  float _6086;
  float _6087;
  float _6088;
  float _6089;
  float _6091;
  float _6092;
  float _6099;
  float _6106;
  float _6111;
  float _6113;
  float _6114;
  float _6115;
  float _6119;
  float _6120;
  float _6121;
  float _6123;
  float _6124;
  float _6125;
  float _6126;
  float _6127;
  float _6134;
  float _6135;
  float _6138;
  float _6141;
  float _6155;
  float _6157;
  float _6161;
  float _6162;
  float _6163;
  float _6173;
  float _6180;
  float _6185;
  float _6187;
  float _6188;
  float _6193;
  float _6202;
  float _6204;
  float _6205;
  float _6206;
  float _6208;
  float _6212;
  float _6213;
  float _6214;
  float _6222;
  float _6229;
  float _6230;
  float _6231;
  float _6255;
  float _6262;
  float _6274;
  float _6277;
  int _6288;
  int _6290;
  int _6295;
  bool _6297;
  float _6309;
  float _6310;
  float _6311;
  float _6313;
  float _6314;
  float _6315;
  float _6317;
  float _6318;
  float _6319;
  float _6321;
  float _6322;
  float _6323;
  float _6327;
  float _6331;
  float _6335;
  float _6337;
  float _6343;
  float _6347;
  float _6350;
  float _6353;
  float _6358;
  float _6387;
  float _6388;
  float _6389;
  float _6391;
  float _6392;
  float _6393;
  float _6394;
  float _6396;
  float _6397;
  float _6398;
  float _6399;
  int _6401;
  int _6402;
  float _6404;
  float _6405;
  float _6406;
  float _6407;
  float _6409;
  float _6410;
  float _6411;
  float _6412;
  float _6414;
  float _6415;
  float _6416;
  float _6417;
  float _6419;
  float _6420;
  float _6421;
  float _6423;
  float _6424;
  float _6425;
  float _6426;
  float _6432;
  float _6456;
  float _6457;
  float _6465;
  float _6470;
  float _6474;
  float _6475;
  bool _6476;
  bool _6477;
  float _6481;
  float _6487;
  float _6490;
  float _6492;
  bool _6495;
  bool _6496;
  bool _6497;
  bool _6498;
  float _6508;
  float _6509;
  float _6520;
  float _6522;
  float _6523;
  float _6524;
  float _6529;
  float _6538;
  float _6541;
  float _6542;
  float _6543;
  float _6554;
  float _6556;
  float _6560;
  float _6567;
  float _6568;
  float _6569;
  float _6572;
  float _6575;
  float _6592;
  float _6593;
  float _6594;
  float _6612;
  float _6616;
  float _6639;
  bool _6642;
  bool _6643;
  bool _6644;
  bool _6645;
  float _6677;
  float _6683;
  float _6688;
  float _6695;
  float _6699;
  int _6729;
  float _6738;
  float _6739;
  float _6742;
  float _6746;
  float _6748;
  float _6749;
  float _6750;
  float _6751;
  float _6752;
  float _6753;
  float _6774;
  float _6780;
  float _6782;
  float _6787;
  float _6790;
  float _6795;
  float _6799;
  float _6800;
  float _6802;
  bool _6805;
  float _6806;
  float _6807;
  float _6808;
  bool _6809;
  float _6818;
  float _6821;
  float _6827;
  float _6848;
  float _6849;
  float _6850;
  float _6855;
  float _6857;
  float _6859;
  float _6865;
  float _6868;
  float _6869;
  float _6873;
  int _6884;
  float _6901;
  float _6902;
  float _6903;
  float _6905;
  float _6906;
  float _6907;
  float _6909;
  float _6910;
  float _6911;
  float _6913;
  float _6914;
  float _6915;
  float _6919;
  float _6923;
  float _6927;
  float2 _6951;
  int _6959;
  float _6972;
  float _6978;
  float _7013;
  float _7014;
  float _7015;
  float _7017;
  float _7018;
  float _7019;
  float _7021;
  float _7022;
  float _7023;
  float _7025;
  float _7026;
  float _7027;
  float _7031;
  float _7035;
  float _7039;
  float _7042;
  float _7045;
  float _7048;
  float _7049;
  float _7055;
  float _7061;
  float _7076;
  float _7077;
  float _7078;
  float _7082;
  float _7083;
  float _7084;
  float _7088;
  float _7089;
  float _7090;
  float _7101;
  float _7102;
  float _7106;
  float _7107;
  float _7109;
  int _7111;
  float _7114;
  float _7115;
  float _7120;
  float _7125;
  float _7126;
  float _7127;
  float _7129;
  float _7150;
  float _7153;
  float _7154;
  float _7155;
  float _7158;
  float _7163;
  float _7166;
  float _7169;
  float _7173;
  float _7176;
  int _7191;
  float _7201;
  float _7205;
  int _7213;
  int _7214;
  float _7217;
  float _7218;
  float _7219;
  float _7220;
  float _7225;
  float _7226;
  int _7248;
  float _7249;
  float _7253;
  float _7257;
  float _7258;
  float _7259;
  float _7261;
  float _7262;
  float _7263;
  float _7264;
  float _7268;
  float _7270;
  float _7274;
  float _7278;
  float _7279;
  bool _7280;
  float _7294;
  float _7296;
  float _7298;
  float _7299;
  float _7300;
  float _7301;
  float _7302;
  float _7303;
  float _7304;
  float _7310;
  float _7317;
  float _7323;
  float _7325;
  float _7326;
  float _7327;
  float _7331;
  float _7332;
  float _7333;
  float _7335;
  float _7336;
  float _7338;
  float _7339;
  float _7340;
  float _7341;
  float _7342;
  float _7349;
  float _7350;
  float _7353;
  float _7356;
  float _7370;
  float _7372;
  float _7376;
  float _7377;
  float _7379;
  float _7389;
  float _7396;
  float _7401;
  float _7403;
  float _7404;
  float _7409;
  float _7418;
  float _7420;
  float _7421;
  float _7422;
  float _7424;
  float _7428;
  float _7429;
  float _7430;
  float _7438;
  float _7446;
  float _7447;
  float _7448;
  float _7449;
  float _7475;
  float _7476;
  float _7481;
  float _7486;
  float _7491;
  int _7510;
  int _7512;
  int _7516;
  bool _7518;
  float _7530;
  float _7531;
  float _7532;
  float _7534;
  float _7535;
  float _7536;
  float _7538;
  float _7539;
  float _7540;
  float _7542;
  float _7543;
  float _7544;
  float _7548;
  float _7552;
  float _7556;
  float _7558;
  float _7564;
  float _7568;
  float _7571;
  float _7574;
  float _7579;
  float _7608;
  float _7609;
  float _7610;
  float _7612;
  float _7613;
  float _7614;
  float _7615;
  float _7617;
  float _7618;
  float _7619;
  float _7620;
  int _7622;
  int _7623;
  float _7625;
  float _7626;
  float _7627;
  float _7628;
  float _7630;
  float _7631;
  float _7632;
  float _7633;
  float _7635;
  float _7636;
  float _7637;
  float _7638;
  float _7640;
  float _7641;
  float _7642;
  float _7644;
  float _7645;
  float _7646;
  float _7647;
  float _7653;
  float _7677;
  float _7678;
  float _7686;
  float _7691;
  float _7695;
  float _7696;
  bool _7697;
  bool _7698;
  float _7702;
  float _7708;
  float _7711;
  float _7713;
  bool _7716;
  bool _7717;
  bool _7718;
  bool _7719;
  float _7729;
  float _7730;
  float _7741;
  float _7743;
  float _7744;
  float _7745;
  float _7750;
  float _7759;
  float _7762;
  float _7763;
  float _7764;
  float _7775;
  float _7777;
  float _7781;
  float _7788;
  float _7789;
  float _7790;
  float _7793;
  float _7796;
  float _7813;
  float _7814;
  float _7815;
  float _7833;
  float _7837;
  float _7860;
  bool _7863;
  bool _7864;
  bool _7865;
  bool _7866;
  float _7898;
  float _7904;
  float _7909;
  float _7917;
  float _7921;
  int _7951;
  float _7959;
  float _7963;
  float _7964;
  float _7978;
  float _7979;
  float _7980;
  float _7981;
  float _7982;
  float _7983;
  float _7984;
  float _7985;
  int _7986;
  float _7991;
  int _7995;
  float _7999;
  float _8000;
  float4 _8008;
  int _8012;
  float _8013;
  float _8014;
  float _8015;
  float _8016;
  float _8020;
  float _8025;
  float _8027;
  float _8029;
  float _8030;
  float _8031;
  float _8032;
  float _8033;
  float _8034;
  float _8035;
  float _8036;
  float _8038;
  float _8044;
  float _8050;
  float _8056;
  float _8058;
  float _8059;
  float _8060;
  float _8064;
  float _8065;
  float _8066;
  float _8068;
  float _8069;
  float _8070;
  float _8071;
  float _8072;
  float _8073;
  float _8074;
  float _8081;
  float _8082;
  float _8085;
  float _8088;
  float _8102;
  float _8104;
  float _8108;
  float _8109;
  float _8111;
  float _8121;
  float _8128;
  float _8133;
  float _8135;
  float _8136;
  float _8141;
  float _8150;
  float _8152;
  float _8153;
  float _8154;
  float _8156;
  float _8160;
  float _8161;
  float _8162;
  float _8170;
  float _8177;
  float _8178;
  float _8179;
  float _8205;
  float _8206;
  float _8213;
  float _8225;
  bool _8226;
  float _8228;
  int _8238;
  bool _8240;
  bool _8243;
  float _8254;
  float _8255;
  float _8256;
  float _8258;
  float _8259;
  float _8260;
  float _8262;
  float _8263;
  float _8264;
  float _8266;
  float _8267;
  float _8268;
  float _8272;
  float _8276;
  float _8280;
  float _8282;
  float _8288;
  float _8292;
  float _8295;
  float _8298;
  float _8303;
  float _8332;
  float _8333;
  float _8334;
  float _8336;
  float _8337;
  float _8338;
  float _8339;
  float _8341;
  float _8342;
  float _8343;
  float _8344;
  int _8346;
  int _8347;
  float _8349;
  float _8350;
  float _8351;
  float _8352;
  float _8354;
  float _8355;
  float _8356;
  float _8357;
  float _8359;
  float _8360;
  float _8361;
  float _8362;
  float _8364;
  float _8365;
  float _8366;
  float _8368;
  float _8369;
  float _8370;
  float _8371;
  float _8377;
  float _8401;
  float _8402;
  float _8410;
  float _8415;
  float _8419;
  float _8420;
  bool _8421;
  bool _8422;
  float _8426;
  float _8432;
  float _8435;
  float _8437;
  bool _8440;
  bool _8441;
  bool _8442;
  bool _8443;
  float _8453;
  float _8454;
  float _8465;
  float _8467;
  float _8468;
  float _8469;
  float _8474;
  float _8483;
  float _8486;
  float _8487;
  float _8488;
  float _8499;
  float _8501;
  float _8505;
  float _8512;
  float _8513;
  float _8514;
  float _8517;
  float _8520;
  float _8537;
  float _8538;
  float _8539;
  float _8557;
  float _8561;
  float _8584;
  bool _8587;
  bool _8588;
  bool _8589;
  bool _8590;
  float _8622;
  float _8628;
  float _8633;
  float _8642;
  float _8646;
  int _8676;
  float _8685;
  float _8686;
  float _8687;
  float _8691;
  float _8696;
  float _8703;
  float _8709;
  float _8715;
  float _8717;
  float _8718;
  float _8719;
  float _8723;
  float _8724;
  float _8725;
  float _8727;
  float _8728;
  float _8729;
  float _8730;
  float _8731;
  float _8732;
  float _8733;
  float _8740;
  float _8741;
  float _8744;
  float _8747;
  float _8761;
  float _8763;
  float _8767;
  float _8768;
  float _8770;
  float _8780;
  float _8787;
  float _8792;
  float _8794;
  float _8795;
  float _8800;
  float _8809;
  float _8811;
  float _8812;
  float _8813;
  float _8815;
  float _8819;
  float _8820;
  float _8821;
  float _8829;
  float _8836;
  float _8837;
  float _8838;
  float _8864;
  float _8865;
  float _8872;
  float _8885;
  bool _8897;
  float _8908;
  float _8909;
  float _8910;
  float _8912;
  float _8913;
  float _8914;
  float _8916;
  float _8917;
  float _8918;
  float _8920;
  float _8921;
  float _8922;
  float _8926;
  float _8930;
  float _8934;
  float _8936;
  float _8942;
  float _8946;
  float _8949;
  float _8952;
  float _8957;
  float _8986;
  float _8987;
  float _8988;
  float _8990;
  float _8991;
  float _8992;
  float _8993;
  float _8995;
  float _8996;
  float _8997;
  float _8998;
  int _9000;
  int _9001;
  float _9003;
  float _9004;
  float _9005;
  float _9006;
  float _9008;
  float _9009;
  float _9010;
  float _9011;
  float _9013;
  float _9014;
  float _9015;
  float _9016;
  float _9018;
  float _9019;
  float _9020;
  float _9022;
  float _9023;
  float _9024;
  float _9025;
  float _9031;
  float _9055;
  float _9056;
  float _9064;
  float _9069;
  float _9073;
  float _9074;
  bool _9075;
  bool _9076;
  float _9080;
  float _9086;
  float _9089;
  float _9091;
  bool _9094;
  bool _9095;
  bool _9096;
  bool _9097;
  float _9107;
  float _9108;
  float _9119;
  float _9121;
  float _9122;
  float _9123;
  float _9128;
  float _9137;
  float _9140;
  float _9141;
  float _9142;
  float _9153;
  float _9155;
  float _9159;
  float _9166;
  float _9167;
  float _9168;
  float _9171;
  float _9174;
  float _9191;
  float _9192;
  float _9193;
  float _9211;
  float _9215;
  float _9238;
  bool _9241;
  bool _9242;
  bool _9243;
  bool _9244;
  float _9276;
  float _9282;
  float _9287;
  float _9296;
  float _9300;
  int _9330;
  float _9345;
  float _9346;
  float _9349;
  float _9357;
  float _9359;
  float _9366;
  float _9391;
  float2 _9394;
  float _9397;
  float2 _9421;
  float _9425;
  float _9426;
  float _9427;
  float _9442;
  float _9443;
  float _9444;
  float _9445;
  float _9446;
  float _9447;
  int _9451;
  float _9454;
  float _9457;
  float _9459;
  float _9463;
  float _9464;
  float _9466;
  float _9467;
  float _9470;
  float _9475;
  float _9476;
  float _9477;
  float _9478;
  float _9479;
  float _9481;
  float _9483;
  float _9486;
  float _9492;
  float _9493;
  float _9494;
  float _9510;
  float _9517;
  float _9521;
  float _9523;
  float _9524;
  float _9528;
  float _9530;
  float _9536;
  float _9543;
  float _9551;
  float _9560;
  float _9561;
  float _9562;
  float _9575;
  float _9576;
  float _9577;
  float _9578;
  float _9579;
  float _9580;
  float _9581;
  float _9582;
  float _9604;
  float _9608;
  float _9617;
  float _9618;
  float _9619;
  float _9632;
  float _9633;
  float _9634;
  float _9635;
  float _9639;
  float _9640;
  float _9654;
  float _9655;
  float _9656;
  float _9657;
  float _9660;
  float _9665;
  float _9671;
  float _9678;
  float _9679;
  float _9680;
  float _9684;
  float _9744;
  float _9745;
  float _9747;
  float _9749;
  float _9753;
  float _9754;
  float _9756;
  float _9757;
  float _9758;
  float _9760;
  float _9761;
  float _9762;
  float _9768;
  float _9769;
  float _9770;
  float _9771;
  float _9774;
  float _9776;
  float _9778;
  float _9779;
  float _9781;
  float _9783;
  float _9789;
  float _9790;
  float _9796;
  bool _9797;
  float _9821;
  float _9826;
  float4 _9829;
  float4 _9834;
  float _9839;
  float _9841;
  float _9842;
  float _9846;
  float _9852;
  float _9853;
  float _9860;
  float _9861;
  float4 _9866;
  float4 _9871;
  float _9875;
  float _9881;
  float _9882;
  float _9883;
  float _9884;
  float _9887;
  float _9890;
  float _9897;
  float _9903;
  bool _9904;
  float _9928;
  float _9933;
  float4 _9934;
  float4 _9938;
  float4 _9948;
  float4 _9952;
  float _9965;
  float _9966;
  float _9967;
  float _9968;
  float _9969;
  float _9970;
  float _9976;
  float _9977;
  float _9978;
  float _9983;
  float _9984;
  float _9986;
  float _9987;
  float _9988;
  float _9989;
  float _9990;
  float _10011;
  float _10012;
  float _10013;
  float _10014;
  float _10015;
  float _10016;
  bool _10017;
  bool _10023;
  float _10059;
  float _10065;
  float _10072;
  float _10077;
  float _10084;
  float _10085;
  float _10086;
  float _10089;
  int _10091;
  float _10103;
  float _10104;
  float _10109;
  float _10110;
  float _10111;
  float _10115;
  float _10118;
  float _10121;
  float _10149;
  float _10150;
  float _10151;
  float _10153;
  float _10180;
  float4 _10181;
  float4 _10185;
  float _10190;
  float _10191;
  float _10201;
  float4 _10205;
  float4 _10209;
  float _10240;
  float4 _10241;
  float4 _10245;
  float4 _10255;
  float4 _10259;
  float _10284;
  float _10285;
  int _10325;
  float _10338;
  float _10339;
  float _10345;
  float _10350;
  float _10351;
  float _10356;
  float _10367;
  float _10368;
  float _10369;
  float _10388;
  float _10389;
  float _10390;
  float _10407;
  float _10409;
  float _10419;
  uint _10448;
  float _10457;
  float _10461;
  float _10463;
  float _10464;
  float _10466;
  float _10468;
  float _10469;
  float _10471;
  float _10472;
  float _10474;
  float _10475;
  float _10478;
  float _10480;
  float _10492;
  float _10494;
  float _10496;
  float _10497;
  float _10498;
  float _10500;
  float _10501;
  float _10502;
  float _10506;
  float _10507;
  float _10509;
  float _10510;
  float _10520;
  float _10521;
  float _10526;
  float _10529;
  float _10535;
  float _10543;
  float _10560;
  float _10561;
  float _10564;
  float _10572;
  float _10579;
  bool _10580;
  float _10594;
  int _10600;
  float _10613;
  float _10617;
  float _10618;
  float _10619;
  float _10620;
  float _10632;
  bool _10633;
  float _10635;
  float _10637;
  float _10639;
  float _10646;
  float _10648;
  float _10651;
  float _10653;
  float _10654;
  float _10660;
  float _10661;
  float _10663;
  float _10664;
  float _10671;
  float _10672;
  float _10680;
  float _10681;
  float _10682;
  float _10683;
  float _10689;
  float _10690;
  float _10697;
  float _10699;
  float _10701;
  float _10703;
  float _10704;
  float _10706;
  float _10721;
  float _10732;
  float _10734;
  float _10736;
  float _10747;
  float _10749;
  float _10751;
  float _10763;
  float _10764;
  float _10766;
  float _10767;
  float _10774;
  float _10782;
  float _10783;
  int _10786;
  int _10790;
  float _10807;
  float _10808;
  float _10809;
  float _10811;
  float _10812;
  float _10813;
  float _10815;
  float _10816;
  float _10817;
  float _10819;
  float _10820;
  float _10821;
  float _10825;
  float _10829;
  float _10833;
  float _10836;
  float _10839;
  float _10842;
  float _10843;
  float _10849;
  float _10855;
  float _10870;
  float _10871;
  float _10872;
  float _10876;
  float _10877;
  float _10878;
  float _10882;
  float _10883;
  float _10884;
  float _10895;
  float _10896;
  float _10900;
  float _10901;
  float _10903;
  int _10905;
  float _10908;
  float _10909;
  float _10914;
  float _10919;
  float _10920;
  float _10921;
  float _10923;
  float _10944;
  float _10947;
  float _10948;
  float _10949;
  float _10952;
  float _10957;
  float _10960;
  float _10963;
  float _10967;
  float _10970;
  int _10985;
  int _10996;
  int _11000;
  float _11017;
  float _11018;
  float _11019;
  float _11021;
  float _11022;
  float _11023;
  float _11025;
  float _11026;
  float _11027;
  float _11029;
  float _11030;
  float _11031;
  float _11035;
  float _11039;
  float _11043;
  float _11046;
  float _11049;
  float _11052;
  float _11053;
  float _11059;
  float _11065;
  float _11080;
  float _11081;
  float _11082;
  float _11086;
  float _11087;
  float _11088;
  float _11092;
  float _11093;
  float _11094;
  float _11105;
  float _11106;
  int _11117;
  float _11132;
  float _11156;
  float _11166;
  float _11167;
  float _11169;
  float _11171;
  float _11173;
  float _11174;
  float _11178;
  float _11179;
  float _11180;
  int _11182;
  int _11183;
  float _11186;
  float _11187;
  float _11189;
  float _11190;
  float _11195;
  float _11196;
  float4 _11202;
  int _11209;
  int _11213;
  int _11217;
  float _11221;
  float _11222;
  float _11223;
  float _11225;
  float _11226;
  float _11227;
  float _11228;
  float _11232;
  float _11234;
  float _11239;
  float _11241;
  float _11242;
  float _11243;
  float _11244;
  float _11245;
  float _11247;
  float _11249;
  float _11251;
  float _11260;
  float _11266;
  float _11272;
  float _11274;
  float _11275;
  float _11276;
  float _11281;
  float _11283;
  float _11285;
  float _11286;
  float _11287;
  float _11288;
  float _11290;
  float _11317;
  float _11319;
  float _11323;
  float _11324;
  float _11326;
  float _11336;
  float _11343;
  float _11355;
  bool _11356;
  float _11358;
  int _11369;
  int _11371;
  bool _11372;
  int _11376;
  bool _11378;
  float _11392;
  float _11393;
  float _11394;
  float _11396;
  float _11397;
  float _11398;
  float _11400;
  float _11401;
  float _11402;
  float _11404;
  float _11405;
  float _11406;
  float _11410;
  float _11414;
  float _11418;
  float _11420;
  float _11426;
  float _11430;
  float _11433;
  float _11436;
  float _11441;
  float _11470;
  float _11475;
  float _11476;
  float _11478;
  float _11479;
  float _11480;
  float _11481;
  float _11483;
  float _11484;
  int _11486;
  int _11487;
  float _11489;
  float _11490;
  float _11491;
  float _11492;
  float _11494;
  float _11495;
  float _11496;
  float _11497;
  float _11499;
  float _11500;
  float _11501;
  float _11503;
  float _11504;
  float _11505;
  float _11507;
  float _11508;
  float _11509;
  float _11510;
  float _11516;
  float _11540;
  float _11541;
  float _11549;
  float _11554;
  float _11558;
  float _11559;
  bool _11560;
  bool _11561;
  float _11565;
  float _11571;
  float _11574;
  float _11576;
  bool _11579;
  bool _11580;
  bool _11581;
  bool _11582;
  float _11592;
  float _11593;
  float _11604;
  float _11606;
  float _11607;
  float _11608;
  float _11613;
  float _11622;
  float _11625;
  float _11626;
  float _11627;
  float _11638;
  float _11640;
  float _11644;
  float _11651;
  float _11652;
  float _11653;
  float _11656;
  float _11659;
  float _11676;
  float _11677;
  float _11678;
  float _11696;
  float _11700;
  float _11723;
  bool _11726;
  bool _11727;
  bool _11728;
  bool _11729;
  float _11761;
  float _11767;
  int _11778;
  bool _11787;
  bool _11793;
  int _11795;
  uint _11798;
  float _11800;
  float _11827;
  float _11828;
  float _11830;
  float _11831;
  float _11833;
  float _11834;
  float _11835;
  float _11836;
  float _11837;
  float _11840;
  float _11842;
  float _11843;
  float _11844;
  float _11847;
  float _11850;
  float _11858;
  float _11865;
  bool _11866;
  float _11890;
  float4 _11897;
  float _11902;
  float _11903;
  float _11904;
  float4 _11933;
  float _11948;
  float _11949;
  float _11950;
  float _11952;
  float _11953;
  float _11954;
  float _11955;
  float _11956;
  float _11958;
  float _11960;
  float _11965;
  float _11966;
  float _11967;
  float _11968;
  float _11971;
  float _11972;
  float _11976;
  float _11977;
  float _11979;
  float _11980;
  float _11981;
  float _11982;
  float _11988;
  float _11994;
  float _12000;
  float _12002;
  float _12003;
  float _12004;
  float _12008;
  float _12009;
  float _12010;
  float _12012;
  float _12013;
  float _12014;
  float _12015;
  float _12016;
  float _12017;
  float _12018;
  float _12025;
  float _12026;
  float _12029;
  float _12032;
  float _12046;
  float _12048;
  float _12052;
  float _12053;
  float _12055;
  float _12065;
  float _12072;
  float _12077;
  float _12079;
  float _12080;
  float _12085;
  float _12094;
  float _12096;
  float _12097;
  float _12098;
  float _12100;
  float _12104;
  float _12105;
  float _12106;
  float _12114;
  float _12121;
  float _12122;
  float _12123;
  float _12147;
  float _12154;
  float _12167;
  float _12176;
  int _12180;
  bool _12182;
  float _12197;
  float _12198;
  float _12199;
  float _12201;
  float _12202;
  float _12203;
  float _12205;
  float _12206;
  float _12207;
  float _12209;
  float _12210;
  float _12211;
  float _12215;
  float _12219;
  float _12223;
  float _12225;
  float _12231;
  float _12235;
  float _12238;
  float _12241;
  float _12246;
  float _12275;
  float _12276;
  float _12277;
  float _12279;
  float _12280;
  float _12281;
  float _12282;
  float _12284;
  float _12285;
  float _12286;
  float _12287;
  int _12289;
  int _12290;
  float _12292;
  float _12293;
  float _12294;
  float _12295;
  float _12297;
  float _12298;
  float _12299;
  float _12300;
  float _12302;
  float _12303;
  float _12304;
  float _12305;
  float _12307;
  float _12308;
  float _12309;
  float _12311;
  float _12312;
  float _12313;
  float _12314;
  float _12316;
  float _12317;
  float _12318;
  float _12324;
  float _12348;
  float _12349;
  float _12357;
  float _12362;
  float _12366;
  float _12367;
  bool _12368;
  bool _12369;
  float _12373;
  float _12379;
  float _12382;
  float _12384;
  bool _12387;
  bool _12388;
  bool _12389;
  bool _12390;
  float _12400;
  float _12401;
  float _12412;
  float _12414;
  float _12415;
  float _12416;
  float _12421;
  float _12430;
  float _12433;
  float _12434;
  float _12435;
  float _12446;
  float _12448;
  float _12452;
  float _12459;
  float _12460;
  float _12461;
  float _12464;
  float _12467;
  float _12484;
  float _12485;
  float _12486;
  float _12504;
  float _12508;
  float _12531;
  bool _12534;
  bool _12535;
  bool _12536;
  bool _12537;
  float _12569;
  float _12575;
  float _12580;
  float _12587;
  float _12591;
  float _12617;
  int _12630;
  float _12639;
  float _12653;
  float _12662;
  float _12670;
  float _12671;
  float _12672;
  float _12675;
  float _12679;
  float _12681;
  float _12682;
  float _12683;
  float _12684;
  float _12685;
  float _12686;
  float _12687;
  float _12688;
  float _12690;
  float _12691;
  float _12714;
  float _12720;
  float _12722;
  int _12728;
  int _12730;
  float _12753;
  float _12754;
  float _12755;
  float _12757;
  float _12758;
  float _12759;
  float _12761;
  float _12762;
  float _12763;
  float _12765;
  float _12766;
  float _12767;
  float _12769;
  float _12770;
  float _12771;
  float _12772;
  float _12774;
  float _12776;
  float _12777;
  float _12779;
  float _12780;
  float _12781;
  float _12785;
  float _12789;
  float _12793;
  float _12795;
  float _12799;
  float _12800;
  float _12801;
  float _12802;
  float _12803;
  float _12804;
  float _12805;
  float _12816;
  float _12819;
  float _12820;
  float _12823;
  float _12825;
  float _12832;
  float _12842;
  float _12848;
  float _12856;
  int _12883;
  float _12896;
  float _12914;
  float _12916;
  float _12923;
  float _12924;
  float _12925;
  float _12926;
  float _12933;
  float _12939;
  float _12940;
  float _12946;
  float _12954;
  float _12955;
  float _12958;
  float _12959;
  bool _12960;
  float _12986;
  float _12993;
  float _12994;
  float _12996;
  bool _12999;
  float _13000;
  float _13001;
  float _13002;
  bool _13003;
  float _13012;
  float _13015;
  float _13021;
  float _13042;
  float _13043;
  float _13048;
  float _13050;
  float _13052;
  float _13058;
  float _13061;
  float _13062;
  float _13066;
  int _13077;
  float _13094;
  float _13095;
  float _13096;
  float _13098;
  float _13099;
  float _13100;
  float _13102;
  float _13103;
  float _13104;
  float _13106;
  float _13107;
  float _13108;
  float _13112;
  float _13116;
  float _13120;
  float2 _13144;
  int _13152;
  float _13165;
  float _13171;
  float _13206;
  float _13207;
  float _13208;
  float _13210;
  float _13211;
  float _13212;
  float _13214;
  float _13215;
  float _13216;
  float _13218;
  float _13219;
  float _13220;
  float _13224;
  float _13228;
  float _13232;
  float _13235;
  float _13238;
  float _13241;
  float _13242;
  float _13248;
  float _13254;
  float _13269;
  float _13270;
  float _13271;
  float _13275;
  float _13276;
  float _13277;
  float _13281;
  float _13282;
  float _13283;
  float _13294;
  float _13295;
  float _13299;
  float _13300;
  float _13302;
  int _13304;
  float _13307;
  float _13308;
  float _13313;
  float _13318;
  float _13319;
  float _13320;
  float _13322;
  float _13343;
  float _13346;
  float _13347;
  float _13348;
  float _13351;
  float _13356;
  float _13359;
  float _13362;
  float _13366;
  float _13369;
  int _13384;
  float _13394;
  float _13398;
  int _13419;
  float _13420;
  float _13424;
  float _13428;
  float _13429;
  float _13430;
  float _13432;
  float _13433;
  float _13434;
  float _13435;
  float _13439;
  float _13441;
  float _13445;
  float _13449;
  float _13450;
  bool _13451;
  float _13465;
  float _13467;
  float _13469;
  float _13470;
  float _13471;
  float _13472;
  float _13473;
  float _13474;
  float _13475;
  float _13481;
  float _13488;
  float _13494;
  float _13496;
  float _13497;
  float _13498;
  float _13502;
  float _13503;
  float _13504;
  float _13506;
  float _13507;
  float _13509;
  float _13510;
  float _13511;
  float _13512;
  float _13513;
  float _13520;
  float _13521;
  float _13524;
  float _13527;
  float _13541;
  float _13543;
  float _13547;
  float _13548;
  float _13550;
  float _13560;
  float _13567;
  float _13572;
  float _13574;
  float _13575;
  float _13580;
  float _13589;
  float _13591;
  float _13592;
  float _13593;
  float _13595;
  float _13599;
  float _13600;
  float _13601;
  float _13609;
  float _13617;
  float _13618;
  float _13619;
  float _13620;
  float _13646;
  float _13647;
  float _13652;
  float _13657;
  float _13662;
  int _13681;
  int _13683;
  int _13687;
  bool _13689;
  float _13701;
  float _13702;
  float _13703;
  float _13705;
  float _13706;
  float _13707;
  float _13709;
  float _13710;
  float _13711;
  float _13713;
  float _13714;
  float _13715;
  float _13719;
  float _13723;
  float _13727;
  float _13729;
  float _13735;
  float _13739;
  float _13742;
  float _13745;
  float _13750;
  float _13779;
  float _13780;
  float _13781;
  float _13783;
  float _13784;
  float _13785;
  float _13786;
  float _13788;
  float _13789;
  float _13790;
  float _13791;
  int _13793;
  int _13794;
  float _13796;
  float _13797;
  float _13798;
  float _13799;
  float _13801;
  float _13802;
  float _13803;
  float _13804;
  float _13806;
  float _13807;
  float _13808;
  float _13809;
  float _13811;
  float _13812;
  float _13813;
  float _13815;
  float _13816;
  float _13817;
  float _13818;
  float _13824;
  float _13848;
  float _13849;
  float _13857;
  float _13862;
  float _13866;
  float _13867;
  bool _13868;
  bool _13869;
  float _13873;
  float _13879;
  float _13882;
  float _13884;
  bool _13887;
  bool _13888;
  bool _13889;
  bool _13890;
  float _13900;
  float _13901;
  float _13912;
  float _13914;
  float _13915;
  float _13916;
  float _13921;
  float _13930;
  float _13933;
  float _13934;
  float _13935;
  float _13946;
  float _13948;
  float _13952;
  float _13959;
  float _13960;
  float _13961;
  float _13964;
  float _13967;
  float _13984;
  float _13985;
  float _13986;
  float _14004;
  float _14008;
  float _14031;
  bool _14034;
  bool _14035;
  bool _14036;
  bool _14037;
  float _14069;
  float _14075;
  float _14080;
  float _14088;
  float _14092;
  int _14122;
  float _14130;
  float _14134;
  float _14135;
  float _14149;
  float _14150;
  float _14151;
  float _14152;
  float _14153;
  float _14154;
  float _14155;
  float _14156;
  int _14157;
  float _14162;
  int _14166;
  float _14170;
  float _14171;
  float4 _14179;
  int _14183;
  float _14184;
  float _14185;
  float _14186;
  float _14187;
  float _14191;
  float _14196;
  float _14198;
  float _14200;
  float _14201;
  float _14202;
  float _14203;
  float _14204;
  float _14205;
  float _14206;
  float _14207;
  float _14209;
  float _14215;
  float _14221;
  float _14227;
  float _14229;
  float _14230;
  float _14231;
  float _14235;
  float _14236;
  float _14237;
  float _14239;
  float _14240;
  float _14241;
  float _14242;
  float _14243;
  float _14244;
  float _14245;
  float _14252;
  float _14253;
  float _14256;
  float _14259;
  float _14273;
  float _14275;
  float _14279;
  float _14280;
  float _14282;
  float _14292;
  float _14299;
  float _14304;
  float _14306;
  float _14307;
  float _14312;
  float _14321;
  float _14323;
  float _14324;
  float _14325;
  float _14327;
  float _14331;
  float _14332;
  float _14333;
  float _14341;
  float _14348;
  float _14349;
  float _14350;
  float _14376;
  float _14377;
  float _14384;
  float _14396;
  bool _14397;
  float _14399;
  int _14409;
  bool _14411;
  bool _14414;
  float _14425;
  float _14426;
  float _14427;
  float _14429;
  float _14430;
  float _14431;
  float _14433;
  float _14434;
  float _14435;
  float _14437;
  float _14438;
  float _14439;
  float _14443;
  float _14447;
  float _14451;
  float _14453;
  float _14459;
  float _14463;
  float _14466;
  float _14469;
  float _14474;
  float _14503;
  float _14504;
  float _14505;
  float _14507;
  float _14508;
  float _14509;
  float _14510;
  float _14512;
  float _14513;
  float _14514;
  float _14515;
  int _14517;
  int _14518;
  float _14520;
  float _14521;
  float _14522;
  float _14523;
  float _14525;
  float _14526;
  float _14527;
  float _14528;
  float _14530;
  float _14531;
  float _14532;
  float _14533;
  float _14535;
  float _14536;
  float _14537;
  float _14539;
  float _14540;
  float _14541;
  float _14542;
  float _14548;
  float _14572;
  float _14573;
  float _14581;
  float _14586;
  float _14590;
  float _14591;
  bool _14592;
  bool _14593;
  float _14597;
  float _14603;
  float _14606;
  float _14608;
  bool _14611;
  bool _14612;
  bool _14613;
  bool _14614;
  float _14624;
  float _14625;
  float _14636;
  float _14638;
  float _14639;
  float _14640;
  float _14645;
  float _14654;
  float _14657;
  float _14658;
  float _14659;
  float _14670;
  float _14672;
  float _14676;
  float _14683;
  float _14684;
  float _14685;
  float _14688;
  float _14691;
  float _14708;
  float _14709;
  float _14710;
  float _14728;
  float _14732;
  float _14755;
  bool _14758;
  bool _14759;
  bool _14760;
  bool _14761;
  float _14793;
  float _14799;
  float _14804;
  float _14813;
  float _14817;
  int _14847;
  float _14856;
  float _14857;
  float _14858;
  float _14862;
  float _14867;
  float _14874;
  float _14880;
  float _14886;
  float _14888;
  float _14889;
  float _14890;
  float _14894;
  float _14895;
  float _14896;
  float _14898;
  float _14899;
  float _14900;
  float _14901;
  float _14902;
  float _14903;
  float _14904;
  float _14911;
  float _14912;
  float _14915;
  float _14918;
  float _14932;
  float _14934;
  float _14938;
  float _14939;
  float _14941;
  float _14951;
  float _14958;
  float _14963;
  float _14965;
  float _14966;
  float _14971;
  float _14980;
  float _14982;
  float _14983;
  float _14984;
  float _14986;
  float _14990;
  float _14991;
  float _14992;
  float _15000;
  float _15007;
  float _15008;
  float _15009;
  float _15035;
  float _15036;
  float _15043;
  float _15056;
  bool _15068;
  float _15079;
  float _15080;
  float _15081;
  float _15083;
  float _15084;
  float _15085;
  float _15087;
  float _15088;
  float _15089;
  float _15091;
  float _15092;
  float _15093;
  float _15097;
  float _15101;
  float _15105;
  float _15107;
  float _15113;
  float _15117;
  float _15120;
  float _15123;
  float _15128;
  float _15157;
  float _15158;
  float _15159;
  float _15161;
  float _15162;
  float _15163;
  float _15164;
  float _15166;
  float _15167;
  float _15168;
  float _15169;
  int _15171;
  int _15172;
  float _15174;
  float _15175;
  float _15176;
  float _15177;
  float _15179;
  float _15180;
  float _15181;
  float _15182;
  float _15184;
  float _15185;
  float _15186;
  float _15187;
  float _15189;
  float _15190;
  float _15191;
  float _15193;
  float _15194;
  float _15195;
  float _15196;
  float _15202;
  float _15226;
  float _15227;
  float _15235;
  float _15240;
  float _15244;
  float _15245;
  bool _15246;
  bool _15247;
  float _15251;
  float _15257;
  float _15260;
  float _15262;
  bool _15265;
  bool _15266;
  bool _15267;
  bool _15268;
  float _15278;
  float _15279;
  float _15290;
  float _15292;
  float _15293;
  float _15294;
  float _15299;
  float _15308;
  float _15311;
  float _15312;
  float _15313;
  float _15324;
  float _15326;
  float _15330;
  float _15337;
  float _15338;
  float _15339;
  float _15342;
  float _15345;
  float _15362;
  float _15363;
  float _15364;
  float _15382;
  float _15386;
  float _15409;
  bool _15412;
  bool _15413;
  bool _15414;
  bool _15415;
  float _15447;
  float _15453;
  float _15458;
  float _15467;
  float _15471;
  int _15501;
  float _15516;
  float _15517;
  float _15520;
  float _15528;
  float _15530;
  float _15537;
  float _15562;
  float2 _15565;
  float _15568;
  float2 _15592;
  float _15596;
  float _15597;
  float _15598;
  bool _15602;
  float _15604;
  float _15618;
  float _15624;
  float _15633;
  float _15651;
  float _15656;
  float _15657;
  float _15658;
  float _15659;
  float _15660;
  float _15661;
  int _15665;
  float _15668;
  float _15671;
  float _15673;
  float _15677;
  float _15678;
  float _15680;
  float _15681;
  float _15682;
  float _15684;
  float _15689;
  float _15690;
  float _15691;
  float _15692;
  float _15693;
  float _15694;
  float _15695;
  float _15697;
  float _15698;
  float _15700;
  float _15701;
  float _15706;
  float _15707;
  float _15708;
  float _15724;
  float _15731;
  float _15735;
  float _15737;
  float _15738;
  float _15742;
  float _15744;
  float _15750;
  float _15764;
  float _15773;
  float _15774;
  float _15775;
  float _15788;
  float _15789;
  float _15790;
  float _15791;
  float _15792;
  float _15793;
  float _15803;
  float _15804;
  float _15805;
  float _15812;
  float _15819;
  float _15826;
  float _15827;
  float _15829;
  float _15830;
  float _15831;
  float _15833;
  float _15835;
  float _15840;
  float _15841;
  float _15842;
  float _15859;
  float _15863;
  float _15864;
  float _15878;
  float _15879;
  float _15880;
  float _15881;
  float _15884;
  float _15889;
  float _15895;
  float _15917;
  float _15927;
  float _15937;
  float _15940;
  float _15941;
  float _15942;
  float _15955;
  float _15956;
  float _15959;
  float _15960;
  float _15967;
  float _15968;
  float _15969;
  float _15986;
  float _15988;
  float _15989;
  float _15993;
  float _15997;
  float _16010;
  float _16011;
  float _16018;
  float _16019;
  float _16020;
  float _16052;
  uint _16084;
  float _16092;
  float _16094;
  float _16096;
  float _16097;
  float _16101;
  float _16113;
  float _16126;
  float _16127;
  float _16128;
  float _16130;
  float _16131;
  float _16132;
  float _16133;
  float _16137;
  float _16138;
  float _16141;
  float _16142;
  float4 _16146;
  float _16155;
  float _16158;
  float _16162;
  float _16171;
  float _16172;
  float _16174;
  float _16175;
  float _16200;
  int _16203;
  float _16212;
  float _16215;
  float _16216;
  float _16217;
  float _16219;
  float _16220;
  float _16222;
  float _16223;
  float _16224;
  float _16225;
  float _16226;
  float _16229;
  float _16231;
  float _16232;
  float _16233;
  float _16236;
  float _16239;
  float _16247;
  float _16254;
  bool _16255;
  float _16279;
  float4 _16287;
  float _16292;
  float _16293;
  float _16294;
  float4 _16323;
  float _16338;
  float _16339;
  float _16340;
  float _16342;
  float _16343;
  float _16344;
  float _16345;
  float _16346;
  float _16348;
  float _16350;
  float _16355;
  float _16356;
  float _16358;
  float _16359;
  float _16360;
  float _16361;
  float _16364;
  float _16365;
  float _16367;
  float _16371;
  float _16372;
  float _16374;
  float _16376;
  float _16377;
  float _16378;
  float _16379;
  float _16380;
  float _16381;
  float _16383;
  float _16384;
  float _16391;
  float _16398;
  float _16403;
  float _16405;
  float _16406;
  float _16407;
  float _16411;
  float _16412;
  float _16413;
  float _16415;
  float _16416;
  float _16417;
  float _16418;
  float _16419;
  float _16426;
  float _16427;
  float _16430;
  float _16433;
  float _16447;
  float _16449;
  float _16453;
  float _16454;
  float _16455;
  float _16465;
  float _16472;
  float _16477;
  float _16479;
  float _16480;
  float _16485;
  float _16494;
  float _16496;
  float _16497;
  float _16498;
  float _16500;
  float _16504;
  float _16505;
  float _16506;
  float _16514;
  float _16521;
  float _16522;
  float _16523;
  float _16547;
  float _16554;
  float _16566;
  float _16569;
  int _16580;
  int _16582;
  int _16587;
  bool _16589;
  float _16601;
  float _16602;
  float _16603;
  float _16605;
  float _16606;
  float _16607;
  float _16609;
  float _16610;
  float _16611;
  float _16613;
  float _16614;
  float _16615;
  float _16619;
  float _16623;
  float _16627;
  float _16629;
  float _16635;
  float _16639;
  float _16642;
  float _16645;
  float _16650;
  float _16679;
  float _16680;
  float _16681;
  float _16683;
  float _16684;
  float _16685;
  float _16686;
  float _16688;
  float _16689;
  float _16690;
  float _16691;
  int _16693;
  int _16694;
  float _16696;
  float _16697;
  float _16698;
  float _16699;
  float _16701;
  float _16702;
  float _16703;
  float _16704;
  float _16706;
  float _16707;
  float _16708;
  float _16709;
  float _16711;
  float _16712;
  float _16713;
  float _16715;
  float _16716;
  float _16717;
  float _16718;
  float _16724;
  float _16748;
  float _16749;
  float _16757;
  float _16762;
  float _16766;
  float _16767;
  bool _16768;
  bool _16769;
  float _16773;
  float _16779;
  float _16782;
  float _16784;
  bool _16787;
  bool _16788;
  bool _16789;
  bool _16790;
  float _16800;
  float _16801;
  float _16812;
  float _16814;
  float _16815;
  float _16816;
  float _16821;
  float _16830;
  float _16833;
  float _16834;
  float _16835;
  float _16846;
  float _16848;
  float _16852;
  float _16859;
  float _16860;
  float _16861;
  float _16864;
  float _16867;
  float _16884;
  float _16885;
  float _16886;
  float _16904;
  float _16908;
  float _16931;
  bool _16934;
  bool _16935;
  bool _16936;
  bool _16937;
  float _16969;
  float _16975;
  float _16980;
  float _16987;
  float _16991;
  int _17021;
  float _17030;
  float _17031;
  float _17034;
  float _17038;
  float _17040;
  float _17041;
  float _17042;
  float _17043;
  float _17044;
  float _17045;
  float _17066;
  float _17072;
  float _17074;
  float _17079;
  float _17082;
  float _17087;
  float _17091;
  float _17092;
  float _17094;
  bool _17097;
  float _17098;
  float _17099;
  float _17100;
  bool _17101;
  float _17110;
  float _17113;
  float _17119;
  float _17140;
  float _17141;
  float _17142;
  float _17147;
  float _17149;
  float _17151;
  float _17157;
  float _17160;
  float _17161;
  float _17165;
  int _17176;
  float _17193;
  float _17194;
  float _17195;
  float _17197;
  float _17198;
  float _17199;
  float _17201;
  float _17202;
  float _17203;
  float _17205;
  float _17206;
  float _17207;
  float _17211;
  float _17215;
  float _17219;
  float2 _17243;
  int _17251;
  float _17264;
  float _17270;
  float _17305;
  float _17306;
  float _17307;
  float _17309;
  float _17310;
  float _17311;
  float _17313;
  float _17314;
  float _17315;
  float _17317;
  float _17318;
  float _17319;
  float _17323;
  float _17327;
  float _17331;
  float _17334;
  float _17337;
  float _17340;
  float _17341;
  float _17347;
  float _17353;
  float _17368;
  float _17369;
  float _17370;
  float _17374;
  float _17375;
  float _17376;
  float _17380;
  float _17381;
  float _17382;
  float _17393;
  float _17394;
  float _17398;
  float _17399;
  float _17401;
  int _17403;
  float _17406;
  float _17407;
  float _17412;
  float _17417;
  float _17418;
  float _17419;
  float _17421;
  float _17442;
  float _17445;
  float _17446;
  float _17447;
  float _17450;
  float _17455;
  float _17458;
  float _17461;
  float _17465;
  float _17468;
  int _17483;
  float _17493;
  float _17497;
  float _17504;
  float _17505;
  int _17530;
  float _17531;
  float _17535;
  float _17539;
  float _17540;
  float _17541;
  float _17543;
  float _17544;
  float _17545;
  float _17546;
  float _17550;
  float _17552;
  float _17556;
  float _17560;
  float _17561;
  bool _17562;
  float _17576;
  float _17578;
  float _17580;
  float _17581;
  float _17582;
  float _17583;
  float _17584;
  float _17585;
  float _17586;
  float _17592;
  float _17599;
  float _17605;
  float _17607;
  float _17608;
  float _17609;
  float _17613;
  float _17614;
  float _17615;
  float _17617;
  float _17618;
  float _17620;
  float _17621;
  float _17622;
  float _17623;
  float _17624;
  float _17631;
  float _17632;
  float _17635;
  float _17638;
  float _17652;
  float _17654;
  float _17658;
  float _17659;
  float _17661;
  float _17671;
  float _17678;
  float _17683;
  float _17685;
  float _17686;
  float _17691;
  float _17700;
  float _17702;
  float _17703;
  float _17704;
  float _17706;
  float _17710;
  float _17711;
  float _17712;
  float _17720;
  float _17728;
  float _17729;
  float _17730;
  float _17731;
  float _17757;
  float _17758;
  float _17763;
  float _17768;
  float _17773;
  int _17792;
  int _17794;
  int _17798;
  bool _17800;
  float _17812;
  float _17813;
  float _17814;
  float _17816;
  float _17817;
  float _17818;
  float _17820;
  float _17821;
  float _17822;
  float _17824;
  float _17825;
  float _17826;
  float _17830;
  float _17834;
  float _17838;
  float _17840;
  float _17846;
  float _17850;
  float _17853;
  float _17856;
  float _17861;
  float _17890;
  float _17891;
  float _17892;
  float _17894;
  float _17895;
  float _17896;
  float _17897;
  float _17899;
  float _17900;
  float _17901;
  float _17902;
  int _17904;
  int _17905;
  float _17907;
  float _17908;
  float _17909;
  float _17910;
  float _17912;
  float _17913;
  float _17914;
  float _17915;
  float _17917;
  float _17918;
  float _17919;
  float _17920;
  float _17922;
  float _17923;
  float _17924;
  float _17926;
  float _17927;
  float _17928;
  float _17929;
  float _17935;
  float _17959;
  float _17960;
  float _17968;
  float _17973;
  float _17977;
  float _17978;
  bool _17979;
  bool _17980;
  float _17984;
  float _17990;
  float _17993;
  float _17995;
  bool _17998;
  bool _17999;
  bool _18000;
  bool _18001;
  float _18011;
  float _18012;
  float _18023;
  float _18025;
  float _18026;
  float _18027;
  float _18032;
  float _18041;
  float _18044;
  float _18045;
  float _18046;
  float _18057;
  float _18059;
  float _18063;
  float _18070;
  float _18071;
  float _18072;
  float _18075;
  float _18078;
  float _18095;
  float _18096;
  float _18097;
  float _18115;
  float _18119;
  float _18142;
  bool _18145;
  bool _18146;
  bool _18147;
  bool _18148;
  float _18180;
  float _18186;
  float _18191;
  float _18199;
  float _18203;
  int _18233;
  float _18241;
  float _18245;
  float _18246;
  float _18260;
  float _18261;
  float _18262;
  float _18263;
  float _18264;
  float _18265;
  float _18266;
  float _18267;
  int _18268;
  float _18273;
  int _18277;
  float _18281;
  float _18282;
  float4 _18290;
  int _18294;
  float _18295;
  float _18296;
  float _18297;
  float _18298;
  float _18302;
  float _18307;
  float _18309;
  float _18311;
  float _18312;
  float _18313;
  float _18314;
  float _18315;
  float _18316;
  float _18317;
  float _18318;
  float _18320;
  float _18326;
  float _18332;
  float _18338;
  float _18340;
  float _18341;
  float _18342;
  float _18346;
  float _18347;
  float _18348;
  float _18350;
  float _18351;
  float _18352;
  float _18353;
  float _18354;
  float _18355;
  float _18356;
  float _18363;
  float _18364;
  float _18367;
  float _18370;
  float _18384;
  float _18386;
  float _18390;
  float _18391;
  float _18393;
  float _18403;
  float _18410;
  float _18415;
  float _18417;
  float _18418;
  float _18423;
  float _18432;
  float _18434;
  float _18435;
  float _18436;
  float _18438;
  float _18442;
  float _18443;
  float _18444;
  float _18452;
  float _18459;
  float _18460;
  float _18461;
  float _18487;
  float _18488;
  float _18495;
  float _18507;
  bool _18508;
  float _18510;
  int _18520;
  bool _18522;
  bool _18525;
  float _18536;
  float _18537;
  float _18538;
  float _18540;
  float _18541;
  float _18542;
  float _18544;
  float _18545;
  float _18546;
  float _18548;
  float _18549;
  float _18550;
  float _18554;
  float _18558;
  float _18562;
  float _18564;
  float _18570;
  float _18574;
  float _18577;
  float _18580;
  float _18585;
  float _18614;
  float _18615;
  float _18616;
  float _18618;
  float _18619;
  float _18620;
  float _18621;
  float _18623;
  float _18624;
  float _18625;
  float _18626;
  int _18628;
  int _18629;
  float _18631;
  float _18632;
  float _18633;
  float _18634;
  float _18636;
  float _18637;
  float _18638;
  float _18639;
  float _18641;
  float _18642;
  float _18643;
  float _18644;
  float _18646;
  float _18647;
  float _18648;
  float _18650;
  float _18651;
  float _18652;
  float _18653;
  float _18659;
  float _18683;
  float _18684;
  float _18692;
  float _18697;
  float _18701;
  float _18702;
  bool _18703;
  bool _18704;
  float _18708;
  float _18714;
  float _18717;
  float _18719;
  bool _18722;
  bool _18723;
  bool _18724;
  bool _18725;
  float _18735;
  float _18736;
  float _18747;
  float _18749;
  float _18750;
  float _18751;
  float _18756;
  float _18765;
  float _18768;
  float _18769;
  float _18770;
  float _18781;
  float _18783;
  float _18787;
  float _18794;
  float _18795;
  float _18796;
  float _18799;
  float _18802;
  float _18819;
  float _18820;
  float _18821;
  float _18839;
  float _18843;
  float _18866;
  bool _18869;
  bool _18870;
  bool _18871;
  bool _18872;
  float _18904;
  float _18910;
  float _18915;
  float _18924;
  float _18928;
  int _18958;
  float _18967;
  float _18968;
  float _18969;
  float _18973;
  float _18978;
  float _18985;
  float _18991;
  float _18997;
  float _18999;
  float _19000;
  float _19001;
  float _19005;
  float _19006;
  float _19007;
  float _19009;
  float _19010;
  float _19011;
  float _19012;
  float _19013;
  float _19014;
  float _19015;
  float _19022;
  float _19023;
  float _19026;
  float _19029;
  float _19043;
  float _19045;
  float _19049;
  float _19050;
  float _19052;
  float _19062;
  float _19069;
  float _19074;
  float _19076;
  float _19077;
  float _19082;
  float _19091;
  float _19093;
  float _19094;
  float _19095;
  float _19097;
  float _19101;
  float _19102;
  float _19103;
  float _19111;
  float _19118;
  float _19119;
  float _19120;
  float _19146;
  float _19147;
  float _19154;
  float _19167;
  bool _19179;
  float _19190;
  float _19191;
  float _19192;
  float _19194;
  float _19195;
  float _19196;
  float _19198;
  float _19199;
  float _19200;
  float _19202;
  float _19203;
  float _19204;
  float _19208;
  float _19212;
  float _19216;
  float _19218;
  float _19224;
  float _19228;
  float _19231;
  float _19234;
  float _19239;
  float _19268;
  float _19269;
  float _19270;
  float _19272;
  float _19273;
  float _19274;
  float _19275;
  float _19277;
  float _19278;
  float _19279;
  float _19280;
  int _19282;
  int _19283;
  float _19285;
  float _19286;
  float _19287;
  float _19288;
  float _19290;
  float _19291;
  float _19292;
  float _19293;
  float _19295;
  float _19296;
  float _19297;
  float _19298;
  float _19300;
  float _19301;
  float _19302;
  float _19304;
  float _19305;
  float _19306;
  float _19307;
  float _19313;
  float _19337;
  float _19338;
  float _19346;
  float _19351;
  float _19355;
  float _19356;
  bool _19357;
  bool _19358;
  float _19362;
  float _19368;
  float _19371;
  float _19373;
  bool _19376;
  bool _19377;
  bool _19378;
  bool _19379;
  float _19389;
  float _19390;
  float _19401;
  float _19403;
  float _19404;
  float _19405;
  float _19410;
  float _19419;
  float _19422;
  float _19423;
  float _19424;
  float _19435;
  float _19437;
  float _19441;
  float _19448;
  float _19449;
  float _19450;
  float _19453;
  float _19456;
  float _19473;
  float _19474;
  float _19475;
  float _19493;
  float _19497;
  float _19520;
  bool _19523;
  bool _19524;
  bool _19525;
  bool _19526;
  float _19558;
  float _19564;
  float _19569;
  float _19578;
  float _19582;
  int _19612;
  float _19627;
  float _19628;
  float _19631;
  float _19639;
  float _19641;
  float _19648;
  float _19673;
  float2 _19676;
  float _19679;
  float2 _19703;
  float _19707;
  float _19708;
  float _19709;
  float _19724;
  float _19725;
  float _19726;
  float _19727;
  float _19728;
  float _19729;
  int _19733;
  float _19736;
  float _19739;
  float _19741;
  float _19745;
  float _19746;
  float _19748;
  float _19749;
  float _19752;
  float _19757;
  float _19758;
  float _19759;
  float _19760;
  float _19761;
  float _19763;
  float _19765;
  float _19768;
  float _19774;
  float _19775;
  float _19776;
  float _19792;
  float _19799;
  float _19803;
  float _19805;
  float _19806;
  float _19810;
  float _19812;
  float _19818;
  float _19825;
  float _19833;
  float _19842;
  float _19843;
  float _19844;
  float _19857;
  float _19858;
  float _19859;
  float _19860;
  float _19861;
  float _19862;
  float _19863;
  float _19864;
  float _19886;
  float _19890;
  float _19899;
  float _19900;
  float _19901;
  float _19914;
  float _19915;
  float _19916;
  float _19917;
  float _19921;
  float _19922;
  float _19936;
  float _19937;
  float _19938;
  float _19939;
  float _19942;
  float _19947;
  float _19953;
  float _19960;
  float _19961;
  float _19962;
  float _19966;
  float _20023;
  float _20024;
  float _20026;
  float _20028;
  float _20032;
  float _20033;
  float _20035;
  float _20036;
  float _20037;
  float _20039;
  float _20040;
  float _20041;
  float _20047;
  float _20048;
  float _20049;
  float _20050;
  float _20053;
  float _20055;
  float _20057;
  float _20058;
  float _20060;
  float _20062;
  float _20068;
  float _20069;
  float _20075;
  bool _20076;
  float _20100;
  float _20105;
  float4 _20108;
  float4 _20113;
  float _20118;
  float _20120;
  float _20121;
  float _20125;
  float _20131;
  float _20132;
  float _20139;
  float _20140;
  float4 _20145;
  float4 _20150;
  float _20154;
  float _20160;
  float _20161;
  float _20162;
  float _20163;
  float _20166;
  float _20169;
  float _20176;
  float _20182;
  bool _20183;
  float _20207;
  float _20212;
  float4 _20213;
  float4 _20217;
  float4 _20227;
  float4 _20231;
  float _20244;
  float _20245;
  float _20246;
  float _20247;
  float _20248;
  float _20249;
  float _20255;
  float _20256;
  float _20257;
  float _20262;
  float _20263;
  float _20265;
  float _20266;
  float _20267;
  float _20268;
  float _20269;
  float _20290;
  float _20291;
  float _20292;
  float _20293;
  float _20294;
  float _20295;
  bool _20296;
  bool _20302;
  float _20338;
  float _20344;
  float _20351;
  float _20356;
  float _20363;
  float _20364;
  float _20365;
  float _20368;
  int _20370;
  float _20382;
  float _20383;
  float _20388;
  float _20389;
  float _20390;
  float _20394;
  float _20397;
  float _20400;
  float _20428;
  float _20429;
  float _20430;
  float _20432;
  float _20459;
  float4 _20460;
  float4 _20464;
  float _20469;
  float _20470;
  float _20480;
  float4 _20484;
  float4 _20488;
  float _20519;
  float4 _20520;
  float4 _20524;
  float4 _20534;
  float4 _20538;
  float _20563;
  float _20564;
  int _20604;
  float _20617;
  float _20618;
  float _20624;
  float _20629;
  float _20630;
  float _20635;
  float _20646;
  float _20647;
  float _20648;
  float _20667;
  float _20668;
  float _20669;
  float _20686;
  float _20688;
  float _20697;
  float _20716;
  float _20717;
  float _20718;
  float _20719;
  float _20720;
  float _20721;
  float _20723;
  float _20724;
  float _20725;
  float _20728;
  float _20729;
  float _20733;
  float _20837;
  float _20838;
  float _20839;
  float _20840;
  float _20842;
  float _20843;
  float _20860;
  uint _20903;
  uint _21082;
  uint _21261;
  uint _21440;
  uint _21619;
  uint _21798;
  uint _21977;
  uint _22156;
  float _22368;
  float _22372;
  float _22375;
  float _22376;
  float _22378;
  float _22379;
  float _22385;
  float _22386;
  float _22387;
  float _22389;
  float _22397;
  float _22401;
  float _22404;
  float _22410;
  float _22431;
  float _22433;
  float _22441;
  float _22443;
  float _22453;
  float _22454;
  float _22455;
  float _22456;
  float _22458;
  float _22460;
  float _22462;
  float _22470;
  float _22472;
  float _22479;
  bool _22480;
  float _22494;
  int _22500;
  float _22513;
  float _22517;
  float _22518;
  float _22519;
  float _22520;
  float _22531;
  float _22532;
  float _22533;
  float _22535;
  float _22536;
  float _22537;
  float _22541;
  float _22542;
  float _22544;
  float _22545;
  float _22555;
  float _22556;
  float _22561;
  float _22564;
  float _22570;
  float _22578;
  float _22609;
  float _22621;
  bool _22622;
  float _22624;
  float _22626;
  float _22627;
  float _22630;
  float _22638;
  float _22639;
  float _22642;
  float _22644;
  float _22645;
  float _22652;
  float _22653;
  float _22654;
  float _22656;
  float _22658;
  float _22673;
  float _22684;
  float _22686;
  float _22687;
  float _22690;
  float _22716;
  float _22727;
  float _22729;
  float _22730;
  float _22733;
  float _22745;
  float _22747;
  float _22748;
  float _22751;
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
    bool __defer_435_9724 = false;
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
          // [sem: _3__36__0__0__g_climateTex2_sampleLod]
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
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _1585 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1578, _1576, ((1.0f - exp2(-1.1541561f - (dot(float3(_1522, _1523, _1524), float3(_1530, _1531, _1532)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _1590 = _moonDirection.x;
              _1591 = _moonDirection.y;
              _1592 = _moonDirection.z;
              if (_1554) {
                _1615 = ((exp2(log2(saturate((_1528 - _1553) / (1.0f - _1553))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _1615 = ((exp2(log2(saturate((_1553 - _1528) / (_1553 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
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
                              // [sem: expr_sat]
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
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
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
                                        // [sem: expr_sat]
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
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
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
                                    // [sem: expr_sat]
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
                                    // [sem: expr_sat]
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
                          // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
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
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _5253 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5250, _5248), 0.0f);
            _5256 = dot(float3(_1522, _1523, _1524), float3(_1636, _1637, _1638));
            if (_5256 > _5225) {
              _5279 = ((exp2(log2(saturate((_5256 - _5225) / (1.0f - _5225))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5279 = ((exp2(log2(saturate((_5225 - _5256) / (_5225 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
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
          // [sem: _3__36__0__0__g_texCirrus_SampleBias]
          _5854 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5849, _5850), -1.0f, int2(0, 0));
          _38[0] = _5854.x;
          _38[1] = _5854.y;
          _38[2] = _5854.z;
          _38[3] = _5854.w;
          _5863 = _cloudCirrusDensity;
          _5866 = max(0.01f, ((3.0f - _5863) * 20000.0f));
          _5870 = sqrt((_5836 * _5836) + (_5838 * _5838));
          if (!(_5870 > _5866)) {
            _5878 = (1.0f - cos((1.5707964f / _5866) * _5870));
          } else {
            _5878 = 1.0f;
          }
          _5879 = _5878 * _5863;
          _5880 = _cloudCirrusWeightR;
          _5882 = _cloudCirrusWeightG;
          _5883 = _cloudCirrusWeightB;
          _38[0] = ((_5854.x * _5880) * _5879);
          _38[1] = ((_5879 * _5854.y) * _5882);
          _38[2] = ((_5879 * _5854.z) * _5883);
          _5908 = ((((sin(mad(_5850, -0.6f, (_5849 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5850, 0.8f, (_5849 * 0.6f)) * 3.03f)) + ((sin(_5849 * 1.5f) * 0.5f) * sin(_5850 * 1.5f))) * 1.6000001f) + 1.5f;
          _5911 = (int)(min(max(_5908, 0.0f), 2.0f));
          _5920 = _38[min((uint)(_5911), 3u)];
          _5923 = (((_38[min((uint)(((int)((int)(_5911) + (int)(1)) % (int)(3))), 3u)]) - _5920) * saturate(_5908 - ((float)((int)(_5911))))) + _5920;
          _5924 = _5840 + _140;
          _5925 = _5839 * _5839;
          _5927 = _5841 * _5841;
          _5928 = _5927 + _5925;
          _5930 = sqrt(_5928 + (_5924 * _5924));
          _5931 = _5839 / _5930;
          _5932 = _5924 / _5930;
          _5933 = _5841 / _5930;
          _5934 = _5930 - _5802;
          if (_5934 > 0.0f) {
            _5937 = dot(float3(_5931, _5932, _5933), float3(_71, _66, _73));
            _5939 = _sunDirection.x;
            _5940 = _sunDirection.y;
            _5941 = _sunDirection.z;
            _5944 = _atmosphereThickness;
            _5947 = min(max(_5934, 16.0f), (_5944 + -16.0f));
            _5955 = max(_5947, 0.0f);
            _5962 = (-0.0f - sqrt((_5955 + (_5802 * 2.0f)) * _5955)) / (_5955 + _5802);
            _5963 = (_5937 > _5962);
            if (_5963) {
              _5985 = ((exp2(log2(saturate((_5937 - _5962) / (1.0f - _5962))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5985 = ((exp2(log2(saturate((_5962 - _5937) / (_5962 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _5987 = (exp2(log2(saturate((_5947 + -16.0f) / (_5944 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _5995 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5987, _5985, ((1.0f - exp2(-1.1541561f - (dot(float3(_5931, _5932, _5933), float3(_5939, _5940, _5941)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6000 = _moonDirection.x;
            _6001 = _moonDirection.y;
            _6002 = _moonDirection.z;
            if (_5963) {
              _6025 = ((exp2(log2(saturate((_5937 - _5962) / (1.0f - _5962))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6025 = ((exp2(log2(saturate((_5962 - _5937) / (_5962 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _6031 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5987, _6025, ((1.0f - exp2(-1.1541561f - (dot(float3(_5931, _5932, _5933), float3(_6000, _6001, _6002)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6039 = _5995.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6040 = _5995.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6041 = _5995.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6042 = (_6031.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6043 = (_6031.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6044 = (_6031.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _6039 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6040 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6041 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6042 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6043 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6044 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _6046 = _moonDirection.x;
          _6047 = _moonDirection.y;
          _6048 = _moonDirection.z;
          _6050 = _sunDirection.x;
          _6051 = _sunDirection.y;
          _6052 = _sunDirection.z;
          _6053 = max(_5934, 0.01f);
          _6054 = -0.0f - _6053;
          _6056 = _rayleighScaledHeight;
          _6058 = _mieScaledHeight;
          _6063 = exp2((_6054 / _6056) * 1.442695f);
          _6064 = exp2((_6054 / _6058) * 1.442695f);
          _6066 = _viewPos.x;
          _6067 = _viewPos.z;
          _6068 = _5839 - _6066;
          _6069 = _5841 - _6067;
          _6072 = (_6068 * _6068) + (_6069 * _6069);
          _6073 = sqrt(_6072);
          _6075 = _cloudAltitude;
          _6079 = max(((_6073 * _6073) + -400000.0f), 0.0f) * 1e-06f;
          _6080 = _6075 - _6079;
          _6082 = _cloudAlpha;
          _6084 = _cloudDetailScale;
          _6085 = _6084 * 0.004f;
          _6086 = _cloudDetailRatio;
          _6087 = _cloudBaseScale;
          _6088 = _6087 * 0.0004f;
          _6089 = _cloudBaseContrast;
          _6091 = _cloudThickness;
          _6092 = _5840 + _5802;
          _6099 = (((-0.0f - _5802) - _6080) + sqrt(_5928 + (_6092 * _6092))) / _6091;
          if (!or((_6099 < 0.0f), (_6099 > 1.0f))) {
            _6106 = _cloudBaseDensity;
            _6111 = _cloudSeed;
            _6113 = _time.x;
            _6114 = _cloudFlow;
            _6115 = _cloudScrollMultiplier;
            _6119 = (((_6114 * 0.001f) * _6115) * _6113) + _6111;
            _6120 = _5840 - _6080;
            _6121 = _6088 * _5839;
            _6123 = _6088 * _5841;
            _6124 = (_6088 * _6120) - _6119;
            _6125 = _6087 * -0.0019999999f;
            _6126 = _6125 * _5845;
            _6127 = _6125 * _5846;
            _6134 = _6088 * _5845;
            _6135 = _6088 * _5846;
            _6138 = (_6134 * -0.9863413f) - (_6135 * 0.3600427f);
            _6141 = (_6134 * 0.3600427f) - (_6135 * 0.9863413f);
            _6155 = 1.0f - sqrt(saturate((1.0f - _6099) * 1.4285715f));
            _6157 = saturate(_6099 * 10.0f);  // [sem: expr_sat]
            _6161 = max((_6155 * 0.5f), ((_6155 * _6155) * _6155));
            _6162 = (_6089 * 10.0f) + 1.0f;
            _6163 = (saturate((_6106 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _6173 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6121 * 0.7f) + 0.37f) + _6138), (_6124 + 0.29f), (((_6123 * 0.7f) + 0.71f) + _6141)), 0.0f)).x) + -0.5f) + (_6163 / _6162)) * ((_6089 * 12.857142f) + 1.2857143f)) - _6161) * _6157;
            _6180 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6126 + _6121), _6124, (_6127 + _6123)), 0.0f)).x) + -0.5f) * _6162) + _6163) - _6161) * _6157;
            if (!and((_6173 <= 0.0f), (_6180 <= 0.0f))) {
              _6185 = _6085 * _5839;
              _6187 = _6085 * _5841;
              _6188 = _6085 / _6088;
              _6193 = (_6085 * _6120) - (_6188 * _6119);
              _6202 = saturate(max((_6073 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _6204 = 1.884f - (_6202 * 1.413f);
              _6205 = _6204 * _6085;
              _6206 = _6205 * _5839;
              _6208 = _6205 * _5841;
              _6212 = -1.2355001f - (_6202 * 0.7065f);
              _6213 = _6134 * _6212;
              _6214 = _6135 * _6212;
              _6222 = (_6205 * _6120) - ((_6119 * 4.355f) * _6188);
              _6229 = (saturate(_6099 * 4.0f) * 0.8f) + 0.2f;
              _6230 = _6138 * 1.4285715f;
              _6231 = _6141 * 1.4285715f;
              [branch]
              if (_6173 > 0.0f) {
                _6254 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6188 * _6230) + _6185), _6193, ((_6188 * _6231) + _6187)), 0.0f)).x)) * _6229) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6213 + (_6204 * _6230)) * _6188) + _6206), _6222, (((_6214 + (_6204 * _6231)) * _6188) + _6208)), 0.0f)).x));
              } else {
                _6254 = 0.0f;
              }
              _6255 = _6254 * _6086;
              _6262 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6188 * _6126) + _6185), _6193, ((_6188 * _6127) + _6187)), 0.0f)).x)) * _6086) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6213 + (_6204 * _6126)) * _6188) + _6206), _6222, (((_6214 + (_6204 * _6127)) * _6188) + _6208)), 0.0f)).x)) * _6229;
              _6273 = ((1.0f - ((1.0f - saturate((_6180 - _6262) / (1.0f - _6262))) * (1.0f - saturate((_6173 - _6255) / (1.0f - _6255))))) * _6082);
            } else {
              _6273 = 0.0f;
            }
          } else {
            _6273 = 0.0f;
          }
          _6274 = _cloudFadeRange;
          if (_6274 > 1e-05f) {
            _6277 = _cloudNear;
            _6285 = saturate((((1.0f - _6277) * _6073) / max(1e-05f, _6274)) + _6277);  // [sem: expr_sat]
          } else {
            _6285 = 1.0f;  // [sem: expr_sat]
          }
          _6288 = _cloudDensityVolumeInfo.x;
          _6290 = select(((uint)_6288 < (uint)17), _6288, 0);
          if (!or((_677 == 0), (_6290 == 0))) {
            _6295 = _cloudDensityVolumeInfo.y;
            _6297 = ((_6295 & 32) != 0);
            _6299 = 0.0f;
            _6300 = 0;
            while(true) {
              if ((uint)_6300 < (uint)_6290) {
                if (!((((int)((uint)(1) << _6300)) & _677) == 0)) {
                  _6309 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[0].x;
                  _6310 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[1].x;
                  _6311 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[2].x;
                  _6313 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[0].y;
                  _6314 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[1].y;
                  _6315 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[2].y;
                  _6317 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[0].z;
                  _6318 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[1].z;
                  _6319 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[2].z;
                  _6321 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[0].w;
                  _6322 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[1].w;
                  _6323 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6300]._relativeWorldToLocal)[2].w;
                  _6327 = mad(_6317, _5841, mad(_6313, _5840, (_6309 * _5839))) + _6321;
                  _6331 = mad(_6318, _5841, mad(_6314, _5840, (_6310 * _5839))) + _6322;
                  _6335 = mad(_6319, _5841, mad(_6315, _5840, (_6311 * _5839))) + _6323;
                  _6337 = abs(_6331);
                  _6343 = max((abs(_6327) + -0.5f), max((_6337 + -0.5f), (abs(_6335) + -0.5f)));
                  if (!(_6343 >= 0.0f)) {
                    _6347 = __3__37__0__0__g_cloudDensityVolumes[_6300]._shapeParameter.y;
                    _6350 = max((saturate(_6347) * 0.5f), 0.0001f);
                    _6353 = saturate((_6350 + _6343) / _6350);  // [sem: expr_sat]
                    _6358 = 1.0f - ((_6353 * _6353) * (3.0f - (_6353 * 2.0f)));
                    if (!(_6358 <= 0.0f)) {
                      bool __defer_6360_6386 = false;
                      if (!(_6297) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6327 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6331 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6335 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6300)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6360_6386 = true;
                      } else {
                        _6728 = _6299;
                      }
                      if (__defer_6360_6386) {
                        _6387 = __3__37__0__0__g_cloudDensityVolumes[_6300]._shapeParameter.x;
                        _6388 = __3__37__0__0__g_cloudDensityVolumes[_6300]._shapeParameter.z;
                        _6389 = __3__37__0__0__g_cloudDensityVolumes[_6300]._shapeParameter.w;
                        _6391 = __3__37__0__0__g_cloudDensityVolumes[_6300]._macroNoiseParameter.x;
                        _6392 = __3__37__0__0__g_cloudDensityVolumes[_6300]._macroNoiseParameter.y;
                        _6393 = __3__37__0__0__g_cloudDensityVolumes[_6300]._macroNoiseParameter.z;
                        _6394 = __3__37__0__0__g_cloudDensityVolumes[_6300]._macroNoiseParameter.w;
                        _6396 = __3__37__0__0__g_cloudDensityVolumes[_6300]._detailNoiseParameter.x;
                        _6397 = __3__37__0__0__g_cloudDensityVolumes[_6300]._detailNoiseParameter.y;
                        _6398 = __3__37__0__0__g_cloudDensityVolumes[_6300]._detailNoiseParameter.z;
                        _6399 = __3__37__0__0__g_cloudDensityVolumes[_6300]._detailNoiseParameter.w;
                        _6401 = __3__37__0__0__g_cloudDensityVolumes[_6300]._modeParameter.x;
                        _6402 = __3__37__0__0__g_cloudDensityVolumes[_6300]._modeParameter.y;
                        _6404 = __3__37__0__0__g_cloudDensityVolumes[_6300]._vortexParameter.x;
                        _6405 = __3__37__0__0__g_cloudDensityVolumes[_6300]._vortexParameter.y;
                        _6406 = __3__37__0__0__g_cloudDensityVolumes[_6300]._vortexParameter.z;
                        _6407 = __3__37__0__0__g_cloudDensityVolumes[_6300]._vortexParameter.w;
                        _6409 = __3__37__0__0__g_cloudDensityVolumes[_6300]._spiralParameter.x;
                        _6410 = __3__37__0__0__g_cloudDensityVolumes[_6300]._spiralParameter.y;
                        _6411 = __3__37__0__0__g_cloudDensityVolumes[_6300]._spiralParameter.z;
                        _6412 = __3__37__0__0__g_cloudDensityVolumes[_6300]._spiralParameter.w;
                        _6414 = __3__37__0__0__g_cloudDensityVolumes[_6300]._animationParameter.x;
                        _6415 = __3__37__0__0__g_cloudDensityVolumes[_6300]._animationParameter.y;
                        _6416 = __3__37__0__0__g_cloudDensityVolumes[_6300]._animationParameter.z;
                        _6417 = __3__37__0__0__g_cloudDensityVolumes[_6300]._animationParameter.w;
                        _6419 = __3__37__0__0__g_cloudDensityVolumes[_6300]._flowParameter.x;
                        _6420 = __3__37__0__0__g_cloudDensityVolumes[_6300]._flowParameter.y;
                        _6421 = __3__37__0__0__g_cloudDensityVolumes[_6300]._flowParameter.z;
                        _6423 = __3__37__0__0__g_cloudDensityVolumes[_6300]._tornadoParameter.x;
                        _6424 = __3__37__0__0__g_cloudDensityVolumes[_6300]._tornadoParameter.y;
                        _6425 = __3__37__0__0__g_cloudDensityVolumes[_6300]._tornadoParameter.z;
                        _6426 = __3__37__0__0__g_cloudDensityVolumes[_6300]._tornadoParameter.w;
                        bool __defer_6386_6463 = false;
                        if (_6297) {
                          __defer_6386_6463 = true;
                        } else {
                          _6432 = (max(_6392, 0.0f) * 0.5f) + (max(_6389, 0.0001f) - _6388);
                          if (_6401 == 1) {
                            _6454 = (((_6432 + 1.001f) + max(_6414, 0.0f)) + (max(_6407, 0.0f) * 0.5f));
                            _6455 = (1.0f / max(max(_6410, _6411), 0.0001f));
                          } else {
                            if (_6401 == 2) {
                              _6454 = ((_6432 + 0.001f) + max(max(_6423, _6424), 0.0001f));
                              _6455 = 0.0f;
                            } else {
                              _6454 = (_6432 + 1.001f);
                              _6455 = 1.0f;
                            }
                          }
                          _6456 = _6454 * 0.5f;
                          _6457 = _6455 * _6331;
                          if (_6456 > 0.0f) {
                            if (dot(float3(_6327, _6457, _6335), float3(_6327, _6457, _6335)) < (_6456 * _6456)) {
                              __defer_6386_6463 = true;
                            } else {
                              _6728 = _6299;
                            }
                          } else {
                            _6728 = _6299;
                          }
                        }
                        if (__defer_6386_6463) {
                          _6465 = _time.x;
                          _6470 = sqrt((_6335 * _6335) + (_6327 * _6327)) * 2.0f;
                          _6474 = saturate(1.0f - (_6470 / max(_6405, 0.0001f)));  // [sem: expr_sat]
                          _6475 = _6465 * _6417;
                          _6476 = (_6401 == 1);
                          _6477 = (_6401 == 2);
                          bool __defer_6463_6587 = false;
                          bool __defer_6463_6576 = false;
                          if (_6476) {
                            _6554 = exp2(log2(_6474) * max(_6412, 0.0001f));
                            _6556 = max(_6411, 0.0001f);
                            _6560 = _6331 / (((max(_6410, 0.0001f) - _6556) * _6554) + _6556);
                            _6567 = (((_6474 * _6474) * _6404) * ((_6470 * _6406) + _6331)) - (_6474 * _6475);
                            _6568 = sin(_6567);
                            _6569 = cos(_6567);
                            _6572 = (_6569 * _6327) - (_6568 * _6335);
                            _6575 = (_6569 * _6335) + (_6568 * _6327);
                            if (_6477) {
                              _6577 = 0.0f;
                              _6578 = 1.0f;
                              _6579 = _6554;
                              _6580 = _6474;
                              _6581 = _6572;
                              _6582 = _6560;
                              _6583 = _6575;
                              __defer_6463_6576 = true;
                            } else {
                              _6588 = _6554;
                              _6589 = _6572;
                              _6590 = _6560;
                              _6591 = _6575;
                              __defer_6463_6587 = true;
                            }
                          } else {
                            if (_6477) {
                              _6481 = saturate(_6331 + 0.5f);  // [sem: expr_sat]
                              _6487 = max(_6423, 0.0001f);
                              _6490 = ((max(_6424, 0.0001f) - _6487) * exp2(log2(_6481) * max(_6425, 0.0001f))) + _6487;
                              _6492 = atan(_6335 / _6327);
                              _6495 = (_6327 < 0.0f);
                              _6496 = (_6327 == 0.0f);
                              _6497 = (_6335 >= 0.0f);
                              _6498 = (_6335 < 0.0f);
                              _6508 = max(((float)((uint)((uint)(_6402)))), 1.0f);
                              _6509 = _6481 * _6406;
                              _6520 = _6490 * _6399;
                              _6522 = max((_6490 - _6520), 0.0f);
                              _6523 = _6470 - _6522;
                              _6524 = _6522 * (acos(min(max(cos(((((_6509 * -6.2831855f) - _6475) + select(and(_6496, _6497), 1.5707964f, select(and(_6496, _6498), -1.5707964f, select(and(_6495, _6498), (_6492 + -3.1415927f), select(and(_6495, _6497), (_6492 + 3.1415927f), _6492))))) * _6508) + _6409), -1.0f), 1.0f)) / _6508);
                              _6529 = _6470 - _6490;
                              _6538 = saturate(1.0f - (_6470 / _6490));  // [sem: expr_sat]
                              _6541 = ((_6538 + _6509) * _6404) - _6475;
                              _6542 = sin(_6541);
                              _6543 = cos(_6541);
                              _6577 = ((saturate(_6407) * (((-0.0f - _6529) - _6520) + sqrt((_6523 * _6523) + (_6524 * _6524)))) + _6529);
                              _6578 = _6490;
                              _6579 = 0.0f;
                              _6580 = _6538;
                              _6581 = ((_6543 * _6327) - (_6542 * _6335));
                              _6582 = _6331;
                              _6583 = ((_6543 * _6335) + (_6542 * _6327));
                              __defer_6463_6576 = true;
                            } else {
                              _6588 = 0.0f;
                              _6589 = _6327;
                              _6590 = _6331;
                              _6591 = _6335;
                              __defer_6463_6587 = true;
                            }
                          }
                          if (__defer_6463_6576) {
                            _6603 = _6578;
                            _6604 = _6579;
                            _6605 = _6580;
                            _6606 = _6581;
                            _6607 = _6582;
                            _6608 = _6583;
                            _6609 = max(_6577, ((_6337 * 2.0f) + -1.0f));
                          }
                          if (__defer_6463_6587) {
                            _6592 = _6589 * 2.0f;
                            _6593 = _6590 * 2.0f;
                            _6594 = _6591 * 2.0f;
                            _6603 = 1.0f;
                            _6604 = _6588;
                            _6605 = _6474;
                            _6606 = _6589;
                            _6607 = _6590;
                            _6608 = _6591;
                            _6609 = (sqrt(((_6593 * _6593) + (_6592 * _6592)) + (_6594 * _6594)) + -1.0f);
                          }
                          if (_6392 > 0.0f) {
                            _6612 = _6465 * _6415;
                            _6616 = max(_6391, 0.0001f);
                            _6634 = (_6609 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6612 * _6419) + _6393) + (_6616 * _6606)), (((_6612 * _6420) + _6394) + (_6616 * _6607)), (((_6612 * _6421) + _6398) + (_6616 * _6608))), 0.0f)).x) + -0.5f) * _6392));
                          } else {
                            _6634 = _6609;
                          }
                          if (and(_6476, (_6407 > 0.0f))) {
                            _6639 = atan(_6335 / _6327);
                            _6642 = (_6327 < 0.0f);
                            _6643 = (_6327 == 0.0f);
                            _6644 = (_6335 >= 0.0f);
                            _6645 = (_6335 < 0.0f);
                            _6667 = (_6634 - (((_6407 * 0.5f) * _6605) * cos(((((_6470 * _6406) - _6475) + select(and(_6643, _6644), 1.5707964f, select(and(_6643, _6645), -1.5707964f, select(and(_6642, _6645), (_6639 + -3.1415927f), select(and(_6642, _6644), (_6639 + 3.1415927f), _6639))))) * max(((float)((uint)((uint)(_6402)))), 1.0f)) + _6409)));
                          } else {
                            _6667 = _6634;
                          }
                          if (and(_6477, (_6426 > 0.0f))) {
                            _6675 = max(_6667, ((_6603 * _6426) - _6470));
                          } else {
                            _6675 = _6667;
                          }
                          _6677 = max(_6389, 0.0001f);
                          _6683 = saturate((((_6388 - (_6604 * _6414)) + _6675) + _6677) / (_6677 * 2.0f));  // [sem: expr_sat]
                          _6688 = 1.0f - ((_6683 * _6683) * (3.0f - (_6683 * 2.0f)));
                          if (!or((_6688 >= 1.0f), or((_6397 <= 0.0f), (_6688 <= 0.0f)))) {
                            _6695 = _6465 * _6416;
                            _6699 = max(_6396, 0.0001f);
                            // [sem: expr_sat]
                            _6723 = saturate(_6688 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6695 * _6419) + _6393) + (_6699 * _6606)), (((_6695 * _6420) + _6394) + (_6699 * _6607)), (((_6695 * _6421) + _6398) + (_6699 * _6608))), 0.0f)).x) * _6397) * saturate(1.0f - abs((_6688 * 2.0f) + -1.0f))));
                          } else {
                            _6723 = _6688;  // [sem: expr_sat]
                          }
                          _6728 = (((_6358 * _6387) * _6723) + _6299);
                        }
                      }
                    } else {
                      _6728 = _6299;
                    }
                  } else {
                    _6728 = _6299;
                  }
                } else {
                  _6728 = _6299;
                }
                _6729 = (int)(_6300) + (int)(1);
                if ((uint)_6729 < (uint)16) {
                  _6299 = _6728;
                  _6300 = _6729;
                  continue;
                } else {
                  _6732 = _6728;
                }
              } else {
                _6732 = _6299;
              }
              break;
              break;
            }
            _6735 = saturate(_6732);  // [sem: _6732_sat]
          } else {
            _6735 = 0.0f;  // [sem: _6732_sat]
          }
          _6738 = _viewPos.y;
          _6739 = _5840 - _6738;
          _6742 = sqrt(_6072 + (_6739 * _6739));
          _6746 = _heightFogScale;
          _6748 = max(1e-06f, (_6746 * 0.0025f));
          _6749 = _6748 * _5845;
          _6750 = _6748 * _5846;
          _6751 = _6748 * _5839;
          _6752 = _6748 * _5840;
          _6753 = _6748 * _5841;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _6774 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6751 * 6.393882f) - (_6749 * 1.871f)), (_6752 * 6.393882f), ((_6753 * 6.393882f) - (_6750 * 1.871f))), 0.0f);
          _6780 = _heightFogNoiseRange_reserved.x;
          _6782 = saturate(1.0f - _6780);  // [sem: expr_sat]
          _6787 = _heightFogBaseline;
          _6790 = _heightFogFalloff;
          _6795 = _heightFogDensity;
          _6799 = (((saturate(_6742 * 0.0078125f) * 2.0f) * exp2((_6790 * -0.14426951f) * max(0.001f, (_6053 - _6787)))) * ((((1.0f - _6782) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6751 * 0.5127f) - _6749), (_6752 * 0.5127f), ((_6753 * 0.5127f) - _6750)), 0.0f)).x))) * (((0.5f - _6774.x) * saturate((_6742 + -300.0f) * 0.0025f)) + _6774.x)) + _6782)) * _6795;
          _6800 = _5840 - _6075;
          _6802 = (_6800 + _6079) / _6091;
          _6805 = or((_6051 > 0.0f), (_6051 > _6047));
          _6806 = select(_6805, _6050, _6046);
          _6807 = select(_6805, _6051, _6047);
          _6808 = select(_6805, _6052, _6048);
          _6809 = (_6807 > 0.0f);
          _6818 = ((0.5f - (((float)((int)((int)((int)(uint)(_6809)) - (int)((int)(uint)((int)(_6807 < 0.0f)))))) * 0.5f)) * _6091) + _6080;
          if (_5840 < _6080) {
            _6821 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6806, _6807, _6808));
            _6827 = select((abs(_6821) < 1e-08f), 1e+08f, ((_6818 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5839, _5840, _5841))) / _6821));
            _6833 = ((_6827 * _6806) + _5839);
            _6834 = _6818;
            _6835 = ((_6827 * _6808) + _5841);
          } else {
            _6833 = _5839;
            _6834 = _5840;
            _6835 = _5841;
          }
          _6848 = _cloudScatteringCoefficient;
          _6849 = _distanceScale;
          _6850 = _6848 / _6849;
          _6855 = abs(_6807);
          _6857 = saturate(_6855 * 4.0f);  // [sem: expr_sat]
          _6859 = (_6857 * _6857) * exp2(((_6849 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6833 - _6066) * 5e-05f) + 0.5f), ((_6834 - _6075) / _6091), (((_6835 - _6067) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6850);
          _6865 = ((1.0f - _6859) * saturate((_6800 - _6091) * 0.1f)) + _6859;
          _6868 = -0.0f - _6850;
          _6869 = (log2(_6865) * 0.6931472f) / _6868;
          _6873 = (log2(max(_6865, 0.5f)) * 0.6931472f) / _6868;
          bool __branch_chain_6832;
          if (and((_6802 >= 0.0f), (_6802 <= 1.0f))) {
            _6880 = 16;
            __branch_chain_6832 = true;
          } else {
            if (_6735 > 0.001f) {
              _6880 = 8;
              __branch_chain_6832 = true;
            } else {
              _9343 = _6869;
              _9344 = _6873;
              __branch_chain_6832 = false;
            }
          }
          if (__branch_chain_6832) {
            if (saturate(_6735 + (_6285 * _6273)) > 0.001f) {
              _6884 = _cloudDensityVolumeInfo.y;
              if (or((!(_6735 > 0.001f)), ((_6880 & _6884) == 0))) {
                _6978 = (_5840 - _6080) / _6091;
                if (and(and((_6978 >= 0.0f), (_6978 <= 1.0f)), (_6855 > 0.001f))) {
                  _6993 = min(300.0f, (((_6080 - _5840) + select(_6809, _6091, 0.0f)) / _6807));
                } else {
                  _6993 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6288)) + (uint)(-1))) > (uint)15)) {
                  if ((_6884 & 1) == 0) {
                    _7198 = 0.0f;
                    _7199 = 3.4028235e+38f;
                    _7200 = ((int)((uint)((uint)(1) << (_6288 & 31)) + (uint)(-1)));
                  } else {
                    _7005 = 0;
                    _7006 = 3.4028235e+38f;
                    _7007 = 0.0f;
                    _7008 = 0;
                    while(true) {
                      if ((uint)_7005 < (uint)_6288) {
                        _7013 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[0].x;
                        _7014 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[1].x;
                        _7015 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[2].x;
                        _7017 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[0].y;
                        _7018 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[1].y;
                        _7019 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[2].y;
                        _7021 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[0].z;
                        _7022 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[1].z;
                        _7023 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[2].z;
                        _7025 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[0].w;
                        _7026 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[1].w;
                        _7027 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7005]._relativeWorldToLocal)[2].w;
                        _7031 = mad(_7021, _5841, mad(_7017, _5840, (_7013 * _5839))) + _7025;
                        _7035 = mad(_7022, _5841, mad(_7018, _5840, (_7014 * _5839))) + _7026;
                        _7039 = mad(_7023, _5841, mad(_7019, _5840, (_7015 * _5839))) + _7027;
                        _7042 = mad(_7021, _6808, mad(_7017, _6807, (_7013 * _6806)));
                        _7045 = mad(_7022, _6808, mad(_7018, _6807, (_7014 * _6806)));
                        _7048 = mad(_7023, _6808, mad(_7019, _6807, (_7015 * _6806)));
                        _7049 = abs(_7042);
                        bool __defer_7010_7054 = false;
                        if (!(_7049 < 1e-06f) || !(abs(_7031) > 0.5f)) {
                          __defer_7010_7054 = true;
                        } else {
                          _7188 = _7006;
                          _7189 = _7007;
                          _7190 = _7008;
                        }
                        if (__defer_7010_7054) {
                          _7055 = abs(_7045);
                          bool __defer_7054_7060 = false;
                          if (!(_7055 < 1e-06f) || !(abs(_7035) > 0.5f)) {
                            __defer_7054_7060 = true;
                          } else {
                            _7188 = _7006;
                            _7189 = _7007;
                            _7190 = _7008;
                          }
                          if (__defer_7054_7060) {
                            _7061 = abs(_7048);
                            bool __defer_7060_7066 = false;
                            if (!(_7061 < 1e-06f) || !(abs(_7039) > 0.5f)) {
                              __defer_7060_7066 = true;
                            } else {
                              _7188 = _7006;
                              _7189 = _7007;
                              _7190 = _7008;
                            }
                            if (__defer_7060_7066) {
                              _7076 = max(_7049, 1e-06f) * select((_7042 < 0.0f), -1.0f, 1.0f);
                              _7077 = max(_7055, 1e-06f) * select((_7045 < 0.0f), -1.0f, 1.0f);
                              _7078 = max(_7061, 1e-06f) * select((_7048 < 0.0f), -1.0f, 1.0f);
                              _7082 = (-0.5f - _7031) / _7076;
                              _7083 = (-0.5f - _7035) / _7077;
                              _7084 = (-0.5f - _7039) / _7078;
                              _7088 = (0.5f - _7031) / _7076;
                              _7089 = (0.5f - _7035) / _7077;
                              _7090 = (0.5f - _7039) / _7078;
                              _7101 = max(max(max(min(_7082, _7088), min(_7083, _7089)), min(_7084, _7090)), 0.0f);
                              _7102 = min(min(min(max(_7082, _7088), max(_7083, _7089)), max(_7084, _7090)), 3.4028235e+38f);
                              if (!(_7102 < _7101)) {
                                _7106 = __3__37__0__0__g_cloudDensityVolumes[_7005]._shapeParameter.z;
                                _7107 = __3__37__0__0__g_cloudDensityVolumes[_7005]._shapeParameter.w;
                                _7109 = __3__37__0__0__g_cloudDensityVolumes[_7005]._macroNoiseParameter.y;
                                _7111 = __3__37__0__0__g_cloudDensityVolumes[_7005]._modeParameter.x;
                                _7114 = __3__37__0__0__g_cloudDensityVolumes[_7005]._tornadoParameter.x;
                                _7115 = __3__37__0__0__g_cloudDensityVolumes[_7005]._tornadoParameter.y;
                                _7120 = (max(_7109, 0.0f) * 0.5f) + (max(_7107, 0.0001f) - _7106);
                                if (_7111 == 1) {
                                  _7125 = __3__37__0__0__g_cloudDensityVolumes[_7005]._animationParameter.x;
                                  _7126 = __3__37__0__0__g_cloudDensityVolumes[_7005]._spiralParameter.z;
                                  _7127 = __3__37__0__0__g_cloudDensityVolumes[_7005]._spiralParameter.y;
                                  _7129 = __3__37__0__0__g_cloudDensityVolumes[_7005]._vortexParameter.w;
                                  _7148 = (((_7120 + 1.001f) + max(_7125, 0.0f)) + (max(_7129, 0.0f) * 0.5f));
                                  _7149 = (1.0f / max(max(_7127, _7126), 0.0001f));
                                } else {
                                  if (_7111 == 2) {
                                    _7148 = ((_7120 + 0.001f) + max(max(_7114, _7115), 0.0001f));
                                    _7149 = 0.0f;
                                  } else {
                                    _7148 = (_7120 + 1.001f);
                                    _7149 = 1.0f;
                                  }
                                }
                                _7150 = _7148 * 0.5f;
                                if (!(_7150 <= 0.0f)) {
                                  _7153 = _7149 * _7035;
                                  _7154 = _7149 * _7045;
                                  _7155 = dot(float3(_7042, _7154, _7048), float3(_7042, _7154, _7048));
                                  _7158 = dot(float3(_7031, _7153, _7039), float3(_7031, _7153, _7039)) - (_7150 * _7150);
                                  bool __defer_7152_7178 = false;
                                  if (_7155 < 1e-12f) {
                                    _7179 = (_7158 < 0.0f);
                                    _7180 = _7101;
                                    _7181 = _7102;
                                    __defer_7152_7178 = true;
                                  } else {
                                    _7163 = dot(float3(_7031, _7153, _7039), float3(_7042, _7154, _7048));
                                    _7166 = (_7163 * _7163) - (_7158 * _7155);
                                    if (!(_7166 < 0.0f)) {
                                      _7169 = sqrt(_7166);
                                      _7173 = max(_7101, (((-0.0f - _7163) - _7169) / _7155));
                                      _7176 = min(_7102, ((_7169 - _7163) / _7155));
                                      _7179 = (_7176 >= _7173);
                                      _7180 = _7173;
                                      _7181 = _7176;
                                      __defer_7152_7178 = true;
                                    } else {
                                      _7188 = _7006;
                                      _7189 = _7007;
                                      _7190 = _7008;
                                    }
                                  }
                                  if (__defer_7152_7178) {
                                    if (_7179) {
                                      _7188 = min(_7006, _7180);
                                      _7189 = max(_7007, _7181);
                                      _7190 = ((int)(_7008) | (int)((int)((uint)(1) << _7005)));
                                    } else {
                                      _7188 = _7006;
                                      _7189 = _7007;
                                      _7190 = _7008;
                                    }
                                  }
                                } else {
                                  _7188 = _7006;
                                  _7189 = _7007;
                                  _7190 = _7008;
                                }
                              } else {
                                _7188 = _7006;
                                _7189 = _7007;
                                _7190 = _7008;
                              }
                            }
                          }
                        }
                        _7191 = (int)(_7005) + (int)(1);
                        if ((uint)_7191 < (uint)16) {
                          _7005 = _7191;
                          _7006 = _7188;
                          _7007 = _7189;
                          _7008 = _7190;
                          continue;
                        } else {
                          _7194 = _7188;
                          _7195 = _7189;
                          _7196 = _7190;
                        }
                      } else {
                        _7194 = _7006;
                        _7195 = _7007;
                        _7196 = _7008;
                      }
                      _7198 = _7194;
                      _7199 = _7195;
                      _7200 = _7196;
                      break;
                    }
                  }
                } else {
                  _7198 = 3.4028235e+38f;
                  _7199 = 0.0f;
                  _7200 = 0;
                }
                _7201 = _6993 * 0.2f;
                _7205 = _6993 * 0.1f;
                _7213 = _climateTextureSize.x;
                _7214 = _climateTextureSize.y;
                _7217 = (float)((int)((int)(_7213) >> 1));
                _7218 = (float)((int)((int)(_7214) >> 1));
                _7219 = _climateTextureOnePixelMeter.x;
                _7220 = _climateTextureOnePixelMeter.y;
                _7225 = (float)((int)(_7213));
                _7226 = (float)((int)(_7214));
                _7235 = 0.0f;
                _7236 = _7201;
                _7237 = (_7201 * _6806);
                _7238 = (_7201 * _6807);
                _7239 = (_7201 * _6808);
                _7240 = _7205;
                _7241 = ((_7205 * _6806) + _5839);
                _7242 = ((_7205 * _6807) + _5840);
                _7243 = ((_7205 * _6808) + _5841);
                _7244 = 0;
                while(true) {
                  _7248 = select(and((_7240 >= _7198), (_7240 <= _7199)), _7200, 0);
                  _7249 = _7242 + _5802;
                  _7253 = (_7243 * _7243) + (_7241 * _7241);
                  _7257 = _earthRadius;
                  _7258 = -0.0f - _7257;
                  _7259 = sqrt(_7253 + (_7249 * _7249)) - _7257;
                  _7261 = _viewPos.x;
                  _7262 = _viewPos.z;
                  _7263 = _7241 - _7261;
                  _7264 = _7243 - _7262;
                  _7268 = sqrt((_7263 * _7263) + (_7264 * _7264));
                  _7270 = _cloudAltitude;
                  _7274 = max(((_7268 * _7268) + -400000.0f), 0.0f) * 1e-06f;
                  _7278 = _cloudThickness;
                  _7279 = ((_7259 - _7270) + _7274) / _7278;
                  _7280 = (_7248 == 0);
                  bool __defer_7234_7976 = false;
                  bool __defer_7234_7293 = false;
                  if (!(_7280) || ((_7280) && (!(or((_7279 < 0.0f), (_7279 > 1.0f)))))) {
                    __defer_7234_7293 = true;
                  } else {
                    bool __branch_chain_7285;
                    if (!and((_7240 > _7199), (_7259 > (_7278 + _7270)))) {
                      _7977 = _7235;
                      __branch_chain_7285 = true;
                    } else {
                      if (!(dot(float3(_7241, _7249, _7243), float3(_6806, _6807, _6808)) >= 0.0f)) {
                        _7977 = _7235;
                        __branch_chain_7285 = true;
                      } else {
                        _7989 = _7235;
                        __branch_chain_7285 = false;
                      }
                    }
                    if (__branch_chain_7285) {
                      __defer_7234_7976 = true;
                    }
                  }
                  if (__defer_7234_7293) {
                    _7294 = _7270 - _7274;
                    _7296 = _cloudAlpha;
                    _7298 = _cloudDetailScale;
                    _7299 = _7298 * 0.004f;
                    _7300 = _cloudDetailRatio;
                    _7301 = _cloudBaseScale;
                    _7302 = _7301 * 0.0004f;
                    _7303 = _cloudBaseContrast;
                    _7304 = _7257 + _7242;
                    _7310 = ((_7258 - _7294) + sqrt(_7253 + (_7304 * _7304))) / _7278;
                    if (!or((_7310 < 0.0f), (_7310 > 1.0f))) {
                      _7317 = _cloudBaseDensity;
                      _7323 = _cloudSeed;
                      _7325 = _time.x;
                      _7326 = _cloudFlow;
                      _7327 = _cloudScrollMultiplier;
                      _7331 = (((_7327 * 0.001f) * _7326) * _7325) + _7323;
                      _7332 = _7242 - _7294;
                      _7333 = _7302 * _7241;
                      _7335 = _7302 * _7243;
                      _7336 = (_7302 * _7332) - _7331;
                      _7338 = _cloudScroll.x;
                      _7339 = _cloudScroll.y;
                      _7340 = _7301 * -0.0019999999f;
                      _7341 = _7338 * _7340;
                      _7342 = _7339 * _7340;
                      _7349 = _7338 * _7302;
                      _7350 = _7339 * _7302;
                      _7353 = (_7349 * -0.9863413f) - (_7350 * 0.3600427f);
                      _7356 = (_7349 * 0.3600427f) - (_7350 * 0.9863413f);
                      _7370 = 1.0f - sqrt(saturate((1.0f - _7310) * 1.4285715f));
                      _7372 = saturate(_7310 * 10.0f);  // [sem: expr_sat]
                      _7376 = max((_7370 * 0.5f), ((_7370 * _7370) * _7370));
                      _7377 = (_7303 * 10.0f) + 1.0f;
                      _7379 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_7217 + (_5839 / _7219)) / _7225), (1.0f - ((_7218 + (_5841 / _7220)) / _7226))), 0.0f))).x) + -1.55f) + (saturate((_7317 * 0.5f) + 0.175f) * 3.0f);
                      _7389 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7333 * 0.7f) + 0.37f) + _7353), (_7336 + 0.29f), (((_7335 * 0.7f) + 0.71f) + _7356)), 0.0f)).x) + -0.5f) + (_7379 / _7377)) * ((_7303 * 12.857142f) + 1.2857143f)) - _7376) * _7372;
                      _7396 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7341 + _7333), _7336, (_7342 + _7335)), 0.0f)).x) + -0.5f) * _7377) + _7379) - _7376) * _7372;
                      if (!and((_7389 <= 0.0f), (_7396 <= 0.0f))) {
                        _7401 = _7299 * _7241;
                        _7403 = _7299 * _7243;
                        _7404 = _7299 / _7302;
                        _7409 = (_7299 * _7332) - (_7404 * _7331);
                        _7418 = saturate(max((_7268 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7420 = 1.884f - (_7418 * 1.413f);
                        _7421 = _7420 * _7299;
                        _7422 = _7421 * _7241;
                        _7424 = _7421 * _7243;
                        _7428 = -1.2355001f - (_7418 * 0.7065f);
                        _7429 = _7349 * _7428;
                        _7430 = _7350 * _7428;
                        _7438 = (_7421 * _7332) - ((_7331 * 4.355f) * _7404);
                        _7446 = (saturate(_7310 * 4.0f) * 0.8f) + 0.2f;
                        _7447 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7429 + (_7420 * _7341)) * _7404) + _7422), _7438, (((_7430 + (_7420 * _7342)) * _7404) + _7424)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7404 * _7341) + _7401), _7409, ((_7404 * _7342) + _7403)), 0.0f)).x))) * _7446;
                        _7448 = _7353 * 1.4285715f;
                        _7449 = _7356 * 1.4285715f;
                        [branch]
                        if (_7389 > 0.0f) {
                          _7472 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7404 * _7448) + _7401), _7409, ((_7404 * _7449) + _7403)), 0.0f)).x)) * _7446) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7429 + (_7420 * _7448)) * _7404) + _7422), _7438, (((_7430 + (_7420 * _7449)) * _7404) + _7424)), 0.0f)).x));
                        } else {
                          _7472 = 0.0f;
                        }
                        _7475 = ((_7418 * 0.4f) + 0.1f) * _7300;
                        _7476 = _7472 * _7475;
                        _7481 = _7447 * _7475;
                        _7486 = _7472 * _7300;
                        _7491 = _7447 * _7300;
                        _7507 = ((1.0f - ((1.0f - saturate((_7396 - _7481) / (1.0f - _7481))) * (1.0f - saturate((_7389 - _7476) / (1.0f - _7476))))) * _7296);
                        _7508 = ((1.0f - ((1.0f - saturate((_7396 - _7491) / (1.0f - _7491))) * (1.0f - saturate((_7389 - _7486) / (1.0f - _7486))))) * _7296);
                      } else {
                        _7507 = 0.0f;
                        _7508 = 0.0f;
                      }
                    } else {
                      _7507 = 0.0f;
                      _7508 = 0.0f;
                    }
                    _7510 = _cloudDensityVolumeInfo.x;
                    _7512 = select(((uint)_7510 < (uint)17), _7510, 0);
                    if (!or(_7280, (_7512 == 0))) {
                      _7516 = _cloudDensityVolumeInfo.y;
                      _7518 = ((_7516 & 32) != 0);
                      _7520 = 0.0f;
                      _7521 = 0;
                      while(true) {
                        if ((uint)_7521 < (uint)_7512) {
                          if (!((((int)((uint)(1) << _7521)) & _7248) == 0)) {
                            _7530 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[0].x;
                            _7531 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[1].x;
                            _7532 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[2].x;
                            _7534 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[0].y;
                            _7535 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[1].y;
                            _7536 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[2].y;
                            _7538 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[0].z;
                            _7539 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[1].z;
                            _7540 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[2].z;
                            _7542 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[0].w;
                            _7543 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[1].w;
                            _7544 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7521]._relativeWorldToLocal)[2].w;
                            _7548 = mad(_7538, _7243, mad(_7534, _7242, (_7530 * _7241))) + _7542;
                            _7552 = mad(_7539, _7243, mad(_7535, _7242, (_7531 * _7241))) + _7543;
                            _7556 = mad(_7540, _7243, mad(_7536, _7242, (_7532 * _7241))) + _7544;
                            _7558 = abs(_7552);
                            _7564 = max((abs(_7548) + -0.5f), max((_7558 + -0.5f), (abs(_7556) + -0.5f)));
                            if (!(_7564 >= 0.0f)) {
                              _7568 = __3__37__0__0__g_cloudDensityVolumes[_7521]._shapeParameter.y;
                              _7571 = max((saturate(_7568) * 0.5f), 0.0001f);
                              _7574 = saturate((_7571 + _7564) / _7571);  // [sem: expr_sat]
                              _7579 = 1.0f - ((_7574 * _7574) * (3.0f - (_7574 * 2.0f)));
                              if (!(_7579 <= 0.0f)) {
                                bool __defer_7581_7607 = false;
                                if (!(_7518) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7548 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7552 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7556 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7521)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7581_7607 = true;
                                } else {
                                  _7950 = _7520;
                                }
                                if (__defer_7581_7607) {
                                  _7608 = __3__37__0__0__g_cloudDensityVolumes[_7521]._shapeParameter.x;
                                  _7609 = __3__37__0__0__g_cloudDensityVolumes[_7521]._shapeParameter.z;
                                  _7610 = __3__37__0__0__g_cloudDensityVolumes[_7521]._shapeParameter.w;
                                  _7612 = __3__37__0__0__g_cloudDensityVolumes[_7521]._macroNoiseParameter.x;
                                  _7613 = __3__37__0__0__g_cloudDensityVolumes[_7521]._macroNoiseParameter.y;
                                  _7614 = __3__37__0__0__g_cloudDensityVolumes[_7521]._macroNoiseParameter.z;
                                  _7615 = __3__37__0__0__g_cloudDensityVolumes[_7521]._macroNoiseParameter.w;
                                  _7617 = __3__37__0__0__g_cloudDensityVolumes[_7521]._detailNoiseParameter.x;
                                  _7618 = __3__37__0__0__g_cloudDensityVolumes[_7521]._detailNoiseParameter.y;
                                  _7619 = __3__37__0__0__g_cloudDensityVolumes[_7521]._detailNoiseParameter.z;
                                  _7620 = __3__37__0__0__g_cloudDensityVolumes[_7521]._detailNoiseParameter.w;
                                  _7622 = __3__37__0__0__g_cloudDensityVolumes[_7521]._modeParameter.x;
                                  _7623 = __3__37__0__0__g_cloudDensityVolumes[_7521]._modeParameter.y;
                                  _7625 = __3__37__0__0__g_cloudDensityVolumes[_7521]._vortexParameter.x;
                                  _7626 = __3__37__0__0__g_cloudDensityVolumes[_7521]._vortexParameter.y;
                                  _7627 = __3__37__0__0__g_cloudDensityVolumes[_7521]._vortexParameter.z;
                                  _7628 = __3__37__0__0__g_cloudDensityVolumes[_7521]._vortexParameter.w;
                                  _7630 = __3__37__0__0__g_cloudDensityVolumes[_7521]._spiralParameter.x;
                                  _7631 = __3__37__0__0__g_cloudDensityVolumes[_7521]._spiralParameter.y;
                                  _7632 = __3__37__0__0__g_cloudDensityVolumes[_7521]._spiralParameter.z;
                                  _7633 = __3__37__0__0__g_cloudDensityVolumes[_7521]._spiralParameter.w;
                                  _7635 = __3__37__0__0__g_cloudDensityVolumes[_7521]._animationParameter.x;
                                  _7636 = __3__37__0__0__g_cloudDensityVolumes[_7521]._animationParameter.y;
                                  _7637 = __3__37__0__0__g_cloudDensityVolumes[_7521]._animationParameter.z;
                                  _7638 = __3__37__0__0__g_cloudDensityVolumes[_7521]._animationParameter.w;
                                  _7640 = __3__37__0__0__g_cloudDensityVolumes[_7521]._flowParameter.x;
                                  _7641 = __3__37__0__0__g_cloudDensityVolumes[_7521]._flowParameter.y;
                                  _7642 = __3__37__0__0__g_cloudDensityVolumes[_7521]._flowParameter.z;
                                  _7644 = __3__37__0__0__g_cloudDensityVolumes[_7521]._tornadoParameter.x;
                                  _7645 = __3__37__0__0__g_cloudDensityVolumes[_7521]._tornadoParameter.y;
                                  _7646 = __3__37__0__0__g_cloudDensityVolumes[_7521]._tornadoParameter.z;
                                  _7647 = __3__37__0__0__g_cloudDensityVolumes[_7521]._tornadoParameter.w;
                                  bool __defer_7607_7684 = false;
                                  if (_7518) {
                                    __defer_7607_7684 = true;
                                  } else {
                                    _7653 = (max(_7613, 0.0f) * 0.5f) + (max(_7610, 0.0001f) - _7609);
                                    if (_7622 == 1) {
                                      _7675 = (((_7653 + 1.001f) + max(_7635, 0.0f)) + (max(_7628, 0.0f) * 0.5f));
                                      _7676 = (1.0f / max(max(_7631, _7632), 0.0001f));
                                    } else {
                                      if (_7622 == 2) {
                                        _7675 = ((_7653 + 0.001f) + max(max(_7644, _7645), 0.0001f));
                                        _7676 = 0.0f;
                                      } else {
                                        _7675 = (_7653 + 1.001f);
                                        _7676 = 1.0f;
                                      }
                                    }
                                    _7677 = _7675 * 0.5f;
                                    _7678 = _7676 * _7552;
                                    if (_7677 > 0.0f) {
                                      if (dot(float3(_7548, _7678, _7556), float3(_7548, _7678, _7556)) < (_7677 * _7677)) {
                                        __defer_7607_7684 = true;
                                      } else {
                                        _7950 = _7520;
                                      }
                                    } else {
                                      _7950 = _7520;
                                    }
                                  }
                                  if (__defer_7607_7684) {
                                    _7686 = _time.x;
                                    _7691 = sqrt((_7556 * _7556) + (_7548 * _7548)) * 2.0f;
                                    _7695 = saturate(1.0f - (_7691 / max(_7626, 0.0001f)));  // [sem: expr_sat]
                                    _7696 = _7686 * _7638;
                                    _7697 = (_7622 == 1);
                                    _7698 = (_7622 == 2);
                                    bool __defer_7684_7808 = false;
                                    bool __defer_7684_7797 = false;
                                    if (_7697) {
                                      _7775 = exp2(log2(_7695) * max(_7633, 0.0001f));
                                      _7777 = max(_7632, 0.0001f);
                                      _7781 = _7552 / (((max(_7631, 0.0001f) - _7777) * _7775) + _7777);
                                      _7788 = (((_7695 * _7695) * _7625) * ((_7691 * _7627) + _7552)) - (_7695 * _7696);
                                      _7789 = sin(_7788);
                                      _7790 = cos(_7788);
                                      _7793 = (_7790 * _7548) - (_7789 * _7556);
                                      _7796 = (_7790 * _7556) + (_7789 * _7548);
                                      if (_7698) {
                                        _7798 = 0.0f;
                                        _7799 = 1.0f;
                                        _7800 = _7775;
                                        _7801 = _7695;
                                        _7802 = _7793;
                                        _7803 = _7781;
                                        _7804 = _7796;
                                        __defer_7684_7797 = true;
                                      } else {
                                        _7809 = _7775;
                                        _7810 = _7793;
                                        _7811 = _7781;
                                        _7812 = _7796;
                                        __defer_7684_7808 = true;
                                      }
                                    } else {
                                      if (_7698) {
                                        _7702 = saturate(_7552 + 0.5f);  // [sem: expr_sat]
                                        _7708 = max(_7644, 0.0001f);
                                        _7711 = ((max(_7645, 0.0001f) - _7708) * exp2(log2(_7702) * max(_7646, 0.0001f))) + _7708;
                                        _7713 = atan(_7556 / _7548);
                                        _7716 = (_7548 < 0.0f);
                                        _7717 = (_7548 == 0.0f);
                                        _7718 = (_7556 >= 0.0f);
                                        _7719 = (_7556 < 0.0f);
                                        _7729 = max(((float)((uint)((uint)(_7623)))), 1.0f);
                                        _7730 = _7702 * _7627;
                                        _7741 = _7711 * _7620;
                                        _7743 = max((_7711 - _7741), 0.0f);
                                        _7744 = _7691 - _7743;
                                        _7745 = _7743 * (acos(min(max(cos(((((_7730 * -6.2831855f) - _7696) + select(and(_7717, _7718), 1.5707964f, select(and(_7717, _7719), -1.5707964f, select(and(_7716, _7719), (_7713 + -3.1415927f), select(and(_7716, _7718), (_7713 + 3.1415927f), _7713))))) * _7729) + _7630), -1.0f), 1.0f)) / _7729);
                                        _7750 = _7691 - _7711;
                                        _7759 = saturate(1.0f - (_7691 / _7711));  // [sem: expr_sat]
                                        _7762 = ((_7759 + _7730) * _7625) - _7696;
                                        _7763 = sin(_7762);
                                        _7764 = cos(_7762);
                                        _7798 = ((saturate(_7628) * (((-0.0f - _7750) - _7741) + sqrt((_7744 * _7744) + (_7745 * _7745)))) + _7750);
                                        _7799 = _7711;
                                        _7800 = 0.0f;
                                        _7801 = _7759;
                                        _7802 = ((_7764 * _7548) - (_7763 * _7556));
                                        _7803 = _7552;
                                        _7804 = ((_7764 * _7556) + (_7763 * _7548));
                                        __defer_7684_7797 = true;
                                      } else {
                                        _7809 = 0.0f;
                                        _7810 = _7548;
                                        _7811 = _7552;
                                        _7812 = _7556;
                                        __defer_7684_7808 = true;
                                      }
                                    }
                                    if (__defer_7684_7797) {
                                      _7824 = _7799;
                                      _7825 = _7800;
                                      _7826 = _7801;
                                      _7827 = _7802;
                                      _7828 = _7803;
                                      _7829 = _7804;
                                      _7830 = max(_7798, ((_7558 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7684_7808) {
                                      _7813 = _7810 * 2.0f;
                                      _7814 = _7811 * 2.0f;
                                      _7815 = _7812 * 2.0f;
                                      _7824 = 1.0f;
                                      _7825 = _7809;
                                      _7826 = _7695;
                                      _7827 = _7810;
                                      _7828 = _7811;
                                      _7829 = _7812;
                                      _7830 = (sqrt(((_7814 * _7814) + (_7813 * _7813)) + (_7815 * _7815)) + -1.0f);
                                    }
                                    if (_7613 > 0.0f) {
                                      _7833 = _7686 * _7636;
                                      _7837 = max(_7612, 0.0001f);
                                      _7855 = (_7830 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7833 * _7640) + _7614) + (_7837 * _7827)), (((_7833 * _7641) + _7615) + (_7837 * _7828)), (((_7833 * _7642) + _7619) + (_7837 * _7829))), 0.0f)).x) + -0.5f) * _7613));
                                    } else {
                                      _7855 = _7830;
                                    }
                                    if (and(_7697, (_7628 > 0.0f))) {
                                      _7860 = atan(_7556 / _7548);
                                      _7863 = (_7548 < 0.0f);
                                      _7864 = (_7548 == 0.0f);
                                      _7865 = (_7556 >= 0.0f);
                                      _7866 = (_7556 < 0.0f);
                                      _7888 = (_7855 - (((_7628 * 0.5f) * _7826) * cos(((((_7691 * _7627) - _7696) + select(and(_7864, _7865), 1.5707964f, select(and(_7864, _7866), -1.5707964f, select(and(_7863, _7866), (_7860 + -3.1415927f), select(and(_7863, _7865), (_7860 + 3.1415927f), _7860))))) * max(((float)((uint)((uint)(_7623)))), 1.0f)) + _7630)));
                                    } else {
                                      _7888 = _7855;
                                    }
                                    if (and(_7698, (_7647 > 0.0f))) {
                                      _7896 = max(_7888, ((_7824 * _7647) - _7691));
                                    } else {
                                      _7896 = _7888;
                                    }
                                    _7898 = max(_7610, 0.0001f);
                                    _7904 = saturate((((_7609 - (_7825 * _7635)) + _7896) + _7898) / (_7898 * 2.0f));  // [sem: expr_sat]
                                    _7909 = 1.0f - ((_7904 * _7904) * (3.0f - (_7904 * 2.0f)));
                                    if (!or((_7909 >= 1.0f), or(or(((_6884 & 2) != 0), (_7618 <= 0.0f)), (_7909 <= 0.0f)))) {
                                      _7917 = _7686 * _7637;
                                      _7921 = max(_7617, 0.0001f);
                                      // [sem: expr_sat]
                                      _7945 = saturate(_7909 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7917 * _7640) + _7614) + (_7921 * _7827)), (((_7917 * _7641) + _7615) + (_7921 * _7828)), (((_7917 * _7642) + _7619) + (_7921 * _7829))), 0.0f)).x) * _7618) * saturate(1.0f - abs((_7909 * 2.0f) + -1.0f))));
                                    } else {
                                      _7945 = _7909;  // [sem: expr_sat]
                                    }
                                    _7950 = (((_7579 * _7608) * _7945) + _7520);
                                  }
                                }
                              } else {
                                _7950 = _7520;
                              }
                            } else {
                              _7950 = _7520;
                            }
                          } else {
                            _7950 = _7520;
                          }
                          _7951 = (int)(_7521) + (int)(1);
                          if ((uint)_7951 < (uint)16) {
                            _7520 = _7950;
                            _7521 = _7951;
                            continue;
                          } else {
                            _7954 = _7950;
                          }
                        } else {
                          _7954 = _7520;
                        }
                        break;
                        break;
                      }
                      _7957 = saturate(_7954);  // [sem: _7954_sat]
                    } else {
                      _7957 = 0.0f;  // [sem: _7954_sat]
                    }
                    _7959 = saturate(_7957 + _7507);  // [sem: expr_sat]
                    _7963 = _distanceScale;
                    _7964 = _cloudScatteringCoefficient;
                    _7977 = ((((exp2((((_7235 * -0.0072134747f) * _7236) * _7963) * (_7964 / _7963)) * (saturate(_7957 + _7508) - _7959)) + _7959) * _7236) + _7235);
                    __defer_7234_7976 = true;
                  }
                  if (__defer_7234_7976) {
                    _7978 = _7240 + _7236;
                    _7979 = _7241 + _7237;
                    _7980 = _7242 + _7238;
                    _7981 = _7243 + _7239;
                    _7982 = _7236 * 1.3f;
                    _7983 = _7237 * 1.3f;
                    _7984 = _7238 * 1.3f;
                    _7985 = _7239 * 1.3f;
                    _7986 = (int)(_7244) + (int)(1);
                    if ((uint)_7986 < (uint)6) {
                      _7235 = _7977;
                      _7236 = _7982;
                      _7237 = _7983;
                      _7238 = _7984;
                      _7239 = _7985;
                      _7240 = _7978;
                      _7241 = _7979;
                      _7242 = _7980;
                      _7243 = _7981;
                      _7244 = _7986;
                      continue;
                    } else {
                      _7989 = _7977;
                    }
                  }
                  break;
                  break;
                }
                _7991 = _distanceScale;
                _7995 = _cloudDensityVolumeInfo.y;
                _7999 = _climateTextureOnePixelMeter.x;
                _8000 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _8008 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5839 / _7999) + _7217) / _7225), (1.0f - (((_5841 / _8000) + _7218) / _7226))), 0.0f);
                _8012 = select(((_7995 & 4) != 0), 1, (((uint)((uint)(_7995)) >> 1) & 1));
                _8013 = _5839 + 50.0f;
                _8014 = _5840 + 200.0f;
                _8015 = _8013 - _7261;
                _8016 = _5841 - _7262;
                _8020 = sqrt((_8015 * _8015) + (_8016 * _8016));
                _8025 = _7270 - (max(((_8020 * _8020) + -400000.0f), 0.0f) * 1e-06f);
                _8027 = _cloudAlpha;
                _8029 = _cloudDetailScale;
                _8030 = _8029 * 0.004f;
                _8031 = _cloudDetailRatio;
                _8032 = _cloudBaseScale;
                _8033 = _8032 * 0.0004f;
                _8034 = _cloudBaseContrast;
                _8035 = _8034 * 10.0f;
                _8036 = _7257 + _8014;
                _8038 = _8036 * _8036;
                _8044 = ((_7258 - _8025) + sqrt(((_8013 * _8013) + _5927) + _8038)) / _7278;
                if (!or((_8044 < 0.0f), (_8044 > 1.0f))) {
                  _8050 = _cloudBaseDensity;
                  _8056 = _cloudSeed;
                  _8058 = _time.x;
                  _8059 = _cloudFlow;
                  _8060 = _cloudScrollMultiplier;
                  _8064 = (((_8060 * 0.001f) * _8059) * _8058) + _8056;
                  _8065 = _8014 - _8025;
                  _8066 = _8033 * _8013;
                  _8068 = _8033 * _5841;
                  _8069 = (_8033 * _8065) - _8064;
                  _8070 = _cloudScroll.x;
                  _8071 = _cloudScroll.y;
                  _8072 = _8032 * -0.0019999999f;
                  _8073 = _8072 * _8070;
                  _8074 = _8072 * _8071;
                  _8081 = _8033 * _8070;
                  _8082 = _8033 * _8071;
                  _8085 = (_8081 * -0.9863413f) - (_8082 * 0.3600427f);
                  _8088 = (_8081 * 0.3600427f) - (_8082 * 0.9863413f);
                  _8102 = 1.0f - sqrt(saturate((1.0f - _8044) * 1.4285715f));
                  _8104 = saturate(_8044 * 10.0f);  // [sem: expr_sat]
                  _8108 = max((_8102 * 0.5f), ((_8102 * _8102) * _8102));
                  _8109 = _8035 + 1.0f;
                  _8111 = (_8008.x + -1.55f) + (saturate((_8050 * 0.5f) + 0.175f) * 3.0f);
                  _8121 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8066 * 0.7f) + 0.37f) + _8085), (_8069 + 0.29f), (((_8068 * 0.7f) + 0.71f) + _8088)), 0.0f)).x) + -0.5f) + (_8111 / _8109)) * ((_8034 * 12.857142f) + 1.2857143f)) - _8108) * _8104;
                  _8128 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8073 + _8066), _8069, (_8074 + _8068)), 0.0f)).x) + -0.5f) * _8109) + _8111) - _8108) * _8104;
                  if (!and((_8121 <= 0.0f), (_8128 <= 0.0f))) {
                    _8133 = _8030 * _8013;
                    _8135 = _8030 * _5841;
                    _8136 = _8030 / _8033;
                    _8141 = (_8030 * _8065) - (_8136 * _8064);
                    _8150 = saturate(max((_8020 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8152 = 1.884f - (_8150 * 1.413f);
                    _8153 = _8152 * _8030;
                    _8154 = _8153 * _8013;
                    _8156 = _8153 * _5841;
                    _8160 = -1.2355001f - (_8150 * 0.7065f);
                    _8161 = _8081 * _8160;
                    _8162 = _8082 * _8160;
                    _8170 = (_8153 * _8065) - ((_8064 * 4.355f) * _8136);
                    _8177 = (saturate(_8044 * 4.0f) * 0.8f) + 0.2f;
                    _8178 = _8085 * 1.4285715f;
                    _8179 = _8088 * 1.4285715f;
                    [branch]
                    if (_8121 > 0.0f) {
                      _8202 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8136 * _8178) + _8133), _8141, ((_8136 * _8179) + _8135)), 0.0f)).x)) * _8177) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8161 + (_8152 * _8178)) * _8136) + _8154), _8170, (((_8162 + (_8152 * _8179)) * _8136) + _8156)), 0.0f)).x));
                    } else {
                      _8202 = 0.0f;
                    }
                    _8205 = ((_8150 * 0.4f) + 0.1f) * _8031;
                    _8206 = _8202 * _8205;
                    _8213 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8161 + (_8152 * _8073)) * _8136) + _8154), _8170, (((_8162 + (_8152 * _8074)) * _8136) + _8156)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8136 * _8073) + _8133), _8141, ((_8136 * _8074) + _8135)), 0.0f)).x))) * _8205) * _8177;
                    _8224 = ((1.0f - ((1.0f - saturate((_8128 - _8213) / (1.0f - _8213))) * (1.0f - saturate((_8121 - _8206) / (1.0f - _8206))))) * _8027);
                  } else {
                    _8224 = 0.0f;
                  }
                } else {
                  _8224 = 0.0f;
                }
                _8225 = _cloudFadeRange;
                _8226 = (_8225 > 1e-05f);
                if (_8226) {
                  _8228 = _cloudNear;
                  _8236 = saturate(((_8020 * (1.0f - _8228)) / max(1e-05f, _8225)) + _8228);  // [sem: expr_sat]
                } else {
                  _8236 = 1.0f;  // [sem: expr_sat]
                }
                _8238 = _cloudDensityVolumeInfo.x;
                _8240 = ((uint)((int)((uint)((uint)(_8238)) + (uint)(-1))) > (uint)15);
                if (!_8240) {
                  _8243 = ((_7995 & 32) != 0);
                  _8245 = 0.0f;
                  _8246 = 0;
                  while(true) {
                    if ((uint)_8246 < (uint)_8238) {
                      if (!((uint)(_8246 & 16) > (uint)15)) {
                        _8254 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[0].x;
                        _8255 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[1].x;
                        _8256 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[2].x;
                        _8258 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[0].y;
                        _8259 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[1].y;
                        _8260 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[2].y;
                        _8262 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[0].z;
                        _8263 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[1].z;
                        _8264 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[2].z;
                        _8266 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[0].w;
                        _8267 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[1].w;
                        _8268 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8246]._relativeWorldToLocal)[2].w;
                        _8272 = mad(_8262, _5841, mad(_8258, _8014, (_8254 * _8013))) + _8266;
                        _8276 = mad(_8263, _5841, mad(_8259, _8014, (_8255 * _8013))) + _8267;
                        _8280 = mad(_8264, _5841, mad(_8260, _8014, (_8256 * _8013))) + _8268;
                        _8282 = abs(_8276);
                        _8288 = max((abs(_8272) + -0.5f), max((_8282 + -0.5f), (abs(_8280) + -0.5f)));
                        if (!(_8288 >= 0.0f)) {
                          _8292 = __3__37__0__0__g_cloudDensityVolumes[_8246]._shapeParameter.y;
                          _8295 = max((saturate(_8292) * 0.5f), 0.0001f);
                          _8298 = saturate((_8295 + _8288) / _8295);  // [sem: expr_sat]
                          _8303 = 1.0f - ((_8298 * _8298) * (3.0f - (_8298 * 2.0f)));
                          if (!(_8303 <= 0.0f)) {
                            bool __defer_8305_8331 = false;
                            if (!(_8243) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8272 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8276 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8280 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8246)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8305_8331 = true;
                            } else {
                              _8675 = _8245;
                            }
                            if (__defer_8305_8331) {
                              _8332 = __3__37__0__0__g_cloudDensityVolumes[_8246]._shapeParameter.x;
                              _8333 = __3__37__0__0__g_cloudDensityVolumes[_8246]._shapeParameter.z;
                              _8334 = __3__37__0__0__g_cloudDensityVolumes[_8246]._shapeParameter.w;
                              _8336 = __3__37__0__0__g_cloudDensityVolumes[_8246]._macroNoiseParameter.x;
                              _8337 = __3__37__0__0__g_cloudDensityVolumes[_8246]._macroNoiseParameter.y;
                              _8338 = __3__37__0__0__g_cloudDensityVolumes[_8246]._macroNoiseParameter.z;
                              _8339 = __3__37__0__0__g_cloudDensityVolumes[_8246]._macroNoiseParameter.w;
                              _8341 = __3__37__0__0__g_cloudDensityVolumes[_8246]._detailNoiseParameter.x;
                              _8342 = __3__37__0__0__g_cloudDensityVolumes[_8246]._detailNoiseParameter.y;
                              _8343 = __3__37__0__0__g_cloudDensityVolumes[_8246]._detailNoiseParameter.z;
                              _8344 = __3__37__0__0__g_cloudDensityVolumes[_8246]._detailNoiseParameter.w;
                              _8346 = __3__37__0__0__g_cloudDensityVolumes[_8246]._modeParameter.x;
                              _8347 = __3__37__0__0__g_cloudDensityVolumes[_8246]._modeParameter.y;
                              _8349 = __3__37__0__0__g_cloudDensityVolumes[_8246]._vortexParameter.x;
                              _8350 = __3__37__0__0__g_cloudDensityVolumes[_8246]._vortexParameter.y;
                              _8351 = __3__37__0__0__g_cloudDensityVolumes[_8246]._vortexParameter.z;
                              _8352 = __3__37__0__0__g_cloudDensityVolumes[_8246]._vortexParameter.w;
                              _8354 = __3__37__0__0__g_cloudDensityVolumes[_8246]._spiralParameter.x;
                              _8355 = __3__37__0__0__g_cloudDensityVolumes[_8246]._spiralParameter.y;
                              _8356 = __3__37__0__0__g_cloudDensityVolumes[_8246]._spiralParameter.z;
                              _8357 = __3__37__0__0__g_cloudDensityVolumes[_8246]._spiralParameter.w;
                              _8359 = __3__37__0__0__g_cloudDensityVolumes[_8246]._animationParameter.x;
                              _8360 = __3__37__0__0__g_cloudDensityVolumes[_8246]._animationParameter.y;
                              _8361 = __3__37__0__0__g_cloudDensityVolumes[_8246]._animationParameter.z;
                              _8362 = __3__37__0__0__g_cloudDensityVolumes[_8246]._animationParameter.w;
                              _8364 = __3__37__0__0__g_cloudDensityVolumes[_8246]._flowParameter.x;
                              _8365 = __3__37__0__0__g_cloudDensityVolumes[_8246]._flowParameter.y;
                              _8366 = __3__37__0__0__g_cloudDensityVolumes[_8246]._flowParameter.z;
                              _8368 = __3__37__0__0__g_cloudDensityVolumes[_8246]._tornadoParameter.x;
                              _8369 = __3__37__0__0__g_cloudDensityVolumes[_8246]._tornadoParameter.y;
                              _8370 = __3__37__0__0__g_cloudDensityVolumes[_8246]._tornadoParameter.z;
                              _8371 = __3__37__0__0__g_cloudDensityVolumes[_8246]._tornadoParameter.w;
                              bool __defer_8331_8408 = false;
                              if (_8243) {
                                __defer_8331_8408 = true;
                              } else {
                                _8377 = (max(_8337, 0.0f) * 0.5f) + (max(_8334, 0.0001f) - _8333);
                                if (_8346 == 1) {
                                  _8399 = (((_8377 + 1.001f) + max(_8359, 0.0f)) + (max(_8352, 0.0f) * 0.5f));
                                  _8400 = (1.0f / max(max(_8355, _8356), 0.0001f));
                                } else {
                                  if (_8346 == 2) {
                                    _8399 = ((_8377 + 0.001f) + max(max(_8368, _8369), 0.0001f));
                                    _8400 = 0.0f;
                                  } else {
                                    _8399 = (_8377 + 1.001f);
                                    _8400 = 1.0f;
                                  }
                                }
                                _8401 = _8399 * 0.5f;
                                _8402 = _8400 * _8276;
                                if (_8401 > 0.0f) {
                                  if (dot(float3(_8272, _8402, _8280), float3(_8272, _8402, _8280)) < (_8401 * _8401)) {
                                    __defer_8331_8408 = true;
                                  } else {
                                    _8675 = _8245;
                                  }
                                } else {
                                  _8675 = _8245;
                                }
                              }
                              if (__defer_8331_8408) {
                                _8410 = _time.x;
                                _8415 = sqrt((_8280 * _8280) + (_8272 * _8272)) * 2.0f;
                                _8419 = saturate(1.0f - (_8415 / max(_8350, 0.0001f)));  // [sem: expr_sat]
                                _8420 = _8410 * _8362;
                                _8421 = (_8346 == 1);
                                _8422 = (_8346 == 2);
                                bool __defer_8408_8532 = false;
                                bool __defer_8408_8521 = false;
                                if (_8421) {
                                  _8499 = exp2(log2(_8419) * max(_8357, 0.0001f));
                                  _8501 = max(_8356, 0.0001f);
                                  _8505 = _8276 / (((max(_8355, 0.0001f) - _8501) * _8499) + _8501);
                                  _8512 = (((_8419 * _8419) * _8349) * ((_8415 * _8351) + _8276)) - (_8419 * _8420);
                                  _8513 = sin(_8512);
                                  _8514 = cos(_8512);
                                  _8517 = (_8514 * _8272) - (_8513 * _8280);
                                  _8520 = (_8514 * _8280) + (_8513 * _8272);
                                  if (_8422) {
                                    _8522 = 0.0f;
                                    _8523 = 1.0f;
                                    _8524 = _8499;
                                    _8525 = _8419;
                                    _8526 = _8517;
                                    _8527 = _8505;
                                    _8528 = _8520;
                                    __defer_8408_8521 = true;
                                  } else {
                                    _8533 = _8499;
                                    _8534 = _8517;
                                    _8535 = _8505;
                                    _8536 = _8520;
                                    __defer_8408_8532 = true;
                                  }
                                } else {
                                  if (_8422) {
                                    _8426 = saturate(_8276 + 0.5f);  // [sem: expr_sat]
                                    _8432 = max(_8368, 0.0001f);
                                    _8435 = ((max(_8369, 0.0001f) - _8432) * exp2(log2(_8426) * max(_8370, 0.0001f))) + _8432;
                                    _8437 = atan(_8280 / _8272);
                                    _8440 = (_8272 < 0.0f);
                                    _8441 = (_8272 == 0.0f);
                                    _8442 = (_8280 >= 0.0f);
                                    _8443 = (_8280 < 0.0f);
                                    _8453 = max(((float)((uint)((uint)(_8347)))), 1.0f);
                                    _8454 = _8426 * _8351;
                                    _8465 = _8435 * _8344;
                                    _8467 = max((_8435 - _8465), 0.0f);
                                    _8468 = _8415 - _8467;
                                    _8469 = _8467 * (acos(min(max(cos(((((_8454 * -6.2831855f) - _8420) + select(and(_8441, _8442), 1.5707964f, select(and(_8441, _8443), -1.5707964f, select(and(_8440, _8443), (_8437 + -3.1415927f), select(and(_8440, _8442), (_8437 + 3.1415927f), _8437))))) * _8453) + _8354), -1.0f), 1.0f)) / _8453);
                                    _8474 = _8415 - _8435;
                                    _8483 = saturate(1.0f - (_8415 / _8435));  // [sem: expr_sat]
                                    _8486 = ((_8483 + _8454) * _8349) - _8420;
                                    _8487 = sin(_8486);
                                    _8488 = cos(_8486);
                                    _8522 = ((saturate(_8352) * (((-0.0f - _8474) - _8465) + sqrt((_8468 * _8468) + (_8469 * _8469)))) + _8474);
                                    _8523 = _8435;
                                    _8524 = 0.0f;
                                    _8525 = _8483;
                                    _8526 = ((_8488 * _8272) - (_8487 * _8280));
                                    _8527 = _8276;
                                    _8528 = ((_8488 * _8280) + (_8487 * _8272));
                                    __defer_8408_8521 = true;
                                  } else {
                                    _8533 = 0.0f;
                                    _8534 = _8272;
                                    _8535 = _8276;
                                    _8536 = _8280;
                                    __defer_8408_8532 = true;
                                  }
                                }
                                if (__defer_8408_8521) {
                                  _8548 = _8523;
                                  _8549 = _8524;
                                  _8550 = _8525;
                                  _8551 = _8526;
                                  _8552 = _8527;
                                  _8553 = _8528;
                                  _8554 = max(_8522, ((_8282 * 2.0f) + -1.0f));
                                }
                                if (__defer_8408_8532) {
                                  _8537 = _8534 * 2.0f;
                                  _8538 = _8535 * 2.0f;
                                  _8539 = _8536 * 2.0f;
                                  _8548 = 1.0f;
                                  _8549 = _8533;
                                  _8550 = _8419;
                                  _8551 = _8534;
                                  _8552 = _8535;
                                  _8553 = _8536;
                                  _8554 = (sqrt(((_8538 * _8538) + (_8537 * _8537)) + (_8539 * _8539)) + -1.0f);
                                }
                                if (_8337 > 0.0f) {
                                  _8557 = _8410 * _8360;
                                  _8561 = max(_8336, 0.0001f);
                                  _8579 = (_8554 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8557 * _8364) + _8338) + (_8561 * _8551)), (((_8557 * _8365) + _8339) + (_8561 * _8552)), (((_8557 * _8366) + _8343) + (_8561 * _8553))), 0.0f)).x) + -0.5f) * _8337));
                                } else {
                                  _8579 = _8554;
                                }
                                if (and(_8421, (_8352 > 0.0f))) {
                                  _8584 = atan(_8280 / _8272);
                                  _8587 = (_8272 < 0.0f);
                                  _8588 = (_8272 == 0.0f);
                                  _8589 = (_8280 >= 0.0f);
                                  _8590 = (_8280 < 0.0f);
                                  _8612 = (_8579 - (((_8352 * 0.5f) * _8550) * cos(((((_8415 * _8351) - _8420) + select(and(_8588, _8589), 1.5707964f, select(and(_8588, _8590), -1.5707964f, select(and(_8587, _8590), (_8584 + -3.1415927f), select(and(_8587, _8589), (_8584 + 3.1415927f), _8584))))) * max(((float)((uint)((uint)(_8347)))), 1.0f)) + _8354)));
                                } else {
                                  _8612 = _8579;
                                }
                                if (and(_8422, (_8371 > 0.0f))) {
                                  _8620 = max(_8612, ((_8548 * _8371) - _8415));
                                } else {
                                  _8620 = _8612;
                                }
                                _8622 = max(_8334, 0.0001f);
                                _8628 = saturate((((_8333 - (_8549 * _8359)) + _8620) + _8622) / (_8622 * 2.0f));  // [sem: expr_sat]
                                _8633 = 1.0f - ((_8628 * _8628) * (3.0f - (_8628 * 2.0f)));
                                if (!or((_8633 >= 1.0f), or(or((_8012 == 1), (_8342 <= 0.0f)), (_8633 <= 0.0f)))) {
                                  _8642 = _8410 * _8361;
                                  _8646 = max(_8341, 0.0001f);
                                  // [sem: expr_sat]
                                  _8670 = saturate(_8633 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8642 * _8364) + _8338) + (_8646 * _8551)), (((_8642 * _8365) + _8339) + (_8646 * _8552)), (((_8642 * _8366) + _8343) + (_8646 * _8553))), 0.0f)).x) * _8342) * saturate(1.0f - abs((_8633 * 2.0f) + -1.0f))));
                                } else {
                                  _8670 = _8633;  // [sem: expr_sat]
                                }
                                _8675 = (((_8303 * _8332) * _8670) + _8245);
                              }
                            }
                          } else {
                            _8675 = _8245;
                          }
                        } else {
                          _8675 = _8245;
                        }
                      } else {
                        _8675 = _8245;
                      }
                      _8676 = (int)(_8246) + (int)(1);
                      if ((uint)_8676 < (uint)16) {
                        _8245 = _8675;
                        _8246 = _8676;
                        continue;
                      } else {
                        _8679 = _8675;
                      }
                    } else {
                      _8679 = _8245;
                    }
                    break;
                    break;
                  }
                  _8682 = saturate(_8679);  // [sem: _8679_sat]
                } else {
                  _8682 = 0.0f;  // [sem: _8679_sat]
                }
                _8685 = _5841 + -50.0f;
                _8686 = _5839 - _7261;
                _8687 = _8685 - _7262;
                _8691 = sqrt((_8686 * _8686) + (_8687 * _8687));
                _8696 = _7270 - (max(((_8691 * _8691) + -400000.0f), 0.0f) * 1e-06f);
                _8703 = ((sqrt(((_8685 * _8685) + _5925) + _8038) - _7257) - _8696) / _7278;
                if (!or((_8703 < 0.0f), (_8703 > 1.0f))) {
                  _8709 = _cloudBaseDensity;
                  _8715 = _cloudSeed;
                  _8717 = _time.x;
                  _8718 = _cloudFlow;
                  _8719 = _cloudScrollMultiplier;
                  _8723 = (((_8719 * 0.001f) * _8718) * _8717) + _8715;
                  _8724 = _8014 - _8696;
                  _8725 = _8033 * _5839;
                  _8727 = _8033 * _8685;
                  _8728 = (_8724 * _8033) - _8723;
                  _8729 = _cloudScroll.x;
                  _8730 = _cloudScroll.y;
                  _8731 = _8032 * -0.0019999999f;
                  _8732 = _8731 * _8729;
                  _8733 = _8731 * _8730;
                  _8740 = _8033 * _8729;
                  _8741 = _8033 * _8730;
                  _8744 = (_8740 * -0.9863413f) - (_8741 * 0.3600427f);
                  _8747 = (_8740 * 0.3600427f) - (_8741 * 0.9863413f);
                  _8761 = 1.0f - sqrt(saturate((1.0f - _8703) * 1.4285715f));
                  _8763 = saturate(_8703 * 10.0f);  // [sem: expr_sat]
                  _8767 = max((_8761 * 0.5f), ((_8761 * _8761) * _8761));
                  _8768 = _8035 + 1.0f;
                  _8770 = (_8008.x + -1.55f) + (saturate((_8709 * 0.5f) + 0.175f) * 3.0f);
                  _8780 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8725 * 0.7f) + 0.37f) + _8744), (_8728 + 0.29f), (((_8727 * 0.7f) + 0.71f) + _8747)), 0.0f)).x) + -0.5f) + (_8770 / _8768)) * ((_8034 * 12.857142f) + 1.2857143f)) - _8767) * _8763;
                  _8787 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8732 + _8725), _8728, (_8733 + _8727)), 0.0f)).x) + -0.5f) * _8768) + _8770) - _8767) * _8763;
                  if (!and((_8780 <= 0.0f), (_8787 <= 0.0f))) {
                    _8792 = _8030 * _5839;
                    _8794 = _8030 * _8685;
                    _8795 = _8030 / _8033;
                    _8800 = (_8724 * _8030) - (_8795 * _8723);
                    _8809 = saturate(max((_8691 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8811 = 1.884f - (_8809 * 1.413f);
                    _8812 = _8811 * _8030;
                    _8813 = _8812 * _5839;
                    _8815 = _8812 * _8685;
                    _8819 = -1.2355001f - (_8809 * 0.7065f);
                    _8820 = _8740 * _8819;
                    _8821 = _8741 * _8819;
                    _8829 = (_8812 * _8724) - ((_8723 * 4.355f) * _8795);
                    _8836 = (saturate(_8703 * 4.0f) * 0.8f) + 0.2f;
                    _8837 = _8744 * 1.4285715f;
                    _8838 = _8747 * 1.4285715f;
                    [branch]
                    if (_8780 > 0.0f) {
                      _8861 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8795 * _8837) + _8792), _8800, ((_8795 * _8838) + _8794)), 0.0f)).x)) * _8836) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8820 + (_8811 * _8837)) * _8795) + _8813), _8829, (((_8821 + (_8811 * _8838)) * _8795) + _8815)), 0.0f)).x));
                    } else {
                      _8861 = 0.0f;
                    }
                    _8864 = ((_8809 * 0.4f) + 0.1f) * _8031;
                    _8865 = _8861 * _8864;
                    _8872 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8820 + (_8811 * _8732)) * _8795) + _8813), _8829, (((_8821 + (_8811 * _8733)) * _8795) + _8815)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8795 * _8732) + _8792), _8800, ((_8795 * _8733) + _8794)), 0.0f)).x))) * _8864) * _8836;
                    _8883 = ((1.0f - ((1.0f - saturate((_8787 - _8872) / (1.0f - _8872))) * (1.0f - saturate((_8780 - _8865) / (1.0f - _8865))))) * _8027);
                  } else {
                    _8883 = 0.0f;
                  }
                } else {
                  _8883 = 0.0f;
                }
                if (_8226) {
                  _8885 = _cloudNear;
                  _8893 = saturate(((_8691 * (1.0f - _8885)) / max(1e-05f, _8225)) + _8885);  // [sem: expr_sat]
                } else {
                  _8893 = 1.0f;  // [sem: expr_sat]
                }
                if (!_8240) {
                  _8897 = ((_7995 & 32) != 0);
                  _8899 = 0.0f;
                  _8900 = 0;
                  while(true) {
                    if ((uint)_8900 < (uint)_8238) {
                      if (!((uint)(_8900 & 16) > (uint)15)) {
                        _8908 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[0].x;
                        _8909 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[1].x;
                        _8910 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[2].x;
                        _8912 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[0].y;
                        _8913 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[1].y;
                        _8914 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[2].y;
                        _8916 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[0].z;
                        _8917 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[1].z;
                        _8918 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[2].z;
                        _8920 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[0].w;
                        _8921 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[1].w;
                        _8922 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8900]._relativeWorldToLocal)[2].w;
                        _8926 = mad(_8916, _8685, mad(_8912, _8014, (_8908 * _5839))) + _8920;
                        _8930 = mad(_8917, _8685, mad(_8913, _8014, (_8909 * _5839))) + _8921;
                        _8934 = mad(_8918, _8685, mad(_8914, _8014, (_8910 * _5839))) + _8922;
                        _8936 = abs(_8930);
                        _8942 = max((abs(_8926) + -0.5f), max((_8936 + -0.5f), (abs(_8934) + -0.5f)));
                        if (!(_8942 >= 0.0f)) {
                          _8946 = __3__37__0__0__g_cloudDensityVolumes[_8900]._shapeParameter.y;
                          _8949 = max((saturate(_8946) * 0.5f), 0.0001f);
                          _8952 = saturate((_8949 + _8942) / _8949);  // [sem: expr_sat]
                          _8957 = 1.0f - ((_8952 * _8952) * (3.0f - (_8952 * 2.0f)));
                          if (!(_8957 <= 0.0f)) {
                            bool __defer_8959_8985 = false;
                            if (!(_8897) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8926 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8930 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8934 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8900)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8959_8985 = true;
                            } else {
                              _9329 = _8899;
                            }
                            if (__defer_8959_8985) {
                              _8986 = __3__37__0__0__g_cloudDensityVolumes[_8900]._shapeParameter.x;
                              _8987 = __3__37__0__0__g_cloudDensityVolumes[_8900]._shapeParameter.z;
                              _8988 = __3__37__0__0__g_cloudDensityVolumes[_8900]._shapeParameter.w;
                              _8990 = __3__37__0__0__g_cloudDensityVolumes[_8900]._macroNoiseParameter.x;
                              _8991 = __3__37__0__0__g_cloudDensityVolumes[_8900]._macroNoiseParameter.y;
                              _8992 = __3__37__0__0__g_cloudDensityVolumes[_8900]._macroNoiseParameter.z;
                              _8993 = __3__37__0__0__g_cloudDensityVolumes[_8900]._macroNoiseParameter.w;
                              _8995 = __3__37__0__0__g_cloudDensityVolumes[_8900]._detailNoiseParameter.x;
                              _8996 = __3__37__0__0__g_cloudDensityVolumes[_8900]._detailNoiseParameter.y;
                              _8997 = __3__37__0__0__g_cloudDensityVolumes[_8900]._detailNoiseParameter.z;
                              _8998 = __3__37__0__0__g_cloudDensityVolumes[_8900]._detailNoiseParameter.w;
                              _9000 = __3__37__0__0__g_cloudDensityVolumes[_8900]._modeParameter.x;
                              _9001 = __3__37__0__0__g_cloudDensityVolumes[_8900]._modeParameter.y;
                              _9003 = __3__37__0__0__g_cloudDensityVolumes[_8900]._vortexParameter.x;
                              _9004 = __3__37__0__0__g_cloudDensityVolumes[_8900]._vortexParameter.y;
                              _9005 = __3__37__0__0__g_cloudDensityVolumes[_8900]._vortexParameter.z;
                              _9006 = __3__37__0__0__g_cloudDensityVolumes[_8900]._vortexParameter.w;
                              _9008 = __3__37__0__0__g_cloudDensityVolumes[_8900]._spiralParameter.x;
                              _9009 = __3__37__0__0__g_cloudDensityVolumes[_8900]._spiralParameter.y;
                              _9010 = __3__37__0__0__g_cloudDensityVolumes[_8900]._spiralParameter.z;
                              _9011 = __3__37__0__0__g_cloudDensityVolumes[_8900]._spiralParameter.w;
                              _9013 = __3__37__0__0__g_cloudDensityVolumes[_8900]._animationParameter.x;
                              _9014 = __3__37__0__0__g_cloudDensityVolumes[_8900]._animationParameter.y;
                              _9015 = __3__37__0__0__g_cloudDensityVolumes[_8900]._animationParameter.z;
                              _9016 = __3__37__0__0__g_cloudDensityVolumes[_8900]._animationParameter.w;
                              _9018 = __3__37__0__0__g_cloudDensityVolumes[_8900]._flowParameter.x;
                              _9019 = __3__37__0__0__g_cloudDensityVolumes[_8900]._flowParameter.y;
                              _9020 = __3__37__0__0__g_cloudDensityVolumes[_8900]._flowParameter.z;
                              _9022 = __3__37__0__0__g_cloudDensityVolumes[_8900]._tornadoParameter.x;
                              _9023 = __3__37__0__0__g_cloudDensityVolumes[_8900]._tornadoParameter.y;
                              _9024 = __3__37__0__0__g_cloudDensityVolumes[_8900]._tornadoParameter.z;
                              _9025 = __3__37__0__0__g_cloudDensityVolumes[_8900]._tornadoParameter.w;
                              bool __defer_8985_9062 = false;
                              if (_8897) {
                                __defer_8985_9062 = true;
                              } else {
                                _9031 = (max(_8991, 0.0f) * 0.5f) + (max(_8988, 0.0001f) - _8987);
                                if (_9000 == 1) {
                                  _9053 = (((_9031 + 1.001f) + max(_9013, 0.0f)) + (max(_9006, 0.0f) * 0.5f));
                                  _9054 = (1.0f / max(max(_9009, _9010), 0.0001f));
                                } else {
                                  if (_9000 == 2) {
                                    _9053 = ((_9031 + 0.001f) + max(max(_9022, _9023), 0.0001f));
                                    _9054 = 0.0f;
                                  } else {
                                    _9053 = (_9031 + 1.001f);
                                    _9054 = 1.0f;
                                  }
                                }
                                _9055 = _9053 * 0.5f;
                                _9056 = _9054 * _8930;
                                if (_9055 > 0.0f) {
                                  if (dot(float3(_8926, _9056, _8934), float3(_8926, _9056, _8934)) < (_9055 * _9055)) {
                                    __defer_8985_9062 = true;
                                  } else {
                                    _9329 = _8899;
                                  }
                                } else {
                                  _9329 = _8899;
                                }
                              }
                              if (__defer_8985_9062) {
                                _9064 = _time.x;
                                _9069 = sqrt((_8934 * _8934) + (_8926 * _8926)) * 2.0f;
                                _9073 = saturate(1.0f - (_9069 / max(_9004, 0.0001f)));  // [sem: expr_sat]
                                _9074 = _9064 * _9016;
                                _9075 = (_9000 == 1);
                                _9076 = (_9000 == 2);
                                bool __defer_9062_9186 = false;
                                bool __defer_9062_9175 = false;
                                if (_9075) {
                                  _9153 = exp2(log2(_9073) * max(_9011, 0.0001f));
                                  _9155 = max(_9010, 0.0001f);
                                  _9159 = _8930 / (((max(_9009, 0.0001f) - _9155) * _9153) + _9155);
                                  _9166 = (((_9073 * _9073) * _9003) * ((_9069 * _9005) + _8930)) - (_9073 * _9074);
                                  _9167 = sin(_9166);
                                  _9168 = cos(_9166);
                                  _9171 = (_9168 * _8926) - (_9167 * _8934);
                                  _9174 = (_9168 * _8934) + (_9167 * _8926);
                                  if (_9076) {
                                    _9176 = 0.0f;
                                    _9177 = 1.0f;
                                    _9178 = _9153;
                                    _9179 = _9073;
                                    _9180 = _9171;
                                    _9181 = _9159;
                                    _9182 = _9174;
                                    __defer_9062_9175 = true;
                                  } else {
                                    _9187 = _9153;
                                    _9188 = _9171;
                                    _9189 = _9159;
                                    _9190 = _9174;
                                    __defer_9062_9186 = true;
                                  }
                                } else {
                                  if (_9076) {
                                    _9080 = saturate(_8930 + 0.5f);  // [sem: expr_sat]
                                    _9086 = max(_9022, 0.0001f);
                                    _9089 = ((max(_9023, 0.0001f) - _9086) * exp2(log2(_9080) * max(_9024, 0.0001f))) + _9086;
                                    _9091 = atan(_8934 / _8926);
                                    _9094 = (_8926 < 0.0f);
                                    _9095 = (_8926 == 0.0f);
                                    _9096 = (_8934 >= 0.0f);
                                    _9097 = (_8934 < 0.0f);
                                    _9107 = max(((float)((uint)((uint)(_9001)))), 1.0f);
                                    _9108 = _9080 * _9005;
                                    _9119 = _9089 * _8998;
                                    _9121 = max((_9089 - _9119), 0.0f);
                                    _9122 = _9069 - _9121;
                                    _9123 = _9121 * (acos(min(max(cos(((((_9108 * -6.2831855f) - _9074) + select(and(_9095, _9096), 1.5707964f, select(and(_9095, _9097), -1.5707964f, select(and(_9094, _9097), (_9091 + -3.1415927f), select(and(_9094, _9096), (_9091 + 3.1415927f), _9091))))) * _9107) + _9008), -1.0f), 1.0f)) / _9107);
                                    _9128 = _9069 - _9089;
                                    _9137 = saturate(1.0f - (_9069 / _9089));  // [sem: expr_sat]
                                    _9140 = ((_9137 + _9108) * _9003) - _9074;
                                    _9141 = sin(_9140);
                                    _9142 = cos(_9140);
                                    _9176 = ((saturate(_9006) * (((-0.0f - _9128) - _9119) + sqrt((_9122 * _9122) + (_9123 * _9123)))) + _9128);
                                    _9177 = _9089;
                                    _9178 = 0.0f;
                                    _9179 = _9137;
                                    _9180 = ((_9142 * _8926) - (_9141 * _8934));
                                    _9181 = _8930;
                                    _9182 = ((_9142 * _8934) + (_9141 * _8926));
                                    __defer_9062_9175 = true;
                                  } else {
                                    _9187 = 0.0f;
                                    _9188 = _8926;
                                    _9189 = _8930;
                                    _9190 = _8934;
                                    __defer_9062_9186 = true;
                                  }
                                }
                                if (__defer_9062_9175) {
                                  _9202 = _9177;
                                  _9203 = _9178;
                                  _9204 = _9179;
                                  _9205 = _9180;
                                  _9206 = _9181;
                                  _9207 = _9182;
                                  _9208 = max(_9176, ((_8936 * 2.0f) + -1.0f));
                                }
                                if (__defer_9062_9186) {
                                  _9191 = _9188 * 2.0f;
                                  _9192 = _9189 * 2.0f;
                                  _9193 = _9190 * 2.0f;
                                  _9202 = 1.0f;
                                  _9203 = _9187;
                                  _9204 = _9073;
                                  _9205 = _9188;
                                  _9206 = _9189;
                                  _9207 = _9190;
                                  _9208 = (sqrt(((_9192 * _9192) + (_9191 * _9191)) + (_9193 * _9193)) + -1.0f);
                                }
                                if (_8991 > 0.0f) {
                                  _9211 = _9064 * _9014;
                                  _9215 = max(_8990, 0.0001f);
                                  _9233 = (_9208 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9211 * _9018) + _8992) + (_9215 * _9205)), (((_9211 * _9019) + _8993) + (_9215 * _9206)), (((_9211 * _9020) + _8997) + (_9215 * _9207))), 0.0f)).x) + -0.5f) * _8991));
                                } else {
                                  _9233 = _9208;
                                }
                                if (and(_9075, (_9006 > 0.0f))) {
                                  _9238 = atan(_8934 / _8926);
                                  _9241 = (_8926 < 0.0f);
                                  _9242 = (_8926 == 0.0f);
                                  _9243 = (_8934 >= 0.0f);
                                  _9244 = (_8934 < 0.0f);
                                  _9266 = (_9233 - (((_9006 * 0.5f) * _9204) * cos(((((_9069 * _9005) - _9074) + select(and(_9242, _9243), 1.5707964f, select(and(_9242, _9244), -1.5707964f, select(and(_9241, _9244), (_9238 + -3.1415927f), select(and(_9241, _9243), (_9238 + 3.1415927f), _9238))))) * max(((float)((uint)((uint)(_9001)))), 1.0f)) + _9008)));
                                } else {
                                  _9266 = _9233;
                                }
                                if (and(_9076, (_9025 > 0.0f))) {
                                  _9274 = max(_9266, ((_9202 * _9025) - _9069));
                                } else {
                                  _9274 = _9266;
                                }
                                _9276 = max(_8988, 0.0001f);
                                _9282 = saturate((((_8987 - (_9203 * _9013)) + _9274) + _9276) / (_9276 * 2.0f));  // [sem: expr_sat]
                                _9287 = 1.0f - ((_9282 * _9282) * (3.0f - (_9282 * 2.0f)));
                                if (!or((_9287 >= 1.0f), or(or((_8012 == 1), (_8996 <= 0.0f)), (_9287 <= 0.0f)))) {
                                  _9296 = _9064 * _9015;
                                  _9300 = max(_8995, 0.0001f);
                                  // [sem: expr_sat]
                                  _9324 = saturate(_9287 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9296 * _9018) + _8992) + (_9300 * _9205)), (((_9296 * _9019) + _8993) + (_9300 * _9206)), (((_9296 * _9020) + _8997) + (_9300 * _9207))), 0.0f)).x) * _8996) * saturate(1.0f - abs((_9287 * 2.0f) + -1.0f))));
                                } else {
                                  _9324 = _9287;  // [sem: expr_sat]
                                }
                                _9329 = (((_8957 * _8986) * _9324) + _8899);
                              }
                            }
                          } else {
                            _9329 = _8899;
                          }
                        } else {
                          _9329 = _8899;
                        }
                      } else {
                        _9329 = _8899;
                      }
                      _9330 = (int)(_8900) + (int)(1);
                      if ((uint)_9330 < (uint)16) {
                        _8899 = _9329;
                        _8900 = _9330;
                        continue;
                      } else {
                        _9333 = _9329;
                      }
                    } else {
                      _9333 = _8899;
                    }
                    break;
                    break;
                  }
                  _9336 = saturate(_9333);  // [sem: _9333_sat]
                } else {
                  _9336 = 0.0f;  // [sem: _9333_sat]
                }
                _9343 = max(_6869, (_7991 * _7989));
                _9344 = ((_7991 * 20.0f) * (saturate(_9336 + (_8893 * _8883)) + saturate(_8682 + (_8236 * _8224))));
              } else {
                _6890 = 0.0f;
                _6891 = 0.0f;
                _6892 = 0;
                while(true) {
                  if ((uint)_6892 < (uint)_6290) {
                    if (!((((int)((uint)(1) << _6892)) & _677) == 0)) {
                      _6901 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[0].x;
                      _6902 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[1].x;
                      _6903 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[2].x;
                      _6905 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[0].y;
                      _6906 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[1].y;
                      _6907 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[2].y;
                      _6909 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[0].z;
                      _6910 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[1].z;
                      _6911 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[2].z;
                      _6913 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[0].w;
                      _6914 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[1].w;
                      _6915 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6892]._relativeWorldToLocal)[2].w;
                      _6919 = mad(_6909, _5841, mad(_6905, _5840, (_6901 * _5839))) + _6913;
                      _6923 = mad(_6910, _5841, mad(_6906, _5840, (_6902 * _5839))) + _6914;
                      _6927 = mad(_6911, _5841, mad(_6907, _5840, (_6903 * _5839))) + _6915;
                      if (!or(or((abs(_6919) >= 0.5f), (abs(_6923) >= 0.5f)), (abs(_6927) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _6951 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6919 + 0.5f), 0.03125f), 0.96875f), min(max((_6923 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6927 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6892))))) * 0.0625f)), 0.0f);
                        _6957 = max(_6890, _6951.x);
                        _6958 = max(_6891, _6951.y);
                      } else {
                        _6957 = _6890;
                        _6958 = _6891;
                      }
                    } else {
                      _6957 = _6890;
                      _6958 = _6891;
                    }
                    _6959 = (int)(_6892) + (int)(1);
                    if ((uint)_6959 < (uint)16) {
                      _6890 = _6957;
                      _6891 = _6958;
                      _6892 = _6959;
                      continue;
                    } else {
                      _6962 = _6957;
                      _6963 = _6958;
                    }
                  } else {
                    _6962 = _6890;
                    _6963 = _6891;
                  }
                  break;
                  break;
                }
                _6972 = max(_6850, 1e-20f);
                _9343 = max(_6869, ((log2(max((1.0f - _6962), 0.0019607844f)) * -1.3862944f) / _6972));
                _9344 = ((log2(max((1.0f - _6963), 0.0019607844f)) * -1.3862944f) / _6972);
              }
            } else {
              _9343 = _6869;
              _9344 = _6873;
            }
          }
          _9345 = dot(float3(_5931, _5932, _5933), float3(_6050, _6051, _6052));
          _9346 = _atmosphereThickness;
          _9349 = min(max(_6053, 16.0f), (_9346 + -16.0f));
          _9357 = max(_9349, 0.0f);
          _9359 = _earthRadius;
          _9366 = (-0.0f - sqrt(((_9359 * 2.0f) + _9357) * _9357)) / (_9359 + _9357);
          if (_9345 > _9366) {
            _9389 = ((exp2(log2(saturate((_9345 - _9366) / (1.0f - _9366))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9389 = ((exp2(log2(saturate((_9366 - _9345) / (_9366 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9391 = (exp2(log2(saturate((_9349 + -16.0f) / (_9346 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _9394 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9391, _9389), 0.0f);
          _9397 = dot(float3(_5931, _5932, _5933), float3(_6046, _6047, _6048));
          if (_9397 > _9366) {
            _9420 = ((exp2(log2(saturate((_9397 - _9366) / (1.0f - _9366))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9420 = ((exp2(log2(saturate((_9366 - _9397) / (_9366 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _9421 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9391, _9420), 0.0f);
          _9425 = _volumeFogScatterColor.x;
          _9426 = _volumeFogScatterColor.y;
          _9427 = _volumeFogScatterColor.z;
          if (_5923 > 1e-06f) {
            _9433 = (_5923 / max(_5923, 1e-06f));
          } else {
            _9433 = 1.0f;
          }
          _9442 = ((_6063 + _5785) * 12.5f) + _5789;
          _9443 = ((_6064 + _5784) * 12.5f) + _5788;
          _9444 = ((_5923 + _5783) * 12.5f) + _5799;
          _9445 = ((_6799 + _5782) * 12.5f) + _5786;
          _9446 = _9445 + _9444;
          _9447 = _9394.x + _9442;
          _9451 = _rayleighScatteringColor;
          _9454 = (float)((uint)((uint)(((uint)((uint)(_9451)) >> 16) & 255)));
          _9457 = (float)((uint)((uint)(((uint)((uint)(_9451)) >> 8) & 255)));
          _9459 = (float)((uint)((uint)(_9451 & 255)));
          _9463 = _mieAerosolDensity;
          _9464 = _mieAerosolAbsorption;
          _9466 = _9463 * 2e-05f;
          _9467 = _9466 * (_9464 + 1.0f);
          _9470 = _ozoneRatio;
          _9475 = _cloudScatteringCoefficient;
          _9476 = _distanceScale;
          _9477 = _9475 / _9476;
          _9478 = _9477 * (_9343 + _9446);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9479 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_9470 * SKY_OZONE_1);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9481 = _9478 + (_9467 * (_9394.y + _9443));
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9483 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_9470 * SKY_OZONE_2);
          _9486 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_9470 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9492 = exp2(((_9479 * _9447) + _9481) * -1.442695f);
          _9493 = exp2(((_9483 * _9447) + _9481) * -1.442695f);
          _9494 = exp2(((_9486 * _9447) + _9481) * -1.442695f);
          _9510 = _9477 * _9476;
          _9517 = exp2(log2(1.0f - exp2((_9510 * -14.42695f) * _5923)) * 1.25f);
          _9521 = 1.0f - exp2((_9510 * -288.539f) * _6799);
          _9523 = _6063 * 4.901961e-06f;
          _9524 = (_347 * 0.059683103f) * _9523;
          _9528 = _5923 * 64.0f;
          _9530 = _9517 * (_9528 * _357);
          _9536 = _9521 * ((_375 * 2.0f) * _6799);
          _9543 = _9477 * 25.0f;
          _9551 = (_9477 * (_9344 + _9446)) + (_9467 * _9443);
          _9560 = exp2(((_9479 * _9442) + _9551) * -1.442695f);
          _9561 = exp2(((_9483 * _9442) + _9551) * -1.442695f);
          _9562 = exp2(((_9486 * _9442) + _9551) * -1.442695f);
          _9575 = ((_9561 * 0.33951f) + (_9560 * 0.61312f)) + (_9562 * 0.04737f);
          _9576 = ((_9561 * 0.91636f) + (_9560 * 0.0702f)) + (_9562 * 0.01345f);
          _9577 = ((_9561 * 0.10958f) + (_9560 * 0.02062f)) + (_9562 * 0.8698f);
          _9578 = _9454 * _9523;
          _9579 = _9457 * _9523;
          _9580 = _9459 * _9523;
          _9581 = _6799 + _5923;
          _9582 = _9543 * _9581;
          _9604 = _9421.x + _9442;
          _9608 = _9478 + (_9467 * (_9421.y + _9443));
          _9617 = exp2(((_9479 * _9604) + _9608) * -1.442695f);
          _9618 = exp2(((_9483 * _9604) + _9608) * -1.442695f);
          _9619 = exp2(((_9486 * _9604) + _9608) * -1.442695f);
          _9632 = ((_9618 * 0.33951f) + (_9617 * 0.61312f)) + (_9619 * 0.04737f);
          _9633 = ((_9618 * 0.91636f) + (_9617 * 0.0702f)) + (_9619 * 0.01345f);
          _9634 = ((_9618 * 0.10958f) + (_9617 * 0.02062f)) + (_9619 * 0.8698f);
          _9635 = _446 * 0.059683103f;
          _9639 = _miePhaseConst;
          _9640 = _9639 * _9639;
          _9654 = _mieScatterColor.x;
          _9655 = _mieScatterColor.y;
          _9656 = _mieScatterColor.z;
          _9657 = _6064 * _9466;
          _9660 = ((_9657 * 0.07957747f) * (((1.0f - _9640) * 3.0f) / ((_9640 + 2.0f) * 2.0f))) * (_446 / exp2(log2((_9640 + 1.0f) - (_9639 * _447)) * 1.5f));
          _9665 = _9517 * (_9528 * _454);
          _9671 = ((_462 * 2.0f) * _6799) * _9521;
          _9678 = _9575 * _6042;
          _9679 = _9576 * _6043;
          _9680 = _9577 * _6044;
          _9684 = _9477 * _9581;
          _9725 = _5797;
          _9726 = _5796;
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix, the single-scatter term against the moon transmittance
          //              triple (_9617/_9618/_9619) and the multi-scatter gather against the sun
          //              transmittance triple (_9560/_9561/_9562) the game mixes it with, with the
          //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
          //              the cloud/fog share of the gather keep the vanilla matrix, as does
          //              transmittance. Each Off arm is the complete native expression.
          _9727 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(0, _9617, _9618, _9619, _9454, _9457, _9459, (_9635 * _9523)) + SKY_RAY_INSCATTER(0, _9560, _9561, _9562, (_9454 * _6042), (_9457 * _6043), (_9459 * _6044), _9523)) + _5795) + (((((_9660 * _9654) + ((_9671 + (_9665 * _9433)) * _9477)) * _9632) + (_9678 * ((_9654 * _9657) + (_9684 * _9433)))) * 25.0f))
            : (((_9578 * ((_9632 * _9635) + _9678)) + _5795) + (((((_9660 * _9654) + ((_9671 + (_9665 * _9433)) * _9477)) * _9632) + (_9678 * ((_9654 * _9657) + (_9684 * _9433)))) * 25.0f));
          _9728 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(1, _9617, _9618, _9619, _9454, _9457, _9459, (_9635 * _9523)) + SKY_RAY_INSCATTER(1, _9560, _9561, _9562, (_9454 * _6042), (_9457 * _6043), (_9459 * _6044), _9523)) + _5794) + (((((_9660 * _9655) + ((_9671 + (_9665 * _9433)) * _9477)) * _9633) + (_9679 * ((_9655 * _9657) + (_9684 * _9433)))) * 25.0f))
            : (((_9579 * ((_9633 * _9635) + _9679)) + _5794) + (((((_9660 * _9655) + ((_9671 + (_9665 * _9433)) * _9477)) * _9633) + (_9679 * ((_9655 * _9657) + (_9684 * _9433)))) * 25.0f));
          _9729 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(2, _9617, _9618, _9619, _9454, _9457, _9459, (_9635 * _9523)) + SKY_RAY_INSCATTER(2, _9560, _9561, _9562, (_9454 * _6042), (_9457 * _6043), (_9459 * _6044), _9523)) + _5793) + (((((_9660 * _9656) + ((_9671 + (_9665 * _9433)) * _9477)) * _9634) + (_9680 * ((_9656 * _9657) + (_9684 * _9433)))) * 25.0f))
            : (((_9580 * ((_9634 * _9635) + _9680)) + _5793) + (((((_9660 * _9656) + ((_9671 + (_9665 * _9433)) * _9477)) * _9634) + (_9680 * ((_9656 * _9657) + (_9684 * _9433)))) * 25.0f));
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix instead of collapsing each output row onto its own
          //              channel, the single-scatter term against the view transmittance triple
          //              (_9492/_9493/_9494) and the multi-scatter gather against the sun
          //              transmittance triple (_9560/_9561/_9562), with the per-wavelength gather
          //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
          //              share of the gather carry display-referred colour and keep the vanilla
          //              matrix, as does transmittance. Each Off arm is the complete native
          //              expression.
          _9730 = SPECTRAL_SKY_AMBIENT
            ? (((((_9543 * ((_9530 * _9433) + (_9536 * _9425))) * SKY_VAN_DOT(0, _9492, _9493, _9494)) + SKY_RAY_INSCATTER(0, _9492, _9493, _9494, _9454, _9457, _9459, _9524) + SKY_RAY_INSCATTER(0, _9560, _9561, _9562, (_9454 * _6039), (_9457 * _6040), (_9459 * _6041), _9523) + (((_9582 * _9433) * _6039) * _9575)) * _336) + _5792)
            : (((((((_9582 * _9433) + _9578) * _6039) * _9575) + ((((_9493 * 0.33951f) + (_9492 * 0.61312f)) + (_9494 * 0.04737f)) * ((_9543 * ((_9530 * _9433) + (_9536 * _9425))) + (_9454 * _9524)))) * _336) + _5792);
          _9731 = SPECTRAL_SKY_AMBIENT
            ? (((((_9543 * ((_9530 * _9433) + (_9536 * _9426))) * SKY_VAN_DOT(1, _9492, _9493, _9494)) + SKY_RAY_INSCATTER(1, _9492, _9493, _9494, _9454, _9457, _9459, _9524) + SKY_RAY_INSCATTER(1, _9560, _9561, _9562, (_9454 * _6039), (_9457 * _6040), (_9459 * _6041), _9523) + (((_9582 * _9433) * _6040) * _9576)) * _336) + _5791)
            : (((((((_9582 * _9433) + _9579) * _6040) * _9576) + ((((_9493 * 0.91636f) + (_9492 * 0.0702f)) + (_9494 * 0.01345f)) * ((_9543 * ((_9530 * _9433) + (_9536 * _9426))) + (_9457 * _9524)))) * _336) + _5791);
          _9732 = SPECTRAL_SKY_AMBIENT
            ? (((((_9543 * ((_9530 * _9433) + (_9536 * _9427))) * SKY_VAN_DOT(2, _9492, _9493, _9494)) + SKY_RAY_INSCATTER(2, _9492, _9493, _9494, _9454, _9457, _9459, _9524) + SKY_RAY_INSCATTER(2, _9560, _9561, _9562, (_9454 * _6039), (_9457 * _6040), (_9459 * _6041), _9523) + (((_9582 * _9433) * _6041) * _9577)) * _336) + _5790)
            : (((((((_9582 * _9433) + _9580) * _6041) * _9577) + ((((_9493 * 0.10958f) + (_9492 * 0.02062f)) + (_9494 * 0.8698f)) * ((_9543 * ((_9530 * _9433) + (_9536 * _9427))) + (_9459 * _9524)))) * _336) + _5790);
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          _9733 = _9442;
          _9734 = _9443;
          _9735 = _9444;
          _9736 = _9445;
          _9737 = _5781;
        } else {
          _9725 = _5797;
          _9726 = _5796;
          _9727 = _5795;
          _9728 = _5794;
          _9729 = _5793;
          _9730 = _5792;
          _9731 = _5791;
          _9732 = _5790;
          _9733 = _5789;
          _9734 = _5788;
          _9735 = _5799;
          _9736 = _5786;
          _9737 = _5781;
        }
        __defer_435_9724 = true;
      } else {
        _10433 = _5797;
        _10434 = _5796;
        _10435 = _5795;
        _10436 = _5794;
        _10437 = _5793;
        _10438 = _5792;
        _10439 = _5791;
        _10440 = _5790;
        _10441 = _5789;
        _10442 = _5788;
        _10443 = _5799;
        _10444 = _5786;
        _10445 = 0.0f;
        _10446 = 0.0f;
        _10447 = 0.0f;
      }
    } else {
      _9725 = _115;
      _9726 = _116;
      _9727 = _118;
      _9728 = _119;
      _9729 = _120;
      _9730 = _121;
      _9731 = _122;
      _9732 = _123;
      _9733 = _124;
      _9734 = _125;
      _9735 = _126;
      _9736 = _127;
      _9737 = 0.0f;
      __defer_435_9724 = true;
    }
    if (__defer_435_9724) {
      if (_466) {
        if (_9737 < _162) {
          _9744 = (_162 * _71) + _136;
          _9745 = (_162 * _73) + _138;
          _9747 = _distanceScale;
          _9749 = min((_9747 * _9737), _162);
          _9753 = (_9749 * _71) + _136;
          _9754 = (_9749 * _73) + _138;
          _9756 = _sunDirection.x;
          _9757 = _sunDirection.y;
          _9758 = _sunDirection.z;
          _9760 = _earthRadius;
          _9761 = _9760 + _137;
          _9762 = _9761 + (_9749 * _66);
          _9768 = sqrt(((_9754 * _9754) + (_9753 * _9753)) + (_9762 * _9762));
          _9769 = _9753 / _9768;
          _9770 = _9762 / _9768;
          _9771 = _9754 / _9768;
          _9774 = dot(float3(_9769, _9770, _9771), float3(_71, _66, _73));
          _9776 = dot(float3(_71, _66, _73), float3(_9756, _9757, _9758));
          _9778 = _atmosphereThickness;
          _9779 = _9778 + -16.0f;
          _9781 = min(max(max((_9768 - _9760), 0.01f), 16.0f), _9779);
          _9783 = _9778 + -32.0f;
          _9789 = max(_9781, 0.0f);
          _9790 = _9760 * 2.0f;
          _9796 = (-0.0f - sqrt((_9789 + _9790) * _9789)) / (_9789 + _9760);
          _9797 = (_9774 > _9796);
          if (_9797) {
            _9819 = ((exp2(log2(saturate((_9774 - _9796) / (1.0f - _9796))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9819 = ((exp2(log2(saturate((_9796 - _9774) / (_9796 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9821 = (exp2(log2(saturate((_9781 + -16.0f) / _9783)) * 0.5f) * 0.96875f) + 0.015625f;
          _9826 = (1.0f - exp2(-1.1541561f - (dot(float3(_9769, _9770, _9771), float3(_9756, _9757, _9758)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9829 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _9819, _9826), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9834 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _9819, _9826), 0.0f);
          _9839 = _miePhaseConst;
          _9841 = (_9776 * _9776) + 1.0f;
          _9842 = _9841 * 0.059683103f;
          _9846 = _9839 * _9839;
          _9852 = _9846 + 1.0f;
          _9853 = _9839 * 2.0f;
          _9860 = (((1.0f - _9846) * 3.0f) / ((_9846 + 2.0f) * 2.0f)) * 0.07957747f;
          _9861 = (_9841 / exp2(log2(_9852 - (_9853 * _9776)) * 1.5f)) * _9860;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9866 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _9819, _9826), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9871 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _9819, _9826), 0.0f);
          _9875 = _9761 + (_162 * _66);
          _9881 = sqrt(((_9745 * _9745) + (_9744 * _9744)) + (_9875 * _9875));
          _9882 = _9744 / _9881;
          _9883 = _9875 / _9881;
          _9884 = _9745 / _9881;
          _9887 = dot(float3(_9882, _9883, _9884), float3(_71, _66, _73));
          _9890 = min(max(max((_9881 - _9760), 0.01f), 16.0f), _9779);
          _9897 = max(_9890, 0.0f);
          _9903 = (-0.0f - sqrt((_9897 + _9790) * _9897)) / (_9897 + _9760);
          _9904 = (_9887 > _9903);
          if (_9904) {
            _9926 = ((exp2(log2(saturate((_9887 - _9903) / (1.0f - _9903))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9926 = ((exp2(log2(saturate((_9903 - _9887) / (_9903 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9928 = (exp2(log2(saturate((_9890 + -16.0f) / _9783)) * 0.5f) * 0.96875f) + 0.015625f;
          _9933 = (1.0f - exp2(-1.1541561f - (dot(float3(_9882, _9883, _9884), float3(_9756, _9757, _9758)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9934 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _9926, _9933), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9938 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _9926, _9933), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9948 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _9926, _9933), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9952 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _9926, _9933), 0.0f);
          _9965 = dot(float3(_9753, _9762, _9754), float3(_71, _66, _73));
          _9966 = _9965 / _9768;
          _9967 = _9749 - _162;
          _9968 = _9967 * _71;
          _9969 = _9967 * _66;
          _9970 = _9967 * _73;
          _9976 = sqrt(((_9968 * _9968) + (_9969 * _9969)) + (_9970 * _9970));
          _9977 = _rayleighScaledHeight;
          _9978 = _mieScaledHeight;
          _9983 = sqrt((0.5f / _9977) * _9768);
          _9984 = sqrt((0.5f / _9978) * _9768);
          _9986 = (_9976 + _9965) / _9768;
          _9987 = _9983 * _9966;
          _9988 = _9986 * _9983;
          _9989 = _9984 * _9966;
          _9990 = _9986 * _9984;
          _10011 = (float)((int)((int)((int)(uint)((int)(_9987 > 0.0f))) - (int)((int)(uint)((int)(_9987 < 0.0f)))));
          _10012 = (float)((int)((int)((int)(uint)((int)(_9988 > 0.0f))) - (int)((int)(uint)((int)(_9988 < 0.0f)))));
          _10013 = (float)((int)((int)((int)(uint)((int)(_9989 > 0.0f))) - (int)((int)(uint)((int)(_9989 < 0.0f)))));
          _10014 = (float)((int)((int)((int)(uint)((int)(_9990 > 0.0f))) - (int)((int)(uint)((int)(_9990 < 0.0f)))));
          _10015 = _9987 * _9987;
          _10016 = _9989 * _9989;
          _10017 = (_10012 > _10011);
          if (_10017) {
            _10022 = exp2(_10015 * 1.442695f);
          } else {
            _10022 = 0.0f;
          }
          _10023 = (_10014 > _10013);
          if (_10023) {
            _10028 = exp2(_10016 * 1.442695f);
          } else {
            _10028 = 0.0f;
          }
          _10059 = -0.0f - _9976;
          _10065 = ((_9976 / (_9768 * 2.0f)) + _9966) * 1.442695f;
          _10072 = _9768 * 6.2831f;
          _10077 = _9760 - _9768;
          _10084 = exp2((_10077 / _9977) * 1.442695f) * sqrt(_9977 * _10072);
          _10085 = dot(float2((_10011 / (sqrt((_10015 * 1.52f) + 4.0f) + (abs(_9987) * 2.3193f))), (exp2(_10065 * (_10059 / _9977)) * (_10012 / (sqrt(((_9988 * _9988) * 1.52f) + 4.0f) + (abs(_9988) * 2.3193f))))), float2(1.0f, -1.0f));
          _10086 = dot(float2((_10013 / (sqrt((_10016 * 1.52f) + 4.0f) + (abs(_9989) * 2.3193f))), (exp2(_10065 * (_10059 / _9978)) * (_10014 / (sqrt(((_9990 * _9990) * 1.52f) + 4.0f) + (abs(_9990) * 2.3193f))))), float2(1.0f, -1.0f));
          _10089 = (_10085 + _10022) * _10084;
          _10091 = _rayleighScatteringColor;
          _10103 = _mieAerosolDensity;
          _10104 = _mieAerosolAbsorption;
          _10109 = ((_10104 + 1.0f) * _10103) * ((sqrt(_9978 * _10072) * 2e-05f) * exp2((_10077 / _9978) * 1.442695f));
          _10110 = _10109 * (_10086 + _10028);
          _10111 = _ozoneRatio;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          float3 _rndx_beta_8339 = SkySpectralRayleighBeta(_10091);
          _10115 = _rndx_beta_8339.r + (_10111 * SKY_OZONE_1);
          _10118 = _rndx_beta_8339.g + (_10111 * SKY_OZONE_2);
          _10121 = _rndx_beta_8339.b + (_10111 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _10149 = _moonDirection.x;
          _10150 = _moonDirection.y;
          _10151 = _moonDirection.z;
          _10153 = dot(float3(_71, _66, _73), float3(_10149, _10150, _10151));
          if (_9797) {
            _10175 = ((exp2(log2(saturate((_9774 - _9796) / (1.0f - _9796))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _10175 = ((exp2(log2(saturate((_9796 - _9774) / (_9796 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _10180 = (1.0f - exp2(-1.1541561f - (dot(float3(_9769, _9770, _9771), float3(_10149, _10150, _10151)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _10181 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _10175, _10180), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _10185 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _10175, _10180), 0.0f);
          _10190 = (_10153 * _10153) + 1.0f;
          _10191 = _10190 * 0.059683103f;
          _10201 = (_10190 / exp2(log2(_9852 - (_9853 * _10153)) * 1.5f)) * _9860;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _10205 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _10175, _10180), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _10209 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9821, _10175, _10180), 0.0f);
          if (_9904) {
            _10235 = ((exp2(log2(saturate((_9887 - _9903) / (1.0f - _9903))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _10235 = ((exp2(log2(saturate((_9903 - _9887) / (_9903 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _10240 = (1.0f - exp2(-1.1541561f - (dot(float3(_9882, _9883, _9884), float3(_10149, _10150, _10151)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _10241 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _10235, _10240), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _10245 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _10235, _10240), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _10255 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _10235, _10240), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _10259 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9928, _10235, _10240), 0.0f);
          if (_10017) {
            _10276 = exp2(_10015 * 1.442695f);
          } else {
            _10276 = 0.0f;
          }
          if (_10023) {
            _10281 = exp2(_10016 * 1.442695f);
          } else {
            _10281 = 0.0f;
          }
          _10284 = (_10276 + _10085) * _10084;
          _10285 = _10109 * (_10281 + _10086);
          _10317 = max(0.0f, (((((_9861 * _9834.x) + (_9829.x * _9842)) + _9866.x) + _9871.x) - (exp2(((_10115 * _10089) + _10110) * -1.442695f) * ((((_9938.x * _9861) + (_9934.x * _9842)) + _9948.x) + _9952.x))));
          _10318 = max(0.0f, (((((_9861 * _9834.y) + (_9829.y * _9842)) + _9866.y) + _9871.y) - (exp2(((_10118 * _10089) + _10110) * -1.442695f) * ((((_9938.y * _9861) + (_9934.y * _9842)) + _9948.y) + _9952.y))));
          _10319 = max(0.0f, (((((_9861 * _9834.z) + (_9829.z * _9842)) + _9866.z) + _9871.z) - (exp2(((_10121 * _10089) + _10110) * -1.442695f) * ((((_9938.z * _9861) + (_9934.z * _9842)) + _9948.z) + _9952.z))));
          _10320 = max(0.0f, (((((_10201 * _10185.x) + (_10181.x * _10191)) + _10205.x) + _10209.x) - (exp2((_10285 + (_10284 * _10115)) * -1.442695f) * ((((_10245.x * _10201) + (_10241.x * _10191)) + _10255.x) + _10259.x))));
          _10321 = max(0.0f, (((((_10201 * _10185.y) + (_10181.y * _10191)) + _10205.y) + _10209.y) - (exp2((_10285 + (_10284 * _10118)) * -1.442695f) * ((((_10245.y * _10201) + (_10241.y * _10191)) + _10255.y) + _10259.y))));
          _10322 = max(0.0f, (((((_10201 * _10185.z) + (_10181.z * _10191)) + _10205.z) + _10209.z) - (exp2((_10285 + (_10284 * _10121)) * -1.442695f) * ((((_10245.z * _10201) + (_10241.z * _10191)) + _10255.z) + _10259.z))));
        } else {
          _10317 = 0.0f;
          _10318 = 0.0f;
          _10319 = 0.0f;
          _10320 = 0.0f;
          _10321 = 0.0f;
          _10322 = 0.0f;
        }
        _10325 = _rayleighScatteringColor;
        _10338 = _mieAerosolDensity;
        _10339 = _mieAerosolAbsorption;
        _10345 = _ozoneRatio;
        _10350 = _cloudScatteringCoefficient;
        _10351 = _distanceScale;
        _10356 = ((_10350 / _10351) * (_9736 + _9735)) + (((_9734 * 2e-05f) * _10338) * (_10339 + 1.0f));
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        float3 _rndx_beta_8116 = SkySpectralRayleighBeta(_10325);
        _10367 = exp2((((_rndx_beta_8116.r + (_10345 * SKY_OZONE_1)) * _9733) + _10356) * -1.442695f);
        _10368 = exp2((((_rndx_beta_8116.g + (_10345 * SKY_OZONE_2)) * _9733) + _10356) * -1.442695f);
        _10369 = exp2((_10356 + (((_10345 * SKY_OZONE_3) + _rndx_beta_8116.b) * _9733)) * -1.442695f);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _10388 = (((_10317 * _336) * _10367) + _9730) + (((_10367 * _10320) + _9727) * _443);
        _10389 = (((_10318 * _336) * _10368) + _9731) + (((_10368 * _10321) + _9728) * _443);
        _10390 = (((_10319 * _336) * _10369) + _9732) + (((_10369 * _10322) + _9729) * _443);
        _10407 = _atmosphereSeaBaseline;
        _10409 = _viewPos.y;
        if (!((_10407 - _10409) <= 0.0f)) {
          _10419 = saturate(max(0.0f, (((-0.0f - (_66 * (_131 + _129))) - _137) + _10407)) * 2.0f);  // [sem: expr_sat]
          _10428 = (((1.0f - ((_10419 * _10419) * (3.0f - (_10419 * 2.0f)))) * 0.98f) + 0.02f);
        } else {
          _10428 = 1.0f;
        }
        _10433 = _9725;
        _10434 = _9726;
        _10435 = _9727;
        _10436 = _9728;
        _10437 = _9729;
        _10438 = _9730;
        _10439 = _9731;
        _10440 = _9732;
        _10441 = _9733;
        _10442 = _9734;
        _10443 = _9735;
        _10444 = _9736;
        _10445 = (_10428 * (((_10389 * 0.33951f) + (_10388 * 0.61312f)) + (_10390 * 0.04737f)));
        _10446 = (_10428 * (((_10389 * 0.91636f) + (_10388 * 0.0702f)) + (_10390 * 0.01345f)));
        _10447 = (_10428 * (((_10389 * 0.10958f) + (_10388 * 0.02062f)) + (_10390 * 0.8698f)));
      } else {
        _10433 = _9725;
        _10434 = _9726;
        _10435 = _9727;
        _10436 = _9728;
        _10437 = _9729;
        _10438 = _9730;
        _10439 = _9731;
        _10440 = _9732;
        _10441 = _9733;
        _10442 = _9734;
        _10443 = _9735;
        _10444 = _9736;
        _10445 = 0.0f;
        _10446 = 0.0f;
        _10447 = 0.0f;
      }
    }
  } else {
    _10433 = _115;
    _10434 = _116;
    _10435 = _118;
    _10436 = _119;
    _10437 = _120;
    _10438 = _121;
    _10439 = _122;
    _10440 = _123;
    _10441 = _124;
    _10442 = _125;
    _10443 = _126;
    _10444 = _127;
    _10445 = 0.0f;
    _10446 = 0.0f;
    _10447 = 0.0f;
  }
  _10448 = (uint)(SV_DispatchThreadID.x) << 2;
  __3__39__0__1__g_precomputedAmbientCacheUAV[_10448] = float4(_10441, _10442, _10443, _10444);
  __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_10448) | (int)(2))] = float4(_10438, _10439, _10440, select((_10434 != 0), 0.0f, 1.0f));
  __3__39__0__1__g_precomputedAmbientCacheUAV[((int)(_10448) | (int)(3))] = float4(_10435, _10436, _10437, _10433);
  _10457 = _temporalReprojectionParams.w;
  bool __defer_10432_20712 = false;
  if (_10457 > 0.5f) {
    _10461 = _earthRadius;
    _10463 = _atmosphereThickness;
    _10464 = _10463 + _10461;
    _10466 = _cloudVisibleRange;
    _10468 = _viewPos.x;
    _10469 = _viewPos.y;
    _10471 = _viewPos.z;
    _10472 = _10469 + _10461;
    _10474 = dot(float3(_10468, _10472, _10471), float3(_71, _66, _73)) * 2.0f;
    _10475 = dot(float3(_10468, _10472, _10471), float3(_10468, _10472, _10471));
    _10478 = _10474 * _10474;
    _10480 = _10478 - ((_10475 - (_10464 * _10464)) * _152);
    if (!(_10480 < 0.0f)) {
      _10488 = ((sqrt(_10480) - _10474) / (_145 * 2.0f));
    } else {
      _10488 = -1.0f;
    }
    if (!(_10488 <= 0.0f)) {
      _10492 = _sunSizeAngleCosine;
      _10494 = (1.0f - _10492) * 6.2831855f;
      _10496 = _moonDirection.x;
      _10497 = _moonDirection.y;
      _10498 = _moonDirection.z;
      _10500 = _sunDirection.x;
      _10501 = _sunDirection.y;
      _10502 = _sunDirection.z;
      _10506 = acos(min(max(dot(float3(_10500, _10501, _10502), float3(_10496, _10497, _10498)), -1.0f), 1.0f));
      _10507 = _10506 * 57.295776f;
      _10509 = _moonSizeAngle;
      _10510 = _sunSizeAngle;
      if (_10507 > (_10509 + _10510)) {
        _10555 = (_10510 * _10510);
        _10556 = 0.0f;
      } else {
        _10520 = _10509 * _10509;
        _10521 = _10510 * _10510;
        if (!(_10507 <= (abs(_10510 - _10509) + 0.05f))) {
          _10526 = _10507 * _10507;
          _10529 = _10506 * 114.59155f;
          _10535 = acos(min(max((((_10526 + _10521) - _10520) / (_10529 * _10510)), -1.0f), 1.0f)) * 2.0f;
          _10543 = acos(min(max((((_10526 - _10521) + _10520) / (_10509 * _10529)), -1.0f), 1.0f)) * 2.0f;
          _10555 = _10521;
          _10556 = (((((_10543 * _10520) + (_10535 * _10521)) - (sin(_10535) * _10521)) - (sin(_10543) * _10520)) * 0.5f);
        } else {
          _10555 = _10521;
          _10556 = (min(_10521, _10520) * 3.1415927f);
        }
      }
      _10560 = _sunLightIntensity;
      _10561 = _sunLightPreset;
      _10564 = min(16.0f, (_10463 + -16.0f));
      _10572 = max(_10564, 0.0f);
      _10579 = (-0.0f - sqrt((_10572 + (_10461 * 2.0f)) * _10572)) / (_10572 + _10461);
      _10580 = (_10579 < 1.0f);
      if (!_10580) {
        _10592 = ((exp2(log2(saturate((_10579 + -1.0f) / (_10579 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      } else {
        _10592 = 0.99609375f;
      }
      _10594 = (exp2(log2(saturate((_10564 + -16.0f) / (_10463 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
      _10600 = _rayleighScatteringColor;
      _10613 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      float3 _rndx_beta_8910 = SkySpectralRayleighBeta(_10600);
      _10617 = _rndx_beta_8910.r + (_10613 * SKY_OZONE_1);
      _10618 = _rndx_beta_8910.g + (_10613 * SKY_OZONE_2);
      _10619 = _rndx_beta_8910.b + (_10613 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10620 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10594, _10592), 0.0f))).x) * -1.442695f;
      _10632 = _underwaterLightExtinction;
      _10633 = (_10632 == 0.0f);
      if (!_10633) {
        _10635 = _atmosphereSeaBaseline;
        _10637 = _underwaterExtinctionStartDepth;
        _10639 = _underwaterExtinctionEndDepth;
        _10644 = saturate(((_10635 - _10469) - _10637) / (_10639 - _10637));  // [sem: expr_sat]
      } else {
        _10644 = 0.0f;  // [sem: expr_sat]
      }
      _10646 = _underwatertExtinctionScale.x;
      _10648 = -0.0f - (_10646 * _10632);
      _10651 = _exposure0.x;
      _10653 = _inverseExposureBoostMax;
      _10654 = min(_10653, max(1.0f, _10651));
      _10660 = (((1.0f - saturate(_10556 / (_10555 * 3.1415927f))) * _10494) * ((_10561 * _10560) / (dot(float3(exp2(_10617 * _10620), exp2(_10618 * _10620), exp2(_10619 * _10620)), float3(0.299f, 0.587f, 0.114f)) * _10494))) * exp2(((_10644 * _10648) / _10654) * 1.442695f);
      _10661 = dot(float3(_71, _66, _73), float3(_10500, _10501, _10502));
      _10663 = _cloudPhaseConstFront;
      _10664 = _10663 * _10663;
      _10671 = (_10661 * _10661) + 1.0f;
      _10672 = _10664 + 1.0f;
      _10680 = (((1.0f - _10664) * 3.0f) / ((_10664 + 2.0f) * 2.0f)) * 0.07957747f;
      _10681 = (_10671 / exp2(log2(_10672 - ((_10661 * 2.0f) * _10663)) * 1.5f)) * _10680;
      _10682 = _cloudPhaseConstBack;
      _10683 = _10682 * _10682;
      _10689 = _10683 + 1.0f;
      _10690 = _10682 * -2.0f;
      _10697 = (((1.0f - _10683) * 3.0f) / ((_10683 + 2.0f) * 2.0f)) * 0.039788734f;
      _10699 = ((_10671 / exp2(log2(_10689 - (_10690 * _10661)) * 1.5f)) * _10697) + _10681;
      _10701 = _moonSizeAngleCosine;
      _10703 = _moonLightIntensity;
      _10704 = _moonLightPreset;
      _10706 = (1.0f - _10701) * 6.2831855f;
      if (!_10580) {
        _10718 = ((exp2(log2(saturate((_10579 + -1.0f) / (_10579 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      } else {
        _10718 = 0.99609375f;
      }
      _10721 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10594, _10718), 0.0f))).x) * -1.442695f;
      if (!_10633) {
        _10732 = _atmosphereSeaBaseline;
        _10734 = _underwaterExtinctionStartDepth;
        _10736 = _underwaterExtinctionEndDepth;
        _10741 = saturate(((_10732 - _10469) - _10734) / (_10736 - _10734));  // [sem: expr_sat]
      } else {
        _10741 = 0.0f;  // [sem: expr_sat]
      }
      if (!_10633) {
        _10747 = _atmosphereSeaBaseline;
        _10749 = _underwaterExtinctionStartDepth;
        _10751 = _underwaterExtinctionEndDepth;
        _10756 = saturate(((_10747 - _10469) - _10749) / (_10751 - _10749));  // [sem: expr_sat]
      } else {
        _10756 = 0.0f;  // [sem: expr_sat]
      }
      _10763 = ((((_10704 * _10703) / (dot(float3(exp2(_10721 * _10617), exp2(_10721 * _10618), exp2(_10721 * _10619)), float3(0.299f, 0.587f, 0.114f)) * _10706)) * _10706) * exp2(((_10741 * _10648) / _10654) * 1.442695f)) * exp2(((_10756 * _10648) / _10654) * 1.442695f);
      _10764 = dot(float3(_71, _66, _73), float3(_10496, _10497, _10498));
      _10766 = (_10764 * _10764) + 1.0f;
      _10767 = _10764 * 2.0f;
      _10774 = (_10766 / exp2(log2(_10672 - (_10767 * _10663)) * 1.5f)) * _10680;
      _10782 = ((_10766 / exp2(log2(_10689 - (_10690 * _10764)) * 1.5f)) * _10697) + _10774;
      _10783 = min(_10466, _10466);
      if (_83) {
        _10786 = _cloudDensityVolumeInfo.x;
        if (!((uint)((int)((uint)((uint)(_10786)) + (uint)(-1))) > (uint)15)) {
          _10790 = _cloudDensityVolumeInfo.y;
          if ((_10790 & 1) == 0) {
            _10992 = 0.0f;
            _10993 = 3.4028235e+38f;
            _10994 = ((int)((uint)((uint)(1) << (_10786 & 31)) + (uint)(-1)));
          } else {
            _10799 = 0;
            _10800 = 3.4028235e+38f;
            _10801 = 0.0f;
            _10802 = 0;
            while(true) {
              if ((uint)_10799 < (uint)_10786) {
                _10807 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[0].x;
                _10808 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[1].x;
                _10809 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[2].x;
                _10811 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[0].y;
                _10812 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[1].y;
                _10813 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[2].y;
                _10815 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[0].z;
                _10816 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[1].z;
                _10817 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[2].z;
                _10819 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[0].w;
                _10820 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[1].w;
                _10821 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_10799]._relativeWorldToLocal)[2].w;
                _10825 = mad(_10815, _10471, mad(_10811, _10469, (_10807 * _10468))) + _10819;
                _10829 = mad(_10816, _10471, mad(_10812, _10469, (_10808 * _10468))) + _10820;
                _10833 = mad(_10817, _10471, mad(_10813, _10469, (_10809 * _10468))) + _10821;
                _10836 = mad(_10815, _73, mad(_10811, _66, (_10807 * _71)));
                _10839 = mad(_10816, _73, mad(_10812, _66, (_10808 * _71)));
                _10842 = mad(_10817, _73, mad(_10813, _66, (_10809 * _71)));
                _10843 = abs(_10836);
                bool __defer_10804_10848 = false;
                if (!(_10843 < 1e-06f) || !(abs(_10825) > 0.5f)) {
                  __defer_10804_10848 = true;
                } else {
                  _10982 = _10800;
                  _10983 = _10801;
                  _10984 = _10802;
                }
                if (__defer_10804_10848) {
                  _10849 = abs(_10839);
                  bool __defer_10848_10854 = false;
                  if (!(_10849 < 1e-06f) || !(abs(_10829) > 0.5f)) {
                    __defer_10848_10854 = true;
                  } else {
                    _10982 = _10800;
                    _10983 = _10801;
                    _10984 = _10802;
                  }
                  if (__defer_10848_10854) {
                    _10855 = abs(_10842);
                    bool __defer_10854_10860 = false;
                    if (!(_10855 < 1e-06f) || !(abs(_10833) > 0.5f)) {
                      __defer_10854_10860 = true;
                    } else {
                      _10982 = _10800;
                      _10983 = _10801;
                      _10984 = _10802;
                    }
                    if (__defer_10854_10860) {
                      _10870 = max(_10843, 1e-06f) * select((_10836 < 0.0f), -1.0f, 1.0f);
                      _10871 = max(_10849, 1e-06f) * select((_10839 < 0.0f), -1.0f, 1.0f);
                      _10872 = max(_10855, 1e-06f) * select((_10842 < 0.0f), -1.0f, 1.0f);
                      _10876 = (-0.5f - _10825) / _10870;
                      _10877 = (-0.5f - _10829) / _10871;
                      _10878 = (-0.5f - _10833) / _10872;
                      _10882 = (0.5f - _10825) / _10870;
                      _10883 = (0.5f - _10829) / _10871;
                      _10884 = (0.5f - _10833) / _10872;
                      _10895 = max(max(max(min(_10876, _10882), min(_10877, _10883)), min(_10878, _10884)), 0.0f);
                      _10896 = min(min(min(max(_10876, _10882), max(_10877, _10883)), max(_10878, _10884)), _10488);
                      if (!(_10896 < _10895)) {
                        _10900 = __3__37__0__0__g_cloudDensityVolumes[_10799]._shapeParameter.z;
                        _10901 = __3__37__0__0__g_cloudDensityVolumes[_10799]._shapeParameter.w;
                        _10903 = __3__37__0__0__g_cloudDensityVolumes[_10799]._macroNoiseParameter.y;
                        _10905 = __3__37__0__0__g_cloudDensityVolumes[_10799]._modeParameter.x;
                        _10908 = __3__37__0__0__g_cloudDensityVolumes[_10799]._tornadoParameter.x;
                        _10909 = __3__37__0__0__g_cloudDensityVolumes[_10799]._tornadoParameter.y;
                        _10914 = (max(_10903, 0.0f) * 0.5f) + (max(_10901, 0.0001f) - _10900);
                        if (_10905 == 1) {
                          _10919 = __3__37__0__0__g_cloudDensityVolumes[_10799]._animationParameter.x;
                          _10920 = __3__37__0__0__g_cloudDensityVolumes[_10799]._spiralParameter.z;
                          _10921 = __3__37__0__0__g_cloudDensityVolumes[_10799]._spiralParameter.y;
                          _10923 = __3__37__0__0__g_cloudDensityVolumes[_10799]._vortexParameter.w;
                          _10942 = (((_10914 + 1.001f) + max(_10919, 0.0f)) + (max(_10923, 0.0f) * 0.5f));
                          _10943 = (1.0f / max(max(_10921, _10920), 0.0001f));
                        } else {
                          if (_10905 == 2) {
                            _10942 = ((_10914 + 0.001f) + max(max(_10908, _10909), 0.0001f));
                            _10943 = 0.0f;
                          } else {
                            _10942 = (_10914 + 1.001f);
                            _10943 = 1.0f;
                          }
                        }
                        _10944 = _10942 * 0.5f;
                        if (!(_10944 <= 0.0f)) {
                          _10947 = _10943 * _10829;
                          _10948 = _10943 * _10839;
                          _10949 = dot(float3(_10836, _10948, _10842), float3(_10836, _10948, _10842));
                          _10952 = dot(float3(_10825, _10947, _10833), float3(_10825, _10947, _10833)) - (_10944 * _10944);
                          bool __defer_10946_10972 = false;
                          if (_10949 < 1e-12f) {
                            _10973 = (_10952 < 0.0f);
                            _10974 = _10895;
                            _10975 = _10896;
                            __defer_10946_10972 = true;
                          } else {
                            _10957 = dot(float3(_10825, _10947, _10833), float3(_10836, _10948, _10842));
                            _10960 = (_10957 * _10957) - (_10952 * _10949);
                            if (!(_10960 < 0.0f)) {
                              _10963 = sqrt(_10960);
                              _10967 = max(_10895, (((-0.0f - _10957) - _10963) / _10949));
                              _10970 = min(_10896, ((_10963 - _10957) / _10949));
                              _10973 = (_10970 >= _10967);
                              _10974 = _10967;
                              _10975 = _10970;
                              __defer_10946_10972 = true;
                            } else {
                              _10982 = _10800;
                              _10983 = _10801;
                              _10984 = _10802;
                            }
                          }
                          if (__defer_10946_10972) {
                            if (_10973) {
                              _10982 = min(_10800, _10974);
                              _10983 = max(_10801, _10975);
                              _10984 = ((int)(_10802) | (int)((int)((uint)(1) << _10799)));
                            } else {
                              _10982 = _10800;
                              _10983 = _10801;
                              _10984 = _10802;
                            }
                          }
                        } else {
                          _10982 = _10800;
                          _10983 = _10801;
                          _10984 = _10802;
                        }
                      } else {
                        _10982 = _10800;
                        _10983 = _10801;
                        _10984 = _10802;
                      }
                    }
                  }
                }
                _10985 = (int)(_10799) + (int)(1);
                if ((uint)_10985 < (uint)16) {
                  _10799 = _10985;
                  _10800 = _10982;
                  _10801 = _10983;
                  _10802 = _10984;
                  continue;
                } else {
                  _10988 = _10982;
                  _10989 = _10983;
                  _10990 = _10984;
                }
              } else {
                _10988 = _10800;
                _10989 = _10801;
                _10990 = _10802;
              }
              _10992 = _10988;
              _10993 = _10989;
              _10994 = _10990;
              break;
            }
          }
        } else {
          _10992 = 3.4028235e+38f;
          _10993 = 0.0f;
          _10994 = 0;
        }
        _10996 = _heightFogDensityVolumeInfo.x;
        if (!((uint)((int)((uint)((uint)(_10996)) + (uint)(-1))) > (uint)15)) {
          _11000 = _heightFogDensityVolumeInfo.y;
          if ((_11000 & 1) == 0) {
            _11124 = 0.0f;
            _11125 = 3.4028235e+38f;
            _11126 = ((int)((uint)((uint)(1) << (_10996 & 31)) + (uint)(-1)));
          } else {
            _11009 = 0;
            _11010 = 3.4028235e+38f;
            _11011 = 0.0f;
            _11012 = 0;
            while(true) {
              if ((uint)_11009 < (uint)_10996) {
                _11017 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[0].x;
                _11018 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[1].x;
                _11019 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[2].x;
                _11021 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[0].y;
                _11022 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[1].y;
                _11023 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[2].y;
                _11025 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[0].z;
                _11026 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[1].z;
                _11027 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[2].z;
                _11029 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[0].w;
                _11030 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[1].w;
                _11031 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_11009]._relativeWorldToLocal)[2].w;
                _11035 = mad(_11025, _10471, mad(_11021, _10469, (_11017 * _10468))) + _11029;
                _11039 = mad(_11026, _10471, mad(_11022, _10469, (_11018 * _10468))) + _11030;
                _11043 = mad(_11027, _10471, mad(_11023, _10469, (_11019 * _10468))) + _11031;
                _11046 = mad(_11025, _73, mad(_11021, _66, (_11017 * _71)));
                _11049 = mad(_11026, _73, mad(_11022, _66, (_11018 * _71)));
                _11052 = mad(_11027, _73, mad(_11023, _66, (_11019 * _71)));
                _11053 = abs(_11046);
                bool __defer_11014_11058 = false;
                if (!(_11053 < 1e-06f) || !(abs(_11035) > 0.5f)) {
                  __defer_11014_11058 = true;
                } else {
                  _11114 = _11010;
                  _11115 = _11011;
                  _11116 = _11012;
                }
                if (__defer_11014_11058) {
                  _11059 = abs(_11049);
                  bool __defer_11058_11064 = false;
                  if (!(_11059 < 1e-06f) || !(abs(_11039) > 0.5f)) {
                    __defer_11058_11064 = true;
                  } else {
                    _11114 = _11010;
                    _11115 = _11011;
                    _11116 = _11012;
                  }
                  if (__defer_11058_11064) {
                    _11065 = abs(_11052);
                    bool __defer_11064_11070 = false;
                    if (!(_11065 < 1e-06f) || !(abs(_11043) > 0.5f)) {
                      __defer_11064_11070 = true;
                    } else {
                      _11114 = _11010;
                      _11115 = _11011;
                      _11116 = _11012;
                    }
                    if (__defer_11064_11070) {
                      _11080 = max(_11053, 1e-06f) * select((_11046 < 0.0f), -1.0f, 1.0f);
                      _11081 = max(_11059, 1e-06f) * select((_11049 < 0.0f), -1.0f, 1.0f);
                      _11082 = max(_11065, 1e-06f) * select((_11052 < 0.0f), -1.0f, 1.0f);
                      _11086 = (-0.5f - _11035) / _11080;
                      _11087 = (-0.5f - _11039) / _11081;
                      _11088 = (-0.5f - _11043) / _11082;
                      _11092 = (0.5f - _11035) / _11080;
                      _11093 = (0.5f - _11039) / _11081;
                      _11094 = (0.5f - _11043) / _11082;
                      _11105 = max(max(max(min(_11086, _11092), min(_11087, _11093)), min(_11088, _11094)), 0.0f);
                      _11106 = min(min(min(max(_11086, _11092), max(_11087, _11093)), max(_11088, _11094)), _10488);
                      if (!(_11106 < _11105)) {
                        _11114 = min(_11010, _11105);
                        _11115 = max(_11011, _11106);
                        _11116 = ((int)(_11012) | (int)((int)((uint)(1) << _11009)));
                      } else {
                        _11114 = _11010;
                        _11115 = _11011;
                        _11116 = _11012;
                      }
                    }
                  }
                }
                _11117 = (int)(_11009) + (int)(1);
                if ((uint)_11117 < (uint)16) {
                  _11009 = _11117;
                  _11010 = _11114;
                  _11011 = _11115;
                  _11012 = _11116;
                  continue;
                } else {
                  _11120 = _11114;
                  _11121 = _11115;
                  _11122 = _11116;
                }
              } else {
                _11120 = _11010;
                _11121 = _11011;
                _11122 = _11012;
              }
              _11124 = _11120;
              _11125 = _11121;
              _11126 = _11122;
              break;
            }
          }
        } else {
          _11124 = 3.4028235e+38f;
          _11125 = 0.0f;
          _11126 = 0;
        }
        _11132 = log2(exp2(log2(max(1.0f, (_10466 * 0.00033333333f))) * 0.0078125f));
        _11137 = 0.0f;
        _11138 = 0.0f;
        _11139 = 0.0f;
        _11140 = 0.0f;
        _11141 = 0.0f;
        _11142 = 0.0f;
        _11143 = 0.0f;
        _11144 = 0.0f;
        _11145 = 0.0f;
        _11146 = 0.0f;
        _11147 = 0;
        _11148 = 0;
        _11149 = 128.0f;
        _11150 = 1;
        _11151 = 0.0f;
        _11152 = 0.0f;
        _11153 = 0.0f;
        _11154 = 0.0f;
        while(true) {
          _11156 = (float)((int)(_11147));
          _11166 = (((exp2(select(((uint)_11147 < (uint)12), (_11156 * 0.33f), (_11156 + -8.039999f)) * _11132) + -1.0f) * (_10783 + -128.0f)) / (exp2(_11132 * 128.0f) + -1.0f)) + 128.0f;
          _11167 = min(_11166, _10488);
          _11169 = max(0.0f, (_11167 - _11149));
          _11171 = (_11169 * _80) + _11149;
          _11173 = _distanceScale;
          _11174 = _11173 * _11169;
          _11178 = (_11171 * _71) + _10468;
          _11179 = (_11171 * _66) + _10469;
          _11180 = (_11171 * _73) + _10471;
          _11182 = _climateTextureSize.x;
          _11183 = _climateTextureSize.y;
          _11186 = (float)((int)((int)(_11182) >> 1));
          _11187 = (float)((int)((int)(_11183) >> 1));
          _11189 = _climateTextureOnePixelMeter.x;
          _11190 = _climateTextureOnePixelMeter.y;
          _11195 = (float)((int)(_11182));
          _11196 = (float)((int)(_11183));
          // [sem: _3__36__0__0__g_climateTex2_sampleLod]
          _11202 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_11186 + (_11178 / _11189)) / _11195), (1.0f - ((_11187 + (_11180 / _11190)) / _11196))), 0.0f);
          _11209 = select(and((_11171 >= _10992), (_11171 <= _10993)), _10994, 0);
          _11213 = select(and((_11167 >= _10992), (_11167 <= _10993)), _10994, 0);
          _11217 = select(and((_11171 >= _11124), (_11171 <= _11125)), _11126, 0);
          _11221 = (_11167 * _71) + _10468;
          _11222 = (_11167 * _66) + _10469;
          _11223 = (_11167 * _73) + _10471;
          _11225 = _viewPos.x;
          _11226 = _viewPos.z;
          _11227 = _11221 - _11225;
          _11228 = _11223 - _11226;
          _11232 = sqrt((_11227 * _11227) + (_11228 * _11228));
          _11234 = _cloudAltitude;
          _11239 = _11234 - (max(((_11232 * _11232) + -400000.0f), 0.0f) * 1e-06f);
          _11241 = _cloudAlpha;
          _11242 = _cloudBaseScale;
          _11243 = _11242 * 0.0004f;
          _11244 = _cloudBaseContrast;
          _11245 = _11244 * 10.0f;
          _11247 = _cloudThickness;
          _11249 = _earthRadius;
          _11251 = _11249 + _11222;
          _11260 = ((sqrt(((_11223 * _11223) + (_11221 * _11221)) + (_11251 * _11251)) - _11239) - _11249) / _11247;
          if (!or((_11260 < 0.0f), (_11260 > 1.0f))) {
            _11266 = _cloudBaseDensity;
            _11272 = _cloudSeed;
            _11274 = _time.x;
            _11275 = _cloudFlow;
            _11276 = _cloudScrollMultiplier;
            _11281 = _11243 * _11221;
            _11283 = _11243 * _11223;
            _11285 = ((_11243 * (_11222 - _11239)) - _11272) - (((_11276 * 0.001f) * _11275) * _11274);
            _11286 = _cloudScroll.x;
            _11287 = _cloudScroll.y;
            _11288 = _11243 * _11286;
            _11290 = _11243 * _11287;
            _11317 = 1.0f - sqrt(saturate((1.0f - _11260) * 1.4285715f));
            _11319 = saturate(_11260 * 10.0f);  // [sem: expr_sat]
            _11323 = max((_11317 * 0.5f), ((_11317 * _11317) * _11317));
            _11324 = _11245 + 1.0f;
            _11326 = (_11202.x + -1.55f) + (saturate((_11266 * 0.5f) + 0.175f) * 3.0f);
            _11336 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_11281 * 0.7f) + 0.37f) - (_11290 * 0.3600427f)) - (_11288 * 0.9863413f)), (_11285 + 0.29f), ((((_11283 * 0.7f) + 0.71f) - (_11290 * 0.9863413f)) + (_11288 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_11326 / _11324)) * ((_11244 * 12.857142f) + 1.2857143f)) - _11323) * _11319;
            _11343 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_11281 - (_11288 * 5.0f)), _11285, (_11283 - (_11290 * 5.0f))), 0.0f)).x) + -0.5f) * _11324) + _11326) - _11323) * _11319;
            if (!and((_11336 <= 0.0f), (_11343 <= 0.0f))) {
              _11354 = ((1.0f - ((1.0f - _11343) * (1.0f - _11336))) * _11241);
            } else {
              _11354 = 0.0f;
            }
          } else {
            _11354 = 0.0f;
          }
          _11355 = _cloudFadeRange;
          _11356 = (_11355 > 1e-05f);
          if (_11356) {
            _11358 = _cloudNear;
            _11366 = saturate((((1.0f - _11358) * _11232) / max(1e-05f, _11355)) + _11358);  // [sem: expr_sat]
          } else {
            _11366 = 1.0f;  // [sem: expr_sat]
          }
          _11369 = _cloudDensityVolumeInfo.x;
          _11371 = select(((uint)_11369 < (uint)17), _11369, 0);
          _11372 = (_11371 == 0);
          if (!or((_11213 == 0), _11372)) {
            _11376 = _cloudDensityVolumeInfo.y;
            _11378 = ((_11376 & 32) != 0);
            _11382 = 0.0f;
            _11383 = 0;
            while(true) {
              if ((uint)_11383 < (uint)_11371) {
                if (!((((int)((uint)(1) << _11383)) & _11213) == 0)) {
                  _11392 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[0].x;
                  _11393 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[1].x;
                  _11394 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[2].x;
                  _11396 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[0].y;
                  _11397 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[1].y;
                  _11398 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[2].y;
                  _11400 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[0].z;
                  _11401 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[1].z;
                  _11402 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[2].z;
                  _11404 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[0].w;
                  _11405 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[1].w;
                  _11406 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_11383]._relativeWorldToLocal)[2].w;
                  _11410 = mad(_11400, _11223, mad(_11396, _11222, (_11392 * _11221))) + _11404;
                  _11414 = mad(_11401, _11223, mad(_11397, _11222, (_11393 * _11221))) + _11405;
                  _11418 = mad(_11402, _11223, mad(_11398, _11222, (_11394 * _11221))) + _11406;
                  _11420 = abs(_11414);
                  _11426 = max((abs(_11410) + -0.5f), max((_11420 + -0.5f), (abs(_11418) + -0.5f)));
                  if (!(_11426 >= 0.0f)) {
                    _11430 = __3__37__0__0__g_cloudDensityVolumes[_11383]._shapeParameter.y;
                    _11433 = max((saturate(_11430) * 0.5f), 0.0001f);
                    _11436 = saturate((_11433 + _11426) / _11433);  // [sem: expr_sat]
                    _11441 = 1.0f - ((_11436 * _11436) * (3.0f - (_11436 * 2.0f)));
                    if (!(_11441 <= 0.0f)) {
                      bool __defer_11443_11469 = false;
                      if (!(_11378) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_11410 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_11414 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_11418 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_11383)) << 3))), 0))).x) > 0.5f)) {
                        __defer_11443_11469 = true;
                      } else {
                        _11777 = _11382;
                      }
                      if (__defer_11443_11469) {
                        _11470 = __3__37__0__0__g_cloudDensityVolumes[_11383]._shapeParameter.x;
                        if ((_11376 & 96) == 96) {
                          _11777 = ((_11441 * _11470) + _11382);
                        } else {
                          _11475 = __3__37__0__0__g_cloudDensityVolumes[_11383]._shapeParameter.z;
                          _11476 = __3__37__0__0__g_cloudDensityVolumes[_11383]._shapeParameter.w;
                          _11478 = __3__37__0__0__g_cloudDensityVolumes[_11383]._macroNoiseParameter.x;
                          _11479 = __3__37__0__0__g_cloudDensityVolumes[_11383]._macroNoiseParameter.y;
                          _11480 = __3__37__0__0__g_cloudDensityVolumes[_11383]._macroNoiseParameter.z;
                          _11481 = __3__37__0__0__g_cloudDensityVolumes[_11383]._macroNoiseParameter.w;
                          _11483 = __3__37__0__0__g_cloudDensityVolumes[_11383]._detailNoiseParameter.z;
                          _11484 = __3__37__0__0__g_cloudDensityVolumes[_11383]._detailNoiseParameter.w;
                          _11486 = __3__37__0__0__g_cloudDensityVolumes[_11383]._modeParameter.x;
                          _11487 = __3__37__0__0__g_cloudDensityVolumes[_11383]._modeParameter.y;
                          _11489 = __3__37__0__0__g_cloudDensityVolumes[_11383]._vortexParameter.x;
                          _11490 = __3__37__0__0__g_cloudDensityVolumes[_11383]._vortexParameter.y;
                          _11491 = __3__37__0__0__g_cloudDensityVolumes[_11383]._vortexParameter.z;
                          _11492 = __3__37__0__0__g_cloudDensityVolumes[_11383]._vortexParameter.w;
                          _11494 = __3__37__0__0__g_cloudDensityVolumes[_11383]._spiralParameter.x;
                          _11495 = __3__37__0__0__g_cloudDensityVolumes[_11383]._spiralParameter.y;
                          _11496 = __3__37__0__0__g_cloudDensityVolumes[_11383]._spiralParameter.z;
                          _11497 = __3__37__0__0__g_cloudDensityVolumes[_11383]._spiralParameter.w;
                          _11499 = __3__37__0__0__g_cloudDensityVolumes[_11383]._animationParameter.x;
                          _11500 = __3__37__0__0__g_cloudDensityVolumes[_11383]._animationParameter.y;
                          _11501 = __3__37__0__0__g_cloudDensityVolumes[_11383]._animationParameter.w;
                          _11503 = __3__37__0__0__g_cloudDensityVolumes[_11383]._flowParameter.x;
                          _11504 = __3__37__0__0__g_cloudDensityVolumes[_11383]._flowParameter.y;
                          _11505 = __3__37__0__0__g_cloudDensityVolumes[_11383]._flowParameter.z;
                          _11507 = __3__37__0__0__g_cloudDensityVolumes[_11383]._tornadoParameter.x;
                          _11508 = __3__37__0__0__g_cloudDensityVolumes[_11383]._tornadoParameter.y;
                          _11509 = __3__37__0__0__g_cloudDensityVolumes[_11383]._tornadoParameter.z;
                          _11510 = __3__37__0__0__g_cloudDensityVolumes[_11383]._tornadoParameter.w;
                          bool __defer_11474_11547 = false;
                          if (_11378) {
                            __defer_11474_11547 = true;
                          } else {
                            _11516 = (max(_11479, 0.0f) * 0.5f) + (max(_11476, 0.0001f) - _11475);
                            if (_11486 == 1) {
                              _11538 = (((_11516 + 1.001f) + max(_11499, 0.0f)) + (max(_11492, 0.0f) * 0.5f));
                              _11539 = (1.0f / max(max(_11495, _11496), 0.0001f));
                            } else {
                              if (_11486 == 2) {
                                _11538 = ((_11516 + 0.001f) + max(max(_11507, _11508), 0.0001f));
                                _11539 = 0.0f;
                              } else {
                                _11538 = (_11516 + 1.001f);
                                _11539 = 1.0f;
                              }
                            }
                            _11540 = _11538 * 0.5f;
                            _11541 = _11539 * _11414;
                            if (_11540 > 0.0f) {
                              if (dot(float3(_11410, _11541, _11418), float3(_11410, _11541, _11418)) < (_11540 * _11540)) {
                                __defer_11474_11547 = true;
                              } else {
                                _11777 = _11382;
                              }
                            } else {
                              _11777 = _11382;
                            }
                          }
                          if (__defer_11474_11547) {
                            _11549 = _time.x;
                            _11554 = sqrt((_11418 * _11418) + (_11410 * _11410)) * 2.0f;
                            _11558 = saturate(1.0f - (_11554 / max(_11490, 0.0001f)));  // [sem: expr_sat]
                            _11559 = _11549 * _11501;
                            _11560 = (_11486 == 1);
                            _11561 = (_11486 == 2);
                            bool __defer_11547_11671 = false;
                            bool __defer_11547_11660 = false;
                            if (_11560) {
                              _11638 = exp2(log2(_11558) * max(_11497, 0.0001f));
                              _11640 = max(_11496, 0.0001f);
                              _11644 = _11414 / (((max(_11495, 0.0001f) - _11640) * _11638) + _11640);
                              _11651 = (((_11558 * _11558) * _11489) * ((_11554 * _11491) + _11414)) - (_11558 * _11559);
                              _11652 = sin(_11651);
                              _11653 = cos(_11651);
                              _11656 = (_11653 * _11410) - (_11652 * _11418);
                              _11659 = (_11653 * _11418) + (_11652 * _11410);
                              if (_11561) {
                                _11661 = 0.0f;
                                _11662 = 1.0f;
                                _11663 = _11638;
                                _11664 = _11558;
                                _11665 = _11656;
                                _11666 = _11644;
                                _11667 = _11659;
                                __defer_11547_11660 = true;
                              } else {
                                _11672 = _11638;
                                _11673 = _11656;
                                _11674 = _11644;
                                _11675 = _11659;
                                __defer_11547_11671 = true;
                              }
                            } else {
                              if (_11561) {
                                _11565 = saturate(_11414 + 0.5f);  // [sem: expr_sat]
                                _11571 = max(_11507, 0.0001f);
                                _11574 = ((max(_11508, 0.0001f) - _11571) * exp2(log2(_11565) * max(_11509, 0.0001f))) + _11571;
                                _11576 = atan(_11418 / _11410);
                                _11579 = (_11410 < 0.0f);
                                _11580 = (_11410 == 0.0f);
                                _11581 = (_11418 >= 0.0f);
                                _11582 = (_11418 < 0.0f);
                                _11592 = max(((float)((uint)((uint)(_11487)))), 1.0f);
                                _11593 = _11565 * _11491;
                                _11604 = _11574 * _11484;
                                _11606 = max((_11574 - _11604), 0.0f);
                                _11607 = _11554 - _11606;
                                _11608 = _11606 * (acos(min(max(cos(((((_11593 * -6.2831855f) - _11559) + select(and(_11580, _11581), 1.5707964f, select(and(_11580, _11582), -1.5707964f, select(and(_11579, _11582), (_11576 + -3.1415927f), select(and(_11579, _11581), (_11576 + 3.1415927f), _11576))))) * _11592) + _11494), -1.0f), 1.0f)) / _11592);
                                _11613 = _11554 - _11574;
                                _11622 = saturate(1.0f - (_11554 / _11574));  // [sem: expr_sat]
                                _11625 = ((_11622 + _11593) * _11489) - _11559;
                                _11626 = sin(_11625);
                                _11627 = cos(_11625);
                                _11661 = ((saturate(_11492) * (((-0.0f - _11613) - _11604) + sqrt((_11607 * _11607) + (_11608 * _11608)))) + _11613);
                                _11662 = _11574;
                                _11663 = 0.0f;
                                _11664 = _11622;
                                _11665 = ((_11627 * _11410) - (_11626 * _11418));
                                _11666 = _11414;
                                _11667 = ((_11627 * _11418) + (_11626 * _11410));
                                __defer_11547_11660 = true;
                              } else {
                                _11672 = 0.0f;
                                _11673 = _11410;
                                _11674 = _11414;
                                _11675 = _11418;
                                __defer_11547_11671 = true;
                              }
                            }
                            if (__defer_11547_11660) {
                              _11687 = _11662;
                              _11688 = _11663;
                              _11689 = _11664;
                              _11690 = _11665;
                              _11691 = _11666;
                              _11692 = _11667;
                              _11693 = max(_11661, ((_11420 * 2.0f) + -1.0f));
                            }
                            if (__defer_11547_11671) {
                              _11676 = _11673 * 2.0f;
                              _11677 = _11674 * 2.0f;
                              _11678 = _11675 * 2.0f;
                              _11687 = 1.0f;
                              _11688 = _11672;
                              _11689 = _11558;
                              _11690 = _11673;
                              _11691 = _11674;
                              _11692 = _11675;
                              _11693 = (sqrt(((_11677 * _11677) + (_11676 * _11676)) + (_11678 * _11678)) + -1.0f);
                            }
                            if (_11479 > 0.0f) {
                              _11696 = _11549 * _11500;
                              _11700 = max(_11478, 0.0001f);
                              _11718 = (_11693 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_11696 * _11503) + _11480) + (_11700 * _11690)), (((_11696 * _11504) + _11481) + (_11700 * _11691)), (((_11696 * _11505) + _11483) + (_11700 * _11692))), 0.0f)).x) + -0.5f) * _11479));
                            } else {
                              _11718 = _11693;
                            }
                            if (and(_11560, (_11492 > 0.0f))) {
                              _11723 = atan(_11418 / _11410);
                              _11726 = (_11410 < 0.0f);
                              _11727 = (_11410 == 0.0f);
                              _11728 = (_11418 >= 0.0f);
                              _11729 = (_11418 < 0.0f);
                              _11751 = (_11718 - (((_11492 * 0.5f) * _11689) * cos(((((_11554 * _11491) - _11559) + select(and(_11727, _11728), 1.5707964f, select(and(_11727, _11729), -1.5707964f, select(and(_11726, _11729), (_11723 + -3.1415927f), select(and(_11726, _11728), (_11723 + 3.1415927f), _11723))))) * max(((float)((uint)((uint)(_11487)))), 1.0f)) + _11494)));
                            } else {
                              _11751 = _11718;
                            }
                            if (and(_11561, (_11510 > 0.0f))) {
                              _11759 = max(_11751, ((_11687 * _11510) - _11554));
                            } else {
                              _11759 = _11751;
                            }
                            _11761 = max(_11476, 0.0001f);
                            _11767 = saturate((((_11475 - (_11688 * _11499)) + _11759) + _11761) / (_11761 * 2.0f));  // [sem: expr_sat]
                            _11777 = (((_11441 * _11470) * (1.0f - ((_11767 * _11767) * (3.0f - (_11767 * 2.0f))))) + _11382);
                          }
                        }
                      }
                    } else {
                      _11777 = _11382;
                    }
                  } else {
                    _11777 = _11382;
                  }
                } else {
                  _11777 = _11382;
                }
                _11778 = (int)(_11383) + (int)(1);
                if ((uint)_11778 < (uint)16) {
                  _11382 = _11777;
                  _11383 = _11778;
                  continue;
                } else {
                  _11781 = _11777;
                }
              } else {
                _11781 = _11382;
              }
              break;
              break;
            }
            _11784 = saturate(_11781);  // [sem: _11781_sat]
          } else {
            _11784 = 0.0f;  // [sem: _11781_sat]
          }
          _11787 = (saturate(_11784 + (_11366 * _11354)) > 0.001f);
          if (and((_11148 != 0), _11787)) {
            _16065 = _11154;
            _16066 = _11153;
            _16067 = _11152;
            _16068 = _11151;
            _16069 = _11150;
            _16070 = 0;
            _16071 = _11149;
            _16072 = 0;
            _16073 = ((int)((uint)((uint)(_11147)) + (uint)(-2)));
            _16074 = _11146;
            _16075 = _11145;
            _16076 = _11144;
            _16077 = _11143;
            _16078 = _11142;
            _16079 = _11141;
            _16080 = _11140;
            _16081 = _11139;
            _16082 = _11138;
            _16083 = _11137;
          } else {
            _11793 = ((uint)_11147 < (uint)126);
            _11795 = ((int)(uint)(_11787)) ^ 1;
            _11798 = (uint)((uint)(_11147)) + (uint)((uint)(select(_11793, _11795, 0)));
            _11800 = _11247 + _11234;
            if (!(_11166 < _10488) || !(or(and((_11126 != 0), (_11166 < _11125)), or(and((_10994 != 0), (_11166 < _10993)), (_11179 < _11800))))) {
              _11814 = (_10469 > _11800);
            } else {
              _11814 = true;
            }
            _11827 = _11179 + _10461;
            _11828 = _11178 * _11178;
            _11830 = _11180 * _11180;
            _11831 = _11830 + _11828;
            _11833 = sqrt(_11831 + (_11827 * _11827));
            _11834 = _11178 / _11833;
            _11835 = _11827 / _11833;
            _11836 = _11180 / _11833;
            _11837 = _11833 - _11249;
            if (_11837 > 0.0f) {
              _11840 = dot(float3(_11834, _11835, _11836), float3(_71, _66, _73));
              _11842 = _sunDirection.x;
              _11843 = _sunDirection.y;
              _11844 = _sunDirection.z;
              _11847 = _atmosphereThickness;
              _11850 = min(max(_11837, 16.0f), (_11847 + -16.0f));
              _11858 = max(_11850, 0.0f);
              _11865 = (-0.0f - sqrt((_11858 + (_11249 * 2.0f)) * _11858)) / (_11858 + _11249);
              _11866 = (_11840 > _11865);
              if (_11866) {
                _11888 = ((exp2(log2(saturate((_11840 - _11865) / (1.0f - _11865))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _11888 = ((exp2(log2(saturate((_11865 - _11840) / (_11865 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _11890 = (exp2(log2(saturate((_11850 + -16.0f) / (_11847 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _11897 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_11890, _11888, ((1.0f - exp2(-1.1541561f - (dot(float3(_11834, _11835, _11836), float3(_11842, _11843, _11844)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _11902 = _moonDirection.x;
              _11903 = _moonDirection.y;
              _11904 = _moonDirection.z;
              if (_11866) {
                _11927 = ((exp2(log2(saturate((_11840 - _11865) / (1.0f - _11865))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _11927 = ((exp2(log2(saturate((_11865 - _11840) / (_11865 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _11933 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_11890, _11927, ((1.0f - exp2(-1.1541561f - (dot(float3(_11834, _11835, _11836), float3(_11902, _11903, _11904)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _11941 = _11897.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11942 = _11897.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11943 = _11897.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11944 = (_11933.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11945 = (_11933.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11946 = (_11933.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _11941 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11942 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11943 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11944 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11945 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _11946 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _11948 = _moonDirection.x;
            _11949 = _moonDirection.y;
            _11950 = _moonDirection.z;
            _11952 = _sunDirection.x;
            _11953 = _sunDirection.y;
            _11954 = _sunDirection.z;
            _11955 = max(_11837, 0.01f);
            _11956 = -0.0f - _11955;
            _11958 = _rayleighScaledHeight;
            _11960 = _mieScaledHeight;
            _11965 = exp2((_11956 / _11958) * 1.442695f);
            _11966 = exp2((_11956 / _11960) * 1.442695f);
            _11967 = _11178 - _11225;
            _11968 = _11180 - _11226;
            _11971 = (_11967 * _11967) + (_11968 * _11968);
            _11972 = sqrt(_11971);
            _11976 = max(((_11972 * _11972) + -400000.0f), 0.0f) * 1e-06f;
            _11977 = _11234 - _11976;
            _11979 = _cloudDetailScale;
            _11980 = _11979 * 0.004f;
            _11981 = _cloudDetailRatio;
            _11982 = _11249 + _11179;
            _11988 = (((-0.0f - _11249) - _11977) + sqrt((_11982 * _11982) + _11831)) / _11247;
            if (!or((_11988 < 0.0f), (_11988 > 1.0f))) {
              _11994 = _cloudBaseDensity;
              _12000 = _cloudSeed;
              _12002 = _time.x;
              _12003 = _cloudFlow;
              _12004 = _cloudScrollMultiplier;
              _12008 = (((_12004 * 0.001f) * _12003) * _12002) + _12000;
              _12009 = _11179 - _11977;
              _12010 = _11243 * _11178;
              _12012 = _11243 * _11180;
              _12013 = (_12009 * _11243) - _12008;
              _12014 = _cloudScroll.x;
              _12015 = _cloudScroll.y;
              _12016 = _11242 * -0.0019999999f;
              _12017 = _12016 * _12014;
              _12018 = _12016 * _12015;
              _12025 = _11243 * _12014;
              _12026 = _11243 * _12015;
              _12029 = (_12025 * -0.9863413f) - (_12026 * 0.3600427f);
              _12032 = (_12025 * 0.3600427f) - (_12026 * 0.9863413f);
              _12046 = 1.0f - sqrt(saturate((1.0f - _11988) * 1.4285715f));
              _12048 = saturate(_11988 * 10.0f);  // [sem: expr_sat]
              _12052 = max((_12046 * 0.5f), ((_12046 * _12046) * _12046));
              _12053 = _11245 + 1.0f;
              _12055 = (_11202.x + -1.55f) + (saturate((_11994 * 0.5f) + 0.175f) * 3.0f);
              _12065 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12010 * 0.7f) + 0.37f) + _12029), (_12013 + 0.29f), (((_12012 * 0.7f) + 0.71f) + _12032)), 0.0f)).x) + -0.5f) + (_12055 / _12053)) * ((_11244 * 12.857142f) + 1.2857143f)) - _12052) * _12048;
              _12072 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_12017 + _12010), _12013, (_12018 + _12012)), 0.0f)).x) + -0.5f) * _12053) + _12055) - _12052) * _12048;
              if (!and((_12065 <= 0.0f), (_12072 <= 0.0f))) {
                _12077 = _11980 * _11178;
                _12079 = _11980 * _11180;
                _12080 = _11980 / _11243;
                _12085 = (_11980 * _12009) - (_12080 * _12008);
                _12094 = saturate(max((_11972 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _12096 = 1.884f - (_12094 * 1.413f);
                _12097 = _12096 * _11980;
                _12098 = _12097 * _11178;
                _12100 = _12097 * _11180;
                _12104 = -1.2355001f - (_12094 * 0.7065f);
                _12105 = _12025 * _12104;
                _12106 = _12026 * _12104;
                _12114 = (_12097 * _12009) - ((_12008 * 4.355f) * _12080);
                _12121 = (saturate(_11988 * 4.0f) * 0.8f) + 0.2f;
                _12122 = _12029 * 1.4285715f;
                _12123 = _12032 * 1.4285715f;
                [branch]
                if (_12065 > 0.0f) {
                  _12146 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12080 * _12122) + _12077), _12085, ((_12080 * _12123) + _12079)), 0.0f)).x)) * _12121) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12105 + (_12096 * _12122)) * _12080) + _12098), _12114, (((_12106 + (_12096 * _12123)) * _12080) + _12100)), 0.0f)).x));
                } else {
                  _12146 = 0.0f;
                }
                _12147 = _12146 * _11981;
                _12154 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12080 * _12017) + _12077), _12085, ((_12080 * _12018) + _12079)), 0.0f)).x)) * _11981) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12105 + (_12096 * _12017)) * _12080) + _12098), _12114, (((_12106 + (_12096 * _12018)) * _12080) + _12100)), 0.0f)).x)) * _12121;
                _12165 = ((1.0f - ((1.0f - saturate((_12072 - _12154) / (1.0f - _12154))) * (1.0f - saturate((_12065 - _12147) / (1.0f - _12147))))) * _11241);
              } else {
                _12165 = 0.0f;
              }
            } else {
              _12165 = 0.0f;
            }
            if (_11356) {
              _12167 = _cloudNear;
              _12175 = saturate(((_11972 * (1.0f - _12167)) / max(1e-05f, _11355)) + _12167);  // [sem: expr_sat]
            } else {
              _12175 = 1.0f;  // [sem: expr_sat]
            }
            _12176 = _12175 * _12165;
            if (!or((_11209 == 0), _11372)) {
              _12180 = _cloudDensityVolumeInfo.y;
              _12182 = ((_12180 & 32) != 0);
              _12184 = 0.0f;
              _12185 = 0.0f;
              _12186 = 0.0f;
              _12187 = 0.0f;
              _12188 = 0;
              while(true) {
                if ((uint)_12188 < (uint)_11371) {
                  if (!((((int)((uint)(1) << _12188)) & _11209) == 0)) {
                    _12197 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[0].x;
                    _12198 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[1].x;
                    _12199 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[2].x;
                    _12201 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[0].y;
                    _12202 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[1].y;
                    _12203 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[2].y;
                    _12205 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[0].z;
                    _12206 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[1].z;
                    _12207 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[2].z;
                    _12209 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[0].w;
                    _12210 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[1].w;
                    _12211 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_12188]._relativeWorldToLocal)[2].w;
                    _12215 = mad(_12205, _11180, mad(_12201, _11179, (_12197 * _11178))) + _12209;
                    _12219 = mad(_12206, _11180, mad(_12202, _11179, (_12198 * _11178))) + _12210;
                    _12223 = mad(_12207, _11180, mad(_12203, _11179, (_12199 * _11178))) + _12211;
                    _12225 = abs(_12219);
                    _12231 = max((abs(_12215) + -0.5f), max((_12225 + -0.5f), (abs(_12223) + -0.5f)));
                    if (!(_12231 >= 0.0f)) {
                      _12235 = __3__37__0__0__g_cloudDensityVolumes[_12188]._shapeParameter.y;
                      _12238 = max((saturate(_12235) * 0.5f), 0.0001f);
                      _12241 = saturate((_12238 + _12231) / _12238);  // [sem: expr_sat]
                      _12246 = 1.0f - ((_12241 * _12241) * (3.0f - (_12241 * 2.0f)));
                      if (!(_12246 <= 0.0f)) {
                        bool __defer_12248_12274 = false;
                        if (!(_12182) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_12215 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_12219 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_12223 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_12188)) << 3))), 0))).x) > 0.5f)) {
                          __defer_12248_12274 = true;
                        } else {
                          _12626 = _12184;
                          _12627 = _12185;
                          _12628 = _12186;
                          _12629 = _12187;
                        }
                        if (__defer_12248_12274) {
                          _12275 = __3__37__0__0__g_cloudDensityVolumes[_12188]._shapeParameter.x;
                          _12276 = __3__37__0__0__g_cloudDensityVolumes[_12188]._shapeParameter.z;
                          _12277 = __3__37__0__0__g_cloudDensityVolumes[_12188]._shapeParameter.w;
                          _12279 = __3__37__0__0__g_cloudDensityVolumes[_12188]._macroNoiseParameter.x;
                          _12280 = __3__37__0__0__g_cloudDensityVolumes[_12188]._macroNoiseParameter.y;
                          _12281 = __3__37__0__0__g_cloudDensityVolumes[_12188]._macroNoiseParameter.z;
                          _12282 = __3__37__0__0__g_cloudDensityVolumes[_12188]._macroNoiseParameter.w;
                          _12284 = __3__37__0__0__g_cloudDensityVolumes[_12188]._detailNoiseParameter.x;
                          _12285 = __3__37__0__0__g_cloudDensityVolumes[_12188]._detailNoiseParameter.y;
                          _12286 = __3__37__0__0__g_cloudDensityVolumes[_12188]._detailNoiseParameter.z;
                          _12287 = __3__37__0__0__g_cloudDensityVolumes[_12188]._detailNoiseParameter.w;
                          _12289 = __3__37__0__0__g_cloudDensityVolumes[_12188]._modeParameter.x;
                          _12290 = __3__37__0__0__g_cloudDensityVolumes[_12188]._modeParameter.y;
                          _12292 = __3__37__0__0__g_cloudDensityVolumes[_12188]._vortexParameter.x;
                          _12293 = __3__37__0__0__g_cloudDensityVolumes[_12188]._vortexParameter.y;
                          _12294 = __3__37__0__0__g_cloudDensityVolumes[_12188]._vortexParameter.z;
                          _12295 = __3__37__0__0__g_cloudDensityVolumes[_12188]._vortexParameter.w;
                          _12297 = __3__37__0__0__g_cloudDensityVolumes[_12188]._spiralParameter.x;
                          _12298 = __3__37__0__0__g_cloudDensityVolumes[_12188]._spiralParameter.y;
                          _12299 = __3__37__0__0__g_cloudDensityVolumes[_12188]._spiralParameter.z;
                          _12300 = __3__37__0__0__g_cloudDensityVolumes[_12188]._spiralParameter.w;
                          _12302 = __3__37__0__0__g_cloudDensityVolumes[_12188]._animationParameter.x;
                          _12303 = __3__37__0__0__g_cloudDensityVolumes[_12188]._animationParameter.y;
                          _12304 = __3__37__0__0__g_cloudDensityVolumes[_12188]._animationParameter.z;
                          _12305 = __3__37__0__0__g_cloudDensityVolumes[_12188]._animationParameter.w;
                          _12307 = __3__37__0__0__g_cloudDensityVolumes[_12188]._flowParameter.x;
                          _12308 = __3__37__0__0__g_cloudDensityVolumes[_12188]._flowParameter.y;
                          _12309 = __3__37__0__0__g_cloudDensityVolumes[_12188]._flowParameter.z;
                          _12311 = __3__37__0__0__g_cloudDensityVolumes[_12188]._tornadoParameter.x;
                          _12312 = __3__37__0__0__g_cloudDensityVolumes[_12188]._tornadoParameter.y;
                          _12313 = __3__37__0__0__g_cloudDensityVolumes[_12188]._tornadoParameter.z;
                          _12314 = __3__37__0__0__g_cloudDensityVolumes[_12188]._tornadoParameter.w;
                          _12316 = __3__37__0__0__g_cloudDensityVolumes[_12188]._scatteringTint.x;
                          _12317 = __3__37__0__0__g_cloudDensityVolumes[_12188]._scatteringTint.y;
                          _12318 = __3__37__0__0__g_cloudDensityVolumes[_12188]._scatteringTint.z;
                          bool __defer_12274_12355 = false;
                          if (_12182) {
                            __defer_12274_12355 = true;
                          } else {
                            _12324 = (max(_12280, 0.0f) * 0.5f) + (max(_12277, 0.0001f) - _12276);
                            if (_12289 == 1) {
                              _12346 = (((_12324 + 1.001f) + max(_12302, 0.0f)) + (max(_12295, 0.0f) * 0.5f));
                              _12347 = (1.0f / max(max(_12298, _12299), 0.0001f));
                            } else {
                              if (_12289 == 2) {
                                _12346 = ((_12324 + 0.001f) + max(max(_12311, _12312), 0.0001f));
                                _12347 = 0.0f;
                              } else {
                                _12346 = (_12324 + 1.001f);
                                _12347 = 1.0f;
                              }
                            }
                            _12348 = _12346 * 0.5f;
                            _12349 = _12347 * _12219;
                            if (_12348 > 0.0f) {
                              if (dot(float3(_12215, _12349, _12223), float3(_12215, _12349, _12223)) < (_12348 * _12348)) {
                                __defer_12274_12355 = true;
                              } else {
                                _12626 = _12184;
                                _12627 = _12185;
                                _12628 = _12186;
                                _12629 = _12187;
                              }
                            } else {
                              _12626 = _12184;
                              _12627 = _12185;
                              _12628 = _12186;
                              _12629 = _12187;
                            }
                          }
                          if (__defer_12274_12355) {
                            _12357 = _time.x;
                            _12362 = sqrt((_12223 * _12223) + (_12215 * _12215)) * 2.0f;
                            _12366 = saturate(1.0f - (_12362 / max(_12293, 0.0001f)));  // [sem: expr_sat]
                            _12367 = _12357 * _12305;
                            _12368 = (_12289 == 1);
                            _12369 = (_12289 == 2);
                            bool __defer_12355_12479 = false;
                            bool __defer_12355_12468 = false;
                            if (_12368) {
                              _12446 = exp2(log2(_12366) * max(_12300, 0.0001f));
                              _12448 = max(_12299, 0.0001f);
                              _12452 = _12219 / (((max(_12298, 0.0001f) - _12448) * _12446) + _12448);
                              _12459 = (((_12366 * _12366) * _12292) * ((_12362 * _12294) + _12219)) - (_12366 * _12367);
                              _12460 = sin(_12459);
                              _12461 = cos(_12459);
                              _12464 = (_12461 * _12215) - (_12460 * _12223);
                              _12467 = (_12461 * _12223) + (_12460 * _12215);
                              if (_12369) {
                                _12469 = 0.0f;
                                _12470 = 1.0f;
                                _12471 = _12446;
                                _12472 = _12366;
                                _12473 = _12464;
                                _12474 = _12452;
                                _12475 = _12467;
                                __defer_12355_12468 = true;
                              } else {
                                _12480 = _12446;
                                _12481 = _12464;
                                _12482 = _12452;
                                _12483 = _12467;
                                __defer_12355_12479 = true;
                              }
                            } else {
                              if (_12369) {
                                _12373 = saturate(_12219 + 0.5f);  // [sem: expr_sat]
                                _12379 = max(_12311, 0.0001f);
                                _12382 = ((max(_12312, 0.0001f) - _12379) * exp2(log2(_12373) * max(_12313, 0.0001f))) + _12379;
                                _12384 = atan(_12223 / _12215);
                                _12387 = (_12215 < 0.0f);
                                _12388 = (_12215 == 0.0f);
                                _12389 = (_12223 >= 0.0f);
                                _12390 = (_12223 < 0.0f);
                                _12400 = max(((float)((uint)((uint)(_12290)))), 1.0f);
                                _12401 = _12373 * _12294;
                                _12412 = _12382 * _12287;
                                _12414 = max((_12382 - _12412), 0.0f);
                                _12415 = _12362 - _12414;
                                _12416 = _12414 * (acos(min(max(cos(((((_12401 * -6.2831855f) - _12367) + select(and(_12388, _12389), 1.5707964f, select(and(_12388, _12390), -1.5707964f, select(and(_12387, _12390), (_12384 + -3.1415927f), select(and(_12387, _12389), (_12384 + 3.1415927f), _12384))))) * _12400) + _12297), -1.0f), 1.0f)) / _12400);
                                _12421 = _12362 - _12382;
                                _12430 = saturate(1.0f - (_12362 / _12382));  // [sem: expr_sat]
                                _12433 = ((_12430 + _12401) * _12292) - _12367;
                                _12434 = sin(_12433);
                                _12435 = cos(_12433);
                                _12469 = ((saturate(_12295) * (((-0.0f - _12421) - _12412) + sqrt((_12415 * _12415) + (_12416 * _12416)))) + _12421);
                                _12470 = _12382;
                                _12471 = 0.0f;
                                _12472 = _12430;
                                _12473 = ((_12435 * _12215) - (_12434 * _12223));
                                _12474 = _12219;
                                _12475 = ((_12435 * _12223) + (_12434 * _12215));
                                __defer_12355_12468 = true;
                              } else {
                                _12480 = 0.0f;
                                _12481 = _12215;
                                _12482 = _12219;
                                _12483 = _12223;
                                __defer_12355_12479 = true;
                              }
                            }
                            if (__defer_12355_12468) {
                              _12495 = _12470;
                              _12496 = _12471;
                              _12497 = _12472;
                              _12498 = _12473;
                              _12499 = _12474;
                              _12500 = _12475;
                              _12501 = max(_12469, ((_12225 * 2.0f) + -1.0f));
                            }
                            if (__defer_12355_12479) {
                              _12484 = _12481 * 2.0f;
                              _12485 = _12482 * 2.0f;
                              _12486 = _12483 * 2.0f;
                              _12495 = 1.0f;
                              _12496 = _12480;
                              _12497 = _12366;
                              _12498 = _12481;
                              _12499 = _12482;
                              _12500 = _12483;
                              _12501 = (sqrt(((_12485 * _12485) + (_12484 * _12484)) + (_12486 * _12486)) + -1.0f);
                            }
                            if (_12280 > 0.0f) {
                              _12504 = _12357 * _12303;
                              _12508 = max(_12279, 0.0001f);
                              _12526 = (_12501 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12504 * _12307) + _12281) + (_12508 * _12498)), (((_12504 * _12308) + _12282) + (_12508 * _12499)), (((_12504 * _12309) + _12286) + (_12508 * _12500))), 0.0f)).x) + -0.5f) * _12280));
                            } else {
                              _12526 = _12501;
                            }
                            if (and(_12368, (_12295 > 0.0f))) {
                              _12531 = atan(_12223 / _12215);
                              _12534 = (_12215 < 0.0f);
                              _12535 = (_12215 == 0.0f);
                              _12536 = (_12223 >= 0.0f);
                              _12537 = (_12223 < 0.0f);
                              _12559 = (_12526 - (((_12295 * 0.5f) * _12497) * cos(((((_12362 * _12294) - _12367) + select(and(_12535, _12536), 1.5707964f, select(and(_12535, _12537), -1.5707964f, select(and(_12534, _12537), (_12531 + -3.1415927f), select(and(_12534, _12536), (_12531 + 3.1415927f), _12531))))) * max(((float)((uint)((uint)(_12290)))), 1.0f)) + _12297)));
                            } else {
                              _12559 = _12526;
                            }
                            if (and(_12369, (_12314 > 0.0f))) {
                              _12567 = max(_12559, ((_12495 * _12314) - _12362));
                            } else {
                              _12567 = _12559;
                            }
                            _12569 = max(_12277, 0.0001f);
                            _12575 = saturate((((_12276 - (_12496 * _12302)) + _12567) + _12569) / (_12569 * 2.0f));  // [sem: expr_sat]
                            _12580 = 1.0f - ((_12575 * _12575) * (3.0f - (_12575 * 2.0f)));
                            if (!or((_12580 >= 1.0f), or((_12285 <= 0.0f), (_12580 <= 0.0f)))) {
                              _12587 = _12357 * _12304;
                              _12591 = max(_12284, 0.0001f);
                              // [sem: expr_sat]
                              _12615 = saturate(_12580 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_12587 * _12307) + _12281) + (_12591 * _12498)), (((_12587 * _12308) + _12282) + (_12591 * _12499)), (((_12587 * _12309) + _12286) + (_12591 * _12500))), 0.0f)).x) * _12285) * saturate(1.0f - abs((_12580 * 2.0f) + -1.0f))));
                            } else {
                              _12615 = _12580;  // [sem: expr_sat]
                            }
                            _12617 = (_12246 * _12275) * _12615;
                            _12626 = (_12617 + _12184);
                            _12627 = ((_12617 * _12316) + _12185);
                            _12628 = ((_12617 * _12317) + _12186);
                            _12629 = ((_12617 * _12318) + _12187);
                          }
                        }
                      } else {
                        _12626 = _12184;
                        _12627 = _12185;
                        _12628 = _12186;
                        _12629 = _12187;
                      }
                    } else {
                      _12626 = _12184;
                      _12627 = _12185;
                      _12628 = _12186;
                      _12629 = _12187;
                    }
                  } else {
                    _12626 = _12184;
                    _12627 = _12185;
                    _12628 = _12186;
                    _12629 = _12187;
                  }
                  _12630 = (int)(_12188) + (int)(1);
                  if ((uint)_12630 < (uint)16) {
                    _12184 = _12626;
                    _12185 = _12627;
                    _12186 = _12628;
                    _12187 = _12629;
                    _12188 = _12630;
                    continue;
                  } else {
                    _12633 = _12626;
                    _12634 = _12627;
                    _12635 = _12628;
                    _12636 = _12629;
                  }
                } else {
                  _12633 = _12184;
                  _12634 = _12185;
                  _12635 = _12186;
                  _12636 = _12187;
                }
                break;
                break;
              }
              if (_12633 > 1e-06f) {
                _12639 = max(_12633, 1e-06f);
                _12644 = (_12634 / _12639);
                _12645 = (_12635 / _12639);
                _12646 = (_12636 / _12639);
              } else {
                _12644 = 1.0f;
                _12645 = 1.0f;
                _12646 = 1.0f;
              }
              _12649 = saturate(_12633);  // [sem: _12633_sat]
              _12650 = _12644;
              _12651 = _12645;
              _12652 = _12646;
            } else {
              _12649 = 0.0f;  // [sem: _12633_sat]
              _12650 = 1.0f;
              _12651 = 1.0f;
              _12652 = 1.0f;
            }
            _12653 = _12649 + _12176;
            if (_12653 > 1e-06f) {
              _12662 = max(_12653, 1e-06f);
              _12667 = (((_12650 * _12649) + _12176) / _12662);
              _12668 = (((_12651 * _12649) + _12176) / _12662);
              _12669 = (((_12652 * _12649) + _12176) / _12662);
            } else {
              _12667 = 1.0f;
              _12668 = 1.0f;
              _12669 = 1.0f;
            }
            _12670 = saturate(_12653);  // [sem: _12653_sat]
            _12671 = _viewPos.y;
            _12672 = _11179 - _12671;
            _12675 = sqrt(_11971 + (_12672 * _12672));
            _12679 = _heightFogScale;
            _12681 = max(1e-06f, (_12679 * 0.0025f));
            _12682 = _cloudScroll.x;
            _12683 = _cloudScroll.y;
            _12684 = _12681 * _12682;
            _12685 = _12681 * _12683;
            _12686 = _12681 * _11178;
            _12687 = _12681 * _11179;
            _12688 = _12681 * _11180;
            _12690 = _heightScaleMin;
            _12691 = _heightScaleMax;
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
            _12714 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12686 * 6.393882f) - (_12684 * 1.871f)), (_12687 * 6.393882f), ((_12688 * 6.393882f) - (_12685 * 1.871f))), 0.0f);
            _12720 = _heightFogNoiseRange_reserved.x;
            _12722 = saturate(1.0f - _12720);  // [sem: expr_sat]
            _12728 = _heightFogDensityVolumeInfo.x;
            _12730 = select(((uint)_12728 < (uint)17), _12728, 0);
            if (!or((_11217 == 0), (_12730 == 0))) {
              _12736 = 0.0f;
              _12737 = 0.0f;
              _12738 = 0.0f;
              _12739 = 0.0f;
              _12740 = 0.0f;
              _12741 = 0.0f;
              _12742 = 0.0f;
              _12743 = 0.0f;
              _12744 = 0;
              while(true) {
                if ((uint)_12744 < (uint)_12730) {
                  if (!((((int)((uint)(1) << _12744)) & _11217) == 0)) {
                    _12753 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[0].x;
                    _12754 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[1].x;
                    _12755 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[2].x;
                    _12757 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[0].y;
                    _12758 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[1].y;
                    _12759 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[2].y;
                    _12761 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[0].z;
                    _12762 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[1].z;
                    _12763 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[2].z;
                    _12765 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[0].w;
                    _12766 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[1].w;
                    _12767 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_12744]._relativeWorldToLocal)[2].w;
                    _12769 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._fogParameter.x;
                    _12770 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._fogParameter.y;
                    _12771 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._fogParameter.z;
                    _12772 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._fogParameter.w;
                    _12774 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._maskParameter.y;
                    _12776 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._shapeParameter.x;
                    _12777 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._shapeParameter.z;
                    _12779 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._scatteringTint.x;
                    _12780 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._scatteringTint.y;
                    _12781 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._scatteringTint.z;
                    _12785 = mad(_12761, _11180, mad(_12757, _11179, (_12753 * _11178))) + _12765;
                    _12789 = mad(_12762, _11180, mad(_12758, _11179, (_12754 * _11178))) + _12766;
                    _12793 = mad(_12763, _11180, mad(_12759, _11179, (_12755 * _11178))) + _12767;
                    _12795 = saturate(_12776) * 0.5f;
                    _12799 = 0.5f - _12795;
                    _12800 = abs(_12785) - _12799;
                    _12801 = abs(_12789) - _12799;
                    _12802 = abs(_12793) - _12799;
                    _12803 = max(_12800, 0.0f);
                    _12804 = max(_12801, 0.0f);
                    _12805 = max(_12802, 0.0f);
                    _12816 = min(max(_12800, max(_12801, _12802)), 0.0f) + (sqrt(((_12804 * _12804) + (_12803 * _12803)) + (_12805 * _12805)) - _12795);
                    if (!(_12816 >= 0.0f)) {
                      _12819 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._shapeParameter.y;
                      _12820 = __3__37__0__0__g_heightFogDensityVolumes[_12744]._maskParameter.x;
                      _12823 = max((saturate(_12820) * 0.5f), 0.0001f);
                      _12825 = saturate(_12819) * 0.25f;
                      bool __branch_chain_12818;
                      if (!(_12825 > 0.0f)) {
                        _12845 = _12816;
                        __branch_chain_12818 = true;
                      } else {
                        if (!(_12816 > ((-0.0f - _12823) - _12825))) {
                          _12845 = _12816;
                          __branch_chain_12818 = true;
                        } else {
                          _12832 = max(_12777, 0.0001f);
                          _12842 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_12832 * _12785), (_12832 * _12789), (_12832 * _12793)), 0.0f)).x)) * _12825) + _12816;
                          if (!(_12842 >= 0.0f)) {
                            _12845 = _12842;
                            __branch_chain_12818 = true;
                          } else {
                            _12855 = 0.0f;
                            __branch_chain_12818 = false;
                          }
                        }
                      }
                      if (__branch_chain_12818) {
                        _12848 = saturate((_12845 + _12823) / _12823);  // [sem: expr_sat]
                        _12855 = (1.0f - ((_12848 * _12848) * (3.0f - (_12848 * 2.0f))));
                      }
                    } else {
                      _12855 = 0.0f;
                    }
                    _12856 = _12855 * _12774;
                    if (!(_12856 <= 0.0f)) {
                      _12875 = (_12856 + _12736);
                      _12876 = ((_12856 * _12769) + _12737);
                      _12877 = ((_12856 * _12770) + _12738);
                      _12878 = ((_12856 * _12771) + _12739);
                      _12879 = ((_12856 * _12772) + _12740);
                      _12880 = ((_12856 * _12779) + _12741);
                      _12881 = ((_12856 * _12780) + _12742);
                      _12882 = ((_12856 * _12781) + _12743);
                    } else {
                      _12875 = _12736;
                      _12876 = _12737;
                      _12877 = _12738;
                      _12878 = _12739;
                      _12879 = _12740;
                      _12880 = _12741;
                      _12881 = _12742;
                      _12882 = _12743;
                    }
                  } else {
                    _12875 = _12736;
                    _12876 = _12737;
                    _12877 = _12738;
                    _12878 = _12739;
                    _12879 = _12740;
                    _12880 = _12741;
                    _12881 = _12742;
                    _12882 = _12743;
                  }
                  _12883 = (int)(_12744) + (int)(1);
                  if ((uint)_12883 < (uint)16) {
                    _12736 = _12875;
                    _12737 = _12876;
                    _12738 = _12877;
                    _12739 = _12878;
                    _12740 = _12879;
                    _12741 = _12880;
                    _12742 = _12881;
                    _12743 = _12882;
                    _12744 = _12883;
                    continue;
                  } else {
                    _12886 = _12875;
                    _12887 = _12876;
                    _12888 = _12877;
                    _12889 = _12878;
                    _12890 = _12879;
                    _12891 = _12880;
                    _12892 = _12881;
                    _12893 = _12882;
                  }
                } else {
                  _12886 = _12736;
                  _12887 = _12737;
                  _12888 = _12738;
                  _12889 = _12739;
                  _12890 = _12740;
                  _12891 = _12741;
                  _12892 = _12742;
                  _12893 = _12743;
                }
                break;
                break;
              }
              if (_12886 > 1e-06f) {
                _12896 = 1.0f / _12886;
                _12906 = (_12896 * _12891);
                _12907 = (_12896 * _12892);
                _12908 = (_12896 * _12893);
                _12909 = (_12896 * _12890);
                _12910 = (_12896 * _12887);
                _12911 = (_12896 * _12888);
                _12912 = (_12896 * _12889);
                _12913 = saturate(_12886);  // [sem: _12886_sat]
              } else {
                _12906 = 1.0f;
                _12907 = 1.0f;
                _12908 = 1.0f;
                _12909 = 1.0f;
                _12910 = 0.0f;
                _12911 = 0.0f;
                _12912 = 0.0f;
                _12913 = 0.0f;  // [sem: _12886_sat]
              }
            } else {
              _12906 = 1.0f;
              _12907 = 1.0f;
              _12908 = 1.0f;
              _12909 = 1.0f;
              _12910 = 0.0f;
              _12911 = 0.0f;
              _12912 = 0.0f;
              _12913 = 0.0f;  // [sem: _12886_sat]
            }
            _12914 = saturate(_12649);  // [sem: _12633_sat_sat]
            _12916 = (1.0f - _12914) * _12913;
            _12923 = (_12914 * (_12667 - _12906)) + _12906;
            _12924 = (_12914 * (_12668 - _12907)) + _12907;
            _12925 = (_12914 * (_12669 - _12908)) + _12908;
            _12926 = _heightFogFalloff;
            _12933 = _heightFogBaseline;
            _12939 = _heightFogDensity;
            _12940 = exp2((_12926 * -0.14426951f) * max(0.001f, (_11955 - _12933))) * _12939;
            _12946 = exp2((_12912 * -0.14426951f) * max(0.001f, (_11955 - _12911))) * _12910;
            _12954 = (((_12916 * (_12909 + -1.0f)) + 1.0f) * _11202.y) * exp2((((_12916 * (_12912 - _12926)) + _12926) * -0.14426951f) * max(0.001f, ((_11955 - _12690) - ((_12691 - _12690) * _11202.z))));
            _12955 = _12946 * _12916;
            _12958 = _12954 + (_12940 * (1.0f - _12916));
            _12959 = _12958 + _12955;
            _12960 = (_12959 > 1e-06f);
            if (_12960) {
              _12982 = ((_12958 + (_12955 * _12923)) / _12959);
              _12983 = ((_12958 + (_12955 * _12924)) / _12959);
              _12984 = ((_12958 + (_12955 * _12925)) / _12959);
            } else {
              _12982 = (((_12923 + -1.0f) * _12916) + 1.0f);
              _12983 = (((_12924 + -1.0f) * _12916) + 1.0f);
              _12984 = (((_12925 + -1.0f) * _12916) + 1.0f);
            }
            _12986 = select(_12960, (_12955 / _12959), _12916);
            _12993 = ((saturate(_12675 * 0.0078125f) * 2.0f) * ((((1.0f - _12722) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_12686 * 0.5127f) - _12684), (_12687 * 0.5127f), ((_12688 * 0.5127f) - _12685)), 0.0f)).x))) * (((0.5f - _12714.x) * saturate((_12675 + -300.0f) * 0.0025f)) + _12714.x)) + _12722)) * ((lerp(_12940, _12946, _12916)) + _12954);
            _12994 = _11179 - _11234;
            _12996 = (_11976 + _12994) / _11247;
            _12999 = or((_11953 > 0.0f), (_11953 > _11949));
            _13000 = select(_12999, _11952, _11948);
            _13001 = select(_12999, _11953, _11949);
            _13002 = select(_12999, _11954, _11950);
            _13003 = (_13001 > 0.0f);
            _13012 = ((0.5f - (((float)((int)((int)((int)(uint)(_13003)) - (int)((int)(uint)((int)(_13001 < 0.0f)))))) * 0.5f)) * _11247) + _11977;
            if (_11179 < _11977) {
              _13015 = dot(float3(0.0f, 1.0f, 0.0f), float3(_13000, _13001, _13002));
              _13021 = select((abs(_13015) < 1e-08f), 1e+08f, ((_13012 - dot(float3(0.0f, 1.0f, 0.0f), float3(_11178, _11179, _11180))) / _13015));
              _13027 = ((_13021 * _13000) + _11178);
              _13028 = _13012;
              _13029 = ((_13021 * _13002) + _11180);
            } else {
              _13027 = _11178;
              _13028 = _11179;
              _13029 = _11180;
            }
            _13042 = _cloudScatteringCoefficient;
            _13043 = _13042 / _11173;
            _13048 = abs(_13001);
            _13050 = saturate(_13048 * 4.0f);  // [sem: expr_sat]
            _13052 = (_13050 * _13050) * exp2(((_11173 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_13027 - _11225) * 5e-05f) + 0.5f), ((_13028 - _11234) / _11247), (((_13029 - _11226) * 5e-05f) + 0.5f)), 0.0f)).x)) * _13043);
            _13058 = ((1.0f - _13052) * saturate((_12994 - _11247) * 0.1f)) + _13052;
            _13061 = -0.0f - _13043;
            _13062 = (log2(_13058) * 0.6931472f) / _13061;
            _13066 = (log2(max(_13058, 0.5f)) * 0.6931472f) / _13061;
            bool __branch_chain_13026;
            if (and((_12996 >= 0.0f), (_12996 <= 1.0f))) {
              _13073 = 16;
              __branch_chain_13026 = true;
            } else {
              if (_12649 > 0.001f) {
                _13073 = 8;
                __branch_chain_13026 = true;
              } else {
                _15514 = _13062;
                _15515 = _13066;
                __branch_chain_13026 = false;
              }
            }
            if (__branch_chain_13026) {
              if (_12670 > 0.001f) {
                _13077 = _cloudDensityVolumeInfo.y;
                if (or((!(_12649 > 0.001f)), ((_13073 & _13077) == 0))) {
                  _13171 = (_11179 - _11977) / _11247;
                  if (and(and((_13171 >= 0.0f), (_13171 <= 1.0f)), (_13048 > 0.001f))) {
                    _13186 = min(300.0f, (((_11977 - _11179) + select(_13003, _11247, 0.0f)) / _13001));
                  } else {
                    _13186 = 300.0f;
                  }
                  if (!((uint)((int)((uint)((uint)(_11369)) + (uint)(-1))) > (uint)15)) {
                    if ((_13077 & 1) == 0) {
                      _13391 = 0.0f;
                      _13392 = 3.4028235e+38f;
                      _13393 = ((int)((uint)((uint)(1) << (_11369 & 31)) + (uint)(-1)));
                    } else {
                      _13198 = 0;
                      _13199 = 3.4028235e+38f;
                      _13200 = 0.0f;
                      _13201 = 0;
                      while(true) {
                        if ((uint)_13198 < (uint)_11369) {
                          _13206 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[0].x;
                          _13207 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[1].x;
                          _13208 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[2].x;
                          _13210 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[0].y;
                          _13211 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[1].y;
                          _13212 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[2].y;
                          _13214 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[0].z;
                          _13215 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[1].z;
                          _13216 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[2].z;
                          _13218 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[0].w;
                          _13219 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[1].w;
                          _13220 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13198]._relativeWorldToLocal)[2].w;
                          _13224 = mad(_13214, _11180, mad(_13210, _11179, (_13206 * _11178))) + _13218;
                          _13228 = mad(_13215, _11180, mad(_13211, _11179, (_13207 * _11178))) + _13219;
                          _13232 = mad(_13216, _11180, mad(_13212, _11179, (_13208 * _11178))) + _13220;
                          _13235 = mad(_13214, _13002, mad(_13210, _13001, (_13206 * _13000)));
                          _13238 = mad(_13215, _13002, mad(_13211, _13001, (_13207 * _13000)));
                          _13241 = mad(_13216, _13002, mad(_13212, _13001, (_13208 * _13000)));
                          _13242 = abs(_13235);
                          bool __defer_13203_13247 = false;
                          if (!(_13242 < 1e-06f) || !(abs(_13224) > 0.5f)) {
                            __defer_13203_13247 = true;
                          } else {
                            _13381 = _13199;
                            _13382 = _13200;
                            _13383 = _13201;
                          }
                          if (__defer_13203_13247) {
                            _13248 = abs(_13238);
                            bool __defer_13247_13253 = false;
                            if (!(_13248 < 1e-06f) || !(abs(_13228) > 0.5f)) {
                              __defer_13247_13253 = true;
                            } else {
                              _13381 = _13199;
                              _13382 = _13200;
                              _13383 = _13201;
                            }
                            if (__defer_13247_13253) {
                              _13254 = abs(_13241);
                              bool __defer_13253_13259 = false;
                              if (!(_13254 < 1e-06f) || !(abs(_13232) > 0.5f)) {
                                __defer_13253_13259 = true;
                              } else {
                                _13381 = _13199;
                                _13382 = _13200;
                                _13383 = _13201;
                              }
                              if (__defer_13253_13259) {
                                _13269 = max(_13242, 1e-06f) * select((_13235 < 0.0f), -1.0f, 1.0f);
                                _13270 = max(_13248, 1e-06f) * select((_13238 < 0.0f), -1.0f, 1.0f);
                                _13271 = max(_13254, 1e-06f) * select((_13241 < 0.0f), -1.0f, 1.0f);
                                _13275 = (-0.5f - _13224) / _13269;
                                _13276 = (-0.5f - _13228) / _13270;
                                _13277 = (-0.5f - _13232) / _13271;
                                _13281 = (0.5f - _13224) / _13269;
                                _13282 = (0.5f - _13228) / _13270;
                                _13283 = (0.5f - _13232) / _13271;
                                _13294 = max(max(max(min(_13275, _13281), min(_13276, _13282)), min(_13277, _13283)), 0.0f);
                                _13295 = min(min(min(max(_13275, _13281), max(_13276, _13282)), max(_13277, _13283)), 3.4028235e+38f);
                                if (!(_13295 < _13294)) {
                                  _13299 = __3__37__0__0__g_cloudDensityVolumes[_13198]._shapeParameter.z;
                                  _13300 = __3__37__0__0__g_cloudDensityVolumes[_13198]._shapeParameter.w;
                                  _13302 = __3__37__0__0__g_cloudDensityVolumes[_13198]._macroNoiseParameter.y;
                                  _13304 = __3__37__0__0__g_cloudDensityVolumes[_13198]._modeParameter.x;
                                  _13307 = __3__37__0__0__g_cloudDensityVolumes[_13198]._tornadoParameter.x;
                                  _13308 = __3__37__0__0__g_cloudDensityVolumes[_13198]._tornadoParameter.y;
                                  _13313 = (max(_13302, 0.0f) * 0.5f) + (max(_13300, 0.0001f) - _13299);
                                  if (_13304 == 1) {
                                    _13318 = __3__37__0__0__g_cloudDensityVolumes[_13198]._animationParameter.x;
                                    _13319 = __3__37__0__0__g_cloudDensityVolumes[_13198]._spiralParameter.z;
                                    _13320 = __3__37__0__0__g_cloudDensityVolumes[_13198]._spiralParameter.y;
                                    _13322 = __3__37__0__0__g_cloudDensityVolumes[_13198]._vortexParameter.w;
                                    _13341 = (((_13313 + 1.001f) + max(_13318, 0.0f)) + (max(_13322, 0.0f) * 0.5f));
                                    _13342 = (1.0f / max(max(_13320, _13319), 0.0001f));
                                  } else {
                                    if (_13304 == 2) {
                                      _13341 = ((_13313 + 0.001f) + max(max(_13307, _13308), 0.0001f));
                                      _13342 = 0.0f;
                                    } else {
                                      _13341 = (_13313 + 1.001f);
                                      _13342 = 1.0f;
                                    }
                                  }
                                  _13343 = _13341 * 0.5f;
                                  if (!(_13343 <= 0.0f)) {
                                    _13346 = _13342 * _13228;
                                    _13347 = _13342 * _13238;
                                    _13348 = dot(float3(_13235, _13347, _13241), float3(_13235, _13347, _13241));
                                    _13351 = dot(float3(_13224, _13346, _13232), float3(_13224, _13346, _13232)) - (_13343 * _13343);
                                    bool __defer_13345_13371 = false;
                                    if (_13348 < 1e-12f) {
                                      _13372 = (_13351 < 0.0f);
                                      _13373 = _13294;
                                      _13374 = _13295;
                                      __defer_13345_13371 = true;
                                    } else {
                                      _13356 = dot(float3(_13224, _13346, _13232), float3(_13235, _13347, _13241));
                                      _13359 = (_13356 * _13356) - (_13351 * _13348);
                                      if (!(_13359 < 0.0f)) {
                                        _13362 = sqrt(_13359);
                                        _13366 = max(_13294, (((-0.0f - _13356) - _13362) / _13348));
                                        _13369 = min(_13295, ((_13362 - _13356) / _13348));
                                        _13372 = (_13369 >= _13366);
                                        _13373 = _13366;
                                        _13374 = _13369;
                                        __defer_13345_13371 = true;
                                      } else {
                                        _13381 = _13199;
                                        _13382 = _13200;
                                        _13383 = _13201;
                                      }
                                    }
                                    if (__defer_13345_13371) {
                                      if (_13372) {
                                        _13381 = min(_13199, _13373);
                                        _13382 = max(_13200, _13374);
                                        _13383 = ((int)(_13201) | (int)((int)((uint)(1) << _13198)));
                                      } else {
                                        _13381 = _13199;
                                        _13382 = _13200;
                                        _13383 = _13201;
                                      }
                                    }
                                  } else {
                                    _13381 = _13199;
                                    _13382 = _13200;
                                    _13383 = _13201;
                                  }
                                } else {
                                  _13381 = _13199;
                                  _13382 = _13200;
                                  _13383 = _13201;
                                }
                              }
                            }
                          }
                          _13384 = (int)(_13198) + (int)(1);
                          if ((uint)_13384 < (uint)16) {
                            _13198 = _13384;
                            _13199 = _13381;
                            _13200 = _13382;
                            _13201 = _13383;
                            continue;
                          } else {
                            _13387 = _13381;
                            _13388 = _13382;
                            _13389 = _13383;
                          }
                        } else {
                          _13387 = _13199;
                          _13388 = _13200;
                          _13389 = _13201;
                        }
                        _13391 = _13387;
                        _13392 = _13388;
                        _13393 = _13389;
                        break;
                      }
                    }
                  } else {
                    _13391 = 3.4028235e+38f;
                    _13392 = 0.0f;
                    _13393 = 0;
                  }
                  _13394 = _13186 * 0.2f;
                  _13398 = _13186 * 0.1f;
                  _13406 = 0.0f;
                  _13407 = _13394;
                  _13408 = (_13394 * _13000);
                  _13409 = (_13394 * _13001);
                  _13410 = (_13394 * _13002);
                  _13411 = _13398;
                  _13412 = ((_13398 * _13000) + _11178);
                  _13413 = ((_13398 * _13001) + _11179);
                  _13414 = ((_13398 * _13002) + _11180);
                  _13415 = 0;
                  while(true) {
                    _13419 = select(and((_13411 >= _13391), (_13411 <= _13392)), _13393, 0);
                    _13420 = _13413 + _11249;
                    _13424 = (_13414 * _13414) + (_13412 * _13412);
                    _13428 = _earthRadius;
                    _13429 = -0.0f - _13428;
                    _13430 = sqrt(_13424 + (_13420 * _13420)) - _13428;
                    _13432 = _viewPos.x;
                    _13433 = _viewPos.z;
                    _13434 = _13412 - _13432;
                    _13435 = _13414 - _13433;
                    _13439 = sqrt((_13434 * _13434) + (_13435 * _13435));
                    _13441 = _cloudAltitude;
                    _13445 = max(((_13439 * _13439) + -400000.0f), 0.0f) * 1e-06f;
                    _13449 = _cloudThickness;
                    _13450 = ((_13430 - _13441) + _13445) / _13449;
                    _13451 = (_13419 == 0);
                    bool __defer_13405_14147 = false;
                    bool __defer_13405_13464 = false;
                    if (!(_13451) || ((_13451) && (!(or((_13450 < 0.0f), (_13450 > 1.0f)))))) {
                      __defer_13405_13464 = true;
                    } else {
                      bool __branch_chain_13456;
                      if (!and((_13411 > _13392), (_13430 > (_13449 + _13441)))) {
                        _14148 = _13406;
                        __branch_chain_13456 = true;
                      } else {
                        if (!(dot(float3(_13412, _13420, _13414), float3(_13000, _13001, _13002)) >= 0.0f)) {
                          _14148 = _13406;
                          __branch_chain_13456 = true;
                        } else {
                          _14160 = _13406;
                          __branch_chain_13456 = false;
                        }
                      }
                      if (__branch_chain_13456) {
                        __defer_13405_14147 = true;
                      }
                    }
                    if (__defer_13405_13464) {
                      _13465 = _13441 - _13445;
                      _13467 = _cloudAlpha;
                      _13469 = _cloudDetailScale;
                      _13470 = _13469 * 0.004f;
                      _13471 = _cloudDetailRatio;
                      _13472 = _cloudBaseScale;
                      _13473 = _13472 * 0.0004f;
                      _13474 = _cloudBaseContrast;
                      _13475 = _13428 + _13413;
                      _13481 = ((_13429 - _13465) + sqrt(_13424 + (_13475 * _13475))) / _13449;
                      if (!or((_13481 < 0.0f), (_13481 > 1.0f))) {
                        _13488 = _cloudBaseDensity;
                        _13494 = _cloudSeed;
                        _13496 = _time.x;
                        _13497 = _cloudFlow;
                        _13498 = _cloudScrollMultiplier;
                        _13502 = (((_13498 * 0.001f) * _13497) * _13496) + _13494;
                        _13503 = _13413 - _13465;
                        _13504 = _13473 * _13412;
                        _13506 = _13473 * _13414;
                        _13507 = (_13473 * _13503) - _13502;
                        _13509 = _cloudScroll.x;
                        _13510 = _cloudScroll.y;
                        _13511 = _13472 * -0.0019999999f;
                        _13512 = _13509 * _13511;
                        _13513 = _13510 * _13511;
                        _13520 = _13509 * _13473;
                        _13521 = _13510 * _13473;
                        _13524 = (_13520 * -0.9863413f) - (_13521 * 0.3600427f);
                        _13527 = (_13520 * 0.3600427f) - (_13521 * 0.9863413f);
                        _13541 = 1.0f - sqrt(saturate((1.0f - _13481) * 1.4285715f));
                        _13543 = saturate(_13481 * 10.0f);  // [sem: expr_sat]
                        _13547 = max((_13541 * 0.5f), ((_13541 * _13541) * _13541));
                        _13548 = (_13474 * 10.0f) + 1.0f;
                        _13550 = (_11202.x + -1.55f) + (saturate((_13488 * 0.5f) + 0.175f) * 3.0f);
                        _13560 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13504 * 0.7f) + 0.37f) + _13524), (_13507 + 0.29f), (((_13506 * 0.7f) + 0.71f) + _13527)), 0.0f)).x) + -0.5f) + (_13550 / _13548)) * ((_13474 * 12.857142f) + 1.2857143f)) - _13547) * _13543;
                        _13567 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_13512 + _13504), _13507, (_13513 + _13506)), 0.0f)).x) + -0.5f) * _13548) + _13550) - _13547) * _13543;
                        if (!and((_13560 <= 0.0f), (_13567 <= 0.0f))) {
                          _13572 = _13470 * _13412;
                          _13574 = _13470 * _13414;
                          _13575 = _13470 / _13473;
                          _13580 = (_13470 * _13503) - (_13575 * _13502);
                          _13589 = saturate(max((_13439 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                          _13591 = 1.884f - (_13589 * 1.413f);
                          _13592 = _13591 * _13470;
                          _13593 = _13592 * _13412;
                          _13595 = _13592 * _13414;
                          _13599 = -1.2355001f - (_13589 * 0.7065f);
                          _13600 = _13520 * _13599;
                          _13601 = _13521 * _13599;
                          _13609 = (_13592 * _13503) - ((_13502 * 4.355f) * _13575);
                          _13617 = (saturate(_13481 * 4.0f) * 0.8f) + 0.2f;
                          _13618 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13600 + (_13591 * _13512)) * _13575) + _13593), _13609, (((_13601 + (_13591 * _13513)) * _13575) + _13595)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_13575 * _13512) + _13572), _13580, ((_13575 * _13513) + _13574)), 0.0f)).x))) * _13617;
                          _13619 = _13524 * 1.4285715f;
                          _13620 = _13527 * 1.4285715f;
                          [branch]
                          if (_13560 > 0.0f) {
                            _13643 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_13575 * _13619) + _13572), _13580, ((_13575 * _13620) + _13574)), 0.0f)).x)) * _13617) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_13600 + (_13591 * _13619)) * _13575) + _13593), _13609, (((_13601 + (_13591 * _13620)) * _13575) + _13595)), 0.0f)).x));
                          } else {
                            _13643 = 0.0f;
                          }
                          _13646 = ((_13589 * 0.4f) + 0.1f) * _13471;
                          _13647 = _13643 * _13646;
                          _13652 = _13618 * _13646;
                          _13657 = _13643 * _13471;
                          _13662 = _13618 * _13471;
                          _13678 = ((1.0f - ((1.0f - saturate((_13567 - _13652) / (1.0f - _13652))) * (1.0f - saturate((_13560 - _13647) / (1.0f - _13647))))) * _13467);
                          _13679 = ((1.0f - ((1.0f - saturate((_13567 - _13662) / (1.0f - _13662))) * (1.0f - saturate((_13560 - _13657) / (1.0f - _13657))))) * _13467);
                        } else {
                          _13678 = 0.0f;
                          _13679 = 0.0f;
                        }
                      } else {
                        _13678 = 0.0f;
                        _13679 = 0.0f;
                      }
                      _13681 = _cloudDensityVolumeInfo.x;
                      _13683 = select(((uint)_13681 < (uint)17), _13681, 0);
                      if (!or(_13451, (_13683 == 0))) {
                        _13687 = _cloudDensityVolumeInfo.y;
                        _13689 = ((_13687 & 32) != 0);
                        _13691 = 0.0f;
                        _13692 = 0;
                        while(true) {
                          if ((uint)_13692 < (uint)_13683) {
                            if (!((((int)((uint)(1) << _13692)) & _13419) == 0)) {
                              _13701 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[0].x;
                              _13702 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[1].x;
                              _13703 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[2].x;
                              _13705 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[0].y;
                              _13706 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[1].y;
                              _13707 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[2].y;
                              _13709 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[0].z;
                              _13710 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[1].z;
                              _13711 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[2].z;
                              _13713 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[0].w;
                              _13714 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[1].w;
                              _13715 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13692]._relativeWorldToLocal)[2].w;
                              _13719 = mad(_13709, _13414, mad(_13705, _13413, (_13701 * _13412))) + _13713;
                              _13723 = mad(_13710, _13414, mad(_13706, _13413, (_13702 * _13412))) + _13714;
                              _13727 = mad(_13711, _13414, mad(_13707, _13413, (_13703 * _13412))) + _13715;
                              _13729 = abs(_13723);
                              _13735 = max((abs(_13719) + -0.5f), max((_13729 + -0.5f), (abs(_13727) + -0.5f)));
                              if (!(_13735 >= 0.0f)) {
                                _13739 = __3__37__0__0__g_cloudDensityVolumes[_13692]._shapeParameter.y;
                                _13742 = max((saturate(_13739) * 0.5f), 0.0001f);
                                _13745 = saturate((_13742 + _13735) / _13742);  // [sem: expr_sat]
                                _13750 = 1.0f - ((_13745 * _13745) * (3.0f - (_13745 * 2.0f)));
                                if (!(_13750 <= 0.0f)) {
                                  bool __defer_13752_13778 = false;
                                  if (!(_13689) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_13719 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_13723 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_13727 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_13692)) << 3))), 0))).x) > 0.5f)) {
                                    __defer_13752_13778 = true;
                                  } else {
                                    _14121 = _13691;
                                  }
                                  if (__defer_13752_13778) {
                                    _13779 = __3__37__0__0__g_cloudDensityVolumes[_13692]._shapeParameter.x;
                                    _13780 = __3__37__0__0__g_cloudDensityVolumes[_13692]._shapeParameter.z;
                                    _13781 = __3__37__0__0__g_cloudDensityVolumes[_13692]._shapeParameter.w;
                                    _13783 = __3__37__0__0__g_cloudDensityVolumes[_13692]._macroNoiseParameter.x;
                                    _13784 = __3__37__0__0__g_cloudDensityVolumes[_13692]._macroNoiseParameter.y;
                                    _13785 = __3__37__0__0__g_cloudDensityVolumes[_13692]._macroNoiseParameter.z;
                                    _13786 = __3__37__0__0__g_cloudDensityVolumes[_13692]._macroNoiseParameter.w;
                                    _13788 = __3__37__0__0__g_cloudDensityVolumes[_13692]._detailNoiseParameter.x;
                                    _13789 = __3__37__0__0__g_cloudDensityVolumes[_13692]._detailNoiseParameter.y;
                                    _13790 = __3__37__0__0__g_cloudDensityVolumes[_13692]._detailNoiseParameter.z;
                                    _13791 = __3__37__0__0__g_cloudDensityVolumes[_13692]._detailNoiseParameter.w;
                                    _13793 = __3__37__0__0__g_cloudDensityVolumes[_13692]._modeParameter.x;
                                    _13794 = __3__37__0__0__g_cloudDensityVolumes[_13692]._modeParameter.y;
                                    _13796 = __3__37__0__0__g_cloudDensityVolumes[_13692]._vortexParameter.x;
                                    _13797 = __3__37__0__0__g_cloudDensityVolumes[_13692]._vortexParameter.y;
                                    _13798 = __3__37__0__0__g_cloudDensityVolumes[_13692]._vortexParameter.z;
                                    _13799 = __3__37__0__0__g_cloudDensityVolumes[_13692]._vortexParameter.w;
                                    _13801 = __3__37__0__0__g_cloudDensityVolumes[_13692]._spiralParameter.x;
                                    _13802 = __3__37__0__0__g_cloudDensityVolumes[_13692]._spiralParameter.y;
                                    _13803 = __3__37__0__0__g_cloudDensityVolumes[_13692]._spiralParameter.z;
                                    _13804 = __3__37__0__0__g_cloudDensityVolumes[_13692]._spiralParameter.w;
                                    _13806 = __3__37__0__0__g_cloudDensityVolumes[_13692]._animationParameter.x;
                                    _13807 = __3__37__0__0__g_cloudDensityVolumes[_13692]._animationParameter.y;
                                    _13808 = __3__37__0__0__g_cloudDensityVolumes[_13692]._animationParameter.z;
                                    _13809 = __3__37__0__0__g_cloudDensityVolumes[_13692]._animationParameter.w;
                                    _13811 = __3__37__0__0__g_cloudDensityVolumes[_13692]._flowParameter.x;
                                    _13812 = __3__37__0__0__g_cloudDensityVolumes[_13692]._flowParameter.y;
                                    _13813 = __3__37__0__0__g_cloudDensityVolumes[_13692]._flowParameter.z;
                                    _13815 = __3__37__0__0__g_cloudDensityVolumes[_13692]._tornadoParameter.x;
                                    _13816 = __3__37__0__0__g_cloudDensityVolumes[_13692]._tornadoParameter.y;
                                    _13817 = __3__37__0__0__g_cloudDensityVolumes[_13692]._tornadoParameter.z;
                                    _13818 = __3__37__0__0__g_cloudDensityVolumes[_13692]._tornadoParameter.w;
                                    bool __defer_13778_13855 = false;
                                    if (_13689) {
                                      __defer_13778_13855 = true;
                                    } else {
                                      _13824 = (max(_13784, 0.0f) * 0.5f) + (max(_13781, 0.0001f) - _13780);
                                      if (_13793 == 1) {
                                        _13846 = (((_13824 + 1.001f) + max(_13806, 0.0f)) + (max(_13799, 0.0f) * 0.5f));
                                        _13847 = (1.0f / max(max(_13802, _13803), 0.0001f));
                                      } else {
                                        if (_13793 == 2) {
                                          _13846 = ((_13824 + 0.001f) + max(max(_13815, _13816), 0.0001f));
                                          _13847 = 0.0f;
                                        } else {
                                          _13846 = (_13824 + 1.001f);
                                          _13847 = 1.0f;
                                        }
                                      }
                                      _13848 = _13846 * 0.5f;
                                      _13849 = _13847 * _13723;
                                      if (_13848 > 0.0f) {
                                        if (dot(float3(_13719, _13849, _13727), float3(_13719, _13849, _13727)) < (_13848 * _13848)) {
                                          __defer_13778_13855 = true;
                                        } else {
                                          _14121 = _13691;
                                        }
                                      } else {
                                        _14121 = _13691;
                                      }
                                    }
                                    if (__defer_13778_13855) {
                                      _13857 = _time.x;
                                      _13862 = sqrt((_13727 * _13727) + (_13719 * _13719)) * 2.0f;
                                      _13866 = saturate(1.0f - (_13862 / max(_13797, 0.0001f)));  // [sem: expr_sat]
                                      _13867 = _13857 * _13809;
                                      _13868 = (_13793 == 1);
                                      _13869 = (_13793 == 2);
                                      bool __defer_13855_13979 = false;
                                      bool __defer_13855_13968 = false;
                                      if (_13868) {
                                        _13946 = exp2(log2(_13866) * max(_13804, 0.0001f));
                                        _13948 = max(_13803, 0.0001f);
                                        _13952 = _13723 / (((max(_13802, 0.0001f) - _13948) * _13946) + _13948);
                                        _13959 = (((_13866 * _13866) * _13796) * ((_13862 * _13798) + _13723)) - (_13866 * _13867);
                                        _13960 = sin(_13959);
                                        _13961 = cos(_13959);
                                        _13964 = (_13961 * _13719) - (_13960 * _13727);
                                        _13967 = (_13961 * _13727) + (_13960 * _13719);
                                        if (_13869) {
                                          _13969 = 0.0f;
                                          _13970 = 1.0f;
                                          _13971 = _13946;
                                          _13972 = _13866;
                                          _13973 = _13964;
                                          _13974 = _13952;
                                          _13975 = _13967;
                                          __defer_13855_13968 = true;
                                        } else {
                                          _13980 = _13946;
                                          _13981 = _13964;
                                          _13982 = _13952;
                                          _13983 = _13967;
                                          __defer_13855_13979 = true;
                                        }
                                      } else {
                                        if (_13869) {
                                          _13873 = saturate(_13723 + 0.5f);  // [sem: expr_sat]
                                          _13879 = max(_13815, 0.0001f);
                                          _13882 = ((max(_13816, 0.0001f) - _13879) * exp2(log2(_13873) * max(_13817, 0.0001f))) + _13879;
                                          _13884 = atan(_13727 / _13719);
                                          _13887 = (_13719 < 0.0f);
                                          _13888 = (_13719 == 0.0f);
                                          _13889 = (_13727 >= 0.0f);
                                          _13890 = (_13727 < 0.0f);
                                          _13900 = max(((float)((uint)((uint)(_13794)))), 1.0f);
                                          _13901 = _13873 * _13798;
                                          _13912 = _13882 * _13791;
                                          _13914 = max((_13882 - _13912), 0.0f);
                                          _13915 = _13862 - _13914;
                                          _13916 = _13914 * (acos(min(max(cos(((((_13901 * -6.2831855f) - _13867) + select(and(_13888, _13889), 1.5707964f, select(and(_13888, _13890), -1.5707964f, select(and(_13887, _13890), (_13884 + -3.1415927f), select(and(_13887, _13889), (_13884 + 3.1415927f), _13884))))) * _13900) + _13801), -1.0f), 1.0f)) / _13900);
                                          _13921 = _13862 - _13882;
                                          _13930 = saturate(1.0f - (_13862 / _13882));  // [sem: expr_sat]
                                          _13933 = ((_13930 + _13901) * _13796) - _13867;
                                          _13934 = sin(_13933);
                                          _13935 = cos(_13933);
                                          _13969 = ((saturate(_13799) * (((-0.0f - _13921) - _13912) + sqrt((_13915 * _13915) + (_13916 * _13916)))) + _13921);
                                          _13970 = _13882;
                                          _13971 = 0.0f;
                                          _13972 = _13930;
                                          _13973 = ((_13935 * _13719) - (_13934 * _13727));
                                          _13974 = _13723;
                                          _13975 = ((_13935 * _13727) + (_13934 * _13719));
                                          __defer_13855_13968 = true;
                                        } else {
                                          _13980 = 0.0f;
                                          _13981 = _13719;
                                          _13982 = _13723;
                                          _13983 = _13727;
                                          __defer_13855_13979 = true;
                                        }
                                      }
                                      if (__defer_13855_13968) {
                                        _13995 = _13970;
                                        _13996 = _13971;
                                        _13997 = _13972;
                                        _13998 = _13973;
                                        _13999 = _13974;
                                        _14000 = _13975;
                                        _14001 = max(_13969, ((_13729 * 2.0f) + -1.0f));
                                      }
                                      if (__defer_13855_13979) {
                                        _13984 = _13981 * 2.0f;
                                        _13985 = _13982 * 2.0f;
                                        _13986 = _13983 * 2.0f;
                                        _13995 = 1.0f;
                                        _13996 = _13980;
                                        _13997 = _13866;
                                        _13998 = _13981;
                                        _13999 = _13982;
                                        _14000 = _13983;
                                        _14001 = (sqrt(((_13985 * _13985) + (_13984 * _13984)) + (_13986 * _13986)) + -1.0f);
                                      }
                                      if (_13784 > 0.0f) {
                                        _14004 = _13857 * _13807;
                                        _14008 = max(_13783, 0.0001f);
                                        _14026 = (_14001 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14004 * _13811) + _13785) + (_14008 * _13998)), (((_14004 * _13812) + _13786) + (_14008 * _13999)), (((_14004 * _13813) + _13790) + (_14008 * _14000))), 0.0f)).x) + -0.5f) * _13784));
                                      } else {
                                        _14026 = _14001;
                                      }
                                      if (and(_13868, (_13799 > 0.0f))) {
                                        _14031 = atan(_13727 / _13719);
                                        _14034 = (_13719 < 0.0f);
                                        _14035 = (_13719 == 0.0f);
                                        _14036 = (_13727 >= 0.0f);
                                        _14037 = (_13727 < 0.0f);
                                        _14059 = (_14026 - (((_13799 * 0.5f) * _13997) * cos(((((_13862 * _13798) - _13867) + select(and(_14035, _14036), 1.5707964f, select(and(_14035, _14037), -1.5707964f, select(and(_14034, _14037), (_14031 + -3.1415927f), select(and(_14034, _14036), (_14031 + 3.1415927f), _14031))))) * max(((float)((uint)((uint)(_13794)))), 1.0f)) + _13801)));
                                      } else {
                                        _14059 = _14026;
                                      }
                                      if (and(_13869, (_13818 > 0.0f))) {
                                        _14067 = max(_14059, ((_13995 * _13818) - _13862));
                                      } else {
                                        _14067 = _14059;
                                      }
                                      _14069 = max(_13781, 0.0001f);
                                      // [sem: expr_sat]
                                      _14075 = saturate((((_13780 - (_13996 * _13806)) + _14067) + _14069) / (_14069 * 2.0f));
                                      _14080 = 1.0f - ((_14075 * _14075) * (3.0f - (_14075 * 2.0f)));
                                      if (!or((_14080 >= 1.0f), or(or(((_13077 & 2) != 0), (_13789 <= 0.0f)), (_14080 <= 0.0f)))) {
                                        _14088 = _13857 * _13808;
                                        _14092 = max(_13788, 0.0001f);
                                        // [sem: expr_sat]
                                        _14116 = saturate(_14080 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14088 * _13811) + _13785) + (_14092 * _13998)), (((_14088 * _13812) + _13786) + (_14092 * _13999)), (((_14088 * _13813) + _13790) + (_14092 * _14000))), 0.0f)).x) * _13789) * saturate(1.0f - abs((_14080 * 2.0f) + -1.0f))));
                                      } else {
                                        _14116 = _14080;  // [sem: expr_sat]
                                      }
                                      _14121 = (((_13750 * _13779) * _14116) + _13691);
                                    }
                                  }
                                } else {
                                  _14121 = _13691;
                                }
                              } else {
                                _14121 = _13691;
                              }
                            } else {
                              _14121 = _13691;
                            }
                            _14122 = (int)(_13692) + (int)(1);
                            if ((uint)_14122 < (uint)16) {
                              _13691 = _14121;
                              _13692 = _14122;
                              continue;
                            } else {
                              _14125 = _14121;
                            }
                          } else {
                            _14125 = _13691;
                          }
                          break;
                          break;
                        }
                        _14128 = saturate(_14125);  // [sem: _14125_sat]
                      } else {
                        _14128 = 0.0f;  // [sem: _14125_sat]
                      }
                      _14130 = saturate(_14128 + _13678);  // [sem: expr_sat]
                      _14134 = _distanceScale;
                      _14135 = _cloudScatteringCoefficient;
                      _14148 = ((((exp2((((_13406 * -0.0072134747f) * _13407) * _14134) * (_14135 / _14134)) * (saturate(_14128 + _13679) - _14130)) + _14130) * _13407) + _13406);
                      __defer_13405_14147 = true;
                    }
                    if (__defer_13405_14147) {
                      _14149 = _13411 + _13407;
                      _14150 = _13412 + _13408;
                      _14151 = _13413 + _13409;
                      _14152 = _13414 + _13410;
                      _14153 = _13407 * 1.3f;
                      _14154 = _13408 * 1.3f;
                      _14155 = _13409 * 1.3f;
                      _14156 = _13410 * 1.3f;
                      _14157 = (int)(_13415) + (int)(1);
                      if ((uint)_14157 < (uint)6) {
                        _13406 = _14148;
                        _13407 = _14153;
                        _13408 = _14154;
                        _13409 = _14155;
                        _13410 = _14156;
                        _13411 = _14149;
                        _13412 = _14150;
                        _13413 = _14151;
                        _13414 = _14152;
                        _13415 = _14157;
                        continue;
                      } else {
                        _14160 = _14148;
                      }
                    }
                    break;
                    break;
                  }
                  _14162 = _distanceScale;
                  _14166 = _cloudDensityVolumeInfo.y;
                  _14170 = _climateTextureOnePixelMeter.x;
                  _14171 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                  _14179 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_11178 / _14170) + _11186) / _11195), (1.0f - (((_11180 / _14171) + _11187) / _11196))), 0.0f);
                  _14183 = select(((_14166 & 4) != 0), 1, (((uint)((uint)(_14166)) >> 1) & 1));
                  _14184 = _11178 + 50.0f;
                  _14185 = _11179 + 200.0f;
                  _14186 = _14184 - _13432;
                  _14187 = _11180 - _13433;
                  _14191 = sqrt((_14186 * _14186) + (_14187 * _14187));
                  _14196 = _13441 - (max(((_14191 * _14191) + -400000.0f), 0.0f) * 1e-06f);
                  _14198 = _cloudAlpha;
                  _14200 = _cloudDetailScale;
                  _14201 = _14200 * 0.004f;
                  _14202 = _cloudDetailRatio;
                  _14203 = _cloudBaseScale;
                  _14204 = _14203 * 0.0004f;
                  _14205 = _cloudBaseContrast;
                  _14206 = _14205 * 10.0f;
                  _14207 = _13428 + _14185;
                  _14209 = _14207 * _14207;
                  _14215 = ((_13429 - _14196) + sqrt(((_14184 * _14184) + _11830) + _14209)) / _13449;
                  if (!or((_14215 < 0.0f), (_14215 > 1.0f))) {
                    _14221 = _cloudBaseDensity;
                    _14227 = _cloudSeed;
                    _14229 = _time.x;
                    _14230 = _cloudFlow;
                    _14231 = _cloudScrollMultiplier;
                    _14235 = (((_14231 * 0.001f) * _14230) * _14229) + _14227;
                    _14236 = _14185 - _14196;
                    _14237 = _14204 * _14184;
                    _14239 = _14204 * _11180;
                    _14240 = (_14204 * _14236) - _14235;
                    _14241 = _cloudScroll.x;
                    _14242 = _cloudScroll.y;
                    _14243 = _14203 * -0.0019999999f;
                    _14244 = _14243 * _14241;
                    _14245 = _14243 * _14242;
                    _14252 = _14204 * _14241;
                    _14253 = _14204 * _14242;
                    _14256 = (_14252 * -0.9863413f) - (_14253 * 0.3600427f);
                    _14259 = (_14252 * 0.3600427f) - (_14253 * 0.9863413f);
                    _14273 = 1.0f - sqrt(saturate((1.0f - _14215) * 1.4285715f));
                    _14275 = saturate(_14215 * 10.0f);  // [sem: expr_sat]
                    _14279 = max((_14273 * 0.5f), ((_14273 * _14273) * _14273));
                    _14280 = _14206 + 1.0f;
                    _14282 = (_14179.x + -1.55f) + (saturate((_14221 * 0.5f) + 0.175f) * 3.0f);
                    _14292 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14237 * 0.7f) + 0.37f) + _14256), (_14240 + 0.29f), (((_14239 * 0.7f) + 0.71f) + _14259)), 0.0f)).x) + -0.5f) + (_14282 / _14280)) * ((_14205 * 12.857142f) + 1.2857143f)) - _14279) * _14275;
                    _14299 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_14244 + _14237), _14240, (_14245 + _14239)), 0.0f)).x) + -0.5f) * _14280) + _14282) - _14279) * _14275;
                    if (!and((_14292 <= 0.0f), (_14299 <= 0.0f))) {
                      _14304 = _14201 * _14184;
                      _14306 = _14201 * _11180;
                      _14307 = _14201 / _14204;
                      _14312 = (_14201 * _14236) - (_14307 * _14235);
                      _14321 = saturate(max((_14191 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _14323 = 1.884f - (_14321 * 1.413f);
                      _14324 = _14323 * _14201;
                      _14325 = _14324 * _14184;
                      _14327 = _14324 * _11180;
                      _14331 = -1.2355001f - (_14321 * 0.7065f);
                      _14332 = _14252 * _14331;
                      _14333 = _14253 * _14331;
                      _14341 = (_14324 * _14236) - ((_14235 * 4.355f) * _14307);
                      _14348 = (saturate(_14215 * 4.0f) * 0.8f) + 0.2f;
                      _14349 = _14256 * 1.4285715f;
                      _14350 = _14259 * 1.4285715f;
                      [branch]
                      if (_14292 > 0.0f) {
                        _14373 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14307 * _14349) + _14304), _14312, ((_14307 * _14350) + _14306)), 0.0f)).x)) * _14348) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14332 + (_14323 * _14349)) * _14307) + _14325), _14341, (((_14333 + (_14323 * _14350)) * _14307) + _14327)), 0.0f)).x));
                      } else {
                        _14373 = 0.0f;
                      }
                      _14376 = ((_14321 * 0.4f) + 0.1f) * _14202;
                      _14377 = _14373 * _14376;
                      _14384 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14332 + (_14323 * _14244)) * _14307) + _14325), _14341, (((_14333 + (_14323 * _14245)) * _14307) + _14327)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14307 * _14244) + _14304), _14312, ((_14307 * _14245) + _14306)), 0.0f)).x))) * _14376) * _14348;
                      _14395 = ((1.0f - ((1.0f - saturate((_14299 - _14384) / (1.0f - _14384))) * (1.0f - saturate((_14292 - _14377) / (1.0f - _14377))))) * _14198);
                    } else {
                      _14395 = 0.0f;
                    }
                  } else {
                    _14395 = 0.0f;
                  }
                  _14396 = _cloudFadeRange;
                  _14397 = (_14396 > 1e-05f);
                  if (_14397) {
                    _14399 = _cloudNear;
                    _14407 = saturate(((_14191 * (1.0f - _14399)) / max(1e-05f, _14396)) + _14399);  // [sem: expr_sat]
                  } else {
                    _14407 = 1.0f;  // [sem: expr_sat]
                  }
                  _14409 = _cloudDensityVolumeInfo.x;
                  _14411 = ((uint)((int)((uint)((uint)(_14409)) + (uint)(-1))) > (uint)15);
                  if (!_14411) {
                    _14414 = ((_14166 & 32) != 0);
                    _14416 = 0.0f;
                    _14417 = 0;
                    while(true) {
                      if ((uint)_14417 < (uint)_14409) {
                        if (!((uint)(_14417 & 16) > (uint)15)) {
                          _14425 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[0].x;
                          _14426 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[1].x;
                          _14427 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[2].x;
                          _14429 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[0].y;
                          _14430 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[1].y;
                          _14431 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[2].y;
                          _14433 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[0].z;
                          _14434 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[1].z;
                          _14435 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[2].z;
                          _14437 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[0].w;
                          _14438 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[1].w;
                          _14439 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_14417]._relativeWorldToLocal)[2].w;
                          _14443 = mad(_14433, _11180, mad(_14429, _14185, (_14425 * _14184))) + _14437;
                          _14447 = mad(_14434, _11180, mad(_14430, _14185, (_14426 * _14184))) + _14438;
                          _14451 = mad(_14435, _11180, mad(_14431, _14185, (_14427 * _14184))) + _14439;
                          _14453 = abs(_14447);
                          _14459 = max((abs(_14443) + -0.5f), max((_14453 + -0.5f), (abs(_14451) + -0.5f)));
                          if (!(_14459 >= 0.0f)) {
                            _14463 = __3__37__0__0__g_cloudDensityVolumes[_14417]._shapeParameter.y;
                            _14466 = max((saturate(_14463) * 0.5f), 0.0001f);
                            _14469 = saturate((_14466 + _14459) / _14466);  // [sem: expr_sat]
                            _14474 = 1.0f - ((_14469 * _14469) * (3.0f - (_14469 * 2.0f)));
                            if (!(_14474 <= 0.0f)) {
                              bool __defer_14476_14502 = false;
                              if (!(_14414) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_14443 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_14447 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_14451 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_14417)) << 3))), 0))).x) > 0.5f)) {
                                __defer_14476_14502 = true;
                              } else {
                                _14846 = _14416;
                              }
                              if (__defer_14476_14502) {
                                _14503 = __3__37__0__0__g_cloudDensityVolumes[_14417]._shapeParameter.x;
                                _14504 = __3__37__0__0__g_cloudDensityVolumes[_14417]._shapeParameter.z;
                                _14505 = __3__37__0__0__g_cloudDensityVolumes[_14417]._shapeParameter.w;
                                _14507 = __3__37__0__0__g_cloudDensityVolumes[_14417]._macroNoiseParameter.x;
                                _14508 = __3__37__0__0__g_cloudDensityVolumes[_14417]._macroNoiseParameter.y;
                                _14509 = __3__37__0__0__g_cloudDensityVolumes[_14417]._macroNoiseParameter.z;
                                _14510 = __3__37__0__0__g_cloudDensityVolumes[_14417]._macroNoiseParameter.w;
                                _14512 = __3__37__0__0__g_cloudDensityVolumes[_14417]._detailNoiseParameter.x;
                                _14513 = __3__37__0__0__g_cloudDensityVolumes[_14417]._detailNoiseParameter.y;
                                _14514 = __3__37__0__0__g_cloudDensityVolumes[_14417]._detailNoiseParameter.z;
                                _14515 = __3__37__0__0__g_cloudDensityVolumes[_14417]._detailNoiseParameter.w;
                                _14517 = __3__37__0__0__g_cloudDensityVolumes[_14417]._modeParameter.x;
                                _14518 = __3__37__0__0__g_cloudDensityVolumes[_14417]._modeParameter.y;
                                _14520 = __3__37__0__0__g_cloudDensityVolumes[_14417]._vortexParameter.x;
                                _14521 = __3__37__0__0__g_cloudDensityVolumes[_14417]._vortexParameter.y;
                                _14522 = __3__37__0__0__g_cloudDensityVolumes[_14417]._vortexParameter.z;
                                _14523 = __3__37__0__0__g_cloudDensityVolumes[_14417]._vortexParameter.w;
                                _14525 = __3__37__0__0__g_cloudDensityVolumes[_14417]._spiralParameter.x;
                                _14526 = __3__37__0__0__g_cloudDensityVolumes[_14417]._spiralParameter.y;
                                _14527 = __3__37__0__0__g_cloudDensityVolumes[_14417]._spiralParameter.z;
                                _14528 = __3__37__0__0__g_cloudDensityVolumes[_14417]._spiralParameter.w;
                                _14530 = __3__37__0__0__g_cloudDensityVolumes[_14417]._animationParameter.x;
                                _14531 = __3__37__0__0__g_cloudDensityVolumes[_14417]._animationParameter.y;
                                _14532 = __3__37__0__0__g_cloudDensityVolumes[_14417]._animationParameter.z;
                                _14533 = __3__37__0__0__g_cloudDensityVolumes[_14417]._animationParameter.w;
                                _14535 = __3__37__0__0__g_cloudDensityVolumes[_14417]._flowParameter.x;
                                _14536 = __3__37__0__0__g_cloudDensityVolumes[_14417]._flowParameter.y;
                                _14537 = __3__37__0__0__g_cloudDensityVolumes[_14417]._flowParameter.z;
                                _14539 = __3__37__0__0__g_cloudDensityVolumes[_14417]._tornadoParameter.x;
                                _14540 = __3__37__0__0__g_cloudDensityVolumes[_14417]._tornadoParameter.y;
                                _14541 = __3__37__0__0__g_cloudDensityVolumes[_14417]._tornadoParameter.z;
                                _14542 = __3__37__0__0__g_cloudDensityVolumes[_14417]._tornadoParameter.w;
                                bool __defer_14502_14579 = false;
                                if (_14414) {
                                  __defer_14502_14579 = true;
                                } else {
                                  _14548 = (max(_14508, 0.0f) * 0.5f) + (max(_14505, 0.0001f) - _14504);
                                  if (_14517 == 1) {
                                    _14570 = (((_14548 + 1.001f) + max(_14530, 0.0f)) + (max(_14523, 0.0f) * 0.5f));
                                    _14571 = (1.0f / max(max(_14526, _14527), 0.0001f));
                                  } else {
                                    if (_14517 == 2) {
                                      _14570 = ((_14548 + 0.001f) + max(max(_14539, _14540), 0.0001f));
                                      _14571 = 0.0f;
                                    } else {
                                      _14570 = (_14548 + 1.001f);
                                      _14571 = 1.0f;
                                    }
                                  }
                                  _14572 = _14570 * 0.5f;
                                  _14573 = _14571 * _14447;
                                  if (_14572 > 0.0f) {
                                    if (dot(float3(_14443, _14573, _14451), float3(_14443, _14573, _14451)) < (_14572 * _14572)) {
                                      __defer_14502_14579 = true;
                                    } else {
                                      _14846 = _14416;
                                    }
                                  } else {
                                    _14846 = _14416;
                                  }
                                }
                                if (__defer_14502_14579) {
                                  _14581 = _time.x;
                                  _14586 = sqrt((_14451 * _14451) + (_14443 * _14443)) * 2.0f;
                                  _14590 = saturate(1.0f - (_14586 / max(_14521, 0.0001f)));  // [sem: expr_sat]
                                  _14591 = _14581 * _14533;
                                  _14592 = (_14517 == 1);
                                  _14593 = (_14517 == 2);
                                  bool __defer_14579_14703 = false;
                                  bool __defer_14579_14692 = false;
                                  if (_14592) {
                                    _14670 = exp2(log2(_14590) * max(_14528, 0.0001f));
                                    _14672 = max(_14527, 0.0001f);
                                    _14676 = _14447 / (((max(_14526, 0.0001f) - _14672) * _14670) + _14672);
                                    _14683 = (((_14590 * _14590) * _14520) * ((_14586 * _14522) + _14447)) - (_14590 * _14591);
                                    _14684 = sin(_14683);
                                    _14685 = cos(_14683);
                                    _14688 = (_14685 * _14443) - (_14684 * _14451);
                                    _14691 = (_14685 * _14451) + (_14684 * _14443);
                                    if (_14593) {
                                      _14693 = 0.0f;
                                      _14694 = 1.0f;
                                      _14695 = _14670;
                                      _14696 = _14590;
                                      _14697 = _14688;
                                      _14698 = _14676;
                                      _14699 = _14691;
                                      __defer_14579_14692 = true;
                                    } else {
                                      _14704 = _14670;
                                      _14705 = _14688;
                                      _14706 = _14676;
                                      _14707 = _14691;
                                      __defer_14579_14703 = true;
                                    }
                                  } else {
                                    if (_14593) {
                                      _14597 = saturate(_14447 + 0.5f);  // [sem: expr_sat]
                                      _14603 = max(_14539, 0.0001f);
                                      _14606 = ((max(_14540, 0.0001f) - _14603) * exp2(log2(_14597) * max(_14541, 0.0001f))) + _14603;
                                      _14608 = atan(_14451 / _14443);
                                      _14611 = (_14443 < 0.0f);
                                      _14612 = (_14443 == 0.0f);
                                      _14613 = (_14451 >= 0.0f);
                                      _14614 = (_14451 < 0.0f);
                                      _14624 = max(((float)((uint)((uint)(_14518)))), 1.0f);
                                      _14625 = _14597 * _14522;
                                      _14636 = _14606 * _14515;
                                      _14638 = max((_14606 - _14636), 0.0f);
                                      _14639 = _14586 - _14638;
                                      _14640 = _14638 * (acos(min(max(cos(((((_14625 * -6.2831855f) - _14591) + select(and(_14612, _14613), 1.5707964f, select(and(_14612, _14614), -1.5707964f, select(and(_14611, _14614), (_14608 + -3.1415927f), select(and(_14611, _14613), (_14608 + 3.1415927f), _14608))))) * _14624) + _14525), -1.0f), 1.0f)) / _14624);
                                      _14645 = _14586 - _14606;
                                      _14654 = saturate(1.0f - (_14586 / _14606));  // [sem: expr_sat]
                                      _14657 = ((_14654 + _14625) * _14520) - _14591;
                                      _14658 = sin(_14657);
                                      _14659 = cos(_14657);
                                      _14693 = ((saturate(_14523) * (((-0.0f - _14645) - _14636) + sqrt((_14639 * _14639) + (_14640 * _14640)))) + _14645);
                                      _14694 = _14606;
                                      _14695 = 0.0f;
                                      _14696 = _14654;
                                      _14697 = ((_14659 * _14443) - (_14658 * _14451));
                                      _14698 = _14447;
                                      _14699 = ((_14659 * _14451) + (_14658 * _14443));
                                      __defer_14579_14692 = true;
                                    } else {
                                      _14704 = 0.0f;
                                      _14705 = _14443;
                                      _14706 = _14447;
                                      _14707 = _14451;
                                      __defer_14579_14703 = true;
                                    }
                                  }
                                  if (__defer_14579_14692) {
                                    _14719 = _14694;
                                    _14720 = _14695;
                                    _14721 = _14696;
                                    _14722 = _14697;
                                    _14723 = _14698;
                                    _14724 = _14699;
                                    _14725 = max(_14693, ((_14453 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_14579_14703) {
                                    _14708 = _14705 * 2.0f;
                                    _14709 = _14706 * 2.0f;
                                    _14710 = _14707 * 2.0f;
                                    _14719 = 1.0f;
                                    _14720 = _14704;
                                    _14721 = _14590;
                                    _14722 = _14705;
                                    _14723 = _14706;
                                    _14724 = _14707;
                                    _14725 = (sqrt(((_14709 * _14709) + (_14708 * _14708)) + (_14710 * _14710)) + -1.0f);
                                  }
                                  if (_14508 > 0.0f) {
                                    _14728 = _14581 * _14531;
                                    _14732 = max(_14507, 0.0001f);
                                    _14750 = (_14725 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14728 * _14535) + _14509) + (_14732 * _14722)), (((_14728 * _14536) + _14510) + (_14732 * _14723)), (((_14728 * _14537) + _14514) + (_14732 * _14724))), 0.0f)).x) + -0.5f) * _14508));
                                  } else {
                                    _14750 = _14725;
                                  }
                                  if (and(_14592, (_14523 > 0.0f))) {
                                    _14755 = atan(_14451 / _14443);
                                    _14758 = (_14443 < 0.0f);
                                    _14759 = (_14443 == 0.0f);
                                    _14760 = (_14451 >= 0.0f);
                                    _14761 = (_14451 < 0.0f);
                                    _14783 = (_14750 - (((_14523 * 0.5f) * _14721) * cos(((((_14586 * _14522) - _14591) + select(and(_14759, _14760), 1.5707964f, select(and(_14759, _14761), -1.5707964f, select(and(_14758, _14761), (_14755 + -3.1415927f), select(and(_14758, _14760), (_14755 + 3.1415927f), _14755))))) * max(((float)((uint)((uint)(_14518)))), 1.0f)) + _14525)));
                                  } else {
                                    _14783 = _14750;
                                  }
                                  if (and(_14593, (_14542 > 0.0f))) {
                                    _14791 = max(_14783, ((_14719 * _14542) - _14586));
                                  } else {
                                    _14791 = _14783;
                                  }
                                  _14793 = max(_14505, 0.0001f);
                                  // [sem: expr_sat]
                                  _14799 = saturate((((_14504 - (_14720 * _14530)) + _14791) + _14793) / (_14793 * 2.0f));
                                  _14804 = 1.0f - ((_14799 * _14799) * (3.0f - (_14799 * 2.0f)));
                                  if (!or((_14804 >= 1.0f), or(or((_14183 == 1), (_14513 <= 0.0f)), (_14804 <= 0.0f)))) {
                                    _14813 = _14581 * _14532;
                                    _14817 = max(_14512, 0.0001f);
                                    // [sem: expr_sat]
                                    _14841 = saturate(_14804 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14813 * _14535) + _14509) + (_14817 * _14722)), (((_14813 * _14536) + _14510) + (_14817 * _14723)), (((_14813 * _14537) + _14514) + (_14817 * _14724))), 0.0f)).x) * _14513) * saturate(1.0f - abs((_14804 * 2.0f) + -1.0f))));
                                  } else {
                                    _14841 = _14804;  // [sem: expr_sat]
                                  }
                                  _14846 = (((_14474 * _14503) * _14841) + _14416);
                                }
                              }
                            } else {
                              _14846 = _14416;
                            }
                          } else {
                            _14846 = _14416;
                          }
                        } else {
                          _14846 = _14416;
                        }
                        _14847 = (int)(_14417) + (int)(1);
                        if ((uint)_14847 < (uint)16) {
                          _14416 = _14846;
                          _14417 = _14847;
                          continue;
                        } else {
                          _14850 = _14846;
                        }
                      } else {
                        _14850 = _14416;
                      }
                      break;
                      break;
                    }
                    _14853 = saturate(_14850);  // [sem: _14850_sat]
                  } else {
                    _14853 = 0.0f;  // [sem: _14850_sat]
                  }
                  _14856 = _11180 + -50.0f;
                  _14857 = _11178 - _13432;
                  _14858 = _14856 - _13433;
                  _14862 = sqrt((_14857 * _14857) + (_14858 * _14858));
                  _14867 = _13441 - (max(((_14862 * _14862) + -400000.0f), 0.0f) * 1e-06f);
                  _14874 = ((sqrt(((_14856 * _14856) + _11828) + _14209) - _13428) - _14867) / _13449;
                  if (!or((_14874 < 0.0f), (_14874 > 1.0f))) {
                    _14880 = _cloudBaseDensity;
                    _14886 = _cloudSeed;
                    _14888 = _time.x;
                    _14889 = _cloudFlow;
                    _14890 = _cloudScrollMultiplier;
                    _14894 = (((_14890 * 0.001f) * _14889) * _14888) + _14886;
                    _14895 = _14185 - _14867;
                    _14896 = _14204 * _11178;
                    _14898 = _14204 * _14856;
                    _14899 = (_14895 * _14204) - _14894;
                    _14900 = _cloudScroll.x;
                    _14901 = _cloudScroll.y;
                    _14902 = _14203 * -0.0019999999f;
                    _14903 = _14902 * _14900;
                    _14904 = _14902 * _14901;
                    _14911 = _14204 * _14900;
                    _14912 = _14204 * _14901;
                    _14915 = (_14911 * -0.9863413f) - (_14912 * 0.3600427f);
                    _14918 = (_14911 * 0.3600427f) - (_14912 * 0.9863413f);
                    _14932 = 1.0f - sqrt(saturate((1.0f - _14874) * 1.4285715f));
                    _14934 = saturate(_14874 * 10.0f);  // [sem: expr_sat]
                    _14938 = max((_14932 * 0.5f), ((_14932 * _14932) * _14932));
                    _14939 = _14206 + 1.0f;
                    _14941 = (_14179.x + -1.55f) + (saturate((_14880 * 0.5f) + 0.175f) * 3.0f);
                    _14951 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14896 * 0.7f) + 0.37f) + _14915), (_14899 + 0.29f), (((_14898 * 0.7f) + 0.71f) + _14918)), 0.0f)).x) + -0.5f) + (_14941 / _14939)) * ((_14205 * 12.857142f) + 1.2857143f)) - _14938) * _14934;
                    _14958 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_14903 + _14896), _14899, (_14904 + _14898)), 0.0f)).x) + -0.5f) * _14939) + _14941) - _14938) * _14934;
                    if (!and((_14951 <= 0.0f), (_14958 <= 0.0f))) {
                      _14963 = _14201 * _11178;
                      _14965 = _14201 * _14856;
                      _14966 = _14201 / _14204;
                      _14971 = (_14895 * _14201) - (_14966 * _14894);
                      _14980 = saturate(max((_14862 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _14982 = 1.884f - (_14980 * 1.413f);
                      _14983 = _14982 * _14201;
                      _14984 = _14983 * _11178;
                      _14986 = _14983 * _14856;
                      _14990 = -1.2355001f - (_14980 * 0.7065f);
                      _14991 = _14911 * _14990;
                      _14992 = _14912 * _14990;
                      _15000 = (_14983 * _14895) - ((_14894 * 4.355f) * _14966);
                      _15007 = (saturate(_14874 * 4.0f) * 0.8f) + 0.2f;
                      _15008 = _14915 * 1.4285715f;
                      _15009 = _14918 * 1.4285715f;
                      [branch]
                      if (_14951 > 0.0f) {
                        _15032 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14966 * _15008) + _14963), _14971, ((_14966 * _15009) + _14965)), 0.0f)).x)) * _15007) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14991 + (_14982 * _15008)) * _14966) + _14984), _15000, (((_14992 + (_14982 * _15009)) * _14966) + _14986)), 0.0f)).x));
                      } else {
                        _15032 = 0.0f;
                      }
                      _15035 = ((_14980 * 0.4f) + 0.1f) * _14202;
                      _15036 = _15032 * _15035;
                      _15043 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_14991 + (_14982 * _14903)) * _14966) + _14984), _15000, (((_14992 + (_14982 * _14904)) * _14966) + _14986)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_14966 * _14903) + _14963), _14971, ((_14966 * _14904) + _14965)), 0.0f)).x))) * _15035) * _15007;
                      _15054 = ((1.0f - ((1.0f - saturate((_14958 - _15043) / (1.0f - _15043))) * (1.0f - saturate((_14951 - _15036) / (1.0f - _15036))))) * _14198);
                    } else {
                      _15054 = 0.0f;
                    }
                  } else {
                    _15054 = 0.0f;
                  }
                  if (_14397) {
                    _15056 = _cloudNear;
                    _15064 = saturate(((_14862 * (1.0f - _15056)) / max(1e-05f, _14396)) + _15056);  // [sem: expr_sat]
                  } else {
                    _15064 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_14411) {
                    _15068 = ((_14166 & 32) != 0);
                    _15070 = 0.0f;
                    _15071 = 0;
                    while(true) {
                      if ((uint)_15071 < (uint)_14409) {
                        if (!((uint)(_15071 & 16) > (uint)15)) {
                          _15079 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[0].x;
                          _15080 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[1].x;
                          _15081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[2].x;
                          _15083 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[0].y;
                          _15084 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[1].y;
                          _15085 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[2].y;
                          _15087 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[0].z;
                          _15088 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[1].z;
                          _15089 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[2].z;
                          _15091 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[0].w;
                          _15092 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[1].w;
                          _15093 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_15071]._relativeWorldToLocal)[2].w;
                          _15097 = mad(_15087, _14856, mad(_15083, _14185, (_15079 * _11178))) + _15091;
                          _15101 = mad(_15088, _14856, mad(_15084, _14185, (_15080 * _11178))) + _15092;
                          _15105 = mad(_15089, _14856, mad(_15085, _14185, (_15081 * _11178))) + _15093;
                          _15107 = abs(_15101);
                          _15113 = max((abs(_15097) + -0.5f), max((_15107 + -0.5f), (abs(_15105) + -0.5f)));
                          if (!(_15113 >= 0.0f)) {
                            _15117 = __3__37__0__0__g_cloudDensityVolumes[_15071]._shapeParameter.y;
                            _15120 = max((saturate(_15117) * 0.5f), 0.0001f);
                            _15123 = saturate((_15120 + _15113) / _15120);  // [sem: expr_sat]
                            _15128 = 1.0f - ((_15123 * _15123) * (3.0f - (_15123 * 2.0f)));
                            if (!(_15128 <= 0.0f)) {
                              bool __defer_15130_15156 = false;
                              if (!(_15068) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_15097 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_15101 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_15105 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_15071)) << 3))), 0))).x) > 0.5f)) {
                                __defer_15130_15156 = true;
                              } else {
                                _15500 = _15070;
                              }
                              if (__defer_15130_15156) {
                                _15157 = __3__37__0__0__g_cloudDensityVolumes[_15071]._shapeParameter.x;
                                _15158 = __3__37__0__0__g_cloudDensityVolumes[_15071]._shapeParameter.z;
                                _15159 = __3__37__0__0__g_cloudDensityVolumes[_15071]._shapeParameter.w;
                                _15161 = __3__37__0__0__g_cloudDensityVolumes[_15071]._macroNoiseParameter.x;
                                _15162 = __3__37__0__0__g_cloudDensityVolumes[_15071]._macroNoiseParameter.y;
                                _15163 = __3__37__0__0__g_cloudDensityVolumes[_15071]._macroNoiseParameter.z;
                                _15164 = __3__37__0__0__g_cloudDensityVolumes[_15071]._macroNoiseParameter.w;
                                _15166 = __3__37__0__0__g_cloudDensityVolumes[_15071]._detailNoiseParameter.x;
                                _15167 = __3__37__0__0__g_cloudDensityVolumes[_15071]._detailNoiseParameter.y;
                                _15168 = __3__37__0__0__g_cloudDensityVolumes[_15071]._detailNoiseParameter.z;
                                _15169 = __3__37__0__0__g_cloudDensityVolumes[_15071]._detailNoiseParameter.w;
                                _15171 = __3__37__0__0__g_cloudDensityVolumes[_15071]._modeParameter.x;
                                _15172 = __3__37__0__0__g_cloudDensityVolumes[_15071]._modeParameter.y;
                                _15174 = __3__37__0__0__g_cloudDensityVolumes[_15071]._vortexParameter.x;
                                _15175 = __3__37__0__0__g_cloudDensityVolumes[_15071]._vortexParameter.y;
                                _15176 = __3__37__0__0__g_cloudDensityVolumes[_15071]._vortexParameter.z;
                                _15177 = __3__37__0__0__g_cloudDensityVolumes[_15071]._vortexParameter.w;
                                _15179 = __3__37__0__0__g_cloudDensityVolumes[_15071]._spiralParameter.x;
                                _15180 = __3__37__0__0__g_cloudDensityVolumes[_15071]._spiralParameter.y;
                                _15181 = __3__37__0__0__g_cloudDensityVolumes[_15071]._spiralParameter.z;
                                _15182 = __3__37__0__0__g_cloudDensityVolumes[_15071]._spiralParameter.w;
                                _15184 = __3__37__0__0__g_cloudDensityVolumes[_15071]._animationParameter.x;
                                _15185 = __3__37__0__0__g_cloudDensityVolumes[_15071]._animationParameter.y;
                                _15186 = __3__37__0__0__g_cloudDensityVolumes[_15071]._animationParameter.z;
                                _15187 = __3__37__0__0__g_cloudDensityVolumes[_15071]._animationParameter.w;
                                _15189 = __3__37__0__0__g_cloudDensityVolumes[_15071]._flowParameter.x;
                                _15190 = __3__37__0__0__g_cloudDensityVolumes[_15071]._flowParameter.y;
                                _15191 = __3__37__0__0__g_cloudDensityVolumes[_15071]._flowParameter.z;
                                _15193 = __3__37__0__0__g_cloudDensityVolumes[_15071]._tornadoParameter.x;
                                _15194 = __3__37__0__0__g_cloudDensityVolumes[_15071]._tornadoParameter.y;
                                _15195 = __3__37__0__0__g_cloudDensityVolumes[_15071]._tornadoParameter.z;
                                _15196 = __3__37__0__0__g_cloudDensityVolumes[_15071]._tornadoParameter.w;
                                bool __defer_15156_15233 = false;
                                if (_15068) {
                                  __defer_15156_15233 = true;
                                } else {
                                  _15202 = (max(_15162, 0.0f) * 0.5f) + (max(_15159, 0.0001f) - _15158);
                                  if (_15171 == 1) {
                                    _15224 = (((_15202 + 1.001f) + max(_15184, 0.0f)) + (max(_15177, 0.0f) * 0.5f));
                                    _15225 = (1.0f / max(max(_15180, _15181), 0.0001f));
                                  } else {
                                    if (_15171 == 2) {
                                      _15224 = ((_15202 + 0.001f) + max(max(_15193, _15194), 0.0001f));
                                      _15225 = 0.0f;
                                    } else {
                                      _15224 = (_15202 + 1.001f);
                                      _15225 = 1.0f;
                                    }
                                  }
                                  _15226 = _15224 * 0.5f;
                                  _15227 = _15225 * _15101;
                                  if (_15226 > 0.0f) {
                                    if (dot(float3(_15097, _15227, _15105), float3(_15097, _15227, _15105)) < (_15226 * _15226)) {
                                      __defer_15156_15233 = true;
                                    } else {
                                      _15500 = _15070;
                                    }
                                  } else {
                                    _15500 = _15070;
                                  }
                                }
                                if (__defer_15156_15233) {
                                  _15235 = _time.x;
                                  _15240 = sqrt((_15105 * _15105) + (_15097 * _15097)) * 2.0f;
                                  _15244 = saturate(1.0f - (_15240 / max(_15175, 0.0001f)));  // [sem: expr_sat]
                                  _15245 = _15235 * _15187;
                                  _15246 = (_15171 == 1);
                                  _15247 = (_15171 == 2);
                                  bool __defer_15233_15357 = false;
                                  bool __defer_15233_15346 = false;
                                  if (_15246) {
                                    _15324 = exp2(log2(_15244) * max(_15182, 0.0001f));
                                    _15326 = max(_15181, 0.0001f);
                                    _15330 = _15101 / (((max(_15180, 0.0001f) - _15326) * _15324) + _15326);
                                    _15337 = (((_15244 * _15244) * _15174) * ((_15240 * _15176) + _15101)) - (_15244 * _15245);
                                    _15338 = sin(_15337);
                                    _15339 = cos(_15337);
                                    _15342 = (_15339 * _15097) - (_15338 * _15105);
                                    _15345 = (_15339 * _15105) + (_15338 * _15097);
                                    if (_15247) {
                                      _15347 = 0.0f;
                                      _15348 = 1.0f;
                                      _15349 = _15324;
                                      _15350 = _15244;
                                      _15351 = _15342;
                                      _15352 = _15330;
                                      _15353 = _15345;
                                      __defer_15233_15346 = true;
                                    } else {
                                      _15358 = _15324;
                                      _15359 = _15342;
                                      _15360 = _15330;
                                      _15361 = _15345;
                                      __defer_15233_15357 = true;
                                    }
                                  } else {
                                    if (_15247) {
                                      _15251 = saturate(_15101 + 0.5f);  // [sem: expr_sat]
                                      _15257 = max(_15193, 0.0001f);
                                      _15260 = ((max(_15194, 0.0001f) - _15257) * exp2(log2(_15251) * max(_15195, 0.0001f))) + _15257;
                                      _15262 = atan(_15105 / _15097);
                                      _15265 = (_15097 < 0.0f);
                                      _15266 = (_15097 == 0.0f);
                                      _15267 = (_15105 >= 0.0f);
                                      _15268 = (_15105 < 0.0f);
                                      _15278 = max(((float)((uint)((uint)(_15172)))), 1.0f);
                                      _15279 = _15251 * _15176;
                                      _15290 = _15260 * _15169;
                                      _15292 = max((_15260 - _15290), 0.0f);
                                      _15293 = _15240 - _15292;
                                      _15294 = _15292 * (acos(min(max(cos(((((_15279 * -6.2831855f) - _15245) + select(and(_15266, _15267), 1.5707964f, select(and(_15266, _15268), -1.5707964f, select(and(_15265, _15268), (_15262 + -3.1415927f), select(and(_15265, _15267), (_15262 + 3.1415927f), _15262))))) * _15278) + _15179), -1.0f), 1.0f)) / _15278);
                                      _15299 = _15240 - _15260;
                                      _15308 = saturate(1.0f - (_15240 / _15260));  // [sem: expr_sat]
                                      _15311 = ((_15308 + _15279) * _15174) - _15245;
                                      _15312 = sin(_15311);
                                      _15313 = cos(_15311);
                                      _15347 = ((saturate(_15177) * (((-0.0f - _15299) - _15290) + sqrt((_15293 * _15293) + (_15294 * _15294)))) + _15299);
                                      _15348 = _15260;
                                      _15349 = 0.0f;
                                      _15350 = _15308;
                                      _15351 = ((_15313 * _15097) - (_15312 * _15105));
                                      _15352 = _15101;
                                      _15353 = ((_15313 * _15105) + (_15312 * _15097));
                                      __defer_15233_15346 = true;
                                    } else {
                                      _15358 = 0.0f;
                                      _15359 = _15097;
                                      _15360 = _15101;
                                      _15361 = _15105;
                                      __defer_15233_15357 = true;
                                    }
                                  }
                                  if (__defer_15233_15346) {
                                    _15373 = _15348;
                                    _15374 = _15349;
                                    _15375 = _15350;
                                    _15376 = _15351;
                                    _15377 = _15352;
                                    _15378 = _15353;
                                    _15379 = max(_15347, ((_15107 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_15233_15357) {
                                    _15362 = _15359 * 2.0f;
                                    _15363 = _15360 * 2.0f;
                                    _15364 = _15361 * 2.0f;
                                    _15373 = 1.0f;
                                    _15374 = _15358;
                                    _15375 = _15244;
                                    _15376 = _15359;
                                    _15377 = _15360;
                                    _15378 = _15361;
                                    _15379 = (sqrt(((_15363 * _15363) + (_15362 * _15362)) + (_15364 * _15364)) + -1.0f);
                                  }
                                  if (_15162 > 0.0f) {
                                    _15382 = _15235 * _15185;
                                    _15386 = max(_15161, 0.0001f);
                                    _15404 = (_15379 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15382 * _15189) + _15163) + (_15386 * _15376)), (((_15382 * _15190) + _15164) + (_15386 * _15377)), (((_15382 * _15191) + _15168) + (_15386 * _15378))), 0.0f)).x) + -0.5f) * _15162));
                                  } else {
                                    _15404 = _15379;
                                  }
                                  if (and(_15246, (_15177 > 0.0f))) {
                                    _15409 = atan(_15105 / _15097);
                                    _15412 = (_15097 < 0.0f);
                                    _15413 = (_15097 == 0.0f);
                                    _15414 = (_15105 >= 0.0f);
                                    _15415 = (_15105 < 0.0f);
                                    _15437 = (_15404 - (((_15177 * 0.5f) * _15375) * cos(((((_15240 * _15176) - _15245) + select(and(_15413, _15414), 1.5707964f, select(and(_15413, _15415), -1.5707964f, select(and(_15412, _15415), (_15409 + -3.1415927f), select(and(_15412, _15414), (_15409 + 3.1415927f), _15409))))) * max(((float)((uint)((uint)(_15172)))), 1.0f)) + _15179)));
                                  } else {
                                    _15437 = _15404;
                                  }
                                  if (and(_15247, (_15196 > 0.0f))) {
                                    _15445 = max(_15437, ((_15373 * _15196) - _15240));
                                  } else {
                                    _15445 = _15437;
                                  }
                                  _15447 = max(_15159, 0.0001f);
                                  // [sem: expr_sat]
                                  _15453 = saturate((((_15158 - (_15374 * _15184)) + _15445) + _15447) / (_15447 * 2.0f));
                                  _15458 = 1.0f - ((_15453 * _15453) * (3.0f - (_15453 * 2.0f)));
                                  if (!or((_15458 >= 1.0f), or(or((_14183 == 1), (_15167 <= 0.0f)), (_15458 <= 0.0f)))) {
                                    _15467 = _15235 * _15186;
                                    _15471 = max(_15166, 0.0001f);
                                    // [sem: expr_sat]
                                    _15495 = saturate(_15458 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_15467 * _15189) + _15163) + (_15471 * _15376)), (((_15467 * _15190) + _15164) + (_15471 * _15377)), (((_15467 * _15191) + _15168) + (_15471 * _15378))), 0.0f)).x) * _15167) * saturate(1.0f - abs((_15458 * 2.0f) + -1.0f))));
                                  } else {
                                    _15495 = _15458;  // [sem: expr_sat]
                                  }
                                  _15500 = (((_15128 * _15157) * _15495) + _15070);
                                }
                              }
                            } else {
                              _15500 = _15070;
                            }
                          } else {
                            _15500 = _15070;
                          }
                        } else {
                          _15500 = _15070;
                        }
                        _15501 = (int)(_15071) + (int)(1);
                        if ((uint)_15501 < (uint)16) {
                          _15070 = _15500;
                          _15071 = _15501;
                          continue;
                        } else {
                          _15504 = _15500;
                        }
                      } else {
                        _15504 = _15070;
                      }
                      break;
                      break;
                    }
                    _15507 = saturate(_15504);  // [sem: _15504_sat]
                  } else {
                    _15507 = 0.0f;  // [sem: _15504_sat]
                  }
                  _15514 = max(_13062, (_14162 * _14160));
                  _15515 = ((_14162 * 20.0f) * (saturate(_15507 + (_15064 * _15054)) + saturate(_14853 + (_14407 * _14395))));
                } else {
                  _13083 = 0.0f;
                  _13084 = 0.0f;
                  _13085 = 0;
                  while(true) {
                    if ((uint)_13085 < (uint)_11371) {
                      if (!((((int)((uint)(1) << _13085)) & _11209) == 0)) {
                        _13094 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[0].x;
                        _13095 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[1].x;
                        _13096 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[2].x;
                        _13098 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[0].y;
                        _13099 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[1].y;
                        _13100 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[2].y;
                        _13102 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[0].z;
                        _13103 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[1].z;
                        _13104 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[2].z;
                        _13106 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[0].w;
                        _13107 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[1].w;
                        _13108 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_13085]._relativeWorldToLocal)[2].w;
                        _13112 = mad(_13102, _11180, mad(_13098, _11179, (_13094 * _11178))) + _13106;
                        _13116 = mad(_13103, _11180, mad(_13099, _11179, (_13095 * _11178))) + _13107;
                        _13120 = mad(_13104, _11180, mad(_13100, _11179, (_13096 * _11178))) + _13108;
                        if (!or(or((abs(_13112) >= 0.5f), (abs(_13116) >= 0.5f)), (abs(_13120) >= 0.5f))) {
                          // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                          _13144 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_13112 + 0.5f), 0.03125f), 0.96875f), min(max((_13116 + 0.5f), 0.03125f), 0.96875f), ((min(max((_13120 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_13085))))) * 0.0625f)), 0.0f);
                          _13150 = max(_13083, _13144.x);
                          _13151 = max(_13084, _13144.y);
                        } else {
                          _13150 = _13083;
                          _13151 = _13084;
                        }
                      } else {
                        _13150 = _13083;
                        _13151 = _13084;
                      }
                      _13152 = (int)(_13085) + (int)(1);
                      if ((uint)_13152 < (uint)16) {
                        _13083 = _13150;
                        _13084 = _13151;
                        _13085 = _13152;
                        continue;
                      } else {
                        _13155 = _13150;
                        _13156 = _13151;
                      }
                    } else {
                      _13155 = _13083;
                      _13156 = _13084;
                    }
                    break;
                    break;
                  }
                  _13165 = max(_13043, 1e-20f);
                  _15514 = max(_13062, ((log2(max((1.0f - _13155), 0.0019607844f)) * -1.3862944f) / _13165));
                  _15515 = ((log2(max((1.0f - _13156), 0.0019607844f)) * -1.3862944f) / _13165);
                }
              } else {
                _15514 = _13062;
                _15515 = _13066;
              }
            }
            _15516 = dot(float3(_11834, _11835, _11836), float3(_11952, _11953, _11954));
            _15517 = _atmosphereThickness;
            _15520 = min(max(_11955, 16.0f), (_15517 + -16.0f));
            _15528 = max(_15520, 0.0f);
            _15530 = _earthRadius;
            _15537 = (-0.0f - sqrt(((_15530 * 2.0f) + _15528) * _15528)) / (_15530 + _15528);
            if (_15516 > _15537) {
              _15560 = ((exp2(log2(saturate((_15516 - _15537) / (1.0f - _15537))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _15560 = ((exp2(log2(saturate((_15537 - _15516) / (_15537 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _15562 = (exp2(log2(saturate((_15520 + -16.0f) / (_15517 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _15565 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_15562, _15560), 0.0f);
            _15568 = dot(float3(_11834, _11835, _11836), float3(_11948, _11949, _11950));
            if (_15568 > _15537) {
              _15591 = ((exp2(log2(saturate((_15568 - _15537) / (1.0f - _15537))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _15591 = ((exp2(log2(saturate((_15537 - _15568) / (_15537 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _15592 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_15562, _15591), 0.0f);
            _15596 = _volumeFogScatterColor.x;
            _15597 = _volumeFogScatterColor.y;
            _15598 = _volumeFogScatterColor.z;
            _15602 = (_12986 > 0.0f);
            if (_15602) {
              _15604 = 1.0f - _12986;
              _15615 = (((_15596 + -1.0f) * _15604) + _12982);
              _15616 = (((_15597 + -1.0f) * _15604) + _12983);
              _15617 = (((_15598 + -1.0f) * _15604) + _12984);
            } else {
              _15615 = (_15596 * _12982);
              _15616 = (_15597 * _12983);
              _15617 = (_15598 * _12984);
            }
            _15618 = _12670 * saturate((1.0f - saturate(_11171 / _10783)) * 10.0f);
            if (_15618 > 1e-06f) {
              _15624 = max(_15618, 1e-06f);
              _15629 = ((_15618 * _12667) / _15624);
              _15630 = ((_15618 * _12668) / _15624);
              _15631 = ((_15618 * _12669) / _15624);
            } else {
              _15629 = 1.0f;
              _15630 = 1.0f;
              _15631 = 1.0f;
            }
            if (_15602) {
              _15633 = 1.0f - _12986;
              _15644 = (((_15629 + -1.0f) * _15633) + _12982);
              _15645 = (((_15630 + -1.0f) * _15633) + _12983);
              _15646 = (((_15631 + -1.0f) * _15633) + _12984);
            } else {
              _15644 = _15629;
              _15645 = _15630;
              _15646 = _15631;
            }
            _15651 = _11174 * 0.5f;
            _15656 = ((_11965 + _11154) * _15651) + _11140;
            _15657 = ((_11966 + _11153) * _15651) + _11139;
            _15658 = ((_15618 + _11152) * _15651) + _11138;
            _15659 = ((_12993 + _11151) * _15651) + _11137;
            _15660 = _15659 + _15658;
            _15661 = _15565.x + _15656;
            _15665 = _rayleighScatteringColor;
            _15668 = (float)((uint)((uint)(((uint)((uint)(_15665)) >> 16) & 255)));
            _15671 = (float)((uint)((uint)(((uint)((uint)(_15665)) >> 8) & 255)));
            _15673 = (float)((uint)((uint)(_15665 & 255)));
            _15677 = _mieAerosolDensity;
            _15678 = _mieAerosolAbsorption;
            _15680 = _15677 * 2e-05f;
            _15681 = _15680 * (_15678 + 1.0f);
            _15682 = _15681 * (_15565.y + _15657);
            _15684 = _ozoneRatio;
            _15689 = _cloudScatteringCoefficient;
            _15690 = _distanceScale;
            _15691 = _15689 / _15690;
            _15692 = _15691 * (_15514 + _15660);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15693 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_15684 * SKY_OZONE_1);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15694 = _15693 * _15661;
            _15695 = _15692 + _15682;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15697 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_15684 * SKY_OZONE_2);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15698 = _15697 * _15661;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _15700 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_15684 * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _15701 = _15700 * _15661;
            _15706 = exp2((_15694 + _15695) * -1.442695f);
            _15707 = exp2((_15698 + _15695) * -1.442695f);
            _15708 = exp2((_15701 + _15695) * -1.442695f);
            _15724 = _15691 * _15690;
            _15731 = exp2(log2(1.0f - exp2((_15724 * -14.42695f) * _15618)) * 1.25f);
            _15735 = 1.0f - exp2((_15724 * -288.539f) * _12993);
            _15737 = _11965 * 1.9607843e-07f;
            _15738 = (_10671 * 0.059683103f) * _15737;
            _15742 = _15618 * 64.0f;
            _15744 = _15731 * (_15742 * _10681);
            _15750 = _15735 * ((_10699 * 2.0f) * _12993);
            _15764 = (_15691 * (_15515 + _15660)) + (_15681 * _15657);
            _15773 = exp2(((_15693 * _15656) + _15764) * -1.442695f);
            _15774 = exp2(((_15697 * _15656) + _15764) * -1.442695f);
            _15775 = exp2(((_15700 * _15656) + _15764) * -1.442695f);
            _15788 = ((_15774 * 0.33951f) + (_15773 * 0.61312f)) + (_15775 * 0.04737f);
            _15789 = ((_15774 * 0.91636f) + (_15773 * 0.0702f)) + (_15775 * 0.01345f);
            _15790 = ((_15774 * 0.10958f) + (_15773 * 0.02062f)) + (_15775 * 0.8698f);
            _15791 = _15668 * _15737;
            _15792 = _15671 * _15737;
            _15793 = _15673 * _15737;
            _15803 = _15691 * ((_15644 * _12993) + (_15629 * _15618));
            _15804 = _15691 * ((_15645 * _12993) + (_15630 * _15618));
            _15805 = _15691 * ((_15646 * _12993) + (_15631 * _15618));
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix instead of collapsing each output row onto its own
            //              channel, the single-scatter term against the view transmittance triple
            //              (_15706/_15707/_15708) and the multi-scatter gather against the sun
            //              transmittance triple (_15773/_15774/_15775), with the per-wavelength gather
            //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
            //              share of the gather carry display-referred colour and keep the vanilla
            //              matrix, as does transmittance. Each Off arm is the complete native
            //              expression.
            _15812 = SPECTRAL_SKY_AMBIENT
              ? (((_15691 * ((_15744 * _15629) + (_15750 * _15615))) * SKY_VAN_DOT(0, _15706, _15707, _15708)) + SKY_RAY_INSCATTER(0, _15706, _15707, _15708, _15668, _15671, _15673, _15738) + SKY_RAY_INSCATTER(0, _15773, _15774, _15775, (_15668 * _11941), (_15671 * _11942), (_15673 * _11943), _15737) + ((_15803 * _11941) * _15788)) * _11174
              : (((_15788 * (_15803 + _15791)) * _11941) + ((((_15707 * 0.33951f) + (_15706 * 0.61312f)) + (_15708 * 0.04737f)) * ((_15668 * _15738) + (_15691 * ((_15744 * _15629) + (_15750 * _15615)))))) * _11174;
            _15819 = SPECTRAL_SKY_AMBIENT
              ? (((_15691 * ((_15744 * _15630) + (_15750 * _15616))) * SKY_VAN_DOT(1, _15706, _15707, _15708)) + SKY_RAY_INSCATTER(1, _15706, _15707, _15708, _15668, _15671, _15673, _15738) + SKY_RAY_INSCATTER(1, _15773, _15774, _15775, (_15668 * _11941), (_15671 * _11942), (_15673 * _11943), _15737) + ((_15804 * _11942) * _15789)) * _11174
              : (((_15789 * (_15804 + _15792)) * _11942) + ((((_15707 * 0.91636f) + (_15706 * 0.0702f)) + (_15708 * 0.01345f)) * ((_15671 * _15738) + (_15691 * ((_15744 * _15630) + (_15750 * _15616)))))) * _11174;
            _15826 = SPECTRAL_SKY_AMBIENT
              ? (((_15691 * ((_15744 * _15631) + (_15750 * _15617))) * SKY_VAN_DOT(2, _15706, _15707, _15708)) + SKY_RAY_INSCATTER(2, _15706, _15707, _15708, _15668, _15671, _15673, _15738) + SKY_RAY_INSCATTER(2, _15773, _15774, _15775, (_15668 * _11941), (_15671 * _11942), (_15673 * _11943), _15737) + ((_15805 * _11943) * _15790)) * _11174
              : (((_15790 * (_15805 + _15793)) * _11943) + ((((_15707 * 0.10958f) + (_15706 * 0.02062f)) + (_15708 * 0.8698f)) * ((_15691 * ((_15744 * _15631) + (_15750 * _15617))) + (_15673 * _15738)))) * _11174;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            _15827 = _15592.x + _15656;
            _15829 = _15681 * (_15592.y + _15657);
            _15830 = _15693 * _15827;
            _15831 = _15692 + _15829;
            _15833 = _15697 * _15827;
            _15835 = _15700 * _15827;
            _15840 = exp2((_15830 + _15831) * -1.442695f);
            _15841 = exp2((_15833 + _15831) * -1.442695f);
            _15842 = exp2((_15835 + _15831) * -1.442695f);
            _15859 = (_10766 * 0.059683103f) * _15737;
            _15863 = _miePhaseConst;
            _15864 = _15863 * _15863;
            _15878 = _mieScatterColor.x;
            _15879 = _mieScatterColor.y;
            _15880 = _mieScatterColor.z;
            _15881 = _11966 * _15680;
            _15884 = ((_15881 * 0.07957747f) * (((1.0f - _15864) * 3.0f) / ((_15864 + 2.0f) * 2.0f))) * (_10766 / exp2(log2((_15864 + 1.0f) - (_15863 * _10767)) * 1.5f));
            _15889 = _15731 * (_15742 * _10774);
            _15895 = _15735 * ((_10782 * 2.0f) * _12993);
            // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
            // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
            //              the spectral matrix, the single-scatter term against the moon transmittance
            //              triple (_15840/_15841/_15842) and the multi-scatter gather against the sun
            //              transmittance triple (_15773/_15774/_15775) the game mixes it with, with the
            //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
            //              the cloud/fog share of the gather keep the vanilla matrix, as does
            //              transmittance. Each Off arm is the complete native expression.
            _15917 = SPECTRAL_SKY_AMBIENT
              ? ((((_15788 * ((_15878 * _15881) + _15803)) * _11944) + (((_15691 * ((_15889 * _15629) + (_15895 * _12982))) + (_15884 * _15878)) * SKY_VAN_DOT(0, _15840, _15841, _15842)) + SKY_RAY_INSCATTER(0, _15840, _15841, _15842, _15668, _15671, _15673, _15859) + SKY_RAY_INSCATTER(0, _15773, _15774, _15775, (_15668 * _11944), (_15671 * _11945), (_15673 * _11946), _15737)) * _11174) + _11146
              : ((((_15788 * (((_15878 * _15881) + _15791) + _15803)) * _11944) + ((((_15668 * _15859) + (_15691 * ((_15889 * _15629) + (_15895 * _12982)))) + (_15884 * _15878)) * (((_15841 * 0.33951f) + (_15840 * 0.61312f)) + (_15842 * 0.04737f)))) * _11174) + _11146;
            _15927 = SPECTRAL_SKY_AMBIENT
              ? ((((_15789 * ((_15879 * _15881) + _15804)) * _11945) + (((_15691 * ((_15889 * _15630) + (_15895 * _12983))) + (_15884 * _15879)) * SKY_VAN_DOT(1, _15840, _15841, _15842)) + SKY_RAY_INSCATTER(1, _15840, _15841, _15842, _15668, _15671, _15673, _15859) + SKY_RAY_INSCATTER(1, _15773, _15774, _15775, (_15668 * _11944), (_15671 * _11945), (_15673 * _11946), _15737)) * _11174) + _11145
              : ((((_15789 * (((_15879 * _15881) + _15792) + _15804)) * _11945) + ((((_15671 * _15859) + (_15691 * ((_15889 * _15630) + (_15895 * _12983)))) + (_15884 * _15879)) * (((_15841 * 0.91636f) + (_15840 * 0.0702f)) + (_15842 * 0.01345f)))) * _11174) + _11145;
            _15937 = SPECTRAL_SKY_AMBIENT
              ? ((((_15790 * ((_15880 * _15881) + _15805)) * _11946) + (((_15691 * ((_15889 * _15631) + (_15895 * _12984))) + (_15884 * _15880)) * SKY_VAN_DOT(2, _15840, _15841, _15842)) + SKY_RAY_INSCATTER(2, _15840, _15841, _15842, _15668, _15671, _15673, _15859) + SKY_RAY_INSCATTER(2, _15773, _15774, _15775, (_15668 * _11944), (_15671 * _11945), (_15673 * _11946), _15737)) * _11174) + _11144
              : ((((_15790 * (((_15880 * _15881) + _15793) + _15805)) * _11946) + ((((_15691 * ((_15889 * _15631) + (_15895 * _12984))) + (_15673 * _15859)) + (_15884 * _15880)) * (((_15841 * 0.10958f) + (_15840 * 0.02062f)) + (_15842 * 0.8698f)))) * _11174) + _11144;
            // RenoDX: <<< [Patch: SpectralSkyAmbient]
            if (_15618 > 0.001f) {
              _15940 = _cloudPhaseConstFront;
              _15941 = _15940 * 0.5f;
              _15942 = _15941 * _15941;
              _15955 = (((1.0f - _15942) * 3.0f) / ((_15942 + 2.0f) * 2.0f)) * 0.07957747f;
              _15956 = (_10671 / exp2(log2((1.0f - (_15940 * _10661)) + _15942) * 1.5f)) * _15955;
              _15959 = _15691 * ((_15514 * 0.2f) + _15660);
              _15960 = _15959 + _15682;
              _15967 = exp2((_15694 + _15960) * -1.442695f);
              _15968 = exp2((_15698 + _15960) * -1.442695f);
              _15969 = exp2((_15701 + _15960) * -1.442695f);
              _15986 = (_11174 * 51.2f) * _15618;
              _15988 = _15731 * _15691;
              _15989 = _15988 * (_15629 * _15986);
              _15993 = _15988 * (_15630 * _15986);
              _15997 = _15988 * (_15631 * _15986);
              _16010 = (_10766 / exp2(log2((1.0f - (_15940 * _10764)) + _15942) * 1.5f)) * _15955;
              _16011 = _15959 + _15829;
              _16018 = exp2((_15830 + _16011) * -1.442695f);
              _16019 = exp2((_15833 + _16011) * -1.442695f);
              _16020 = exp2((_15835 + _16011) * -1.442695f);
              _16046 = (((_15989 * _15956) * (((_15968 * 0.33951f) + (_15967 * 0.61312f)) + (_15969 * 0.04737f))) + _15812);
              _16047 = (((_15993 * _15956) * (((_15968 * 0.91636f) + (_15967 * 0.0702f)) + (_15969 * 0.01345f))) + _15819);
              _16048 = (((_15997 * _15956) * (((_15968 * 0.10958f) + (_15967 * 0.02062f)) + (_15969 * 0.8698f))) + _15826);
              _16049 = (((_15989 * _16010) * (((_16019 * 0.33951f) + (_16018 * 0.61312f)) + (_16020 * 0.04737f))) + _15917);
              _16050 = (((_15993 * _16010) * (((_16019 * 0.91636f) + (_16018 * 0.0702f)) + (_16020 * 0.01345f))) + _15927);
              _16051 = (((_15997 * _16010) * (((_16019 * 0.10958f) + (_16018 * 0.02062f)) + (_16020 * 0.8698f))) + _15937);
            } else {
              _16046 = _15812;
              _16047 = _15819;
              _16048 = _15826;
              _16049 = _15917;
              _16050 = _15927;
              _16051 = _15937;
            }
            _16052 = saturate(((float)((int)((int)(((float)((uint)((uint)(_11798)))) * 0.33f)))) + _80) * _10660;
            _16065 = _11965;
            _16066 = _11966;
            _16067 = _15618;
            _16068 = _12993;
            _16069 = ((int)(uint)(_11814));
            _16070 = ((int)(uint)((int)(exp2((_15660 * -1.442695f) * _15691) < 0.001f)));
            _16071 = _11167;
            _16072 = select(_11793, _11795, 0);
            _16073 = _11798;
            _16074 = _16049;
            _16075 = _16050;
            _16076 = _16051;
            _16077 = ((_16046 * _16052) + _11143);
            _16078 = ((_16047 * _16052) + _11142);
            _16079 = ((_16048 * _16052) + _11141);
            _16080 = _15656;
            _16081 = _15657;
            _16082 = _15658;
            _16083 = _15659;
          }
          _16084 = (uint)((uint)(_16073)) + (uint)(1);
          if (and((_16070 == 0), and((_16069 != 0), ((uint)_16084 < (uint)128)))) {
            _11137 = _16083;
            _11138 = _16082;
            _11139 = _16081;
            _11140 = _16080;
            _11141 = _16079;
            _11142 = _16078;
            _11143 = _16077;
            _11144 = _16076;
            _11145 = _16075;
            _11146 = _16074;
            _11147 = _16084;
            _11148 = _16072;
            _11149 = _16071;
            _11150 = _16069;
            _11151 = _16068;
            _11152 = _16067;
            _11153 = _16066;
            _11154 = _16065;
            continue;
          }
          break;
          break;
        }
        _16092 = select((_16070 != 0), 1e+06f, _16082);
        _16094 = _earthRadius;
        _16096 = _cloudCirrusAltitude;
        _16097 = _16096 + _16094;
        _16101 = _10478 - ((_10475 - (_16097 * _16097)) * _152);
        if (!(_16101 < 0.0f)) {
          _16109 = ((sqrt(_16101) - _10474) / (_145 * 2.0f));
        } else {
          _16109 = -1.0f;
        }
        _16113 = _10478 - ((_10475 - (_16094 * _16094)) * _152);
        if (!(_16113 < 0.0f)) {
          _16121 = ((sqrt(_16113) - _10474) / (_145 * 2.0f));
        } else {
          _16121 = -1.0f;
        }
        if (and((_16109 >= 0.0f), (_16121 <= 0.0f))) {
          _16126 = _cloudCirrusScale;
          _16127 = _16126 * 5e-05f;
          _16128 = _16109 * _71;
          _16130 = _16109 * _73;
          _16131 = _16128 + _10468;
          _16132 = (_16109 * _66) + _10469;
          _16133 = _16130 + _10471;
          _16137 = _cloudScroll.x;
          _16138 = _cloudScroll.y;
          _16141 = (_16131 * _16127) - (_16138 * 0.0003f);
          _16142 = (_16133 * _16127) - (_16137 * 0.0003f);
          // [sem: _3__36__0__0__g_texCirrus_SampleBias]
          _16146 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_16141, _16142), -1.0f, int2(0, 0));
          _37[0] = _16146.x;
          _37[1] = _16146.y;
          _37[2] = _16146.z;
          _37[3] = _16146.w;
          _16155 = _cloudCirrusDensity;
          _16158 = max(0.01f, ((3.0f - _16155) * 20000.0f));
          _16162 = sqrt((_16128 * _16128) + (_16130 * _16130));
          if (!(_16162 > _16158)) {
            _16170 = (1.0f - cos((1.5707964f / _16158) * _16162));
          } else {
            _16170 = 1.0f;
          }
          _16171 = _16170 * _16155;
          _16172 = _cloudCirrusWeightR;
          _16174 = _cloudCirrusWeightG;
          _16175 = _cloudCirrusWeightB;
          _37[0] = ((_16146.x * _16172) * _16171);
          _37[1] = ((_16171 * _16146.y) * _16174);
          _37[2] = ((_16171 * _16146.z) * _16175);
          _16200 = ((((sin(mad(_16142, -0.6f, (_16141 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_16142, 0.8f, (_16141 * 0.6f)) * 3.03f)) + ((sin(_16141 * 1.5f) * 0.5f) * sin(_16142 * 1.5f))) * 1.6000001f) + 1.5f;
          _16203 = (int)(min(max(_16200, 0.0f), 2.0f));
          _16212 = _37[min((uint)(_16203), 3u)];
          _16215 = (((_37[min((uint)(((int)((int)(_16203) + (int)(1)) % (int)(3))), 3u)]) - _16212) * saturate(_16200 - ((float)((int)(_16203))))) + _16212;
          _16216 = _16132 + _10461;
          _16217 = _16131 * _16131;
          _16219 = _16133 * _16133;
          _16220 = _16219 + _16217;
          _16222 = sqrt(_16220 + (_16216 * _16216));
          _16223 = _16131 / _16222;
          _16224 = _16216 / _16222;
          _16225 = _16133 / _16222;
          _16226 = _16222 - _16094;
          if (_16226 > 0.0f) {
            _16229 = dot(float3(_16223, _16224, _16225), float3(_71, _66, _73));
            _16231 = _sunDirection.x;
            _16232 = _sunDirection.y;
            _16233 = _sunDirection.z;
            _16236 = _atmosphereThickness;
            _16239 = min(max(_16226, 16.0f), (_16236 + -16.0f));
            _16247 = max(_16239, 0.0f);
            _16254 = (-0.0f - sqrt((_16247 + (_16094 * 2.0f)) * _16247)) / (_16247 + _16094);
            _16255 = (_16229 > _16254);
            if (_16255) {
              _16277 = ((exp2(log2(saturate((_16229 - _16254) / (1.0f - _16254))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _16277 = ((exp2(log2(saturate((_16254 - _16229) / (_16254 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _16279 = (exp2(log2(saturate((_16239 + -16.0f) / (_16236 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _16287 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_16279, _16277, ((1.0f - exp2(-1.1541561f - (dot(float3(_16223, _16224, _16225), float3(_16231, _16232, _16233)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _16292 = _moonDirection.x;
            _16293 = _moonDirection.y;
            _16294 = _moonDirection.z;
            if (_16255) {
              _16317 = ((exp2(log2(saturate((_16229 - _16254) / (1.0f - _16254))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _16317 = ((exp2(log2(saturate((_16254 - _16229) / (_16254 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _16323 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_16279, _16317, ((1.0f - exp2(-1.1541561f - (dot(float3(_16223, _16224, _16225), float3(_16292, _16293, _16294)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _16331 = _16287.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16332 = _16287.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16333 = _16287.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16334 = (_16323.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16335 = (_16323.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16336 = (_16323.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _16331 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16332 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16333 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16334 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16335 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _16336 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _16338 = _moonDirection.x;
          _16339 = _moonDirection.y;
          _16340 = _moonDirection.z;
          _16342 = _sunDirection.x;
          _16343 = _sunDirection.y;
          _16344 = _sunDirection.z;
          _16345 = max(_16226, 0.01f);
          _16346 = -0.0f - _16345;
          _16348 = _rayleighScaledHeight;
          _16350 = _mieScaledHeight;
          _16355 = exp2((_16346 / _16348) * 1.442695f);
          _16356 = exp2((_16346 / _16350) * 1.442695f);
          _16358 = _viewPos.x;
          _16359 = _viewPos.z;
          _16360 = _16131 - _16358;
          _16361 = _16133 - _16359;
          _16364 = (_16360 * _16360) + (_16361 * _16361);
          _16365 = sqrt(_16364);
          _16367 = _cloudAltitude;
          _16371 = max(((_16365 * _16365) + -400000.0f), 0.0f) * 1e-06f;
          _16372 = _16367 - _16371;
          _16374 = _cloudAlpha;
          _16376 = _cloudDetailScale;
          _16377 = _16376 * 0.004f;
          _16378 = _cloudDetailRatio;
          _16379 = _cloudBaseScale;
          _16380 = _16379 * 0.0004f;
          _16381 = _cloudBaseContrast;
          _16383 = _cloudThickness;
          _16384 = _16132 + _16094;
          _16391 = (((-0.0f - _16094) - _16372) + sqrt(_16220 + (_16384 * _16384))) / _16383;
          if (!or((_16391 < 0.0f), (_16391 > 1.0f))) {
            _16398 = _cloudBaseDensity;
            _16403 = _cloudSeed;
            _16405 = _time.x;
            _16406 = _cloudFlow;
            _16407 = _cloudScrollMultiplier;
            _16411 = (((_16406 * 0.001f) * _16407) * _16405) + _16403;
            _16412 = _16132 - _16372;
            _16413 = _16380 * _16131;
            _16415 = _16380 * _16133;
            _16416 = (_16380 * _16412) - _16411;
            _16417 = _16379 * -0.0019999999f;
            _16418 = _16417 * _16137;
            _16419 = _16417 * _16138;
            _16426 = _16380 * _16137;
            _16427 = _16380 * _16138;
            _16430 = (_16426 * -0.9863413f) - (_16427 * 0.3600427f);
            _16433 = (_16426 * 0.3600427f) - (_16427 * 0.9863413f);
            _16447 = 1.0f - sqrt(saturate((1.0f - _16391) * 1.4285715f));
            _16449 = saturate(_16391 * 10.0f);  // [sem: expr_sat]
            _16453 = max((_16447 * 0.5f), ((_16447 * _16447) * _16447));
            _16454 = (_16381 * 10.0f) + 1.0f;
            _16455 = (saturate((_16398 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _16465 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16413 * 0.7f) + 0.37f) + _16430), (_16416 + 0.29f), (((_16415 * 0.7f) + 0.71f) + _16433)), 0.0f)).x) + -0.5f) + (_16455 / _16454)) * ((_16381 * 12.857142f) + 1.2857143f)) - _16453) * _16449;
            _16472 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_16418 + _16413), _16416, (_16419 + _16415)), 0.0f)).x) + -0.5f) * _16454) + _16455) - _16453) * _16449;
            if (!and((_16465 <= 0.0f), (_16472 <= 0.0f))) {
              _16477 = _16377 * _16131;
              _16479 = _16377 * _16133;
              _16480 = _16377 / _16380;
              _16485 = (_16377 * _16412) - (_16480 * _16411);
              _16494 = saturate(max((_16365 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _16496 = 1.884f - (_16494 * 1.413f);
              _16497 = _16496 * _16377;
              _16498 = _16497 * _16131;
              _16500 = _16497 * _16133;
              _16504 = -1.2355001f - (_16494 * 0.7065f);
              _16505 = _16426 * _16504;
              _16506 = _16427 * _16504;
              _16514 = (_16497 * _16412) - ((_16411 * 4.355f) * _16480);
              _16521 = (saturate(_16391 * 4.0f) * 0.8f) + 0.2f;
              _16522 = _16430 * 1.4285715f;
              _16523 = _16433 * 1.4285715f;
              [branch]
              if (_16465 > 0.0f) {
                _16546 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_16480 * _16522) + _16477), _16485, ((_16480 * _16523) + _16479)), 0.0f)).x)) * _16521) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16505 + (_16496 * _16522)) * _16480) + _16498), _16514, (((_16506 + (_16496 * _16523)) * _16480) + _16500)), 0.0f)).x));
              } else {
                _16546 = 0.0f;
              }
              _16547 = _16546 * _16378;
              _16554 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_16480 * _16418) + _16477), _16485, ((_16480 * _16419) + _16479)), 0.0f)).x)) * _16378) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16505 + (_16496 * _16418)) * _16480) + _16498), _16514, (((_16506 + (_16496 * _16419)) * _16480) + _16500)), 0.0f)).x)) * _16521;
              _16565 = ((1.0f - ((1.0f - saturate((_16472 - _16554) / (1.0f - _16554))) * (1.0f - saturate((_16465 - _16547) / (1.0f - _16547))))) * _16374);
            } else {
              _16565 = 0.0f;
            }
          } else {
            _16565 = 0.0f;
          }
          _16566 = _cloudFadeRange;
          if (_16566 > 1e-05f) {
            _16569 = _cloudNear;
            _16577 = saturate((((1.0f - _16569) * _16365) / max(1e-05f, _16566)) + _16569);  // [sem: expr_sat]
          } else {
            _16577 = 1.0f;  // [sem: expr_sat]
          }
          _16580 = _cloudDensityVolumeInfo.x;
          _16582 = select(((uint)_16580 < (uint)17), _16580, 0);
          if (!or((_10994 == 0), (_16582 == 0))) {
            _16587 = _cloudDensityVolumeInfo.y;
            _16589 = ((_16587 & 32) != 0);
            _16591 = 0.0f;
            _16592 = 0;
            while(true) {
              if ((uint)_16592 < (uint)_16582) {
                if (!((((int)((uint)(1) << _16592)) & _10994) == 0)) {
                  _16601 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[0].x;
                  _16602 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[1].x;
                  _16603 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[2].x;
                  _16605 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[0].y;
                  _16606 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[1].y;
                  _16607 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[2].y;
                  _16609 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[0].z;
                  _16610 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[1].z;
                  _16611 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[2].z;
                  _16613 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[0].w;
                  _16614 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[1].w;
                  _16615 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_16592]._relativeWorldToLocal)[2].w;
                  _16619 = mad(_16609, _16133, mad(_16605, _16132, (_16601 * _16131))) + _16613;
                  _16623 = mad(_16610, _16133, mad(_16606, _16132, (_16602 * _16131))) + _16614;
                  _16627 = mad(_16611, _16133, mad(_16607, _16132, (_16603 * _16131))) + _16615;
                  _16629 = abs(_16623);
                  _16635 = max((abs(_16619) + -0.5f), max((_16629 + -0.5f), (abs(_16627) + -0.5f)));
                  if (!(_16635 >= 0.0f)) {
                    _16639 = __3__37__0__0__g_cloudDensityVolumes[_16592]._shapeParameter.y;
                    _16642 = max((saturate(_16639) * 0.5f), 0.0001f);
                    _16645 = saturate((_16642 + _16635) / _16642);  // [sem: expr_sat]
                    _16650 = 1.0f - ((_16645 * _16645) * (3.0f - (_16645 * 2.0f)));
                    if (!(_16650 <= 0.0f)) {
                      bool __defer_16652_16678 = false;
                      if (!(_16589) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_16619 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_16623 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_16627 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_16592)) << 3))), 0))).x) > 0.5f)) {
                        __defer_16652_16678 = true;
                      } else {
                        _17020 = _16591;
                      }
                      if (__defer_16652_16678) {
                        _16679 = __3__37__0__0__g_cloudDensityVolumes[_16592]._shapeParameter.x;
                        _16680 = __3__37__0__0__g_cloudDensityVolumes[_16592]._shapeParameter.z;
                        _16681 = __3__37__0__0__g_cloudDensityVolumes[_16592]._shapeParameter.w;
                        _16683 = __3__37__0__0__g_cloudDensityVolumes[_16592]._macroNoiseParameter.x;
                        _16684 = __3__37__0__0__g_cloudDensityVolumes[_16592]._macroNoiseParameter.y;
                        _16685 = __3__37__0__0__g_cloudDensityVolumes[_16592]._macroNoiseParameter.z;
                        _16686 = __3__37__0__0__g_cloudDensityVolumes[_16592]._macroNoiseParameter.w;
                        _16688 = __3__37__0__0__g_cloudDensityVolumes[_16592]._detailNoiseParameter.x;
                        _16689 = __3__37__0__0__g_cloudDensityVolumes[_16592]._detailNoiseParameter.y;
                        _16690 = __3__37__0__0__g_cloudDensityVolumes[_16592]._detailNoiseParameter.z;
                        _16691 = __3__37__0__0__g_cloudDensityVolumes[_16592]._detailNoiseParameter.w;
                        _16693 = __3__37__0__0__g_cloudDensityVolumes[_16592]._modeParameter.x;
                        _16694 = __3__37__0__0__g_cloudDensityVolumes[_16592]._modeParameter.y;
                        _16696 = __3__37__0__0__g_cloudDensityVolumes[_16592]._vortexParameter.x;
                        _16697 = __3__37__0__0__g_cloudDensityVolumes[_16592]._vortexParameter.y;
                        _16698 = __3__37__0__0__g_cloudDensityVolumes[_16592]._vortexParameter.z;
                        _16699 = __3__37__0__0__g_cloudDensityVolumes[_16592]._vortexParameter.w;
                        _16701 = __3__37__0__0__g_cloudDensityVolumes[_16592]._spiralParameter.x;
                        _16702 = __3__37__0__0__g_cloudDensityVolumes[_16592]._spiralParameter.y;
                        _16703 = __3__37__0__0__g_cloudDensityVolumes[_16592]._spiralParameter.z;
                        _16704 = __3__37__0__0__g_cloudDensityVolumes[_16592]._spiralParameter.w;
                        _16706 = __3__37__0__0__g_cloudDensityVolumes[_16592]._animationParameter.x;
                        _16707 = __3__37__0__0__g_cloudDensityVolumes[_16592]._animationParameter.y;
                        _16708 = __3__37__0__0__g_cloudDensityVolumes[_16592]._animationParameter.z;
                        _16709 = __3__37__0__0__g_cloudDensityVolumes[_16592]._animationParameter.w;
                        _16711 = __3__37__0__0__g_cloudDensityVolumes[_16592]._flowParameter.x;
                        _16712 = __3__37__0__0__g_cloudDensityVolumes[_16592]._flowParameter.y;
                        _16713 = __3__37__0__0__g_cloudDensityVolumes[_16592]._flowParameter.z;
                        _16715 = __3__37__0__0__g_cloudDensityVolumes[_16592]._tornadoParameter.x;
                        _16716 = __3__37__0__0__g_cloudDensityVolumes[_16592]._tornadoParameter.y;
                        _16717 = __3__37__0__0__g_cloudDensityVolumes[_16592]._tornadoParameter.z;
                        _16718 = __3__37__0__0__g_cloudDensityVolumes[_16592]._tornadoParameter.w;
                        bool __defer_16678_16755 = false;
                        if (_16589) {
                          __defer_16678_16755 = true;
                        } else {
                          _16724 = (max(_16684, 0.0f) * 0.5f) + (max(_16681, 0.0001f) - _16680);
                          if (_16693 == 1) {
                            _16746 = (((_16724 + 1.001f) + max(_16706, 0.0f)) + (max(_16699, 0.0f) * 0.5f));
                            _16747 = (1.0f / max(max(_16702, _16703), 0.0001f));
                          } else {
                            if (_16693 == 2) {
                              _16746 = ((_16724 + 0.001f) + max(max(_16715, _16716), 0.0001f));
                              _16747 = 0.0f;
                            } else {
                              _16746 = (_16724 + 1.001f);
                              _16747 = 1.0f;
                            }
                          }
                          _16748 = _16746 * 0.5f;
                          _16749 = _16747 * _16623;
                          if (_16748 > 0.0f) {
                            if (dot(float3(_16619, _16749, _16627), float3(_16619, _16749, _16627)) < (_16748 * _16748)) {
                              __defer_16678_16755 = true;
                            } else {
                              _17020 = _16591;
                            }
                          } else {
                            _17020 = _16591;
                          }
                        }
                        if (__defer_16678_16755) {
                          _16757 = _time.x;
                          _16762 = sqrt((_16627 * _16627) + (_16619 * _16619)) * 2.0f;
                          _16766 = saturate(1.0f - (_16762 / max(_16697, 0.0001f)));  // [sem: expr_sat]
                          _16767 = _16757 * _16709;
                          _16768 = (_16693 == 1);
                          _16769 = (_16693 == 2);
                          bool __defer_16755_16879 = false;
                          bool __defer_16755_16868 = false;
                          if (_16768) {
                            _16846 = exp2(log2(_16766) * max(_16704, 0.0001f));
                            _16848 = max(_16703, 0.0001f);
                            _16852 = _16623 / (((max(_16702, 0.0001f) - _16848) * _16846) + _16848);
                            _16859 = (((_16766 * _16766) * _16696) * ((_16762 * _16698) + _16623)) - (_16766 * _16767);
                            _16860 = sin(_16859);
                            _16861 = cos(_16859);
                            _16864 = (_16861 * _16619) - (_16860 * _16627);
                            _16867 = (_16861 * _16627) + (_16860 * _16619);
                            if (_16769) {
                              _16869 = 0.0f;
                              _16870 = 1.0f;
                              _16871 = _16846;
                              _16872 = _16766;
                              _16873 = _16864;
                              _16874 = _16852;
                              _16875 = _16867;
                              __defer_16755_16868 = true;
                            } else {
                              _16880 = _16846;
                              _16881 = _16864;
                              _16882 = _16852;
                              _16883 = _16867;
                              __defer_16755_16879 = true;
                            }
                          } else {
                            if (_16769) {
                              _16773 = saturate(_16623 + 0.5f);  // [sem: expr_sat]
                              _16779 = max(_16715, 0.0001f);
                              _16782 = ((max(_16716, 0.0001f) - _16779) * exp2(log2(_16773) * max(_16717, 0.0001f))) + _16779;
                              _16784 = atan(_16627 / _16619);
                              _16787 = (_16619 < 0.0f);
                              _16788 = (_16619 == 0.0f);
                              _16789 = (_16627 >= 0.0f);
                              _16790 = (_16627 < 0.0f);
                              _16800 = max(((float)((uint)((uint)(_16694)))), 1.0f);
                              _16801 = _16773 * _16698;
                              _16812 = _16782 * _16691;
                              _16814 = max((_16782 - _16812), 0.0f);
                              _16815 = _16762 - _16814;
                              _16816 = _16814 * (acos(min(max(cos(((((_16801 * -6.2831855f) - _16767) + select(and(_16788, _16789), 1.5707964f, select(and(_16788, _16790), -1.5707964f, select(and(_16787, _16790), (_16784 + -3.1415927f), select(and(_16787, _16789), (_16784 + 3.1415927f), _16784))))) * _16800) + _16701), -1.0f), 1.0f)) / _16800);
                              _16821 = _16762 - _16782;
                              _16830 = saturate(1.0f - (_16762 / _16782));  // [sem: expr_sat]
                              _16833 = ((_16830 + _16801) * _16696) - _16767;
                              _16834 = sin(_16833);
                              _16835 = cos(_16833);
                              _16869 = ((saturate(_16699) * (((-0.0f - _16821) - _16812) + sqrt((_16815 * _16815) + (_16816 * _16816)))) + _16821);
                              _16870 = _16782;
                              _16871 = 0.0f;
                              _16872 = _16830;
                              _16873 = ((_16835 * _16619) - (_16834 * _16627));
                              _16874 = _16623;
                              _16875 = ((_16835 * _16627) + (_16834 * _16619));
                              __defer_16755_16868 = true;
                            } else {
                              _16880 = 0.0f;
                              _16881 = _16619;
                              _16882 = _16623;
                              _16883 = _16627;
                              __defer_16755_16879 = true;
                            }
                          }
                          if (__defer_16755_16868) {
                            _16895 = _16870;
                            _16896 = _16871;
                            _16897 = _16872;
                            _16898 = _16873;
                            _16899 = _16874;
                            _16900 = _16875;
                            _16901 = max(_16869, ((_16629 * 2.0f) + -1.0f));
                          }
                          if (__defer_16755_16879) {
                            _16884 = _16881 * 2.0f;
                            _16885 = _16882 * 2.0f;
                            _16886 = _16883 * 2.0f;
                            _16895 = 1.0f;
                            _16896 = _16880;
                            _16897 = _16766;
                            _16898 = _16881;
                            _16899 = _16882;
                            _16900 = _16883;
                            _16901 = (sqrt(((_16885 * _16885) + (_16884 * _16884)) + (_16886 * _16886)) + -1.0f);
                          }
                          if (_16684 > 0.0f) {
                            _16904 = _16757 * _16707;
                            _16908 = max(_16683, 0.0001f);
                            _16926 = (_16901 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16904 * _16711) + _16685) + (_16908 * _16898)), (((_16904 * _16712) + _16686) + (_16908 * _16899)), (((_16904 * _16713) + _16690) + (_16908 * _16900))), 0.0f)).x) + -0.5f) * _16684));
                          } else {
                            _16926 = _16901;
                          }
                          if (and(_16768, (_16699 > 0.0f))) {
                            _16931 = atan(_16627 / _16619);
                            _16934 = (_16619 < 0.0f);
                            _16935 = (_16619 == 0.0f);
                            _16936 = (_16627 >= 0.0f);
                            _16937 = (_16627 < 0.0f);
                            _16959 = (_16926 - (((_16699 * 0.5f) * _16897) * cos(((((_16762 * _16698) - _16767) + select(and(_16935, _16936), 1.5707964f, select(and(_16935, _16937), -1.5707964f, select(and(_16934, _16937), (_16931 + -3.1415927f), select(and(_16934, _16936), (_16931 + 3.1415927f), _16931))))) * max(((float)((uint)((uint)(_16694)))), 1.0f)) + _16701)));
                          } else {
                            _16959 = _16926;
                          }
                          if (and(_16769, (_16718 > 0.0f))) {
                            _16967 = max(_16959, ((_16895 * _16718) - _16762));
                          } else {
                            _16967 = _16959;
                          }
                          _16969 = max(_16681, 0.0001f);
                          _16975 = saturate((((_16680 - (_16896 * _16706)) + _16967) + _16969) / (_16969 * 2.0f));  // [sem: expr_sat]
                          _16980 = 1.0f - ((_16975 * _16975) * (3.0f - (_16975 * 2.0f)));
                          if (!or((_16980 >= 1.0f), or((_16689 <= 0.0f), (_16980 <= 0.0f)))) {
                            _16987 = _16757 * _16708;
                            _16991 = max(_16688, 0.0001f);
                            // [sem: expr_sat]
                            _17015 = saturate(_16980 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_16987 * _16711) + _16685) + (_16991 * _16898)), (((_16987 * _16712) + _16686) + (_16991 * _16899)), (((_16987 * _16713) + _16690) + (_16991 * _16900))), 0.0f)).x) * _16689) * saturate(1.0f - abs((_16980 * 2.0f) + -1.0f))));
                          } else {
                            _17015 = _16980;  // [sem: expr_sat]
                          }
                          _17020 = (((_16650 * _16679) * _17015) + _16591);
                        }
                      }
                    } else {
                      _17020 = _16591;
                    }
                  } else {
                    _17020 = _16591;
                  }
                } else {
                  _17020 = _16591;
                }
                _17021 = (int)(_16592) + (int)(1);
                if ((uint)_17021 < (uint)16) {
                  _16591 = _17020;
                  _16592 = _17021;
                  continue;
                } else {
                  _17024 = _17020;
                }
              } else {
                _17024 = _16591;
              }
              break;
              break;
            }
            _17027 = saturate(_17024);  // [sem: _17024_sat]
          } else {
            _17027 = 0.0f;  // [sem: _17024_sat]
          }
          _17030 = _viewPos.y;
          _17031 = _16132 - _17030;
          _17034 = sqrt(_16364 + (_17031 * _17031));
          _17038 = _heightFogScale;
          _17040 = max(1e-06f, (_17038 * 0.0025f));
          _17041 = _17040 * _16137;
          _17042 = _17040 * _16138;
          _17043 = _17040 * _16131;
          _17044 = _17040 * _16132;
          _17045 = _17040 * _16133;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _17066 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17043 * 6.393882f) - (_17041 * 1.871f)), (_17044 * 6.393882f), ((_17045 * 6.393882f) - (_17042 * 1.871f))), 0.0f);
          _17072 = _heightFogNoiseRange_reserved.x;
          _17074 = saturate(1.0f - _17072);  // [sem: expr_sat]
          _17079 = _heightFogBaseline;
          _17082 = _heightFogFalloff;
          _17087 = _heightFogDensity;
          _17091 = (((saturate(_17034 * 0.0078125f) * 2.0f) * exp2((_17082 * -0.14426951f) * max(0.001f, (_16345 - _17079)))) * ((((1.0f - _17074) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17043 * 0.5127f) - _17041), (_17044 * 0.5127f), ((_17045 * 0.5127f) - _17042)), 0.0f)).x))) * (((0.5f - _17066.x) * saturate((_17034 + -300.0f) * 0.0025f)) + _17066.x)) + _17074)) * _17087;
          _17092 = _16132 - _16367;
          _17094 = (_17092 + _16371) / _16383;
          _17097 = or((_16343 > 0.0f), (_16343 > _16339));
          _17098 = select(_17097, _16342, _16338);
          _17099 = select(_17097, _16343, _16339);
          _17100 = select(_17097, _16344, _16340);
          _17101 = (_17099 > 0.0f);
          _17110 = ((0.5f - (((float)((int)((int)((int)(uint)(_17101)) - (int)((int)(uint)((int)(_17099 < 0.0f)))))) * 0.5f)) * _16383) + _16372;
          if (_16132 < _16372) {
            _17113 = dot(float3(0.0f, 1.0f, 0.0f), float3(_17098, _17099, _17100));
            _17119 = select((abs(_17113) < 1e-08f), 1e+08f, ((_17110 - dot(float3(0.0f, 1.0f, 0.0f), float3(_16131, _16132, _16133))) / _17113));
            _17125 = ((_17119 * _17098) + _16131);
            _17126 = _17110;
            _17127 = ((_17119 * _17100) + _16133);
          } else {
            _17125 = _16131;
            _17126 = _16132;
            _17127 = _16133;
          }
          _17140 = _cloudScatteringCoefficient;
          _17141 = _distanceScale;
          _17142 = _17140 / _17141;
          _17147 = abs(_17099);
          _17149 = saturate(_17147 * 4.0f);  // [sem: expr_sat]
          _17151 = (_17149 * _17149) * exp2(((_17141 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_17125 - _16358) * 5e-05f) + 0.5f), ((_17126 - _16367) / _16383), (((_17127 - _16359) * 5e-05f) + 0.5f)), 0.0f)).x)) * _17142);
          _17157 = ((1.0f - _17151) * saturate((_17092 - _16383) * 0.1f)) + _17151;
          _17160 = -0.0f - _17142;
          _17161 = (log2(_17157) * 0.6931472f) / _17160;
          _17165 = (log2(max(_17157, 0.5f)) * 0.6931472f) / _17160;
          bool __branch_chain_17124;
          if (and((_17094 >= 0.0f), (_17094 <= 1.0f))) {
            _17172 = 16;
            __branch_chain_17124 = true;
          } else {
            if (_17027 > 0.001f) {
              _17172 = 8;
              __branch_chain_17124 = true;
            } else {
              _19625 = _17161;
              _19626 = _17165;
              __branch_chain_17124 = false;
            }
          }
          if (__branch_chain_17124) {
            if (saturate(_17027 + (_16577 * _16565)) > 0.001f) {
              _17176 = _cloudDensityVolumeInfo.y;
              if (or((!(_17027 > 0.001f)), ((_17172 & _17176) == 0))) {
                _17270 = (_16132 - _16372) / _16383;
                if (and(and((_17270 >= 0.0f), (_17270 <= 1.0f)), (_17147 > 0.001f))) {
                  _17285 = min(300.0f, (((_16372 - _16132) + select(_17101, _16383, 0.0f)) / _17099));
                } else {
                  _17285 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_16580)) + (uint)(-1))) > (uint)15)) {
                  if ((_17176 & 1) == 0) {
                    _17490 = 0.0f;
                    _17491 = 3.4028235e+38f;
                    _17492 = ((int)((uint)((uint)(1) << (_16580 & 31)) + (uint)(-1)));
                  } else {
                    _17297 = 0;
                    _17298 = 3.4028235e+38f;
                    _17299 = 0.0f;
                    _17300 = 0;
                    while(true) {
                      if ((uint)_17297 < (uint)_16580) {
                        _17305 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[0].x;
                        _17306 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[1].x;
                        _17307 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[2].x;
                        _17309 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[0].y;
                        _17310 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[1].y;
                        _17311 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[2].y;
                        _17313 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[0].z;
                        _17314 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[1].z;
                        _17315 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[2].z;
                        _17317 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[0].w;
                        _17318 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[1].w;
                        _17319 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17297]._relativeWorldToLocal)[2].w;
                        _17323 = mad(_17313, _16133, mad(_17309, _16132, (_17305 * _16131))) + _17317;
                        _17327 = mad(_17314, _16133, mad(_17310, _16132, (_17306 * _16131))) + _17318;
                        _17331 = mad(_17315, _16133, mad(_17311, _16132, (_17307 * _16131))) + _17319;
                        _17334 = mad(_17313, _17100, mad(_17309, _17099, (_17305 * _17098)));
                        _17337 = mad(_17314, _17100, mad(_17310, _17099, (_17306 * _17098)));
                        _17340 = mad(_17315, _17100, mad(_17311, _17099, (_17307 * _17098)));
                        _17341 = abs(_17334);
                        bool __defer_17302_17346 = false;
                        if (!(_17341 < 1e-06f) || !(abs(_17323) > 0.5f)) {
                          __defer_17302_17346 = true;
                        } else {
                          _17480 = _17298;
                          _17481 = _17299;
                          _17482 = _17300;
                        }
                        if (__defer_17302_17346) {
                          _17347 = abs(_17337);
                          bool __defer_17346_17352 = false;
                          if (!(_17347 < 1e-06f) || !(abs(_17327) > 0.5f)) {
                            __defer_17346_17352 = true;
                          } else {
                            _17480 = _17298;
                            _17481 = _17299;
                            _17482 = _17300;
                          }
                          if (__defer_17346_17352) {
                            _17353 = abs(_17340);
                            bool __defer_17352_17358 = false;
                            if (!(_17353 < 1e-06f) || !(abs(_17331) > 0.5f)) {
                              __defer_17352_17358 = true;
                            } else {
                              _17480 = _17298;
                              _17481 = _17299;
                              _17482 = _17300;
                            }
                            if (__defer_17352_17358) {
                              _17368 = max(_17341, 1e-06f) * select((_17334 < 0.0f), -1.0f, 1.0f);
                              _17369 = max(_17347, 1e-06f) * select((_17337 < 0.0f), -1.0f, 1.0f);
                              _17370 = max(_17353, 1e-06f) * select((_17340 < 0.0f), -1.0f, 1.0f);
                              _17374 = (-0.5f - _17323) / _17368;
                              _17375 = (-0.5f - _17327) / _17369;
                              _17376 = (-0.5f - _17331) / _17370;
                              _17380 = (0.5f - _17323) / _17368;
                              _17381 = (0.5f - _17327) / _17369;
                              _17382 = (0.5f - _17331) / _17370;
                              _17393 = max(max(max(min(_17374, _17380), min(_17375, _17381)), min(_17376, _17382)), 0.0f);
                              _17394 = min(min(min(max(_17374, _17380), max(_17375, _17381)), max(_17376, _17382)), 3.4028235e+38f);
                              if (!(_17394 < _17393)) {
                                _17398 = __3__37__0__0__g_cloudDensityVolumes[_17297]._shapeParameter.z;
                                _17399 = __3__37__0__0__g_cloudDensityVolumes[_17297]._shapeParameter.w;
                                _17401 = __3__37__0__0__g_cloudDensityVolumes[_17297]._macroNoiseParameter.y;
                                _17403 = __3__37__0__0__g_cloudDensityVolumes[_17297]._modeParameter.x;
                                _17406 = __3__37__0__0__g_cloudDensityVolumes[_17297]._tornadoParameter.x;
                                _17407 = __3__37__0__0__g_cloudDensityVolumes[_17297]._tornadoParameter.y;
                                _17412 = (max(_17401, 0.0f) * 0.5f) + (max(_17399, 0.0001f) - _17398);
                                if (_17403 == 1) {
                                  _17417 = __3__37__0__0__g_cloudDensityVolumes[_17297]._animationParameter.x;
                                  _17418 = __3__37__0__0__g_cloudDensityVolumes[_17297]._spiralParameter.z;
                                  _17419 = __3__37__0__0__g_cloudDensityVolumes[_17297]._spiralParameter.y;
                                  _17421 = __3__37__0__0__g_cloudDensityVolumes[_17297]._vortexParameter.w;
                                  _17440 = (((_17412 + 1.001f) + max(_17417, 0.0f)) + (max(_17421, 0.0f) * 0.5f));
                                  _17441 = (1.0f / max(max(_17419, _17418), 0.0001f));
                                } else {
                                  if (_17403 == 2) {
                                    _17440 = ((_17412 + 0.001f) + max(max(_17406, _17407), 0.0001f));
                                    _17441 = 0.0f;
                                  } else {
                                    _17440 = (_17412 + 1.001f);
                                    _17441 = 1.0f;
                                  }
                                }
                                _17442 = _17440 * 0.5f;
                                if (!(_17442 <= 0.0f)) {
                                  _17445 = _17441 * _17327;
                                  _17446 = _17441 * _17337;
                                  _17447 = dot(float3(_17334, _17446, _17340), float3(_17334, _17446, _17340));
                                  _17450 = dot(float3(_17323, _17445, _17331), float3(_17323, _17445, _17331)) - (_17442 * _17442);
                                  bool __defer_17444_17470 = false;
                                  if (_17447 < 1e-12f) {
                                    _17471 = (_17450 < 0.0f);
                                    _17472 = _17393;
                                    _17473 = _17394;
                                    __defer_17444_17470 = true;
                                  } else {
                                    _17455 = dot(float3(_17323, _17445, _17331), float3(_17334, _17446, _17340));
                                    _17458 = (_17455 * _17455) - (_17450 * _17447);
                                    if (!(_17458 < 0.0f)) {
                                      _17461 = sqrt(_17458);
                                      _17465 = max(_17393, (((-0.0f - _17455) - _17461) / _17447));
                                      _17468 = min(_17394, ((_17461 - _17455) / _17447));
                                      _17471 = (_17468 >= _17465);
                                      _17472 = _17465;
                                      _17473 = _17468;
                                      __defer_17444_17470 = true;
                                    } else {
                                      _17480 = _17298;
                                      _17481 = _17299;
                                      _17482 = _17300;
                                    }
                                  }
                                  if (__defer_17444_17470) {
                                    if (_17471) {
                                      _17480 = min(_17298, _17472);
                                      _17481 = max(_17299, _17473);
                                      _17482 = ((int)(_17300) | (int)((int)((uint)(1) << _17297)));
                                    } else {
                                      _17480 = _17298;
                                      _17481 = _17299;
                                      _17482 = _17300;
                                    }
                                  }
                                } else {
                                  _17480 = _17298;
                                  _17481 = _17299;
                                  _17482 = _17300;
                                }
                              } else {
                                _17480 = _17298;
                                _17481 = _17299;
                                _17482 = _17300;
                              }
                            }
                          }
                        }
                        _17483 = (int)(_17297) + (int)(1);
                        if ((uint)_17483 < (uint)16) {
                          _17297 = _17483;
                          _17298 = _17480;
                          _17299 = _17481;
                          _17300 = _17482;
                          continue;
                        } else {
                          _17486 = _17480;
                          _17487 = _17481;
                          _17488 = _17482;
                        }
                      } else {
                        _17486 = _17298;
                        _17487 = _17299;
                        _17488 = _17300;
                      }
                      _17490 = _17486;
                      _17491 = _17487;
                      _17492 = _17488;
                      break;
                    }
                  }
                } else {
                  _17490 = 3.4028235e+38f;
                  _17491 = 0.0f;
                  _17492 = 0;
                }
                _17493 = _17285 * 0.2f;
                _17497 = _17285 * 0.1f;
                _17504 = _climateTextureOnePixelMeter.x;
                _17505 = _climateTextureOnePixelMeter.y;
                _17517 = 0.0f;
                _17518 = _17493;
                _17519 = (_17493 * _17098);
                _17520 = (_17493 * _17099);
                _17521 = (_17493 * _17100);
                _17522 = _17497;
                _17523 = ((_17497 * _17098) + _16131);
                _17524 = ((_17497 * _17099) + _16132);
                _17525 = ((_17497 * _17100) + _16133);
                _17526 = 0;
                while(true) {
                  _17530 = select(and((_17522 >= _17490), (_17522 <= _17491)), _17492, 0);
                  _17531 = _17524 + _16094;
                  _17535 = (_17525 * _17525) + (_17523 * _17523);
                  _17539 = _earthRadius;
                  _17540 = -0.0f - _17539;
                  _17541 = sqrt(_17535 + (_17531 * _17531)) - _17539;
                  _17543 = _viewPos.x;
                  _17544 = _viewPos.z;
                  _17545 = _17523 - _17543;
                  _17546 = _17525 - _17544;
                  _17550 = sqrt((_17545 * _17545) + (_17546 * _17546));
                  _17552 = _cloudAltitude;
                  _17556 = max(((_17550 * _17550) + -400000.0f), 0.0f) * 1e-06f;
                  _17560 = _cloudThickness;
                  _17561 = ((_17541 - _17552) + _17556) / _17560;
                  _17562 = (_17530 == 0);
                  bool __defer_17516_18258 = false;
                  bool __defer_17516_17575 = false;
                  if (!(_17562) || ((_17562) && (!(or((_17561 < 0.0f), (_17561 > 1.0f)))))) {
                    __defer_17516_17575 = true;
                  } else {
                    bool __branch_chain_17567;
                    if (!and((_17522 > _17491), (_17541 > (_17560 + _17552)))) {
                      _18259 = _17517;
                      __branch_chain_17567 = true;
                    } else {
                      if (!(dot(float3(_17523, _17531, _17525), float3(_17098, _17099, _17100)) >= 0.0f)) {
                        _18259 = _17517;
                        __branch_chain_17567 = true;
                      } else {
                        _18271 = _17517;
                        __branch_chain_17567 = false;
                      }
                    }
                    if (__branch_chain_17567) {
                      __defer_17516_18258 = true;
                    }
                  }
                  if (__defer_17516_17575) {
                    _17576 = _17552 - _17556;
                    _17578 = _cloudAlpha;
                    _17580 = _cloudDetailScale;
                    _17581 = _17580 * 0.004f;
                    _17582 = _cloudDetailRatio;
                    _17583 = _cloudBaseScale;
                    _17584 = _17583 * 0.0004f;
                    _17585 = _cloudBaseContrast;
                    _17586 = _17539 + _17524;
                    _17592 = ((_17540 - _17576) + sqrt(_17535 + (_17586 * _17586))) / _17560;
                    if (!or((_17592 < 0.0f), (_17592 > 1.0f))) {
                      _17599 = _cloudBaseDensity;
                      _17605 = _cloudSeed;
                      _17607 = _time.x;
                      _17608 = _cloudFlow;
                      _17609 = _cloudScrollMultiplier;
                      _17613 = (((_17609 * 0.001f) * _17608) * _17607) + _17605;
                      _17614 = _17524 - _17576;
                      _17615 = _17584 * _17523;
                      _17617 = _17584 * _17525;
                      _17618 = (_17584 * _17614) - _17613;
                      _17620 = _cloudScroll.x;
                      _17621 = _cloudScroll.y;
                      _17622 = _17583 * -0.0019999999f;
                      _17623 = _17620 * _17622;
                      _17624 = _17621 * _17622;
                      _17631 = _17620 * _17584;
                      _17632 = _17621 * _17584;
                      _17635 = (_17631 * -0.9863413f) - (_17632 * 0.3600427f);
                      _17638 = (_17631 * 0.3600427f) - (_17632 * 0.9863413f);
                      _17652 = 1.0f - sqrt(saturate((1.0f - _17592) * 1.4285715f));
                      _17654 = saturate(_17592 * 10.0f);  // [sem: expr_sat]
                      _17658 = max((_17652 * 0.5f), ((_17652 * _17652) * _17652));
                      _17659 = (_17585 * 10.0f) + 1.0f;
                      _17661 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_16131 / _17504) + _11186) / _11195), (1.0f - (((_16133 / _17505) + _11187) / _11196))), 0.0f))).x) + -1.55f) + (saturate((_17599 * 0.5f) + 0.175f) * 3.0f);
                      _17671 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17615 * 0.7f) + 0.37f) + _17635), (_17618 + 0.29f), (((_17617 * 0.7f) + 0.71f) + _17638)), 0.0f)).x) + -0.5f) + (_17661 / _17659)) * ((_17585 * 12.857142f) + 1.2857143f)) - _17658) * _17654;
                      _17678 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_17623 + _17615), _17618, (_17624 + _17617)), 0.0f)).x) + -0.5f) * _17659) + _17661) - _17658) * _17654;
                      if (!and((_17671 <= 0.0f), (_17678 <= 0.0f))) {
                        _17683 = _17581 * _17523;
                        _17685 = _17581 * _17525;
                        _17686 = _17581 / _17584;
                        _17691 = (_17581 * _17614) - (_17686 * _17613);
                        _17700 = saturate(max((_17550 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _17702 = 1.884f - (_17700 * 1.413f);
                        _17703 = _17702 * _17581;
                        _17704 = _17703 * _17523;
                        _17706 = _17703 * _17525;
                        _17710 = -1.2355001f - (_17700 * 0.7065f);
                        _17711 = _17631 * _17710;
                        _17712 = _17632 * _17710;
                        _17720 = (_17703 * _17614) - ((_17613 * 4.355f) * _17686);
                        _17728 = (saturate(_17592 * 4.0f) * 0.8f) + 0.2f;
                        _17729 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17711 + (_17702 * _17623)) * _17686) + _17704), _17720, (((_17712 + (_17702 * _17624)) * _17686) + _17706)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17686 * _17623) + _17683), _17691, ((_17686 * _17624) + _17685)), 0.0f)).x))) * _17728;
                        _17730 = _17635 * 1.4285715f;
                        _17731 = _17638 * 1.4285715f;
                        [branch]
                        if (_17671 > 0.0f) {
                          _17754 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_17686 * _17730) + _17683), _17691, ((_17686 * _17731) + _17685)), 0.0f)).x)) * _17728) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_17711 + (_17702 * _17730)) * _17686) + _17704), _17720, (((_17712 + (_17702 * _17731)) * _17686) + _17706)), 0.0f)).x));
                        } else {
                          _17754 = 0.0f;
                        }
                        _17757 = ((_17700 * 0.4f) + 0.1f) * _17582;
                        _17758 = _17754 * _17757;
                        _17763 = _17729 * _17757;
                        _17768 = _17754 * _17582;
                        _17773 = _17729 * _17582;
                        _17789 = ((1.0f - ((1.0f - saturate((_17678 - _17763) / (1.0f - _17763))) * (1.0f - saturate((_17671 - _17758) / (1.0f - _17758))))) * _17578);
                        _17790 = ((1.0f - ((1.0f - saturate((_17678 - _17773) / (1.0f - _17773))) * (1.0f - saturate((_17671 - _17768) / (1.0f - _17768))))) * _17578);
                      } else {
                        _17789 = 0.0f;
                        _17790 = 0.0f;
                      }
                    } else {
                      _17789 = 0.0f;
                      _17790 = 0.0f;
                    }
                    _17792 = _cloudDensityVolumeInfo.x;
                    _17794 = select(((uint)_17792 < (uint)17), _17792, 0);
                    if (!or(_17562, (_17794 == 0))) {
                      _17798 = _cloudDensityVolumeInfo.y;
                      _17800 = ((_17798 & 32) != 0);
                      _17802 = 0.0f;
                      _17803 = 0;
                      while(true) {
                        if ((uint)_17803 < (uint)_17794) {
                          if (!((((int)((uint)(1) << _17803)) & _17530) == 0)) {
                            _17812 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[0].x;
                            _17813 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[1].x;
                            _17814 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[2].x;
                            _17816 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[0].y;
                            _17817 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[1].y;
                            _17818 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[2].y;
                            _17820 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[0].z;
                            _17821 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[1].z;
                            _17822 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[2].z;
                            _17824 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[0].w;
                            _17825 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[1].w;
                            _17826 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17803]._relativeWorldToLocal)[2].w;
                            _17830 = mad(_17820, _17525, mad(_17816, _17524, (_17812 * _17523))) + _17824;
                            _17834 = mad(_17821, _17525, mad(_17817, _17524, (_17813 * _17523))) + _17825;
                            _17838 = mad(_17822, _17525, mad(_17818, _17524, (_17814 * _17523))) + _17826;
                            _17840 = abs(_17834);
                            _17846 = max((abs(_17830) + -0.5f), max((_17840 + -0.5f), (abs(_17838) + -0.5f)));
                            if (!(_17846 >= 0.0f)) {
                              _17850 = __3__37__0__0__g_cloudDensityVolumes[_17803]._shapeParameter.y;
                              _17853 = max((saturate(_17850) * 0.5f), 0.0001f);
                              _17856 = saturate((_17853 + _17846) / _17853);  // [sem: expr_sat]
                              _17861 = 1.0f - ((_17856 * _17856) * (3.0f - (_17856 * 2.0f)));
                              if (!(_17861 <= 0.0f)) {
                                bool __defer_17863_17889 = false;
                                if (!(_17800) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_17830 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_17834 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_17838 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_17803)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_17863_17889 = true;
                                } else {
                                  _18232 = _17802;
                                }
                                if (__defer_17863_17889) {
                                  _17890 = __3__37__0__0__g_cloudDensityVolumes[_17803]._shapeParameter.x;
                                  _17891 = __3__37__0__0__g_cloudDensityVolumes[_17803]._shapeParameter.z;
                                  _17892 = __3__37__0__0__g_cloudDensityVolumes[_17803]._shapeParameter.w;
                                  _17894 = __3__37__0__0__g_cloudDensityVolumes[_17803]._macroNoiseParameter.x;
                                  _17895 = __3__37__0__0__g_cloudDensityVolumes[_17803]._macroNoiseParameter.y;
                                  _17896 = __3__37__0__0__g_cloudDensityVolumes[_17803]._macroNoiseParameter.z;
                                  _17897 = __3__37__0__0__g_cloudDensityVolumes[_17803]._macroNoiseParameter.w;
                                  _17899 = __3__37__0__0__g_cloudDensityVolumes[_17803]._detailNoiseParameter.x;
                                  _17900 = __3__37__0__0__g_cloudDensityVolumes[_17803]._detailNoiseParameter.y;
                                  _17901 = __3__37__0__0__g_cloudDensityVolumes[_17803]._detailNoiseParameter.z;
                                  _17902 = __3__37__0__0__g_cloudDensityVolumes[_17803]._detailNoiseParameter.w;
                                  _17904 = __3__37__0__0__g_cloudDensityVolumes[_17803]._modeParameter.x;
                                  _17905 = __3__37__0__0__g_cloudDensityVolumes[_17803]._modeParameter.y;
                                  _17907 = __3__37__0__0__g_cloudDensityVolumes[_17803]._vortexParameter.x;
                                  _17908 = __3__37__0__0__g_cloudDensityVolumes[_17803]._vortexParameter.y;
                                  _17909 = __3__37__0__0__g_cloudDensityVolumes[_17803]._vortexParameter.z;
                                  _17910 = __3__37__0__0__g_cloudDensityVolumes[_17803]._vortexParameter.w;
                                  _17912 = __3__37__0__0__g_cloudDensityVolumes[_17803]._spiralParameter.x;
                                  _17913 = __3__37__0__0__g_cloudDensityVolumes[_17803]._spiralParameter.y;
                                  _17914 = __3__37__0__0__g_cloudDensityVolumes[_17803]._spiralParameter.z;
                                  _17915 = __3__37__0__0__g_cloudDensityVolumes[_17803]._spiralParameter.w;
                                  _17917 = __3__37__0__0__g_cloudDensityVolumes[_17803]._animationParameter.x;
                                  _17918 = __3__37__0__0__g_cloudDensityVolumes[_17803]._animationParameter.y;
                                  _17919 = __3__37__0__0__g_cloudDensityVolumes[_17803]._animationParameter.z;
                                  _17920 = __3__37__0__0__g_cloudDensityVolumes[_17803]._animationParameter.w;
                                  _17922 = __3__37__0__0__g_cloudDensityVolumes[_17803]._flowParameter.x;
                                  _17923 = __3__37__0__0__g_cloudDensityVolumes[_17803]._flowParameter.y;
                                  _17924 = __3__37__0__0__g_cloudDensityVolumes[_17803]._flowParameter.z;
                                  _17926 = __3__37__0__0__g_cloudDensityVolumes[_17803]._tornadoParameter.x;
                                  _17927 = __3__37__0__0__g_cloudDensityVolumes[_17803]._tornadoParameter.y;
                                  _17928 = __3__37__0__0__g_cloudDensityVolumes[_17803]._tornadoParameter.z;
                                  _17929 = __3__37__0__0__g_cloudDensityVolumes[_17803]._tornadoParameter.w;
                                  bool __defer_17889_17966 = false;
                                  if (_17800) {
                                    __defer_17889_17966 = true;
                                  } else {
                                    _17935 = (max(_17895, 0.0f) * 0.5f) + (max(_17892, 0.0001f) - _17891);
                                    if (_17904 == 1) {
                                      _17957 = (((_17935 + 1.001f) + max(_17917, 0.0f)) + (max(_17910, 0.0f) * 0.5f));
                                      _17958 = (1.0f / max(max(_17913, _17914), 0.0001f));
                                    } else {
                                      if (_17904 == 2) {
                                        _17957 = ((_17935 + 0.001f) + max(max(_17926, _17927), 0.0001f));
                                        _17958 = 0.0f;
                                      } else {
                                        _17957 = (_17935 + 1.001f);
                                        _17958 = 1.0f;
                                      }
                                    }
                                    _17959 = _17957 * 0.5f;
                                    _17960 = _17958 * _17834;
                                    if (_17959 > 0.0f) {
                                      if (dot(float3(_17830, _17960, _17838), float3(_17830, _17960, _17838)) < (_17959 * _17959)) {
                                        __defer_17889_17966 = true;
                                      } else {
                                        _18232 = _17802;
                                      }
                                    } else {
                                      _18232 = _17802;
                                    }
                                  }
                                  if (__defer_17889_17966) {
                                    _17968 = _time.x;
                                    _17973 = sqrt((_17838 * _17838) + (_17830 * _17830)) * 2.0f;
                                    _17977 = saturate(1.0f - (_17973 / max(_17908, 0.0001f)));  // [sem: expr_sat]
                                    _17978 = _17968 * _17920;
                                    _17979 = (_17904 == 1);
                                    _17980 = (_17904 == 2);
                                    bool __defer_17966_18090 = false;
                                    bool __defer_17966_18079 = false;
                                    if (_17979) {
                                      _18057 = exp2(log2(_17977) * max(_17915, 0.0001f));
                                      _18059 = max(_17914, 0.0001f);
                                      _18063 = _17834 / (((max(_17913, 0.0001f) - _18059) * _18057) + _18059);
                                      _18070 = (((_17977 * _17977) * _17907) * ((_17973 * _17909) + _17834)) - (_17977 * _17978);
                                      _18071 = sin(_18070);
                                      _18072 = cos(_18070);
                                      _18075 = (_18072 * _17830) - (_18071 * _17838);
                                      _18078 = (_18072 * _17838) + (_18071 * _17830);
                                      if (_17980) {
                                        _18080 = 0.0f;
                                        _18081 = 1.0f;
                                        _18082 = _18057;
                                        _18083 = _17977;
                                        _18084 = _18075;
                                        _18085 = _18063;
                                        _18086 = _18078;
                                        __defer_17966_18079 = true;
                                      } else {
                                        _18091 = _18057;
                                        _18092 = _18075;
                                        _18093 = _18063;
                                        _18094 = _18078;
                                        __defer_17966_18090 = true;
                                      }
                                    } else {
                                      if (_17980) {
                                        _17984 = saturate(_17834 + 0.5f);  // [sem: expr_sat]
                                        _17990 = max(_17926, 0.0001f);
                                        _17993 = ((max(_17927, 0.0001f) - _17990) * exp2(log2(_17984) * max(_17928, 0.0001f))) + _17990;
                                        _17995 = atan(_17838 / _17830);
                                        _17998 = (_17830 < 0.0f);
                                        _17999 = (_17830 == 0.0f);
                                        _18000 = (_17838 >= 0.0f);
                                        _18001 = (_17838 < 0.0f);
                                        _18011 = max(((float)((uint)((uint)(_17905)))), 1.0f);
                                        _18012 = _17984 * _17909;
                                        _18023 = _17993 * _17902;
                                        _18025 = max((_17993 - _18023), 0.0f);
                                        _18026 = _17973 - _18025;
                                        _18027 = _18025 * (acos(min(max(cos(((((_18012 * -6.2831855f) - _17978) + select(and(_17999, _18000), 1.5707964f, select(and(_17999, _18001), -1.5707964f, select(and(_17998, _18001), (_17995 + -3.1415927f), select(and(_17998, _18000), (_17995 + 3.1415927f), _17995))))) * _18011) + _17912), -1.0f), 1.0f)) / _18011);
                                        _18032 = _17973 - _17993;
                                        _18041 = saturate(1.0f - (_17973 / _17993));  // [sem: expr_sat]
                                        _18044 = ((_18041 + _18012) * _17907) - _17978;
                                        _18045 = sin(_18044);
                                        _18046 = cos(_18044);
                                        _18080 = ((saturate(_17910) * (((-0.0f - _18032) - _18023) + sqrt((_18026 * _18026) + (_18027 * _18027)))) + _18032);
                                        _18081 = _17993;
                                        _18082 = 0.0f;
                                        _18083 = _18041;
                                        _18084 = ((_18046 * _17830) - (_18045 * _17838));
                                        _18085 = _17834;
                                        _18086 = ((_18046 * _17838) + (_18045 * _17830));
                                        __defer_17966_18079 = true;
                                      } else {
                                        _18091 = 0.0f;
                                        _18092 = _17830;
                                        _18093 = _17834;
                                        _18094 = _17838;
                                        __defer_17966_18090 = true;
                                      }
                                    }
                                    if (__defer_17966_18079) {
                                      _18106 = _18081;
                                      _18107 = _18082;
                                      _18108 = _18083;
                                      _18109 = _18084;
                                      _18110 = _18085;
                                      _18111 = _18086;
                                      _18112 = max(_18080, ((_17840 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_17966_18090) {
                                      _18095 = _18092 * 2.0f;
                                      _18096 = _18093 * 2.0f;
                                      _18097 = _18094 * 2.0f;
                                      _18106 = 1.0f;
                                      _18107 = _18091;
                                      _18108 = _17977;
                                      _18109 = _18092;
                                      _18110 = _18093;
                                      _18111 = _18094;
                                      _18112 = (sqrt(((_18096 * _18096) + (_18095 * _18095)) + (_18097 * _18097)) + -1.0f);
                                    }
                                    if (_17895 > 0.0f) {
                                      _18115 = _17968 * _17918;
                                      _18119 = max(_17894, 0.0001f);
                                      _18137 = (_18112 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18115 * _17922) + _17896) + (_18119 * _18109)), (((_18115 * _17923) + _17897) + (_18119 * _18110)), (((_18115 * _17924) + _17901) + (_18119 * _18111))), 0.0f)).x) + -0.5f) * _17895));
                                    } else {
                                      _18137 = _18112;
                                    }
                                    if (and(_17979, (_17910 > 0.0f))) {
                                      _18142 = atan(_17838 / _17830);
                                      _18145 = (_17830 < 0.0f);
                                      _18146 = (_17830 == 0.0f);
                                      _18147 = (_17838 >= 0.0f);
                                      _18148 = (_17838 < 0.0f);
                                      _18170 = (_18137 - (((_17910 * 0.5f) * _18108) * cos(((((_17973 * _17909) - _17978) + select(and(_18146, _18147), 1.5707964f, select(and(_18146, _18148), -1.5707964f, select(and(_18145, _18148), (_18142 + -3.1415927f), select(and(_18145, _18147), (_18142 + 3.1415927f), _18142))))) * max(((float)((uint)((uint)(_17905)))), 1.0f)) + _17912)));
                                    } else {
                                      _18170 = _18137;
                                    }
                                    if (and(_17980, (_17929 > 0.0f))) {
                                      _18178 = max(_18170, ((_18106 * _17929) - _17973));
                                    } else {
                                      _18178 = _18170;
                                    }
                                    _18180 = max(_17892, 0.0001f);
                                    // [sem: expr_sat]
                                    _18186 = saturate((((_17891 - (_18107 * _17917)) + _18178) + _18180) / (_18180 * 2.0f));
                                    _18191 = 1.0f - ((_18186 * _18186) * (3.0f - (_18186 * 2.0f)));
                                    if (!or((_18191 >= 1.0f), or(or(((_17176 & 2) != 0), (_17900 <= 0.0f)), (_18191 <= 0.0f)))) {
                                      _18199 = _17968 * _17919;
                                      _18203 = max(_17899, 0.0001f);
                                      // [sem: expr_sat]
                                      _18227 = saturate(_18191 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18199 * _17922) + _17896) + (_18203 * _18109)), (((_18199 * _17923) + _17897) + (_18203 * _18110)), (((_18199 * _17924) + _17901) + (_18203 * _18111))), 0.0f)).x) * _17900) * saturate(1.0f - abs((_18191 * 2.0f) + -1.0f))));
                                    } else {
                                      _18227 = _18191;  // [sem: expr_sat]
                                    }
                                    _18232 = (((_17861 * _17890) * _18227) + _17802);
                                  }
                                }
                              } else {
                                _18232 = _17802;
                              }
                            } else {
                              _18232 = _17802;
                            }
                          } else {
                            _18232 = _17802;
                          }
                          _18233 = (int)(_17803) + (int)(1);
                          if ((uint)_18233 < (uint)16) {
                            _17802 = _18232;
                            _17803 = _18233;
                            continue;
                          } else {
                            _18236 = _18232;
                          }
                        } else {
                          _18236 = _17802;
                        }
                        break;
                        break;
                      }
                      _18239 = saturate(_18236);  // [sem: _18236_sat]
                    } else {
                      _18239 = 0.0f;  // [sem: _18236_sat]
                    }
                    _18241 = saturate(_18239 + _17789);  // [sem: expr_sat]
                    _18245 = _distanceScale;
                    _18246 = _cloudScatteringCoefficient;
                    _18259 = ((((exp2((((_17517 * -0.0072134747f) * _17518) * _18245) * (_18246 / _18245)) * (saturate(_18239 + _17790) - _18241)) + _18241) * _17518) + _17517);
                    __defer_17516_18258 = true;
                  }
                  if (__defer_17516_18258) {
                    _18260 = _17522 + _17518;
                    _18261 = _17523 + _17519;
                    _18262 = _17524 + _17520;
                    _18263 = _17525 + _17521;
                    _18264 = _17518 * 1.3f;
                    _18265 = _17519 * 1.3f;
                    _18266 = _17520 * 1.3f;
                    _18267 = _17521 * 1.3f;
                    _18268 = (int)(_17526) + (int)(1);
                    if ((uint)_18268 < (uint)6) {
                      _17517 = _18259;
                      _17518 = _18264;
                      _17519 = _18265;
                      _17520 = _18266;
                      _17521 = _18267;
                      _17522 = _18260;
                      _17523 = _18261;
                      _17524 = _18262;
                      _17525 = _18263;
                      _17526 = _18268;
                      continue;
                    } else {
                      _18271 = _18259;
                    }
                  }
                  break;
                  break;
                }
                _18273 = _distanceScale;
                _18277 = _cloudDensityVolumeInfo.y;
                _18281 = _climateTextureOnePixelMeter.x;
                _18282 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _18290 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_16131 / _18281) + _11186) / _11195), (1.0f - (((_16133 / _18282) + _11187) / _11196))), 0.0f);
                _18294 = select(((_18277 & 4) != 0), 1, (((uint)((uint)(_18277)) >> 1) & 1));
                _18295 = _16131 + 50.0f;
                _18296 = _16132 + 200.0f;
                _18297 = _18295 - _17543;
                _18298 = _16133 - _17544;
                _18302 = sqrt((_18297 * _18297) + (_18298 * _18298));
                _18307 = _17552 - (max(((_18302 * _18302) + -400000.0f), 0.0f) * 1e-06f);
                _18309 = _cloudAlpha;
                _18311 = _cloudDetailScale;
                _18312 = _18311 * 0.004f;
                _18313 = _cloudDetailRatio;
                _18314 = _cloudBaseScale;
                _18315 = _18314 * 0.0004f;
                _18316 = _cloudBaseContrast;
                _18317 = _18316 * 10.0f;
                _18318 = _17539 + _18296;
                _18320 = _18318 * _18318;
                _18326 = ((_17540 - _18307) + sqrt(((_18295 * _18295) + _16219) + _18320)) / _17560;
                if (!or((_18326 < 0.0f), (_18326 > 1.0f))) {
                  _18332 = _cloudBaseDensity;
                  _18338 = _cloudSeed;
                  _18340 = _time.x;
                  _18341 = _cloudFlow;
                  _18342 = _cloudScrollMultiplier;
                  _18346 = (((_18342 * 0.001f) * _18341) * _18340) + _18338;
                  _18347 = _18296 - _18307;
                  _18348 = _18315 * _18295;
                  _18350 = _18315 * _16133;
                  _18351 = (_18315 * _18347) - _18346;
                  _18352 = _cloudScroll.x;
                  _18353 = _cloudScroll.y;
                  _18354 = _18314 * -0.0019999999f;
                  _18355 = _18354 * _18352;
                  _18356 = _18354 * _18353;
                  _18363 = _18315 * _18352;
                  _18364 = _18315 * _18353;
                  _18367 = (_18363 * -0.9863413f) - (_18364 * 0.3600427f);
                  _18370 = (_18363 * 0.3600427f) - (_18364 * 0.9863413f);
                  _18384 = 1.0f - sqrt(saturate((1.0f - _18326) * 1.4285715f));
                  _18386 = saturate(_18326 * 10.0f);  // [sem: expr_sat]
                  _18390 = max((_18384 * 0.5f), ((_18384 * _18384) * _18384));
                  _18391 = _18317 + 1.0f;
                  _18393 = (_18290.x + -1.55f) + (saturate((_18332 * 0.5f) + 0.175f) * 3.0f);
                  _18403 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18348 * 0.7f) + 0.37f) + _18367), (_18351 + 0.29f), (((_18350 * 0.7f) + 0.71f) + _18370)), 0.0f)).x) + -0.5f) + (_18393 / _18391)) * ((_18316 * 12.857142f) + 1.2857143f)) - _18390) * _18386;
                  _18410 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_18355 + _18348), _18351, (_18356 + _18350)), 0.0f)).x) + -0.5f) * _18391) + _18393) - _18390) * _18386;
                  if (!and((_18403 <= 0.0f), (_18410 <= 0.0f))) {
                    _18415 = _18312 * _18295;
                    _18417 = _18312 * _16133;
                    _18418 = _18312 / _18315;
                    _18423 = (_18312 * _18347) - (_18418 * _18346);
                    _18432 = saturate(max((_18302 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _18434 = 1.884f - (_18432 * 1.413f);
                    _18435 = _18434 * _18312;
                    _18436 = _18435 * _18295;
                    _18438 = _18435 * _16133;
                    _18442 = -1.2355001f - (_18432 * 0.7065f);
                    _18443 = _18363 * _18442;
                    _18444 = _18364 * _18442;
                    _18452 = (_18435 * _18347) - ((_18346 * 4.355f) * _18418);
                    _18459 = (saturate(_18326 * 4.0f) * 0.8f) + 0.2f;
                    _18460 = _18367 * 1.4285715f;
                    _18461 = _18370 * 1.4285715f;
                    [branch]
                    if (_18403 > 0.0f) {
                      _18484 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18418 * _18460) + _18415), _18423, ((_18418 * _18461) + _18417)), 0.0f)).x)) * _18459) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18443 + (_18434 * _18460)) * _18418) + _18436), _18452, (((_18444 + (_18434 * _18461)) * _18418) + _18438)), 0.0f)).x));
                    } else {
                      _18484 = 0.0f;
                    }
                    _18487 = ((_18432 * 0.4f) + 0.1f) * _18313;
                    _18488 = _18484 * _18487;
                    _18495 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18443 + (_18434 * _18355)) * _18418) + _18436), _18452, (((_18444 + (_18434 * _18356)) * _18418) + _18438)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_18418 * _18355) + _18415), _18423, ((_18418 * _18356) + _18417)), 0.0f)).x))) * _18487) * _18459;
                    _18506 = ((1.0f - ((1.0f - saturate((_18410 - _18495) / (1.0f - _18495))) * (1.0f - saturate((_18403 - _18488) / (1.0f - _18488))))) * _18309);
                  } else {
                    _18506 = 0.0f;
                  }
                } else {
                  _18506 = 0.0f;
                }
                _18507 = _cloudFadeRange;
                _18508 = (_18507 > 1e-05f);
                if (_18508) {
                  _18510 = _cloudNear;
                  _18518 = saturate(((_18302 * (1.0f - _18510)) / max(1e-05f, _18507)) + _18510);  // [sem: expr_sat]
                } else {
                  _18518 = 1.0f;  // [sem: expr_sat]
                }
                _18520 = _cloudDensityVolumeInfo.x;
                _18522 = ((uint)((int)((uint)((uint)(_18520)) + (uint)(-1))) > (uint)15);
                if (!_18522) {
                  _18525 = ((_18277 & 32) != 0);
                  _18527 = 0.0f;
                  _18528 = 0;
                  while(true) {
                    if ((uint)_18528 < (uint)_18520) {
                      if (!((uint)(_18528 & 16) > (uint)15)) {
                        _18536 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[0].x;
                        _18537 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[1].x;
                        _18538 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[2].x;
                        _18540 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[0].y;
                        _18541 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[1].y;
                        _18542 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[2].y;
                        _18544 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[0].z;
                        _18545 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[1].z;
                        _18546 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[2].z;
                        _18548 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[0].w;
                        _18549 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[1].w;
                        _18550 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_18528]._relativeWorldToLocal)[2].w;
                        _18554 = mad(_18544, _16133, mad(_18540, _18296, (_18536 * _18295))) + _18548;
                        _18558 = mad(_18545, _16133, mad(_18541, _18296, (_18537 * _18295))) + _18549;
                        _18562 = mad(_18546, _16133, mad(_18542, _18296, (_18538 * _18295))) + _18550;
                        _18564 = abs(_18558);
                        _18570 = max((abs(_18554) + -0.5f), max((_18564 + -0.5f), (abs(_18562) + -0.5f)));
                        if (!(_18570 >= 0.0f)) {
                          _18574 = __3__37__0__0__g_cloudDensityVolumes[_18528]._shapeParameter.y;
                          _18577 = max((saturate(_18574) * 0.5f), 0.0001f);
                          _18580 = saturate((_18577 + _18570) / _18577);  // [sem: expr_sat]
                          _18585 = 1.0f - ((_18580 * _18580) * (3.0f - (_18580 * 2.0f)));
                          if (!(_18585 <= 0.0f)) {
                            bool __defer_18587_18613 = false;
                            if (!(_18525) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_18554 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_18558 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_18562 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_18528)) << 3))), 0))).x) > 0.5f)) {
                              __defer_18587_18613 = true;
                            } else {
                              _18957 = _18527;
                            }
                            if (__defer_18587_18613) {
                              _18614 = __3__37__0__0__g_cloudDensityVolumes[_18528]._shapeParameter.x;
                              _18615 = __3__37__0__0__g_cloudDensityVolumes[_18528]._shapeParameter.z;
                              _18616 = __3__37__0__0__g_cloudDensityVolumes[_18528]._shapeParameter.w;
                              _18618 = __3__37__0__0__g_cloudDensityVolumes[_18528]._macroNoiseParameter.x;
                              _18619 = __3__37__0__0__g_cloudDensityVolumes[_18528]._macroNoiseParameter.y;
                              _18620 = __3__37__0__0__g_cloudDensityVolumes[_18528]._macroNoiseParameter.z;
                              _18621 = __3__37__0__0__g_cloudDensityVolumes[_18528]._macroNoiseParameter.w;
                              _18623 = __3__37__0__0__g_cloudDensityVolumes[_18528]._detailNoiseParameter.x;
                              _18624 = __3__37__0__0__g_cloudDensityVolumes[_18528]._detailNoiseParameter.y;
                              _18625 = __3__37__0__0__g_cloudDensityVolumes[_18528]._detailNoiseParameter.z;
                              _18626 = __3__37__0__0__g_cloudDensityVolumes[_18528]._detailNoiseParameter.w;
                              _18628 = __3__37__0__0__g_cloudDensityVolumes[_18528]._modeParameter.x;
                              _18629 = __3__37__0__0__g_cloudDensityVolumes[_18528]._modeParameter.y;
                              _18631 = __3__37__0__0__g_cloudDensityVolumes[_18528]._vortexParameter.x;
                              _18632 = __3__37__0__0__g_cloudDensityVolumes[_18528]._vortexParameter.y;
                              _18633 = __3__37__0__0__g_cloudDensityVolumes[_18528]._vortexParameter.z;
                              _18634 = __3__37__0__0__g_cloudDensityVolumes[_18528]._vortexParameter.w;
                              _18636 = __3__37__0__0__g_cloudDensityVolumes[_18528]._spiralParameter.x;
                              _18637 = __3__37__0__0__g_cloudDensityVolumes[_18528]._spiralParameter.y;
                              _18638 = __3__37__0__0__g_cloudDensityVolumes[_18528]._spiralParameter.z;
                              _18639 = __3__37__0__0__g_cloudDensityVolumes[_18528]._spiralParameter.w;
                              _18641 = __3__37__0__0__g_cloudDensityVolumes[_18528]._animationParameter.x;
                              _18642 = __3__37__0__0__g_cloudDensityVolumes[_18528]._animationParameter.y;
                              _18643 = __3__37__0__0__g_cloudDensityVolumes[_18528]._animationParameter.z;
                              _18644 = __3__37__0__0__g_cloudDensityVolumes[_18528]._animationParameter.w;
                              _18646 = __3__37__0__0__g_cloudDensityVolumes[_18528]._flowParameter.x;
                              _18647 = __3__37__0__0__g_cloudDensityVolumes[_18528]._flowParameter.y;
                              _18648 = __3__37__0__0__g_cloudDensityVolumes[_18528]._flowParameter.z;
                              _18650 = __3__37__0__0__g_cloudDensityVolumes[_18528]._tornadoParameter.x;
                              _18651 = __3__37__0__0__g_cloudDensityVolumes[_18528]._tornadoParameter.y;
                              _18652 = __3__37__0__0__g_cloudDensityVolumes[_18528]._tornadoParameter.z;
                              _18653 = __3__37__0__0__g_cloudDensityVolumes[_18528]._tornadoParameter.w;
                              bool __defer_18613_18690 = false;
                              if (_18525) {
                                __defer_18613_18690 = true;
                              } else {
                                _18659 = (max(_18619, 0.0f) * 0.5f) + (max(_18616, 0.0001f) - _18615);
                                if (_18628 == 1) {
                                  _18681 = (((_18659 + 1.001f) + max(_18641, 0.0f)) + (max(_18634, 0.0f) * 0.5f));
                                  _18682 = (1.0f / max(max(_18637, _18638), 0.0001f));
                                } else {
                                  if (_18628 == 2) {
                                    _18681 = ((_18659 + 0.001f) + max(max(_18650, _18651), 0.0001f));
                                    _18682 = 0.0f;
                                  } else {
                                    _18681 = (_18659 + 1.001f);
                                    _18682 = 1.0f;
                                  }
                                }
                                _18683 = _18681 * 0.5f;
                                _18684 = _18682 * _18558;
                                if (_18683 > 0.0f) {
                                  if (dot(float3(_18554, _18684, _18562), float3(_18554, _18684, _18562)) < (_18683 * _18683)) {
                                    __defer_18613_18690 = true;
                                  } else {
                                    _18957 = _18527;
                                  }
                                } else {
                                  _18957 = _18527;
                                }
                              }
                              if (__defer_18613_18690) {
                                _18692 = _time.x;
                                _18697 = sqrt((_18562 * _18562) + (_18554 * _18554)) * 2.0f;
                                _18701 = saturate(1.0f - (_18697 / max(_18632, 0.0001f)));  // [sem: expr_sat]
                                _18702 = _18692 * _18644;
                                _18703 = (_18628 == 1);
                                _18704 = (_18628 == 2);
                                bool __defer_18690_18814 = false;
                                bool __defer_18690_18803 = false;
                                if (_18703) {
                                  _18781 = exp2(log2(_18701) * max(_18639, 0.0001f));
                                  _18783 = max(_18638, 0.0001f);
                                  _18787 = _18558 / (((max(_18637, 0.0001f) - _18783) * _18781) + _18783);
                                  _18794 = (((_18701 * _18701) * _18631) * ((_18697 * _18633) + _18558)) - (_18701 * _18702);
                                  _18795 = sin(_18794);
                                  _18796 = cos(_18794);
                                  _18799 = (_18796 * _18554) - (_18795 * _18562);
                                  _18802 = (_18796 * _18562) + (_18795 * _18554);
                                  if (_18704) {
                                    _18804 = 0.0f;
                                    _18805 = 1.0f;
                                    _18806 = _18781;
                                    _18807 = _18701;
                                    _18808 = _18799;
                                    _18809 = _18787;
                                    _18810 = _18802;
                                    __defer_18690_18803 = true;
                                  } else {
                                    _18815 = _18781;
                                    _18816 = _18799;
                                    _18817 = _18787;
                                    _18818 = _18802;
                                    __defer_18690_18814 = true;
                                  }
                                } else {
                                  if (_18704) {
                                    _18708 = saturate(_18558 + 0.5f);  // [sem: expr_sat]
                                    _18714 = max(_18650, 0.0001f);
                                    _18717 = ((max(_18651, 0.0001f) - _18714) * exp2(log2(_18708) * max(_18652, 0.0001f))) + _18714;
                                    _18719 = atan(_18562 / _18554);
                                    _18722 = (_18554 < 0.0f);
                                    _18723 = (_18554 == 0.0f);
                                    _18724 = (_18562 >= 0.0f);
                                    _18725 = (_18562 < 0.0f);
                                    _18735 = max(((float)((uint)((uint)(_18629)))), 1.0f);
                                    _18736 = _18708 * _18633;
                                    _18747 = _18717 * _18626;
                                    _18749 = max((_18717 - _18747), 0.0f);
                                    _18750 = _18697 - _18749;
                                    _18751 = _18749 * (acos(min(max(cos(((((_18736 * -6.2831855f) - _18702) + select(and(_18723, _18724), 1.5707964f, select(and(_18723, _18725), -1.5707964f, select(and(_18722, _18725), (_18719 + -3.1415927f), select(and(_18722, _18724), (_18719 + 3.1415927f), _18719))))) * _18735) + _18636), -1.0f), 1.0f)) / _18735);
                                    _18756 = _18697 - _18717;
                                    _18765 = saturate(1.0f - (_18697 / _18717));  // [sem: expr_sat]
                                    _18768 = ((_18765 + _18736) * _18631) - _18702;
                                    _18769 = sin(_18768);
                                    _18770 = cos(_18768);
                                    _18804 = ((saturate(_18634) * (((-0.0f - _18756) - _18747) + sqrt((_18750 * _18750) + (_18751 * _18751)))) + _18756);
                                    _18805 = _18717;
                                    _18806 = 0.0f;
                                    _18807 = _18765;
                                    _18808 = ((_18770 * _18554) - (_18769 * _18562));
                                    _18809 = _18558;
                                    _18810 = ((_18770 * _18562) + (_18769 * _18554));
                                    __defer_18690_18803 = true;
                                  } else {
                                    _18815 = 0.0f;
                                    _18816 = _18554;
                                    _18817 = _18558;
                                    _18818 = _18562;
                                    __defer_18690_18814 = true;
                                  }
                                }
                                if (__defer_18690_18803) {
                                  _18830 = _18805;
                                  _18831 = _18806;
                                  _18832 = _18807;
                                  _18833 = _18808;
                                  _18834 = _18809;
                                  _18835 = _18810;
                                  _18836 = max(_18804, ((_18564 * 2.0f) + -1.0f));
                                }
                                if (__defer_18690_18814) {
                                  _18819 = _18816 * 2.0f;
                                  _18820 = _18817 * 2.0f;
                                  _18821 = _18818 * 2.0f;
                                  _18830 = 1.0f;
                                  _18831 = _18815;
                                  _18832 = _18701;
                                  _18833 = _18816;
                                  _18834 = _18817;
                                  _18835 = _18818;
                                  _18836 = (sqrt(((_18820 * _18820) + (_18819 * _18819)) + (_18821 * _18821)) + -1.0f);
                                }
                                if (_18619 > 0.0f) {
                                  _18839 = _18692 * _18642;
                                  _18843 = max(_18618, 0.0001f);
                                  _18861 = (_18836 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18839 * _18646) + _18620) + (_18843 * _18833)), (((_18839 * _18647) + _18621) + (_18843 * _18834)), (((_18839 * _18648) + _18625) + (_18843 * _18835))), 0.0f)).x) + -0.5f) * _18619));
                                } else {
                                  _18861 = _18836;
                                }
                                if (and(_18703, (_18634 > 0.0f))) {
                                  _18866 = atan(_18562 / _18554);
                                  _18869 = (_18554 < 0.0f);
                                  _18870 = (_18554 == 0.0f);
                                  _18871 = (_18562 >= 0.0f);
                                  _18872 = (_18562 < 0.0f);
                                  _18894 = (_18861 - (((_18634 * 0.5f) * _18832) * cos(((((_18697 * _18633) - _18702) + select(and(_18870, _18871), 1.5707964f, select(and(_18870, _18872), -1.5707964f, select(and(_18869, _18872), (_18866 + -3.1415927f), select(and(_18869, _18871), (_18866 + 3.1415927f), _18866))))) * max(((float)((uint)((uint)(_18629)))), 1.0f)) + _18636)));
                                } else {
                                  _18894 = _18861;
                                }
                                if (and(_18704, (_18653 > 0.0f))) {
                                  _18902 = max(_18894, ((_18830 * _18653) - _18697));
                                } else {
                                  _18902 = _18894;
                                }
                                _18904 = max(_18616, 0.0001f);
                                _18910 = saturate((((_18615 - (_18831 * _18641)) + _18902) + _18904) / (_18904 * 2.0f));  // [sem: expr_sat]
                                _18915 = 1.0f - ((_18910 * _18910) * (3.0f - (_18910 * 2.0f)));
                                if (!or((_18915 >= 1.0f), or(or((_18294 == 1), (_18624 <= 0.0f)), (_18915 <= 0.0f)))) {
                                  _18924 = _18692 * _18643;
                                  _18928 = max(_18623, 0.0001f);
                                  // [sem: expr_sat]
                                  _18952 = saturate(_18915 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_18924 * _18646) + _18620) + (_18928 * _18833)), (((_18924 * _18647) + _18621) + (_18928 * _18834)), (((_18924 * _18648) + _18625) + (_18928 * _18835))), 0.0f)).x) * _18624) * saturate(1.0f - abs((_18915 * 2.0f) + -1.0f))));
                                } else {
                                  _18952 = _18915;  // [sem: expr_sat]
                                }
                                _18957 = (((_18585 * _18614) * _18952) + _18527);
                              }
                            }
                          } else {
                            _18957 = _18527;
                          }
                        } else {
                          _18957 = _18527;
                        }
                      } else {
                        _18957 = _18527;
                      }
                      _18958 = (int)(_18528) + (int)(1);
                      if ((uint)_18958 < (uint)16) {
                        _18527 = _18957;
                        _18528 = _18958;
                        continue;
                      } else {
                        _18961 = _18957;
                      }
                    } else {
                      _18961 = _18527;
                    }
                    break;
                    break;
                  }
                  _18964 = saturate(_18961);  // [sem: _18961_sat]
                } else {
                  _18964 = 0.0f;  // [sem: _18961_sat]
                }
                _18967 = _16133 + -50.0f;
                _18968 = _16131 - _17543;
                _18969 = _18967 - _17544;
                _18973 = sqrt((_18968 * _18968) + (_18969 * _18969));
                _18978 = _17552 - (max(((_18973 * _18973) + -400000.0f), 0.0f) * 1e-06f);
                _18985 = ((sqrt(((_18967 * _18967) + _16217) + _18320) - _17539) - _18978) / _17560;
                if (!or((_18985 < 0.0f), (_18985 > 1.0f))) {
                  _18991 = _cloudBaseDensity;
                  _18997 = _cloudSeed;
                  _18999 = _time.x;
                  _19000 = _cloudFlow;
                  _19001 = _cloudScrollMultiplier;
                  _19005 = (((_19001 * 0.001f) * _19000) * _18999) + _18997;
                  _19006 = _18296 - _18978;
                  _19007 = _18315 * _16131;
                  _19009 = _18315 * _18967;
                  _19010 = (_19006 * _18315) - _19005;
                  _19011 = _cloudScroll.x;
                  _19012 = _cloudScroll.y;
                  _19013 = _18314 * -0.0019999999f;
                  _19014 = _19013 * _19011;
                  _19015 = _19013 * _19012;
                  _19022 = _18315 * _19011;
                  _19023 = _18315 * _19012;
                  _19026 = (_19022 * -0.9863413f) - (_19023 * 0.3600427f);
                  _19029 = (_19022 * 0.3600427f) - (_19023 * 0.9863413f);
                  _19043 = 1.0f - sqrt(saturate((1.0f - _18985) * 1.4285715f));
                  _19045 = saturate(_18985 * 10.0f);  // [sem: expr_sat]
                  _19049 = max((_19043 * 0.5f), ((_19043 * _19043) * _19043));
                  _19050 = _18317 + 1.0f;
                  _19052 = (_18290.x + -1.55f) + (saturate((_18991 * 0.5f) + 0.175f) * 3.0f);
                  _19062 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19007 * 0.7f) + 0.37f) + _19026), (_19010 + 0.29f), (((_19009 * 0.7f) + 0.71f) + _19029)), 0.0f)).x) + -0.5f) + (_19052 / _19050)) * ((_18316 * 12.857142f) + 1.2857143f)) - _19049) * _19045;
                  _19069 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_19014 + _19007), _19010, (_19015 + _19009)), 0.0f)).x) + -0.5f) * _19050) + _19052) - _19049) * _19045;
                  if (!and((_19062 <= 0.0f), (_19069 <= 0.0f))) {
                    _19074 = _18312 * _16131;
                    _19076 = _18312 * _18967;
                    _19077 = _18312 / _18315;
                    _19082 = (_19006 * _18312) - (_19077 * _19005);
                    _19091 = saturate(max((_18973 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _19093 = 1.884f - (_19091 * 1.413f);
                    _19094 = _19093 * _18312;
                    _19095 = _19094 * _16131;
                    _19097 = _19094 * _18967;
                    _19101 = -1.2355001f - (_19091 * 0.7065f);
                    _19102 = _19022 * _19101;
                    _19103 = _19023 * _19101;
                    _19111 = (_19094 * _19006) - ((_19005 * 4.355f) * _19077);
                    _19118 = (saturate(_18985 * 4.0f) * 0.8f) + 0.2f;
                    _19119 = _19026 * 1.4285715f;
                    _19120 = _19029 * 1.4285715f;
                    [branch]
                    if (_19062 > 0.0f) {
                      _19143 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_19077 * _19119) + _19074), _19082, ((_19077 * _19120) + _19076)), 0.0f)).x)) * _19118) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19102 + (_19093 * _19119)) * _19077) + _19095), _19111, (((_19103 + (_19093 * _19120)) * _19077) + _19097)), 0.0f)).x));
                    } else {
                      _19143 = 0.0f;
                    }
                    _19146 = ((_19091 * 0.4f) + 0.1f) * _18313;
                    _19147 = _19143 * _19146;
                    _19154 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19102 + (_19093 * _19014)) * _19077) + _19095), _19111, (((_19103 + (_19093 * _19015)) * _19077) + _19097)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_19077 * _19014) + _19074), _19082, ((_19077 * _19015) + _19076)), 0.0f)).x))) * _19146) * _19118;
                    _19165 = ((1.0f - ((1.0f - saturate((_19069 - _19154) / (1.0f - _19154))) * (1.0f - saturate((_19062 - _19147) / (1.0f - _19147))))) * _18309);
                  } else {
                    _19165 = 0.0f;
                  }
                } else {
                  _19165 = 0.0f;
                }
                if (_18508) {
                  _19167 = _cloudNear;
                  _19175 = saturate(((_18973 * (1.0f - _19167)) / max(1e-05f, _18507)) + _19167);  // [sem: expr_sat]
                } else {
                  _19175 = 1.0f;  // [sem: expr_sat]
                }
                if (!_18522) {
                  _19179 = ((_18277 & 32) != 0);
                  _19181 = 0.0f;
                  _19182 = 0;
                  while(true) {
                    if ((uint)_19182 < (uint)_18520) {
                      if (!((uint)(_19182 & 16) > (uint)15)) {
                        _19190 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[0].x;
                        _19191 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[1].x;
                        _19192 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[2].x;
                        _19194 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[0].y;
                        _19195 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[1].y;
                        _19196 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[2].y;
                        _19198 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[0].z;
                        _19199 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[1].z;
                        _19200 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[2].z;
                        _19202 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[0].w;
                        _19203 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[1].w;
                        _19204 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_19182]._relativeWorldToLocal)[2].w;
                        _19208 = mad(_19198, _18967, mad(_19194, _18296, (_19190 * _16131))) + _19202;
                        _19212 = mad(_19199, _18967, mad(_19195, _18296, (_19191 * _16131))) + _19203;
                        _19216 = mad(_19200, _18967, mad(_19196, _18296, (_19192 * _16131))) + _19204;
                        _19218 = abs(_19212);
                        _19224 = max((abs(_19208) + -0.5f), max((_19218 + -0.5f), (abs(_19216) + -0.5f)));
                        if (!(_19224 >= 0.0f)) {
                          _19228 = __3__37__0__0__g_cloudDensityVolumes[_19182]._shapeParameter.y;
                          _19231 = max((saturate(_19228) * 0.5f), 0.0001f);
                          _19234 = saturate((_19231 + _19224) / _19231);  // [sem: expr_sat]
                          _19239 = 1.0f - ((_19234 * _19234) * (3.0f - (_19234 * 2.0f)));
                          if (!(_19239 <= 0.0f)) {
                            bool __defer_19241_19267 = false;
                            if (!(_19179) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_19208 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_19212 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_19216 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_19182)) << 3))), 0))).x) > 0.5f)) {
                              __defer_19241_19267 = true;
                            } else {
                              _19611 = _19181;
                            }
                            if (__defer_19241_19267) {
                              _19268 = __3__37__0__0__g_cloudDensityVolumes[_19182]._shapeParameter.x;
                              _19269 = __3__37__0__0__g_cloudDensityVolumes[_19182]._shapeParameter.z;
                              _19270 = __3__37__0__0__g_cloudDensityVolumes[_19182]._shapeParameter.w;
                              _19272 = __3__37__0__0__g_cloudDensityVolumes[_19182]._macroNoiseParameter.x;
                              _19273 = __3__37__0__0__g_cloudDensityVolumes[_19182]._macroNoiseParameter.y;
                              _19274 = __3__37__0__0__g_cloudDensityVolumes[_19182]._macroNoiseParameter.z;
                              _19275 = __3__37__0__0__g_cloudDensityVolumes[_19182]._macroNoiseParameter.w;
                              _19277 = __3__37__0__0__g_cloudDensityVolumes[_19182]._detailNoiseParameter.x;
                              _19278 = __3__37__0__0__g_cloudDensityVolumes[_19182]._detailNoiseParameter.y;
                              _19279 = __3__37__0__0__g_cloudDensityVolumes[_19182]._detailNoiseParameter.z;
                              _19280 = __3__37__0__0__g_cloudDensityVolumes[_19182]._detailNoiseParameter.w;
                              _19282 = __3__37__0__0__g_cloudDensityVolumes[_19182]._modeParameter.x;
                              _19283 = __3__37__0__0__g_cloudDensityVolumes[_19182]._modeParameter.y;
                              _19285 = __3__37__0__0__g_cloudDensityVolumes[_19182]._vortexParameter.x;
                              _19286 = __3__37__0__0__g_cloudDensityVolumes[_19182]._vortexParameter.y;
                              _19287 = __3__37__0__0__g_cloudDensityVolumes[_19182]._vortexParameter.z;
                              _19288 = __3__37__0__0__g_cloudDensityVolumes[_19182]._vortexParameter.w;
                              _19290 = __3__37__0__0__g_cloudDensityVolumes[_19182]._spiralParameter.x;
                              _19291 = __3__37__0__0__g_cloudDensityVolumes[_19182]._spiralParameter.y;
                              _19292 = __3__37__0__0__g_cloudDensityVolumes[_19182]._spiralParameter.z;
                              _19293 = __3__37__0__0__g_cloudDensityVolumes[_19182]._spiralParameter.w;
                              _19295 = __3__37__0__0__g_cloudDensityVolumes[_19182]._animationParameter.x;
                              _19296 = __3__37__0__0__g_cloudDensityVolumes[_19182]._animationParameter.y;
                              _19297 = __3__37__0__0__g_cloudDensityVolumes[_19182]._animationParameter.z;
                              _19298 = __3__37__0__0__g_cloudDensityVolumes[_19182]._animationParameter.w;
                              _19300 = __3__37__0__0__g_cloudDensityVolumes[_19182]._flowParameter.x;
                              _19301 = __3__37__0__0__g_cloudDensityVolumes[_19182]._flowParameter.y;
                              _19302 = __3__37__0__0__g_cloudDensityVolumes[_19182]._flowParameter.z;
                              _19304 = __3__37__0__0__g_cloudDensityVolumes[_19182]._tornadoParameter.x;
                              _19305 = __3__37__0__0__g_cloudDensityVolumes[_19182]._tornadoParameter.y;
                              _19306 = __3__37__0__0__g_cloudDensityVolumes[_19182]._tornadoParameter.z;
                              _19307 = __3__37__0__0__g_cloudDensityVolumes[_19182]._tornadoParameter.w;
                              bool __defer_19267_19344 = false;
                              if (_19179) {
                                __defer_19267_19344 = true;
                              } else {
                                _19313 = (max(_19273, 0.0f) * 0.5f) + (max(_19270, 0.0001f) - _19269);
                                if (_19282 == 1) {
                                  _19335 = (((_19313 + 1.001f) + max(_19295, 0.0f)) + (max(_19288, 0.0f) * 0.5f));
                                  _19336 = (1.0f / max(max(_19291, _19292), 0.0001f));
                                } else {
                                  if (_19282 == 2) {
                                    _19335 = ((_19313 + 0.001f) + max(max(_19304, _19305), 0.0001f));
                                    _19336 = 0.0f;
                                  } else {
                                    _19335 = (_19313 + 1.001f);
                                    _19336 = 1.0f;
                                  }
                                }
                                _19337 = _19335 * 0.5f;
                                _19338 = _19336 * _19212;
                                if (_19337 > 0.0f) {
                                  if (dot(float3(_19208, _19338, _19216), float3(_19208, _19338, _19216)) < (_19337 * _19337)) {
                                    __defer_19267_19344 = true;
                                  } else {
                                    _19611 = _19181;
                                  }
                                } else {
                                  _19611 = _19181;
                                }
                              }
                              if (__defer_19267_19344) {
                                _19346 = _time.x;
                                _19351 = sqrt((_19216 * _19216) + (_19208 * _19208)) * 2.0f;
                                _19355 = saturate(1.0f - (_19351 / max(_19286, 0.0001f)));  // [sem: expr_sat]
                                _19356 = _19346 * _19298;
                                _19357 = (_19282 == 1);
                                _19358 = (_19282 == 2);
                                bool __defer_19344_19468 = false;
                                bool __defer_19344_19457 = false;
                                if (_19357) {
                                  _19435 = exp2(log2(_19355) * max(_19293, 0.0001f));
                                  _19437 = max(_19292, 0.0001f);
                                  _19441 = _19212 / (((max(_19291, 0.0001f) - _19437) * _19435) + _19437);
                                  _19448 = (((_19355 * _19355) * _19285) * ((_19351 * _19287) + _19212)) - (_19355 * _19356);
                                  _19449 = sin(_19448);
                                  _19450 = cos(_19448);
                                  _19453 = (_19450 * _19208) - (_19449 * _19216);
                                  _19456 = (_19450 * _19216) + (_19449 * _19208);
                                  if (_19358) {
                                    _19458 = 0.0f;
                                    _19459 = 1.0f;
                                    _19460 = _19435;
                                    _19461 = _19355;
                                    _19462 = _19453;
                                    _19463 = _19441;
                                    _19464 = _19456;
                                    __defer_19344_19457 = true;
                                  } else {
                                    _19469 = _19435;
                                    _19470 = _19453;
                                    _19471 = _19441;
                                    _19472 = _19456;
                                    __defer_19344_19468 = true;
                                  }
                                } else {
                                  if (_19358) {
                                    _19362 = saturate(_19212 + 0.5f);  // [sem: expr_sat]
                                    _19368 = max(_19304, 0.0001f);
                                    _19371 = ((max(_19305, 0.0001f) - _19368) * exp2(log2(_19362) * max(_19306, 0.0001f))) + _19368;
                                    _19373 = atan(_19216 / _19208);
                                    _19376 = (_19208 < 0.0f);
                                    _19377 = (_19208 == 0.0f);
                                    _19378 = (_19216 >= 0.0f);
                                    _19379 = (_19216 < 0.0f);
                                    _19389 = max(((float)((uint)((uint)(_19283)))), 1.0f);
                                    _19390 = _19362 * _19287;
                                    _19401 = _19371 * _19280;
                                    _19403 = max((_19371 - _19401), 0.0f);
                                    _19404 = _19351 - _19403;
                                    _19405 = _19403 * (acos(min(max(cos(((((_19390 * -6.2831855f) - _19356) + select(and(_19377, _19378), 1.5707964f, select(and(_19377, _19379), -1.5707964f, select(and(_19376, _19379), (_19373 + -3.1415927f), select(and(_19376, _19378), (_19373 + 3.1415927f), _19373))))) * _19389) + _19290), -1.0f), 1.0f)) / _19389);
                                    _19410 = _19351 - _19371;
                                    _19419 = saturate(1.0f - (_19351 / _19371));  // [sem: expr_sat]
                                    _19422 = ((_19419 + _19390) * _19285) - _19356;
                                    _19423 = sin(_19422);
                                    _19424 = cos(_19422);
                                    _19458 = ((saturate(_19288) * (((-0.0f - _19410) - _19401) + sqrt((_19404 * _19404) + (_19405 * _19405)))) + _19410);
                                    _19459 = _19371;
                                    _19460 = 0.0f;
                                    _19461 = _19419;
                                    _19462 = ((_19424 * _19208) - (_19423 * _19216));
                                    _19463 = _19212;
                                    _19464 = ((_19424 * _19216) + (_19423 * _19208));
                                    __defer_19344_19457 = true;
                                  } else {
                                    _19469 = 0.0f;
                                    _19470 = _19208;
                                    _19471 = _19212;
                                    _19472 = _19216;
                                    __defer_19344_19468 = true;
                                  }
                                }
                                if (__defer_19344_19457) {
                                  _19484 = _19459;
                                  _19485 = _19460;
                                  _19486 = _19461;
                                  _19487 = _19462;
                                  _19488 = _19463;
                                  _19489 = _19464;
                                  _19490 = max(_19458, ((_19218 * 2.0f) + -1.0f));
                                }
                                if (__defer_19344_19468) {
                                  _19473 = _19470 * 2.0f;
                                  _19474 = _19471 * 2.0f;
                                  _19475 = _19472 * 2.0f;
                                  _19484 = 1.0f;
                                  _19485 = _19469;
                                  _19486 = _19355;
                                  _19487 = _19470;
                                  _19488 = _19471;
                                  _19489 = _19472;
                                  _19490 = (sqrt(((_19474 * _19474) + (_19473 * _19473)) + (_19475 * _19475)) + -1.0f);
                                }
                                if (_19273 > 0.0f) {
                                  _19493 = _19346 * _19296;
                                  _19497 = max(_19272, 0.0001f);
                                  _19515 = (_19490 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19493 * _19300) + _19274) + (_19497 * _19487)), (((_19493 * _19301) + _19275) + (_19497 * _19488)), (((_19493 * _19302) + _19279) + (_19497 * _19489))), 0.0f)).x) + -0.5f) * _19273));
                                } else {
                                  _19515 = _19490;
                                }
                                if (and(_19357, (_19288 > 0.0f))) {
                                  _19520 = atan(_19216 / _19208);
                                  _19523 = (_19208 < 0.0f);
                                  _19524 = (_19208 == 0.0f);
                                  _19525 = (_19216 >= 0.0f);
                                  _19526 = (_19216 < 0.0f);
                                  _19548 = (_19515 - (((_19288 * 0.5f) * _19486) * cos(((((_19351 * _19287) - _19356) + select(and(_19524, _19525), 1.5707964f, select(and(_19524, _19526), -1.5707964f, select(and(_19523, _19526), (_19520 + -3.1415927f), select(and(_19523, _19525), (_19520 + 3.1415927f), _19520))))) * max(((float)((uint)((uint)(_19283)))), 1.0f)) + _19290)));
                                } else {
                                  _19548 = _19515;
                                }
                                if (and(_19358, (_19307 > 0.0f))) {
                                  _19556 = max(_19548, ((_19484 * _19307) - _19351));
                                } else {
                                  _19556 = _19548;
                                }
                                _19558 = max(_19270, 0.0001f);
                                _19564 = saturate((((_19269 - (_19485 * _19295)) + _19556) + _19558) / (_19558 * 2.0f));  // [sem: expr_sat]
                                _19569 = 1.0f - ((_19564 * _19564) * (3.0f - (_19564 * 2.0f)));
                                if (!or((_19569 >= 1.0f), or(or((_18294 == 1), (_19278 <= 0.0f)), (_19569 <= 0.0f)))) {
                                  _19578 = _19346 * _19297;
                                  _19582 = max(_19277, 0.0001f);
                                  // [sem: expr_sat]
                                  _19606 = saturate(_19569 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_19578 * _19300) + _19274) + (_19582 * _19487)), (((_19578 * _19301) + _19275) + (_19582 * _19488)), (((_19578 * _19302) + _19279) + (_19582 * _19489))), 0.0f)).x) * _19278) * saturate(1.0f - abs((_19569 * 2.0f) + -1.0f))));
                                } else {
                                  _19606 = _19569;  // [sem: expr_sat]
                                }
                                _19611 = (((_19239 * _19268) * _19606) + _19181);
                              }
                            }
                          } else {
                            _19611 = _19181;
                          }
                        } else {
                          _19611 = _19181;
                        }
                      } else {
                        _19611 = _19181;
                      }
                      _19612 = (int)(_19182) + (int)(1);
                      if ((uint)_19612 < (uint)16) {
                        _19181 = _19611;
                        _19182 = _19612;
                        continue;
                      } else {
                        _19615 = _19611;
                      }
                    } else {
                      _19615 = _19181;
                    }
                    break;
                    break;
                  }
                  _19618 = saturate(_19615);  // [sem: _19615_sat]
                } else {
                  _19618 = 0.0f;  // [sem: _19615_sat]
                }
                _19625 = max(_17161, (_18273 * _18271));
                _19626 = ((_18273 * 20.0f) * (saturate(_19618 + (_19175 * _19165)) + saturate(_18964 + (_18518 * _18506))));
              } else {
                _17182 = 0.0f;
                _17183 = 0.0f;
                _17184 = 0;
                while(true) {
                  if ((uint)_17184 < (uint)_16582) {
                    if (!((((int)((uint)(1) << _17184)) & _10994) == 0)) {
                      _17193 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[0].x;
                      _17194 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[1].x;
                      _17195 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[2].x;
                      _17197 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[0].y;
                      _17198 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[1].y;
                      _17199 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[2].y;
                      _17201 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[0].z;
                      _17202 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[1].z;
                      _17203 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[2].z;
                      _17205 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[0].w;
                      _17206 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[1].w;
                      _17207 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_17184]._relativeWorldToLocal)[2].w;
                      _17211 = mad(_17201, _16133, mad(_17197, _16132, (_17193 * _16131))) + _17205;
                      _17215 = mad(_17202, _16133, mad(_17198, _16132, (_17194 * _16131))) + _17206;
                      _17219 = mad(_17203, _16133, mad(_17199, _16132, (_17195 * _16131))) + _17207;
                      if (!or(or((abs(_17211) >= 0.5f), (abs(_17215) >= 0.5f)), (abs(_17219) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _17243 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_17211 + 0.5f), 0.03125f), 0.96875f), min(max((_17215 + 0.5f), 0.03125f), 0.96875f), ((min(max((_17219 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_17184))))) * 0.0625f)), 0.0f);
                        _17249 = max(_17182, _17243.x);
                        _17250 = max(_17183, _17243.y);
                      } else {
                        _17249 = _17182;
                        _17250 = _17183;
                      }
                    } else {
                      _17249 = _17182;
                      _17250 = _17183;
                    }
                    _17251 = (int)(_17184) + (int)(1);
                    if ((uint)_17251 < (uint)16) {
                      _17182 = _17249;
                      _17183 = _17250;
                      _17184 = _17251;
                      continue;
                    } else {
                      _17254 = _17249;
                      _17255 = _17250;
                    }
                  } else {
                    _17254 = _17182;
                    _17255 = _17183;
                  }
                  break;
                  break;
                }
                _17264 = max(_17142, 1e-20f);
                _19625 = max(_17161, ((log2(max((1.0f - _17254), 0.0019607844f)) * -1.3862944f) / _17264));
                _19626 = ((log2(max((1.0f - _17255), 0.0019607844f)) * -1.3862944f) / _17264);
              }
            } else {
              _19625 = _17161;
              _19626 = _17165;
            }
          }
          _19627 = dot(float3(_16223, _16224, _16225), float3(_16342, _16343, _16344));
          _19628 = _atmosphereThickness;
          _19631 = min(max(_16345, 16.0f), (_19628 + -16.0f));
          _19639 = max(_19631, 0.0f);
          _19641 = _earthRadius;
          _19648 = (-0.0f - sqrt(((_19641 * 2.0f) + _19639) * _19639)) / (_19641 + _19639);
          if (_19627 > _19648) {
            _19671 = ((exp2(log2(saturate((_19627 - _19648) / (1.0f - _19648))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _19671 = ((exp2(log2(saturate((_19648 - _19627) / (_19648 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _19673 = (exp2(log2(saturate((_19631 + -16.0f) / (_19628 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _19676 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_19673, _19671), 0.0f);
          _19679 = dot(float3(_16223, _16224, _16225), float3(_16338, _16339, _16340));
          if (_19679 > _19648) {
            _19702 = ((exp2(log2(saturate((_19679 - _19648) / (1.0f - _19648))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _19702 = ((exp2(log2(saturate((_19648 - _19679) / (_19648 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _19703 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_19673, _19702), 0.0f);
          _19707 = _volumeFogScatterColor.x;
          _19708 = _volumeFogScatterColor.y;
          _19709 = _volumeFogScatterColor.z;
          if (_16215 > 1e-06f) {
            _19715 = (_16215 / max(_16215, 1e-06f));
          } else {
            _19715 = 1.0f;
          }
          _19724 = ((_16355 + _16065) * 12.5f) + _16080;
          _19725 = ((_16356 + _16066) * 12.5f) + _16081;
          _19726 = ((_16215 + _16067) * 12.5f) + _16092;
          _19727 = ((_17091 + _16068) * 12.5f) + _16083;
          _19728 = _19727 + _19726;
          _19729 = _19676.x + _19724;
          _19733 = _rayleighScatteringColor;
          _19736 = (float)((uint)((uint)(((uint)((uint)(_19733)) >> 16) & 255)));
          _19739 = (float)((uint)((uint)(((uint)((uint)(_19733)) >> 8) & 255)));
          _19741 = (float)((uint)((uint)(_19733 & 255)));
          _19745 = _mieAerosolDensity;
          _19746 = _mieAerosolAbsorption;
          _19748 = _19745 * 2e-05f;
          _19749 = _19748 * (_19746 + 1.0f);
          _19752 = _ozoneRatio;
          _19757 = _cloudScatteringCoefficient;
          _19758 = _distanceScale;
          _19759 = _19757 / _19758;
          _19760 = _19759 * (_19625 + _19728);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _19761 = SkySpectralRayleighBeta(_rayleighScatteringColor).r + (_19752 * SKY_OZONE_1);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _19763 = _19760 + (_19749 * (_19676.y + _19725));
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _19765 = SkySpectralRayleighBeta(_rayleighScatteringColor).g + (_19752 * SKY_OZONE_2);
          _19768 = SkySpectralRayleighBeta(_rayleighScatteringColor).b + (_19752 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _19774 = exp2(((_19761 * _19729) + _19763) * -1.442695f);
          _19775 = exp2(((_19765 * _19729) + _19763) * -1.442695f);
          _19776 = exp2(((_19768 * _19729) + _19763) * -1.442695f);
          _19792 = _19759 * _19758;
          _19799 = exp2(log2(1.0f - exp2((_19792 * -14.42695f) * _16215)) * 1.25f);
          _19803 = 1.0f - exp2((_19792 * -288.539f) * _17091);
          _19805 = _16355 * 4.901961e-06f;
          _19806 = (_10671 * 0.059683103f) * _19805;
          _19810 = _16215 * 64.0f;
          _19812 = _19799 * (_19810 * _10681);
          _19818 = _19803 * ((_10699 * 2.0f) * _17091);
          _19825 = _19759 * 25.0f;
          _19833 = (_19759 * (_19626 + _19728)) + (_19749 * _19725);
          _19842 = exp2(((_19761 * _19724) + _19833) * -1.442695f);
          _19843 = exp2(((_19765 * _19724) + _19833) * -1.442695f);
          _19844 = exp2(((_19768 * _19724) + _19833) * -1.442695f);
          _19857 = ((_19843 * 0.33951f) + (_19842 * 0.61312f)) + (_19844 * 0.04737f);
          _19858 = ((_19843 * 0.91636f) + (_19842 * 0.0702f)) + (_19844 * 0.01345f);
          _19859 = ((_19843 * 0.10958f) + (_19842 * 0.02062f)) + (_19844 * 0.8698f);
          _19860 = _19736 * _19805;
          _19861 = _19739 * _19805;
          _19862 = _19741 * _19805;
          _19863 = _17091 + _16215;
          _19864 = _19825 * _19863;
          _19886 = _19703.x + _19724;
          _19890 = _19760 + (_19749 * (_19703.y + _19725));
          _19899 = exp2(((_19761 * _19886) + _19890) * -1.442695f);
          _19900 = exp2(((_19765 * _19886) + _19890) * -1.442695f);
          _19901 = exp2(((_19768 * _19886) + _19890) * -1.442695f);
          _19914 = ((_19900 * 0.33951f) + (_19899 * 0.61312f)) + (_19901 * 0.04737f);
          _19915 = ((_19900 * 0.91636f) + (_19899 * 0.0702f)) + (_19901 * 0.01345f);
          _19916 = ((_19900 * 0.10958f) + (_19899 * 0.02062f)) + (_19901 * 0.8698f);
          _19917 = _10766 * 0.059683103f;
          _19921 = _miePhaseConst;
          _19922 = _19921 * _19921;
          _19936 = _mieScatterColor.x;
          _19937 = _mieScatterColor.y;
          _19938 = _mieScatterColor.z;
          _19939 = _16356 * _19748;
          _19942 = ((_19939 * 0.07957747f) * (((1.0f - _19922) * 3.0f) / ((_19922 + 2.0f) * 2.0f))) * (_10766 / exp2(log2((_19922 + 1.0f) - (_19921 * _10767)) * 1.5f));
          _19947 = _19799 * (_19810 * _10774);
          _19953 = ((_10782 * 2.0f) * _17091) * _19803;
          _19960 = _19857 * _16334;
          _19961 = _19858 * _16335;
          _19962 = _19859 * _16336;
          _19966 = _19759 * _19863;
          _20007 = _11166;
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's moon-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix, the single-scatter term against the moon transmittance
          //              triple (_19899/_19900/_19901) and the multi-scatter gather against the sun
          //              transmittance triple (_19842/_19843/_19844) the game mixes it with, with the
          //              per-wavelength gather weight folded into the beta arguments. Cloud, Mie and
          //              the cloud/fog share of the gather keep the vanilla matrix, as does
          //              transmittance. Each Off arm is the complete native expression.
          _20008 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(0, _19899, _19900, _19901, _19736, _19739, _19741, (_19917 * _19805)) + SKY_RAY_INSCATTER(0, _19842, _19843, _19844, (_19736 * _16334), (_19739 * _16335), (_19741 * _16336), _19805)) + _16074) + (((((_19942 * _19936) + ((_19953 + (_19947 * _19715)) * _19759)) * _19914) + (_19960 * ((_19936 * _19939) + (_19966 * _19715)))) * 25.0f))
            : (((_19860 * ((_19914 * _19917) + _19960)) + _16074) + (((((_19942 * _19936) + ((_19953 + (_19947 * _19715)) * _19759)) * _19914) + (_19960 * ((_19936 * _19939) + (_19966 * _19715)))) * 25.0f));
          _20009 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(1, _19899, _19900, _19901, _19736, _19739, _19741, (_19917 * _19805)) + SKY_RAY_INSCATTER(1, _19842, _19843, _19844, (_19736 * _16334), (_19739 * _16335), (_19741 * _16336), _19805)) + _16075) + (((((_19942 * _19937) + ((_19953 + (_19947 * _19715)) * _19759)) * _19915) + (_19961 * ((_19937 * _19939) + (_19966 * _19715)))) * 25.0f))
            : (((_19861 * ((_19915 * _19917) + _19961)) + _16075) + (((((_19942 * _19937) + ((_19953 + (_19947 * _19715)) * _19759)) * _19915) + (_19961 * ((_19937 * _19939) + (_19966 * _19715)))) * 25.0f));
          _20010 = SPECTRAL_SKY_AMBIENT
            ? (((SKY_RAY_INSCATTER(2, _19899, _19900, _19901, _19736, _19739, _19741, (_19917 * _19805)) + SKY_RAY_INSCATTER(2, _19842, _19843, _19844, (_19736 * _16334), (_19739 * _16335), (_19741 * _16336), _19805)) + _16076) + (((((_19942 * _19938) + ((_19953 + (_19947 * _19715)) * _19759)) * _19916) + (_19962 * ((_19938 * _19939) + (_19966 * _19715)))) * 25.0f))
            : (((_19862 * ((_19916 * _19917) + _19962)) + _16076) + (((((_19942 * _19938) + ((_19953 + (_19947 * _19715)) * _19759)) * _19916) + (_19962 * ((_19938 * _19939) + (_19966 * _19715)))) * 25.0f));
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          // RenoDX: >>> [Patch: SpectralSkyAmbient] [Version: 1.16.00]
          // Description: Converts this region's sun-path Rayleigh in-scatter per wavelength through
          //              the spectral matrix instead of collapsing each output row onto its own
          //              channel, the single-scatter term against the view transmittance triple
          //              (_19774/_19775/_19776) and the multi-scatter gather against the sun
          //              transmittance triple (_19842/_19843/_19844), with the per-wavelength gather
          //              weight folded into the beta arguments. Volume fog, cloud and the cloud/fog
          //              share of the gather carry display-referred colour and keep the vanilla
          //              matrix, as does transmittance. Each Off arm is the complete native
          //              expression.
          _20011 = SPECTRAL_SKY_AMBIENT
            ? (((((_19825 * ((_19812 * _19715) + (_19818 * _19707))) * SKY_VAN_DOT(0, _19774, _19775, _19776)) + SKY_RAY_INSCATTER(0, _19774, _19775, _19776, _19736, _19739, _19741, _19806) + SKY_RAY_INSCATTER(0, _19842, _19843, _19844, (_19736 * _16331), (_19739 * _16332), (_19741 * _16333), _19805) + (((_19864 * _19715) * _16331) * _19857)) * _10660) + _16077)
            : (((((((_19864 * _19715) + _19860) * _16331) * _19857) + ((((_19775 * 0.33951f) + (_19774 * 0.61312f)) + (_19776 * 0.04737f)) * ((_19825 * ((_19812 * _19715) + (_19818 * _19707))) + (_19736 * _19806)))) * _10660) + _16077);
          _20012 = SPECTRAL_SKY_AMBIENT
            ? (((((_19825 * ((_19812 * _19715) + (_19818 * _19708))) * SKY_VAN_DOT(1, _19774, _19775, _19776)) + SKY_RAY_INSCATTER(1, _19774, _19775, _19776, _19736, _19739, _19741, _19806) + SKY_RAY_INSCATTER(1, _19842, _19843, _19844, (_19736 * _16331), (_19739 * _16332), (_19741 * _16333), _19805) + (((_19864 * _19715) * _16332) * _19858)) * _10660) + _16078)
            : (((((((_19864 * _19715) + _19861) * _16332) * _19858) + ((((_19775 * 0.91636f) + (_19774 * 0.0702f)) + (_19776 * 0.01345f)) * ((_19825 * ((_19812 * _19715) + (_19818 * _19708))) + (_19739 * _19806)))) * _10660) + _16078);
          _20013 = SPECTRAL_SKY_AMBIENT
            ? (((((_19825 * ((_19812 * _19715) + (_19818 * _19709))) * SKY_VAN_DOT(2, _19774, _19775, _19776)) + SKY_RAY_INSCATTER(2, _19774, _19775, _19776, _19736, _19739, _19741, _19806) + SKY_RAY_INSCATTER(2, _19842, _19843, _19844, (_19736 * _16331), (_19739 * _16332), (_19741 * _16333), _19805) + (((_19864 * _19715) * _16333) * _19859)) * _10660) + _16079)
            : (((((((_19864 * _19715) + _19862) * _16333) * _19859) + ((((_19775 * 0.10958f) + (_19774 * 0.02062f)) + (_19776 * 0.8698f)) * ((_19825 * ((_19812 * _19715) + (_19818 * _19709))) + (_19741 * _19806)))) * _10660) + _16079);
          // RenoDX: <<< [Patch: SpectralSkyAmbient]
          _20014 = _19724;
          _20015 = _19725;
          _20016 = _19726;
          _20017 = _19727;
        } else {
          _20007 = _11166;
          _20008 = _16074;
          _20009 = _16075;
          _20010 = _16076;
          _20011 = _16077;
          _20012 = _16078;
          _20013 = _16079;
          _20014 = _16080;
          _20015 = _16081;
          _20016 = _16092;
          _20017 = _16083;
        }
      } else {
        _20007 = 0.0f;
        _20008 = 0.0f;
        _20009 = 0.0f;
        _20010 = 0.0f;
        _20011 = 0.0f;
        _20012 = 0.0f;
        _20013 = 0.0f;
        _20014 = 0.0f;
        _20015 = 0.0f;
        _20016 = 0.0f;
        _20017 = 0.0f;
      }
      if (_20007 < _10488) {
        _20023 = (_10488 * _71) + _10468;
        _20024 = (_10488 * _73) + _10471;
        _20026 = _distanceScale;
        _20028 = min((_20026 * _20007), _10488);
        _20032 = (_20028 * _71) + _10468;
        _20033 = (_20028 * _73) + _10471;
        _20035 = _sunDirection.x;
        _20036 = _sunDirection.y;
        _20037 = _sunDirection.z;
        _20039 = _earthRadius;
        _20040 = _20039 + _10469;
        _20041 = _20040 + (_20028 * _66);
        _20047 = sqrt(((_20033 * _20033) + (_20032 * _20032)) + (_20041 * _20041));
        _20048 = _20032 / _20047;
        _20049 = _20041 / _20047;
        _20050 = _20033 / _20047;
        _20053 = dot(float3(_20048, _20049, _20050), float3(_71, _66, _73));
        _20055 = dot(float3(_71, _66, _73), float3(_20035, _20036, _20037));
        _20057 = _atmosphereThickness;
        _20058 = _20057 + -16.0f;
        _20060 = min(max(max((_20047 - _20039), 0.01f), 16.0f), _20058);
        _20062 = _20057 + -32.0f;
        _20068 = max(_20060, 0.0f);
        _20069 = _20039 * 2.0f;
        _20075 = (-0.0f - sqrt((_20068 + _20069) * _20068)) / (_20068 + _20039);
        _20076 = (_20053 > _20075);
        if (_20076) {
          _20098 = ((exp2(log2(saturate((_20053 - _20075) / (1.0f - _20075))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20098 = ((exp2(log2(saturate((_20075 - _20053) / (_20075 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20100 = (exp2(log2(saturate((_20060 + -16.0f) / _20062)) * 0.5f) * 0.96875f) + 0.015625f;
        _20105 = (1.0f - exp2(-1.1541561f - (dot(float3(_20048, _20049, _20050), float3(_20035, _20036, _20037)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _20108 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20098, _20105), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _20113 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20098, _20105), 0.0f);
        _20118 = _miePhaseConst;
        _20120 = (_20055 * _20055) + 1.0f;
        _20121 = _20120 * 0.059683103f;
        _20125 = _20118 * _20118;
        _20131 = _20125 + 1.0f;
        _20132 = _20118 * 2.0f;
        _20139 = (((1.0f - _20125) * 3.0f) / ((_20125 + 2.0f) * 2.0f)) * 0.07957747f;
        _20140 = (_20120 / exp2(log2(_20131 - (_20132 * _20055)) * 1.5f)) * _20139;
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _20145 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20098, _20105), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _20150 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20098, _20105), 0.0f);
        _20154 = _20040 + (_10488 * _66);
        _20160 = sqrt(((_20024 * _20024) + (_20023 * _20023)) + (_20154 * _20154));
        _20161 = _20023 / _20160;
        _20162 = _20154 / _20160;
        _20163 = _20024 / _20160;
        _20166 = dot(float3(_20161, _20162, _20163), float3(_71, _66, _73));
        _20169 = min(max(max((_20160 - _20039), 0.01f), 16.0f), _20058);
        _20176 = max(_20169, 0.0f);
        _20182 = (-0.0f - sqrt((_20176 + _20069) * _20176)) / (_20176 + _20039);
        _20183 = (_20166 > _20182);
        if (_20183) {
          _20205 = ((exp2(log2(saturate((_20166 - _20182) / (1.0f - _20182))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20205 = ((exp2(log2(saturate((_20182 - _20166) / (_20182 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20207 = (exp2(log2(saturate((_20169 + -16.0f) / _20062)) * 0.5f) * 0.96875f) + 0.015625f;
        _20212 = (1.0f - exp2(-1.1541561f - (dot(float3(_20161, _20162, _20163), float3(_20035, _20036, _20037)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _20213 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20205, _20212), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _20217 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20205, _20212), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _20227 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20205, _20212), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _20231 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20205, _20212), 0.0f);
        _20244 = dot(float3(_20032, _20041, _20033), float3(_71, _66, _73));
        _20245 = _20244 / _20047;
        _20246 = _20028 - _10488;
        _20247 = _20246 * _71;
        _20248 = _20246 * _66;
        _20249 = _20246 * _73;
        _20255 = sqrt(((_20247 * _20247) + (_20248 * _20248)) + (_20249 * _20249));
        _20256 = _rayleighScaledHeight;
        _20257 = _mieScaledHeight;
        _20262 = sqrt((0.5f / _20256) * _20047);
        _20263 = sqrt((0.5f / _20257) * _20047);
        _20265 = (_20255 + _20244) / _20047;
        _20266 = _20262 * _20245;
        _20267 = _20265 * _20262;
        _20268 = _20263 * _20245;
        _20269 = _20265 * _20263;
        _20290 = (float)((int)((int)((int)(uint)((int)(_20266 > 0.0f))) - (int)((int)(uint)((int)(_20266 < 0.0f)))));
        _20291 = (float)((int)((int)((int)(uint)((int)(_20267 > 0.0f))) - (int)((int)(uint)((int)(_20267 < 0.0f)))));
        _20292 = (float)((int)((int)((int)(uint)((int)(_20268 > 0.0f))) - (int)((int)(uint)((int)(_20268 < 0.0f)))));
        _20293 = (float)((int)((int)((int)(uint)((int)(_20269 > 0.0f))) - (int)((int)(uint)((int)(_20269 < 0.0f)))));
        _20294 = _20266 * _20266;
        _20295 = _20268 * _20268;
        _20296 = (_20291 > _20290);
        if (_20296) {
          _20301 = exp2(_20294 * 1.442695f);
        } else {
          _20301 = 0.0f;
        }
        _20302 = (_20293 > _20292);
        if (_20302) {
          _20307 = exp2(_20295 * 1.442695f);
        } else {
          _20307 = 0.0f;
        }
        _20338 = -0.0f - _20255;
        _20344 = ((_20255 / (_20047 * 2.0f)) + _20245) * 1.442695f;
        _20351 = _20047 * 6.2831f;
        _20356 = _20039 - _20047;
        _20363 = exp2((_20356 / _20256) * 1.442695f) * sqrt(_20256 * _20351);
        _20364 = dot(float2((_20290 / (sqrt((_20294 * 1.52f) + 4.0f) + (abs(_20266) * 2.3193f))), (exp2(_20344 * (_20338 / _20256)) * (_20291 / (sqrt(((_20267 * _20267) * 1.52f) + 4.0f) + (abs(_20267) * 2.3193f))))), float2(1.0f, -1.0f));
        _20365 = dot(float2((_20292 / (sqrt((_20295 * 1.52f) + 4.0f) + (abs(_20268) * 2.3193f))), (exp2(_20344 * (_20338 / _20257)) * (_20293 / (sqrt(((_20269 * _20269) * 1.52f) + 4.0f) + (abs(_20269) * 2.3193f))))), float2(1.0f, -1.0f));
        _20368 = (_20364 + _20301) * _20363;
        _20370 = _rayleighScatteringColor;
        _20382 = _mieAerosolDensity;
        _20383 = _mieAerosolAbsorption;
        _20388 = ((_20383 + 1.0f) * _20382) * ((sqrt(_20257 * _20351) * 2e-05f) * exp2((_20356 / _20257) * 1.442695f));
        _20389 = _20388 * (_20365 + _20307);
        _20390 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        float3 _rndx_beta_16787 = SkySpectralRayleighBeta(_20370);
        _20394 = _rndx_beta_16787.r + (_20390 * SKY_OZONE_1);
        _20397 = _rndx_beta_16787.g + (_20390 * SKY_OZONE_2);
        _20400 = _rndx_beta_16787.b + (_20390 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _20428 = _moonDirection.x;
        _20429 = _moonDirection.y;
        _20430 = _moonDirection.z;
        _20432 = dot(float3(_71, _66, _73), float3(_20428, _20429, _20430));
        if (_20076) {
          _20454 = ((exp2(log2(saturate((_20053 - _20075) / (1.0f - _20075))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20454 = ((exp2(log2(saturate((_20075 - _20053) / (_20075 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20459 = (1.0f - exp2(-1.1541561f - (dot(float3(_20048, _20049, _20050), float3(_20428, _20429, _20430)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _20460 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20454, _20459), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _20464 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20454, _20459), 0.0f);
        _20469 = (_20432 * _20432) + 1.0f;
        _20470 = _20469 * 0.059683103f;
        _20480 = (_20469 / exp2(log2(_20131 - (_20132 * _20432)) * 1.5f)) * _20139;
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _20484 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20454, _20459), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _20488 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20100, _20454, _20459), 0.0f);
        if (_20183) {
          _20514 = ((exp2(log2(saturate((_20166 - _20182) / (1.0f - _20182))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _20514 = ((exp2(log2(saturate((_20182 - _20166) / (_20182 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _20519 = (1.0f - exp2(-1.1541561f - (dot(float3(_20161, _20162, _20163), float3(_20428, _20429, _20430)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _20520 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20514, _20519), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _20524 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20514, _20519), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _20534 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20514, _20519), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _20538 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_20207, _20514, _20519), 0.0f);
        if (_20296) {
          _20555 = exp2(_20294 * 1.442695f);
        } else {
          _20555 = 0.0f;
        }
        if (_20302) {
          _20560 = exp2(_20295 * 1.442695f);
        } else {
          _20560 = 0.0f;
        }
        _20563 = (_20555 + _20364) * _20363;
        _20564 = _20388 * (_20560 + _20365);
        _20596 = max(0.0f, (((((_20140 * _20113.x) + (_20108.x * _20121)) + _20145.x) + _20150.x) - (exp2(((_20394 * _20368) + _20389) * -1.442695f) * ((((_20217.x * _20140) + (_20213.x * _20121)) + _20227.x) + _20231.x))));
        _20597 = max(0.0f, (((((_20140 * _20113.y) + (_20108.y * _20121)) + _20145.y) + _20150.y) - (exp2(((_20397 * _20368) + _20389) * -1.442695f) * ((((_20217.y * _20140) + (_20213.y * _20121)) + _20227.y) + _20231.y))));
        _20598 = max(0.0f, (((((_20140 * _20113.z) + (_20108.z * _20121)) + _20145.z) + _20150.z) - (exp2(((_20400 * _20368) + _20389) * -1.442695f) * ((((_20217.z * _20140) + (_20213.z * _20121)) + _20227.z) + _20231.z))));
        _20599 = max(0.0f, (((((_20480 * _20464.x) + (_20460.x * _20470)) + _20484.x) + _20488.x) - (exp2((_20564 + (_20563 * _20394)) * -1.442695f) * ((((_20524.x * _20480) + (_20520.x * _20470)) + _20534.x) + _20538.x))));
        _20600 = max(0.0f, (((((_20480 * _20464.y) + (_20460.y * _20470)) + _20484.y) + _20488.y) - (exp2((_20564 + (_20563 * _20397)) * -1.442695f) * ((((_20524.y * _20480) + (_20520.y * _20470)) + _20534.y) + _20538.y))));
        _20601 = max(0.0f, (((((_20480 * _20464.z) + (_20460.z * _20470)) + _20484.z) + _20488.z) - (exp2((_20564 + (_20563 * _20400)) * -1.442695f) * ((((_20524.z * _20480) + (_20520.z * _20470)) + _20534.z) + _20538.z))));
      } else {
        _20596 = 0.0f;
        _20597 = 0.0f;
        _20598 = 0.0f;
        _20599 = 0.0f;
        _20600 = 0.0f;
        _20601 = 0.0f;
      }
      _20604 = _rayleighScatteringColor;
      _20617 = _mieAerosolDensity;
      _20618 = _mieAerosolAbsorption;
      _20624 = _ozoneRatio;
      _20629 = _cloudScatteringCoefficient;
      _20630 = _distanceScale;
      _20635 = ((_20629 / _20630) * (_20017 + _20016)) + (((_20015 * 2e-05f) * _20617) * (_20618 + 1.0f));
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      float3 _rndx_beta_16166 = SkySpectralRayleighBeta(_20604);
      _20646 = exp2((((_rndx_beta_16166.r + (_20624 * SKY_OZONE_1)) * _20014) + _20635) * -1.442695f);
      _20647 = exp2((((_rndx_beta_16166.g + (_20624 * SKY_OZONE_2)) * _20014) + _20635) * -1.442695f);
      _20648 = exp2((_20635 + (((_20624 * SKY_OZONE_3) + _rndx_beta_16166.b) * _20014)) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _20667 = (((_20596 * _10660) * _20646) + _20011) + (((_20646 * _20599) + _20008) * _10763);
      _20668 = (((_20597 * _10660) * _20647) + _20012) + (((_20647 * _20600) + _20009) * _10763);
      _20669 = (((_20598 * _10660) * _20648) + _20013) + (((_20648 * _20601) + _20010) * _10763);
      _20686 = _atmosphereSeaBaseline;
      _20688 = _viewPos.y;
      if (!((_20686 - _20688) <= 0.0f)) {
        _20697 = saturate(max(0.0f, (((-0.0f - _10469) - (_66 * _10464)) + _20686)) * 2.0f);  // [sem: expr_sat]
        _20706 = (((1.0f - ((_20697 * _20697) * (3.0f - (_20697 * 2.0f)))) * 0.98f) + 0.02f);
      } else {
        _20706 = 1.0f;
      }
      _20713 = (_20706 * (((_20668 * 0.33951f) + (_20667 * 0.61312f)) + (_20669 * 0.04737f)));
      _20714 = (_20706 * (((_20668 * 0.91636f) + (_20667 * 0.0702f)) + (_20669 * 0.01345f)));
      _20715 = (_20706 * (((_20668 * 0.10958f) + (_20667 * 0.02062f)) + (_20669 * 0.8698f)));
    } else {
      _20713 = 0.0f;
      _20714 = 0.0f;
      _20715 = 0.0f;
    }
    __defer_10432_20712 = true;
  } else {
    if (_86 == 5) {
      _20713 = _10445;
      _20714 = _10446;
      _20715 = _10447;
      __defer_10432_20712 = true;
    }
  }
  if (__defer_10432_20712) {
    _20716 = max(0.0f, _20713);
    _20717 = max(0.0f, _20714);
    _20718 = max(0.0f, _20715);
    _20719 = _66 * -0.488603f;
    _20720 = _73 * 0.488603f;
    _20721 = _71 * -0.488603f;
    _20723 = (_71 * 1.092548f) * _66;
    _20724 = _73 * -1.092548f;
    _20725 = _20724 * _66;
    _20728 = ((_73 * _73) * 0.94617593f) + -0.315392f;
    _20729 = _20724 * _71;
    _20733 = ((_71 * _71) - (_66 * _66)) * 0.546274f;
    _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * 0.282095f);
    _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20719);
    _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20720);
    _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20721);
    _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20723);
    _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20725);
    _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20728);
    _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20716 * _20729);
    _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_20716 * _20733);
    _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * 0.282095f);
    _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20719);
    _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20720);
    _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20721);
    _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20723);
    _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20725);
    _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20728);
    _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20717 * _20729);
    _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_20717 * _20733);
    _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * 0.282095f);
    _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20719);
    _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20720);
    _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20721);
    _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20723);
    _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20725);
    _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20728);
    _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = (_20718 * _20729);
    _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = (_20718 * _20733);
    _20837 = _viewDir.x;
    _20838 = _viewDir.y;
    _20839 = _viewDir.z;
    _20840 = dot(float3(_20837, _20838, _20839), float3(_71, _66, _73));
    _20842 = _miePhaseConst;
    _20843 = _20842 * _20842;
    _20860 = ((((1.0f - _20843) * 3.0f) / ((_20843 + 2.0f) * 2.0f)) * 0.07957747f) * (((_20840 * _20840) + 1.0f) / exp2(log2((_20843 + 1.0f) - ((_20840 * 2.0f) * _20842)) * 1.5f));
    _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_20860 * _20713);
    _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_20860 * _20714);
    _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = (_20860 * _20715);
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 1) == 0) {
      _20903 = (uint)(SV_DispatchThreadID.x) + (uint)(1);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_20903), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_20903), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_20903)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_20903), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_20903)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_20903)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_20903)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 3) == 0) {
      _21082 = (uint)(SV_DispatchThreadID.x) + (uint)(2);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21082), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21082), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21082)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21082), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21082)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21082)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21082)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 7) == 0) {
      _21261 = (uint)(SV_DispatchThreadID.x) + (uint)(4);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21261), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21261), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21261)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21261), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21261)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21261)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21261)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 15) == 0) {
      _21440 = (uint)(SV_DispatchThreadID.x) + (uint)(8);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21440), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21440), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21440)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21440), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21440)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21440)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21440)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 31) == 0) {
      _21619 = (uint)(SV_DispatchThreadID.x) + (uint)(16);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21619), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21619), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21619)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21619), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21619)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21619)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21619)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 63) == 0) {
      _21798 = (uint)(SV_DispatchThreadID.x) + (uint)(32);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21798), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21798), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21798)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21798), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21798)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21798)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21798)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 127) == 0) {
      _21977 = (uint)(SV_DispatchThreadID.x) + (uint)(64);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_21977), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_21977), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_21977)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_21977), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_21977)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_21977)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_21977)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
    }
    GroupMemoryBarrierWithGroupSync();
    if (((int)(SV_DispatchThreadID.x) & 255) == 0) {
      _22156 = (uint)(SV_DispatchThreadID.x) + (uint)(128);
      _global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_4[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_5[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_0[min((uint)(_22156), 255u)]) + (_global_0[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_6[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_7[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_1[min((uint)(_22156), 255u)]) + (_global_1[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_8[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)] = ((_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(_22156)) * (uint)(4))))), 1023u)]) + (_global_9[min((uint)(((int)((uint)(3) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(4))))), 1023u)]));
      _global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)] = ((_global_2[min((uint)(_22156), 255u)]) + (_global_2[min((uint)((int)(SV_DispatchThreadID.x)), 255u)]));
      _global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_22156)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(0) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_22156)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(1) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
      _global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)] = ((_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_22156)) * (uint)(3))))), 767u)]) + (_global_3[min((uint)(((int)((uint)(2) + (uint)((uint)(SV_DispatchThreadID.x) * (uint)(3))))), 767u)]));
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
      bool __defer_22306_22779 = false;
      bool __defer_22306_22771 = false;
      bool __defer_22306_22765 = false;
      switch ((uint)(SV_DispatchThreadID.x)) {
        case 0: {
          _22780 = ((_global_4[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _22781 = ((_global_4[1]) * 0.0078125f) - _rndx_sh_bias_R.y;
          _22782 = ((_global_4[2]) * 0.0078125f) + _rndx_sh_bias_R.z;
          _22783 = ((_global_4[3]) * 0.0078125f) - _rndx_sh_bias_R.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22306_22779 = true;
          break;
        }
        case 1: {
          _22780 = ((_global_5[0]) * 0.0078125f);
          _22781 = ((_global_5[1]) * 0.0078125f);
          _22782 = ((_global_5[2]) * 0.0078125f);
          _22783 = ((_global_5[3]) * 0.0078125f);
          __defer_22306_22779 = true;
          break;
        }
        case 2: {
          _22780 = ((_global_6[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _22781 = ((_global_6[1]) * 0.0078125f) - _rndx_sh_bias_G.y;
          _22782 = ((_global_6[2]) * 0.0078125f) + _rndx_sh_bias_G.z;
          _22783 = ((_global_6[3]) * 0.0078125f) - _rndx_sh_bias_G.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22306_22779 = true;
          break;
        }
        case 3: {
          _22780 = ((_global_7[0]) * 0.0078125f);
          _22781 = ((_global_7[1]) * 0.0078125f);
          _22782 = ((_global_7[2]) * 0.0078125f);
          _22783 = ((_global_7[3]) * 0.0078125f);
          __defer_22306_22779 = true;
          break;
        }
        case 4: {
          _22780 = ((_global_8[0]) * 0.0078125f);
          // RenoDX: >>> [Patch: DawnDuskSHDirectionalBias] [Version: 1.13.00]
          // Description: Adds the gated sun-direction bias only to packed L1 slots [1..3] using [-y,+z,-x]; the native L0 slot [0] is unchanged.
          _22781 = ((_global_8[1]) * 0.0078125f) - _rndx_sh_bias_B.y;
          _22782 = ((_global_8[2]) * 0.0078125f) + _rndx_sh_bias_B.z;
          _22783 = ((_global_8[3]) * 0.0078125f) - _rndx_sh_bias_B.x;
          // RenoDX: <<< [Patch: DawnDuskSHDirectionalBias]
          __defer_22306_22779 = true;
          break;
        }
        case 5: {
          _22780 = ((_global_9[0]) * 0.0078125f);
          _22781 = ((_global_9[1]) * 0.0078125f);
          _22782 = ((_global_9[2]) * 0.0078125f);
          _22783 = ((_global_9[3]) * 0.0078125f);
          __defer_22306_22779 = true;
          break;
        }
        case 6: {
          _22368 = _sunDirection.y;
          bool __branch_chain_22366;
          if (_22368 > 0.0f) {
            __branch_chain_22366 = true;
          } else {
            _22372 = _moonDirection.y;
            if (_22368 > _22372) {
              __branch_chain_22366 = true;
            } else {
              __branch_chain_22366 = false;
            }
          }
          if (__branch_chain_22366) {
            _22375 = _sunDirection.x;
            _22376 = _sunDirection.z;
            _22381 = _22375;
            _22382 = _22368;
            _22383 = _22376;
          } else {
            _22378 = _moonDirection.x;
            _22379 = _moonDirection.z;
            _22381 = _22378;
            _22382 = _22372;
            _22383 = _22379;
          }
          _22385 = _viewPos.x;
          _22386 = _viewPos.y;
          _22387 = _viewPos.z;
          _22389 = _cloudAltitude;
          _22397 = _cloudThickness;
          _22401 = ((0.5f - (((float)((int)((int)((int)(uint)((int)(_22382 > 0.0f))) - (int)((int)(uint)((int)(_22382 < 0.0f)))))) * 0.5f)) * _22397) + _22389;
          if (_22386 < _22389) {
            _22404 = dot(float3(0.0f, 1.0f, 0.0f), float3(_22381, _22382, _22383));
            _22410 = select((abs(_22404) < 1e-08f), 1e+08f, ((_22401 - dot(float3(0.0f, 1.0f, 0.0f), float3(_22385, _22386, _22387))) / _22404));
            _22416 = ((_22410 * _22381) + _22385);
            _22417 = _22401;
            _22418 = ((_22410 * _22383) + _22387);
          } else {
            _22416 = _22385;
            _22417 = _22386;
            _22418 = _22387;
          }
          _22431 = _cloudScatteringCoefficient;
          _22433 = _distanceScale;
          _22441 = saturate(abs(_22382) * 4.0f);  // [sem: expr_sat]
          _22443 = (_22441 * _22441) * exp2(((((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_22416 - _22385) * 5e-05f) + 0.5f), ((_22417 - _22389) / _22397), (((_22418 - _22387) * 5e-05f) + 0.5f)), 0.0f)).x) * -1.442695f) * (_22431 / _22433)) * _22433);
          _22766 = ((_global_0[0]) * 0.0078125f);
          _22767 = ((_global_1[0]) * 0.0078125f);
          _22768 = ((_global_2[0]) * 0.0078125f);
          _22769 = (((1.0f - _22443) * saturate(((_22386 - _22389) - _22397) * 0.1f)) + _22443);
          __defer_22306_22765 = true;
          break;
        }
        case 7: {
          _22453 = _sunLightIntensity;
          _22454 = _sunLightPreset;
          _22455 = _22454 * _22453;
          _22456 = _sunSizeAngleCosine;
          _22458 = (1.0f - _22456) * 6.2831855f;
          _22460 = _atmosphereThickness;
          _22462 = min(16.0f, (_22460 + -16.0f));
          _22470 = max(_22462, 0.0f);
          _22472 = _earthRadius;
          _22479 = (-0.0f - sqrt(((_22472 * 2.0f) + _22470) * _22470)) / (_22472 + _22470);
          _22480 = (_22479 < 1.0f);
          if (!_22480) {
            _22492 = ((exp2(log2(saturate((_22479 + -1.0f) / (_22479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22492 = 0.99609375f;
          }
          _22494 = (exp2(log2(saturate((_22462 + -16.0f) / (_22460 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _22500 = _rayleighScatteringColor;
          _22513 = _ozoneRatio;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          float3 _rndx_beta_18002 = SkySpectralRayleighBeta(_22500);
          _22517 = _rndx_beta_18002.r + (_22513 * SKY_OZONE_1);
          _22518 = _rndx_beta_18002.g + (_22513 * SKY_OZONE_2);
          _22519 = _rndx_beta_18002.b + (_22513 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _22520 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22494, _22492), 0.0f))).x) * -1.442695f;
          _22531 = _moonDirection.x;
          _22532 = _moonDirection.y;
          _22533 = _moonDirection.z;
          _22535 = _sunDirection.x;
          _22536 = _sunDirection.y;
          _22537 = _sunDirection.z;
          _22541 = acos(min(max(dot(float3(_22535, _22536, _22537), float3(_22531, _22532, _22533)), -1.0f), 1.0f));
          _22542 = _22541 * 57.295776f;
          _22544 = _moonSizeAngle;
          _22545 = _sunSizeAngle;
          if (_22542 > (_22544 + _22545)) {
            _22590 = (_22545 * _22545);
            _22591 = 0.0f;
          } else {
            _22555 = _22544 * _22544;
            _22556 = _22545 * _22545;
            if (!(_22542 <= (abs(_22545 - _22544) + 0.05f))) {
              _22561 = _22542 * _22542;
              _22564 = _22541 * 114.59155f;
              _22570 = acos(min(max((((_22561 + _22556) - _22555) / (_22564 * _22545)), -1.0f), 1.0f)) * 2.0f;
              _22578 = acos(min(max((((_22561 - _22556) + _22555) / (_22544 * _22564)), -1.0f), 1.0f)) * 2.0f;
              _22590 = _22556;
              _22591 = (((((_22578 * _22555) + (_22570 * _22556)) - (sin(_22570) * _22556)) - (sin(_22578) * _22555)) * 0.5f);
            } else {
              _22590 = _22556;
              _22591 = (min(_22556, _22555) * 3.1415927f);
            }
          }
          if (!_22480) {
            _22606 = ((exp2(log2(saturate((_22479 + -1.0f) / (_22479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22606 = 0.99609375f;
          }
          _22609 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22494, _22606), 0.0f))).x) * -1.442695f;
          _22621 = _underwaterLightExtinction;
          _22622 = (_22621 == 0.0f);
          if (!_22622) {
            _22624 = _atmosphereSeaBaseline;
            _22626 = _viewPos.y;
            _22627 = _underwaterExtinctionStartDepth;
            _22630 = _underwaterExtinctionEndDepth;
            _22636 = (-0.0f - saturate(((_22624 - _22627) - _22626) / (_22630 - _22627)));
          } else {
            _22636 = -0.0f;
          }
          _22638 = _underwatertExtinctionScale.x;
          _22639 = _22638 * _22621;
          _22642 = _exposure0.x;
          _22644 = _inverseExposureBoostMax;
          _22645 = min(_22644, max(1.0f, _22642));
          _22652 = _moonLightIntensity;
          _22653 = _moonLightPreset;
          _22654 = _22653 * _22652;
          _22656 = _moonSizeAngleCosine;
          _22658 = (1.0f - _22656) * 6.2831855f;
          if (!_22480) {
            _22670 = ((exp2(log2(saturate((_22479 + -1.0f) / (_22479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22670 = 0.99609375f;
          }
          _22673 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22494, _22670), 0.0f))).x) * -1.442695f;
          if (!_22622) {
            _22684 = _atmosphereSeaBaseline;
            _22686 = _viewPos.y;
            _22687 = _underwaterExtinctionStartDepth;
            _22690 = _underwaterExtinctionEndDepth;
            _22696 = (-0.0f - saturate(((_22684 - _22687) - _22686) / (_22690 - _22687)));
          } else {
            _22696 = -0.0f;
          }
          if (!_22480) {
            _22713 = ((exp2(log2(saturate((_22479 + -1.0f) / (_22479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          } else {
            _22713 = 0.99609375f;
          }
          _22716 = (((float2)(__3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_22494, _22713), 0.0f))).x) * -1.442695f;
          if (!_22622) {
            _22727 = _atmosphereSeaBaseline;
            _22729 = _viewPos.y;
            _22730 = _underwaterExtinctionStartDepth;
            _22733 = _underwaterExtinctionEndDepth;
            _22739 = (-0.0f - saturate(((_22727 - _22730) - _22729) / (_22733 - _22730)));
          } else {
            _22739 = -0.0f;
          }
          if (!_22622) {
            _22745 = _atmosphereSeaBaseline;
            _22747 = _viewPos.y;
            _22748 = _underwaterExtinctionStartDepth;
            _22751 = _underwaterExtinctionEndDepth;
            _22757 = (-0.0f - saturate(((_22745 - _22748) - _22747) / (_22751 - _22748)));
          } else {
            _22757 = -0.0f;
          }
          _22766 = (_22455 / (dot(float3(exp2(_22517 * _22520), exp2(_22518 * _22520), exp2(_22519 * _22520)), float3(0.299f, 0.587f, 0.114f)) * _22458));
          _22767 = ((((1.0f - saturate(_22591 / (_22590 * 3.1415927f))) * _22458) * (_22455 / (dot(float3(exp2(_22609 * _22517), exp2(_22609 * _22518), exp2(_22609 * _22519)), float3(0.299f, 0.587f, 0.114f)) * _22458))) * exp2(((_22639 * _22636) / _22645) * 1.442695f));
          _22768 = (exp2(((_22639 * _22696) / _22645) * 1.442695f) * (_22654 / (dot(float3(exp2(_22673 * _22517), exp2(_22673 * _22518), exp2(_22673 * _22519)), float3(0.299f, 0.587f, 0.114f)) * _22658)));
          _22769 = ((((_22654 / (dot(float3(exp2(_22716 * _22517), exp2(_22716 * _22518), exp2(_22716 * _22519)), float3(0.299f, 0.587f, 0.114f)) * _22658)) * _22658) * exp2(((_22639 * _22739) / _22645) * 1.442695f)) * exp2(((_22639 * _22757) / _22645) * 1.442695f));
          __defer_22306_22765 = true;
          break;
        }
        default: {
          __defer_22306_22771 = true;
          break;
        }
      }
      if (__defer_22306_22765) {
        if ((int)(SV_DispatchThreadID.x) == 8) {
          __defer_22306_22771 = true;
        } else {
          _22780 = _22766;
          _22781 = _22767;
          _22782 = _22768;
          _22783 = _22769;
          __defer_22306_22779 = true;
        }
      }
      if (__defer_22306_22771) {
        __3__39__0__1__g_texPrecomputedAmbientUAV[56] = float4(((_global_3[0]) * 0.049087387f), ((_global_3[1]) * 0.049087387f), ((_global_3[2]) * 0.049087387f), 0.0f);
      }
      if (__defer_22306_22779) {
        __3__39__0__1__g_texPrecomputedAmbientUAV[(int)(SV_DispatchThreadID.x)] = float4(_22780, _22781, _22782, _22783);
      }
    }
  }
}
