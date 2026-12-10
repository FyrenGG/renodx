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

RWTexture2D<float4> __3__38__0__1__g_texSkyInscatterUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_texSkyExtinctionUAV : register(u3, space38);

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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b15, space35) {
  float4 _precomputedAmbient0 : packoffset(c000.x);
  float4 _precomputedAmbient1 : packoffset(c001.x);
  float4 _precomputedAmbient2 : packoffset(c002.x);
  float4 _precomputedAmbient3 : packoffset(c003.x);
  float4 _precomputedAmbient4 : packoffset(c004.x);
  float4 _precomputedAmbient5 : packoffset(c005.x);
  float4 _precomputedAmbient6 : packoffset(c006.x);
  float4 _precomputedAmbient7 : packoffset(c007.x);
  float4 _precomputedAmbients[56] : packoffset(c008.x);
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

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
  // Description: Computes the gated Dawn/Dusk factor and its Mie-g companion at function scope so every structurally recovered branch and final output site has one initialized dominating definition.
  float _dawnDuskFactor = DawnDuskFactor(_sunDirection.y);
  float _boostedMieG = MiePhaseBoostedG(_miePhaseConst, _dawnDuskFactor);
  // RenoDX: <<< [Patch: DawnDuskImprovements]
  float _41;
  float _42;
  float _46;
  float _47;
  int _51;
  float _63;
  float _66;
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
  float _85;
  float _86;
  float _87;
  float _88;
  float _104;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _112;
  float _115;
  float _123;
  float _127;
  float _132;
  float _135;
  float _136;
  float _137;
  float _139;
  float _141;
  float _142;
  float _143;
  float _144;
  float _146;
  float _147;
  float _150;
  float _151;
  float _153;
  float _161;
  float _181;
  float _252;
  int _299;
  float _300;
  float _301;
  int _302;
  float _442;
  float _443;
  bool _473;
  float _474;
  float _475;
  float _482;
  float _483;
  int _484;
  float _488;
  float _489;
  int _490;
  float _492;
  float _493;
  int _494;
  int _509;
  float _510;
  float _511;
  int _512;
  float _614;
  float _615;
  int _616;
  float _620;
  float _621;
  int _622;
  float _624;
  float _625;
  int _626;
  int _637;
  float _638;
  float _639;
  float _640;
  float _641;
  float _642;
  float _643;
  float _644;
  float _645;
  float _646;
  float _647;
  float _648;
  float _649;
  float _650;
  float _651;
  int _652;
  int _653;
  float _654;
  float _854;
  float _866;
  float _882;
  int _883;
  float _1038;
  float _1039;
  float _1161;
  float _1162;
  float _1163;
  float _1164;
  float _1165;
  float _1166;
  float _1167;
  float _1172;
  float _1173;
  float _1174;
  float _1175;
  float _1187;
  float _1188;
  float _1189;
  float _1190;
  float _1191;
  float _1192;
  float _1193;
  float _1218;
  float _1251;
  float _1259;
  float _1277;
  float _1281;
  float _1284;
  bool _1314;
  float _1388;
  float _1427;
  float _1441;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1646;
  float _1665;
  float _1675;
  float _1684;
  float _1685;
  float _1686;
  float _1687;
  int _1688;
  float _1846;
  float _1847;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _1995;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  float _2001;
  float _2026;
  float _2059;
  float _2067;
  float _2115;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2133;
  float _2134;
  float _2135;
  float _2136;
  float _2144;
  float _2145;
  float _2146;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  float _2167;
  float _2168;
  float _2169;
  float _2236;
  float _2237;
  float _2238;
  float _2239;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  int _2244;
  float _2345;
  float _2355;
  float _2375;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2391;
  float _2392;
  float _2393;
  float _2406;
  float _2407;
  float _2408;
  float _2409;
  float _2410;
  float _2411;
  float _2412;
  float _2413;
  float _2482;
  float _2483;
  float _2484;
  float _2527;
  float _2528;
  float _2529;
  int _2573;
  float _2583;
  float _2584;
  int _2585;
  float _2650;
  float _2651;
  float _2655;
  float _2656;
  float _2686;
  int _2698;
  float _2699;
  float _2700;
  int _2701;
  float _2841;
  float _2842;
  bool _2872;
  float _2873;
  float _2874;
  float _2881;
  float _2882;
  int _2883;
  float _2887;
  float _2888;
  int _2889;
  float _2891;
  float _2892;
  int _2893;
  float _2906;
  float _2907;
  float _2908;
  float _2909;
  float _2910;
  float _2911;
  float _2912;
  float _2913;
  float _2914;
  int _2915;
  float _3143;
  float _3178;
  float _3179;
  float _3191;
  int _3192;
  float _3346;
  float _3347;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3475;
  float _3480;
  float _3481;
  float _3482;
  float _3483;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  float _3526;
  float _3559;
  float _3567;
  float _3616;
  float _3621;
  float _3625;
  float _3628;
  float _3648;
  float _3660;
  float _3873;
  float _3895;
  float _3907;
  float _3916;
  int _3917;
  float _4070;
  float _4071;
  float _4193;
  float _4194;
  float _4195;
  float _4196;
  float _4197;
  float _4198;
  float _4199;
  float _4204;
  float _4205;
  float _4206;
  float _4207;
  float _4219;
  float _4220;
  float _4221;
  float _4222;
  float _4223;
  float _4224;
  float _4225;
  float _4250;
  float _4283;
  float _4291;
  float _4341;
  float _4346;
  float _4350;
  float _4353;
  float _4532;
  float _4554;
  float _4564;
  float _4570;
  int _4571;
  float _4724;
  float _4725;
  float _4847;
  float _4848;
  float _4849;
  float _4850;
  float _4851;
  float _4852;
  float _4853;
  float _4858;
  float _4859;
  float _4860;
  float _4861;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4879;
  float _4904;
  float _4937;
  float _4945;
  float _4995;
  float _5000;
  float _5004;
  float _5007;
  float _5014;
  float _5015;
  float _5060;
  float _5091;
  float _5115;
  float _5116;
  float _5117;
  float _5129;
  float _5130;
  float _5131;
  float _5144;
  float _5145;
  float _5146;
  float _5587;
  float _5588;
  float _5589;
  float _5590;
  float _5591;
  float _5592;
  float _5606;
  int _5607;
  int _5608;
  float _5609;
  float _5610;
  float _5611;
  float _5612;
  float _5613;
  float _5614;
  float _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  int _5623;
  int _5624;
  float _5650;
  float _5662;
  float _5879;
  float _5986;
  float _6026;
  float _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6044;
  float _6045;
  float _6255;
  float _6274;
  float _6286;
  float _6300;
  int _6301;
  float _6455;
  float _6456;
  float _6578;
  float _6579;
  float _6580;
  float _6581;
  float _6582;
  float _6583;
  float _6584;
  float _6589;
  float _6590;
  float _6591;
  float _6592;
  float _6604;
  float _6605;
  float _6606;
  float _6607;
  float _6608;
  float _6609;
  float _6610;
  float _6635;
  float _6668;
  float _6676;
  float _6724;
  float _6729;
  float _6733;
  float _6736;
  float _6834;
  float _6835;
  float _6836;
  int _6881;
  float _6891;
  float _6892;
  int _6893;
  float _6958;
  float _6959;
  float _6963;
  float _6964;
  float _6994;
  int _7006;
  float _7007;
  float _7008;
  int _7009;
  float _7149;
  float _7150;
  bool _7180;
  float _7181;
  float _7182;
  float _7189;
  float _7190;
  int _7191;
  float _7195;
  float _7196;
  int _7197;
  float _7199;
  float _7200;
  int _7201;
  float _7226;
  float _7227;
  float _7228;
  float _7229;
  float _7230;
  float _7231;
  float _7232;
  float _7233;
  float _7234;
  int _7235;
  float _7463;
  float _7498;
  float _7499;
  float _7511;
  int _7512;
  float _7666;
  float _7667;
  float _7789;
  float _7790;
  float _7791;
  float _7792;
  float _7793;
  float _7794;
  float _7795;
  float _7800;
  float _7801;
  float _7802;
  float _7803;
  float _7815;
  float _7816;
  float _7817;
  float _7818;
  float _7819;
  float _7820;
  float _7821;
  float _7846;
  float _7879;
  float _7887;
  float _7936;
  float _7941;
  float _7945;
  float _7948;
  float _7968;
  float _7980;
  float _8193;
  float _8215;
  float _8227;
  float _8236;
  int _8237;
  float _8390;
  float _8391;
  float _8513;
  float _8514;
  float _8515;
  float _8516;
  float _8517;
  float _8518;
  float _8519;
  float _8524;
  float _8525;
  float _8526;
  float _8527;
  float _8539;
  float _8540;
  float _8541;
  float _8542;
  float _8543;
  float _8544;
  float _8545;
  float _8570;
  float _8603;
  float _8611;
  float _8661;
  float _8666;
  float _8670;
  float _8673;
  float _8852;
  float _8874;
  float _8884;
  float _8890;
  int _8891;
  float _9044;
  float _9045;
  float _9167;
  float _9168;
  float _9169;
  float _9170;
  float _9171;
  float _9172;
  float _9173;
  float _9178;
  float _9179;
  float _9180;
  float _9181;
  float _9193;
  float _9194;
  float _9195;
  float _9196;
  float _9197;
  float _9198;
  float _9199;
  float _9224;
  float _9257;
  float _9265;
  float _9315;
  float _9320;
  float _9324;
  float _9327;
  float _9334;
  float _9335;
  float _9380;
  float _9411;
  float _9424;
  float _9765;
  float _9766;
  float _9767;
  float _9768;
  float _9769;
  float _9770;
  float _9771;
  float _9772;
  float _9773;
  float _9774;
  float _9775;
  float _9856;
  float _9963;
  float _10059;
  float _10065;
  float _10212;
  float _10272;
  float _10313;
  float _10318;
  float _10354;
  float _10355;
  float _10356;
  float _10357;
  float _10358;
  float _10359;
  float _10360;
  float _10361;
  float _10362;
  float _10486;
  float _10491;
  float _10492;
  float _10493;
  float _10494;
  float _10495;
  float _10496;
  float _10508;
  float _10509;
  float _10510;
  float _165;
  float _167;
  bool _168;
  float _170;
  float _172;
  float _173;
  float _176;
  float _183;
  float _185;
  float _188;
  float _190;
  float _191;
  float _195;
  float _197;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _210;
  float _211;
  float _212;
  float _219;
  float _220;
  float _221;
  float _222;
  float _228;
  float _229;
  float _236;
  float _238;
  float _239;
  float _241;
  float _243;
  float _244;
  float _247;
  float _257;
  float _259;
  float _260;
  float _261;
  float _262;
  float _264;
  float _265;
  float _272;
  float _280;
  float _282;
  float _283;
  int _286;
  int _290;
  float _307;
  float _308;
  float _309;
  float _311;
  float _312;
  float _313;
  float _315;
  float _316;
  float _317;
  float _319;
  float _320;
  float _321;
  float _325;
  float _329;
  float _333;
  float _336;
  float _339;
  float _342;
  float _343;
  float _349;
  float _355;
  float _370;
  float _371;
  float _372;
  float _376;
  float _377;
  float _378;
  float _382;
  float _383;
  float _384;
  float _395;
  float _396;
  float _400;
  float _401;
  float _403;
  int _405;
  float _408;
  float _409;
  float _414;
  float _419;
  float _420;
  float _421;
  float _423;
  float _444;
  float _447;
  float _448;
  float _449;
  float _452;
  float _457;
  float _460;
  float _463;
  float _467;
  float _470;
  int _485;
  int _496;
  int _500;
  float _517;
  float _518;
  float _519;
  float _521;
  float _522;
  float _523;
  float _525;
  float _526;
  float _527;
  float _529;
  float _530;
  float _531;
  float _535;
  float _539;
  float _543;
  float _546;
  float _549;
  float _552;
  float _553;
  float _559;
  float _565;
  float _580;
  float _581;
  float _582;
  float _586;
  float _587;
  float _588;
  float _592;
  float _593;
  float _594;
  float _605;
  float _606;
  int _617;
  float _632;
  float _656;
  float _666;
  float _667;
  float _669;
  float _671;
  float _673;
  float _674;
  float _678;
  float _679;
  float _680;
  int _682;
  int _683;
  float _686;
  float _687;
  float _689;
  float _690;
  float _695;
  float _696;
  float4 _702;
  int _709;
  int _713;
  int _717;
  float _721;
  float _722;
  float _723;
  float _725;
  float _726;
  float _727;
  float _728;
  float _732;
  float _734;
  float _739;
  float _741;
  float _742;
  float _743;
  float _744;
  float _745;
  float _747;
  float _749;
  float _751;
  float _760;
  float _766;
  float _772;
  float _774;
  float _775;
  float _776;
  float _781;
  float _783;
  float _785;
  float _786;
  float _787;
  float _788;
  float _790;
  float _817;
  float _819;
  float _823;
  float _824;
  float _826;
  float _836;
  float _843;
  float _855;
  bool _856;
  float _858;
  int _869;
  int _871;
  bool _872;
  int _876;
  bool _878;
  float _892;
  float _893;
  float _894;
  float _896;
  float _897;
  float _898;
  float _900;
  float _901;
  float _902;
  float _904;
  float _905;
  float _906;
  float _910;
  float _914;
  float _918;
  float _920;
  float _926;
  float _930;
  float _933;
  float _936;
  float _941;
  float _970;
  float _975;
  float _976;
  float _978;
  float _979;
  float _980;
  float _981;
  float _983;
  float _984;
  int _986;
  int _987;
  float _989;
  float _990;
  float _991;
  float _992;
  float _994;
  float _995;
  float _996;
  float _997;
  float _999;
  float _1000;
  float _1001;
  float _1003;
  float _1004;
  float _1005;
  float _1007;
  float _1008;
  float _1009;
  float _1010;
  float _1016;
  float _1040;
  float _1041;
  float _1049;
  float _1054;
  float _1058;
  float _1059;
  bool _1060;
  bool _1061;
  float _1065;
  float _1071;
  float _1074;
  float _1076;
  bool _1079;
  bool _1080;
  bool _1081;
  bool _1082;
  float _1092;
  float _1093;
  float _1104;
  float _1106;
  float _1107;
  float _1108;
  float _1113;
  float _1122;
  float _1125;
  float _1126;
  float _1127;
  float _1138;
  float _1140;
  float _1144;
  float _1151;
  float _1152;
  float _1153;
  float _1156;
  float _1159;
  float _1176;
  float _1177;
  float _1178;
  float _1196;
  float _1200;
  float _1223;
  bool _1226;
  bool _1227;
  bool _1228;
  bool _1229;
  float _1261;
  float _1267;
  int _1278;
  bool _1287;
  bool _1293;
  int _1295;
  uint _1298;
  float _1300;
  float _1327;
  float _1328;
  float _1330;
  float _1331;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1340;
  float _1342;
  float _1343;
  float _1344;
  float _1347;
  float _1350;
  float _1358;
  float _1365;
  bool _1366;
  float _1390;
  float4 _1397;
  float _1402;
  float _1403;
  float _1404;
  float4 _1433;
  float _1448;
  float _1449;
  float _1450;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1458;
  float _1460;
  float _1465;
  float _1466;
  float _1467;
  float _1468;
  float _1471;
  float _1472;
  float _1476;
  float _1477;
  float _1479;
  float _1480;
  float _1481;
  float _1482;
  float _1488;
  float _1494;
  float _1500;
  float _1502;
  float _1503;
  float _1504;
  float _1508;
  float _1509;
  float _1510;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  float _1516;
  float _1517;
  float _1518;
  float _1525;
  float _1526;
  float _1529;
  float _1532;
  float _1546;
  float _1548;
  float _1552;
  float _1553;
  float _1555;
  float _1565;
  float _1572;
  float _1577;
  float _1579;
  float _1580;
  float _1585;
  float _1594;
  float _1596;
  float _1597;
  float _1598;
  float _1600;
  float _1604;
  float _1605;
  float _1606;
  float _1614;
  float _1621;
  float _1622;
  float _1623;
  float _1647;
  float _1654;
  float _1667;
  float _1676;
  int _1680;
  bool _1682;
  float _1697;
  float _1698;
  float _1699;
  float _1701;
  float _1702;
  float _1703;
  float _1705;
  float _1706;
  float _1707;
  float _1709;
  float _1710;
  float _1711;
  float _1715;
  float _1719;
  float _1723;
  float _1725;
  float _1731;
  float _1735;
  float _1738;
  float _1741;
  float _1746;
  float _1775;
  float _1776;
  float _1777;
  float _1779;
  float _1780;
  float _1781;
  float _1782;
  float _1784;
  float _1785;
  float _1786;
  float _1787;
  int _1789;
  int _1790;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float _1797;
  float _1798;
  float _1799;
  float _1800;
  float _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1807;
  float _1808;
  float _1809;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1824;
  float _1848;
  float _1849;
  float _1857;
  float _1862;
  float _1866;
  float _1867;
  bool _1868;
  bool _1869;
  float _1873;
  float _1879;
  float _1882;
  float _1884;
  bool _1887;
  bool _1888;
  bool _1889;
  bool _1890;
  float _1900;
  float _1901;
  float _1912;
  float _1914;
  float _1915;
  float _1916;
  float _1921;
  float _1930;
  float _1933;
  float _1934;
  float _1935;
  float _1946;
  float _1948;
  float _1952;
  float _1959;
  float _1960;
  float _1961;
  float _1964;
  float _1967;
  float _1984;
  float _1985;
  float _1986;
  float _2004;
  float _2008;
  float _2031;
  bool _2034;
  bool _2035;
  bool _2036;
  bool _2037;
  float _2069;
  float _2075;
  float _2080;
  float _2087;
  float _2091;
  float _2117;
  int _2130;
  float _2139;
  float _2153;
  float _2162;
  float _2170;
  float _2171;
  float _2172;
  float _2175;
  float _2179;
  float _2181;
  float _2182;
  float _2183;
  float _2184;
  float _2185;
  float _2186;
  float _2187;
  float _2188;
  float _2190;
  float _2191;
  float _2214;
  float _2220;
  float _2222;
  int _2228;
  int _2230;
  float _2253;
  float _2254;
  float _2255;
  float _2257;
  float _2258;
  float _2259;
  float _2261;
  float _2262;
  float _2263;
  float _2265;
  float _2266;
  float _2267;
  float _2269;
  float _2270;
  float _2271;
  float _2272;
  float _2274;
  float _2276;
  float _2277;
  float _2279;
  float _2280;
  float _2281;
  float _2285;
  float _2289;
  float _2293;
  float _2295;
  float _2299;
  float _2300;
  float _2301;
  float _2302;
  float _2303;
  float _2304;
  float _2305;
  float _2316;
  float _2319;
  float _2320;
  float _2323;
  float _2325;
  float _2332;
  float _2342;
  float _2348;
  float _2356;
  int _2383;
  float _2396;
  float _2414;
  float _2416;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2433;
  float _2439;
  float _2440;
  float _2446;
  float _2454;
  float _2455;
  float _2458;
  float _2459;
  bool _2460;
  float _2486;
  float _2493;
  float _2494;
  float _2496;
  bool _2499;
  float _2500;
  float _2501;
  float _2502;
  bool _2503;
  float _2512;
  float _2515;
  float _2521;
  float _2542;
  float _2543;
  float _2548;
  float _2550;
  float _2552;
  float _2558;
  float _2561;
  float _2562;
  float _2566;
  int _2577;
  float _2594;
  float _2595;
  float _2596;
  float _2598;
  float _2599;
  float _2600;
  float _2602;
  float _2603;
  float _2604;
  float _2606;
  float _2607;
  float _2608;
  float _2612;
  float _2616;
  float _2620;
  float2 _2644;
  int _2652;
  float _2665;
  float _2671;
  float _2706;
  float _2707;
  float _2708;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2724;
  float _2728;
  float _2732;
  float _2735;
  float _2738;
  float _2741;
  float _2742;
  float _2748;
  float _2754;
  float _2769;
  float _2770;
  float _2771;
  float _2775;
  float _2776;
  float _2777;
  float _2781;
  float _2782;
  float _2783;
  float _2794;
  float _2795;
  float _2799;
  float _2800;
  float _2802;
  int _2804;
  float _2807;
  float _2808;
  float _2813;
  float _2818;
  float _2819;
  float _2820;
  float _2822;
  float _2843;
  float _2846;
  float _2847;
  float _2848;
  float _2851;
  float _2856;
  float _2859;
  float _2862;
  float _2866;
  float _2869;
  int _2884;
  float _2894;
  float _2898;
  int _2919;
  float _2920;
  float _2924;
  float _2928;
  float _2929;
  float _2930;
  float _2932;
  float _2933;
  float _2934;
  float _2935;
  float _2939;
  float _2941;
  float _2945;
  float _2949;
  float _2950;
  bool _2951;
  float _2965;
  float _2967;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2974;
  float _2975;
  float _2981;
  float _2988;
  float _2994;
  float _2996;
  float _2997;
  float _2998;
  float _3002;
  float _3003;
  float _3004;
  float _3006;
  float _3007;
  float _3009;
  float _3010;
  float _3011;
  float _3012;
  float _3013;
  float _3020;
  float _3021;
  float _3024;
  float _3027;
  float _3041;
  float _3043;
  float _3047;
  float _3048;
  float _3050;
  float _3060;
  float _3067;
  float _3072;
  float _3074;
  float _3075;
  float _3080;
  float _3089;
  float _3091;
  float _3092;
  float _3093;
  float _3095;
  float _3099;
  float _3100;
  float _3101;
  float _3109;
  float _3117;
  float _3118;
  float _3119;
  float _3120;
  float _3146;
  float _3147;
  float _3152;
  float _3157;
  float _3162;
  int _3181;
  int _3183;
  int _3187;
  bool _3189;
  float _3201;
  float _3202;
  float _3203;
  float _3205;
  float _3206;
  float _3207;
  float _3209;
  float _3210;
  float _3211;
  float _3213;
  float _3214;
  float _3215;
  float _3219;
  float _3223;
  float _3227;
  float _3229;
  float _3235;
  float _3239;
  float _3242;
  float _3245;
  float _3250;
  float _3279;
  float _3280;
  float _3281;
  float _3283;
  float _3284;
  float _3285;
  float _3286;
  float _3288;
  float _3289;
  float _3290;
  float _3291;
  int _3293;
  int _3294;
  float _3296;
  float _3297;
  float _3298;
  float _3299;
  float _3301;
  float _3302;
  float _3303;
  float _3304;
  float _3306;
  float _3307;
  float _3308;
  float _3309;
  float _3311;
  float _3312;
  float _3313;
  float _3315;
  float _3316;
  float _3317;
  float _3318;
  float _3324;
  float _3348;
  float _3349;
  float _3357;
  float _3362;
  float _3366;
  float _3367;
  bool _3368;
  bool _3369;
  float _3373;
  float _3379;
  float _3382;
  float _3384;
  bool _3387;
  bool _3388;
  bool _3389;
  bool _3390;
  float _3400;
  float _3401;
  float _3412;
  float _3414;
  float _3415;
  float _3416;
  float _3421;
  float _3430;
  float _3433;
  float _3434;
  float _3435;
  float _3446;
  float _3448;
  float _3452;
  float _3459;
  float _3460;
  float _3461;
  float _3464;
  float _3467;
  float _3484;
  float _3485;
  float _3486;
  float _3504;
  float _3508;
  float _3531;
  bool _3534;
  bool _3535;
  bool _3536;
  bool _3537;
  float _3569;
  float _3575;
  float _3580;
  float _3588;
  float _3592;
  int _3622;
  float _3630;
  float _3634;
  float _3635;
  float _3649;
  float _3650;
  float _3651;
  float _3652;
  float _3653;
  float _3654;
  float _3655;
  float _3656;
  int _3657;
  float _3662;
  int _3666;
  float _3670;
  float _3671;
  float4 _3679;
  int _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3687;
  float _3691;
  float _3696;
  float _3698;
  float _3700;
  float _3701;
  float _3702;
  float _3703;
  float _3704;
  float _3705;
  float _3706;
  float _3707;
  float _3709;
  float _3715;
  float _3721;
  float _3727;
  float _3729;
  float _3730;
  float _3731;
  float _3735;
  float _3736;
  float _3737;
  float _3739;
  float _3740;
  float _3741;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  float _3752;
  float _3753;
  float _3756;
  float _3759;
  float _3773;
  float _3775;
  float _3779;
  float _3780;
  float _3782;
  float _3792;
  float _3799;
  float _3804;
  float _3806;
  float _3807;
  float _3812;
  float _3821;
  float _3823;
  float _3824;
  float _3825;
  float _3827;
  float _3831;
  float _3832;
  float _3833;
  float _3841;
  float _3848;
  float _3849;
  float _3850;
  float _3876;
  float _3877;
  float _3884;
  float _3896;
  bool _3897;
  float _3899;
  int _3909;
  bool _3911;
  bool _3914;
  float _3925;
  float _3926;
  float _3927;
  float _3929;
  float _3930;
  float _3931;
  float _3933;
  float _3934;
  float _3935;
  float _3937;
  float _3938;
  float _3939;
  float _3943;
  float _3947;
  float _3951;
  float _3953;
  float _3959;
  float _3963;
  float _3966;
  float _3969;
  float _3974;
  float _4003;
  float _4004;
  float _4005;
  float _4007;
  float _4008;
  float _4009;
  float _4010;
  float _4012;
  float _4013;
  float _4014;
  float _4015;
  int _4017;
  int _4018;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4025;
  float _4026;
  float _4027;
  float _4028;
  float _4030;
  float _4031;
  float _4032;
  float _4033;
  float _4035;
  float _4036;
  float _4037;
  float _4039;
  float _4040;
  float _4041;
  float _4042;
  float _4048;
  float _4072;
  float _4073;
  float _4081;
  float _4086;
  float _4090;
  float _4091;
  bool _4092;
  bool _4093;
  float _4097;
  float _4103;
  float _4106;
  float _4108;
  bool _4111;
  bool _4112;
  bool _4113;
  bool _4114;
  float _4124;
  float _4125;
  float _4136;
  float _4138;
  float _4139;
  float _4140;
  float _4145;
  float _4154;
  float _4157;
  float _4158;
  float _4159;
  float _4170;
  float _4172;
  float _4176;
  float _4183;
  float _4184;
  float _4185;
  float _4188;
  float _4191;
  float _4208;
  float _4209;
  float _4210;
  float _4228;
  float _4232;
  float _4255;
  bool _4258;
  bool _4259;
  bool _4260;
  bool _4261;
  float _4293;
  float _4299;
  float _4304;
  float _4313;
  float _4317;
  int _4347;
  float _4356;
  float _4357;
  float _4358;
  float _4362;
  float _4367;
  float _4374;
  float _4380;
  float _4386;
  float _4388;
  float _4389;
  float _4390;
  float _4394;
  float _4395;
  float _4396;
  float _4398;
  float _4399;
  float _4400;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4411;
  float _4412;
  float _4415;
  float _4418;
  float _4432;
  float _4434;
  float _4438;
  float _4439;
  float _4441;
  float _4451;
  float _4458;
  float _4463;
  float _4465;
  float _4466;
  float _4471;
  float _4480;
  float _4482;
  float _4483;
  float _4484;
  float _4486;
  float _4490;
  float _4491;
  float _4492;
  float _4500;
  float _4507;
  float _4508;
  float _4509;
  float _4535;
  float _4536;
  float _4543;
  float _4556;
  bool _4568;
  float _4579;
  float _4580;
  float _4581;
  float _4583;
  float _4584;
  float _4585;
  float _4587;
  float _4588;
  float _4589;
  float _4591;
  float _4592;
  float _4593;
  float _4597;
  float _4601;
  float _4605;
  float _4607;
  float _4613;
  float _4617;
  float _4620;
  float _4623;
  float _4628;
  float _4657;
  float _4658;
  float _4659;
  float _4661;
  float _4662;
  float _4663;
  float _4664;
  float _4666;
  float _4667;
  float _4668;
  float _4669;
  int _4671;
  int _4672;
  float _4674;
  float _4675;
  float _4676;
  float _4677;
  float _4679;
  float _4680;
  float _4681;
  float _4682;
  float _4684;
  float _4685;
  float _4686;
  float _4687;
  float _4689;
  float _4690;
  float _4691;
  float _4693;
  float _4694;
  float _4695;
  float _4696;
  float _4702;
  float _4726;
  float _4727;
  float _4735;
  float _4740;
  float _4744;
  float _4745;
  bool _4746;
  bool _4747;
  float _4751;
  float _4757;
  float _4760;
  float _4762;
  bool _4765;
  bool _4766;
  bool _4767;
  bool _4768;
  float _4778;
  float _4779;
  float _4790;
  float _4792;
  float _4793;
  float _4794;
  float _4799;
  float _4808;
  float _4811;
  float _4812;
  float _4813;
  float _4824;
  float _4826;
  float _4830;
  float _4837;
  float _4838;
  float _4839;
  float _4842;
  float _4845;
  float _4862;
  float _4863;
  float _4864;
  float _4882;
  float _4886;
  float _4909;
  bool _4912;
  bool _4913;
  bool _4914;
  bool _4915;
  float _4947;
  float _4953;
  float _4958;
  float _4967;
  float _4971;
  int _5001;
  float _5016;
  float _5017;
  float _5020;
  float _5028;
  float _5030;
  float _5037;
  float _5062;
  float2 _5065;
  float _5068;
  float2 _5092;
  float _5096;
  float _5097;
  float _5098;
  bool _5102;
  float _5104;
  float _5118;
  float _5124;
  float _5133;
  float _5151;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  int _5165;
  float _5168;
  float _5171;
  float _5173;
  float _5177;
  float _5178;
  float _5180;
  float _5181;
  float _5182;
  float _5184;
  float _5189;
  float _5190;
  float _5191;
  float _5192;
  float _5193;
  float _5194;
  float _5195;
  float _5197;
  float _5198;
  float _5200;
  float _5201;
  float _5206;
  float _5207;
  float _5208;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5234;
  float _5238;
  float _5241;
  float _5242;
  float _5249;
  float _5250;
  float _5256;
  float _5263;
  float _5265;
  float _5266;
  float _5267;
  float _5269;
  float _5276;
  float _5278;
  float _5285;
  float _5288;
  float _5291;
  float _5294;
  float _5311;
  float _5312;
  float _5313;
  float _5324;
  float _5333;
  float _5334;
  float _5335;
  float _5354;
  float _5372;
  float _5377;
  float _5380;
  float _5385;
  float _5388;
  float _5393;
  float _5394;
  float _5396;
  float _5397;
  float _5398;
  float _5400;
  float _5402;
  float _5407;
  float _5408;
  float _5409;
  float _5426;
  float _5437;
  float _5442;
  float _5448;
  float _5464;
  float _5471;
  float _5478;
  float _5481;
  float _5482;
  float _5483;
  float _5496;
  float _5497;
  float _5500;
  float _5501;
  float _5508;
  float _5509;
  float _5510;
  float _5527;
  float _5529;
  float _5530;
  float _5534;
  float _5538;
  float _5551;
  float _5552;
  float _5559;
  float _5560;
  float _5561;
  float _5593;
  uint _5625;
  float _5633;
  float _5635;
  float _5637;
  float _5638;
  float _5642;
  float _5654;
  float _5667;
  float _5668;
  float _5669;
  float _5671;
  float _5672;
  float _5673;
  float _5674;
  float _5678;
  float _5679;
  float _5682;
  float _5683;
  float _5687;
  float _5688;
  float _5691;
  float _5692;
  float _5693;
  float _5694;
  float _5695;
  float _5696;
  float _5697;
  float _5698;
  float _5700;
  float _5702;
  float _5704;
  float _5711;
  float _5716;
  float _5717;
  float _5718;
  float _5719;
  float _5720;
  float _5721;
  float _5722;
  float _5723;
  float _5724;
  float _5725;
  float4 _5736;
  float _5744;
  float _5746;
  float _5747;
  float _5748;
  float _5749;
  float4 _5758;
  float _5764;
  float _5767;
  float _5768;
  float _5771;
  float _5772;
  float _5773;
  float _5774;
  float4 _5783;
  float _5797;
  float _5798;
  float _5799;
  float _5809;
  float _5810;
  float _5811;
  float _5821;
  float _5822;
  float _5823;
  float _5833;
  float _5834;
  float _5835;
  float _5837;
  float _5842;
  float _5847;
  float _5852;
  float _5856;
  float _5857;
  float _5858;
  float _5864;
  float _5867;
  float _5871;
  float _5880;
  float _5881;
  float _5883;
  float _5884;
  float _5909;
  int _5912;
  float _5921;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5929;
  float _5931;
  float _5932;
  float _5933;
  float _5934;
  float _5935;
  float _5938;
  float _5940;
  float _5941;
  float _5942;
  float _5945;
  float _5948;
  float _5956;
  float _5963;
  bool _5964;
  float _5988;
  float4 _5996;
  float _6001;
  float _6002;
  float _6003;
  float4 _6032;
  float _6047;
  float _6048;
  float _6049;
  float _6051;
  float _6052;
  float _6053;
  float _6054;
  float _6055;
  float _6057;
  float _6059;
  float _6064;
  float _6065;
  float _6067;
  float _6068;
  float _6069;
  float _6070;
  float _6073;
  float _6074;
  float _6076;
  float _6080;
  float _6081;
  float _6083;
  float _6085;
  float _6086;
  float _6087;
  float _6088;
  float _6089;
  float _6090;
  float _6092;
  float _6093;
  float _6100;
  float _6107;
  float _6112;
  float _6114;
  float _6115;
  float _6116;
  float _6120;
  float _6121;
  float _6122;
  float _6124;
  float _6125;
  float _6126;
  float _6127;
  float _6128;
  float _6135;
  float _6136;
  float _6139;
  float _6142;
  float _6156;
  float _6158;
  float _6162;
  float _6163;
  float _6164;
  float _6174;
  float _6181;
  float _6186;
  float _6188;
  float _6189;
  float _6194;
  float _6203;
  float _6205;
  float _6206;
  float _6207;
  float _6209;
  float _6213;
  float _6214;
  float _6215;
  float _6223;
  float _6230;
  float _6231;
  float _6232;
  float _6256;
  float _6263;
  float _6275;
  float _6278;
  int _6289;
  int _6291;
  int _6296;
  bool _6298;
  float _6310;
  float _6311;
  float _6312;
  float _6314;
  float _6315;
  float _6316;
  float _6318;
  float _6319;
  float _6320;
  float _6322;
  float _6323;
  float _6324;
  float _6328;
  float _6332;
  float _6336;
  float _6338;
  float _6344;
  float _6348;
  float _6351;
  float _6354;
  float _6359;
  float _6388;
  float _6389;
  float _6390;
  float _6392;
  float _6393;
  float _6394;
  float _6395;
  float _6397;
  float _6398;
  float _6399;
  float _6400;
  int _6402;
  int _6403;
  float _6405;
  float _6406;
  float _6407;
  float _6408;
  float _6410;
  float _6411;
  float _6412;
  float _6413;
  float _6415;
  float _6416;
  float _6417;
  float _6418;
  float _6420;
  float _6421;
  float _6422;
  float _6424;
  float _6425;
  float _6426;
  float _6427;
  float _6433;
  float _6457;
  float _6458;
  float _6466;
  float _6471;
  float _6475;
  float _6476;
  bool _6477;
  bool _6478;
  float _6482;
  float _6488;
  float _6491;
  float _6493;
  bool _6496;
  bool _6497;
  bool _6498;
  bool _6499;
  float _6509;
  float _6510;
  float _6521;
  float _6523;
  float _6524;
  float _6525;
  float _6530;
  float _6539;
  float _6542;
  float _6543;
  float _6544;
  float _6555;
  float _6557;
  float _6561;
  float _6568;
  float _6569;
  float _6570;
  float _6573;
  float _6576;
  float _6593;
  float _6594;
  float _6595;
  float _6613;
  float _6617;
  float _6640;
  bool _6643;
  bool _6644;
  bool _6645;
  bool _6646;
  float _6678;
  float _6684;
  float _6689;
  float _6696;
  float _6700;
  int _6730;
  float _6739;
  float _6740;
  float _6743;
  float _6747;
  float _6749;
  float _6750;
  float _6751;
  float _6752;
  float _6753;
  float _6754;
  float _6775;
  float _6781;
  float _6783;
  float _6788;
  float _6791;
  float _6796;
  float _6800;
  float _6801;
  float _6803;
  bool _6806;
  float _6807;
  float _6808;
  float _6809;
  bool _6810;
  float _6819;
  float _6822;
  float _6828;
  float _6849;
  float _6850;
  float _6851;
  float _6856;
  float _6858;
  float _6860;
  float _6866;
  float _6869;
  float _6870;
  float _6874;
  int _6885;
  float _6902;
  float _6903;
  float _6904;
  float _6906;
  float _6907;
  float _6908;
  float _6910;
  float _6911;
  float _6912;
  float _6914;
  float _6915;
  float _6916;
  float _6920;
  float _6924;
  float _6928;
  float2 _6952;
  int _6960;
  float _6973;
  float _6979;
  float _7014;
  float _7015;
  float _7016;
  float _7018;
  float _7019;
  float _7020;
  float _7022;
  float _7023;
  float _7024;
  float _7026;
  float _7027;
  float _7028;
  float _7032;
  float _7036;
  float _7040;
  float _7043;
  float _7046;
  float _7049;
  float _7050;
  float _7056;
  float _7062;
  float _7077;
  float _7078;
  float _7079;
  float _7083;
  float _7084;
  float _7085;
  float _7089;
  float _7090;
  float _7091;
  float _7102;
  float _7103;
  float _7107;
  float _7108;
  float _7110;
  int _7112;
  float _7115;
  float _7116;
  float _7121;
  float _7126;
  float _7127;
  float _7128;
  float _7130;
  float _7151;
  float _7154;
  float _7155;
  float _7156;
  float _7159;
  float _7164;
  float _7167;
  float _7170;
  float _7174;
  float _7177;
  int _7192;
  float _7202;
  float _7206;
  float _7213;
  float _7214;
  int _7239;
  float _7240;
  float _7244;
  float _7248;
  float _7249;
  float _7250;
  float _7252;
  float _7253;
  float _7254;
  float _7255;
  float _7259;
  float _7261;
  float _7265;
  float _7269;
  float _7270;
  bool _7271;
  float _7285;
  float _7287;
  float _7289;
  float _7290;
  float _7291;
  float _7292;
  float _7293;
  float _7294;
  float _7295;
  float _7301;
  float _7308;
  float _7314;
  float _7316;
  float _7317;
  float _7318;
  float _7322;
  float _7323;
  float _7324;
  float _7326;
  float _7327;
  float _7329;
  float _7330;
  float _7331;
  float _7332;
  float _7333;
  float _7340;
  float _7341;
  float _7344;
  float _7347;
  float _7361;
  float _7363;
  float _7367;
  float _7368;
  float _7370;
  float _7380;
  float _7387;
  float _7392;
  float _7394;
  float _7395;
  float _7400;
  float _7409;
  float _7411;
  float _7412;
  float _7413;
  float _7415;
  float _7419;
  float _7420;
  float _7421;
  float _7429;
  float _7437;
  float _7438;
  float _7439;
  float _7440;
  float _7466;
  float _7467;
  float _7472;
  float _7477;
  float _7482;
  int _7501;
  int _7503;
  int _7507;
  bool _7509;
  float _7521;
  float _7522;
  float _7523;
  float _7525;
  float _7526;
  float _7527;
  float _7529;
  float _7530;
  float _7531;
  float _7533;
  float _7534;
  float _7535;
  float _7539;
  float _7543;
  float _7547;
  float _7549;
  float _7555;
  float _7559;
  float _7562;
  float _7565;
  float _7570;
  float _7599;
  float _7600;
  float _7601;
  float _7603;
  float _7604;
  float _7605;
  float _7606;
  float _7608;
  float _7609;
  float _7610;
  float _7611;
  int _7613;
  int _7614;
  float _7616;
  float _7617;
  float _7618;
  float _7619;
  float _7621;
  float _7622;
  float _7623;
  float _7624;
  float _7626;
  float _7627;
  float _7628;
  float _7629;
  float _7631;
  float _7632;
  float _7633;
  float _7635;
  float _7636;
  float _7637;
  float _7638;
  float _7644;
  float _7668;
  float _7669;
  float _7677;
  float _7682;
  float _7686;
  float _7687;
  bool _7688;
  bool _7689;
  float _7693;
  float _7699;
  float _7702;
  float _7704;
  bool _7707;
  bool _7708;
  bool _7709;
  bool _7710;
  float _7720;
  float _7721;
  float _7732;
  float _7734;
  float _7735;
  float _7736;
  float _7741;
  float _7750;
  float _7753;
  float _7754;
  float _7755;
  float _7766;
  float _7768;
  float _7772;
  float _7779;
  float _7780;
  float _7781;
  float _7784;
  float _7787;
  float _7804;
  float _7805;
  float _7806;
  float _7824;
  float _7828;
  float _7851;
  bool _7854;
  bool _7855;
  bool _7856;
  bool _7857;
  float _7889;
  float _7895;
  float _7900;
  float _7908;
  float _7912;
  int _7942;
  float _7950;
  float _7954;
  float _7955;
  float _7969;
  float _7970;
  float _7971;
  float _7972;
  float _7973;
  float _7974;
  float _7975;
  float _7976;
  int _7977;
  float _7982;
  int _7986;
  float _7990;
  float _7991;
  float4 _7999;
  int _8003;
  float _8004;
  float _8005;
  float _8006;
  float _8007;
  float _8011;
  float _8016;
  float _8018;
  float _8020;
  float _8021;
  float _8022;
  float _8023;
  float _8024;
  float _8025;
  float _8026;
  float _8027;
  float _8029;
  float _8035;
  float _8041;
  float _8047;
  float _8049;
  float _8050;
  float _8051;
  float _8055;
  float _8056;
  float _8057;
  float _8059;
  float _8060;
  float _8061;
  float _8062;
  float _8063;
  float _8064;
  float _8065;
  float _8072;
  float _8073;
  float _8076;
  float _8079;
  float _8093;
  float _8095;
  float _8099;
  float _8100;
  float _8102;
  float _8112;
  float _8119;
  float _8124;
  float _8126;
  float _8127;
  float _8132;
  float _8141;
  float _8143;
  float _8144;
  float _8145;
  float _8147;
  float _8151;
  float _8152;
  float _8153;
  float _8161;
  float _8168;
  float _8169;
  float _8170;
  float _8196;
  float _8197;
  float _8204;
  float _8216;
  bool _8217;
  float _8219;
  int _8229;
  bool _8231;
  bool _8234;
  float _8245;
  float _8246;
  float _8247;
  float _8249;
  float _8250;
  float _8251;
  float _8253;
  float _8254;
  float _8255;
  float _8257;
  float _8258;
  float _8259;
  float _8263;
  float _8267;
  float _8271;
  float _8273;
  float _8279;
  float _8283;
  float _8286;
  float _8289;
  float _8294;
  float _8323;
  float _8324;
  float _8325;
  float _8327;
  float _8328;
  float _8329;
  float _8330;
  float _8332;
  float _8333;
  float _8334;
  float _8335;
  int _8337;
  int _8338;
  float _8340;
  float _8341;
  float _8342;
  float _8343;
  float _8345;
  float _8346;
  float _8347;
  float _8348;
  float _8350;
  float _8351;
  float _8352;
  float _8353;
  float _8355;
  float _8356;
  float _8357;
  float _8359;
  float _8360;
  float _8361;
  float _8362;
  float _8368;
  float _8392;
  float _8393;
  float _8401;
  float _8406;
  float _8410;
  float _8411;
  bool _8412;
  bool _8413;
  float _8417;
  float _8423;
  float _8426;
  float _8428;
  bool _8431;
  bool _8432;
  bool _8433;
  bool _8434;
  float _8444;
  float _8445;
  float _8456;
  float _8458;
  float _8459;
  float _8460;
  float _8465;
  float _8474;
  float _8477;
  float _8478;
  float _8479;
  float _8490;
  float _8492;
  float _8496;
  float _8503;
  float _8504;
  float _8505;
  float _8508;
  float _8511;
  float _8528;
  float _8529;
  float _8530;
  float _8548;
  float _8552;
  float _8575;
  bool _8578;
  bool _8579;
  bool _8580;
  bool _8581;
  float _8613;
  float _8619;
  float _8624;
  float _8633;
  float _8637;
  int _8667;
  float _8676;
  float _8677;
  float _8678;
  float _8682;
  float _8687;
  float _8694;
  float _8700;
  float _8706;
  float _8708;
  float _8709;
  float _8710;
  float _8714;
  float _8715;
  float _8716;
  float _8718;
  float _8719;
  float _8720;
  float _8721;
  float _8722;
  float _8723;
  float _8724;
  float _8731;
  float _8732;
  float _8735;
  float _8738;
  float _8752;
  float _8754;
  float _8758;
  float _8759;
  float _8761;
  float _8771;
  float _8778;
  float _8783;
  float _8785;
  float _8786;
  float _8791;
  float _8800;
  float _8802;
  float _8803;
  float _8804;
  float _8806;
  float _8810;
  float _8811;
  float _8812;
  float _8820;
  float _8827;
  float _8828;
  float _8829;
  float _8855;
  float _8856;
  float _8863;
  float _8876;
  bool _8888;
  float _8899;
  float _8900;
  float _8901;
  float _8903;
  float _8904;
  float _8905;
  float _8907;
  float _8908;
  float _8909;
  float _8911;
  float _8912;
  float _8913;
  float _8917;
  float _8921;
  float _8925;
  float _8927;
  float _8933;
  float _8937;
  float _8940;
  float _8943;
  float _8948;
  float _8977;
  float _8978;
  float _8979;
  float _8981;
  float _8982;
  float _8983;
  float _8984;
  float _8986;
  float _8987;
  float _8988;
  float _8989;
  int _8991;
  int _8992;
  float _8994;
  float _8995;
  float _8996;
  float _8997;
  float _8999;
  float _9000;
  float _9001;
  float _9002;
  float _9004;
  float _9005;
  float _9006;
  float _9007;
  float _9009;
  float _9010;
  float _9011;
  float _9013;
  float _9014;
  float _9015;
  float _9016;
  float _9022;
  float _9046;
  float _9047;
  float _9055;
  float _9060;
  float _9064;
  float _9065;
  bool _9066;
  bool _9067;
  float _9071;
  float _9077;
  float _9080;
  float _9082;
  bool _9085;
  bool _9086;
  bool _9087;
  bool _9088;
  float _9098;
  float _9099;
  float _9110;
  float _9112;
  float _9113;
  float _9114;
  float _9119;
  float _9128;
  float _9131;
  float _9132;
  float _9133;
  float _9144;
  float _9146;
  float _9150;
  float _9157;
  float _9158;
  float _9159;
  float _9162;
  float _9165;
  float _9182;
  float _9183;
  float _9184;
  float _9202;
  float _9206;
  float _9229;
  bool _9232;
  bool _9233;
  bool _9234;
  bool _9235;
  float _9267;
  float _9273;
  float _9278;
  float _9287;
  float _9291;
  int _9321;
  float _9336;
  float _9337;
  float _9340;
  float _9348;
  float _9350;
  float _9357;
  float _9382;
  float2 _9385;
  float _9388;
  float2 _9412;
  float _9416;
  float _9417;
  float _9418;
  float _9433;
  float _9434;
  float _9435;
  float _9436;
  float _9437;
  float _9438;
  int _9442;
  float _9445;
  float _9448;
  float _9450;
  float _9454;
  float _9455;
  float _9457;
  float _9458;
  float _9461;
  float _9466;
  float _9467;
  float _9468;
  float _9469;
  float _9470;
  float _9472;
  float _9474;
  float _9477;
  float _9483;
  float _9484;
  float _9485;
  float _9498;
  float _9499;
  float _9500;
  float _9501;
  float _9502;
  float _9503;
  float _9504;
  float _9511;
  float _9515;
  float _9516;
  float _9520;
  float _9524;
  float _9525;
  float _9531;
  float _9538;
  float _9540;
  float _9541;
  float _9542;
  float _9544;
  float _9551;
  float _9553;
  float _9560;
  float _9561;
  float _9563;
  float _9565;
  float _9573;
  float _9577;
  float _9585;
  float _9586;
  float _9587;
  float _9598;
  float _9607;
  float _9608;
  float _9609;
  float _9622;
  float _9623;
  float _9624;
  float _9628;
  float _9633;
  float _9638;
  float _9644;
  float _9645;
  float _9649;
  float _9655;
  float _9659;
  float _9665;
  float _9668;
  float _9672;
  float _9681;
  float _9682;
  float _9683;
  float _9696;
  float _9697;
  float _9698;
  float _9699;
  float _9710;
  float _9715;
  float _9721;
  float _9781;
  float _9782;
  float _9784;
  float _9786;
  float _9790;
  float _9791;
  float _9793;
  float _9794;
  float _9795;
  float _9797;
  float _9798;
  float _9799;
  float _9805;
  float _9806;
  float _9807;
  float _9808;
  float _9811;
  float _9813;
  float _9815;
  float _9816;
  float _9818;
  float _9820;
  float _9826;
  float _9827;
  float _9833;
  bool _9834;
  float _9858;
  float _9863;
  float4 _9866;
  float4 _9871;
  float _9876;
  float _9878;
  float _9879;
  float _9883;
  float _9889;
  float _9890;
  float _9897;
  float _9898;
  float4 _9903;
  float4 _9908;
  float _9912;
  float _9918;
  float _9919;
  float _9920;
  float _9921;
  float _9924;
  float _9927;
  float _9934;
  float _9940;
  bool _9941;
  float _9965;
  float _9970;
  float4 _9971;
  float4 _9975;
  float4 _9985;
  float4 _9989;
  float _10002;
  float _10003;
  float _10004;
  float _10005;
  float _10006;
  float _10007;
  float _10013;
  float _10014;
  float _10015;
  float _10020;
  float _10021;
  float _10023;
  float _10024;
  float _10025;
  float _10026;
  float _10027;
  float _10048;
  float _10049;
  float _10050;
  float _10051;
  float _10052;
  float _10053;
  bool _10054;
  bool _10060;
  float _10096;
  float _10102;
  float _10109;
  float _10114;
  float _10121;
  float _10122;
  float _10123;
  float _10126;
  int _10128;
  float _10140;
  float _10141;
  float _10146;
  float _10147;
  float _10148;
  float _10152;
  float _10155;
  float _10158;
  float _10164;
  float _10165;
  float _10166;
  float _10186;
  float _10187;
  float _10188;
  float _10190;
  float _10217;
  float4 _10218;
  float4 _10222;
  float _10227;
  float _10228;
  float _10238;
  float4 _10242;
  float4 _10246;
  float _10277;
  float4 _10278;
  float4 _10282;
  float4 _10292;
  float4 _10296;
  float _10321;
  float _10322;
  int _10365;
  float _10378;
  float _10379;
  float _10385;
  float _10390;
  float _10391;
  float _10396;
  float _10407;
  float _10408;
  float _10409;
  float _10428;
  float _10429;
  float _10430;
  float _10431;
  float _10432;
  float _10433;
  float _10465;
  float _10467;
  float _10477;
  float _10498;
  float _10502;
  int __loop_jump_target = -1;
  float _40[4];
  _41 = (float)((uint)(SV_DispatchThreadID.x));
  _42 = (float)((uint)(SV_DispatchThreadID.y));
  _46 = _bufferSizeAndInvSize.z;
  _47 = _bufferSizeAndInvSize.w;
  _51 = _frameNumber.x;
  _63 = ((_46 * 2.0f) * ((((_41 + 0.5f) * 2.0f) + -0.5f) + ((float)((uint)((uint)(_51 & 1)))))) + -1.0f;
  _66 = 1.0f - ((_47 * 2.0f) * ((((_42 + 0.5f) * 2.0f) + -0.5f) + ((float)((uint)((uint)(((uint)((uint)(_51)) >> 1) & 1))))));
  _68 = _nearFarProj.x;
  _70 = _invViewProjRelative[0].x;
  _71 = _invViewProjRelative[1].x;
  _72 = _invViewProjRelative[2].x;
  _73 = _invViewProjRelative[3].x;
  _75 = _invViewProjRelative[0].y;
  _76 = _invViewProjRelative[1].y;
  _77 = _invViewProjRelative[2].y;
  _78 = _invViewProjRelative[3].y;
  _80 = _invViewProjRelative[0].z;
  _81 = _invViewProjRelative[1].z;
  _82 = _invViewProjRelative[2].z;
  _83 = _invViewProjRelative[3].z;
  _85 = _invViewProjRelative[0].w;
  _86 = _invViewProjRelative[1].w;
  _87 = _invViewProjRelative[2].w;
  _88 = _invViewProjRelative[3].w;
  _104 = mad(_83, 1e-07f, mad(_78, _66, (_63 * _73))) + _88;
  _105 = (mad(_80, 1e-07f, mad(_75, _66, (_63 * _70))) + _85) / _104;
  _106 = (mad(_81, 1e-07f, mad(_76, _66, (_63 * _71))) + _86) / _104;
  _107 = (mad(_82, 1e-07f, mad(_77, _66, (_63 * _72))) + _87) / _104;
  _109 = rsqrt(dot(float3(_105, _106, _107), float3(_105, _106, _107)));  // [sem: invLength]
  _110 = _109 * _105;
  _111 = _109 * _106;
  _112 = _109 * _107;
  _115 = (float)((uint)((uint)(((int)((uint)((uint)(_51)) * (uint)(73))) & 255)));
  _123 = frac(frac(dot(float2(((_115 * 32.665f) + _41), ((_115 * 11.815f) + _42)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _127 = _cloudVisibleRange;
  _132 = _renderFlags.x;
  _135 = _viewPos.x;
  _136 = _viewPos.y;
  _137 = _viewPos.z;
  _139 = _earthRadius;
  _141 = _atmosphereThickness;
  _142 = _141 + _139;
  _143 = _139 + _136;
  _144 = dot(float3(_110, _111, _112), float3(_110, _111, _112));
  _146 = dot(float3(_135, _143, _137), float3(_110, _111, _112)) * 2.0f;
  _147 = dot(float3(_135, _143, _137), float3(_135, _143, _137));
  _150 = _146 * _146;
  _151 = _144 * 4.0f;
  _153 = _150 - ((_147 - (_142 * _142)) * _151);
  if (!(_153 < 0.0f)) {
    _161 = ((sqrt(_153) - _146) / (_144 * 2.0f));
  } else {
    _161 = -1.0f;
  }
  if (!(_161 <= 0.0f)) {
    _165 = _precomputedAmbient7.y;
    _167 = _underwaterLightExtinction;
    _168 = (_167 == 0.0f);
    if (!_168) {
      _170 = _atmosphereSeaBaseline;
      _172 = _viewPos.y;
      _173 = _underwaterExtinctionStartDepth;
      _176 = _underwaterExtinctionEndDepth;
      _181 = saturate(((_170 - _173) - _172) / (_176 - _173));  // [sem: expr_sat]
    } else {
      _181 = 0.0f;  // [sem: expr_sat]
    }
    _183 = _underwatertExtinctionScale.x;
    _185 = -0.0f - (_183 * _167);
    _188 = _exposure0.x;
    _190 = _inverseExposureBoostMax;
    _191 = min(_190, max(1.0f, _188));
    _195 = exp2(((_181 * _185) / _191) * 1.442695f) * _165;
    _197 = _sunDirection.x;
    _198 = _sunDirection.y;
    _199 = _sunDirection.z;
    _200 = dot(float3(_110, _111, _112), float3(_197, _198, _199));
    _202 = _cloudPhaseConstFront;
    _203 = _202 * _202;
    _210 = (_200 * _200) + 1.0f;
    _211 = _203 + 1.0f;
    _212 = _200 * 2.0f;
    _219 = (((1.0f - _203) * 3.0f) / ((_203 + 2.0f) * 2.0f)) * 0.07957747f;
    _220 = (_210 / exp2(log2(_211 - (_202 * _212)) * 1.5f)) * _219;
    _221 = _cloudPhaseConstBack;
    _222 = _221 * _221;
    _228 = _222 + 1.0f;
    _229 = _221 * -2.0f;
    _236 = (((1.0f - _222) * 3.0f) / ((_222 + 2.0f) * 2.0f)) * 0.039788734f;
    _238 = ((_210 / exp2(log2(_228 - (_229 * _200)) * 1.5f)) * _236) + _220;
    _239 = _precomputedAmbient7.w;
    if (!_168) {
      _241 = _atmosphereSeaBaseline;
      _243 = _viewPos.y;
      _244 = _underwaterExtinctionStartDepth;
      _247 = _underwaterExtinctionEndDepth;
      _252 = saturate(((_241 - _244) - _243) / (_247 - _244));  // [sem: expr_sat]
    } else {
      _252 = 0.0f;  // [sem: expr_sat]
    }
    _257 = exp2(((_252 * _185) / _191) * 1.442695f) * _239;
    _259 = _moonDirection.x;
    _260 = _moonDirection.y;
    _261 = _moonDirection.z;
    _262 = dot(float3(_110, _111, _112), float3(_259, _260, _261));
    _264 = (_262 * _262) + 1.0f;
    _265 = _262 * 2.0f;
    _272 = (_264 / exp2(log2(_211 - (_265 * _202)) * 1.5f)) * _219;
    _280 = ((_264 / exp2(log2(_228 - (_229 * _262)) * 1.5f)) * _236) + _272;
    _282 = _cloudVisibleRange;
    _283 = min(_282, (((_127 * -0.9f) * saturate(_111 * 8.0f)) + _127));
    if (_132 > 0.5f) {
      _286 = _cloudDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_286)) + (uint)(-1))) > (uint)15)) {
        _290 = _cloudDensityVolumeInfo.y;
        if ((_290 & 1) == 0) {
          _492 = 0.0f;
          _493 = 3.4028235e+38f;
          _494 = ((int)((uint)((uint)(1) << (_286 & 31)) + (uint)(-1)));
        } else {
          _299 = 0;
          _300 = 3.4028235e+38f;
          _301 = 0.0f;
          _302 = 0;
          while(true) {
            if ((uint)_299 < (uint)_286) {
              _307 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[0].x;
              _308 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[1].x;
              _309 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[2].x;
              _311 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[0].y;
              _312 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[1].y;
              _313 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[2].y;
              _315 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[0].z;
              _316 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[1].z;
              _317 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[2].z;
              _319 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[0].w;
              _320 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[1].w;
              _321 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal)[2].w;
              _325 = mad(_315, _137, mad(_311, _136, (_307 * _135))) + _319;
              _329 = mad(_316, _137, mad(_312, _136, (_308 * _135))) + _320;
              _333 = mad(_317, _137, mad(_313, _136, (_309 * _135))) + _321;
              _336 = mad(_315, _112, mad(_311, _111, (_307 * _110)));
              _339 = mad(_316, _112, mad(_312, _111, (_308 * _110)));
              _342 = mad(_317, _112, mad(_313, _111, (_309 * _110)));
              _343 = abs(_336);
              bool __defer_304_348 = false;
              if (!(_343 < 1e-06f) || !(abs(_325) > 0.5f)) {
                __defer_304_348 = true;
              } else {
                _482 = _300;
                _483 = _301;
                _484 = _302;
              }
              if (__defer_304_348) {
                _349 = abs(_339);
                bool __defer_348_354 = false;
                if (!(_349 < 1e-06f) || !(abs(_329) > 0.5f)) {
                  __defer_348_354 = true;
                } else {
                  _482 = _300;
                  _483 = _301;
                  _484 = _302;
                }
                if (__defer_348_354) {
                  _355 = abs(_342);
                  bool __defer_354_360 = false;
                  if (!(_355 < 1e-06f) || !(abs(_333) > 0.5f)) {
                    __defer_354_360 = true;
                  } else {
                    _482 = _300;
                    _483 = _301;
                    _484 = _302;
                  }
                  if (__defer_354_360) {
                    _370 = max(_343, 1e-06f) * select((_336 < 0.0f), -1.0f, 1.0f);
                    _371 = max(_349, 1e-06f) * select((_339 < 0.0f), -1.0f, 1.0f);
                    _372 = max(_355, 1e-06f) * select((_342 < 0.0f), -1.0f, 1.0f);
                    _376 = (-0.5f - _325) / _370;
                    _377 = (-0.5f - _329) / _371;
                    _378 = (-0.5f - _333) / _372;
                    _382 = (0.5f - _325) / _370;
                    _383 = (0.5f - _329) / _371;
                    _384 = (0.5f - _333) / _372;
                    _395 = max(max(max(min(_376, _382), min(_377, _383)), min(_378, _384)), 0.0f);
                    _396 = min(min(min(max(_376, _382), max(_377, _383)), max(_378, _384)), _161);
                    if (!(_396 < _395)) {
                      _400 = __3__37__0__0__g_cloudDensityVolumes[_299]._shapeParameter.z;
                      _401 = __3__37__0__0__g_cloudDensityVolumes[_299]._shapeParameter.w;
                      _403 = __3__37__0__0__g_cloudDensityVolumes[_299]._macroNoiseParameter.y;
                      _405 = __3__37__0__0__g_cloudDensityVolumes[_299]._modeParameter.x;
                      _408 = __3__37__0__0__g_cloudDensityVolumes[_299]._tornadoParameter.x;
                      _409 = __3__37__0__0__g_cloudDensityVolumes[_299]._tornadoParameter.y;
                      _414 = (max(_403, 0.0f) * 0.5f) + (max(_401, 0.0001f) - _400);
                      if (_405 == 1) {
                        _419 = __3__37__0__0__g_cloudDensityVolumes[_299]._animationParameter.x;
                        _420 = __3__37__0__0__g_cloudDensityVolumes[_299]._spiralParameter.z;
                        _421 = __3__37__0__0__g_cloudDensityVolumes[_299]._spiralParameter.y;
                        _423 = __3__37__0__0__g_cloudDensityVolumes[_299]._vortexParameter.w;
                        _442 = (((_414 + 1.001f) + max(_419, 0.0f)) + (max(_423, 0.0f) * 0.5f));
                        _443 = (1.0f / max(max(_421, _420), 0.0001f));
                      } else {
                        if (_405 == 2) {
                          _442 = ((_414 + 0.001f) + max(max(_408, _409), 0.0001f));
                          _443 = 0.0f;
                        } else {
                          _442 = (_414 + 1.001f);
                          _443 = 1.0f;
                        }
                      }
                      _444 = _442 * 0.5f;
                      if (!(_444 <= 0.0f)) {
                        _447 = _443 * _329;
                        _448 = _443 * _339;
                        _449 = dot(float3(_336, _448, _342), float3(_336, _448, _342));
                        _452 = dot(float3(_325, _447, _333), float3(_325, _447, _333)) - (_444 * _444);
                        bool __defer_446_472 = false;
                        if (_449 < 1e-12f) {
                          _473 = (_452 < 0.0f);
                          _474 = _395;
                          _475 = _396;
                          __defer_446_472 = true;
                        } else {
                          _457 = dot(float3(_325, _447, _333), float3(_336, _448, _342));
                          _460 = (_457 * _457) - (_452 * _449);
                          if (!(_460 < 0.0f)) {
                            _463 = sqrt(_460);
                            _467 = max(_395, (((-0.0f - _457) - _463) / _449));
                            _470 = min(_396, ((_463 - _457) / _449));
                            _473 = (_470 >= _467);
                            _474 = _467;
                            _475 = _470;
                            __defer_446_472 = true;
                          } else {
                            _482 = _300;
                            _483 = _301;
                            _484 = _302;
                          }
                        }
                        if (__defer_446_472) {
                          if (_473) {
                            _482 = min(_300, _474);
                            _483 = max(_301, _475);
                            _484 = ((int)(_302) | (int)((int)((uint)(1) << _299)));
                          } else {
                            _482 = _300;
                            _483 = _301;
                            _484 = _302;
                          }
                        }
                      } else {
                        _482 = _300;
                        _483 = _301;
                        _484 = _302;
                      }
                    } else {
                      _482 = _300;
                      _483 = _301;
                      _484 = _302;
                    }
                  }
                }
              }
              _485 = (int)(_299) + (int)(1);
              if ((uint)_485 < (uint)16) {
                _299 = _485;
                _300 = _482;
                _301 = _483;
                _302 = _484;
                continue;
              } else {
                _488 = _482;
                _489 = _483;
                _490 = _484;
              }
            } else {
              _488 = _300;
              _489 = _301;
              _490 = _302;
            }
            _492 = _488;
            _493 = _489;
            _494 = _490;
            break;
          }
        }
      } else {
        _492 = 3.4028235e+38f;
        _493 = 0.0f;
        _494 = 0;
      }
      _496 = _heightFogDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_496)) + (uint)(-1))) > (uint)15)) {
        _500 = _heightFogDensityVolumeInfo.y;
        if ((_500 & 1) == 0) {
          _624 = 0.0f;
          _625 = 3.4028235e+38f;
          _626 = ((int)((uint)((uint)(1) << (_496 & 31)) + (uint)(-1)));
        } else {
          _509 = 0;
          _510 = 3.4028235e+38f;
          _511 = 0.0f;
          _512 = 0;
          while(true) {
            if ((uint)_509 < (uint)_496) {
              _517 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[0].x;
              _518 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[1].x;
              _519 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[2].x;
              _521 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[0].y;
              _522 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[1].y;
              _523 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[2].y;
              _525 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[0].z;
              _526 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[1].z;
              _527 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[2].z;
              _529 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[0].w;
              _530 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[1].w;
              _531 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal)[2].w;
              _535 = mad(_525, _137, mad(_521, _136, (_517 * _135))) + _529;
              _539 = mad(_526, _137, mad(_522, _136, (_518 * _135))) + _530;
              _543 = mad(_527, _137, mad(_523, _136, (_519 * _135))) + _531;
              _546 = mad(_525, _112, mad(_521, _111, (_517 * _110)));
              _549 = mad(_526, _112, mad(_522, _111, (_518 * _110)));
              _552 = mad(_527, _112, mad(_523, _111, (_519 * _110)));
              _553 = abs(_546);
              bool __defer_514_558 = false;
              if (!(_553 < 1e-06f) || !(abs(_535) > 0.5f)) {
                __defer_514_558 = true;
              } else {
                _614 = _510;
                _615 = _511;
                _616 = _512;
              }
              if (__defer_514_558) {
                _559 = abs(_549);
                bool __defer_558_564 = false;
                if (!(_559 < 1e-06f) || !(abs(_539) > 0.5f)) {
                  __defer_558_564 = true;
                } else {
                  _614 = _510;
                  _615 = _511;
                  _616 = _512;
                }
                if (__defer_558_564) {
                  _565 = abs(_552);
                  bool __defer_564_570 = false;
                  if (!(_565 < 1e-06f) || !(abs(_543) > 0.5f)) {
                    __defer_564_570 = true;
                  } else {
                    _614 = _510;
                    _615 = _511;
                    _616 = _512;
                  }
                  if (__defer_564_570) {
                    _580 = max(_553, 1e-06f) * select((_546 < 0.0f), -1.0f, 1.0f);
                    _581 = max(_559, 1e-06f) * select((_549 < 0.0f), -1.0f, 1.0f);
                    _582 = max(_565, 1e-06f) * select((_552 < 0.0f), -1.0f, 1.0f);
                    _586 = (-0.5f - _535) / _580;
                    _587 = (-0.5f - _539) / _581;
                    _588 = (-0.5f - _543) / _582;
                    _592 = (0.5f - _535) / _580;
                    _593 = (0.5f - _539) / _581;
                    _594 = (0.5f - _543) / _582;
                    _605 = max(max(max(min(_586, _592), min(_587, _593)), min(_588, _594)), 0.0f);
                    _606 = min(min(min(max(_586, _592), max(_587, _593)), max(_588, _594)), _161);
                    if (!(_606 < _605)) {
                      _614 = min(_510, _605);
                      _615 = max(_511, _606);
                      _616 = ((int)(_512) | (int)((int)((uint)(1) << _509)));
                    } else {
                      _614 = _510;
                      _615 = _511;
                      _616 = _512;
                    }
                  }
                }
              }
              _617 = (int)(_509) + (int)(1);
              if ((uint)_617 < (uint)16) {
                _509 = _617;
                _510 = _614;
                _511 = _615;
                _512 = _616;
                continue;
              } else {
                _620 = _614;
                _621 = _615;
                _622 = _616;
              }
            } else {
              _620 = _510;
              _621 = _511;
              _622 = _512;
            }
            _624 = _620;
            _625 = _621;
            _626 = _622;
            break;
          }
        }
      } else {
        _624 = 3.4028235e+38f;
        _625 = 0.0f;
        _626 = 0;
      }
      _632 = log2(exp2(log2(max(1.0f, (_282 * 0.00033333333f))) * 0.015625f));
      _637 = 1;
      _638 = 0.0f;
      _639 = 0.0f;
      _640 = 0.0f;
      _641 = 0.0f;
      _642 = 0.0f;
      _643 = 0.0f;
      _644 = 0.0f;
      _645 = 0.0f;
      _646 = 0.0f;
      _647 = 0.0f;
      _648 = 0.0f;
      _649 = 0.0f;
      _650 = 0.0f;
      _651 = 0.0f;
      _652 = 0;
      _653 = 0;
      _654 = 128.0f;
      while(true) {
        _656 = (float)((int)(_652));
        _666 = (((exp2(select(((uint)_652 < (uint)12), (_656 * 0.33f), (_656 + -8.039999f)) * _632) + -1.0f) * (_283 + -128.0f)) / (exp2(_632 * 64.0f) + -1.0f)) + 128.0f;
        _667 = min(_666, _161);
        _669 = max(0.0f, (_667 - _654));
        _671 = (_669 * _123) + _654;
        _673 = _distanceScale;
        _674 = _673 * _669;
        _678 = (_671 * _110) + _135;
        _679 = (_671 * _111) + _136;
        _680 = (_671 * _112) + _137;
        _682 = _climateTextureSize.x;
        _683 = _climateTextureSize.y;
        _686 = (float)((int)((int)(_682) >> 1));
        _687 = (float)((int)((int)(_683) >> 1));
        _689 = _climateTextureOnePixelMeter.x;
        _690 = _climateTextureOnePixelMeter.y;
        _695 = (float)((int)(_682));
        _696 = (float)((int)(_683));
        _702 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_686 + (_678 / _689)) / _695), (1.0f - ((_687 + (_680 / _690)) / _696))), 0.0f);
        _709 = select(and((_671 >= _492), (_671 <= _493)), _494, 0);
        _713 = select(and((_667 >= _492), (_667 <= _493)), _494, 0);
        _717 = select(and((_671 >= _624), (_671 <= _625)), _626, 0);
        _721 = (_667 * _110) + _135;
        _722 = (_667 * _111) + _136;
        _723 = (_667 * _112) + _137;
        _725 = _viewPos.x;
        _726 = _viewPos.z;
        _727 = _721 - _725;
        _728 = _723 - _726;
        _732 = sqrt((_727 * _727) + (_728 * _728));
        _734 = _cloudAltitude;
        _739 = _734 - (max(((_732 * _732) + -400000.0f), 0.0f) * 1e-06f);
        _741 = _cloudAlpha;
        _742 = _cloudBaseScale;
        _743 = _742 * 0.0004f;
        _744 = _cloudBaseContrast;
        _745 = _744 * 10.0f;
        _747 = _cloudThickness;
        _749 = _earthRadius;
        _751 = _749 + _722;
        _760 = ((sqrt(((_723 * _723) + (_721 * _721)) + (_751 * _751)) - _739) - _749) / _747;
        if (!or((_760 < 0.0f), (_760 > 1.0f))) {
          _766 = _cloudBaseDensity;
          _772 = _cloudSeed;
          _774 = _time.x;
          _775 = _cloudFlow;
          _776 = _cloudScrollMultiplier;
          _781 = _743 * _721;
          _783 = _743 * _723;
          _785 = ((_743 * (_722 - _739)) - _772) - (((_776 * 0.001f) * _775) * _774);
          _786 = _cloudScroll.x;
          _787 = _cloudScroll.y;
          _788 = _743 * _786;
          _790 = _743 * _787;
          _817 = 1.0f - sqrt(saturate((1.0f - _760) * 1.4285715f));
          _819 = saturate(_760 * 10.0f);  // [sem: expr_sat]
          _823 = max((_817 * 0.5f), ((_817 * _817) * _817));
          _824 = _745 + 1.0f;
          _826 = (_702.x + -1.55f) + (saturate((_766 * 0.5f) + 0.175f) * 3.0f);
          _836 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_781 * 0.7f) + 0.37f) - (_790 * 0.3600427f)) - (_788 * 0.9863413f)), (_785 + 0.29f), ((((_783 * 0.7f) + 0.71f) - (_790 * 0.9863413f)) + (_788 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_826 / _824)) * ((_744 * 12.857142f) + 1.2857143f)) - _823) * _819;
          _843 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_781 - (_788 * 5.0f)), _785, (_783 - (_790 * 5.0f))), 0.0f)).x) + -0.5f) * _824) + _826) - _823) * _819;
          if (!and((_836 <= 0.0f), (_843 <= 0.0f))) {
            _854 = ((1.0f - ((1.0f - _843) * (1.0f - _836))) * _741);
          } else {
            _854 = 0.0f;
          }
        } else {
          _854 = 0.0f;
        }
        _855 = _cloudFadeRange;
        _856 = (_855 > 1e-05f);
        if (_856) {
          _858 = _cloudNear;
          _866 = saturate((((1.0f - _858) * _732) / max(1e-05f, _855)) + _858);  // [sem: expr_sat]
        } else {
          _866 = 1.0f;  // [sem: expr_sat]
        }
        _869 = _cloudDensityVolumeInfo.x;
        _871 = select(((uint)_869 < (uint)17), _869, 0);
        _872 = (_871 == 0);
        if (!or((_713 == 0), _872)) {
          _876 = _cloudDensityVolumeInfo.y;
          _878 = ((_876 & 32) != 0);
          _882 = 0.0f;
          _883 = 0;
          while(true) {
            if ((uint)_883 < (uint)_871) {
              if (!((((int)((uint)(1) << _883)) & _713) == 0)) {
                _892 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[0].x;
                _893 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[1].x;
                _894 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[2].x;
                _896 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[0].y;
                _897 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[1].y;
                _898 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[2].y;
                _900 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[0].z;
                _901 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[1].z;
                _902 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[2].z;
                _904 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[0].w;
                _905 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[1].w;
                _906 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_883]._relativeWorldToLocal)[2].w;
                _910 = mad(_900, _723, mad(_896, _722, (_892 * _721))) + _904;
                _914 = mad(_901, _723, mad(_897, _722, (_893 * _721))) + _905;
                _918 = mad(_902, _723, mad(_898, _722, (_894 * _721))) + _906;
                _920 = abs(_914);
                _926 = max((abs(_910) + -0.5f), max((_920 + -0.5f), (abs(_918) + -0.5f)));
                if (!(_926 >= 0.0f)) {
                  _930 = __3__37__0__0__g_cloudDensityVolumes[_883]._shapeParameter.y;
                  _933 = max((saturate(_930) * 0.5f), 0.0001f);
                  _936 = saturate((_933 + _926) / _933);  // [sem: expr_sat]
                  _941 = 1.0f - ((_936 * _936) * (3.0f - (_936 * 2.0f)));
                  if (!(_941 <= 0.0f)) {
                    bool __defer_943_969 = false;
                    if (!(_878) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_910 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_914 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_918 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_883)) << 3))), 0))).x) > 0.5f)) {
                      __defer_943_969 = true;
                    } else {
                      _1277 = _882;
                    }
                    if (__defer_943_969) {
                      _970 = __3__37__0__0__g_cloudDensityVolumes[_883]._shapeParameter.x;
                      if ((_876 & 96) == 96) {
                        _1277 = ((_941 * _970) + _882);
                      } else {
                        _975 = __3__37__0__0__g_cloudDensityVolumes[_883]._shapeParameter.z;
                        _976 = __3__37__0__0__g_cloudDensityVolumes[_883]._shapeParameter.w;
                        _978 = __3__37__0__0__g_cloudDensityVolumes[_883]._macroNoiseParameter.x;
                        _979 = __3__37__0__0__g_cloudDensityVolumes[_883]._macroNoiseParameter.y;
                        _980 = __3__37__0__0__g_cloudDensityVolumes[_883]._macroNoiseParameter.z;
                        _981 = __3__37__0__0__g_cloudDensityVolumes[_883]._macroNoiseParameter.w;
                        _983 = __3__37__0__0__g_cloudDensityVolumes[_883]._detailNoiseParameter.z;
                        _984 = __3__37__0__0__g_cloudDensityVolumes[_883]._detailNoiseParameter.w;
                        _986 = __3__37__0__0__g_cloudDensityVolumes[_883]._modeParameter.x;
                        _987 = __3__37__0__0__g_cloudDensityVolumes[_883]._modeParameter.y;
                        _989 = __3__37__0__0__g_cloudDensityVolumes[_883]._vortexParameter.x;
                        _990 = __3__37__0__0__g_cloudDensityVolumes[_883]._vortexParameter.y;
                        _991 = __3__37__0__0__g_cloudDensityVolumes[_883]._vortexParameter.z;
                        _992 = __3__37__0__0__g_cloudDensityVolumes[_883]._vortexParameter.w;
                        _994 = __3__37__0__0__g_cloudDensityVolumes[_883]._spiralParameter.x;
                        _995 = __3__37__0__0__g_cloudDensityVolumes[_883]._spiralParameter.y;
                        _996 = __3__37__0__0__g_cloudDensityVolumes[_883]._spiralParameter.z;
                        _997 = __3__37__0__0__g_cloudDensityVolumes[_883]._spiralParameter.w;
                        _999 = __3__37__0__0__g_cloudDensityVolumes[_883]._animationParameter.x;
                        _1000 = __3__37__0__0__g_cloudDensityVolumes[_883]._animationParameter.y;
                        _1001 = __3__37__0__0__g_cloudDensityVolumes[_883]._animationParameter.w;
                        _1003 = __3__37__0__0__g_cloudDensityVolumes[_883]._flowParameter.x;
                        _1004 = __3__37__0__0__g_cloudDensityVolumes[_883]._flowParameter.y;
                        _1005 = __3__37__0__0__g_cloudDensityVolumes[_883]._flowParameter.z;
                        _1007 = __3__37__0__0__g_cloudDensityVolumes[_883]._tornadoParameter.x;
                        _1008 = __3__37__0__0__g_cloudDensityVolumes[_883]._tornadoParameter.y;
                        _1009 = __3__37__0__0__g_cloudDensityVolumes[_883]._tornadoParameter.z;
                        _1010 = __3__37__0__0__g_cloudDensityVolumes[_883]._tornadoParameter.w;
                        bool __defer_974_1047 = false;
                        if (_878) {
                          __defer_974_1047 = true;
                        } else {
                          _1016 = (max(_979, 0.0f) * 0.5f) + (max(_976, 0.0001f) - _975);
                          if (_986 == 1) {
                            _1038 = (((_1016 + 1.001f) + max(_999, 0.0f)) + (max(_992, 0.0f) * 0.5f));
                            _1039 = (1.0f / max(max(_995, _996), 0.0001f));
                          } else {
                            if (_986 == 2) {
                              _1038 = ((_1016 + 0.001f) + max(max(_1007, _1008), 0.0001f));
                              _1039 = 0.0f;
                            } else {
                              _1038 = (_1016 + 1.001f);
                              _1039 = 1.0f;
                            }
                          }
                          _1040 = _1038 * 0.5f;
                          _1041 = _1039 * _914;
                          if (_1040 > 0.0f) {
                            if (dot(float3(_910, _1041, _918), float3(_910, _1041, _918)) < (_1040 * _1040)) {
                              __defer_974_1047 = true;
                            } else {
                              _1277 = _882;
                            }
                          } else {
                            _1277 = _882;
                          }
                        }
                        if (__defer_974_1047) {
                          _1049 = _time.x;
                          _1054 = sqrt((_918 * _918) + (_910 * _910)) * 2.0f;
                          _1058 = saturate(1.0f - (_1054 / max(_990, 0.0001f)));  // [sem: expr_sat]
                          _1059 = _1049 * _1001;
                          _1060 = (_986 == 1);
                          _1061 = (_986 == 2);
                          bool __defer_1047_1171 = false;
                          bool __defer_1047_1160 = false;
                          if (_1060) {
                            _1138 = exp2(log2(_1058) * max(_997, 0.0001f));
                            _1140 = max(_996, 0.0001f);
                            _1144 = _914 / (((max(_995, 0.0001f) - _1140) * _1138) + _1140);
                            _1151 = (((_1058 * _1058) * _989) * ((_1054 * _991) + _914)) - (_1058 * _1059);
                            _1152 = sin(_1151);
                            _1153 = cos(_1151);
                            _1156 = (_1153 * _910) - (_1152 * _918);
                            _1159 = (_1153 * _918) + (_1152 * _910);
                            if (_1061) {
                              _1161 = 0.0f;
                              _1162 = 1.0f;
                              _1163 = _1138;
                              _1164 = _1058;
                              _1165 = _1156;
                              _1166 = _1144;
                              _1167 = _1159;
                              __defer_1047_1160 = true;
                            } else {
                              _1172 = _1138;
                              _1173 = _1156;
                              _1174 = _1144;
                              _1175 = _1159;
                              __defer_1047_1171 = true;
                            }
                          } else {
                            if (_1061) {
                              _1065 = saturate(_914 + 0.5f);  // [sem: expr_sat]
                              _1071 = max(_1007, 0.0001f);
                              _1074 = ((max(_1008, 0.0001f) - _1071) * exp2(log2(_1065) * max(_1009, 0.0001f))) + _1071;
                              _1076 = atan(_918 / _910);
                              _1079 = (_910 < 0.0f);
                              _1080 = (_910 == 0.0f);
                              _1081 = (_918 >= 0.0f);
                              _1082 = (_918 < 0.0f);
                              _1092 = max(((float)((uint)((uint)(_987)))), 1.0f);
                              _1093 = _1065 * _991;
                              _1104 = _1074 * _984;
                              _1106 = max((_1074 - _1104), 0.0f);
                              _1107 = _1054 - _1106;
                              _1108 = _1106 * (acos(min(max(cos(((((_1093 * -6.2831855f) - _1059) + select(and(_1080, _1081), 1.5707964f, select(and(_1080, _1082), -1.5707964f, select(and(_1079, _1082), (_1076 + -3.1415927f), select(and(_1079, _1081), (_1076 + 3.1415927f), _1076))))) * _1092) + _994), -1.0f), 1.0f)) / _1092);
                              _1113 = _1054 - _1074;
                              _1122 = saturate(1.0f - (_1054 / _1074));  // [sem: expr_sat]
                              _1125 = ((_1122 + _1093) * _989) - _1059;
                              _1126 = sin(_1125);
                              _1127 = cos(_1125);
                              _1161 = ((saturate(_992) * (((-0.0f - _1113) - _1104) + sqrt((_1107 * _1107) + (_1108 * _1108)))) + _1113);
                              _1162 = _1074;
                              _1163 = 0.0f;
                              _1164 = _1122;
                              _1165 = ((_1127 * _910) - (_1126 * _918));
                              _1166 = _914;
                              _1167 = ((_1127 * _918) + (_1126 * _910));
                              __defer_1047_1160 = true;
                            } else {
                              _1172 = 0.0f;
                              _1173 = _910;
                              _1174 = _914;
                              _1175 = _918;
                              __defer_1047_1171 = true;
                            }
                          }
                          if (__defer_1047_1160) {
                            _1187 = _1162;
                            _1188 = _1163;
                            _1189 = _1164;
                            _1190 = _1165;
                            _1191 = _1166;
                            _1192 = _1167;
                            _1193 = max(_1161, ((_920 * 2.0f) + -1.0f));
                          }
                          if (__defer_1047_1171) {
                            _1176 = _1173 * 2.0f;
                            _1177 = _1174 * 2.0f;
                            _1178 = _1175 * 2.0f;
                            _1187 = 1.0f;
                            _1188 = _1172;
                            _1189 = _1058;
                            _1190 = _1173;
                            _1191 = _1174;
                            _1192 = _1175;
                            _1193 = (sqrt(((_1177 * _1177) + (_1176 * _1176)) + (_1178 * _1178)) + -1.0f);
                          }
                          if (_979 > 0.0f) {
                            _1196 = _1049 * _1000;
                            _1200 = max(_978, 0.0001f);
                            _1218 = (_1193 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1196 * _1003) + _980) + (_1200 * _1190)), (((_1196 * _1004) + _981) + (_1200 * _1191)), (((_1196 * _1005) + _983) + (_1200 * _1192))), 0.0f)).x) + -0.5f) * _979));
                          } else {
                            _1218 = _1193;
                          }
                          if (and(_1060, (_992 > 0.0f))) {
                            _1223 = atan(_918 / _910);
                            _1226 = (_910 < 0.0f);
                            _1227 = (_910 == 0.0f);
                            _1228 = (_918 >= 0.0f);
                            _1229 = (_918 < 0.0f);
                            _1251 = (_1218 - (((_992 * 0.5f) * _1189) * cos(((((_1054 * _991) - _1059) + select(and(_1227, _1228), 1.5707964f, select(and(_1227, _1229), -1.5707964f, select(and(_1226, _1229), (_1223 + -3.1415927f), select(and(_1226, _1228), (_1223 + 3.1415927f), _1223))))) * max(((float)((uint)((uint)(_987)))), 1.0f)) + _994)));
                          } else {
                            _1251 = _1218;
                          }
                          if (and(_1061, (_1010 > 0.0f))) {
                            _1259 = max(_1251, ((_1187 * _1010) - _1054));
                          } else {
                            _1259 = _1251;
                          }
                          _1261 = max(_976, 0.0001f);
                          _1267 = saturate((((_975 - (_1188 * _999)) + _1259) + _1261) / (_1261 * 2.0f));  // [sem: expr_sat]
                          _1277 = (((_941 * _970) * (1.0f - ((_1267 * _1267) * (3.0f - (_1267 * 2.0f))))) + _882);
                        }
                      }
                    }
                  } else {
                    _1277 = _882;
                  }
                } else {
                  _1277 = _882;
                }
              } else {
                _1277 = _882;
              }
              _1278 = (int)(_883) + (int)(1);
              if ((uint)_1278 < (uint)16) {
                _882 = _1277;
                _883 = _1278;
                continue;
              } else {
                _1281 = _1277;
              }
            } else {
              _1281 = _882;
            }
            break;
            break;
          }
          _1284 = saturate(_1281);  // [sem: _1281_sat]
        } else {
          _1284 = 0.0f;  // [sem: _1281_sat]
        }
        _1287 = (saturate(_1284 + (_866 * _854)) > 0.001f);
        if (and((_653 != 0), _1287)) {
          _5606 = _654;
          _5607 = 0;
          _5608 = ((int)((uint)((uint)(_652)) + (uint)(-2)));
          _5609 = _651;
          _5610 = _650;
          _5611 = _649;
          _5612 = _648;
          _5613 = _647;
          _5614 = _646;
          _5615 = _645;
          _5616 = _644;
          _5617 = _643;
          _5618 = _642;
          _5619 = _641;
          _5620 = _640;
          _5621 = _639;
          _5622 = _638;
          _5623 = _637;
          _5624 = 0;
        } else {
          _1293 = ((uint)_652 < (uint)62);
          _1295 = ((int)(uint)(_1287)) ^ 1;
          _1298 = (uint)((uint)(_652)) + (uint)((uint)(select(_1293, _1295, 0)));
          _1300 = _747 + _734;
          if (!(_666 < _161) || !(or(and((_626 != 0), (_666 < _625)), or(and((_494 != 0), (_666 < _493)), (_679 < _1300))))) {
            _1314 = (_136 > _1300);
          } else {
            _1314 = true;
          }
          _1327 = _679 + _139;
          _1328 = _678 * _678;
          _1330 = _680 * _680;
          _1331 = _1330 + _1328;
          _1333 = sqrt(_1331 + (_1327 * _1327));
          _1334 = _678 / _1333;
          _1335 = _1327 / _1333;
          _1336 = _680 / _1333;
          _1337 = _1333 - _749;
          if (_1337 > 0.0f) {
            _1340 = dot(float3(_1334, _1335, _1336), float3(_110, _111, _112));
            _1342 = _sunDirection.x;
            _1343 = _sunDirection.y;
            _1344 = _sunDirection.z;
            _1347 = _atmosphereThickness;
            _1350 = min(max(_1337, 16.0f), (_1347 + -16.0f));
            _1358 = max(_1350, 0.0f);
            _1365 = (-0.0f - sqrt((_1358 + (_749 * 2.0f)) * _1358)) / (_1358 + _749);
            _1366 = (_1340 > _1365);
            if (_1366) {
              _1388 = ((exp2(log2(saturate((_1340 - _1365) / (1.0f - _1365))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1388 = ((exp2(log2(saturate((_1365 - _1340) / (_1365 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1390 = (exp2(log2(saturate((_1350 + -16.0f) / (_1347 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _1397 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1390, _1388, ((1.0f - exp2(-1.1541561f - (dot(float3(_1334, _1335, _1336), float3(_1342, _1343, _1344)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1402 = _moonDirection.x;
            _1403 = _moonDirection.y;
            _1404 = _moonDirection.z;
            if (_1366) {
              _1427 = ((exp2(log2(saturate((_1340 - _1365) / (1.0f - _1365))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1427 = ((exp2(log2(saturate((_1365 - _1340) / (_1365 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1433 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1390, _1427, ((1.0f - exp2(-1.1541561f - (dot(float3(_1334, _1335, _1336), float3(_1402, _1403, _1404)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1441 = _1397.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1442 = _1397.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1443 = _1397.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1444 = (_1433.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1445 = (_1433.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1446 = (_1433.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1441 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1442 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1443 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1444 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1445 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1446 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1448 = _moonDirection.x;
          _1449 = _moonDirection.y;
          _1450 = _moonDirection.z;
          _1452 = _sunDirection.x;
          _1453 = _sunDirection.y;
          _1454 = _sunDirection.z;
          _1455 = max(_1337, 0.01f);
          _1456 = -0.0f - _1455;
          _1458 = _rayleighScaledHeight;
          _1460 = _mieScaledHeight;
          _1465 = exp2((_1456 / _1458) * 1.442695f);
          _1466 = exp2((_1456 / _1460) * 1.442695f);
          _1467 = _678 - _725;
          _1468 = _680 - _726;
          _1471 = (_1467 * _1467) + (_1468 * _1468);
          _1472 = sqrt(_1471);
          _1476 = max(((_1472 * _1472) + -400000.0f), 0.0f) * 1e-06f;
          _1477 = _734 - _1476;
          _1479 = _cloudDetailScale;
          _1480 = _1479 * 0.004f;
          _1481 = _cloudDetailRatio;
          _1482 = _749 + _679;
          _1488 = (((-0.0f - _749) - _1477) + sqrt((_1482 * _1482) + _1331)) / _747;
          if (!or((_1488 < 0.0f), (_1488 > 1.0f))) {
            _1494 = _cloudBaseDensity;
            _1500 = _cloudSeed;
            _1502 = _time.x;
            _1503 = _cloudFlow;
            _1504 = _cloudScrollMultiplier;
            _1508 = (((_1504 * 0.001f) * _1503) * _1502) + _1500;
            _1509 = _679 - _1477;
            _1510 = _743 * _678;
            _1512 = _743 * _680;
            _1513 = (_1509 * _743) - _1508;
            _1514 = _cloudScroll.x;
            _1515 = _cloudScroll.y;
            _1516 = _742 * -0.0019999999f;
            _1517 = _1516 * _1514;
            _1518 = _1516 * _1515;
            _1525 = _743 * _1514;
            _1526 = _743 * _1515;
            _1529 = (_1525 * -0.9863413f) - (_1526 * 0.3600427f);
            _1532 = (_1525 * 0.3600427f) - (_1526 * 0.9863413f);
            _1546 = 1.0f - sqrt(saturate((1.0f - _1488) * 1.4285715f));
            _1548 = saturate(_1488 * 10.0f);  // [sem: expr_sat]
            _1552 = max((_1546 * 0.5f), ((_1546 * _1546) * _1546));
            _1553 = _745 + 1.0f;
            _1555 = (_702.x + -1.55f) + (saturate((_1494 * 0.5f) + 0.175f) * 3.0f);
            _1565 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1510 * 0.7f) + 0.37f) + _1529), (_1513 + 0.29f), (((_1512 * 0.7f) + 0.71f) + _1532)), 0.0f)).x) + -0.5f) + (_1555 / _1553)) * ((_744 * 12.857142f) + 1.2857143f)) - _1552) * _1548;
            _1572 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_1517 + _1510), _1513, (_1518 + _1512)), 0.0f)).x) + -0.5f) * _1553) + _1555) - _1552) * _1548;
            if (!and((_1565 <= 0.0f), (_1572 <= 0.0f))) {
              _1577 = _1480 * _678;
              _1579 = _1480 * _680;
              _1580 = _1480 / _743;
              _1585 = (_1480 * _1509) - (_1580 * _1508);
              _1594 = saturate(max((_1472 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _1596 = 1.884f - (_1594 * 1.413f);
              _1597 = _1596 * _1480;
              _1598 = _1597 * _678;
              _1600 = _1597 * _680;
              _1604 = -1.2355001f - (_1594 * 0.7065f);
              _1605 = _1525 * _1604;
              _1606 = _1526 * _1604;
              _1614 = (_1597 * _1509) - ((_1508 * 4.355f) * _1580);
              _1621 = (saturate(_1488 * 4.0f) * 0.8f) + 0.2f;
              _1622 = _1529 * 1.4285715f;
              _1623 = _1532 * 1.4285715f;
              [branch]
              if (_1565 > 0.0f) {
                _1646 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1580 * _1622) + _1577), _1585, ((_1580 * _1623) + _1579)), 0.0f)).x)) * _1621) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1605 + (_1596 * _1622)) * _1580) + _1598), _1614, (((_1606 + (_1596 * _1623)) * _1580) + _1600)), 0.0f)).x));
              } else {
                _1646 = 0.0f;
              }
              _1647 = _1646 * _1481;
              _1654 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1580 * _1517) + _1577), _1585, ((_1580 * _1518) + _1579)), 0.0f)).x)) * _1481) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1605 + (_1596 * _1517)) * _1580) + _1598), _1614, (((_1606 + (_1596 * _1518)) * _1580) + _1600)), 0.0f)).x)) * _1621;
              _1665 = ((1.0f - ((1.0f - saturate((_1572 - _1654) / (1.0f - _1654))) * (1.0f - saturate((_1565 - _1647) / (1.0f - _1647))))) * _741);
            } else {
              _1665 = 0.0f;
            }
          } else {
            _1665 = 0.0f;
          }
          if (_856) {
            _1667 = _cloudNear;
            _1675 = saturate(((_1472 * (1.0f - _1667)) / max(1e-05f, _855)) + _1667);  // [sem: expr_sat]
          } else {
            _1675 = 1.0f;  // [sem: expr_sat]
          }
          _1676 = _1675 * _1665;
          if (!or((_709 == 0), _872)) {
            _1680 = _cloudDensityVolumeInfo.y;
            _1682 = ((_1680 & 32) != 0);
            _1684 = 0.0f;
            _1685 = 0.0f;
            _1686 = 0.0f;
            _1687 = 0.0f;
            _1688 = 0;
            while(true) {
              if ((uint)_1688 < (uint)_871) {
                if (!((((int)((uint)(1) << _1688)) & _709) == 0)) {
                  _1697 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[0].x;
                  _1698 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[1].x;
                  _1699 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[2].x;
                  _1701 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[0].y;
                  _1702 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[1].y;
                  _1703 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[2].y;
                  _1705 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[0].z;
                  _1706 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[1].z;
                  _1707 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[2].z;
                  _1709 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[0].w;
                  _1710 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[1].w;
                  _1711 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1688]._relativeWorldToLocal)[2].w;
                  _1715 = mad(_1705, _680, mad(_1701, _679, (_1697 * _678))) + _1709;
                  _1719 = mad(_1706, _680, mad(_1702, _679, (_1698 * _678))) + _1710;
                  _1723 = mad(_1707, _680, mad(_1703, _679, (_1699 * _678))) + _1711;
                  _1725 = abs(_1719);
                  _1731 = max((abs(_1715) + -0.5f), max((_1725 + -0.5f), (abs(_1723) + -0.5f)));
                  if (!(_1731 >= 0.0f)) {
                    _1735 = __3__37__0__0__g_cloudDensityVolumes[_1688]._shapeParameter.y;
                    _1738 = max((saturate(_1735) * 0.5f), 0.0001f);
                    _1741 = saturate((_1738 + _1731) / _1738);  // [sem: expr_sat]
                    _1746 = 1.0f - ((_1741 * _1741) * (3.0f - (_1741 * 2.0f)));
                    if (!(_1746 <= 0.0f)) {
                      bool __defer_1748_1774 = false;
                      if (!(_1682) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1715 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1719 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1723 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1688)) << 3))), 0))).x) > 0.5f)) {
                        __defer_1748_1774 = true;
                      } else {
                        _2126 = _1684;
                        _2127 = _1685;
                        _2128 = _1686;
                        _2129 = _1687;
                      }
                      if (__defer_1748_1774) {
                        _1775 = __3__37__0__0__g_cloudDensityVolumes[_1688]._shapeParameter.x;
                        _1776 = __3__37__0__0__g_cloudDensityVolumes[_1688]._shapeParameter.z;
                        _1777 = __3__37__0__0__g_cloudDensityVolumes[_1688]._shapeParameter.w;
                        _1779 = __3__37__0__0__g_cloudDensityVolumes[_1688]._macroNoiseParameter.x;
                        _1780 = __3__37__0__0__g_cloudDensityVolumes[_1688]._macroNoiseParameter.y;
                        _1781 = __3__37__0__0__g_cloudDensityVolumes[_1688]._macroNoiseParameter.z;
                        _1782 = __3__37__0__0__g_cloudDensityVolumes[_1688]._macroNoiseParameter.w;
                        _1784 = __3__37__0__0__g_cloudDensityVolumes[_1688]._detailNoiseParameter.x;
                        _1785 = __3__37__0__0__g_cloudDensityVolumes[_1688]._detailNoiseParameter.y;
                        _1786 = __3__37__0__0__g_cloudDensityVolumes[_1688]._detailNoiseParameter.z;
                        _1787 = __3__37__0__0__g_cloudDensityVolumes[_1688]._detailNoiseParameter.w;
                        _1789 = __3__37__0__0__g_cloudDensityVolumes[_1688]._modeParameter.x;
                        _1790 = __3__37__0__0__g_cloudDensityVolumes[_1688]._modeParameter.y;
                        _1792 = __3__37__0__0__g_cloudDensityVolumes[_1688]._vortexParameter.x;
                        _1793 = __3__37__0__0__g_cloudDensityVolumes[_1688]._vortexParameter.y;
                        _1794 = __3__37__0__0__g_cloudDensityVolumes[_1688]._vortexParameter.z;
                        _1795 = __3__37__0__0__g_cloudDensityVolumes[_1688]._vortexParameter.w;
                        _1797 = __3__37__0__0__g_cloudDensityVolumes[_1688]._spiralParameter.x;
                        _1798 = __3__37__0__0__g_cloudDensityVolumes[_1688]._spiralParameter.y;
                        _1799 = __3__37__0__0__g_cloudDensityVolumes[_1688]._spiralParameter.z;
                        _1800 = __3__37__0__0__g_cloudDensityVolumes[_1688]._spiralParameter.w;
                        _1802 = __3__37__0__0__g_cloudDensityVolumes[_1688]._animationParameter.x;
                        _1803 = __3__37__0__0__g_cloudDensityVolumes[_1688]._animationParameter.y;
                        _1804 = __3__37__0__0__g_cloudDensityVolumes[_1688]._animationParameter.z;
                        _1805 = __3__37__0__0__g_cloudDensityVolumes[_1688]._animationParameter.w;
                        _1807 = __3__37__0__0__g_cloudDensityVolumes[_1688]._flowParameter.x;
                        _1808 = __3__37__0__0__g_cloudDensityVolumes[_1688]._flowParameter.y;
                        _1809 = __3__37__0__0__g_cloudDensityVolumes[_1688]._flowParameter.z;
                        _1811 = __3__37__0__0__g_cloudDensityVolumes[_1688]._tornadoParameter.x;
                        _1812 = __3__37__0__0__g_cloudDensityVolumes[_1688]._tornadoParameter.y;
                        _1813 = __3__37__0__0__g_cloudDensityVolumes[_1688]._tornadoParameter.z;
                        _1814 = __3__37__0__0__g_cloudDensityVolumes[_1688]._tornadoParameter.w;
                        _1816 = __3__37__0__0__g_cloudDensityVolumes[_1688]._scatteringTint.x;
                        _1817 = __3__37__0__0__g_cloudDensityVolumes[_1688]._scatteringTint.y;
                        _1818 = __3__37__0__0__g_cloudDensityVolumes[_1688]._scatteringTint.z;
                        bool __defer_1774_1855 = false;
                        if (_1682) {
                          __defer_1774_1855 = true;
                        } else {
                          _1824 = (max(_1780, 0.0f) * 0.5f) + (max(_1777, 0.0001f) - _1776);
                          if (_1789 == 1) {
                            _1846 = (((_1824 + 1.001f) + max(_1802, 0.0f)) + (max(_1795, 0.0f) * 0.5f));
                            _1847 = (1.0f / max(max(_1798, _1799), 0.0001f));
                          } else {
                            if (_1789 == 2) {
                              _1846 = ((_1824 + 0.001f) + max(max(_1811, _1812), 0.0001f));
                              _1847 = 0.0f;
                            } else {
                              _1846 = (_1824 + 1.001f);
                              _1847 = 1.0f;
                            }
                          }
                          _1848 = _1846 * 0.5f;
                          _1849 = _1847 * _1719;
                          if (_1848 > 0.0f) {
                            if (dot(float3(_1715, _1849, _1723), float3(_1715, _1849, _1723)) < (_1848 * _1848)) {
                              __defer_1774_1855 = true;
                            } else {
                              _2126 = _1684;
                              _2127 = _1685;
                              _2128 = _1686;
                              _2129 = _1687;
                            }
                          } else {
                            _2126 = _1684;
                            _2127 = _1685;
                            _2128 = _1686;
                            _2129 = _1687;
                          }
                        }
                        if (__defer_1774_1855) {
                          _1857 = _time.x;
                          _1862 = sqrt((_1723 * _1723) + (_1715 * _1715)) * 2.0f;
                          _1866 = saturate(1.0f - (_1862 / max(_1793, 0.0001f)));  // [sem: expr_sat]
                          _1867 = _1857 * _1805;
                          _1868 = (_1789 == 1);
                          _1869 = (_1789 == 2);
                          bool __defer_1855_1979 = false;
                          bool __defer_1855_1968 = false;
                          if (_1868) {
                            _1946 = exp2(log2(_1866) * max(_1800, 0.0001f));
                            _1948 = max(_1799, 0.0001f);
                            _1952 = _1719 / (((max(_1798, 0.0001f) - _1948) * _1946) + _1948);
                            _1959 = (((_1866 * _1866) * _1792) * ((_1862 * _1794) + _1719)) - (_1866 * _1867);
                            _1960 = sin(_1959);
                            _1961 = cos(_1959);
                            _1964 = (_1961 * _1715) - (_1960 * _1723);
                            _1967 = (_1961 * _1723) + (_1960 * _1715);
                            if (_1869) {
                              _1969 = 0.0f;
                              _1970 = 1.0f;
                              _1971 = _1946;
                              _1972 = _1866;
                              _1973 = _1964;
                              _1974 = _1952;
                              _1975 = _1967;
                              __defer_1855_1968 = true;
                            } else {
                              _1980 = _1946;
                              _1981 = _1964;
                              _1982 = _1952;
                              _1983 = _1967;
                              __defer_1855_1979 = true;
                            }
                          } else {
                            if (_1869) {
                              _1873 = saturate(_1719 + 0.5f);  // [sem: expr_sat]
                              _1879 = max(_1811, 0.0001f);
                              _1882 = ((max(_1812, 0.0001f) - _1879) * exp2(log2(_1873) * max(_1813, 0.0001f))) + _1879;
                              _1884 = atan(_1723 / _1715);
                              _1887 = (_1715 < 0.0f);
                              _1888 = (_1715 == 0.0f);
                              _1889 = (_1723 >= 0.0f);
                              _1890 = (_1723 < 0.0f);
                              _1900 = max(((float)((uint)((uint)(_1790)))), 1.0f);
                              _1901 = _1873 * _1794;
                              _1912 = _1882 * _1787;
                              _1914 = max((_1882 - _1912), 0.0f);
                              _1915 = _1862 - _1914;
                              _1916 = _1914 * (acos(min(max(cos(((((_1901 * -6.2831855f) - _1867) + select(and(_1888, _1889), 1.5707964f, select(and(_1888, _1890), -1.5707964f, select(and(_1887, _1890), (_1884 + -3.1415927f), select(and(_1887, _1889), (_1884 + 3.1415927f), _1884))))) * _1900) + _1797), -1.0f), 1.0f)) / _1900);
                              _1921 = _1862 - _1882;
                              _1930 = saturate(1.0f - (_1862 / _1882));  // [sem: expr_sat]
                              _1933 = ((_1930 + _1901) * _1792) - _1867;
                              _1934 = sin(_1933);
                              _1935 = cos(_1933);
                              _1969 = ((saturate(_1795) * (((-0.0f - _1921) - _1912) + sqrt((_1915 * _1915) + (_1916 * _1916)))) + _1921);
                              _1970 = _1882;
                              _1971 = 0.0f;
                              _1972 = _1930;
                              _1973 = ((_1935 * _1715) - (_1934 * _1723));
                              _1974 = _1719;
                              _1975 = ((_1935 * _1723) + (_1934 * _1715));
                              __defer_1855_1968 = true;
                            } else {
                              _1980 = 0.0f;
                              _1981 = _1715;
                              _1982 = _1719;
                              _1983 = _1723;
                              __defer_1855_1979 = true;
                            }
                          }
                          if (__defer_1855_1968) {
                            _1995 = _1970;
                            _1996 = _1971;
                            _1997 = _1972;
                            _1998 = _1973;
                            _1999 = _1974;
                            _2000 = _1975;
                            _2001 = max(_1969, ((_1725 * 2.0f) + -1.0f));
                          }
                          if (__defer_1855_1979) {
                            _1984 = _1981 * 2.0f;
                            _1985 = _1982 * 2.0f;
                            _1986 = _1983 * 2.0f;
                            _1995 = 1.0f;
                            _1996 = _1980;
                            _1997 = _1866;
                            _1998 = _1981;
                            _1999 = _1982;
                            _2000 = _1983;
                            _2001 = (sqrt(((_1985 * _1985) + (_1984 * _1984)) + (_1986 * _1986)) + -1.0f);
                          }
                          if (_1780 > 0.0f) {
                            _2004 = _1857 * _1803;
                            _2008 = max(_1779, 0.0001f);
                            _2026 = (_2001 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2004 * _1807) + _1781) + (_2008 * _1998)), (((_2004 * _1808) + _1782) + (_2008 * _1999)), (((_2004 * _1809) + _1786) + (_2008 * _2000))), 0.0f)).x) + -0.5f) * _1780));
                          } else {
                            _2026 = _2001;
                          }
                          if (and(_1868, (_1795 > 0.0f))) {
                            _2031 = atan(_1723 / _1715);
                            _2034 = (_1715 < 0.0f);
                            _2035 = (_1715 == 0.0f);
                            _2036 = (_1723 >= 0.0f);
                            _2037 = (_1723 < 0.0f);
                            _2059 = (_2026 - (((_1795 * 0.5f) * _1997) * cos(((((_1862 * _1794) - _1867) + select(and(_2035, _2036), 1.5707964f, select(and(_2035, _2037), -1.5707964f, select(and(_2034, _2037), (_2031 + -3.1415927f), select(and(_2034, _2036), (_2031 + 3.1415927f), _2031))))) * max(((float)((uint)((uint)(_1790)))), 1.0f)) + _1797)));
                          } else {
                            _2059 = _2026;
                          }
                          if (and(_1869, (_1814 > 0.0f))) {
                            _2067 = max(_2059, ((_1995 * _1814) - _1862));
                          } else {
                            _2067 = _2059;
                          }
                          _2069 = max(_1777, 0.0001f);
                          _2075 = saturate((((_1776 - (_1996 * _1802)) + _2067) + _2069) / (_2069 * 2.0f));  // [sem: expr_sat]
                          _2080 = 1.0f - ((_2075 * _2075) * (3.0f - (_2075 * 2.0f)));
                          if (!or((_2080 >= 1.0f), or((_1785 <= 0.0f), (_2080 <= 0.0f)))) {
                            _2087 = _1857 * _1804;
                            _2091 = max(_1784, 0.0001f);
                            _2115 = saturate(_2080 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2087 * _1807) + _1781) + (_2091 * _1998)), (((_2087 * _1808) + _1782) + (_2091 * _1999)), (((_2087 * _1809) + _1786) + (_2091 * _2000))), 0.0f)).x) * _1785) * saturate(1.0f - abs((_2080 * 2.0f) + -1.0f))));
                          } else {
                            _2115 = _2080;  // [sem: expr_sat]
                          }
                          _2117 = (_1746 * _1775) * _2115;
                          _2126 = (_2117 + _1684);
                          _2127 = ((_2117 * _1816) + _1685);
                          _2128 = ((_2117 * _1817) + _1686);
                          _2129 = ((_2117 * _1818) + _1687);
                        }
                      }
                    } else {
                      _2126 = _1684;
                      _2127 = _1685;
                      _2128 = _1686;
                      _2129 = _1687;
                    }
                  } else {
                    _2126 = _1684;
                    _2127 = _1685;
                    _2128 = _1686;
                    _2129 = _1687;
                  }
                } else {
                  _2126 = _1684;
                  _2127 = _1685;
                  _2128 = _1686;
                  _2129 = _1687;
                }
                _2130 = (int)(_1688) + (int)(1);
                if ((uint)_2130 < (uint)16) {
                  _1684 = _2126;
                  _1685 = _2127;
                  _1686 = _2128;
                  _1687 = _2129;
                  _1688 = _2130;
                  continue;
                } else {
                  _2133 = _2126;
                  _2134 = _2127;
                  _2135 = _2128;
                  _2136 = _2129;
                }
              } else {
                _2133 = _1684;
                _2134 = _1685;
                _2135 = _1686;
                _2136 = _1687;
              }
              break;
              break;
            }
            if (_2133 > 1e-06f) {
              _2139 = max(_2133, 1e-06f);
              _2144 = (_2134 / _2139);
              _2145 = (_2135 / _2139);
              _2146 = (_2136 / _2139);
            } else {
              _2144 = 1.0f;
              _2145 = 1.0f;
              _2146 = 1.0f;
            }
            _2149 = saturate(_2133);  // [sem: _2133_sat]
            _2150 = _2144;
            _2151 = _2145;
            _2152 = _2146;
          } else {
            _2149 = 0.0f;  // [sem: _2133_sat]
            _2150 = 1.0f;
            _2151 = 1.0f;
            _2152 = 1.0f;
          }
          _2153 = _2149 + _1676;
          if (_2153 > 1e-06f) {
            _2162 = max(_2153, 1e-06f);
            _2167 = (((_2150 * _2149) + _1676) / _2162);
            _2168 = (((_2151 * _2149) + _1676) / _2162);
            _2169 = (((_2152 * _2149) + _1676) / _2162);
          } else {
            _2167 = 1.0f;
            _2168 = 1.0f;
            _2169 = 1.0f;
          }
          _2170 = saturate(_2153);  // [sem: _2153_sat]
          _2171 = _viewPos.y;
          _2172 = _679 - _2171;
          _2175 = sqrt(_1471 + (_2172 * _2172));
          _2179 = _heightFogScale;
          _2181 = max(1e-06f, (_2179 * 0.0025f));
          _2182 = _cloudScroll.x;
          _2183 = _cloudScroll.y;
          _2184 = _2181 * _2182;
          _2185 = _2181 * _2183;
          _2186 = _2181 * _678;
          _2187 = _2181 * _679;
          _2188 = _2181 * _680;
          _2190 = _heightScaleMin;
          _2191 = _heightScaleMax;
          _2214 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2186 * 6.393882f) - (_2184 * 1.871f)), (_2187 * 6.393882f), ((_2188 * 6.393882f) - (_2185 * 1.871f))), 0.0f);
          _2220 = _heightFogNoiseRange_reserved.x;
          _2222 = saturate(1.0f - _2220);  // [sem: expr_sat]
          _2228 = _heightFogDensityVolumeInfo.x;
          _2230 = select(((uint)_2228 < (uint)17), _2228, 0);
          if (!or((_717 == 0), (_2230 == 0))) {
            _2236 = 0.0f;
            _2237 = 0.0f;
            _2238 = 0.0f;
            _2239 = 0.0f;
            _2240 = 0.0f;
            _2241 = 0.0f;
            _2242 = 0.0f;
            _2243 = 0.0f;
            _2244 = 0;
            while(true) {
              if ((uint)_2244 < (uint)_2230) {
                if (!((((int)((uint)(1) << _2244)) & _717) == 0)) {
                  _2253 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[0].x;
                  _2254 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[1].x;
                  _2255 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[2].x;
                  _2257 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[0].y;
                  _2258 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[1].y;
                  _2259 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[2].y;
                  _2261 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[0].z;
                  _2262 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[1].z;
                  _2263 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[2].z;
                  _2265 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[0].w;
                  _2266 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[1].w;
                  _2267 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2244]._relativeWorldToLocal)[2].w;
                  _2269 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._fogParameter.x;
                  _2270 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._fogParameter.y;
                  _2271 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._fogParameter.z;
                  _2272 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._fogParameter.w;
                  _2274 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._maskParameter.y;
                  _2276 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._shapeParameter.x;
                  _2277 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._shapeParameter.z;
                  _2279 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._scatteringTint.x;
                  _2280 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._scatteringTint.y;
                  _2281 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._scatteringTint.z;
                  _2285 = mad(_2261, _680, mad(_2257, _679, (_2253 * _678))) + _2265;
                  _2289 = mad(_2262, _680, mad(_2258, _679, (_2254 * _678))) + _2266;
                  _2293 = mad(_2263, _680, mad(_2259, _679, (_2255 * _678))) + _2267;
                  _2295 = saturate(_2276) * 0.5f;
                  _2299 = 0.5f - _2295;
                  _2300 = abs(_2285) - _2299;
                  _2301 = abs(_2289) - _2299;
                  _2302 = abs(_2293) - _2299;
                  _2303 = max(_2300, 0.0f);
                  _2304 = max(_2301, 0.0f);
                  _2305 = max(_2302, 0.0f);
                  _2316 = min(max(_2300, max(_2301, _2302)), 0.0f) + (sqrt(((_2304 * _2304) + (_2303 * _2303)) + (_2305 * _2305)) - _2295);
                  if (!(_2316 >= 0.0f)) {
                    _2319 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._shapeParameter.y;
                    _2320 = __3__37__0__0__g_heightFogDensityVolumes[_2244]._maskParameter.x;
                    _2323 = max((saturate(_2320) * 0.5f), 0.0001f);
                    _2325 = saturate(_2319) * 0.25f;
                    bool __branch_chain_2318;
                    if (!(_2325 > 0.0f)) {
                      _2345 = _2316;
                      __branch_chain_2318 = true;
                    } else {
                      if (!(_2316 > ((-0.0f - _2323) - _2325))) {
                        _2345 = _2316;
                        __branch_chain_2318 = true;
                      } else {
                        _2332 = max(_2277, 0.0001f);
                        _2342 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2332 * _2285), (_2332 * _2289), (_2332 * _2293)), 0.0f)).x)) * _2325) + _2316;
                        if (!(_2342 >= 0.0f)) {
                          _2345 = _2342;
                          __branch_chain_2318 = true;
                        } else {
                          _2355 = 0.0f;
                          __branch_chain_2318 = false;
                        }
                      }
                    }
                    if (__branch_chain_2318) {
                      _2348 = saturate((_2345 + _2323) / _2323);  // [sem: expr_sat]
                      _2355 = (1.0f - ((_2348 * _2348) * (3.0f - (_2348 * 2.0f))));
                    }
                  } else {
                    _2355 = 0.0f;
                  }
                  _2356 = _2355 * _2274;
                  if (!(_2356 <= 0.0f)) {
                    _2375 = (_2356 + _2236);
                    _2376 = ((_2356 * _2269) + _2237);
                    _2377 = ((_2356 * _2270) + _2238);
                    _2378 = ((_2356 * _2271) + _2239);
                    _2379 = ((_2356 * _2272) + _2240);
                    _2380 = ((_2356 * _2279) + _2241);
                    _2381 = ((_2356 * _2280) + _2242);
                    _2382 = ((_2356 * _2281) + _2243);
                  } else {
                    _2375 = _2236;
                    _2376 = _2237;
                    _2377 = _2238;
                    _2378 = _2239;
                    _2379 = _2240;
                    _2380 = _2241;
                    _2381 = _2242;
                    _2382 = _2243;
                  }
                } else {
                  _2375 = _2236;
                  _2376 = _2237;
                  _2377 = _2238;
                  _2378 = _2239;
                  _2379 = _2240;
                  _2380 = _2241;
                  _2381 = _2242;
                  _2382 = _2243;
                }
                _2383 = (int)(_2244) + (int)(1);
                if ((uint)_2383 < (uint)16) {
                  _2236 = _2375;
                  _2237 = _2376;
                  _2238 = _2377;
                  _2239 = _2378;
                  _2240 = _2379;
                  _2241 = _2380;
                  _2242 = _2381;
                  _2243 = _2382;
                  _2244 = _2383;
                  continue;
                } else {
                  _2386 = _2375;
                  _2387 = _2376;
                  _2388 = _2377;
                  _2389 = _2378;
                  _2390 = _2379;
                  _2391 = _2380;
                  _2392 = _2381;
                  _2393 = _2382;
                }
              } else {
                _2386 = _2236;
                _2387 = _2237;
                _2388 = _2238;
                _2389 = _2239;
                _2390 = _2240;
                _2391 = _2241;
                _2392 = _2242;
                _2393 = _2243;
              }
              break;
              break;
            }
            if (_2386 > 1e-06f) {
              _2396 = 1.0f / _2386;
              _2406 = (_2396 * _2391);
              _2407 = (_2396 * _2392);
              _2408 = (_2396 * _2393);
              _2409 = (_2396 * _2390);
              _2410 = (_2396 * _2387);
              _2411 = (_2396 * _2388);
              _2412 = (_2396 * _2389);
              _2413 = saturate(_2386);  // [sem: _2386_sat]
            } else {
              _2406 = 1.0f;
              _2407 = 1.0f;
              _2408 = 1.0f;
              _2409 = 1.0f;
              _2410 = 0.0f;
              _2411 = 0.0f;
              _2412 = 0.0f;
              _2413 = 0.0f;  // [sem: _2386_sat]
            }
          } else {
            _2406 = 1.0f;
            _2407 = 1.0f;
            _2408 = 1.0f;
            _2409 = 1.0f;
            _2410 = 0.0f;
            _2411 = 0.0f;
            _2412 = 0.0f;
            _2413 = 0.0f;  // [sem: _2386_sat]
          }
          _2414 = saturate(_2149);  // [sem: _2133_sat_sat]
          _2416 = (1.0f - _2414) * _2413;
          _2423 = (_2414 * (_2167 - _2406)) + _2406;
          _2424 = (_2414 * (_2168 - _2407)) + _2407;
          _2425 = (_2414 * (_2169 - _2408)) + _2408;
          _2426 = _heightFogFalloff;
          _2433 = _heightFogBaseline;
          _2439 = _heightFogDensity;
          _2440 = exp2((_2426 * -0.14426951f) * max(0.001f, (_1455 - _2433))) * _2439;
          _2446 = exp2((_2412 * -0.14426951f) * max(0.001f, (_1455 - _2411))) * _2410;
          _2454 = (((_2416 * (_2409 + -1.0f)) + 1.0f) * _702.y) * exp2((((_2416 * (_2412 - _2426)) + _2426) * -0.14426951f) * max(0.001f, ((_1455 - _2190) - ((_2191 - _2190) * _702.z))));
          _2455 = _2446 * _2416;
          _2458 = _2454 + (_2440 * (1.0f - _2416));
          _2459 = _2458 + _2455;
          _2460 = (_2459 > 1e-06f);
          if (_2460) {
            _2482 = ((_2458 + (_2455 * _2423)) / _2459);
            _2483 = ((_2458 + (_2455 * _2424)) / _2459);
            _2484 = ((_2458 + (_2455 * _2425)) / _2459);
          } else {
            _2482 = (((_2423 + -1.0f) * _2416) + 1.0f);
            _2483 = (((_2424 + -1.0f) * _2416) + 1.0f);
            _2484 = (((_2425 + -1.0f) * _2416) + 1.0f);
          }
          _2486 = select(_2460, (_2455 / _2459), _2416);
          _2493 = ((saturate(_2175 * 0.0078125f) * 2.0f) * ((((1.0f - _2222) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2186 * 0.5127f) - _2184), (_2187 * 0.5127f), ((_2188 * 0.5127f) - _2185)), 0.0f)).x))) * (((0.5f - _2214.x) * saturate((_2175 + -300.0f) * 0.0025f)) + _2214.x)) + _2222)) * ((lerp(_2440, _2446, _2416)) + _2454);
          _2494 = _679 - _734;
          _2496 = (_1476 + _2494) / _747;
          _2499 = or((_1453 > 0.0f), (_1453 > _1449));
          _2500 = select(_2499, _1452, _1448);
          _2501 = select(_2499, _1453, _1449);
          _2502 = select(_2499, _1454, _1450);
          _2503 = (_2501 > 0.0f);
          _2512 = ((0.5f - (((float)((int)((int)((int)(uint)(_2503)) - (int)((int)(uint)((int)(_2501 < 0.0f)))))) * 0.5f)) * _747) + _1477;
          if (_679 < _1477) {
            _2515 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2500, _2501, _2502));
            _2521 = select((abs(_2515) < 1e-08f), 1e+08f, ((_2512 - dot(float3(0.0f, 1.0f, 0.0f), float3(_678, _679, _680))) / _2515));
            _2527 = ((_2521 * _2500) + _678);
            _2528 = _2512;
            _2529 = ((_2521 * _2502) + _680);
          } else {
            _2527 = _678;
            _2528 = _679;
            _2529 = _680;
          }
          _2542 = _cloudScatteringCoefficient;
          _2543 = _2542 / _673;
          _2548 = abs(_2501);
          _2550 = saturate(_2548 * 4.0f);  // [sem: expr_sat]
          _2552 = (_2550 * _2550) * exp2(((_673 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2527 - _725) * 5e-05f) + 0.5f), ((_2528 - _734) / _747), (((_2529 - _726) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2543);
          _2558 = ((1.0f - _2552) * saturate((_2494 - _747) * 0.1f)) + _2552;
          _2561 = -0.0f - _2543;
          _2562 = (log2(_2558) * 0.6931472f) / _2561;
          _2566 = (log2(max(_2558, 0.5f)) * 0.6931472f) / _2561;
          bool __branch_chain_2526;
          if (and((_2496 >= 0.0f), (_2496 <= 1.0f))) {
            _2573 = 16;
            __branch_chain_2526 = true;
          } else {
            if (_2149 > 0.001f) {
              _2573 = 8;
              __branch_chain_2526 = true;
            } else {
              _5014 = _2562;
              _5015 = _2566;
              __branch_chain_2526 = false;
            }
          }
          if (__branch_chain_2526) {
            if (_2170 > 0.001f) {
              _2577 = _cloudDensityVolumeInfo.y;
              if (or((!(_2149 > 0.001f)), ((_2573 & _2577) == 0))) {
                _2671 = (_679 - _1477) / _747;
                if (and(and((_2671 >= 0.0f), (_2671 <= 1.0f)), (_2548 > 0.001f))) {
                  _2686 = min(300.0f, (((_1477 - _679) + select(_2503, _747, 0.0f)) / _2501));
                } else {
                  _2686 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_869)) + (uint)(-1))) > (uint)15)) {
                  if ((_2577 & 1) == 0) {
                    _2891 = 0.0f;
                    _2892 = 3.4028235e+38f;
                    _2893 = ((int)((uint)((uint)(1) << (_869 & 31)) + (uint)(-1)));
                  } else {
                    _2698 = 0;
                    _2699 = 3.4028235e+38f;
                    _2700 = 0.0f;
                    _2701 = 0;
                    while(true) {
                      if ((uint)_2698 < (uint)_869) {
                        _2706 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[0].x;
                        _2707 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[1].x;
                        _2708 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[2].x;
                        _2710 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[0].y;
                        _2711 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[1].y;
                        _2712 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[2].y;
                        _2714 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[0].z;
                        _2715 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[1].z;
                        _2716 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[2].z;
                        _2718 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[0].w;
                        _2719 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[1].w;
                        _2720 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2698]._relativeWorldToLocal)[2].w;
                        _2724 = mad(_2714, _680, mad(_2710, _679, (_2706 * _678))) + _2718;
                        _2728 = mad(_2715, _680, mad(_2711, _679, (_2707 * _678))) + _2719;
                        _2732 = mad(_2716, _680, mad(_2712, _679, (_2708 * _678))) + _2720;
                        _2735 = mad(_2714, _2502, mad(_2710, _2501, (_2706 * _2500)));
                        _2738 = mad(_2715, _2502, mad(_2711, _2501, (_2707 * _2500)));
                        _2741 = mad(_2716, _2502, mad(_2712, _2501, (_2708 * _2500)));
                        _2742 = abs(_2735);
                        bool __defer_2703_2747 = false;
                        if (!(_2742 < 1e-06f) || !(abs(_2724) > 0.5f)) {
                          __defer_2703_2747 = true;
                        } else {
                          _2881 = _2699;
                          _2882 = _2700;
                          _2883 = _2701;
                        }
                        if (__defer_2703_2747) {
                          _2748 = abs(_2738);
                          bool __defer_2747_2753 = false;
                          if (!(_2748 < 1e-06f) || !(abs(_2728) > 0.5f)) {
                            __defer_2747_2753 = true;
                          } else {
                            _2881 = _2699;
                            _2882 = _2700;
                            _2883 = _2701;
                          }
                          if (__defer_2747_2753) {
                            _2754 = abs(_2741);
                            bool __defer_2753_2759 = false;
                            if (!(_2754 < 1e-06f) || !(abs(_2732) > 0.5f)) {
                              __defer_2753_2759 = true;
                            } else {
                              _2881 = _2699;
                              _2882 = _2700;
                              _2883 = _2701;
                            }
                            if (__defer_2753_2759) {
                              _2769 = max(_2742, 1e-06f) * select((_2735 < 0.0f), -1.0f, 1.0f);
                              _2770 = max(_2748, 1e-06f) * select((_2738 < 0.0f), -1.0f, 1.0f);
                              _2771 = max(_2754, 1e-06f) * select((_2741 < 0.0f), -1.0f, 1.0f);
                              _2775 = (-0.5f - _2724) / _2769;
                              _2776 = (-0.5f - _2728) / _2770;
                              _2777 = (-0.5f - _2732) / _2771;
                              _2781 = (0.5f - _2724) / _2769;
                              _2782 = (0.5f - _2728) / _2770;
                              _2783 = (0.5f - _2732) / _2771;
                              _2794 = max(max(max(min(_2775, _2781), min(_2776, _2782)), min(_2777, _2783)), 0.0f);
                              _2795 = min(min(min(max(_2775, _2781), max(_2776, _2782)), max(_2777, _2783)), 3.4028235e+38f);
                              if (!(_2795 < _2794)) {
                                _2799 = __3__37__0__0__g_cloudDensityVolumes[_2698]._shapeParameter.z;
                                _2800 = __3__37__0__0__g_cloudDensityVolumes[_2698]._shapeParameter.w;
                                _2802 = __3__37__0__0__g_cloudDensityVolumes[_2698]._macroNoiseParameter.y;
                                _2804 = __3__37__0__0__g_cloudDensityVolumes[_2698]._modeParameter.x;
                                _2807 = __3__37__0__0__g_cloudDensityVolumes[_2698]._tornadoParameter.x;
                                _2808 = __3__37__0__0__g_cloudDensityVolumes[_2698]._tornadoParameter.y;
                                _2813 = (max(_2802, 0.0f) * 0.5f) + (max(_2800, 0.0001f) - _2799);
                                if (_2804 == 1) {
                                  _2818 = __3__37__0__0__g_cloudDensityVolumes[_2698]._animationParameter.x;
                                  _2819 = __3__37__0__0__g_cloudDensityVolumes[_2698]._spiralParameter.z;
                                  _2820 = __3__37__0__0__g_cloudDensityVolumes[_2698]._spiralParameter.y;
                                  _2822 = __3__37__0__0__g_cloudDensityVolumes[_2698]._vortexParameter.w;
                                  _2841 = (((_2813 + 1.001f) + max(_2818, 0.0f)) + (max(_2822, 0.0f) * 0.5f));
                                  _2842 = (1.0f / max(max(_2820, _2819), 0.0001f));
                                } else {
                                  if (_2804 == 2) {
                                    _2841 = ((_2813 + 0.001f) + max(max(_2807, _2808), 0.0001f));
                                    _2842 = 0.0f;
                                  } else {
                                    _2841 = (_2813 + 1.001f);
                                    _2842 = 1.0f;
                                  }
                                }
                                _2843 = _2841 * 0.5f;
                                if (!(_2843 <= 0.0f)) {
                                  _2846 = _2842 * _2728;
                                  _2847 = _2842 * _2738;
                                  _2848 = dot(float3(_2735, _2847, _2741), float3(_2735, _2847, _2741));
                                  _2851 = dot(float3(_2724, _2846, _2732), float3(_2724, _2846, _2732)) - (_2843 * _2843);
                                  bool __defer_2845_2871 = false;
                                  if (_2848 < 1e-12f) {
                                    _2872 = (_2851 < 0.0f);
                                    _2873 = _2794;
                                    _2874 = _2795;
                                    __defer_2845_2871 = true;
                                  } else {
                                    _2856 = dot(float3(_2724, _2846, _2732), float3(_2735, _2847, _2741));
                                    _2859 = (_2856 * _2856) - (_2851 * _2848);
                                    if (!(_2859 < 0.0f)) {
                                      _2862 = sqrt(_2859);
                                      _2866 = max(_2794, (((-0.0f - _2856) - _2862) / _2848));
                                      _2869 = min(_2795, ((_2862 - _2856) / _2848));
                                      _2872 = (_2869 >= _2866);
                                      _2873 = _2866;
                                      _2874 = _2869;
                                      __defer_2845_2871 = true;
                                    } else {
                                      _2881 = _2699;
                                      _2882 = _2700;
                                      _2883 = _2701;
                                    }
                                  }
                                  if (__defer_2845_2871) {
                                    if (_2872) {
                                      _2881 = min(_2699, _2873);
                                      _2882 = max(_2700, _2874);
                                      _2883 = ((int)(_2701) | (int)((int)((uint)(1) << _2698)));
                                    } else {
                                      _2881 = _2699;
                                      _2882 = _2700;
                                      _2883 = _2701;
                                    }
                                  }
                                } else {
                                  _2881 = _2699;
                                  _2882 = _2700;
                                  _2883 = _2701;
                                }
                              } else {
                                _2881 = _2699;
                                _2882 = _2700;
                                _2883 = _2701;
                              }
                            }
                          }
                        }
                        _2884 = (int)(_2698) + (int)(1);
                        if ((uint)_2884 < (uint)16) {
                          _2698 = _2884;
                          _2699 = _2881;
                          _2700 = _2882;
                          _2701 = _2883;
                          continue;
                        } else {
                          _2887 = _2881;
                          _2888 = _2882;
                          _2889 = _2883;
                        }
                      } else {
                        _2887 = _2699;
                        _2888 = _2700;
                        _2889 = _2701;
                      }
                      _2891 = _2887;
                      _2892 = _2888;
                      _2893 = _2889;
                      break;
                    }
                  }
                } else {
                  _2891 = 3.4028235e+38f;
                  _2892 = 0.0f;
                  _2893 = 0;
                }
                _2894 = _2686 * 0.2f;
                _2898 = _2686 * 0.1f;
                _2906 = 0.0f;
                _2907 = _2894;
                _2908 = (_2894 * _2500);
                _2909 = (_2894 * _2501);
                _2910 = (_2894 * _2502);
                _2911 = _2898;
                _2912 = ((_2898 * _2500) + _678);
                _2913 = ((_2898 * _2501) + _679);
                _2914 = ((_2898 * _2502) + _680);
                _2915 = 0;
                while(true) {
                  _2919 = select(and((_2911 >= _2891), (_2911 <= _2892)), _2893, 0);
                  _2920 = _2913 + _749;
                  _2924 = (_2914 * _2914) + (_2912 * _2912);
                  _2928 = _earthRadius;
                  _2929 = -0.0f - _2928;
                  _2930 = sqrt(_2924 + (_2920 * _2920)) - _2928;
                  _2932 = _viewPos.x;
                  _2933 = _viewPos.z;
                  _2934 = _2912 - _2932;
                  _2935 = _2914 - _2933;
                  _2939 = sqrt((_2934 * _2934) + (_2935 * _2935));
                  _2941 = _cloudAltitude;
                  _2945 = max(((_2939 * _2939) + -400000.0f), 0.0f) * 1e-06f;
                  _2949 = _cloudThickness;
                  _2950 = ((_2930 - _2941) + _2945) / _2949;
                  _2951 = (_2919 == 0);
                  bool __defer_2905_3647 = false;
                  bool __defer_2905_2964 = false;
                  if (!(_2951) || ((_2951) && (!(or((_2950 < 0.0f), (_2950 > 1.0f)))))) {
                    __defer_2905_2964 = true;
                  } else {
                    bool __branch_chain_2956;
                    if (!and((_2911 > _2892), (_2930 > (_2949 + _2941)))) {
                      _3648 = _2906;
                      __branch_chain_2956 = true;
                    } else {
                      if (!(dot(float3(_2912, _2920, _2914), float3(_2500, _2501, _2502)) >= 0.0f)) {
                        _3648 = _2906;
                        __branch_chain_2956 = true;
                      } else {
                        _3660 = _2906;
                        __branch_chain_2956 = false;
                      }
                    }
                    if (__branch_chain_2956) {
                      __defer_2905_3647 = true;
                    }
                  }
                  if (__defer_2905_2964) {
                    _2965 = _2941 - _2945;
                    _2967 = _cloudAlpha;
                    _2969 = _cloudDetailScale;
                    _2970 = _2969 * 0.004f;
                    _2971 = _cloudDetailRatio;
                    _2972 = _cloudBaseScale;
                    _2973 = _2972 * 0.0004f;
                    _2974 = _cloudBaseContrast;
                    _2975 = _2928 + _2913;
                    _2981 = ((_2929 - _2965) + sqrt(_2924 + (_2975 * _2975))) / _2949;
                    if (!or((_2981 < 0.0f), (_2981 > 1.0f))) {
                      _2988 = _cloudBaseDensity;
                      _2994 = _cloudSeed;
                      _2996 = _time.x;
                      _2997 = _cloudFlow;
                      _2998 = _cloudScrollMultiplier;
                      _3002 = (((_2998 * 0.001f) * _2997) * _2996) + _2994;
                      _3003 = _2913 - _2965;
                      _3004 = _2973 * _2912;
                      _3006 = _2973 * _2914;
                      _3007 = (_2973 * _3003) - _3002;
                      _3009 = _cloudScroll.x;
                      _3010 = _cloudScroll.y;
                      _3011 = _2972 * -0.0019999999f;
                      _3012 = _3009 * _3011;
                      _3013 = _3010 * _3011;
                      _3020 = _3009 * _2973;
                      _3021 = _3010 * _2973;
                      _3024 = (_3020 * -0.9863413f) - (_3021 * 0.3600427f);
                      _3027 = (_3020 * 0.3600427f) - (_3021 * 0.9863413f);
                      _3041 = 1.0f - sqrt(saturate((1.0f - _2981) * 1.4285715f));
                      _3043 = saturate(_2981 * 10.0f);  // [sem: expr_sat]
                      _3047 = max((_3041 * 0.5f), ((_3041 * _3041) * _3041));
                      _3048 = (_2974 * 10.0f) + 1.0f;
                      _3050 = (_702.x + -1.55f) + (saturate((_2988 * 0.5f) + 0.175f) * 3.0f);
                      _3060 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3004 * 0.7f) + 0.37f) + _3024), (_3007 + 0.29f), (((_3006 * 0.7f) + 0.71f) + _3027)), 0.0f)).x) + -0.5f) + (_3050 / _3048)) * ((_2974 * 12.857142f) + 1.2857143f)) - _3047) * _3043;
                      _3067 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3012 + _3004), _3007, (_3013 + _3006)), 0.0f)).x) + -0.5f) * _3048) + _3050) - _3047) * _3043;
                      if (!and((_3060 <= 0.0f), (_3067 <= 0.0f))) {
                        _3072 = _2970 * _2912;
                        _3074 = _2970 * _2914;
                        _3075 = _2970 / _2973;
                        _3080 = (_2970 * _3003) - (_3075 * _3002);
                        _3089 = saturate(max((_2939 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _3091 = 1.884f - (_3089 * 1.413f);
                        _3092 = _3091 * _2970;
                        _3093 = _3092 * _2912;
                        _3095 = _3092 * _2914;
                        _3099 = -1.2355001f - (_3089 * 0.7065f);
                        _3100 = _3020 * _3099;
                        _3101 = _3021 * _3099;
                        _3109 = (_3092 * _3003) - ((_3002 * 4.355f) * _3075);
                        _3117 = (saturate(_2981 * 4.0f) * 0.8f) + 0.2f;
                        _3118 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3100 + (_3091 * _3012)) * _3075) + _3093), _3109, (((_3101 + (_3091 * _3013)) * _3075) + _3095)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3075 * _3012) + _3072), _3080, ((_3075 * _3013) + _3074)), 0.0f)).x))) * _3117;
                        _3119 = _3024 * 1.4285715f;
                        _3120 = _3027 * 1.4285715f;
                        [branch]
                        if (_3060 > 0.0f) {
                          _3143 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3075 * _3119) + _3072), _3080, ((_3075 * _3120) + _3074)), 0.0f)).x)) * _3117) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3100 + (_3091 * _3119)) * _3075) + _3093), _3109, (((_3101 + (_3091 * _3120)) * _3075) + _3095)), 0.0f)).x));
                        } else {
                          _3143 = 0.0f;
                        }
                        _3146 = ((_3089 * 0.4f) + 0.1f) * _2971;
                        _3147 = _3143 * _3146;
                        _3152 = _3118 * _3146;
                        _3157 = _3143 * _2971;
                        _3162 = _3118 * _2971;
                        _3178 = ((1.0f - ((1.0f - saturate((_3067 - _3152) / (1.0f - _3152))) * (1.0f - saturate((_3060 - _3147) / (1.0f - _3147))))) * _2967);
                        _3179 = ((1.0f - ((1.0f - saturate((_3067 - _3162) / (1.0f - _3162))) * (1.0f - saturate((_3060 - _3157) / (1.0f - _3157))))) * _2967);
                      } else {
                        _3178 = 0.0f;
                        _3179 = 0.0f;
                      }
                    } else {
                      _3178 = 0.0f;
                      _3179 = 0.0f;
                    }
                    _3181 = _cloudDensityVolumeInfo.x;
                    _3183 = select(((uint)_3181 < (uint)17), _3181, 0);
                    if (!or(_2951, (_3183 == 0))) {
                      _3187 = _cloudDensityVolumeInfo.y;
                      _3189 = ((_3187 & 32) != 0);
                      _3191 = 0.0f;
                      _3192 = 0;
                      while(true) {
                        if ((uint)_3192 < (uint)_3183) {
                          if (!((((int)((uint)(1) << _3192)) & _2919) == 0)) {
                            _3201 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[0].x;
                            _3202 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[1].x;
                            _3203 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[2].x;
                            _3205 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[0].y;
                            _3206 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[1].y;
                            _3207 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[2].y;
                            _3209 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[0].z;
                            _3210 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[1].z;
                            _3211 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[2].z;
                            _3213 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[0].w;
                            _3214 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[1].w;
                            _3215 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3192]._relativeWorldToLocal)[2].w;
                            _3219 = mad(_3209, _2914, mad(_3205, _2913, (_3201 * _2912))) + _3213;
                            _3223 = mad(_3210, _2914, mad(_3206, _2913, (_3202 * _2912))) + _3214;
                            _3227 = mad(_3211, _2914, mad(_3207, _2913, (_3203 * _2912))) + _3215;
                            _3229 = abs(_3223);
                            _3235 = max((abs(_3219) + -0.5f), max((_3229 + -0.5f), (abs(_3227) + -0.5f)));
                            if (!(_3235 >= 0.0f)) {
                              _3239 = __3__37__0__0__g_cloudDensityVolumes[_3192]._shapeParameter.y;
                              _3242 = max((saturate(_3239) * 0.5f), 0.0001f);
                              _3245 = saturate((_3242 + _3235) / _3242);  // [sem: expr_sat]
                              _3250 = 1.0f - ((_3245 * _3245) * (3.0f - (_3245 * 2.0f)));
                              if (!(_3250 <= 0.0f)) {
                                bool __defer_3252_3278 = false;
                                if (!(_3189) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3219 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3223 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3227 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3192)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_3252_3278 = true;
                                } else {
                                  _3621 = _3191;
                                }
                                if (__defer_3252_3278) {
                                  _3279 = __3__37__0__0__g_cloudDensityVolumes[_3192]._shapeParameter.x;
                                  _3280 = __3__37__0__0__g_cloudDensityVolumes[_3192]._shapeParameter.z;
                                  _3281 = __3__37__0__0__g_cloudDensityVolumes[_3192]._shapeParameter.w;
                                  _3283 = __3__37__0__0__g_cloudDensityVolumes[_3192]._macroNoiseParameter.x;
                                  _3284 = __3__37__0__0__g_cloudDensityVolumes[_3192]._macroNoiseParameter.y;
                                  _3285 = __3__37__0__0__g_cloudDensityVolumes[_3192]._macroNoiseParameter.z;
                                  _3286 = __3__37__0__0__g_cloudDensityVolumes[_3192]._macroNoiseParameter.w;
                                  _3288 = __3__37__0__0__g_cloudDensityVolumes[_3192]._detailNoiseParameter.x;
                                  _3289 = __3__37__0__0__g_cloudDensityVolumes[_3192]._detailNoiseParameter.y;
                                  _3290 = __3__37__0__0__g_cloudDensityVolumes[_3192]._detailNoiseParameter.z;
                                  _3291 = __3__37__0__0__g_cloudDensityVolumes[_3192]._detailNoiseParameter.w;
                                  _3293 = __3__37__0__0__g_cloudDensityVolumes[_3192]._modeParameter.x;
                                  _3294 = __3__37__0__0__g_cloudDensityVolumes[_3192]._modeParameter.y;
                                  _3296 = __3__37__0__0__g_cloudDensityVolumes[_3192]._vortexParameter.x;
                                  _3297 = __3__37__0__0__g_cloudDensityVolumes[_3192]._vortexParameter.y;
                                  _3298 = __3__37__0__0__g_cloudDensityVolumes[_3192]._vortexParameter.z;
                                  _3299 = __3__37__0__0__g_cloudDensityVolumes[_3192]._vortexParameter.w;
                                  _3301 = __3__37__0__0__g_cloudDensityVolumes[_3192]._spiralParameter.x;
                                  _3302 = __3__37__0__0__g_cloudDensityVolumes[_3192]._spiralParameter.y;
                                  _3303 = __3__37__0__0__g_cloudDensityVolumes[_3192]._spiralParameter.z;
                                  _3304 = __3__37__0__0__g_cloudDensityVolumes[_3192]._spiralParameter.w;
                                  _3306 = __3__37__0__0__g_cloudDensityVolumes[_3192]._animationParameter.x;
                                  _3307 = __3__37__0__0__g_cloudDensityVolumes[_3192]._animationParameter.y;
                                  _3308 = __3__37__0__0__g_cloudDensityVolumes[_3192]._animationParameter.z;
                                  _3309 = __3__37__0__0__g_cloudDensityVolumes[_3192]._animationParameter.w;
                                  _3311 = __3__37__0__0__g_cloudDensityVolumes[_3192]._flowParameter.x;
                                  _3312 = __3__37__0__0__g_cloudDensityVolumes[_3192]._flowParameter.y;
                                  _3313 = __3__37__0__0__g_cloudDensityVolumes[_3192]._flowParameter.z;
                                  _3315 = __3__37__0__0__g_cloudDensityVolumes[_3192]._tornadoParameter.x;
                                  _3316 = __3__37__0__0__g_cloudDensityVolumes[_3192]._tornadoParameter.y;
                                  _3317 = __3__37__0__0__g_cloudDensityVolumes[_3192]._tornadoParameter.z;
                                  _3318 = __3__37__0__0__g_cloudDensityVolumes[_3192]._tornadoParameter.w;
                                  bool __defer_3278_3355 = false;
                                  if (_3189) {
                                    __defer_3278_3355 = true;
                                  } else {
                                    _3324 = (max(_3284, 0.0f) * 0.5f) + (max(_3281, 0.0001f) - _3280);
                                    if (_3293 == 1) {
                                      _3346 = (((_3324 + 1.001f) + max(_3306, 0.0f)) + (max(_3299, 0.0f) * 0.5f));
                                      _3347 = (1.0f / max(max(_3302, _3303), 0.0001f));
                                    } else {
                                      if (_3293 == 2) {
                                        _3346 = ((_3324 + 0.001f) + max(max(_3315, _3316), 0.0001f));
                                        _3347 = 0.0f;
                                      } else {
                                        _3346 = (_3324 + 1.001f);
                                        _3347 = 1.0f;
                                      }
                                    }
                                    _3348 = _3346 * 0.5f;
                                    _3349 = _3347 * _3223;
                                    if (_3348 > 0.0f) {
                                      if (dot(float3(_3219, _3349, _3227), float3(_3219, _3349, _3227)) < (_3348 * _3348)) {
                                        __defer_3278_3355 = true;
                                      } else {
                                        _3621 = _3191;
                                      }
                                    } else {
                                      _3621 = _3191;
                                    }
                                  }
                                  if (__defer_3278_3355) {
                                    _3357 = _time.x;
                                    _3362 = sqrt((_3227 * _3227) + (_3219 * _3219)) * 2.0f;
                                    _3366 = saturate(1.0f - (_3362 / max(_3297, 0.0001f)));  // [sem: expr_sat]
                                    _3367 = _3357 * _3309;
                                    _3368 = (_3293 == 1);
                                    _3369 = (_3293 == 2);
                                    bool __defer_3355_3479 = false;
                                    bool __defer_3355_3468 = false;
                                    if (_3368) {
                                      _3446 = exp2(log2(_3366) * max(_3304, 0.0001f));
                                      _3448 = max(_3303, 0.0001f);
                                      _3452 = _3223 / (((max(_3302, 0.0001f) - _3448) * _3446) + _3448);
                                      _3459 = (((_3366 * _3366) * _3296) * ((_3362 * _3298) + _3223)) - (_3366 * _3367);
                                      _3460 = sin(_3459);
                                      _3461 = cos(_3459);
                                      _3464 = (_3461 * _3219) - (_3460 * _3227);
                                      _3467 = (_3461 * _3227) + (_3460 * _3219);
                                      if (_3369) {
                                        _3469 = 0.0f;
                                        _3470 = 1.0f;
                                        _3471 = _3446;
                                        _3472 = _3366;
                                        _3473 = _3464;
                                        _3474 = _3452;
                                        _3475 = _3467;
                                        __defer_3355_3468 = true;
                                      } else {
                                        _3480 = _3446;
                                        _3481 = _3464;
                                        _3482 = _3452;
                                        _3483 = _3467;
                                        __defer_3355_3479 = true;
                                      }
                                    } else {
                                      if (_3369) {
                                        _3373 = saturate(_3223 + 0.5f);  // [sem: expr_sat]
                                        _3379 = max(_3315, 0.0001f);
                                        _3382 = ((max(_3316, 0.0001f) - _3379) * exp2(log2(_3373) * max(_3317, 0.0001f))) + _3379;
                                        _3384 = atan(_3227 / _3219);
                                        _3387 = (_3219 < 0.0f);
                                        _3388 = (_3219 == 0.0f);
                                        _3389 = (_3227 >= 0.0f);
                                        _3390 = (_3227 < 0.0f);
                                        _3400 = max(((float)((uint)((uint)(_3294)))), 1.0f);
                                        _3401 = _3373 * _3298;
                                        _3412 = _3382 * _3291;
                                        _3414 = max((_3382 - _3412), 0.0f);
                                        _3415 = _3362 - _3414;
                                        _3416 = _3414 * (acos(min(max(cos(((((_3401 * -6.2831855f) - _3367) + select(and(_3388, _3389), 1.5707964f, select(and(_3388, _3390), -1.5707964f, select(and(_3387, _3390), (_3384 + -3.1415927f), select(and(_3387, _3389), (_3384 + 3.1415927f), _3384))))) * _3400) + _3301), -1.0f), 1.0f)) / _3400);
                                        _3421 = _3362 - _3382;
                                        _3430 = saturate(1.0f - (_3362 / _3382));  // [sem: expr_sat]
                                        _3433 = ((_3430 + _3401) * _3296) - _3367;
                                        _3434 = sin(_3433);
                                        _3435 = cos(_3433);
                                        _3469 = ((saturate(_3299) * (((-0.0f - _3421) - _3412) + sqrt((_3415 * _3415) + (_3416 * _3416)))) + _3421);
                                        _3470 = _3382;
                                        _3471 = 0.0f;
                                        _3472 = _3430;
                                        _3473 = ((_3435 * _3219) - (_3434 * _3227));
                                        _3474 = _3223;
                                        _3475 = ((_3435 * _3227) + (_3434 * _3219));
                                        __defer_3355_3468 = true;
                                      } else {
                                        _3480 = 0.0f;
                                        _3481 = _3219;
                                        _3482 = _3223;
                                        _3483 = _3227;
                                        __defer_3355_3479 = true;
                                      }
                                    }
                                    if (__defer_3355_3468) {
                                      _3495 = _3470;
                                      _3496 = _3471;
                                      _3497 = _3472;
                                      _3498 = _3473;
                                      _3499 = _3474;
                                      _3500 = _3475;
                                      _3501 = max(_3469, ((_3229 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_3355_3479) {
                                      _3484 = _3481 * 2.0f;
                                      _3485 = _3482 * 2.0f;
                                      _3486 = _3483 * 2.0f;
                                      _3495 = 1.0f;
                                      _3496 = _3480;
                                      _3497 = _3366;
                                      _3498 = _3481;
                                      _3499 = _3482;
                                      _3500 = _3483;
                                      _3501 = (sqrt(((_3485 * _3485) + (_3484 * _3484)) + (_3486 * _3486)) + -1.0f);
                                    }
                                    if (_3284 > 0.0f) {
                                      _3504 = _3357 * _3307;
                                      _3508 = max(_3283, 0.0001f);
                                      _3526 = (_3501 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3504 * _3311) + _3285) + (_3508 * _3498)), (((_3504 * _3312) + _3286) + (_3508 * _3499)), (((_3504 * _3313) + _3290) + (_3508 * _3500))), 0.0f)).x) + -0.5f) * _3284));
                                    } else {
                                      _3526 = _3501;
                                    }
                                    if (and(_3368, (_3299 > 0.0f))) {
                                      _3531 = atan(_3227 / _3219);
                                      _3534 = (_3219 < 0.0f);
                                      _3535 = (_3219 == 0.0f);
                                      _3536 = (_3227 >= 0.0f);
                                      _3537 = (_3227 < 0.0f);
                                      _3559 = (_3526 - (((_3299 * 0.5f) * _3497) * cos(((((_3362 * _3298) - _3367) + select(and(_3535, _3536), 1.5707964f, select(and(_3535, _3537), -1.5707964f, select(and(_3534, _3537), (_3531 + -3.1415927f), select(and(_3534, _3536), (_3531 + 3.1415927f), _3531))))) * max(((float)((uint)((uint)(_3294)))), 1.0f)) + _3301)));
                                    } else {
                                      _3559 = _3526;
                                    }
                                    if (and(_3369, (_3318 > 0.0f))) {
                                      _3567 = max(_3559, ((_3495 * _3318) - _3362));
                                    } else {
                                      _3567 = _3559;
                                    }
                                    _3569 = max(_3281, 0.0001f);
                                    _3575 = saturate((((_3280 - (_3496 * _3306)) + _3567) + _3569) / (_3569 * 2.0f));  // [sem: expr_sat]
                                    _3580 = 1.0f - ((_3575 * _3575) * (3.0f - (_3575 * 2.0f)));
                                    if (!or((_3580 >= 1.0f), or(or(((_2577 & 2) != 0), (_3289 <= 0.0f)), (_3580 <= 0.0f)))) {
                                      _3588 = _3357 * _3308;
                                      _3592 = max(_3288, 0.0001f);
                                      _3616 = saturate(_3580 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3588 * _3311) + _3285) + (_3592 * _3498)), (((_3588 * _3312) + _3286) + (_3592 * _3499)), (((_3588 * _3313) + _3290) + (_3592 * _3500))), 0.0f)).x) * _3289) * saturate(1.0f - abs((_3580 * 2.0f) + -1.0f))));
                                    } else {
                                      _3616 = _3580;  // [sem: expr_sat]
                                    }
                                    _3621 = (((_3250 * _3279) * _3616) + _3191);
                                  }
                                }
                              } else {
                                _3621 = _3191;
                              }
                            } else {
                              _3621 = _3191;
                            }
                          } else {
                            _3621 = _3191;
                          }
                          _3622 = (int)(_3192) + (int)(1);
                          if ((uint)_3622 < (uint)16) {
                            _3191 = _3621;
                            _3192 = _3622;
                            continue;
                          } else {
                            _3625 = _3621;
                          }
                        } else {
                          _3625 = _3191;
                        }
                        break;
                        break;
                      }
                      _3628 = saturate(_3625);  // [sem: _3625_sat]
                    } else {
                      _3628 = 0.0f;  // [sem: _3625_sat]
                    }
                    _3630 = saturate(_3628 + _3178);  // [sem: expr_sat]
                    _3634 = _distanceScale;
                    _3635 = _cloudScatteringCoefficient;
                    _3648 = ((((exp2((((_2906 * -0.0072134747f) * _2907) * _3634) * (_3635 / _3634)) * (saturate(_3628 + _3179) - _3630)) + _3630) * _2907) + _2906);
                    __defer_2905_3647 = true;
                  }
                  if (__defer_2905_3647) {
                    _3649 = _2911 + _2907;
                    _3650 = _2912 + _2908;
                    _3651 = _2913 + _2909;
                    _3652 = _2914 + _2910;
                    _3653 = _2907 * 1.3f;
                    _3654 = _2908 * 1.3f;
                    _3655 = _2909 * 1.3f;
                    _3656 = _2910 * 1.3f;
                    _3657 = (int)(_2915) + (int)(1);
                    if ((uint)_3657 < (uint)6) {
                      _2906 = _3648;
                      _2907 = _3653;
                      _2908 = _3654;
                      _2909 = _3655;
                      _2910 = _3656;
                      _2911 = _3649;
                      _2912 = _3650;
                      _2913 = _3651;
                      _2914 = _3652;
                      _2915 = _3657;
                      continue;
                    } else {
                      _3660 = _3648;
                    }
                  }
                  break;
                  break;
                }
                _3662 = _distanceScale;
                _3666 = _cloudDensityVolumeInfo.y;
                _3670 = _climateTextureOnePixelMeter.x;
                _3671 = _climateTextureOnePixelMeter.y;
                _3679 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_678 / _3670) + _686) / _695), (1.0f - (((_680 / _3671) + _687) / _696))), 0.0f);
                _3683 = select(((_3666 & 4) != 0), 1, (((uint)((uint)(_3666)) >> 1) & 1));
                _3684 = _678 + 50.0f;
                _3685 = _679 + 200.0f;
                _3686 = _3684 - _2932;
                _3687 = _680 - _2933;
                _3691 = sqrt((_3686 * _3686) + (_3687 * _3687));
                _3696 = _2941 - (max(((_3691 * _3691) + -400000.0f), 0.0f) * 1e-06f);
                _3698 = _cloudAlpha;
                _3700 = _cloudDetailScale;
                _3701 = _3700 * 0.004f;
                _3702 = _cloudDetailRatio;
                _3703 = _cloudBaseScale;
                _3704 = _3703 * 0.0004f;
                _3705 = _cloudBaseContrast;
                _3706 = _3705 * 10.0f;
                _3707 = _2928 + _3685;
                _3709 = _3707 * _3707;
                _3715 = ((_2929 - _3696) + sqrt(((_3684 * _3684) + _1330) + _3709)) / _2949;
                if (!or((_3715 < 0.0f), (_3715 > 1.0f))) {
                  _3721 = _cloudBaseDensity;
                  _3727 = _cloudSeed;
                  _3729 = _time.x;
                  _3730 = _cloudFlow;
                  _3731 = _cloudScrollMultiplier;
                  _3735 = (((_3731 * 0.001f) * _3730) * _3729) + _3727;
                  _3736 = _3685 - _3696;
                  _3737 = _3704 * _3684;
                  _3739 = _3704 * _680;
                  _3740 = (_3704 * _3736) - _3735;
                  _3741 = _cloudScroll.x;
                  _3742 = _cloudScroll.y;
                  _3743 = _3703 * -0.0019999999f;
                  _3744 = _3743 * _3741;
                  _3745 = _3743 * _3742;
                  _3752 = _3704 * _3741;
                  _3753 = _3704 * _3742;
                  _3756 = (_3752 * -0.9863413f) - (_3753 * 0.3600427f);
                  _3759 = (_3752 * 0.3600427f) - (_3753 * 0.9863413f);
                  _3773 = 1.0f - sqrt(saturate((1.0f - _3715) * 1.4285715f));
                  _3775 = saturate(_3715 * 10.0f);  // [sem: expr_sat]
                  _3779 = max((_3773 * 0.5f), ((_3773 * _3773) * _3773));
                  _3780 = _3706 + 1.0f;
                  _3782 = (_3679.x + -1.55f) + (saturate((_3721 * 0.5f) + 0.175f) * 3.0f);
                  _3792 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3737 * 0.7f) + 0.37f) + _3756), (_3740 + 0.29f), (((_3739 * 0.7f) + 0.71f) + _3759)), 0.0f)).x) + -0.5f) + (_3782 / _3780)) * ((_3705 * 12.857142f) + 1.2857143f)) - _3779) * _3775;
                  _3799 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3744 + _3737), _3740, (_3745 + _3739)), 0.0f)).x) + -0.5f) * _3780) + _3782) - _3779) * _3775;
                  if (!and((_3792 <= 0.0f), (_3799 <= 0.0f))) {
                    _3804 = _3701 * _3684;
                    _3806 = _3701 * _680;
                    _3807 = _3701 / _3704;
                    _3812 = (_3701 * _3736) - (_3807 * _3735);
                    _3821 = saturate(max((_3691 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _3823 = 1.884f - (_3821 * 1.413f);
                    _3824 = _3823 * _3701;
                    _3825 = _3824 * _3684;
                    _3827 = _3824 * _680;
                    _3831 = -1.2355001f - (_3821 * 0.7065f);
                    _3832 = _3752 * _3831;
                    _3833 = _3753 * _3831;
                    _3841 = (_3824 * _3736) - ((_3735 * 4.355f) * _3807);
                    _3848 = (saturate(_3715 * 4.0f) * 0.8f) + 0.2f;
                    _3849 = _3756 * 1.4285715f;
                    _3850 = _3759 * 1.4285715f;
                    [branch]
                    if (_3792 > 0.0f) {
                      _3873 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3807 * _3849) + _3804), _3812, ((_3807 * _3850) + _3806)), 0.0f)).x)) * _3848) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3832 + (_3823 * _3849)) * _3807) + _3825), _3841, (((_3833 + (_3823 * _3850)) * _3807) + _3827)), 0.0f)).x));
                    } else {
                      _3873 = 0.0f;
                    }
                    _3876 = ((_3821 * 0.4f) + 0.1f) * _3702;
                    _3877 = _3873 * _3876;
                    _3884 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3832 + (_3823 * _3744)) * _3807) + _3825), _3841, (((_3833 + (_3823 * _3745)) * _3807) + _3827)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3807 * _3744) + _3804), _3812, ((_3807 * _3745) + _3806)), 0.0f)).x))) * _3876) * _3848;
                    _3895 = ((1.0f - ((1.0f - saturate((_3799 - _3884) / (1.0f - _3884))) * (1.0f - saturate((_3792 - _3877) / (1.0f - _3877))))) * _3698);
                  } else {
                    _3895 = 0.0f;
                  }
                } else {
                  _3895 = 0.0f;
                }
                _3896 = _cloudFadeRange;
                _3897 = (_3896 > 1e-05f);
                if (_3897) {
                  _3899 = _cloudNear;
                  _3907 = saturate(((_3691 * (1.0f - _3899)) / max(1e-05f, _3896)) + _3899);  // [sem: expr_sat]
                } else {
                  _3907 = 1.0f;  // [sem: expr_sat]
                }
                _3909 = _cloudDensityVolumeInfo.x;
                _3911 = ((uint)((int)((uint)((uint)(_3909)) + (uint)(-1))) > (uint)15);
                if (!_3911) {
                  _3914 = ((_3666 & 32) != 0);
                  _3916 = 0.0f;
                  _3917 = 0;
                  while(true) {
                    if ((uint)_3917 < (uint)_3909) {
                      if (!((uint)(_3917 & 16) > (uint)15)) {
                        _3925 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[0].x;
                        _3926 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[1].x;
                        _3927 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[2].x;
                        _3929 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[0].y;
                        _3930 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[1].y;
                        _3931 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[2].y;
                        _3933 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[0].z;
                        _3934 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[1].z;
                        _3935 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[2].z;
                        _3937 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[0].w;
                        _3938 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[1].w;
                        _3939 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3917]._relativeWorldToLocal)[2].w;
                        _3943 = mad(_3933, _680, mad(_3929, _3685, (_3925 * _3684))) + _3937;
                        _3947 = mad(_3934, _680, mad(_3930, _3685, (_3926 * _3684))) + _3938;
                        _3951 = mad(_3935, _680, mad(_3931, _3685, (_3927 * _3684))) + _3939;
                        _3953 = abs(_3947);
                        _3959 = max((abs(_3943) + -0.5f), max((_3953 + -0.5f), (abs(_3951) + -0.5f)));
                        if (!(_3959 >= 0.0f)) {
                          _3963 = __3__37__0__0__g_cloudDensityVolumes[_3917]._shapeParameter.y;
                          _3966 = max((saturate(_3963) * 0.5f), 0.0001f);
                          _3969 = saturate((_3966 + _3959) / _3966);  // [sem: expr_sat]
                          _3974 = 1.0f - ((_3969 * _3969) * (3.0f - (_3969 * 2.0f)));
                          if (!(_3974 <= 0.0f)) {
                            bool __defer_3976_4002 = false;
                            if (!(_3914) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3943 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3947 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3951 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3917)) << 3))), 0))).x) > 0.5f)) {
                              __defer_3976_4002 = true;
                            } else {
                              _4346 = _3916;
                            }
                            if (__defer_3976_4002) {
                              _4003 = __3__37__0__0__g_cloudDensityVolumes[_3917]._shapeParameter.x;
                              _4004 = __3__37__0__0__g_cloudDensityVolumes[_3917]._shapeParameter.z;
                              _4005 = __3__37__0__0__g_cloudDensityVolumes[_3917]._shapeParameter.w;
                              _4007 = __3__37__0__0__g_cloudDensityVolumes[_3917]._macroNoiseParameter.x;
                              _4008 = __3__37__0__0__g_cloudDensityVolumes[_3917]._macroNoiseParameter.y;
                              _4009 = __3__37__0__0__g_cloudDensityVolumes[_3917]._macroNoiseParameter.z;
                              _4010 = __3__37__0__0__g_cloudDensityVolumes[_3917]._macroNoiseParameter.w;
                              _4012 = __3__37__0__0__g_cloudDensityVolumes[_3917]._detailNoiseParameter.x;
                              _4013 = __3__37__0__0__g_cloudDensityVolumes[_3917]._detailNoiseParameter.y;
                              _4014 = __3__37__0__0__g_cloudDensityVolumes[_3917]._detailNoiseParameter.z;
                              _4015 = __3__37__0__0__g_cloudDensityVolumes[_3917]._detailNoiseParameter.w;
                              _4017 = __3__37__0__0__g_cloudDensityVolumes[_3917]._modeParameter.x;
                              _4018 = __3__37__0__0__g_cloudDensityVolumes[_3917]._modeParameter.y;
                              _4020 = __3__37__0__0__g_cloudDensityVolumes[_3917]._vortexParameter.x;
                              _4021 = __3__37__0__0__g_cloudDensityVolumes[_3917]._vortexParameter.y;
                              _4022 = __3__37__0__0__g_cloudDensityVolumes[_3917]._vortexParameter.z;
                              _4023 = __3__37__0__0__g_cloudDensityVolumes[_3917]._vortexParameter.w;
                              _4025 = __3__37__0__0__g_cloudDensityVolumes[_3917]._spiralParameter.x;
                              _4026 = __3__37__0__0__g_cloudDensityVolumes[_3917]._spiralParameter.y;
                              _4027 = __3__37__0__0__g_cloudDensityVolumes[_3917]._spiralParameter.z;
                              _4028 = __3__37__0__0__g_cloudDensityVolumes[_3917]._spiralParameter.w;
                              _4030 = __3__37__0__0__g_cloudDensityVolumes[_3917]._animationParameter.x;
                              _4031 = __3__37__0__0__g_cloudDensityVolumes[_3917]._animationParameter.y;
                              _4032 = __3__37__0__0__g_cloudDensityVolumes[_3917]._animationParameter.z;
                              _4033 = __3__37__0__0__g_cloudDensityVolumes[_3917]._animationParameter.w;
                              _4035 = __3__37__0__0__g_cloudDensityVolumes[_3917]._flowParameter.x;
                              _4036 = __3__37__0__0__g_cloudDensityVolumes[_3917]._flowParameter.y;
                              _4037 = __3__37__0__0__g_cloudDensityVolumes[_3917]._flowParameter.z;
                              _4039 = __3__37__0__0__g_cloudDensityVolumes[_3917]._tornadoParameter.x;
                              _4040 = __3__37__0__0__g_cloudDensityVolumes[_3917]._tornadoParameter.y;
                              _4041 = __3__37__0__0__g_cloudDensityVolumes[_3917]._tornadoParameter.z;
                              _4042 = __3__37__0__0__g_cloudDensityVolumes[_3917]._tornadoParameter.w;
                              bool __defer_4002_4079 = false;
                              if (_3914) {
                                __defer_4002_4079 = true;
                              } else {
                                _4048 = (max(_4008, 0.0f) * 0.5f) + (max(_4005, 0.0001f) - _4004);
                                if (_4017 == 1) {
                                  _4070 = (((_4048 + 1.001f) + max(_4030, 0.0f)) + (max(_4023, 0.0f) * 0.5f));
                                  _4071 = (1.0f / max(max(_4026, _4027), 0.0001f));
                                } else {
                                  if (_4017 == 2) {
                                    _4070 = ((_4048 + 0.001f) + max(max(_4039, _4040), 0.0001f));
                                    _4071 = 0.0f;
                                  } else {
                                    _4070 = (_4048 + 1.001f);
                                    _4071 = 1.0f;
                                  }
                                }
                                _4072 = _4070 * 0.5f;
                                _4073 = _4071 * _3947;
                                if (_4072 > 0.0f) {
                                  if (dot(float3(_3943, _4073, _3951), float3(_3943, _4073, _3951)) < (_4072 * _4072)) {
                                    __defer_4002_4079 = true;
                                  } else {
                                    _4346 = _3916;
                                  }
                                } else {
                                  _4346 = _3916;
                                }
                              }
                              if (__defer_4002_4079) {
                                _4081 = _time.x;
                                _4086 = sqrt((_3951 * _3951) + (_3943 * _3943)) * 2.0f;
                                _4090 = saturate(1.0f - (_4086 / max(_4021, 0.0001f)));  // [sem: expr_sat]
                                _4091 = _4081 * _4033;
                                _4092 = (_4017 == 1);
                                _4093 = (_4017 == 2);
                                bool __defer_4079_4203 = false;
                                bool __defer_4079_4192 = false;
                                if (_4092) {
                                  _4170 = exp2(log2(_4090) * max(_4028, 0.0001f));
                                  _4172 = max(_4027, 0.0001f);
                                  _4176 = _3947 / (((max(_4026, 0.0001f) - _4172) * _4170) + _4172);
                                  _4183 = (((_4090 * _4090) * _4020) * ((_4086 * _4022) + _3947)) - (_4090 * _4091);
                                  _4184 = sin(_4183);
                                  _4185 = cos(_4183);
                                  _4188 = (_4185 * _3943) - (_4184 * _3951);
                                  _4191 = (_4185 * _3951) + (_4184 * _3943);
                                  if (_4093) {
                                    _4193 = 0.0f;
                                    _4194 = 1.0f;
                                    _4195 = _4170;
                                    _4196 = _4090;
                                    _4197 = _4188;
                                    _4198 = _4176;
                                    _4199 = _4191;
                                    __defer_4079_4192 = true;
                                  } else {
                                    _4204 = _4170;
                                    _4205 = _4188;
                                    _4206 = _4176;
                                    _4207 = _4191;
                                    __defer_4079_4203 = true;
                                  }
                                } else {
                                  if (_4093) {
                                    _4097 = saturate(_3947 + 0.5f);  // [sem: expr_sat]
                                    _4103 = max(_4039, 0.0001f);
                                    _4106 = ((max(_4040, 0.0001f) - _4103) * exp2(log2(_4097) * max(_4041, 0.0001f))) + _4103;
                                    _4108 = atan(_3951 / _3943);
                                    _4111 = (_3943 < 0.0f);
                                    _4112 = (_3943 == 0.0f);
                                    _4113 = (_3951 >= 0.0f);
                                    _4114 = (_3951 < 0.0f);
                                    _4124 = max(((float)((uint)((uint)(_4018)))), 1.0f);
                                    _4125 = _4097 * _4022;
                                    _4136 = _4106 * _4015;
                                    _4138 = max((_4106 - _4136), 0.0f);
                                    _4139 = _4086 - _4138;
                                    _4140 = _4138 * (acos(min(max(cos(((((_4125 * -6.2831855f) - _4091) + select(and(_4112, _4113), 1.5707964f, select(and(_4112, _4114), -1.5707964f, select(and(_4111, _4114), (_4108 + -3.1415927f), select(and(_4111, _4113), (_4108 + 3.1415927f), _4108))))) * _4124) + _4025), -1.0f), 1.0f)) / _4124);
                                    _4145 = _4086 - _4106;
                                    _4154 = saturate(1.0f - (_4086 / _4106));  // [sem: expr_sat]
                                    _4157 = ((_4154 + _4125) * _4020) - _4091;
                                    _4158 = sin(_4157);
                                    _4159 = cos(_4157);
                                    _4193 = ((saturate(_4023) * (((-0.0f - _4145) - _4136) + sqrt((_4139 * _4139) + (_4140 * _4140)))) + _4145);
                                    _4194 = _4106;
                                    _4195 = 0.0f;
                                    _4196 = _4154;
                                    _4197 = ((_4159 * _3943) - (_4158 * _3951));
                                    _4198 = _3947;
                                    _4199 = ((_4159 * _3951) + (_4158 * _3943));
                                    __defer_4079_4192 = true;
                                  } else {
                                    _4204 = 0.0f;
                                    _4205 = _3943;
                                    _4206 = _3947;
                                    _4207 = _3951;
                                    __defer_4079_4203 = true;
                                  }
                                }
                                if (__defer_4079_4192) {
                                  _4219 = _4194;
                                  _4220 = _4195;
                                  _4221 = _4196;
                                  _4222 = _4197;
                                  _4223 = _4198;
                                  _4224 = _4199;
                                  _4225 = max(_4193, ((_3953 * 2.0f) + -1.0f));
                                }
                                if (__defer_4079_4203) {
                                  _4208 = _4205 * 2.0f;
                                  _4209 = _4206 * 2.0f;
                                  _4210 = _4207 * 2.0f;
                                  _4219 = 1.0f;
                                  _4220 = _4204;
                                  _4221 = _4090;
                                  _4222 = _4205;
                                  _4223 = _4206;
                                  _4224 = _4207;
                                  _4225 = (sqrt(((_4209 * _4209) + (_4208 * _4208)) + (_4210 * _4210)) + -1.0f);
                                }
                                if (_4008 > 0.0f) {
                                  _4228 = _4081 * _4031;
                                  _4232 = max(_4007, 0.0001f);
                                  _4250 = (_4225 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4228 * _4035) + _4009) + (_4232 * _4222)), (((_4228 * _4036) + _4010) + (_4232 * _4223)), (((_4228 * _4037) + _4014) + (_4232 * _4224))), 0.0f)).x) + -0.5f) * _4008));
                                } else {
                                  _4250 = _4225;
                                }
                                if (and(_4092, (_4023 > 0.0f))) {
                                  _4255 = atan(_3951 / _3943);
                                  _4258 = (_3943 < 0.0f);
                                  _4259 = (_3943 == 0.0f);
                                  _4260 = (_3951 >= 0.0f);
                                  _4261 = (_3951 < 0.0f);
                                  _4283 = (_4250 - (((_4023 * 0.5f) * _4221) * cos(((((_4086 * _4022) - _4091) + select(and(_4259, _4260), 1.5707964f, select(and(_4259, _4261), -1.5707964f, select(and(_4258, _4261), (_4255 + -3.1415927f), select(and(_4258, _4260), (_4255 + 3.1415927f), _4255))))) * max(((float)((uint)((uint)(_4018)))), 1.0f)) + _4025)));
                                } else {
                                  _4283 = _4250;
                                }
                                if (and(_4093, (_4042 > 0.0f))) {
                                  _4291 = max(_4283, ((_4219 * _4042) - _4086));
                                } else {
                                  _4291 = _4283;
                                }
                                _4293 = max(_4005, 0.0001f);
                                _4299 = saturate((((_4004 - (_4220 * _4030)) + _4291) + _4293) / (_4293 * 2.0f));  // [sem: expr_sat]
                                _4304 = 1.0f - ((_4299 * _4299) * (3.0f - (_4299 * 2.0f)));
                                if (!or((_4304 >= 1.0f), or(or((_3683 == 1), (_4013 <= 0.0f)), (_4304 <= 0.0f)))) {
                                  _4313 = _4081 * _4032;
                                  _4317 = max(_4012, 0.0001f);
                                  _4341 = saturate(_4304 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4313 * _4035) + _4009) + (_4317 * _4222)), (((_4313 * _4036) + _4010) + (_4317 * _4223)), (((_4313 * _4037) + _4014) + (_4317 * _4224))), 0.0f)).x) * _4013) * saturate(1.0f - abs((_4304 * 2.0f) + -1.0f))));
                                } else {
                                  _4341 = _4304;  // [sem: expr_sat]
                                }
                                _4346 = (((_3974 * _4003) * _4341) + _3916);
                              }
                            }
                          } else {
                            _4346 = _3916;
                          }
                        } else {
                          _4346 = _3916;
                        }
                      } else {
                        _4346 = _3916;
                      }
                      _4347 = (int)(_3917) + (int)(1);
                      if ((uint)_4347 < (uint)16) {
                        _3916 = _4346;
                        _3917 = _4347;
                        continue;
                      } else {
                        _4350 = _4346;
                      }
                    } else {
                      _4350 = _3916;
                    }
                    break;
                    break;
                  }
                  _4353 = saturate(_4350);  // [sem: _4350_sat]
                } else {
                  _4353 = 0.0f;  // [sem: _4350_sat]
                }
                _4356 = _680 + -50.0f;
                _4357 = _678 - _2932;
                _4358 = _4356 - _2933;
                _4362 = sqrt((_4357 * _4357) + (_4358 * _4358));
                _4367 = _2941 - (max(((_4362 * _4362) + -400000.0f), 0.0f) * 1e-06f);
                _4374 = ((sqrt(((_4356 * _4356) + _1328) + _3709) - _2928) - _4367) / _2949;
                if (!or((_4374 < 0.0f), (_4374 > 1.0f))) {
                  _4380 = _cloudBaseDensity;
                  _4386 = _cloudSeed;
                  _4388 = _time.x;
                  _4389 = _cloudFlow;
                  _4390 = _cloudScrollMultiplier;
                  _4394 = (((_4390 * 0.001f) * _4389) * _4388) + _4386;
                  _4395 = _3685 - _4367;
                  _4396 = _3704 * _678;
                  _4398 = _3704 * _4356;
                  _4399 = (_4395 * _3704) - _4394;
                  _4400 = _cloudScroll.x;
                  _4401 = _cloudScroll.y;
                  _4402 = _3703 * -0.0019999999f;
                  _4403 = _4402 * _4400;
                  _4404 = _4402 * _4401;
                  _4411 = _3704 * _4400;
                  _4412 = _3704 * _4401;
                  _4415 = (_4411 * -0.9863413f) - (_4412 * 0.3600427f);
                  _4418 = (_4411 * 0.3600427f) - (_4412 * 0.9863413f);
                  _4432 = 1.0f - sqrt(saturate((1.0f - _4374) * 1.4285715f));
                  _4434 = saturate(_4374 * 10.0f);  // [sem: expr_sat]
                  _4438 = max((_4432 * 0.5f), ((_4432 * _4432) * _4432));
                  _4439 = _3706 + 1.0f;
                  _4441 = (_3679.x + -1.55f) + (saturate((_4380 * 0.5f) + 0.175f) * 3.0f);
                  _4451 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4396 * 0.7f) + 0.37f) + _4415), (_4399 + 0.29f), (((_4398 * 0.7f) + 0.71f) + _4418)), 0.0f)).x) + -0.5f) + (_4441 / _4439)) * ((_3705 * 12.857142f) + 1.2857143f)) - _4438) * _4434;
                  _4458 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4403 + _4396), _4399, (_4404 + _4398)), 0.0f)).x) + -0.5f) * _4439) + _4441) - _4438) * _4434;
                  if (!and((_4451 <= 0.0f), (_4458 <= 0.0f))) {
                    _4463 = _3701 * _678;
                    _4465 = _3701 * _4356;
                    _4466 = _3701 / _3704;
                    _4471 = (_4395 * _3701) - (_4466 * _4394);
                    _4480 = saturate(max((_4362 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4482 = 1.884f - (_4480 * 1.413f);
                    _4483 = _4482 * _3701;
                    _4484 = _4483 * _678;
                    _4486 = _4483 * _4356;
                    _4490 = -1.2355001f - (_4480 * 0.7065f);
                    _4491 = _4411 * _4490;
                    _4492 = _4412 * _4490;
                    _4500 = (_4483 * _4395) - ((_4394 * 4.355f) * _4466);
                    _4507 = (saturate(_4374 * 4.0f) * 0.8f) + 0.2f;
                    _4508 = _4415 * 1.4285715f;
                    _4509 = _4418 * 1.4285715f;
                    [branch]
                    if (_4451 > 0.0f) {
                      _4532 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4466 * _4508) + _4463), _4471, ((_4466 * _4509) + _4465)), 0.0f)).x)) * _4507) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4491 + (_4482 * _4508)) * _4466) + _4484), _4500, (((_4492 + (_4482 * _4509)) * _4466) + _4486)), 0.0f)).x));
                    } else {
                      _4532 = 0.0f;
                    }
                    _4535 = ((_4480 * 0.4f) + 0.1f) * _3702;
                    _4536 = _4532 * _4535;
                    _4543 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4491 + (_4482 * _4403)) * _4466) + _4484), _4500, (((_4492 + (_4482 * _4404)) * _4466) + _4486)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4466 * _4403) + _4463), _4471, ((_4466 * _4404) + _4465)), 0.0f)).x))) * _4535) * _4507;
                    _4554 = ((1.0f - ((1.0f - saturate((_4458 - _4543) / (1.0f - _4543))) * (1.0f - saturate((_4451 - _4536) / (1.0f - _4536))))) * _3698);
                  } else {
                    _4554 = 0.0f;
                  }
                } else {
                  _4554 = 0.0f;
                }
                if (_3897) {
                  _4556 = _cloudNear;
                  _4564 = saturate(((_4362 * (1.0f - _4556)) / max(1e-05f, _3896)) + _4556);  // [sem: expr_sat]
                } else {
                  _4564 = 1.0f;  // [sem: expr_sat]
                }
                if (!_3911) {
                  _4568 = ((_3666 & 32) != 0);
                  _4570 = 0.0f;
                  _4571 = 0;
                  while(true) {
                    if ((uint)_4571 < (uint)_3909) {
                      if (!((uint)(_4571 & 16) > (uint)15)) {
                        _4579 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[0].x;
                        _4580 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[1].x;
                        _4581 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[2].x;
                        _4583 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[0].y;
                        _4584 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[1].y;
                        _4585 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[2].y;
                        _4587 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[0].z;
                        _4588 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[1].z;
                        _4589 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[2].z;
                        _4591 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[0].w;
                        _4592 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[1].w;
                        _4593 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4571]._relativeWorldToLocal)[2].w;
                        _4597 = mad(_4587, _4356, mad(_4583, _3685, (_4579 * _678))) + _4591;
                        _4601 = mad(_4588, _4356, mad(_4584, _3685, (_4580 * _678))) + _4592;
                        _4605 = mad(_4589, _4356, mad(_4585, _3685, (_4581 * _678))) + _4593;
                        _4607 = abs(_4601);
                        _4613 = max((abs(_4597) + -0.5f), max((_4607 + -0.5f), (abs(_4605) + -0.5f)));
                        if (!(_4613 >= 0.0f)) {
                          _4617 = __3__37__0__0__g_cloudDensityVolumes[_4571]._shapeParameter.y;
                          _4620 = max((saturate(_4617) * 0.5f), 0.0001f);
                          _4623 = saturate((_4620 + _4613) / _4620);  // [sem: expr_sat]
                          _4628 = 1.0f - ((_4623 * _4623) * (3.0f - (_4623 * 2.0f)));
                          if (!(_4628 <= 0.0f)) {
                            bool __defer_4630_4656 = false;
                            if (!(_4568) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4597 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4601 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4605 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4571)) << 3))), 0))).x) > 0.5f)) {
                              __defer_4630_4656 = true;
                            } else {
                              _5000 = _4570;
                            }
                            if (__defer_4630_4656) {
                              _4657 = __3__37__0__0__g_cloudDensityVolumes[_4571]._shapeParameter.x;
                              _4658 = __3__37__0__0__g_cloudDensityVolumes[_4571]._shapeParameter.z;
                              _4659 = __3__37__0__0__g_cloudDensityVolumes[_4571]._shapeParameter.w;
                              _4661 = __3__37__0__0__g_cloudDensityVolumes[_4571]._macroNoiseParameter.x;
                              _4662 = __3__37__0__0__g_cloudDensityVolumes[_4571]._macroNoiseParameter.y;
                              _4663 = __3__37__0__0__g_cloudDensityVolumes[_4571]._macroNoiseParameter.z;
                              _4664 = __3__37__0__0__g_cloudDensityVolumes[_4571]._macroNoiseParameter.w;
                              _4666 = __3__37__0__0__g_cloudDensityVolumes[_4571]._detailNoiseParameter.x;
                              _4667 = __3__37__0__0__g_cloudDensityVolumes[_4571]._detailNoiseParameter.y;
                              _4668 = __3__37__0__0__g_cloudDensityVolumes[_4571]._detailNoiseParameter.z;
                              _4669 = __3__37__0__0__g_cloudDensityVolumes[_4571]._detailNoiseParameter.w;
                              _4671 = __3__37__0__0__g_cloudDensityVolumes[_4571]._modeParameter.x;
                              _4672 = __3__37__0__0__g_cloudDensityVolumes[_4571]._modeParameter.y;
                              _4674 = __3__37__0__0__g_cloudDensityVolumes[_4571]._vortexParameter.x;
                              _4675 = __3__37__0__0__g_cloudDensityVolumes[_4571]._vortexParameter.y;
                              _4676 = __3__37__0__0__g_cloudDensityVolumes[_4571]._vortexParameter.z;
                              _4677 = __3__37__0__0__g_cloudDensityVolumes[_4571]._vortexParameter.w;
                              _4679 = __3__37__0__0__g_cloudDensityVolumes[_4571]._spiralParameter.x;
                              _4680 = __3__37__0__0__g_cloudDensityVolumes[_4571]._spiralParameter.y;
                              _4681 = __3__37__0__0__g_cloudDensityVolumes[_4571]._spiralParameter.z;
                              _4682 = __3__37__0__0__g_cloudDensityVolumes[_4571]._spiralParameter.w;
                              _4684 = __3__37__0__0__g_cloudDensityVolumes[_4571]._animationParameter.x;
                              _4685 = __3__37__0__0__g_cloudDensityVolumes[_4571]._animationParameter.y;
                              _4686 = __3__37__0__0__g_cloudDensityVolumes[_4571]._animationParameter.z;
                              _4687 = __3__37__0__0__g_cloudDensityVolumes[_4571]._animationParameter.w;
                              _4689 = __3__37__0__0__g_cloudDensityVolumes[_4571]._flowParameter.x;
                              _4690 = __3__37__0__0__g_cloudDensityVolumes[_4571]._flowParameter.y;
                              _4691 = __3__37__0__0__g_cloudDensityVolumes[_4571]._flowParameter.z;
                              _4693 = __3__37__0__0__g_cloudDensityVolumes[_4571]._tornadoParameter.x;
                              _4694 = __3__37__0__0__g_cloudDensityVolumes[_4571]._tornadoParameter.y;
                              _4695 = __3__37__0__0__g_cloudDensityVolumes[_4571]._tornadoParameter.z;
                              _4696 = __3__37__0__0__g_cloudDensityVolumes[_4571]._tornadoParameter.w;
                              bool __defer_4656_4733 = false;
                              if (_4568) {
                                __defer_4656_4733 = true;
                              } else {
                                _4702 = (max(_4662, 0.0f) * 0.5f) + (max(_4659, 0.0001f) - _4658);
                                if (_4671 == 1) {
                                  _4724 = (((_4702 + 1.001f) + max(_4684, 0.0f)) + (max(_4677, 0.0f) * 0.5f));
                                  _4725 = (1.0f / max(max(_4680, _4681), 0.0001f));
                                } else {
                                  if (_4671 == 2) {
                                    _4724 = ((_4702 + 0.001f) + max(max(_4693, _4694), 0.0001f));
                                    _4725 = 0.0f;
                                  } else {
                                    _4724 = (_4702 + 1.001f);
                                    _4725 = 1.0f;
                                  }
                                }
                                _4726 = _4724 * 0.5f;
                                _4727 = _4725 * _4601;
                                if (_4726 > 0.0f) {
                                  if (dot(float3(_4597, _4727, _4605), float3(_4597, _4727, _4605)) < (_4726 * _4726)) {
                                    __defer_4656_4733 = true;
                                  } else {
                                    _5000 = _4570;
                                  }
                                } else {
                                  _5000 = _4570;
                                }
                              }
                              if (__defer_4656_4733) {
                                _4735 = _time.x;
                                _4740 = sqrt((_4605 * _4605) + (_4597 * _4597)) * 2.0f;
                                _4744 = saturate(1.0f - (_4740 / max(_4675, 0.0001f)));  // [sem: expr_sat]
                                _4745 = _4735 * _4687;
                                _4746 = (_4671 == 1);
                                _4747 = (_4671 == 2);
                                bool __defer_4733_4857 = false;
                                bool __defer_4733_4846 = false;
                                if (_4746) {
                                  _4824 = exp2(log2(_4744) * max(_4682, 0.0001f));
                                  _4826 = max(_4681, 0.0001f);
                                  _4830 = _4601 / (((max(_4680, 0.0001f) - _4826) * _4824) + _4826);
                                  _4837 = (((_4744 * _4744) * _4674) * ((_4740 * _4676) + _4601)) - (_4744 * _4745);
                                  _4838 = sin(_4837);
                                  _4839 = cos(_4837);
                                  _4842 = (_4839 * _4597) - (_4838 * _4605);
                                  _4845 = (_4839 * _4605) + (_4838 * _4597);
                                  if (_4747) {
                                    _4847 = 0.0f;
                                    _4848 = 1.0f;
                                    _4849 = _4824;
                                    _4850 = _4744;
                                    _4851 = _4842;
                                    _4852 = _4830;
                                    _4853 = _4845;
                                    __defer_4733_4846 = true;
                                  } else {
                                    _4858 = _4824;
                                    _4859 = _4842;
                                    _4860 = _4830;
                                    _4861 = _4845;
                                    __defer_4733_4857 = true;
                                  }
                                } else {
                                  if (_4747) {
                                    _4751 = saturate(_4601 + 0.5f);  // [sem: expr_sat]
                                    _4757 = max(_4693, 0.0001f);
                                    _4760 = ((max(_4694, 0.0001f) - _4757) * exp2(log2(_4751) * max(_4695, 0.0001f))) + _4757;
                                    _4762 = atan(_4605 / _4597);
                                    _4765 = (_4597 < 0.0f);
                                    _4766 = (_4597 == 0.0f);
                                    _4767 = (_4605 >= 0.0f);
                                    _4768 = (_4605 < 0.0f);
                                    _4778 = max(((float)((uint)((uint)(_4672)))), 1.0f);
                                    _4779 = _4751 * _4676;
                                    _4790 = _4760 * _4669;
                                    _4792 = max((_4760 - _4790), 0.0f);
                                    _4793 = _4740 - _4792;
                                    _4794 = _4792 * (acos(min(max(cos(((((_4779 * -6.2831855f) - _4745) + select(and(_4766, _4767), 1.5707964f, select(and(_4766, _4768), -1.5707964f, select(and(_4765, _4768), (_4762 + -3.1415927f), select(and(_4765, _4767), (_4762 + 3.1415927f), _4762))))) * _4778) + _4679), -1.0f), 1.0f)) / _4778);
                                    _4799 = _4740 - _4760;
                                    _4808 = saturate(1.0f - (_4740 / _4760));  // [sem: expr_sat]
                                    _4811 = ((_4808 + _4779) * _4674) - _4745;
                                    _4812 = sin(_4811);
                                    _4813 = cos(_4811);
                                    _4847 = ((saturate(_4677) * (((-0.0f - _4799) - _4790) + sqrt((_4793 * _4793) + (_4794 * _4794)))) + _4799);
                                    _4848 = _4760;
                                    _4849 = 0.0f;
                                    _4850 = _4808;
                                    _4851 = ((_4813 * _4597) - (_4812 * _4605));
                                    _4852 = _4601;
                                    _4853 = ((_4813 * _4605) + (_4812 * _4597));
                                    __defer_4733_4846 = true;
                                  } else {
                                    _4858 = 0.0f;
                                    _4859 = _4597;
                                    _4860 = _4601;
                                    _4861 = _4605;
                                    __defer_4733_4857 = true;
                                  }
                                }
                                if (__defer_4733_4846) {
                                  _4873 = _4848;
                                  _4874 = _4849;
                                  _4875 = _4850;
                                  _4876 = _4851;
                                  _4877 = _4852;
                                  _4878 = _4853;
                                  _4879 = max(_4847, ((_4607 * 2.0f) + -1.0f));
                                }
                                if (__defer_4733_4857) {
                                  _4862 = _4859 * 2.0f;
                                  _4863 = _4860 * 2.0f;
                                  _4864 = _4861 * 2.0f;
                                  _4873 = 1.0f;
                                  _4874 = _4858;
                                  _4875 = _4744;
                                  _4876 = _4859;
                                  _4877 = _4860;
                                  _4878 = _4861;
                                  _4879 = (sqrt(((_4863 * _4863) + (_4862 * _4862)) + (_4864 * _4864)) + -1.0f);
                                }
                                if (_4662 > 0.0f) {
                                  _4882 = _4735 * _4685;
                                  _4886 = max(_4661, 0.0001f);
                                  _4904 = (_4879 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4882 * _4689) + _4663) + (_4886 * _4876)), (((_4882 * _4690) + _4664) + (_4886 * _4877)), (((_4882 * _4691) + _4668) + (_4886 * _4878))), 0.0f)).x) + -0.5f) * _4662));
                                } else {
                                  _4904 = _4879;
                                }
                                if (and(_4746, (_4677 > 0.0f))) {
                                  _4909 = atan(_4605 / _4597);
                                  _4912 = (_4597 < 0.0f);
                                  _4913 = (_4597 == 0.0f);
                                  _4914 = (_4605 >= 0.0f);
                                  _4915 = (_4605 < 0.0f);
                                  _4937 = (_4904 - (((_4677 * 0.5f) * _4875) * cos(((((_4740 * _4676) - _4745) + select(and(_4913, _4914), 1.5707964f, select(and(_4913, _4915), -1.5707964f, select(and(_4912, _4915), (_4909 + -3.1415927f), select(and(_4912, _4914), (_4909 + 3.1415927f), _4909))))) * max(((float)((uint)((uint)(_4672)))), 1.0f)) + _4679)));
                                } else {
                                  _4937 = _4904;
                                }
                                if (and(_4747, (_4696 > 0.0f))) {
                                  _4945 = max(_4937, ((_4873 * _4696) - _4740));
                                } else {
                                  _4945 = _4937;
                                }
                                _4947 = max(_4659, 0.0001f);
                                _4953 = saturate((((_4658 - (_4874 * _4684)) + _4945) + _4947) / (_4947 * 2.0f));  // [sem: expr_sat]
                                _4958 = 1.0f - ((_4953 * _4953) * (3.0f - (_4953 * 2.0f)));
                                if (!or((_4958 >= 1.0f), or(or((_3683 == 1), (_4667 <= 0.0f)), (_4958 <= 0.0f)))) {
                                  _4967 = _4735 * _4686;
                                  _4971 = max(_4666, 0.0001f);
                                  _4995 = saturate(_4958 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4967 * _4689) + _4663) + (_4971 * _4876)), (((_4967 * _4690) + _4664) + (_4971 * _4877)), (((_4967 * _4691) + _4668) + (_4971 * _4878))), 0.0f)).x) * _4667) * saturate(1.0f - abs((_4958 * 2.0f) + -1.0f))));
                                } else {
                                  _4995 = _4958;  // [sem: expr_sat]
                                }
                                _5000 = (((_4628 * _4657) * _4995) + _4570);
                              }
                            }
                          } else {
                            _5000 = _4570;
                          }
                        } else {
                          _5000 = _4570;
                        }
                      } else {
                        _5000 = _4570;
                      }
                      _5001 = (int)(_4571) + (int)(1);
                      if ((uint)_5001 < (uint)16) {
                        _4570 = _5000;
                        _4571 = _5001;
                        continue;
                      } else {
                        _5004 = _5000;
                      }
                    } else {
                      _5004 = _4570;
                    }
                    break;
                    break;
                  }
                  _5007 = saturate(_5004);  // [sem: _5004_sat]
                } else {
                  _5007 = 0.0f;  // [sem: _5004_sat]
                }
                _5014 = max(_2562, (_3662 * _3660));
                _5015 = ((_3662 * 20.0f) * (saturate(_5007 + (_4564 * _4554)) + saturate(_4353 + (_3907 * _3895))));
              } else {
                _2583 = 0.0f;
                _2584 = 0.0f;
                _2585 = 0;
                while(true) {
                  if ((uint)_2585 < (uint)_871) {
                    if (!((((int)((uint)(1) << _2585)) & _709) == 0)) {
                      _2594 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[0].x;
                      _2595 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[1].x;
                      _2596 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[2].x;
                      _2598 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[0].y;
                      _2599 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[1].y;
                      _2600 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[2].y;
                      _2602 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[0].z;
                      _2603 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[1].z;
                      _2604 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[2].z;
                      _2606 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[0].w;
                      _2607 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[1].w;
                      _2608 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2585]._relativeWorldToLocal)[2].w;
                      _2612 = mad(_2602, _680, mad(_2598, _679, (_2594 * _678))) + _2606;
                      _2616 = mad(_2603, _680, mad(_2599, _679, (_2595 * _678))) + _2607;
                      _2620 = mad(_2604, _680, mad(_2600, _679, (_2596 * _678))) + _2608;
                      if (!or(or((abs(_2612) >= 0.5f), (abs(_2616) >= 0.5f)), (abs(_2620) >= 0.5f))) {
                        _2644 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2612 + 0.5f), 0.03125f), 0.96875f), min(max((_2616 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2620 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2585))))) * 0.0625f)), 0.0f);
                        _2650 = max(_2583, _2644.x);
                        _2651 = max(_2584, _2644.y);
                      } else {
                        _2650 = _2583;
                        _2651 = _2584;
                      }
                    } else {
                      _2650 = _2583;
                      _2651 = _2584;
                    }
                    _2652 = (int)(_2585) + (int)(1);
                    if ((uint)_2652 < (uint)16) {
                      _2583 = _2650;
                      _2584 = _2651;
                      _2585 = _2652;
                      continue;
                    } else {
                      _2655 = _2650;
                      _2656 = _2651;
                    }
                  } else {
                    _2655 = _2583;
                    _2656 = _2584;
                  }
                  break;
                  break;
                }
                _2665 = max(_2543, 1e-20f);
                _5014 = max(_2562, ((log2(max((1.0f - _2655), 0.0019607844f)) * -1.3862944f) / _2665));
                _5015 = ((log2(max((1.0f - _2656), 0.0019607844f)) * -1.3862944f) / _2665);
              }
            } else {
              _5014 = _2562;
              _5015 = _2566;
            }
          }
          _5016 = dot(float3(_1334, _1335, _1336), float3(_1452, _1453, _1454));
          _5017 = _atmosphereThickness;
          _5020 = min(max(_1455, 16.0f), (_5017 + -16.0f));
          _5028 = max(_5020, 0.0f);
          _5030 = _earthRadius;
          _5037 = (-0.0f - sqrt(((_5030 * 2.0f) + _5028) * _5028)) / (_5030 + _5028);
          if (_5016 > _5037) {
            _5060 = ((exp2(log2(saturate((_5016 - _5037) / (1.0f - _5037))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5060 = ((exp2(log2(saturate((_5037 - _5016) / (_5037 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5062 = (exp2(log2(saturate((_5020 + -16.0f) / (_5017 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _5065 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5062, _5060), 0.0f);
          _5068 = dot(float3(_1334, _1335, _1336), float3(_1448, _1449, _1450));
          if (_5068 > _5037) {
            _5091 = ((exp2(log2(saturate((_5068 - _5037) / (1.0f - _5037))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5091 = ((exp2(log2(saturate((_5037 - _5068) / (_5037 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5092 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5062, _5091), 0.0f);
          _5096 = _volumeFogScatterColor.x;
          _5097 = _volumeFogScatterColor.y;
          _5098 = _volumeFogScatterColor.z;
          _5102 = (_2486 > 0.0f);
          if (_5102) {
            _5104 = 1.0f - _2486;
            _5115 = (((_5096 + -1.0f) * _5104) + _2482);
            _5116 = (((_5097 + -1.0f) * _5104) + _2483);
            _5117 = (((_5098 + -1.0f) * _5104) + _2484);
          } else {
            _5115 = (_5096 * _2482);
            _5116 = (_5097 * _2483);
            _5117 = (_5098 * _2484);
          }
          _5118 = _2170 * saturate((1.0f - saturate(_671 / _283)) * 10.0f);
          if (_5118 > 1e-06f) {
            _5124 = max(_5118, 1e-06f);
            _5129 = ((_5118 * _2167) / _5124);
            _5130 = ((_5118 * _2168) / _5124);
            _5131 = ((_5118 * _2169) / _5124);
          } else {
            _5129 = 1.0f;
            _5130 = 1.0f;
            _5131 = 1.0f;
          }
          if (_5102) {
            _5133 = 1.0f - _2486;
            _5144 = (((_5129 + -1.0f) * _5133) + _2482);
            _5145 = (((_5130 + -1.0f) * _5133) + _2483);
            _5146 = (((_5131 + -1.0f) * _5133) + _2484);
          } else {
            _5144 = _5129;
            _5145 = _5130;
            _5146 = _5131;
          }
          _5151 = _674 * 0.5f;
          _5156 = ((_1465 + _641) * _5151) + _645;
          _5157 = ((_1466 + _640) * _5151) + _644;
          _5158 = ((_5118 + _639) * _5151) + _643;
          _5159 = ((_2493 + _638) * _5151) + _642;
          _5160 = _5159 + _5158;
          _5161 = _5065.x + _5156;
          _5165 = _rayleighScatteringColor;
          _5168 = (float)((uint)((uint)(((uint)((uint)(_5165)) >> 16) & 255)));
          _5171 = (float)((uint)((uint)(((uint)((uint)(_5165)) >> 8) & 255)));
          _5173 = (float)((uint)((uint)(_5165 & 255)));
          _5177 = _mieAerosolDensity;
          _5178 = _mieAerosolAbsorption;
          _5180 = _5177 * 2e-05f;
          _5181 = _5180 * (_5178 + 1.0f);
          _5182 = _5181 * (_5065.y + _5157);
          _5184 = _ozoneRatio;
          _5189 = _cloudScatteringCoefficient;
          _5190 = _distanceScale;
          _5191 = _5189 / _5190;
          _5192 = _5191 * (_5014 + _5160);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _5193 = (_5168 * 1.9607843e-07f) + (_5184 * SKY_OZONE_1);
          _5194 = _5193 * _5161;
          _5195 = _5192 + _5182;
          _5197 = (_5171 * 1.9607843e-07f) + (_5184 * SKY_OZONE_2);
          _5198 = _5197 * _5161;
          _5200 = (_5173 * 1.9607843e-07f) + (_5184 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _5201 = _5200 * _5161;
          _5206 = exp2((_5194 + _5195) * -1.442695f);
          _5207 = exp2((_5198 + _5195) * -1.442695f);
          _5208 = exp2((_5201 + _5195) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
          //              transmittance channels (branchless *= below; red untouched) so sunrise and
          //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
          //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
          //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
          //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
          //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
          //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
          //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
          //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
          //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
          //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
          //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
          //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
          //              curve plateaus at 0.65x G/B for thick clouds instead of going black; this
          //              probe shader passes isProbe=true, so reddening is additionally attenuated to
          //              0.25x because its output feeds the GI cubemap and full-strength reddening
          //              oversaturates indirect lighting. If any condition fails the factor is
          //              exactly 1.0 and the multiplies are bit-exact no-ops.
          // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
          float _cloudRedFactor = CloudReddeningFactor(_5192, _dawnDuskFactor, true);
          _5206 *= 1.f;               // R unchanged
          _5207 *= _cloudRedFactor;   // G attenuated
          _5208 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5221 = ((_5207 * 0.33951f) + (_5206 * 0.61312f)) + (_5208 * 0.04737f);
          _5222 = ((_5207 * 0.91636f) + (_5206 * 0.0702f)) + (_5208 * 0.01345f);
          _5223 = ((_5207 * 0.10958f) + (_5206 * 0.02062f)) + (_5208 * 0.8698f);
          _5224 = _5221 * _1466;
          _5225 = _5222 * _1466;
          _5226 = _5223 * _1466;
          _5227 = _5191 * _5190;
          _5234 = exp2(log2(1.0f - exp2((_5227 * -14.42695f) * _5118)) * 1.25f);
          _5238 = 1.0f - exp2((_5227 * -288.539f) * _2493);
          _5241 = _1465 * 1.9607843e-07f;
          _5242 = (_210 * 0.059683103f) * _5241;
          _5249 = _miePhaseConst;
          _5250 = _5249 * _5249;
          _5256 = _5250 + 1.0f;
          _5263 = (((1.0f - _5250) * 3.0f) / ((_5250 + 2.0f) * 2.0f)) * 0.07957747f;
          _5265 = _mieScatterColor.x;
          _5266 = _mieScatterColor.y;
          _5267 = _mieScatterColor.z;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the boosted phase for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG (_5437)
          //              keeps the vanilla _5256/_5263. When Dawn/Dusk Improvements is Off (or the
          //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
          //              it mirrors.
          // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_5437) still uses vanilla _5256/_5263
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _5250b = _boostedMieG * _boostedMieG;
            float _5256b = _5250b + 1.0f;
            float _5263b = (((1.0f - _5250b) * 3.0f) / ((_5250b + 2.0f) * 2.0f)) * 0.07957746833562851f;
            _5269 = (_5263b * _5180) * (_210 / exp2(log2(_5256b - (_boostedMieG * _212)) * 1.5f));
          } else {
            _5269 = (_5263 * _5180) * (_210 / exp2(log2(_5256 - (_5249 * _212)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _5276 = _5118 * 64.0f;
          _5278 = _5234 * (_5276 * _220);
          _5285 = (_2493 * 2.0f) * _238;
          _5288 = ((_5285 * _5115) * _5221) * _5238;
          _5291 = ((_5285 * _5116) * _5222) * _5238;
          _5294 = ((_5285 * _5117) * _5223) * _5238;
          _5311 = _precomputedAmbients[48].x;
          _5312 = _precomputedAmbients[48].y;
          _5313 = _precomputedAmbients[48].z;
          _5324 = (_5191 * (_5015 + _5160)) + (_5181 * _5157);
          _5333 = exp2(((_5193 * _5156) + _5324) * -1.442695f);
          _5334 = exp2(((_5197 * _5156) + _5324) * -1.442695f);
          _5335 = exp2(((_5200 * _5156) + _5324) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5335 = CloudReddeningFactor((_5191 * (_5015 + _5160)), _dawnDuskFactor, true);
          _5334 *= _rndx_cloud_red_2_5335;
          _5335 *= _rndx_cloud_red_2_5335;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5354 = _1466 * _5180;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts this ray-march step's Rayleigh in-scatter radiance with the
          //              spectral matrix instead of the vanilla RGB matrix. The Rayleigh term
          //              (transmittance x beta x phase) is per-wavelength radiance and needs the
          //              spectral-to-working conversion; the Mie term is artist colour already in
          //              display space, so SKY_VAN_DOT keeps it on the vanilla matrix. Beta stays
          //              the native packed value in both branches (only the matrix differs) and each
          //              Off arm is the complete native RGB expression.
          //              The accumulation rows carry a second Rayleigh radiance term of their own,
          //              the sun single-scatter sub-term against the cloud-attenuated transmittance
          //              triple (_5206/_5207/_5208) with the sun phase carrier _5242, and it takes
          //              the same spectral conversion. The volume-fog, cloud-density and Mie terms
          //              standing beside it carry artist colour and keep the vanilla matrix. 2.04.00
          //              gives the cloud and fog in-scatter per-channel weights (_5129.._5131,
          //              _5144.._5146); they stay inside the SKY_VAN_DOT factor as the native has them.
          _5372 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(0, _5333, _5334, _5335, _5168, _5171, _5173, _5241) + SKY_VAN_DOT(0, _5333, _5334, _5335) * ((_5265 * _5354) + (_5191 * ((_5144 * _2493) + (_5129 * _5118)))))
            : (((_5265 * _5354) + (_5168 * _5241)) + (_5191 * ((_5144 * _2493) + (_5129 * _5118)))) * (((_5334 * 0.33951f) + (_5333 * 0.61312f)) + (_5335 * 0.04737f));
          _5377 = SKY_SCATTERING
            ? ((((((_5288 + ((_5278 * _5129) * _5221)) * _5191) + SKY_RAY_INSCATTER(0, _5206, _5207, _5208, _5168, _5171, _5173, _5242)) + ((_5269 * _5224) * _5265)) + (_5372 * _1441)) * _674)
            : (((((_5288 + ((_5278 * _5129) * _5221)) * _5191) + ((_5168 * _5242) * _5221)) + ((_5269 * _5224) * _5265)) + (_5372 * _1441)) * _674;
          _5380 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(1, _5333, _5334, _5335, _5168, _5171, _5173, _5241) + SKY_VAN_DOT(1, _5333, _5334, _5335) * ((_5266 * _5354) + (_5191 * ((_5145 * _2493) + (_5130 * _5118)))))
            : (((_5266 * _5354) + (_5171 * _5241)) + (_5191 * ((_5145 * _2493) + (_5130 * _5118)))) * (((_5334 * 0.91636f) + (_5333 * 0.0702f)) + (_5335 * 0.01345f));
          _5385 = SKY_SCATTERING
            ? ((((((_5291 + ((_5278 * _5130) * _5222)) * _5191) + SKY_RAY_INSCATTER(1, _5206, _5207, _5208, _5168, _5171, _5173, _5242)) + ((_5269 * _5225) * _5266)) + (_5380 * _1442)) * _674)
            : (((((_5291 + ((_5278 * _5130) * _5222)) * _5191) + ((_5171 * _5242) * _5222)) + ((_5269 * _5225) * _5266)) + (_5380 * _1442)) * _674;
          _5388 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(2, _5333, _5334, _5335, _5168, _5171, _5173, _5241) + SKY_VAN_DOT(2, _5333, _5334, _5335) * ((_5267 * _5354) + (_5191 * ((_5146 * _2493) + (_5131 * _5118)))))
            : (((_5267 * _5354) + (_5173 * _5241)) + (_5191 * ((_5146 * _2493) + (_5131 * _5118)))) * (((_5334 * 0.10958f) + (_5333 * 0.02062f)) + (_5335 * 0.8698f));
          _5393 = SKY_SCATTERING
            ? ((((((_5294 + ((_5278 * _5131) * _5223)) * _5191) + SKY_RAY_INSCATTER(2, _5206, _5207, _5208, _5168, _5171, _5173, _5242)) + ((_5269 * _5226) * _5267)) + (_5388 * _1443)) * _674)
            : (((((_5294 + ((_5278 * _5131) * _5223)) * _5191) + ((_5173 * _5242) * _5223)) + ((_5269 * _5226) * _5267)) + (_5388 * _1443)) * _674;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _5394 = _5092.x + _5156;
          _5396 = _5181 * (_5092.y + _5157);
          _5397 = _5193 * _5394;
          _5398 = _5192 + _5396;
          _5400 = _5197 * _5394;
          _5402 = _5200 * _5394;
          _5407 = exp2((_5397 + _5398) * -1.442695f);
          _5408 = exp2((_5400 + _5398) * -1.442695f);
          _5409 = exp2((_5402 + _5398) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
          //              transmittance channels (branchless *= below; red untouched) so sunrise and
          //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
          //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
          //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
          //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
          //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
          //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
          //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
          //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
          //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
          //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
          //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
          //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
          //              curve plateaus at 0.65x G/B for thick clouds instead of going black; this
          //              probe shader passes isProbe=true, so reddening is additionally attenuated to
          //              0.25x because its output feeds the GI cubemap and full-strength reddening
          //              oversaturates indirect lighting. If any condition fails the factor is
          //              exactly 1.0 and the multiplies are bit-exact no-ops.
          // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
          float _cloudRedFactor3 = CloudReddeningFactor(_5192, _dawnDuskFactor, true);
          _5407 *= 1.f;                // R unchanged
          _5408 *= _cloudRedFactor3;   // G attenuated
          _5409 *= _cloudRedFactor3;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5426 = (_264 * 0.059683103f) * _5241;
          _5437 = (_5354 * _5263) * (_264 / exp2(log2(_5256 - (_5249 * _265)) * 1.5f));
          _5442 = _5234 * (_5276 * _272);
          _5448 = _5238 * ((_280 * 2.0f) * _2493);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second offscreen in-scatter cluster's Rayleigh radiance with
          //              the spectral matrix instead of the vanilla RGB matrix, on the same rule as
          //              the cluster above: Rayleigh radiance takes the spectral conversion, the
          //              Mie artist-colour term stays on SKY_VAN_DOT, and beta is the native packed
          //              value in both branches. Each disabled branch is the complete native RGB expression.
          _5464 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(0, _5407, _5408, _5409, _5168, _5171, _5173, _5426) + SKY_VAN_DOT(0, _5407, _5408, _5409) * ((_5191 * ((_5442 * _5129) + (_5448 * _2482))) + (_5437 * _5265)) + (_5372 * _1444)) * _674) + _651)
            : ((((((_5168 * _5426) + (_5191 * ((_5442 * _5129) + (_5448 * _2482)))) + (_5437 * _5265)) * (((_5408 * 0.33951f) + (_5407 * 0.61312f)) + (_5409 * 0.04737f))) + (_5372 * _1444)) * _674) + _651;
          _5471 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(1, _5407, _5408, _5409, _5168, _5171, _5173, _5426) + SKY_VAN_DOT(1, _5407, _5408, _5409) * ((_5191 * ((_5442 * _5130) + (_5448 * _2483))) + (_5437 * _5266)) + (_5380 * _1445)) * _674) + _650)
            : ((((((_5171 * _5426) + (_5191 * ((_5442 * _5130) + (_5448 * _2483)))) + (_5437 * _5266)) * (((_5408 * 0.91636f) + (_5407 * 0.0702f)) + (_5409 * 0.01345f))) + (_5380 * _1445)) * _674) + _650;
          _5478 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(2, _5407, _5408, _5409, _5168, _5171, _5173, _5426) + SKY_VAN_DOT(2, _5407, _5408, _5409) * ((_5191 * ((_5442 * _5131) + (_5448 * _2484))) + (_5437 * _5267)) + (_5388 * _1446)) * _674) + _649)
            : ((((((_5191 * ((_5442 * _5131) + (_5448 * _2484))) + (_5173 * _5426)) + (_5437 * _5267)) * (((_5408 * 0.10958f) + (_5407 * 0.02062f)) + (_5409 * 0.8698f))) + (_5388 * _1446)) * _674) + _649;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_5118 > 0.001f) {
            _5481 = _cloudPhaseConstFront;
            _5482 = _5481 * 0.5f;
            _5483 = _5482 * _5482;
            _5496 = (((1.0f - _5483) * 3.0f) / ((_5483 + 2.0f) * 2.0f)) * 0.07957747f;
            _5497 = (_210 / exp2(log2((1.0f - (_5481 * _200)) + _5483) * 1.5f)) * _5496;
            _5500 = _5191 * ((_5014 * 0.2f) + _5160);
            _5501 = _5500 + _5182;
            _5508 = exp2((_5194 + _5501) * -1.442695f);
            _5509 = exp2((_5198 + _5501) * -1.442695f);
            _5510 = exp2((_5201 + _5501) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
            //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
            //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
            //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
            //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
            //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
            //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
            //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
            //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
            //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
            //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
            //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
            //              curve plateaus at 0.65x G/B for thick clouds instead of going black; this
            //              probe shader passes isProbe=true, so reddening is additionally attenuated to
            //              0.25x because its output feeds the GI cubemap and full-strength reddening
            //              oversaturates indirect lighting. If any condition fails the factor is
            //              exactly 1.0 and the multiplies are bit-exact no-ops.
            // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
            float _cloudRedFactor4 = CloudReddeningFactor(_5500, _dawnDuskFactor, true);
            _5508 *= 1.f;                // R unchanged
            _5509 *= _cloudRedFactor4;   // G attenuated
            _5510 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5527 = (_674 * 51.2f) * _5118;
            _5529 = _5234 * _5191;
            _5530 = _5529 * (_5129 * _5527);
            _5534 = _5529 * (_5130 * _5527);
            _5538 = _5529 * (_5131 * _5527);
            _5551 = (_264 / exp2(log2((1.0f - (_5481 * _262)) + _5483) * 1.5f)) * _5496;
            _5552 = _5500 + _5396;
            _5559 = exp2((_5397 + _5552) * -1.442695f);
            _5560 = exp2((_5400 + _5552) * -1.442695f);
            _5561 = exp2((_5402 + _5552) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
            //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
            //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
            //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
            //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
            //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
            //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
            //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
            //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
            //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
            //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
            //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
            //              curve plateaus at 0.65x G/B for thick clouds instead of going black; this
            //              probe shader passes isProbe=true, so reddening is additionally attenuated to
            //              0.25x because its output feeds the GI cubemap and full-strength reddening
            //              oversaturates indirect lighting. If any condition fails the factor is
            //              exactly 1.0 and the multiplies are bit-exact no-ops.
            // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
            float _cloudRedFactor5 = CloudReddeningFactor(_5500, _dawnDuskFactor, true);
            _5559 *= 1.f;                // R unchanged
            _5560 *= _cloudRedFactor5;   // G attenuated
            _5561 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5587 = (((_5530 * _5497) * (((_5509 * 0.33951f) + (_5508 * 0.61312f)) + (_5510 * 0.04737f))) + _5377);
            _5588 = (((_5534 * _5497) * (((_5509 * 0.91636f) + (_5508 * 0.0702f)) + (_5510 * 0.01345f))) + _5385);
            _5589 = (((_5538 * _5497) * (((_5509 * 0.10958f) + (_5508 * 0.02062f)) + (_5510 * 0.8698f))) + _5393);
            _5590 = (((_5530 * _5551) * (((_5560 * 0.33951f) + (_5559 * 0.61312f)) + (_5561 * 0.04737f))) + _5464);
            _5591 = (((_5534 * _5551) * (((_5560 * 0.91636f) + (_5559 * 0.0702f)) + (_5561 * 0.01345f))) + _5471);
            _5592 = (((_5538 * _5551) * (((_5560 * 0.10958f) + (_5559 * 0.02062f)) + (_5561 * 0.8698f))) + _5478);
          } else {
            _5587 = _5377;
            _5588 = _5385;
            _5589 = _5393;
            _5590 = _5464;
            _5591 = _5471;
            _5592 = _5478;
          }
          _5593 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1298)))) * 0.33f)))) + _123) * _195;
          _5606 = _667;
          _5607 = select(_1293, _1295, 0);
          _5608 = _1298;
          _5609 = _5590;
          _5610 = _5591;
          _5611 = _5592;
          _5612 = (((((_5288 + (_5224 * _5180)) * _674) * _5311) + _648) + (_5587 * _5593));
          _5613 = (((((_5291 + (_5225 * _5180)) * _674) * _5312) + _647) + (_5588 * _5593));
          _5614 = (((((_5294 + (_5226 * _5180)) * _674) * _5313) + _646) + (_5589 * _5593));
          _5615 = _5156;
          _5616 = _5157;
          _5617 = _5158;
          _5618 = _5159;
          _5619 = _1465;
          _5620 = _1466;
          _5621 = _5118;
          _5622 = _2493;
          _5623 = ((int)(uint)(_1314));
          _5624 = ((int)(uint)((int)(exp2((_5160 * -1.442695f) * _5191) < 0.001f)));
        }
        _5625 = (uint)((uint)(_5608)) + (uint)(1);
        if (and(and(((uint)_5625 < (uint)64), (_5623 != 0)), (_5624 == 0))) {
          _637 = _5623;
          _638 = _5622;
          _639 = _5621;
          _640 = _5620;
          _641 = _5619;
          _642 = _5618;
          _643 = _5617;
          _644 = _5616;
          _645 = _5615;
          _646 = _5614;
          _647 = _5613;
          _648 = _5612;
          _649 = _5611;
          _650 = _5610;
          _651 = _5609;
          _652 = _5625;
          _653 = _5607;
          _654 = _5606;
          continue;
        }
        break;
        break;
      }
      _5633 = select((_5624 != 0), 1e+06f, _5617);
      _5635 = _earthRadius;
      _5637 = _cloudCirrusAltitude;
      _5638 = _5637 + _5635;
      _5642 = _150 - ((_147 - (_5638 * _5638)) * _151);
      if (!(_5642 < 0.0f)) {
        _5650 = ((sqrt(_5642) - _146) / (_144 * 2.0f));
      } else {
        _5650 = -1.0f;
      }
      _5654 = _150 - ((_147 - (_5635 * _5635)) * _151);
      if (!(_5654 < 0.0f)) {
        _5662 = ((sqrt(_5654) - _146) / (_144 * 2.0f));
      } else {
        _5662 = -1.0f;
      }
      if (and((_5650 >= 0.0f), (_5662 <= 0.0f))) {
        _5667 = _cloudCirrusScale;
        _5668 = _5667 * 5e-05f;
        _5669 = _5650 * _110;
        _5671 = _5650 * _112;
        _5672 = _5669 + _135;
        _5673 = (_5650 * _111) + _136;
        _5674 = _5671 + _137;
        _5678 = _cloudScroll.x;
        _5679 = _cloudScroll.y;
        _5682 = (_5672 * _5668) - (_5679 * 0.0003f);
        _5683 = (_5674 * _5668) - (_5678 * 0.0003f);
        _5687 = ddy_coarse(_5682) * 0.5f;
        _5688 = ddy_coarse(_5683) * 0.5f;
        _5691 = ddx_coarse(_5682) * 0.5f;
        _5692 = ddx_coarse(_5683) * 0.5f;
        _5693 = mad(-0.57735026f, _5683, _5682);
        _5694 = mad(1.1547005f, _5683, 0.0f);
        _5695 = floor(_5693);
        _5696 = floor(_5694);
        _5697 = frac(_5693);
        _5698 = frac(_5694);
        _5700 = (1.0f - _5697) - _5698;
        _5702 = select((_5700 > -0.0f), 0.0f, 1.0f);
        _5704 = (_5702 * 2.0f) + -1.0f;
        _5711 = _5702 + _5695;
        _5716 = frac(_5711 * 0.1031f);
        _5717 = frac((_5702 + _5696) * 0.103f);
        _5718 = frac(_5711 * 0.0973f);
        _5719 = _5717 + 33.33f;
        _5720 = _5718 + 33.33f;
        _5721 = _5716 + 33.33f;
        _5722 = dot(float3(_5716, _5717, _5718), float3(_5719, _5720, _5721));
        _5723 = _5722 + _5716;
        _5724 = _5722 + _5717;
        _5725 = _5722 + _5718;
        _5736 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5723 + _5724) * _5725) + _5682), (frac((_5723 + _5725) * _5724) + _5683)), float2(_5691, _5692), float2(_5687, _5688), int2(0, 0));
        _5744 = frac(((_5696 + 1.0f) - _5702) * 0.103f);
        _5746 = dot(float3(_5716, _5744, _5718), float3((_5744 + 33.33f), _5720, _5721));
        _5747 = _5746 + _5716;
        _5748 = _5746 + _5744;
        _5749 = _5746 + _5718;
        _5758 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5747 + _5748) * _5749) + _5682), (frac((_5747 + _5749) * _5748) + _5683)), float2(_5691, _5692), float2(_5687, _5688), int2(0, 0));
        _5764 = (1.0f - _5702) + _5695;
        _5767 = frac(_5764 * 0.1031f);
        _5768 = frac(_5764 * 0.0973f);
        _5771 = dot(float3(_5767, _5717, _5768), float3(_5719, (_5768 + 33.33f), (_5767 + 33.33f)));
        _5772 = _5771 + _5767;
        _5773 = _5771 + _5717;
        _5774 = _5771 + _5768;
        _5783 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5772 + _5773) * _5774) + _5682), (frac((_5772 + _5774) * _5773) + _5683)), float2(_5691, _5692), float2(_5687, _5688), int2(0, 0));
        _5797 = exp2(log2(max((-0.0f - (_5700 * _5704)), 0.0f)) * 7.0f);
        _5798 = exp2(log2(max((_5702 - (_5704 * _5698)), 0.0f)) * 7.0f);
        _5799 = exp2(log2(max((_5702 - (_5704 * _5697)), 0.0f)) * 7.0f);
        _5809 = _5797 * (((_5736.x + -1.0f) * 0.6f) + 1.0f);
        _5810 = _5798 * (((_5758.x + -1.0f) * 0.6f) + 1.0f);
        _5811 = _5799 * (((_5783.x + -1.0f) * 0.6f) + 1.0f);
        _5821 = _5797 * (((_5736.y + -1.0f) * 0.6f) + 1.0f);
        _5822 = _5798 * (((_5758.y + -1.0f) * 0.6f) + 1.0f);
        _5823 = _5799 * (((_5783.y + -1.0f) * 0.6f) + 1.0f);
        _5833 = _5797 * (((_5736.z + -1.0f) * 0.6f) + 1.0f);
        _5834 = _5798 * (((_5758.z + -1.0f) * 0.6f) + 1.0f);
        _5835 = _5799 * (((_5783.z + -1.0f) * 0.6f) + 1.0f);
        _5837 = max(dot(float3(_5809, _5810, _5811), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
        _5842 = max(dot(float3(_5821, _5822, _5823), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
        _5847 = max(dot(float3(_5833, _5834, _5835), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
        _5852 = max(dot(float3(_5797, _5798, _5799), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
        _5856 = dot(float3(_5736.x, _5758.x, _5783.x), float3((_5809 / _5837), (_5810 / _5837), (_5811 / _5837)));
        _5857 = dot(float3(_5736.y, _5758.y, _5783.y), float3((_5821 / _5842), (_5822 / _5842), (_5823 / _5842)));
        _5858 = dot(float3(_5736.z, _5758.z, _5783.z), float3((_5833 / _5847), (_5834 / _5847), (_5835 / _5847)));
        _40[0] = _5856;
        _40[1] = _5857;
        _40[2] = _5858;
        _40[3] = dot(float3(_5736.w, _5758.w, _5783.w), float3((_5797 / _5852), (_5798 / _5852), (_5799 / _5852)));
        _5864 = _cloudCirrusDensity;
        _5867 = max(0.01f, ((3.0f - _5864) * 20000.0f));
        _5871 = sqrt((_5669 * _5669) + (_5671 * _5671));
        if (!(_5871 > _5867)) {
          _5879 = (1.0f - cos((1.5707964f / _5867) * _5871));
        } else {
          _5879 = 1.0f;
        }
        _5880 = _5879 * _5864;
        _5881 = _cloudCirrusWeightR;
        _5883 = _cloudCirrusWeightG;
        _5884 = _cloudCirrusWeightB;
        _40[0] = ((_5856 * _5881) * _5880);
        _40[1] = ((_5880 * _5857) * _5883);
        _40[2] = ((_5880 * _5858) * _5884);
        _5909 = ((((sin(mad(_5683, -0.6f, (_5682 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5683, 0.8f, (_5682 * 0.6f)) * 3.03f)) + ((sin(_5682 * 1.5f) * 0.5f) * sin(_5683 * 1.5f))) * 1.6000001f) + 1.5f;
        _5912 = (int)(min(max(_5909, 0.0f), 2.0f));
        _5921 = _40[min((uint)(_5912), 3u)];
        _5924 = (((_40[min((uint)(((int)((int)(_5912) + (int)(1)) % (int)(3))), 3u)]) - _5921) * saturate(_5909 - ((float)((int)(_5912))))) + _5921;
        _5925 = _5673 + _139;
        _5926 = _5672 * _5672;
        _5928 = _5674 * _5674;
        _5929 = _5928 + _5926;
        _5931 = sqrt(_5929 + (_5925 * _5925));
        _5932 = _5672 / _5931;
        _5933 = _5925 / _5931;
        _5934 = _5674 / _5931;
        _5935 = _5931 - _5635;
        if (_5935 > 0.0f) {
          _5938 = dot(float3(_5932, _5933, _5934), float3(_110, _111, _112));
          _5940 = _sunDirection.x;
          _5941 = _sunDirection.y;
          _5942 = _sunDirection.z;
          _5945 = _atmosphereThickness;
          _5948 = min(max(_5935, 16.0f), (_5945 + -16.0f));
          _5956 = max(_5948, 0.0f);
          _5963 = (-0.0f - sqrt((_5956 + (_5635 * 2.0f)) * _5956)) / (_5956 + _5635);
          _5964 = (_5938 > _5963);
          if (_5964) {
            _5986 = ((exp2(log2(saturate((_5938 - _5963) / (1.0f - _5963))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5986 = ((exp2(log2(saturate((_5963 - _5938) / (_5963 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5988 = (exp2(log2(saturate((_5948 + -16.0f) / (_5945 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _5996 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5988, _5986, ((1.0f - exp2(-1.1541561f - (dot(float3(_5932, _5933, _5934), float3(_5940, _5941, _5942)) * 4.039546f))) * 1.0280913f)), 0.0f);
          _6001 = _moonDirection.x;
          _6002 = _moonDirection.y;
          _6003 = _moonDirection.z;
          if (_5964) {
            _6026 = ((exp2(log2(saturate((_5938 - _5963) / (1.0f - _5963))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _6026 = ((exp2(log2(saturate((_5963 - _5938) / (_5963 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _6032 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5988, _6026, ((1.0f - exp2(-1.1541561f - (dot(float3(_5932, _5933, _5934), float3(_6001, _6002, _6003)) * 4.039546f))) * 1.0280913f)), 0.0f);
          _6040 = _5996.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6041 = _5996.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6042 = _5996.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6043 = (_6032.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6044 = (_6032.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6045 = (_6032.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
        } else {
          _6040 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6041 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6042 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6043 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6044 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _6045 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
        }
        _6047 = _moonDirection.x;
        _6048 = _moonDirection.y;
        _6049 = _moonDirection.z;
        _6051 = _sunDirection.x;
        _6052 = _sunDirection.y;
        _6053 = _sunDirection.z;
        _6054 = max(_5935, 0.01f);
        _6055 = -0.0f - _6054;
        _6057 = _rayleighScaledHeight;
        _6059 = _mieScaledHeight;
        _6064 = exp2((_6055 / _6057) * 1.442695f);
        _6065 = exp2((_6055 / _6059) * 1.442695f);
        _6067 = _viewPos.x;
        _6068 = _viewPos.z;
        _6069 = _5672 - _6067;
        _6070 = _5674 - _6068;
        _6073 = (_6069 * _6069) + (_6070 * _6070);
        _6074 = sqrt(_6073);
        _6076 = _cloudAltitude;
        _6080 = max(((_6074 * _6074) + -400000.0f), 0.0f) * 1e-06f;
        _6081 = _6076 - _6080;
        _6083 = _cloudAlpha;
        _6085 = _cloudDetailScale;
        _6086 = _6085 * 0.004f;
        _6087 = _cloudDetailRatio;
        _6088 = _cloudBaseScale;
        _6089 = _6088 * 0.0004f;
        _6090 = _cloudBaseContrast;
        _6092 = _cloudThickness;
        _6093 = _5673 + _5635;
        _6100 = (((-0.0f - _5635) - _6081) + sqrt(_5929 + (_6093 * _6093))) / _6092;
        if (!or((_6100 < 0.0f), (_6100 > 1.0f))) {
          _6107 = _cloudBaseDensity;
          _6112 = _cloudSeed;
          _6114 = _time.x;
          _6115 = _cloudFlow;
          _6116 = _cloudScrollMultiplier;
          _6120 = (((_6115 * 0.001f) * _6116) * _6114) + _6112;
          _6121 = _5673 - _6081;
          _6122 = _6089 * _5672;
          _6124 = _6089 * _5674;
          _6125 = (_6089 * _6121) - _6120;
          _6126 = _6088 * -0.0019999999f;
          _6127 = _6126 * _5678;
          _6128 = _6126 * _5679;
          _6135 = _6089 * _5678;
          _6136 = _6089 * _5679;
          _6139 = (_6135 * -0.9863413f) - (_6136 * 0.3600427f);
          _6142 = (_6135 * 0.3600427f) - (_6136 * 0.9863413f);
          _6156 = 1.0f - sqrt(saturate((1.0f - _6100) * 1.4285715f));
          _6158 = saturate(_6100 * 10.0f);  // [sem: expr_sat]
          _6162 = max((_6156 * 0.5f), ((_6156 * _6156) * _6156));
          _6163 = (_6090 * 10.0f) + 1.0f;
          _6164 = (saturate((_6107 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
          _6174 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6122 * 0.7f) + 0.37f) + _6139), (_6125 + 0.29f), (((_6124 * 0.7f) + 0.71f) + _6142)), 0.0f)).x) + -0.5f) + (_6164 / _6163)) * ((_6090 * 12.857142f) + 1.2857143f)) - _6162) * _6158;
          _6181 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6127 + _6122), _6125, (_6128 + _6124)), 0.0f)).x) + -0.5f) * _6163) + _6164) - _6162) * _6158;
          if (!and((_6174 <= 0.0f), (_6181 <= 0.0f))) {
            _6186 = _6086 * _5672;
            _6188 = _6086 * _5674;
            _6189 = _6086 / _6089;
            _6194 = (_6086 * _6121) - (_6189 * _6120);
            _6203 = saturate(max((_6074 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
            _6205 = 1.884f - (_6203 * 1.413f);
            _6206 = _6205 * _6086;
            _6207 = _6206 * _5672;
            _6209 = _6206 * _5674;
            _6213 = -1.2355001f - (_6203 * 0.7065f);
            _6214 = _6135 * _6213;
            _6215 = _6136 * _6213;
            _6223 = (_6206 * _6121) - ((_6120 * 4.355f) * _6189);
            _6230 = (saturate(_6100 * 4.0f) * 0.8f) + 0.2f;
            _6231 = _6139 * 1.4285715f;
            _6232 = _6142 * 1.4285715f;
            [branch]
            if (_6174 > 0.0f) {
              _6255 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6189 * _6231) + _6186), _6194, ((_6189 * _6232) + _6188)), 0.0f)).x)) * _6230) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6214 + (_6205 * _6231)) * _6189) + _6207), _6223, (((_6215 + (_6205 * _6232)) * _6189) + _6209)), 0.0f)).x));
            } else {
              _6255 = 0.0f;
            }
            _6256 = _6255 * _6087;
            _6263 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6189 * _6127) + _6186), _6194, ((_6189 * _6128) + _6188)), 0.0f)).x)) * _6087) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6214 + (_6205 * _6127)) * _6189) + _6207), _6223, (((_6215 + (_6205 * _6128)) * _6189) + _6209)), 0.0f)).x)) * _6230;
            _6274 = ((1.0f - ((1.0f - saturate((_6181 - _6263) / (1.0f - _6263))) * (1.0f - saturate((_6174 - _6256) / (1.0f - _6256))))) * _6083);
          } else {
            _6274 = 0.0f;
          }
        } else {
          _6274 = 0.0f;
        }
        _6275 = _cloudFadeRange;
        if (_6275 > 1e-05f) {
          _6278 = _cloudNear;
          _6286 = saturate((((1.0f - _6278) * _6074) / max(1e-05f, _6275)) + _6278);  // [sem: expr_sat]
        } else {
          _6286 = 1.0f;  // [sem: expr_sat]
        }
        _6289 = _cloudDensityVolumeInfo.x;
        _6291 = select(((uint)_6289 < (uint)17), _6289, 0);
        if (!or((_494 == 0), (_6291 == 0))) {
          _6296 = _cloudDensityVolumeInfo.y;
          _6298 = ((_6296 & 32) != 0);
          _6300 = 0.0f;
          _6301 = 0;
          while(true) {
            if ((uint)_6301 < (uint)_6291) {
              if (!((((int)((uint)(1) << _6301)) & _494) == 0)) {
                _6310 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[0].x;
                _6311 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[1].x;
                _6312 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[2].x;
                _6314 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[0].y;
                _6315 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[1].y;
                _6316 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[2].y;
                _6318 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[0].z;
                _6319 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[1].z;
                _6320 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[2].z;
                _6322 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[0].w;
                _6323 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[1].w;
                _6324 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6301]._relativeWorldToLocal)[2].w;
                _6328 = mad(_6318, _5674, mad(_6314, _5673, (_6310 * _5672))) + _6322;
                _6332 = mad(_6319, _5674, mad(_6315, _5673, (_6311 * _5672))) + _6323;
                _6336 = mad(_6320, _5674, mad(_6316, _5673, (_6312 * _5672))) + _6324;
                _6338 = abs(_6332);
                _6344 = max((abs(_6328) + -0.5f), max((_6338 + -0.5f), (abs(_6336) + -0.5f)));
                if (!(_6344 >= 0.0f)) {
                  _6348 = __3__37__0__0__g_cloudDensityVolumes[_6301]._shapeParameter.y;
                  _6351 = max((saturate(_6348) * 0.5f), 0.0001f);
                  _6354 = saturate((_6351 + _6344) / _6351);  // [sem: expr_sat]
                  _6359 = 1.0f - ((_6354 * _6354) * (3.0f - (_6354 * 2.0f)));
                  if (!(_6359 <= 0.0f)) {
                    bool __defer_6361_6387 = false;
                    if (!(_6298) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6328 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6332 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6336 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6301)) << 3))), 0))).x) > 0.5f)) {
                      __defer_6361_6387 = true;
                    } else {
                      _6729 = _6300;
                    }
                    if (__defer_6361_6387) {
                      _6388 = __3__37__0__0__g_cloudDensityVolumes[_6301]._shapeParameter.x;
                      _6389 = __3__37__0__0__g_cloudDensityVolumes[_6301]._shapeParameter.z;
                      _6390 = __3__37__0__0__g_cloudDensityVolumes[_6301]._shapeParameter.w;
                      _6392 = __3__37__0__0__g_cloudDensityVolumes[_6301]._macroNoiseParameter.x;
                      _6393 = __3__37__0__0__g_cloudDensityVolumes[_6301]._macroNoiseParameter.y;
                      _6394 = __3__37__0__0__g_cloudDensityVolumes[_6301]._macroNoiseParameter.z;
                      _6395 = __3__37__0__0__g_cloudDensityVolumes[_6301]._macroNoiseParameter.w;
                      _6397 = __3__37__0__0__g_cloudDensityVolumes[_6301]._detailNoiseParameter.x;
                      _6398 = __3__37__0__0__g_cloudDensityVolumes[_6301]._detailNoiseParameter.y;
                      _6399 = __3__37__0__0__g_cloudDensityVolumes[_6301]._detailNoiseParameter.z;
                      _6400 = __3__37__0__0__g_cloudDensityVolumes[_6301]._detailNoiseParameter.w;
                      _6402 = __3__37__0__0__g_cloudDensityVolumes[_6301]._modeParameter.x;
                      _6403 = __3__37__0__0__g_cloudDensityVolumes[_6301]._modeParameter.y;
                      _6405 = __3__37__0__0__g_cloudDensityVolumes[_6301]._vortexParameter.x;
                      _6406 = __3__37__0__0__g_cloudDensityVolumes[_6301]._vortexParameter.y;
                      _6407 = __3__37__0__0__g_cloudDensityVolumes[_6301]._vortexParameter.z;
                      _6408 = __3__37__0__0__g_cloudDensityVolumes[_6301]._vortexParameter.w;
                      _6410 = __3__37__0__0__g_cloudDensityVolumes[_6301]._spiralParameter.x;
                      _6411 = __3__37__0__0__g_cloudDensityVolumes[_6301]._spiralParameter.y;
                      _6412 = __3__37__0__0__g_cloudDensityVolumes[_6301]._spiralParameter.z;
                      _6413 = __3__37__0__0__g_cloudDensityVolumes[_6301]._spiralParameter.w;
                      _6415 = __3__37__0__0__g_cloudDensityVolumes[_6301]._animationParameter.x;
                      _6416 = __3__37__0__0__g_cloudDensityVolumes[_6301]._animationParameter.y;
                      _6417 = __3__37__0__0__g_cloudDensityVolumes[_6301]._animationParameter.z;
                      _6418 = __3__37__0__0__g_cloudDensityVolumes[_6301]._animationParameter.w;
                      _6420 = __3__37__0__0__g_cloudDensityVolumes[_6301]._flowParameter.x;
                      _6421 = __3__37__0__0__g_cloudDensityVolumes[_6301]._flowParameter.y;
                      _6422 = __3__37__0__0__g_cloudDensityVolumes[_6301]._flowParameter.z;
                      _6424 = __3__37__0__0__g_cloudDensityVolumes[_6301]._tornadoParameter.x;
                      _6425 = __3__37__0__0__g_cloudDensityVolumes[_6301]._tornadoParameter.y;
                      _6426 = __3__37__0__0__g_cloudDensityVolumes[_6301]._tornadoParameter.z;
                      _6427 = __3__37__0__0__g_cloudDensityVolumes[_6301]._tornadoParameter.w;
                      bool __defer_6387_6464 = false;
                      if (_6298) {
                        __defer_6387_6464 = true;
                      } else {
                        _6433 = (max(_6393, 0.0f) * 0.5f) + (max(_6390, 0.0001f) - _6389);
                        if (_6402 == 1) {
                          _6455 = (((_6433 + 1.001f) + max(_6415, 0.0f)) + (max(_6408, 0.0f) * 0.5f));
                          _6456 = (1.0f / max(max(_6411, _6412), 0.0001f));
                        } else {
                          if (_6402 == 2) {
                            _6455 = ((_6433 + 0.001f) + max(max(_6424, _6425), 0.0001f));
                            _6456 = 0.0f;
                          } else {
                            _6455 = (_6433 + 1.001f);
                            _6456 = 1.0f;
                          }
                        }
                        _6457 = _6455 * 0.5f;
                        _6458 = _6456 * _6332;
                        if (_6457 > 0.0f) {
                          if (dot(float3(_6328, _6458, _6336), float3(_6328, _6458, _6336)) < (_6457 * _6457)) {
                            __defer_6387_6464 = true;
                          } else {
                            _6729 = _6300;
                          }
                        } else {
                          _6729 = _6300;
                        }
                      }
                      if (__defer_6387_6464) {
                        _6466 = _time.x;
                        _6471 = sqrt((_6336 * _6336) + (_6328 * _6328)) * 2.0f;
                        _6475 = saturate(1.0f - (_6471 / max(_6406, 0.0001f)));  // [sem: expr_sat]
                        _6476 = _6466 * _6418;
                        _6477 = (_6402 == 1);
                        _6478 = (_6402 == 2);
                        bool __defer_6464_6588 = false;
                        bool __defer_6464_6577 = false;
                        if (_6477) {
                          _6555 = exp2(log2(_6475) * max(_6413, 0.0001f));
                          _6557 = max(_6412, 0.0001f);
                          _6561 = _6332 / (((max(_6411, 0.0001f) - _6557) * _6555) + _6557);
                          _6568 = (((_6475 * _6475) * _6405) * ((_6471 * _6407) + _6332)) - (_6475 * _6476);
                          _6569 = sin(_6568);
                          _6570 = cos(_6568);
                          _6573 = (_6570 * _6328) - (_6569 * _6336);
                          _6576 = (_6570 * _6336) + (_6569 * _6328);
                          if (_6478) {
                            _6578 = 0.0f;
                            _6579 = 1.0f;
                            _6580 = _6555;
                            _6581 = _6475;
                            _6582 = _6573;
                            _6583 = _6561;
                            _6584 = _6576;
                            __defer_6464_6577 = true;
                          } else {
                            _6589 = _6555;
                            _6590 = _6573;
                            _6591 = _6561;
                            _6592 = _6576;
                            __defer_6464_6588 = true;
                          }
                        } else {
                          if (_6478) {
                            _6482 = saturate(_6332 + 0.5f);  // [sem: expr_sat]
                            _6488 = max(_6424, 0.0001f);
                            _6491 = ((max(_6425, 0.0001f) - _6488) * exp2(log2(_6482) * max(_6426, 0.0001f))) + _6488;
                            _6493 = atan(_6336 / _6328);
                            _6496 = (_6328 < 0.0f);
                            _6497 = (_6328 == 0.0f);
                            _6498 = (_6336 >= 0.0f);
                            _6499 = (_6336 < 0.0f);
                            _6509 = max(((float)((uint)((uint)(_6403)))), 1.0f);
                            _6510 = _6482 * _6407;
                            _6521 = _6491 * _6400;
                            _6523 = max((_6491 - _6521), 0.0f);
                            _6524 = _6471 - _6523;
                            _6525 = _6523 * (acos(min(max(cos(((((_6510 * -6.2831855f) - _6476) + select(and(_6497, _6498), 1.5707964f, select(and(_6497, _6499), -1.5707964f, select(and(_6496, _6499), (_6493 + -3.1415927f), select(and(_6496, _6498), (_6493 + 3.1415927f), _6493))))) * _6509) + _6410), -1.0f), 1.0f)) / _6509);
                            _6530 = _6471 - _6491;
                            _6539 = saturate(1.0f - (_6471 / _6491));  // [sem: expr_sat]
                            _6542 = ((_6539 + _6510) * _6405) - _6476;
                            _6543 = sin(_6542);
                            _6544 = cos(_6542);
                            _6578 = ((saturate(_6408) * (((-0.0f - _6530) - _6521) + sqrt((_6524 * _6524) + (_6525 * _6525)))) + _6530);
                            _6579 = _6491;
                            _6580 = 0.0f;
                            _6581 = _6539;
                            _6582 = ((_6544 * _6328) - (_6543 * _6336));
                            _6583 = _6332;
                            _6584 = ((_6544 * _6336) + (_6543 * _6328));
                            __defer_6464_6577 = true;
                          } else {
                            _6589 = 0.0f;
                            _6590 = _6328;
                            _6591 = _6332;
                            _6592 = _6336;
                            __defer_6464_6588 = true;
                          }
                        }
                        if (__defer_6464_6577) {
                          _6604 = _6579;
                          _6605 = _6580;
                          _6606 = _6581;
                          _6607 = _6582;
                          _6608 = _6583;
                          _6609 = _6584;
                          _6610 = max(_6578, ((_6338 * 2.0f) + -1.0f));
                        }
                        if (__defer_6464_6588) {
                          _6593 = _6590 * 2.0f;
                          _6594 = _6591 * 2.0f;
                          _6595 = _6592 * 2.0f;
                          _6604 = 1.0f;
                          _6605 = _6589;
                          _6606 = _6475;
                          _6607 = _6590;
                          _6608 = _6591;
                          _6609 = _6592;
                          _6610 = (sqrt(((_6594 * _6594) + (_6593 * _6593)) + (_6595 * _6595)) + -1.0f);
                        }
                        if (_6393 > 0.0f) {
                          _6613 = _6466 * _6416;
                          _6617 = max(_6392, 0.0001f);
                          _6635 = (_6610 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6613 * _6420) + _6394) + (_6617 * _6607)), (((_6613 * _6421) + _6395) + (_6617 * _6608)), (((_6613 * _6422) + _6399) + (_6617 * _6609))), 0.0f)).x) + -0.5f) * _6393));
                        } else {
                          _6635 = _6610;
                        }
                        if (and(_6477, (_6408 > 0.0f))) {
                          _6640 = atan(_6336 / _6328);
                          _6643 = (_6328 < 0.0f);
                          _6644 = (_6328 == 0.0f);
                          _6645 = (_6336 >= 0.0f);
                          _6646 = (_6336 < 0.0f);
                          _6668 = (_6635 - (((_6408 * 0.5f) * _6606) * cos(((((_6471 * _6407) - _6476) + select(and(_6644, _6645), 1.5707964f, select(and(_6644, _6646), -1.5707964f, select(and(_6643, _6646), (_6640 + -3.1415927f), select(and(_6643, _6645), (_6640 + 3.1415927f), _6640))))) * max(((float)((uint)((uint)(_6403)))), 1.0f)) + _6410)));
                        } else {
                          _6668 = _6635;
                        }
                        if (and(_6478, (_6427 > 0.0f))) {
                          _6676 = max(_6668, ((_6604 * _6427) - _6471));
                        } else {
                          _6676 = _6668;
                        }
                        _6678 = max(_6390, 0.0001f);
                        _6684 = saturate((((_6389 - (_6605 * _6415)) + _6676) + _6678) / (_6678 * 2.0f));  // [sem: expr_sat]
                        _6689 = 1.0f - ((_6684 * _6684) * (3.0f - (_6684 * 2.0f)));
                        if (!or((_6689 >= 1.0f), or((_6398 <= 0.0f), (_6689 <= 0.0f)))) {
                          _6696 = _6466 * _6417;
                          _6700 = max(_6397, 0.0001f);
                          _6724 = saturate(_6689 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6696 * _6420) + _6394) + (_6700 * _6607)), (((_6696 * _6421) + _6395) + (_6700 * _6608)), (((_6696 * _6422) + _6399) + (_6700 * _6609))), 0.0f)).x) * _6398) * saturate(1.0f - abs((_6689 * 2.0f) + -1.0f))));
                        } else {
                          _6724 = _6689;  // [sem: expr_sat]
                        }
                        _6729 = (((_6359 * _6388) * _6724) + _6300);
                      }
                    }
                  } else {
                    _6729 = _6300;
                  }
                } else {
                  _6729 = _6300;
                }
              } else {
                _6729 = _6300;
              }
              _6730 = (int)(_6301) + (int)(1);
              if ((uint)_6730 < (uint)16) {
                _6300 = _6729;
                _6301 = _6730;
                continue;
              } else {
                _6733 = _6729;
              }
            } else {
              _6733 = _6300;
            }
            break;
            break;
          }
          _6736 = saturate(_6733);  // [sem: _6733_sat]
        } else {
          _6736 = 0.0f;  // [sem: _6733_sat]
        }
        _6739 = _viewPos.y;
        _6740 = _5673 - _6739;
        _6743 = sqrt(_6073 + (_6740 * _6740));
        _6747 = _heightFogScale;
        _6749 = max(1e-06f, (_6747 * 0.0025f));
        _6750 = _6749 * _5678;
        _6751 = _6749 * _5679;
        _6752 = _6749 * _5672;
        _6753 = _6749 * _5673;
        _6754 = _6749 * _5674;
        _6775 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6752 * 6.393882f) - (_6750 * 1.871f)), (_6753 * 6.393882f), ((_6754 * 6.393882f) - (_6751 * 1.871f))), 0.0f);
        _6781 = _heightFogNoiseRange_reserved.x;
        _6783 = saturate(1.0f - _6781);  // [sem: expr_sat]
        _6788 = _heightFogBaseline;
        _6791 = _heightFogFalloff;
        _6796 = _heightFogDensity;
        _6800 = (((saturate(_6743 * 0.0078125f) * 2.0f) * exp2((_6791 * -0.14426951f) * max(0.001f, (_6054 - _6788)))) * ((((1.0f - _6783) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6752 * 0.5127f) - _6750), (_6753 * 0.5127f), ((_6754 * 0.5127f) - _6751)), 0.0f)).x))) * (((0.5f - _6775.x) * saturate((_6743 + -300.0f) * 0.0025f)) + _6775.x)) + _6783)) * _6796;
        _6801 = _5673 - _6076;
        _6803 = (_6801 + _6080) / _6092;
        _6806 = or((_6052 > 0.0f), (_6052 > _6048));
        _6807 = select(_6806, _6051, _6047);
        _6808 = select(_6806, _6052, _6048);
        _6809 = select(_6806, _6053, _6049);
        _6810 = (_6808 > 0.0f);
        _6819 = ((0.5f - (((float)((int)((int)((int)(uint)(_6810)) - (int)((int)(uint)((int)(_6808 < 0.0f)))))) * 0.5f)) * _6092) + _6081;
        if (_5673 < _6081) {
          _6822 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6807, _6808, _6809));
          _6828 = select((abs(_6822) < 1e-08f), 1e+08f, ((_6819 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5672, _5673, _5674))) / _6822));
          _6834 = ((_6828 * _6807) + _5672);
          _6835 = _6819;
          _6836 = ((_6828 * _6809) + _5674);
        } else {
          _6834 = _5672;
          _6835 = _5673;
          _6836 = _5674;
        }
        _6849 = _cloudScatteringCoefficient;
        _6850 = _distanceScale;
        _6851 = _6849 / _6850;
        _6856 = abs(_6808);
        _6858 = saturate(_6856 * 4.0f);  // [sem: expr_sat]
        _6860 = (_6858 * _6858) * exp2(((_6850 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6834 - _6067) * 5e-05f) + 0.5f), ((_6835 - _6076) / _6092), (((_6836 - _6068) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6851);
        _6866 = ((1.0f - _6860) * saturate((_6801 - _6092) * 0.1f)) + _6860;
        _6869 = -0.0f - _6851;
        _6870 = (log2(_6866) * 0.6931472f) / _6869;
        _6874 = (log2(max(_6866, 0.5f)) * 0.6931472f) / _6869;
        bool __branch_chain_6833;
        if (and((_6803 >= 0.0f), (_6803 <= 1.0f))) {
          _6881 = 16;
          __branch_chain_6833 = true;
        } else {
          if (_6736 > 0.001f) {
            _6881 = 8;
            __branch_chain_6833 = true;
          } else {
            _9334 = _6870;
            _9335 = _6874;
            __branch_chain_6833 = false;
          }
        }
        if (__branch_chain_6833) {
          if (saturate(_6736 + (_6286 * _6274)) > 0.001f) {
            _6885 = _cloudDensityVolumeInfo.y;
            if (or((!(_6736 > 0.001f)), ((_6881 & _6885) == 0))) {
              _6979 = (_5673 - _6081) / _6092;
              if (and(and((_6979 >= 0.0f), (_6979 <= 1.0f)), (_6856 > 0.001f))) {
                _6994 = min(300.0f, (((_6081 - _5673) + select(_6810, _6092, 0.0f)) / _6808));
              } else {
                _6994 = 300.0f;
              }
              if (!((uint)((int)((uint)((uint)(_6289)) + (uint)(-1))) > (uint)15)) {
                if ((_6885 & 1) == 0) {
                  _7199 = 0.0f;
                  _7200 = 3.4028235e+38f;
                  _7201 = ((int)((uint)((uint)(1) << (_6289 & 31)) + (uint)(-1)));
                } else {
                  _7006 = 0;
                  _7007 = 3.4028235e+38f;
                  _7008 = 0.0f;
                  _7009 = 0;
                  while(true) {
                    if ((uint)_7006 < (uint)_6289) {
                      _7014 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[0].x;
                      _7015 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[1].x;
                      _7016 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[2].x;
                      _7018 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[0].y;
                      _7019 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[1].y;
                      _7020 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[2].y;
                      _7022 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[0].z;
                      _7023 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[1].z;
                      _7024 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[2].z;
                      _7026 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[0].w;
                      _7027 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[1].w;
                      _7028 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7006]._relativeWorldToLocal)[2].w;
                      _7032 = mad(_7022, _5674, mad(_7018, _5673, (_7014 * _5672))) + _7026;
                      _7036 = mad(_7023, _5674, mad(_7019, _5673, (_7015 * _5672))) + _7027;
                      _7040 = mad(_7024, _5674, mad(_7020, _5673, (_7016 * _5672))) + _7028;
                      _7043 = mad(_7022, _6809, mad(_7018, _6808, (_7014 * _6807)));
                      _7046 = mad(_7023, _6809, mad(_7019, _6808, (_7015 * _6807)));
                      _7049 = mad(_7024, _6809, mad(_7020, _6808, (_7016 * _6807)));
                      _7050 = abs(_7043);
                      bool __defer_7011_7055 = false;
                      if (!(_7050 < 1e-06f) || !(abs(_7032) > 0.5f)) {
                        __defer_7011_7055 = true;
                      } else {
                        _7189 = _7007;
                        _7190 = _7008;
                        _7191 = _7009;
                      }
                      if (__defer_7011_7055) {
                        _7056 = abs(_7046);
                        bool __defer_7055_7061 = false;
                        if (!(_7056 < 1e-06f) || !(abs(_7036) > 0.5f)) {
                          __defer_7055_7061 = true;
                        } else {
                          _7189 = _7007;
                          _7190 = _7008;
                          _7191 = _7009;
                        }
                        if (__defer_7055_7061) {
                          _7062 = abs(_7049);
                          bool __defer_7061_7067 = false;
                          if (!(_7062 < 1e-06f) || !(abs(_7040) > 0.5f)) {
                            __defer_7061_7067 = true;
                          } else {
                            _7189 = _7007;
                            _7190 = _7008;
                            _7191 = _7009;
                          }
                          if (__defer_7061_7067) {
                            _7077 = max(_7050, 1e-06f) * select((_7043 < 0.0f), -1.0f, 1.0f);
                            _7078 = max(_7056, 1e-06f) * select((_7046 < 0.0f), -1.0f, 1.0f);
                            _7079 = max(_7062, 1e-06f) * select((_7049 < 0.0f), -1.0f, 1.0f);
                            _7083 = (-0.5f - _7032) / _7077;
                            _7084 = (-0.5f - _7036) / _7078;
                            _7085 = (-0.5f - _7040) / _7079;
                            _7089 = (0.5f - _7032) / _7077;
                            _7090 = (0.5f - _7036) / _7078;
                            _7091 = (0.5f - _7040) / _7079;
                            _7102 = max(max(max(min(_7083, _7089), min(_7084, _7090)), min(_7085, _7091)), 0.0f);
                            _7103 = min(min(min(max(_7083, _7089), max(_7084, _7090)), max(_7085, _7091)), 3.4028235e+38f);
                            if (!(_7103 < _7102)) {
                              _7107 = __3__37__0__0__g_cloudDensityVolumes[_7006]._shapeParameter.z;
                              _7108 = __3__37__0__0__g_cloudDensityVolumes[_7006]._shapeParameter.w;
                              _7110 = __3__37__0__0__g_cloudDensityVolumes[_7006]._macroNoiseParameter.y;
                              _7112 = __3__37__0__0__g_cloudDensityVolumes[_7006]._modeParameter.x;
                              _7115 = __3__37__0__0__g_cloudDensityVolumes[_7006]._tornadoParameter.x;
                              _7116 = __3__37__0__0__g_cloudDensityVolumes[_7006]._tornadoParameter.y;
                              _7121 = (max(_7110, 0.0f) * 0.5f) + (max(_7108, 0.0001f) - _7107);
                              if (_7112 == 1) {
                                _7126 = __3__37__0__0__g_cloudDensityVolumes[_7006]._animationParameter.x;
                                _7127 = __3__37__0__0__g_cloudDensityVolumes[_7006]._spiralParameter.z;
                                _7128 = __3__37__0__0__g_cloudDensityVolumes[_7006]._spiralParameter.y;
                                _7130 = __3__37__0__0__g_cloudDensityVolumes[_7006]._vortexParameter.w;
                                _7149 = (((_7121 + 1.001f) + max(_7126, 0.0f)) + (max(_7130, 0.0f) * 0.5f));
                                _7150 = (1.0f / max(max(_7128, _7127), 0.0001f));
                              } else {
                                if (_7112 == 2) {
                                  _7149 = ((_7121 + 0.001f) + max(max(_7115, _7116), 0.0001f));
                                  _7150 = 0.0f;
                                } else {
                                  _7149 = (_7121 + 1.001f);
                                  _7150 = 1.0f;
                                }
                              }
                              _7151 = _7149 * 0.5f;
                              if (!(_7151 <= 0.0f)) {
                                _7154 = _7150 * _7036;
                                _7155 = _7150 * _7046;
                                _7156 = dot(float3(_7043, _7155, _7049), float3(_7043, _7155, _7049));
                                _7159 = dot(float3(_7032, _7154, _7040), float3(_7032, _7154, _7040)) - (_7151 * _7151);
                                bool __defer_7153_7179 = false;
                                if (_7156 < 1e-12f) {
                                  _7180 = (_7159 < 0.0f);
                                  _7181 = _7102;
                                  _7182 = _7103;
                                  __defer_7153_7179 = true;
                                } else {
                                  _7164 = dot(float3(_7032, _7154, _7040), float3(_7043, _7155, _7049));
                                  _7167 = (_7164 * _7164) - (_7159 * _7156);
                                  if (!(_7167 < 0.0f)) {
                                    _7170 = sqrt(_7167);
                                    _7174 = max(_7102, (((-0.0f - _7164) - _7170) / _7156));
                                    _7177 = min(_7103, ((_7170 - _7164) / _7156));
                                    _7180 = (_7177 >= _7174);
                                    _7181 = _7174;
                                    _7182 = _7177;
                                    __defer_7153_7179 = true;
                                  } else {
                                    _7189 = _7007;
                                    _7190 = _7008;
                                    _7191 = _7009;
                                  }
                                }
                                if (__defer_7153_7179) {
                                  if (_7180) {
                                    _7189 = min(_7007, _7181);
                                    _7190 = max(_7008, _7182);
                                    _7191 = ((int)(_7009) | (int)((int)((uint)(1) << _7006)));
                                  } else {
                                    _7189 = _7007;
                                    _7190 = _7008;
                                    _7191 = _7009;
                                  }
                                }
                              } else {
                                _7189 = _7007;
                                _7190 = _7008;
                                _7191 = _7009;
                              }
                            } else {
                              _7189 = _7007;
                              _7190 = _7008;
                              _7191 = _7009;
                            }
                          }
                        }
                      }
                      _7192 = (int)(_7006) + (int)(1);
                      if ((uint)_7192 < (uint)16) {
                        _7006 = _7192;
                        _7007 = _7189;
                        _7008 = _7190;
                        _7009 = _7191;
                        continue;
                      } else {
                        _7195 = _7189;
                        _7196 = _7190;
                        _7197 = _7191;
                      }
                    } else {
                      _7195 = _7007;
                      _7196 = _7008;
                      _7197 = _7009;
                    }
                    _7199 = _7195;
                    _7200 = _7196;
                    _7201 = _7197;
                    break;
                  }
                }
              } else {
                _7199 = 3.4028235e+38f;
                _7200 = 0.0f;
                _7201 = 0;
              }
              _7202 = _6994 * 0.2f;
              _7206 = _6994 * 0.1f;
              _7213 = _climateTextureOnePixelMeter.x;
              _7214 = _climateTextureOnePixelMeter.y;
              _7226 = 0.0f;
              _7227 = _7202;
              _7228 = (_7202 * _6807);
              _7229 = (_7202 * _6808);
              _7230 = (_7202 * _6809);
              _7231 = _7206;
              _7232 = ((_7206 * _6807) + _5672);
              _7233 = ((_7206 * _6808) + _5673);
              _7234 = ((_7206 * _6809) + _5674);
              _7235 = 0;
              while(true) {
                _7239 = select(and((_7231 >= _7199), (_7231 <= _7200)), _7201, 0);
                _7240 = _7233 + _5635;
                _7244 = (_7234 * _7234) + (_7232 * _7232);
                _7248 = _earthRadius;
                _7249 = -0.0f - _7248;
                _7250 = sqrt(_7244 + (_7240 * _7240)) - _7248;
                _7252 = _viewPos.x;
                _7253 = _viewPos.z;
                _7254 = _7232 - _7252;
                _7255 = _7234 - _7253;
                _7259 = sqrt((_7254 * _7254) + (_7255 * _7255));
                _7261 = _cloudAltitude;
                _7265 = max(((_7259 * _7259) + -400000.0f), 0.0f) * 1e-06f;
                _7269 = _cloudThickness;
                _7270 = ((_7250 - _7261) + _7265) / _7269;
                _7271 = (_7239 == 0);
                bool __defer_7225_7967 = false;
                bool __defer_7225_7284 = false;
                if (!(_7271) || ((_7271) && (!(or((_7270 < 0.0f), (_7270 > 1.0f)))))) {
                  __defer_7225_7284 = true;
                } else {
                  bool __branch_chain_7276;
                  if (!and((_7231 > _7200), (_7250 > (_7269 + _7261)))) {
                    _7968 = _7226;
                    __branch_chain_7276 = true;
                  } else {
                    if (!(dot(float3(_7232, _7240, _7234), float3(_6807, _6808, _6809)) >= 0.0f)) {
                      _7968 = _7226;
                      __branch_chain_7276 = true;
                    } else {
                      _7980 = _7226;
                      __branch_chain_7276 = false;
                    }
                  }
                  if (__branch_chain_7276) {
                    __defer_7225_7967 = true;
                  }
                }
                if (__defer_7225_7284) {
                  _7285 = _7261 - _7265;
                  _7287 = _cloudAlpha;
                  _7289 = _cloudDetailScale;
                  _7290 = _7289 * 0.004f;
                  _7291 = _cloudDetailRatio;
                  _7292 = _cloudBaseScale;
                  _7293 = _7292 * 0.0004f;
                  _7294 = _cloudBaseContrast;
                  _7295 = _7248 + _7233;
                  _7301 = ((_7249 - _7285) + sqrt(_7244 + (_7295 * _7295))) / _7269;
                  if (!or((_7301 < 0.0f), (_7301 > 1.0f))) {
                    _7308 = _cloudBaseDensity;
                    _7314 = _cloudSeed;
                    _7316 = _time.x;
                    _7317 = _cloudFlow;
                    _7318 = _cloudScrollMultiplier;
                    _7322 = (((_7318 * 0.001f) * _7317) * _7316) + _7314;
                    _7323 = _7233 - _7285;
                    _7324 = _7293 * _7232;
                    _7326 = _7293 * _7234;
                    _7327 = (_7293 * _7323) - _7322;
                    _7329 = _cloudScroll.x;
                    _7330 = _cloudScroll.y;
                    _7331 = _7292 * -0.0019999999f;
                    _7332 = _7329 * _7331;
                    _7333 = _7330 * _7331;
                    _7340 = _7329 * _7293;
                    _7341 = _7330 * _7293;
                    _7344 = (_7340 * -0.9863413f) - (_7341 * 0.3600427f);
                    _7347 = (_7340 * 0.3600427f) - (_7341 * 0.9863413f);
                    _7361 = 1.0f - sqrt(saturate((1.0f - _7301) * 1.4285715f));
                    _7363 = saturate(_7301 * 10.0f);  // [sem: expr_sat]
                    _7367 = max((_7361 * 0.5f), ((_7361 * _7361) * _7361));
                    _7368 = (_7294 * 10.0f) + 1.0f;
                    _7370 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5672 / _7213) + _686) / _695), (1.0f - (((_5674 / _7214) + _687) / _696))), 0.0f))).x) + -1.55f) + (saturate((_7308 * 0.5f) + 0.175f) * 3.0f);
                    _7380 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7324 * 0.7f) + 0.37f) + _7344), (_7327 + 0.29f), (((_7326 * 0.7f) + 0.71f) + _7347)), 0.0f)).x) + -0.5f) + (_7370 / _7368)) * ((_7294 * 12.857142f) + 1.2857143f)) - _7367) * _7363;
                    _7387 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7332 + _7324), _7327, (_7333 + _7326)), 0.0f)).x) + -0.5f) * _7368) + _7370) - _7367) * _7363;
                    if (!and((_7380 <= 0.0f), (_7387 <= 0.0f))) {
                      _7392 = _7290 * _7232;
                      _7394 = _7290 * _7234;
                      _7395 = _7290 / _7293;
                      _7400 = (_7290 * _7323) - (_7395 * _7322);
                      _7409 = saturate(max((_7259 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _7411 = 1.884f - (_7409 * 1.413f);
                      _7412 = _7411 * _7290;
                      _7413 = _7412 * _7232;
                      _7415 = _7412 * _7234;
                      _7419 = -1.2355001f - (_7409 * 0.7065f);
                      _7420 = _7340 * _7419;
                      _7421 = _7341 * _7419;
                      _7429 = (_7412 * _7323) - ((_7322 * 4.355f) * _7395);
                      _7437 = (saturate(_7301 * 4.0f) * 0.8f) + 0.2f;
                      _7438 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7420 + (_7411 * _7332)) * _7395) + _7413), _7429, (((_7421 + (_7411 * _7333)) * _7395) + _7415)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7395 * _7332) + _7392), _7400, ((_7395 * _7333) + _7394)), 0.0f)).x))) * _7437;
                      _7439 = _7344 * 1.4285715f;
                      _7440 = _7347 * 1.4285715f;
                      [branch]
                      if (_7380 > 0.0f) {
                        _7463 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7395 * _7439) + _7392), _7400, ((_7395 * _7440) + _7394)), 0.0f)).x)) * _7437) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7420 + (_7411 * _7439)) * _7395) + _7413), _7429, (((_7421 + (_7411 * _7440)) * _7395) + _7415)), 0.0f)).x));
                      } else {
                        _7463 = 0.0f;
                      }
                      _7466 = ((_7409 * 0.4f) + 0.1f) * _7291;
                      _7467 = _7463 * _7466;
                      _7472 = _7438 * _7466;
                      _7477 = _7463 * _7291;
                      _7482 = _7438 * _7291;
                      _7498 = ((1.0f - ((1.0f - saturate((_7387 - _7472) / (1.0f - _7472))) * (1.0f - saturate((_7380 - _7467) / (1.0f - _7467))))) * _7287);
                      _7499 = ((1.0f - ((1.0f - saturate((_7387 - _7482) / (1.0f - _7482))) * (1.0f - saturate((_7380 - _7477) / (1.0f - _7477))))) * _7287);
                    } else {
                      _7498 = 0.0f;
                      _7499 = 0.0f;
                    }
                  } else {
                    _7498 = 0.0f;
                    _7499 = 0.0f;
                  }
                  _7501 = _cloudDensityVolumeInfo.x;
                  _7503 = select(((uint)_7501 < (uint)17), _7501, 0);
                  if (!or(_7271, (_7503 == 0))) {
                    _7507 = _cloudDensityVolumeInfo.y;
                    _7509 = ((_7507 & 32) != 0);
                    _7511 = 0.0f;
                    _7512 = 0;
                    while(true) {
                      if ((uint)_7512 < (uint)_7503) {
                        if (!((((int)((uint)(1) << _7512)) & _7239) == 0)) {
                          _7521 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[0].x;
                          _7522 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[1].x;
                          _7523 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[2].x;
                          _7525 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[0].y;
                          _7526 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[1].y;
                          _7527 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[2].y;
                          _7529 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[0].z;
                          _7530 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[1].z;
                          _7531 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[2].z;
                          _7533 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[0].w;
                          _7534 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[1].w;
                          _7535 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7512]._relativeWorldToLocal)[2].w;
                          _7539 = mad(_7529, _7234, mad(_7525, _7233, (_7521 * _7232))) + _7533;
                          _7543 = mad(_7530, _7234, mad(_7526, _7233, (_7522 * _7232))) + _7534;
                          _7547 = mad(_7531, _7234, mad(_7527, _7233, (_7523 * _7232))) + _7535;
                          _7549 = abs(_7543);
                          _7555 = max((abs(_7539) + -0.5f), max((_7549 + -0.5f), (abs(_7547) + -0.5f)));
                          if (!(_7555 >= 0.0f)) {
                            _7559 = __3__37__0__0__g_cloudDensityVolumes[_7512]._shapeParameter.y;
                            _7562 = max((saturate(_7559) * 0.5f), 0.0001f);
                            _7565 = saturate((_7562 + _7555) / _7562);  // [sem: expr_sat]
                            _7570 = 1.0f - ((_7565 * _7565) * (3.0f - (_7565 * 2.0f)));
                            if (!(_7570 <= 0.0f)) {
                              bool __defer_7572_7598 = false;
                              if (!(_7509) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7539 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7543 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7547 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7512)) << 3))), 0))).x) > 0.5f)) {
                                __defer_7572_7598 = true;
                              } else {
                                _7941 = _7511;
                              }
                              if (__defer_7572_7598) {
                                _7599 = __3__37__0__0__g_cloudDensityVolumes[_7512]._shapeParameter.x;
                                _7600 = __3__37__0__0__g_cloudDensityVolumes[_7512]._shapeParameter.z;
                                _7601 = __3__37__0__0__g_cloudDensityVolumes[_7512]._shapeParameter.w;
                                _7603 = __3__37__0__0__g_cloudDensityVolumes[_7512]._macroNoiseParameter.x;
                                _7604 = __3__37__0__0__g_cloudDensityVolumes[_7512]._macroNoiseParameter.y;
                                _7605 = __3__37__0__0__g_cloudDensityVolumes[_7512]._macroNoiseParameter.z;
                                _7606 = __3__37__0__0__g_cloudDensityVolumes[_7512]._macroNoiseParameter.w;
                                _7608 = __3__37__0__0__g_cloudDensityVolumes[_7512]._detailNoiseParameter.x;
                                _7609 = __3__37__0__0__g_cloudDensityVolumes[_7512]._detailNoiseParameter.y;
                                _7610 = __3__37__0__0__g_cloudDensityVolumes[_7512]._detailNoiseParameter.z;
                                _7611 = __3__37__0__0__g_cloudDensityVolumes[_7512]._detailNoiseParameter.w;
                                _7613 = __3__37__0__0__g_cloudDensityVolumes[_7512]._modeParameter.x;
                                _7614 = __3__37__0__0__g_cloudDensityVolumes[_7512]._modeParameter.y;
                                _7616 = __3__37__0__0__g_cloudDensityVolumes[_7512]._vortexParameter.x;
                                _7617 = __3__37__0__0__g_cloudDensityVolumes[_7512]._vortexParameter.y;
                                _7618 = __3__37__0__0__g_cloudDensityVolumes[_7512]._vortexParameter.z;
                                _7619 = __3__37__0__0__g_cloudDensityVolumes[_7512]._vortexParameter.w;
                                _7621 = __3__37__0__0__g_cloudDensityVolumes[_7512]._spiralParameter.x;
                                _7622 = __3__37__0__0__g_cloudDensityVolumes[_7512]._spiralParameter.y;
                                _7623 = __3__37__0__0__g_cloudDensityVolumes[_7512]._spiralParameter.z;
                                _7624 = __3__37__0__0__g_cloudDensityVolumes[_7512]._spiralParameter.w;
                                _7626 = __3__37__0__0__g_cloudDensityVolumes[_7512]._animationParameter.x;
                                _7627 = __3__37__0__0__g_cloudDensityVolumes[_7512]._animationParameter.y;
                                _7628 = __3__37__0__0__g_cloudDensityVolumes[_7512]._animationParameter.z;
                                _7629 = __3__37__0__0__g_cloudDensityVolumes[_7512]._animationParameter.w;
                                _7631 = __3__37__0__0__g_cloudDensityVolumes[_7512]._flowParameter.x;
                                _7632 = __3__37__0__0__g_cloudDensityVolumes[_7512]._flowParameter.y;
                                _7633 = __3__37__0__0__g_cloudDensityVolumes[_7512]._flowParameter.z;
                                _7635 = __3__37__0__0__g_cloudDensityVolumes[_7512]._tornadoParameter.x;
                                _7636 = __3__37__0__0__g_cloudDensityVolumes[_7512]._tornadoParameter.y;
                                _7637 = __3__37__0__0__g_cloudDensityVolumes[_7512]._tornadoParameter.z;
                                _7638 = __3__37__0__0__g_cloudDensityVolumes[_7512]._tornadoParameter.w;
                                bool __defer_7598_7675 = false;
                                if (_7509) {
                                  __defer_7598_7675 = true;
                                } else {
                                  _7644 = (max(_7604, 0.0f) * 0.5f) + (max(_7601, 0.0001f) - _7600);
                                  if (_7613 == 1) {
                                    _7666 = (((_7644 + 1.001f) + max(_7626, 0.0f)) + (max(_7619, 0.0f) * 0.5f));
                                    _7667 = (1.0f / max(max(_7622, _7623), 0.0001f));
                                  } else {
                                    if (_7613 == 2) {
                                      _7666 = ((_7644 + 0.001f) + max(max(_7635, _7636), 0.0001f));
                                      _7667 = 0.0f;
                                    } else {
                                      _7666 = (_7644 + 1.001f);
                                      _7667 = 1.0f;
                                    }
                                  }
                                  _7668 = _7666 * 0.5f;
                                  _7669 = _7667 * _7543;
                                  if (_7668 > 0.0f) {
                                    if (dot(float3(_7539, _7669, _7547), float3(_7539, _7669, _7547)) < (_7668 * _7668)) {
                                      __defer_7598_7675 = true;
                                    } else {
                                      _7941 = _7511;
                                    }
                                  } else {
                                    _7941 = _7511;
                                  }
                                }
                                if (__defer_7598_7675) {
                                  _7677 = _time.x;
                                  _7682 = sqrt((_7547 * _7547) + (_7539 * _7539)) * 2.0f;
                                  _7686 = saturate(1.0f - (_7682 / max(_7617, 0.0001f)));  // [sem: expr_sat]
                                  _7687 = _7677 * _7629;
                                  _7688 = (_7613 == 1);
                                  _7689 = (_7613 == 2);
                                  bool __defer_7675_7799 = false;
                                  bool __defer_7675_7788 = false;
                                  if (_7688) {
                                    _7766 = exp2(log2(_7686) * max(_7624, 0.0001f));
                                    _7768 = max(_7623, 0.0001f);
                                    _7772 = _7543 / (((max(_7622, 0.0001f) - _7768) * _7766) + _7768);
                                    _7779 = (((_7686 * _7686) * _7616) * ((_7682 * _7618) + _7543)) - (_7686 * _7687);
                                    _7780 = sin(_7779);
                                    _7781 = cos(_7779);
                                    _7784 = (_7781 * _7539) - (_7780 * _7547);
                                    _7787 = (_7781 * _7547) + (_7780 * _7539);
                                    if (_7689) {
                                      _7789 = 0.0f;
                                      _7790 = 1.0f;
                                      _7791 = _7766;
                                      _7792 = _7686;
                                      _7793 = _7784;
                                      _7794 = _7772;
                                      _7795 = _7787;
                                      __defer_7675_7788 = true;
                                    } else {
                                      _7800 = _7766;
                                      _7801 = _7784;
                                      _7802 = _7772;
                                      _7803 = _7787;
                                      __defer_7675_7799 = true;
                                    }
                                  } else {
                                    if (_7689) {
                                      _7693 = saturate(_7543 + 0.5f);  // [sem: expr_sat]
                                      _7699 = max(_7635, 0.0001f);
                                      _7702 = ((max(_7636, 0.0001f) - _7699) * exp2(log2(_7693) * max(_7637, 0.0001f))) + _7699;
                                      _7704 = atan(_7547 / _7539);
                                      _7707 = (_7539 < 0.0f);
                                      _7708 = (_7539 == 0.0f);
                                      _7709 = (_7547 >= 0.0f);
                                      _7710 = (_7547 < 0.0f);
                                      _7720 = max(((float)((uint)((uint)(_7614)))), 1.0f);
                                      _7721 = _7693 * _7618;
                                      _7732 = _7702 * _7611;
                                      _7734 = max((_7702 - _7732), 0.0f);
                                      _7735 = _7682 - _7734;
                                      _7736 = _7734 * (acos(min(max(cos(((((_7721 * -6.2831855f) - _7687) + select(and(_7708, _7709), 1.5707964f, select(and(_7708, _7710), -1.5707964f, select(and(_7707, _7710), (_7704 + -3.1415927f), select(and(_7707, _7709), (_7704 + 3.1415927f), _7704))))) * _7720) + _7621), -1.0f), 1.0f)) / _7720);
                                      _7741 = _7682 - _7702;
                                      _7750 = saturate(1.0f - (_7682 / _7702));  // [sem: expr_sat]
                                      _7753 = ((_7750 + _7721) * _7616) - _7687;
                                      _7754 = sin(_7753);
                                      _7755 = cos(_7753);
                                      _7789 = ((saturate(_7619) * (((-0.0f - _7741) - _7732) + sqrt((_7735 * _7735) + (_7736 * _7736)))) + _7741);
                                      _7790 = _7702;
                                      _7791 = 0.0f;
                                      _7792 = _7750;
                                      _7793 = ((_7755 * _7539) - (_7754 * _7547));
                                      _7794 = _7543;
                                      _7795 = ((_7755 * _7547) + (_7754 * _7539));
                                      __defer_7675_7788 = true;
                                    } else {
                                      _7800 = 0.0f;
                                      _7801 = _7539;
                                      _7802 = _7543;
                                      _7803 = _7547;
                                      __defer_7675_7799 = true;
                                    }
                                  }
                                  if (__defer_7675_7788) {
                                    _7815 = _7790;
                                    _7816 = _7791;
                                    _7817 = _7792;
                                    _7818 = _7793;
                                    _7819 = _7794;
                                    _7820 = _7795;
                                    _7821 = max(_7789, ((_7549 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_7675_7799) {
                                    _7804 = _7801 * 2.0f;
                                    _7805 = _7802 * 2.0f;
                                    _7806 = _7803 * 2.0f;
                                    _7815 = 1.0f;
                                    _7816 = _7800;
                                    _7817 = _7686;
                                    _7818 = _7801;
                                    _7819 = _7802;
                                    _7820 = _7803;
                                    _7821 = (sqrt(((_7805 * _7805) + (_7804 * _7804)) + (_7806 * _7806)) + -1.0f);
                                  }
                                  if (_7604 > 0.0f) {
                                    _7824 = _7677 * _7627;
                                    _7828 = max(_7603, 0.0001f);
                                    _7846 = (_7821 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7824 * _7631) + _7605) + (_7828 * _7818)), (((_7824 * _7632) + _7606) + (_7828 * _7819)), (((_7824 * _7633) + _7610) + (_7828 * _7820))), 0.0f)).x) + -0.5f) * _7604));
                                  } else {
                                    _7846 = _7821;
                                  }
                                  if (and(_7688, (_7619 > 0.0f))) {
                                    _7851 = atan(_7547 / _7539);
                                    _7854 = (_7539 < 0.0f);
                                    _7855 = (_7539 == 0.0f);
                                    _7856 = (_7547 >= 0.0f);
                                    _7857 = (_7547 < 0.0f);
                                    _7879 = (_7846 - (((_7619 * 0.5f) * _7817) * cos(((((_7682 * _7618) - _7687) + select(and(_7855, _7856), 1.5707964f, select(and(_7855, _7857), -1.5707964f, select(and(_7854, _7857), (_7851 + -3.1415927f), select(and(_7854, _7856), (_7851 + 3.1415927f), _7851))))) * max(((float)((uint)((uint)(_7614)))), 1.0f)) + _7621)));
                                  } else {
                                    _7879 = _7846;
                                  }
                                  if (and(_7689, (_7638 > 0.0f))) {
                                    _7887 = max(_7879, ((_7815 * _7638) - _7682));
                                  } else {
                                    _7887 = _7879;
                                  }
                                  _7889 = max(_7601, 0.0001f);
                                  _7895 = saturate((((_7600 - (_7816 * _7626)) + _7887) + _7889) / (_7889 * 2.0f));  // [sem: expr_sat]
                                  _7900 = 1.0f - ((_7895 * _7895) * (3.0f - (_7895 * 2.0f)));
                                  if (!or((_7900 >= 1.0f), or(or(((_6885 & 2) != 0), (_7609 <= 0.0f)), (_7900 <= 0.0f)))) {
                                    _7908 = _7677 * _7628;
                                    _7912 = max(_7608, 0.0001f);
                                    _7936 = saturate(_7900 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7908 * _7631) + _7605) + (_7912 * _7818)), (((_7908 * _7632) + _7606) + (_7912 * _7819)), (((_7908 * _7633) + _7610) + (_7912 * _7820))), 0.0f)).x) * _7609) * saturate(1.0f - abs((_7900 * 2.0f) + -1.0f))));
                                  } else {
                                    _7936 = _7900;  // [sem: expr_sat]
                                  }
                                  _7941 = (((_7570 * _7599) * _7936) + _7511);
                                }
                              }
                            } else {
                              _7941 = _7511;
                            }
                          } else {
                            _7941 = _7511;
                          }
                        } else {
                          _7941 = _7511;
                        }
                        _7942 = (int)(_7512) + (int)(1);
                        if ((uint)_7942 < (uint)16) {
                          _7511 = _7941;
                          _7512 = _7942;
                          continue;
                        } else {
                          _7945 = _7941;
                        }
                      } else {
                        _7945 = _7511;
                      }
                      break;
                      break;
                    }
                    _7948 = saturate(_7945);  // [sem: _7945_sat]
                  } else {
                    _7948 = 0.0f;  // [sem: _7945_sat]
                  }
                  _7950 = saturate(_7948 + _7498);  // [sem: expr_sat]
                  _7954 = _distanceScale;
                  _7955 = _cloudScatteringCoefficient;
                  _7968 = ((((exp2((((_7226 * -0.0072134747f) * _7227) * _7954) * (_7955 / _7954)) * (saturate(_7948 + _7499) - _7950)) + _7950) * _7227) + _7226);
                  __defer_7225_7967 = true;
                }
                if (__defer_7225_7967) {
                  _7969 = _7231 + _7227;
                  _7970 = _7232 + _7228;
                  _7971 = _7233 + _7229;
                  _7972 = _7234 + _7230;
                  _7973 = _7227 * 1.3f;
                  _7974 = _7228 * 1.3f;
                  _7975 = _7229 * 1.3f;
                  _7976 = _7230 * 1.3f;
                  _7977 = (int)(_7235) + (int)(1);
                  if ((uint)_7977 < (uint)6) {
                    _7226 = _7968;
                    _7227 = _7973;
                    _7228 = _7974;
                    _7229 = _7975;
                    _7230 = _7976;
                    _7231 = _7969;
                    _7232 = _7970;
                    _7233 = _7971;
                    _7234 = _7972;
                    _7235 = _7977;
                    continue;
                  } else {
                    _7980 = _7968;
                  }
                }
                break;
                break;
              }
              _7982 = _distanceScale;
              _7986 = _cloudDensityVolumeInfo.y;
              _7990 = _climateTextureOnePixelMeter.x;
              _7991 = _climateTextureOnePixelMeter.y;
              _7999 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5672 / _7990) + _686) / _695), (1.0f - (((_5674 / _7991) + _687) / _696))), 0.0f);
              _8003 = select(((_7986 & 4) != 0), 1, (((uint)((uint)(_7986)) >> 1) & 1));
              _8004 = _5672 + 50.0f;
              _8005 = _5673 + 200.0f;
              _8006 = _8004 - _7252;
              _8007 = _5674 - _7253;
              _8011 = sqrt((_8006 * _8006) + (_8007 * _8007));
              _8016 = _7261 - (max(((_8011 * _8011) + -400000.0f), 0.0f) * 1e-06f);
              _8018 = _cloudAlpha;
              _8020 = _cloudDetailScale;
              _8021 = _8020 * 0.004f;
              _8022 = _cloudDetailRatio;
              _8023 = _cloudBaseScale;
              _8024 = _8023 * 0.0004f;
              _8025 = _cloudBaseContrast;
              _8026 = _8025 * 10.0f;
              _8027 = _7248 + _8005;
              _8029 = _8027 * _8027;
              _8035 = ((_7249 - _8016) + sqrt(((_8004 * _8004) + _5928) + _8029)) / _7269;
              if (!or((_8035 < 0.0f), (_8035 > 1.0f))) {
                _8041 = _cloudBaseDensity;
                _8047 = _cloudSeed;
                _8049 = _time.x;
                _8050 = _cloudFlow;
                _8051 = _cloudScrollMultiplier;
                _8055 = (((_8051 * 0.001f) * _8050) * _8049) + _8047;
                _8056 = _8005 - _8016;
                _8057 = _8024 * _8004;
                _8059 = _8024 * _5674;
                _8060 = (_8024 * _8056) - _8055;
                _8061 = _cloudScroll.x;
                _8062 = _cloudScroll.y;
                _8063 = _8023 * -0.0019999999f;
                _8064 = _8063 * _8061;
                _8065 = _8063 * _8062;
                _8072 = _8024 * _8061;
                _8073 = _8024 * _8062;
                _8076 = (_8072 * -0.9863413f) - (_8073 * 0.3600427f);
                _8079 = (_8072 * 0.3600427f) - (_8073 * 0.9863413f);
                _8093 = 1.0f - sqrt(saturate((1.0f - _8035) * 1.4285715f));
                _8095 = saturate(_8035 * 10.0f);  // [sem: expr_sat]
                _8099 = max((_8093 * 0.5f), ((_8093 * _8093) * _8093));
                _8100 = _8026 + 1.0f;
                _8102 = (_7999.x + -1.55f) + (saturate((_8041 * 0.5f) + 0.175f) * 3.0f);
                _8112 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8057 * 0.7f) + 0.37f) + _8076), (_8060 + 0.29f), (((_8059 * 0.7f) + 0.71f) + _8079)), 0.0f)).x) + -0.5f) + (_8102 / _8100)) * ((_8025 * 12.857142f) + 1.2857143f)) - _8099) * _8095;
                _8119 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8064 + _8057), _8060, (_8065 + _8059)), 0.0f)).x) + -0.5f) * _8100) + _8102) - _8099) * _8095;
                if (!and((_8112 <= 0.0f), (_8119 <= 0.0f))) {
                  _8124 = _8021 * _8004;
                  _8126 = _8021 * _5674;
                  _8127 = _8021 / _8024;
                  _8132 = (_8021 * _8056) - (_8127 * _8055);
                  _8141 = saturate(max((_8011 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _8143 = 1.884f - (_8141 * 1.413f);
                  _8144 = _8143 * _8021;
                  _8145 = _8144 * _8004;
                  _8147 = _8144 * _5674;
                  _8151 = -1.2355001f - (_8141 * 0.7065f);
                  _8152 = _8072 * _8151;
                  _8153 = _8073 * _8151;
                  _8161 = (_8144 * _8056) - ((_8055 * 4.355f) * _8127);
                  _8168 = (saturate(_8035 * 4.0f) * 0.8f) + 0.2f;
                  _8169 = _8076 * 1.4285715f;
                  _8170 = _8079 * 1.4285715f;
                  [branch]
                  if (_8112 > 0.0f) {
                    _8193 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8127 * _8169) + _8124), _8132, ((_8127 * _8170) + _8126)), 0.0f)).x)) * _8168) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8152 + (_8143 * _8169)) * _8127) + _8145), _8161, (((_8153 + (_8143 * _8170)) * _8127) + _8147)), 0.0f)).x));
                  } else {
                    _8193 = 0.0f;
                  }
                  _8196 = ((_8141 * 0.4f) + 0.1f) * _8022;
                  _8197 = _8193 * _8196;
                  _8204 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8152 + (_8143 * _8064)) * _8127) + _8145), _8161, (((_8153 + (_8143 * _8065)) * _8127) + _8147)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8127 * _8064) + _8124), _8132, ((_8127 * _8065) + _8126)), 0.0f)).x))) * _8196) * _8168;
                  _8215 = ((1.0f - ((1.0f - saturate((_8119 - _8204) / (1.0f - _8204))) * (1.0f - saturate((_8112 - _8197) / (1.0f - _8197))))) * _8018);
                } else {
                  _8215 = 0.0f;
                }
              } else {
                _8215 = 0.0f;
              }
              _8216 = _cloudFadeRange;
              _8217 = (_8216 > 1e-05f);
              if (_8217) {
                _8219 = _cloudNear;
                _8227 = saturate(((_8011 * (1.0f - _8219)) / max(1e-05f, _8216)) + _8219);  // [sem: expr_sat]
              } else {
                _8227 = 1.0f;  // [sem: expr_sat]
              }
              _8229 = _cloudDensityVolumeInfo.x;
              _8231 = ((uint)((int)((uint)((uint)(_8229)) + (uint)(-1))) > (uint)15);
              if (!_8231) {
                _8234 = ((_7986 & 32) != 0);
                _8236 = 0.0f;
                _8237 = 0;
                while(true) {
                  if ((uint)_8237 < (uint)_8229) {
                    if (!((uint)(_8237 & 16) > (uint)15)) {
                      _8245 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[0].x;
                      _8246 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[1].x;
                      _8247 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[2].x;
                      _8249 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[0].y;
                      _8250 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[1].y;
                      _8251 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[2].y;
                      _8253 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[0].z;
                      _8254 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[1].z;
                      _8255 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[2].z;
                      _8257 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[0].w;
                      _8258 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[1].w;
                      _8259 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8237]._relativeWorldToLocal)[2].w;
                      _8263 = mad(_8253, _5674, mad(_8249, _8005, (_8245 * _8004))) + _8257;
                      _8267 = mad(_8254, _5674, mad(_8250, _8005, (_8246 * _8004))) + _8258;
                      _8271 = mad(_8255, _5674, mad(_8251, _8005, (_8247 * _8004))) + _8259;
                      _8273 = abs(_8267);
                      _8279 = max((abs(_8263) + -0.5f), max((_8273 + -0.5f), (abs(_8271) + -0.5f)));
                      if (!(_8279 >= 0.0f)) {
                        _8283 = __3__37__0__0__g_cloudDensityVolumes[_8237]._shapeParameter.y;
                        _8286 = max((saturate(_8283) * 0.5f), 0.0001f);
                        _8289 = saturate((_8286 + _8279) / _8286);  // [sem: expr_sat]
                        _8294 = 1.0f - ((_8289 * _8289) * (3.0f - (_8289 * 2.0f)));
                        if (!(_8294 <= 0.0f)) {
                          bool __defer_8296_8322 = false;
                          if (!(_8234) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8263 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8267 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8271 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8237)) << 3))), 0))).x) > 0.5f)) {
                            __defer_8296_8322 = true;
                          } else {
                            _8666 = _8236;
                          }
                          if (__defer_8296_8322) {
                            _8323 = __3__37__0__0__g_cloudDensityVolumes[_8237]._shapeParameter.x;
                            _8324 = __3__37__0__0__g_cloudDensityVolumes[_8237]._shapeParameter.z;
                            _8325 = __3__37__0__0__g_cloudDensityVolumes[_8237]._shapeParameter.w;
                            _8327 = __3__37__0__0__g_cloudDensityVolumes[_8237]._macroNoiseParameter.x;
                            _8328 = __3__37__0__0__g_cloudDensityVolumes[_8237]._macroNoiseParameter.y;
                            _8329 = __3__37__0__0__g_cloudDensityVolumes[_8237]._macroNoiseParameter.z;
                            _8330 = __3__37__0__0__g_cloudDensityVolumes[_8237]._macroNoiseParameter.w;
                            _8332 = __3__37__0__0__g_cloudDensityVolumes[_8237]._detailNoiseParameter.x;
                            _8333 = __3__37__0__0__g_cloudDensityVolumes[_8237]._detailNoiseParameter.y;
                            _8334 = __3__37__0__0__g_cloudDensityVolumes[_8237]._detailNoiseParameter.z;
                            _8335 = __3__37__0__0__g_cloudDensityVolumes[_8237]._detailNoiseParameter.w;
                            _8337 = __3__37__0__0__g_cloudDensityVolumes[_8237]._modeParameter.x;
                            _8338 = __3__37__0__0__g_cloudDensityVolumes[_8237]._modeParameter.y;
                            _8340 = __3__37__0__0__g_cloudDensityVolumes[_8237]._vortexParameter.x;
                            _8341 = __3__37__0__0__g_cloudDensityVolumes[_8237]._vortexParameter.y;
                            _8342 = __3__37__0__0__g_cloudDensityVolumes[_8237]._vortexParameter.z;
                            _8343 = __3__37__0__0__g_cloudDensityVolumes[_8237]._vortexParameter.w;
                            _8345 = __3__37__0__0__g_cloudDensityVolumes[_8237]._spiralParameter.x;
                            _8346 = __3__37__0__0__g_cloudDensityVolumes[_8237]._spiralParameter.y;
                            _8347 = __3__37__0__0__g_cloudDensityVolumes[_8237]._spiralParameter.z;
                            _8348 = __3__37__0__0__g_cloudDensityVolumes[_8237]._spiralParameter.w;
                            _8350 = __3__37__0__0__g_cloudDensityVolumes[_8237]._animationParameter.x;
                            _8351 = __3__37__0__0__g_cloudDensityVolumes[_8237]._animationParameter.y;
                            _8352 = __3__37__0__0__g_cloudDensityVolumes[_8237]._animationParameter.z;
                            _8353 = __3__37__0__0__g_cloudDensityVolumes[_8237]._animationParameter.w;
                            _8355 = __3__37__0__0__g_cloudDensityVolumes[_8237]._flowParameter.x;
                            _8356 = __3__37__0__0__g_cloudDensityVolumes[_8237]._flowParameter.y;
                            _8357 = __3__37__0__0__g_cloudDensityVolumes[_8237]._flowParameter.z;
                            _8359 = __3__37__0__0__g_cloudDensityVolumes[_8237]._tornadoParameter.x;
                            _8360 = __3__37__0__0__g_cloudDensityVolumes[_8237]._tornadoParameter.y;
                            _8361 = __3__37__0__0__g_cloudDensityVolumes[_8237]._tornadoParameter.z;
                            _8362 = __3__37__0__0__g_cloudDensityVolumes[_8237]._tornadoParameter.w;
                            bool __defer_8322_8399 = false;
                            if (_8234) {
                              __defer_8322_8399 = true;
                            } else {
                              _8368 = (max(_8328, 0.0f) * 0.5f) + (max(_8325, 0.0001f) - _8324);
                              if (_8337 == 1) {
                                _8390 = (((_8368 + 1.001f) + max(_8350, 0.0f)) + (max(_8343, 0.0f) * 0.5f));
                                _8391 = (1.0f / max(max(_8346, _8347), 0.0001f));
                              } else {
                                if (_8337 == 2) {
                                  _8390 = ((_8368 + 0.001f) + max(max(_8359, _8360), 0.0001f));
                                  _8391 = 0.0f;
                                } else {
                                  _8390 = (_8368 + 1.001f);
                                  _8391 = 1.0f;
                                }
                              }
                              _8392 = _8390 * 0.5f;
                              _8393 = _8391 * _8267;
                              if (_8392 > 0.0f) {
                                if (dot(float3(_8263, _8393, _8271), float3(_8263, _8393, _8271)) < (_8392 * _8392)) {
                                  __defer_8322_8399 = true;
                                } else {
                                  _8666 = _8236;
                                }
                              } else {
                                _8666 = _8236;
                              }
                            }
                            if (__defer_8322_8399) {
                              _8401 = _time.x;
                              _8406 = sqrt((_8271 * _8271) + (_8263 * _8263)) * 2.0f;
                              _8410 = saturate(1.0f - (_8406 / max(_8341, 0.0001f)));  // [sem: expr_sat]
                              _8411 = _8401 * _8353;
                              _8412 = (_8337 == 1);
                              _8413 = (_8337 == 2);
                              bool __defer_8399_8523 = false;
                              bool __defer_8399_8512 = false;
                              if (_8412) {
                                _8490 = exp2(log2(_8410) * max(_8348, 0.0001f));
                                _8492 = max(_8347, 0.0001f);
                                _8496 = _8267 / (((max(_8346, 0.0001f) - _8492) * _8490) + _8492);
                                _8503 = (((_8410 * _8410) * _8340) * ((_8406 * _8342) + _8267)) - (_8410 * _8411);
                                _8504 = sin(_8503);
                                _8505 = cos(_8503);
                                _8508 = (_8505 * _8263) - (_8504 * _8271);
                                _8511 = (_8505 * _8271) + (_8504 * _8263);
                                if (_8413) {
                                  _8513 = 0.0f;
                                  _8514 = 1.0f;
                                  _8515 = _8490;
                                  _8516 = _8410;
                                  _8517 = _8508;
                                  _8518 = _8496;
                                  _8519 = _8511;
                                  __defer_8399_8512 = true;
                                } else {
                                  _8524 = _8490;
                                  _8525 = _8508;
                                  _8526 = _8496;
                                  _8527 = _8511;
                                  __defer_8399_8523 = true;
                                }
                              } else {
                                if (_8413) {
                                  _8417 = saturate(_8267 + 0.5f);  // [sem: expr_sat]
                                  _8423 = max(_8359, 0.0001f);
                                  _8426 = ((max(_8360, 0.0001f) - _8423) * exp2(log2(_8417) * max(_8361, 0.0001f))) + _8423;
                                  _8428 = atan(_8271 / _8263);
                                  _8431 = (_8263 < 0.0f);
                                  _8432 = (_8263 == 0.0f);
                                  _8433 = (_8271 >= 0.0f);
                                  _8434 = (_8271 < 0.0f);
                                  _8444 = max(((float)((uint)((uint)(_8338)))), 1.0f);
                                  _8445 = _8417 * _8342;
                                  _8456 = _8426 * _8335;
                                  _8458 = max((_8426 - _8456), 0.0f);
                                  _8459 = _8406 - _8458;
                                  _8460 = _8458 * (acos(min(max(cos(((((_8445 * -6.2831855f) - _8411) + select(and(_8432, _8433), 1.5707964f, select(and(_8432, _8434), -1.5707964f, select(and(_8431, _8434), (_8428 + -3.1415927f), select(and(_8431, _8433), (_8428 + 3.1415927f), _8428))))) * _8444) + _8345), -1.0f), 1.0f)) / _8444);
                                  _8465 = _8406 - _8426;
                                  _8474 = saturate(1.0f - (_8406 / _8426));  // [sem: expr_sat]
                                  _8477 = ((_8474 + _8445) * _8340) - _8411;
                                  _8478 = sin(_8477);
                                  _8479 = cos(_8477);
                                  _8513 = ((saturate(_8343) * (((-0.0f - _8465) - _8456) + sqrt((_8459 * _8459) + (_8460 * _8460)))) + _8465);
                                  _8514 = _8426;
                                  _8515 = 0.0f;
                                  _8516 = _8474;
                                  _8517 = ((_8479 * _8263) - (_8478 * _8271));
                                  _8518 = _8267;
                                  _8519 = ((_8479 * _8271) + (_8478 * _8263));
                                  __defer_8399_8512 = true;
                                } else {
                                  _8524 = 0.0f;
                                  _8525 = _8263;
                                  _8526 = _8267;
                                  _8527 = _8271;
                                  __defer_8399_8523 = true;
                                }
                              }
                              if (__defer_8399_8512) {
                                _8539 = _8514;
                                _8540 = _8515;
                                _8541 = _8516;
                                _8542 = _8517;
                                _8543 = _8518;
                                _8544 = _8519;
                                _8545 = max(_8513, ((_8273 * 2.0f) + -1.0f));
                              }
                              if (__defer_8399_8523) {
                                _8528 = _8525 * 2.0f;
                                _8529 = _8526 * 2.0f;
                                _8530 = _8527 * 2.0f;
                                _8539 = 1.0f;
                                _8540 = _8524;
                                _8541 = _8410;
                                _8542 = _8525;
                                _8543 = _8526;
                                _8544 = _8527;
                                _8545 = (sqrt(((_8529 * _8529) + (_8528 * _8528)) + (_8530 * _8530)) + -1.0f);
                              }
                              if (_8328 > 0.0f) {
                                _8548 = _8401 * _8351;
                                _8552 = max(_8327, 0.0001f);
                                _8570 = (_8545 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8548 * _8355) + _8329) + (_8552 * _8542)), (((_8548 * _8356) + _8330) + (_8552 * _8543)), (((_8548 * _8357) + _8334) + (_8552 * _8544))), 0.0f)).x) + -0.5f) * _8328));
                              } else {
                                _8570 = _8545;
                              }
                              if (and(_8412, (_8343 > 0.0f))) {
                                _8575 = atan(_8271 / _8263);
                                _8578 = (_8263 < 0.0f);
                                _8579 = (_8263 == 0.0f);
                                _8580 = (_8271 >= 0.0f);
                                _8581 = (_8271 < 0.0f);
                                _8603 = (_8570 - (((_8343 * 0.5f) * _8541) * cos(((((_8406 * _8342) - _8411) + select(and(_8579, _8580), 1.5707964f, select(and(_8579, _8581), -1.5707964f, select(and(_8578, _8581), (_8575 + -3.1415927f), select(and(_8578, _8580), (_8575 + 3.1415927f), _8575))))) * max(((float)((uint)((uint)(_8338)))), 1.0f)) + _8345)));
                              } else {
                                _8603 = _8570;
                              }
                              if (and(_8413, (_8362 > 0.0f))) {
                                _8611 = max(_8603, ((_8539 * _8362) - _8406));
                              } else {
                                _8611 = _8603;
                              }
                              _8613 = max(_8325, 0.0001f);
                              _8619 = saturate((((_8324 - (_8540 * _8350)) + _8611) + _8613) / (_8613 * 2.0f));  // [sem: expr_sat]
                              _8624 = 1.0f - ((_8619 * _8619) * (3.0f - (_8619 * 2.0f)));
                              if (!or((_8624 >= 1.0f), or(or((_8003 == 1), (_8333 <= 0.0f)), (_8624 <= 0.0f)))) {
                                _8633 = _8401 * _8352;
                                _8637 = max(_8332, 0.0001f);
                                _8661 = saturate(_8624 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8633 * _8355) + _8329) + (_8637 * _8542)), (((_8633 * _8356) + _8330) + (_8637 * _8543)), (((_8633 * _8357) + _8334) + (_8637 * _8544))), 0.0f)).x) * _8333) * saturate(1.0f - abs((_8624 * 2.0f) + -1.0f))));
                              } else {
                                _8661 = _8624;  // [sem: expr_sat]
                              }
                              _8666 = (((_8294 * _8323) * _8661) + _8236);
                            }
                          }
                        } else {
                          _8666 = _8236;
                        }
                      } else {
                        _8666 = _8236;
                      }
                    } else {
                      _8666 = _8236;
                    }
                    _8667 = (int)(_8237) + (int)(1);
                    if ((uint)_8667 < (uint)16) {
                      _8236 = _8666;
                      _8237 = _8667;
                      continue;
                    } else {
                      _8670 = _8666;
                    }
                  } else {
                    _8670 = _8236;
                  }
                  break;
                  break;
                }
                _8673 = saturate(_8670);  // [sem: _8670_sat]
              } else {
                _8673 = 0.0f;  // [sem: _8670_sat]
              }
              _8676 = _5674 + -50.0f;
              _8677 = _5672 - _7252;
              _8678 = _8676 - _7253;
              _8682 = sqrt((_8677 * _8677) + (_8678 * _8678));
              _8687 = _7261 - (max(((_8682 * _8682) + -400000.0f), 0.0f) * 1e-06f);
              _8694 = ((sqrt(((_8676 * _8676) + _5926) + _8029) - _7248) - _8687) / _7269;
              if (!or((_8694 < 0.0f), (_8694 > 1.0f))) {
                _8700 = _cloudBaseDensity;
                _8706 = _cloudSeed;
                _8708 = _time.x;
                _8709 = _cloudFlow;
                _8710 = _cloudScrollMultiplier;
                _8714 = (((_8710 * 0.001f) * _8709) * _8708) + _8706;
                _8715 = _8005 - _8687;
                _8716 = _8024 * _5672;
                _8718 = _8024 * _8676;
                _8719 = (_8715 * _8024) - _8714;
                _8720 = _cloudScroll.x;
                _8721 = _cloudScroll.y;
                _8722 = _8023 * -0.0019999999f;
                _8723 = _8722 * _8720;
                _8724 = _8722 * _8721;
                _8731 = _8024 * _8720;
                _8732 = _8024 * _8721;
                _8735 = (_8731 * -0.9863413f) - (_8732 * 0.3600427f);
                _8738 = (_8731 * 0.3600427f) - (_8732 * 0.9863413f);
                _8752 = 1.0f - sqrt(saturate((1.0f - _8694) * 1.4285715f));
                _8754 = saturate(_8694 * 10.0f);  // [sem: expr_sat]
                _8758 = max((_8752 * 0.5f), ((_8752 * _8752) * _8752));
                _8759 = _8026 + 1.0f;
                _8761 = (_7999.x + -1.55f) + (saturate((_8700 * 0.5f) + 0.175f) * 3.0f);
                _8771 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8716 * 0.7f) + 0.37f) + _8735), (_8719 + 0.29f), (((_8718 * 0.7f) + 0.71f) + _8738)), 0.0f)).x) + -0.5f) + (_8761 / _8759)) * ((_8025 * 12.857142f) + 1.2857143f)) - _8758) * _8754;
                _8778 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8723 + _8716), _8719, (_8724 + _8718)), 0.0f)).x) + -0.5f) * _8759) + _8761) - _8758) * _8754;
                if (!and((_8771 <= 0.0f), (_8778 <= 0.0f))) {
                  _8783 = _8021 * _5672;
                  _8785 = _8021 * _8676;
                  _8786 = _8021 / _8024;
                  _8791 = (_8715 * _8021) - (_8786 * _8714);
                  _8800 = saturate(max((_8682 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _8802 = 1.884f - (_8800 * 1.413f);
                  _8803 = _8802 * _8021;
                  _8804 = _8803 * _5672;
                  _8806 = _8803 * _8676;
                  _8810 = -1.2355001f - (_8800 * 0.7065f);
                  _8811 = _8731 * _8810;
                  _8812 = _8732 * _8810;
                  _8820 = (_8803 * _8715) - ((_8714 * 4.355f) * _8786);
                  _8827 = (saturate(_8694 * 4.0f) * 0.8f) + 0.2f;
                  _8828 = _8735 * 1.4285715f;
                  _8829 = _8738 * 1.4285715f;
                  [branch]
                  if (_8771 > 0.0f) {
                    _8852 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8786 * _8828) + _8783), _8791, ((_8786 * _8829) + _8785)), 0.0f)).x)) * _8827) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8811 + (_8802 * _8828)) * _8786) + _8804), _8820, (((_8812 + (_8802 * _8829)) * _8786) + _8806)), 0.0f)).x));
                  } else {
                    _8852 = 0.0f;
                  }
                  _8855 = ((_8800 * 0.4f) + 0.1f) * _8022;
                  _8856 = _8852 * _8855;
                  _8863 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8811 + (_8802 * _8723)) * _8786) + _8804), _8820, (((_8812 + (_8802 * _8724)) * _8786) + _8806)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8786 * _8723) + _8783), _8791, ((_8786 * _8724) + _8785)), 0.0f)).x))) * _8855) * _8827;
                  _8874 = ((1.0f - ((1.0f - saturate((_8778 - _8863) / (1.0f - _8863))) * (1.0f - saturate((_8771 - _8856) / (1.0f - _8856))))) * _8018);
                } else {
                  _8874 = 0.0f;
                }
              } else {
                _8874 = 0.0f;
              }
              if (_8217) {
                _8876 = _cloudNear;
                _8884 = saturate(((_8682 * (1.0f - _8876)) / max(1e-05f, _8216)) + _8876);  // [sem: expr_sat]
              } else {
                _8884 = 1.0f;  // [sem: expr_sat]
              }
              if (!_8231) {
                _8888 = ((_7986 & 32) != 0);
                _8890 = 0.0f;
                _8891 = 0;
                while(true) {
                  if ((uint)_8891 < (uint)_8229) {
                    if (!((uint)(_8891 & 16) > (uint)15)) {
                      _8899 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[0].x;
                      _8900 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[1].x;
                      _8901 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[2].x;
                      _8903 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[0].y;
                      _8904 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[1].y;
                      _8905 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[2].y;
                      _8907 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[0].z;
                      _8908 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[1].z;
                      _8909 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[2].z;
                      _8911 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[0].w;
                      _8912 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[1].w;
                      _8913 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8891]._relativeWorldToLocal)[2].w;
                      _8917 = mad(_8907, _8676, mad(_8903, _8005, (_8899 * _5672))) + _8911;
                      _8921 = mad(_8908, _8676, mad(_8904, _8005, (_8900 * _5672))) + _8912;
                      _8925 = mad(_8909, _8676, mad(_8905, _8005, (_8901 * _5672))) + _8913;
                      _8927 = abs(_8921);
                      _8933 = max((abs(_8917) + -0.5f), max((_8927 + -0.5f), (abs(_8925) + -0.5f)));
                      if (!(_8933 >= 0.0f)) {
                        _8937 = __3__37__0__0__g_cloudDensityVolumes[_8891]._shapeParameter.y;
                        _8940 = max((saturate(_8937) * 0.5f), 0.0001f);
                        _8943 = saturate((_8940 + _8933) / _8940);  // [sem: expr_sat]
                        _8948 = 1.0f - ((_8943 * _8943) * (3.0f - (_8943 * 2.0f)));
                        if (!(_8948 <= 0.0f)) {
                          bool __defer_8950_8976 = false;
                          if (!(_8888) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8917 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8921 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8925 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8891)) << 3))), 0))).x) > 0.5f)) {
                            __defer_8950_8976 = true;
                          } else {
                            _9320 = _8890;
                          }
                          if (__defer_8950_8976) {
                            _8977 = __3__37__0__0__g_cloudDensityVolumes[_8891]._shapeParameter.x;
                            _8978 = __3__37__0__0__g_cloudDensityVolumes[_8891]._shapeParameter.z;
                            _8979 = __3__37__0__0__g_cloudDensityVolumes[_8891]._shapeParameter.w;
                            _8981 = __3__37__0__0__g_cloudDensityVolumes[_8891]._macroNoiseParameter.x;
                            _8982 = __3__37__0__0__g_cloudDensityVolumes[_8891]._macroNoiseParameter.y;
                            _8983 = __3__37__0__0__g_cloudDensityVolumes[_8891]._macroNoiseParameter.z;
                            _8984 = __3__37__0__0__g_cloudDensityVolumes[_8891]._macroNoiseParameter.w;
                            _8986 = __3__37__0__0__g_cloudDensityVolumes[_8891]._detailNoiseParameter.x;
                            _8987 = __3__37__0__0__g_cloudDensityVolumes[_8891]._detailNoiseParameter.y;
                            _8988 = __3__37__0__0__g_cloudDensityVolumes[_8891]._detailNoiseParameter.z;
                            _8989 = __3__37__0__0__g_cloudDensityVolumes[_8891]._detailNoiseParameter.w;
                            _8991 = __3__37__0__0__g_cloudDensityVolumes[_8891]._modeParameter.x;
                            _8992 = __3__37__0__0__g_cloudDensityVolumes[_8891]._modeParameter.y;
                            _8994 = __3__37__0__0__g_cloudDensityVolumes[_8891]._vortexParameter.x;
                            _8995 = __3__37__0__0__g_cloudDensityVolumes[_8891]._vortexParameter.y;
                            _8996 = __3__37__0__0__g_cloudDensityVolumes[_8891]._vortexParameter.z;
                            _8997 = __3__37__0__0__g_cloudDensityVolumes[_8891]._vortexParameter.w;
                            _8999 = __3__37__0__0__g_cloudDensityVolumes[_8891]._spiralParameter.x;
                            _9000 = __3__37__0__0__g_cloudDensityVolumes[_8891]._spiralParameter.y;
                            _9001 = __3__37__0__0__g_cloudDensityVolumes[_8891]._spiralParameter.z;
                            _9002 = __3__37__0__0__g_cloudDensityVolumes[_8891]._spiralParameter.w;
                            _9004 = __3__37__0__0__g_cloudDensityVolumes[_8891]._animationParameter.x;
                            _9005 = __3__37__0__0__g_cloudDensityVolumes[_8891]._animationParameter.y;
                            _9006 = __3__37__0__0__g_cloudDensityVolumes[_8891]._animationParameter.z;
                            _9007 = __3__37__0__0__g_cloudDensityVolumes[_8891]._animationParameter.w;
                            _9009 = __3__37__0__0__g_cloudDensityVolumes[_8891]._flowParameter.x;
                            _9010 = __3__37__0__0__g_cloudDensityVolumes[_8891]._flowParameter.y;
                            _9011 = __3__37__0__0__g_cloudDensityVolumes[_8891]._flowParameter.z;
                            _9013 = __3__37__0__0__g_cloudDensityVolumes[_8891]._tornadoParameter.x;
                            _9014 = __3__37__0__0__g_cloudDensityVolumes[_8891]._tornadoParameter.y;
                            _9015 = __3__37__0__0__g_cloudDensityVolumes[_8891]._tornadoParameter.z;
                            _9016 = __3__37__0__0__g_cloudDensityVolumes[_8891]._tornadoParameter.w;
                            bool __defer_8976_9053 = false;
                            if (_8888) {
                              __defer_8976_9053 = true;
                            } else {
                              _9022 = (max(_8982, 0.0f) * 0.5f) + (max(_8979, 0.0001f) - _8978);
                              if (_8991 == 1) {
                                _9044 = (((_9022 + 1.001f) + max(_9004, 0.0f)) + (max(_8997, 0.0f) * 0.5f));
                                _9045 = (1.0f / max(max(_9000, _9001), 0.0001f));
                              } else {
                                if (_8991 == 2) {
                                  _9044 = ((_9022 + 0.001f) + max(max(_9013, _9014), 0.0001f));
                                  _9045 = 0.0f;
                                } else {
                                  _9044 = (_9022 + 1.001f);
                                  _9045 = 1.0f;
                                }
                              }
                              _9046 = _9044 * 0.5f;
                              _9047 = _9045 * _8921;
                              if (_9046 > 0.0f) {
                                if (dot(float3(_8917, _9047, _8925), float3(_8917, _9047, _8925)) < (_9046 * _9046)) {
                                  __defer_8976_9053 = true;
                                } else {
                                  _9320 = _8890;
                                }
                              } else {
                                _9320 = _8890;
                              }
                            }
                            if (__defer_8976_9053) {
                              _9055 = _time.x;
                              _9060 = sqrt((_8925 * _8925) + (_8917 * _8917)) * 2.0f;
                              _9064 = saturate(1.0f - (_9060 / max(_8995, 0.0001f)));  // [sem: expr_sat]
                              _9065 = _9055 * _9007;
                              _9066 = (_8991 == 1);
                              _9067 = (_8991 == 2);
                              bool __defer_9053_9177 = false;
                              bool __defer_9053_9166 = false;
                              if (_9066) {
                                _9144 = exp2(log2(_9064) * max(_9002, 0.0001f));
                                _9146 = max(_9001, 0.0001f);
                                _9150 = _8921 / (((max(_9000, 0.0001f) - _9146) * _9144) + _9146);
                                _9157 = (((_9064 * _9064) * _8994) * ((_9060 * _8996) + _8921)) - (_9064 * _9065);
                                _9158 = sin(_9157);
                                _9159 = cos(_9157);
                                _9162 = (_9159 * _8917) - (_9158 * _8925);
                                _9165 = (_9159 * _8925) + (_9158 * _8917);
                                if (_9067) {
                                  _9167 = 0.0f;
                                  _9168 = 1.0f;
                                  _9169 = _9144;
                                  _9170 = _9064;
                                  _9171 = _9162;
                                  _9172 = _9150;
                                  _9173 = _9165;
                                  __defer_9053_9166 = true;
                                } else {
                                  _9178 = _9144;
                                  _9179 = _9162;
                                  _9180 = _9150;
                                  _9181 = _9165;
                                  __defer_9053_9177 = true;
                                }
                              } else {
                                if (_9067) {
                                  _9071 = saturate(_8921 + 0.5f);  // [sem: expr_sat]
                                  _9077 = max(_9013, 0.0001f);
                                  _9080 = ((max(_9014, 0.0001f) - _9077) * exp2(log2(_9071) * max(_9015, 0.0001f))) + _9077;
                                  _9082 = atan(_8925 / _8917);
                                  _9085 = (_8917 < 0.0f);
                                  _9086 = (_8917 == 0.0f);
                                  _9087 = (_8925 >= 0.0f);
                                  _9088 = (_8925 < 0.0f);
                                  _9098 = max(((float)((uint)((uint)(_8992)))), 1.0f);
                                  _9099 = _9071 * _8996;
                                  _9110 = _9080 * _8989;
                                  _9112 = max((_9080 - _9110), 0.0f);
                                  _9113 = _9060 - _9112;
                                  _9114 = _9112 * (acos(min(max(cos(((((_9099 * -6.2831855f) - _9065) + select(and(_9086, _9087), 1.5707964f, select(and(_9086, _9088), -1.5707964f, select(and(_9085, _9088), (_9082 + -3.1415927f), select(and(_9085, _9087), (_9082 + 3.1415927f), _9082))))) * _9098) + _8999), -1.0f), 1.0f)) / _9098);
                                  _9119 = _9060 - _9080;
                                  _9128 = saturate(1.0f - (_9060 / _9080));  // [sem: expr_sat]
                                  _9131 = ((_9128 + _9099) * _8994) - _9065;
                                  _9132 = sin(_9131);
                                  _9133 = cos(_9131);
                                  _9167 = ((saturate(_8997) * (((-0.0f - _9119) - _9110) + sqrt((_9113 * _9113) + (_9114 * _9114)))) + _9119);
                                  _9168 = _9080;
                                  _9169 = 0.0f;
                                  _9170 = _9128;
                                  _9171 = ((_9133 * _8917) - (_9132 * _8925));
                                  _9172 = _8921;
                                  _9173 = ((_9133 * _8925) + (_9132 * _8917));
                                  __defer_9053_9166 = true;
                                } else {
                                  _9178 = 0.0f;
                                  _9179 = _8917;
                                  _9180 = _8921;
                                  _9181 = _8925;
                                  __defer_9053_9177 = true;
                                }
                              }
                              if (__defer_9053_9166) {
                                _9193 = _9168;
                                _9194 = _9169;
                                _9195 = _9170;
                                _9196 = _9171;
                                _9197 = _9172;
                                _9198 = _9173;
                                _9199 = max(_9167, ((_8927 * 2.0f) + -1.0f));
                              }
                              if (__defer_9053_9177) {
                                _9182 = _9179 * 2.0f;
                                _9183 = _9180 * 2.0f;
                                _9184 = _9181 * 2.0f;
                                _9193 = 1.0f;
                                _9194 = _9178;
                                _9195 = _9064;
                                _9196 = _9179;
                                _9197 = _9180;
                                _9198 = _9181;
                                _9199 = (sqrt(((_9183 * _9183) + (_9182 * _9182)) + (_9184 * _9184)) + -1.0f);
                              }
                              if (_8982 > 0.0f) {
                                _9202 = _9055 * _9005;
                                _9206 = max(_8981, 0.0001f);
                                _9224 = (_9199 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9202 * _9009) + _8983) + (_9206 * _9196)), (((_9202 * _9010) + _8984) + (_9206 * _9197)), (((_9202 * _9011) + _8988) + (_9206 * _9198))), 0.0f)).x) + -0.5f) * _8982));
                              } else {
                                _9224 = _9199;
                              }
                              if (and(_9066, (_8997 > 0.0f))) {
                                _9229 = atan(_8925 / _8917);
                                _9232 = (_8917 < 0.0f);
                                _9233 = (_8917 == 0.0f);
                                _9234 = (_8925 >= 0.0f);
                                _9235 = (_8925 < 0.0f);
                                _9257 = (_9224 - (((_8997 * 0.5f) * _9195) * cos(((((_9060 * _8996) - _9065) + select(and(_9233, _9234), 1.5707964f, select(and(_9233, _9235), -1.5707964f, select(and(_9232, _9235), (_9229 + -3.1415927f), select(and(_9232, _9234), (_9229 + 3.1415927f), _9229))))) * max(((float)((uint)((uint)(_8992)))), 1.0f)) + _8999)));
                              } else {
                                _9257 = _9224;
                              }
                              if (and(_9067, (_9016 > 0.0f))) {
                                _9265 = max(_9257, ((_9193 * _9016) - _9060));
                              } else {
                                _9265 = _9257;
                              }
                              _9267 = max(_8979, 0.0001f);
                              _9273 = saturate((((_8978 - (_9194 * _9004)) + _9265) + _9267) / (_9267 * 2.0f));  // [sem: expr_sat]
                              _9278 = 1.0f - ((_9273 * _9273) * (3.0f - (_9273 * 2.0f)));
                              if (!or((_9278 >= 1.0f), or(or((_8003 == 1), (_8987 <= 0.0f)), (_9278 <= 0.0f)))) {
                                _9287 = _9055 * _9006;
                                _9291 = max(_8986, 0.0001f);
                                _9315 = saturate(_9278 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9287 * _9009) + _8983) + (_9291 * _9196)), (((_9287 * _9010) + _8984) + (_9291 * _9197)), (((_9287 * _9011) + _8988) + (_9291 * _9198))), 0.0f)).x) * _8987) * saturate(1.0f - abs((_9278 * 2.0f) + -1.0f))));
                              } else {
                                _9315 = _9278;  // [sem: expr_sat]
                              }
                              _9320 = (((_8948 * _8977) * _9315) + _8890);
                            }
                          }
                        } else {
                          _9320 = _8890;
                        }
                      } else {
                        _9320 = _8890;
                      }
                    } else {
                      _9320 = _8890;
                    }
                    _9321 = (int)(_8891) + (int)(1);
                    if ((uint)_9321 < (uint)16) {
                      _8890 = _9320;
                      _8891 = _9321;
                      continue;
                    } else {
                      _9324 = _9320;
                    }
                  } else {
                    _9324 = _8890;
                  }
                  break;
                  break;
                }
                _9327 = saturate(_9324);  // [sem: _9324_sat]
              } else {
                _9327 = 0.0f;  // [sem: _9324_sat]
              }
              _9334 = max(_6870, (_7982 * _7980));
              _9335 = ((_7982 * 20.0f) * (saturate(_9327 + (_8884 * _8874)) + saturate(_8673 + (_8227 * _8215))));
            } else {
              _6891 = 0.0f;
              _6892 = 0.0f;
              _6893 = 0;
              while(true) {
                if ((uint)_6893 < (uint)_6291) {
                  if (!((((int)((uint)(1) << _6893)) & _494) == 0)) {
                    _6902 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[0].x;
                    _6903 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[1].x;
                    _6904 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[2].x;
                    _6906 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[0].y;
                    _6907 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[1].y;
                    _6908 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[2].y;
                    _6910 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[0].z;
                    _6911 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[1].z;
                    _6912 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[2].z;
                    _6914 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[0].w;
                    _6915 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[1].w;
                    _6916 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6893]._relativeWorldToLocal)[2].w;
                    _6920 = mad(_6910, _5674, mad(_6906, _5673, (_6902 * _5672))) + _6914;
                    _6924 = mad(_6911, _5674, mad(_6907, _5673, (_6903 * _5672))) + _6915;
                    _6928 = mad(_6912, _5674, mad(_6908, _5673, (_6904 * _5672))) + _6916;
                    if (!or(or((abs(_6920) >= 0.5f), (abs(_6924) >= 0.5f)), (abs(_6928) >= 0.5f))) {
                      _6952 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6920 + 0.5f), 0.03125f), 0.96875f), min(max((_6924 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6928 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6893))))) * 0.0625f)), 0.0f);
                      _6958 = max(_6891, _6952.x);
                      _6959 = max(_6892, _6952.y);
                    } else {
                      _6958 = _6891;
                      _6959 = _6892;
                    }
                  } else {
                    _6958 = _6891;
                    _6959 = _6892;
                  }
                  _6960 = (int)(_6893) + (int)(1);
                  if ((uint)_6960 < (uint)16) {
                    _6891 = _6958;
                    _6892 = _6959;
                    _6893 = _6960;
                    continue;
                  } else {
                    _6963 = _6958;
                    _6964 = _6959;
                  }
                } else {
                  _6963 = _6891;
                  _6964 = _6892;
                }
                break;
                break;
              }
              _6973 = max(_6851, 1e-20f);
              _9334 = max(_6870, ((log2(max((1.0f - _6963), 0.0019607844f)) * -1.3862944f) / _6973));
              _9335 = ((log2(max((1.0f - _6964), 0.0019607844f)) * -1.3862944f) / _6973);
            }
          } else {
            _9334 = _6870;
            _9335 = _6874;
          }
        }
        _9336 = dot(float3(_5932, _5933, _5934), float3(_6051, _6052, _6053));
        _9337 = _atmosphereThickness;
        _9340 = min(max(_6054, 16.0f), (_9337 + -16.0f));
        _9348 = max(_9340, 0.0f);
        _9350 = _earthRadius;
        _9357 = (-0.0f - sqrt(((_9350 * 2.0f) + _9348) * _9348)) / (_9350 + _9348);
        if (_9336 > _9357) {
          _9380 = ((exp2(log2(saturate((_9336 - _9357) / (1.0f - _9357))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9380 = ((exp2(log2(saturate((_9357 - _9336) / (_9357 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9382 = (exp2(log2(saturate((_9340 + -16.0f) / (_9337 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
        _9385 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9382, _9380), 0.0f);
        _9388 = dot(float3(_5932, _5933, _5934), float3(_6047, _6048, _6049));
        if (_9388 > _9357) {
          _9411 = ((exp2(log2(saturate((_9388 - _9357) / (1.0f - _9357))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9411 = ((exp2(log2(saturate((_9357 - _9388) / (_9357 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9412 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9382, _9411), 0.0f);
        _9416 = _volumeFogScatterColor.x;
        _9417 = _volumeFogScatterColor.y;
        _9418 = _volumeFogScatterColor.z;
        if (_5924 > 1e-06f) {
          _9424 = (_5924 / max(_5924, 1e-06f));
        } else {
          _9424 = 1.0f;
        }
        _9433 = ((_6064 + _5619) * 12.5f) + _5615;
        _9434 = ((_6065 + _5620) * 12.5f) + _5616;
        _9435 = ((_5924 + _5621) * 12.5f) + _5633;
        _9436 = ((_6800 + _5622) * 12.5f) + _5618;
        _9437 = _9436 + _9435;
        _9438 = _9385.x + _9433;
        _9442 = _rayleighScatteringColor;
        _9445 = (float)((uint)((uint)(((uint)((uint)(_9442)) >> 16) & 255)));
        _9448 = (float)((uint)((uint)(((uint)((uint)(_9442)) >> 8) & 255)));
        _9450 = (float)((uint)((uint)(_9442 & 255)));
        _9454 = _mieAerosolDensity;
        _9455 = _mieAerosolAbsorption;
        _9457 = _9454 * 2e-05f;
        _9458 = _9457 * (_9455 + 1.0f);
        _9461 = _ozoneRatio;
        _9466 = _cloudScatteringCoefficient;
        _9467 = _distanceScale;
        _9468 = _9466 / _9467;
        _9469 = _9468 * (_9334 + _9437);
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _9470 = (_9445 * 1.9607843e-07f) + (_9461 * SKY_OZONE_1);
        _9472 = _9469 + (_9458 * (_9385.y + _9434));
        _9474 = (_9448 * 1.9607843e-07f) + (_9461 * SKY_OZONE_2);
        _9477 = (_9450 * 1.9607843e-07f) + (_9461 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _9483 = exp2(((_9470 * _9438) + _9472) * -1.442695f);
        _9484 = exp2(((_9474 * _9438) + _9472) * -1.442695f);
        _9485 = exp2(((_9477 * _9438) + _9472) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_6_9317 = CloudReddeningFactor(_9469, _dawnDuskFactor, true);
        _9484 *= _rndx_cloud_red_6_9317;
        _9485 *= _rndx_cloud_red_6_9317;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9498 = ((_9484 * 0.33951f) + (_9483 * 0.61312f)) + (_9485 * 0.04737f);
        _9499 = ((_9484 * 0.91636f) + (_9483 * 0.0702f)) + (_9485 * 0.01345f);
        _9500 = ((_9484 * 0.10958f) + (_9483 * 0.02062f)) + (_9485 * 0.8698f);
        _9501 = _9498 * _6065;
        _9502 = _9499 * _6065;
        _9503 = _9500 * _6065;
        _9504 = _9468 * _9467;
        _9511 = exp2(log2(1.0f - exp2((_9504 * -14.42695f) * _5924)) * 1.25f);
        _9515 = 1.0f - exp2((_9504 * -288.539f) * _6800);
        _9516 = _9515 * _6800;
        _9520 = _210 * 0.059683103f;
        _9524 = _miePhaseConst;
        _9525 = _9524 * _9524;
        _9531 = _9525 + 1.0f;
        _9538 = (((1.0f - _9525) * 3.0f) / ((_9525 + 2.0f) * 2.0f)) * 0.07957747f;
        _9540 = _mieScatterColor.x;
        _9541 = _mieScatterColor.y;
        _9542 = _mieScatterColor.z;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          float _rndx_mie_g2_9376 = _boostedMieG * _boostedMieG;
          float _rndx_mie_g2p1_9376 = _rndx_mie_g2_9376 + 1.0f;
          float _rndx_mie_norm_9376 = (((1.0f - _rndx_mie_g2_9376) * 3.0f) / ((_rndx_mie_g2_9376 + 2.0f) * 2.0f)) * 0.07957747f;
          _9544 = (_rndx_mie_norm_9376 * _9457) * (_210 / exp2(log2(_rndx_mie_g2p1_9376 - (_boostedMieG * _212)) * 1.5f));
        } else {
          _9544 = (_9538 * _9457) * (_210 / exp2(log2(_9531 - (_9524 * _212)) * 1.5f));
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        _9551 = _5924 * 64.0f;
        _9553 = _9511 * (_9551 * _220);
        _9560 = _238 * 2.0f;
        _9561 = (_9516 * _9498) * _9416;
        _9563 = (_9516 * _9499) * _9417;
        _9565 = (_9516 * _9500) * _9418;
        _9573 = _9454 * 0.00049999997f;
        _9577 = _238 * 50.0f;
        _9585 = _precomputedAmbients[48].x;
        _9586 = _precomputedAmbients[48].y;
        _9587 = _precomputedAmbients[48].z;
        _9598 = (_9468 * (_9335 + _9437)) + (_9458 * _9434);
        _9607 = exp2(((_9470 * _9433) + _9598) * -1.442695f);
        _9608 = exp2(((_9474 * _9433) + _9598) * -1.442695f);
        _9609 = exp2(((_9477 * _9433) + _9598) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_7_9441 = CloudReddeningFactor((_9468 * (_9335 + _9437)), _dawnDuskFactor, true);
        _9608 *= _rndx_cloud_red_7_9441;
        _9609 *= _rndx_cloud_red_7_9441;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9622 = ((_9608 * 0.33951f) + (_9607 * 0.61312f)) + (_9609 * 0.04737f);
        _9623 = ((_9608 * 0.91636f) + (_9607 * 0.0702f)) + (_9609 * 0.01345f);
        _9624 = ((_9608 * 0.10958f) + (_9607 * 0.02062f)) + (_9609 * 0.8698f);
        _9628 = _6065 * _9457;
        _9633 = _9468 * (_6800 + _5924);
        _9638 = _9622 * ((_9540 * _9628) + (_9633 * _9424));
        _9644 = _6064 * 4.901961e-06f;
        _9645 = _9644 * _9445;
        _9649 = _9623 * ((_9541 * _9628) + (_9633 * _9424));
        _9655 = _9644 * _9448;
        _9659 = _9624 * ((_9542 * _9628) + (_9633 * _9424));
        _9665 = _9644 * _9450;
        _9668 = _9412.x + _9433;
        _9672 = _9469 + (_9458 * (_9412.y + _9434));
        _9681 = exp2(((_9470 * _9668) + _9672) * -1.442695f);
        _9682 = exp2(((_9474 * _9668) + _9672) * -1.442695f);
        _9683 = exp2(((_9477 * _9668) + _9672) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_8_9515 = CloudReddeningFactor(_9469, _dawnDuskFactor, true);
        _9682 *= _rndx_cloud_red_8_9515;
        _9683 *= _rndx_cloud_red_8_9515;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9696 = ((_9682 * 0.33951f) + (_9681 * 0.61312f)) + (_9683 * 0.04737f);
        _9697 = ((_9682 * 0.91636f) + (_9681 * 0.0702f)) + (_9683 * 0.01345f);
        _9698 = ((_9682 * 0.10958f) + (_9681 * 0.02062f)) + (_9683 * 0.8698f);
        _9699 = _264 * 0.059683103f;
        _9710 = (_9628 * _9538) * (_264 / exp2(log2(_9531 - (_9524 * _265)) * 1.5f));
        _9715 = _9511 * (_9551 * _272);
        _9721 = ((_280 * 2.0f) * _6800) * _9515;
        // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
        // Description: Converts the second-region Rayleigh in-scatter radiance of both bodies with
        //              the spectral matrix instead of the vanilla RGB matrix. Each row carries two
        //              Rayleigh terms: the multi-scatter gather term against the view-only
        //              transmittance triple (_9607/_9608/_9609), whose gather scalar stays factored
        //              onto the row, and the single-scatter term against that body's body+view
        //              transmittance triple: _9483/_9484/_9485 with the sun phase _9520, and
        //              _9681/_9682/_9683 with the moon phase _9699. Beta is the native packed
        //              triple (_9445/_9448/_9450) in both branches and the region's density carrier
        //              _9644 rides through as the phase argument, so the region-2 scale is
        //              preserved exactly. The volume-fog, cloud-density and Mie terms beside them
        //              carry artist colour and keep the vanilla matrix. Each disabled branch is the
        //              complete native RGB expression.
        _9765 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(0, _9681, _9682, _9683, _9445, _9448, _9450, (_9699 * _9644)) + (SKY_RAY_INSCATTER(0, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6043)) + _5609) + (((((_9710 * _9540) + ((_9721 + (_9715 * _9424)) * _9468)) * _9696) + (_9638 * _6043)) * 25.0f)))
          : (((_9645 * ((_9696 * _9699) + (_9622 * _6043))) + _5609) + (((((_9710 * _9540) + ((_9721 + (_9715 * _9424)) * _9468)) * _9696) + (_9638 * _6043)) * 25.0f));
        _9766 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(1, _9681, _9682, _9683, _9445, _9448, _9450, (_9699 * _9644)) + (SKY_RAY_INSCATTER(1, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6044)) + _5610) + (((((_9710 * _9541) + ((_9721 + (_9715 * _9424)) * _9468)) * _9697) + (_9649 * _6044)) * 25.0f)))
          : (((_9655 * ((_9697 * _9699) + (_9623 * _6044))) + _5610) + (((((_9710 * _9541) + ((_9721 + (_9715 * _9424)) * _9468)) * _9697) + (_9649 * _6044)) * 25.0f));
        _9767 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(2, _9681, _9682, _9683, _9445, _9448, _9450, (_9699 * _9644)) + (SKY_RAY_INSCATTER(2, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6045)) + _5611) + (((((_9710 * _9542) + ((_9721 + (_9715 * _9424)) * _9468)) * _9698) + (_9659 * _6045)) * 25.0f)))
          : (((_9665 * ((_9698 * _9699) + (_9624 * _6045))) + _5611) + (((((_9710 * _9542) + ((_9721 + (_9715 * _9424)) * _9468)) * _9698) + (_9659 * _6045)) * 25.0f));
        _9768 = SKY_SCATTERING
          ? ((((_9585 * ((_9501 * _9573) + (_9561 * _9577))) + _5612) + ((((SKY_RAY_INSCATTER(0, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6040) + SKY_RAY_INSCATTER(0, _9483, _9484, _9485, _9445, _9448, _9450, (_9520 * _9644))) + (((((_9544 * _9501) * _9540) + ((((_9553 * _9424) * _9498) + (_9561 * _9560)) * _9468)) + (_9638 * _6040)) * 25.0f)) * _195)))
          : (((_9585 * ((_9501 * _9573) + (_9561 * _9577))) + _5612) + (((_9645 * ((_9622 * _6040) + (_9498 * _9520))) + (((((_9544 * _9501) * _9540) + ((((_9553 * _9424) * _9498) + (_9561 * _9560)) * _9468)) + (_9638 * _6040)) * 25.0f)) * _195));
        _9769 = SKY_SCATTERING
          ? ((((_9586 * ((_9502 * _9573) + (_9563 * _9577))) + _5613) + ((((SKY_RAY_INSCATTER(1, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6041) + SKY_RAY_INSCATTER(1, _9483, _9484, _9485, _9445, _9448, _9450, (_9520 * _9644))) + (((((_9544 * _9502) * _9541) + ((((_9553 * _9424) * _9499) + (_9563 * _9560)) * _9468)) + (_9649 * _6041)) * 25.0f)) * _195)))
          : (((_9586 * ((_9502 * _9573) + (_9563 * _9577))) + _5613) + (((_9655 * ((_9623 * _6041) + (_9499 * _9520))) + (((((_9544 * _9502) * _9541) + ((((_9553 * _9424) * _9499) + (_9563 * _9560)) * _9468)) + (_9649 * _6041)) * 25.0f)) * _195));
        _9770 = SKY_SCATTERING
          ? ((((_9587 * ((_9503 * _9573) + (_9565 * _9577))) + _5614) + ((((SKY_RAY_INSCATTER(2, _9607, _9608, _9609, _9445, _9448, _9450, _9644) * _6042) + SKY_RAY_INSCATTER(2, _9483, _9484, _9485, _9445, _9448, _9450, (_9520 * _9644))) + (((((_9544 * _9503) * _9542) + ((((_9553 * _9424) * _9500) + (_9565 * _9560)) * _9468)) + (_9659 * _6042)) * 25.0f)) * _195)))
          : (((_9587 * ((_9503 * _9573) + (_9565 * _9577))) + _5614) + (((_9665 * ((_9624 * _6042) + (_9500 * _9520))) + (((((_9544 * _9503) * _9542) + ((((_9553 * _9424) * _9500) + (_9565 * _9560)) * _9468)) + (_9659 * _6042)) * 25.0f)) * _195));
        // RenoDX: <<< [Patch: SkySpectralRayleigh]
        _9771 = _9433;
        _9772 = _9434;
        _9773 = _9435;
        _9774 = _9436;
        _9775 = _666;
      } else {
        _9765 = _5609;
        _9766 = _5610;
        _9767 = _5611;
        _9768 = _5612;
        _9769 = _5613;
        _9770 = _5614;
        _9771 = _5615;
        _9772 = _5616;
        _9773 = _5633;
        _9774 = _5618;
        _9775 = _666;
      }
    } else {
      _9765 = 0.0f;
      _9766 = 0.0f;
      _9767 = 0.0f;
      _9768 = 0.0f;
      _9769 = 0.0f;
      _9770 = 0.0f;
      _9771 = 0.0f;
      _9772 = 0.0f;
      _9773 = 0.0f;
      _9774 = 0.0f;
      _9775 = 0.0f;
    }
    if (_9775 < _161) {
      _9781 = (_161 * _110) + _135;
      _9782 = (_161 * _112) + _137;
      _9784 = _distanceScale;
      _9786 = min((_9784 * _9775), _161);
      _9790 = (_9786 * _110) + _135;
      _9791 = (_9786 * _112) + _137;
      _9793 = _sunDirection.x;
      _9794 = _sunDirection.y;
      _9795 = _sunDirection.z;
      _9797 = _earthRadius;
      _9798 = _9797 + _136;
      _9799 = _9798 + (_9786 * _111);
      _9805 = sqrt(((_9791 * _9791) + (_9790 * _9790)) + (_9799 * _9799));
      _9806 = _9790 / _9805;
      _9807 = _9799 / _9805;
      _9808 = _9791 / _9805;
      _9811 = dot(float3(_9806, _9807, _9808), float3(_110, _111, _112));
      _9813 = dot(float3(_110, _111, _112), float3(_9793, _9794, _9795));
      _9815 = _atmosphereThickness;
      _9816 = _9815 + -16.0f;
      _9818 = min(max(max((_9805 - _9797), 0.01f), 16.0f), _9816);
      _9820 = _9815 + -32.0f;
      _9826 = max(_9818, 0.0f);
      _9827 = _9797 * 2.0f;
      _9833 = (-0.0f - sqrt((_9826 + _9827) * _9826)) / (_9826 + _9797);
      _9834 = (_9811 > _9833);
      if (_9834) {
        _9856 = ((exp2(log2(saturate((_9811 - _9833) / (1.0f - _9833))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9856 = ((exp2(log2(saturate((_9833 - _9811) / (_9833 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9858 = (exp2(log2(saturate((_9818 + -16.0f) / _9820)) * 0.5f) * 0.96875f) + 0.015625f;
      _9863 = (1.0f - exp2(-1.1541561f - (dot(float3(_9806, _9807, _9808), float3(_9793, _9794, _9795)) * 4.039546f))) * 1.0280913f;
      _9866 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _9856, _9863), 0.0f);
      _9871 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _9856, _9863), 0.0f);
      _9876 = _miePhaseConst;
      _9878 = (_9813 * _9813) + 1.0f;
      _9879 = _9878 * 0.059683103f;
      _9883 = _9876 * _9876;
      _9889 = _9883 + 1.0f;
      _9890 = _9876 * 2.0f;
      _9897 = (((1.0f - _9883) * 3.0f) / ((_9883 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
      //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
      //              the top of main): the sun LUT path consumes the boosted phase for a stronger
      //              forward-scatter lobe around the low sun, while the moon LUT phase (_10238)
      //              keeps the vanilla _9889/_9897. When Dawn/Dusk Improvements is Off (or the sun
      //              is outside the dawn/dusk window) _boostedMieG equals the vanilla
      //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term it
      //              mirrors.
      // [DAWN_DUSK] Sun LUT HG uses boosted g - moon LUT HG (_10238) still uses vanilla _9889/_9897
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _9715b = _boostedMieG * _boostedMieG;
        float _9721b = _9715b + 1.0f;
        float _9722b = _boostedMieG * 2.0f;
        float _9729b = (((1.0f - _9715b) * 3.0f) / ((_9715b + 2.0f) * 2.0f)) * 0.07957746833562851f;
        _9898 = (_9878 / exp2(log2(_9721b - (_9722b * _9813)) * 1.5f)) * _9729b;
      } else {
        _9898 = (_9878 / exp2(log2(_9889 - (_9890 * _9813)) * 1.5f)) * _9897;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      _9903 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _9856, _9863), 0.0f);
      _9908 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _9856, _9863), 0.0f);
      _9912 = _9798 + (_161 * _111);
      _9918 = sqrt(((_9782 * _9782) + (_9781 * _9781)) + (_9912 * _9912));
      _9919 = _9781 / _9918;
      _9920 = _9912 / _9918;
      _9921 = _9782 / _9918;
      _9924 = dot(float3(_9919, _9920, _9921), float3(_110, _111, _112));
      _9927 = min(max(max((_9918 - _9797), 0.01f), 16.0f), _9816);
      _9934 = max(_9927, 0.0f);
      _9940 = (-0.0f - sqrt((_9934 + _9827) * _9934)) / (_9934 + _9797);
      _9941 = (_9924 > _9940);
      if (_9941) {
        _9963 = ((exp2(log2(saturate((_9924 - _9940) / (1.0f - _9940))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9963 = ((exp2(log2(saturate((_9940 - _9924) / (_9940 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9965 = (exp2(log2(saturate((_9927 + -16.0f) / _9820)) * 0.5f) * 0.96875f) + 0.015625f;
      _9970 = (1.0f - exp2(-1.1541561f - (dot(float3(_9919, _9920, _9921), float3(_9793, _9794, _9795)) * 4.039546f))) * 1.0280913f;
      _9971 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _9963, _9970), 0.0f);
      _9975 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _9963, _9970), 0.0f);
      _9985 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _9963, _9970), 0.0f);
      _9989 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _9963, _9970), 0.0f);
      _10002 = dot(float3(_9790, _9799, _9791), float3(_110, _111, _112));
      _10003 = _10002 / _9805;
      _10004 = _9786 - _161;
      _10005 = _10004 * _110;
      _10006 = _10004 * _111;
      _10007 = _10004 * _112;
      _10013 = sqrt(((_10005 * _10005) + (_10006 * _10006)) + (_10007 * _10007));
      _10014 = _rayleighScaledHeight;
      _10015 = _mieScaledHeight;
      _10020 = sqrt((0.5f / _10014) * _9805);
      _10021 = sqrt((0.5f / _10015) * _9805);
      _10023 = (_10013 + _10002) / _9805;
      _10024 = _10020 * _10003;
      _10025 = _10023 * _10020;
      _10026 = _10021 * _10003;
      _10027 = _10023 * _10021;
      _10048 = (float)((int)((int)((int)(uint)((int)(_10024 > 0.0f))) - (int)((int)(uint)((int)(_10024 < 0.0f)))));
      _10049 = (float)((int)((int)((int)(uint)((int)(_10025 > 0.0f))) - (int)((int)(uint)((int)(_10025 < 0.0f)))));
      _10050 = (float)((int)((int)((int)(uint)((int)(_10026 > 0.0f))) - (int)((int)(uint)((int)(_10026 < 0.0f)))));
      _10051 = (float)((int)((int)((int)(uint)((int)(_10027 > 0.0f))) - (int)((int)(uint)((int)(_10027 < 0.0f)))));
      _10052 = _10024 * _10024;
      _10053 = _10026 * _10026;
      _10054 = (_10049 > _10048);
      if (_10054) {
        _10059 = exp2(_10052 * 1.442695f);
      } else {
        _10059 = 0.0f;
      }
      _10060 = (_10051 > _10050);
      if (_10060) {
        _10065 = exp2(_10053 * 1.442695f);
      } else {
        _10065 = 0.0f;
      }
      _10096 = -0.0f - _10013;
      _10102 = ((_10013 / (_9805 * 2.0f)) + _10003) * 1.442695f;
      _10109 = _9805 * 6.2831f;
      _10114 = _9797 - _9805;
      _10121 = exp2((_10114 / _10014) * 1.442695f) * sqrt(_10014 * _10109);
      _10122 = dot(float2((_10048 / (sqrt((_10052 * 1.52f) + 4.0f) + (abs(_10024) * 2.3193f))), (exp2(_10102 * (_10096 / _10014)) * (_10049 / (sqrt(((_10025 * _10025) * 1.52f) + 4.0f) + (abs(_10025) * 2.3193f))))), float2(1.0f, -1.0f));
      _10123 = dot(float2((_10050 / (sqrt((_10053 * 1.52f) + 4.0f) + (abs(_10026) * 2.3193f))), (exp2(_10102 * (_10096 / _10015)) * (_10051 / (sqrt(((_10027 * _10027) * 1.52f) + 4.0f) + (abs(_10027) * 2.3193f))))), float2(1.0f, -1.0f));
      _10126 = (_10122 + _10059) * _10121;
      _10128 = _rayleighScatteringColor;
      _10140 = _mieAerosolDensity;
      _10141 = _mieAerosolAbsorption;
      _10146 = ((_10141 + 1.0f) * _10140) * ((sqrt(_10015 * _10109) * 2e-05f) * exp2((_10114 / _10015) * 1.442695f));
      _10147 = _10146 * (_10123 + _10065);
      _10148 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10152 = (((float)((uint)((uint)(((uint)((uint)(_10128)) >> 16) & 255)))) * 1.9607843e-07f) + (_10148 * SKY_OZONE_1);
      _10155 = (((float)((uint)((uint)(((uint)((uint)(_10128)) >> 8) & 255)))) * 1.9607843e-07f) + (_10148 * SKY_OZONE_2);
      _10158 = (((float)((uint)((uint)(_10128 & 255)))) * 1.9607843e-07f) + (_10148 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10164 = exp2(((_10152 * _10126) + _10147) * -1.442695f);
      _10165 = exp2(((_10155 * _10126) + _10147) * -1.442695f);
      _10166 = exp2(((_10158 * _10126) + _10147) * -1.442695f);
      _10186 = _moonDirection.x;
      _10187 = _moonDirection.y;
      _10188 = _moonDirection.z;
      _10190 = dot(float3(_110, _111, _112), float3(_10186, _10187, _10188));
      if (_9834) {
        _10212 = ((exp2(log2(saturate((_9811 - _9833) / (1.0f - _9833))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10212 = ((exp2(log2(saturate((_9833 - _9811) / (_9833 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10217 = (1.0f - exp2(-1.1541561f - (dot(float3(_9806, _9807, _9808), float3(_10186, _10187, _10188)) * 4.039546f))) * 1.0280913f;
      _10218 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _10212, _10217), 0.0f);
      _10222 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _10212, _10217), 0.0f);
      _10227 = (_10190 * _10190) + 1.0f;
      _10228 = _10227 * 0.059683103f;
      _10238 = (_10227 / exp2(log2(_9889 - (_9890 * _10190)) * 1.5f)) * _9897;
      _10242 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _10212, _10217), 0.0f);
      _10246 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9858, _10212, _10217), 0.0f);
      if (_9941) {
        _10272 = ((exp2(log2(saturate((_9924 - _9940) / (1.0f - _9940))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10272 = ((exp2(log2(saturate((_9940 - _9924) / (_9940 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10277 = (1.0f - exp2(-1.1541561f - (dot(float3(_9919, _9920, _9921), float3(_10186, _10187, _10188)) * 4.039546f))) * 1.0280913f;
      _10278 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _10272, _10277), 0.0f);
      _10282 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _10272, _10277), 0.0f);
      _10292 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _10272, _10277), 0.0f);
      _10296 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9965, _10272, _10277), 0.0f);
      if (_10054) {
        _10313 = exp2(_10052 * 1.442695f);
      } else {
        _10313 = 0.0f;
      }
      if (_10060) {
        _10318 = exp2(_10053 * 1.442695f);
      } else {
        _10318 = 0.0f;
      }
      _10321 = (_10313 + _10122) * _10121;
      _10322 = _10146 * (_10318 + _10123);
      _10354 = _10164;
      _10355 = _10165;
      _10356 = _10166;
      _10357 = max(0.0f, (((((_9898 * _9871.x) + (_9866.x * _9879)) + _9903.x) + _9908.x) - (_10164 * ((((_9975.x * _9898) + (_9971.x * _9879)) + _9985.x) + _9989.x))));
      _10358 = max(0.0f, (((((_9898 * _9871.y) + (_9866.y * _9879)) + _9903.y) + _9908.y) - (_10165 * ((((_9975.y * _9898) + (_9971.y * _9879)) + _9985.y) + _9989.y))));
      _10359 = max(0.0f, (((((_9898 * _9871.z) + (_9866.z * _9879)) + _9903.z) + _9908.z) - (_10166 * ((((_9975.z * _9898) + (_9971.z * _9879)) + _9985.z) + _9989.z))));
      _10360 = max(0.0f, (((((_10238 * _10222.x) + (_10218.x * _10228)) + _10242.x) + _10246.x) - (exp2((_10322 + (_10321 * _10152)) * -1.442695f) * ((((_10282.x * _10238) + (_10278.x * _10228)) + _10292.x) + _10296.x))));
      _10361 = max(0.0f, (((((_10238 * _10222.y) + (_10218.y * _10228)) + _10242.y) + _10246.y) - (exp2((_10322 + (_10321 * _10155)) * -1.442695f) * ((((_10282.y * _10238) + (_10278.y * _10228)) + _10292.y) + _10296.y))));
      _10362 = max(0.0f, (((((_10238 * _10222.z) + (_10218.z * _10228)) + _10242.z) + _10246.z) - (exp2((_10322 + (_10321 * _10158)) * -1.442695f) * ((((_10282.z * _10238) + (_10278.z * _10228)) + _10292.z) + _10296.z))));
    } else {
      _10354 = 1.0f;
      _10355 = 1.0f;
      _10356 = 1.0f;
      _10357 = 0.0f;
      _10358 = 0.0f;
      _10359 = 0.0f;
      _10360 = 0.0f;
      _10361 = 0.0f;
      _10362 = 0.0f;
    }
    _10365 = _rayleighScatteringColor;
    _10378 = _mieAerosolDensity;
    _10379 = _mieAerosolAbsorption;
    _10385 = _ozoneRatio;
    _10390 = _cloudScatteringCoefficient;
    _10391 = _distanceScale;
    _10396 = ((_10390 / _10391) * (_9774 + _9773)) + (((_9772 * 2e-05f) * _10378) * (_10379 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _10407 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10365)) >> 16) & 255)))) * 1.9607843e-07f) + (_10385 * SKY_OZONE_1)) * _9771) + _10396) * -1.442695f);
    _10408 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10365)) >> 8) & 255)))) * 1.9607843e-07f) + (_10385 * SKY_OZONE_2)) * _9771) + _10396) * -1.442695f);
    _10409 = exp2((_10396 + (((_10385 * SKY_OZONE_3) + (((float)((uint)((uint)(_10365 & 255)))) * 1.9607843e-07f)) * _9771)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _10428 = (((_10357 * _195) * _10407) + _9768) + (((_10407 * _10360) + _9765) * _257);
    _10429 = (((_10358 * _195) * _10408) + _9769) + (((_10408 * _10361) + _9766) * _257);
    _10430 = (((_10359 * _195) * _10409) + _9770) + (((_10409 * _10362) + _9767) * _257);
    _10431 = _10407 * _10354;
    _10432 = _10408 * _10355;
    _10433 = _10409 * _10356;
    _10465 = _atmosphereSeaBaseline;
    _10467 = _viewPos.y;
    if (!((_10465 - _10467) <= 0.0f)) {
      _10477 = saturate(max(0.0f, ((((_68 * -1e+07f) * _111) - _136) + _10465)) * 2.0f);  // [sem: expr_sat]
      _10486 = (((1.0f - ((_10477 * _10477) * (3.0f - (_10477 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10486 = 1.0f;
    }
    _10491 = (((_10432 * 0.33951f) + (_10431 * 0.61312f)) + (_10433 * 0.04737f));
    _10492 = (((_10432 * 0.91636f) + (_10431 * 0.0702f)) + (_10433 * 0.01345f));
    _10493 = (((_10432 * 0.10958f) + (_10431 * 0.02062f)) + (_10433 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter written to g_texSkyInscatterUAV with
    //              the spectral matrix, on the LUT-driven component only. The triple
    //              (_10428/_10429/_10430) is the sum of two components with different colour status,
    //              so the On arm splits it and converts each with the matrix that suits it.
    //              _rndx_ap_lut_* is the precomputed-LUT aerial term, near minus far already
    //              clamped at zero upstream, weighted by the segment transmittance
    //              (_10407/_10408/_10409) and blended over sun and moon. The LUT stores per-wavelength
    //              Rayleigh radiance at 680/550/440 nm with beta folded in and no colour matrix
    //              applied, so this is exactly the radiance the spectral fit is for. Its converted
    //              result is clamped at zero because the fitted matrix carries negative
    //              off-diagonal terms and in-scatter cannot be negative.
    //              _rndx_ap_acc_* is the ray-march accumulator, which already reached working space
    //              through the in-scatter conversions upstream. It keeps SKY_VAN_DOT, matching the
    //              native second application, so that component's appearance is unchanged.
    //              The adjacent extinction write (_10491/_10492/_10493) is a transmittance and stays
    //              on the vanilla matrix permanently. Each disabled branch is the complete native RGB
    //              expression over the unsplit triple. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_195 = atten * ambient7.y,
    //              _257 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_ap_lut_x = ((_10357 * _195) * _10407) + ((_10407 * _10360) * _257);
    float _rndx_ap_lut_y = ((_10358 * _195) * _10408) + ((_10408 * _10361) * _257);
    float _rndx_ap_lut_z = ((_10359 * _195) * _10409) + ((_10409 * _10362) * _257);
    float _rndx_ap_acc_x = _9768 + (_9765 * _257);
    float _rndx_ap_acc_y = _9769 + (_9766 * _257);
    float _rndx_ap_acc_z = _9770 + (_9767 * _257);
    _10494 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10486 * (max(0.0f, SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(0, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10486 * (((_10429 * 0.33951f) + (_10428 * 0.61312f)) + (_10430 * 0.04737f)));
    _10495 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10486 * (max(0.0f, SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(1, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10486 * (((_10429 * 0.91636f) + (_10428 * 0.0702f)) + (_10430 * 0.01345f)));
    _10496 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10486 * (max(0.0f, SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(2, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10486 * (((_10429 * 0.10958f) + (_10428 * 0.02062f)) + (_10430 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10491 = 1.0f;
    _10492 = 1.0f;
    _10493 = 1.0f;
    _10494 = 0.0f;
    _10495 = 0.0f;
    _10496 = 0.0f;
  }
  _10498 = _sunDirection.y;
  if ((_10498 > 0.0f) || !(and((_111 < 0.0f), (!(_10498 > (_moonDirection.y)))))) {
    _10508 = _10494;
    _10509 = _10495;
    _10510 = _10496;
  } else {
    _10508 = 0.0f;
    _10509 = 0.0f;
    _10510 = 0.0f;
  }
  // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
  // Description: Applies a directional warm/cool hue bias to the final inscatter during the
  //              dawn/dusk window: the sun-facing and away-from-sun hemispheres get distinct horizon
  //              hues (vanilla east and west horizons look nearly identical at sunrise and sunset).
  //              Bias colours come from WeatherInscatterBiasProbe via InscatterColorBiasProbe
  //              (sky_dawn_dusk_common.hlsli / sky_weather_common.hlsli), the attenuated probe
  //              variant, because this shader feeds the GI cubemap and full-strength hues
  //              oversaturate indirect lighting; when Dynamic Dawn/Dusk Hues is additionally active
  //              the warm tint shifts per day cycle. Gated by DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk
  //              Improvements", default On per the addon.cpp settings list); when Off (or
  //              outside the window) the helper returns (1,1,1) and the multiplies are bit-exact
  //              no-ops.
  // [DAWN_DUSK] Inscatter colour bias
  float _viewSunDot = dot(float3(_110, _111, _112), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
  float3 _inscatterBias = InscatterColorBiasProbe(_viewSunDot, _dawnDuskFactor, float3(_10491, _10492, _10493));
  _10508 *= _inscatterBias.x;
  _10509 *= _inscatterBias.y;
  _10510 *= _inscatterBias.z;
  // RenoDX: <<< [Patch: DawnDuskImprovements]
  // RenoDX: >>> [Patch: SnowFogInscatterClamp] [Version: 1.13.00]
  // Description: Clamps the final inscatter luminance to (1 - extinction luminance) * K before the
  //              UAV write, so Mie forward scattering cannot drive massive GI brightness swings in
  //              dense fog and snow weather (vanilla lets inscatter grow unbounded relative to
  //              extinction, producing pulsing whiteouts as the camera or sun angle moves). K = 100
  //              in this offscreen sky probe shader (it feeds the GI cubemap and needs a tighter
  //              budget) and K = 500 in the visible-sky shader
  //              (SkyRenderAtmosphericScattering); the two coefficients are a matched
  //              pair and must be retuned together. Gated by SNOW_FOG_FIX (UI "Snow / Fog Lighting
  //              Fixes", default On per the addon.cpp settings list); when Off the branch is
  //              skipped entirely and the output is bit-exact vanilla.
  //              The shader suppresses inscatter below the sea baseline (_atmosphereSeaBaseline)
  //              down to 0.02x but leaves extinction alone, so below that baseline the clamp is
  //              measuring suppressed inscatter against an unsuppressed threshold and its headroom
  //              widens by up to 50x. It still fires if inscatter is high enough; it is not dead.
  //              This is deliberate and believed harmless: fog and snow weather are not expected
  //              below the baseline, and vanilla already crushes inscatter there. If gameplay
  //              evidence ever shows a playable fog region below the baseline, scale the clamp
  //              threshold by the same suppression factor. The ceiling is floored at zero. The
  //              extinction luminance can exceed 1.0 for near-unity transmittance, so an unfloored
  //              (1 - lum) would be negative and would flip positive inscatter to negative instead
  //              of capping it. The cause is not rounding: the vanilla RGB-to-working-space matrix
  //              applied just above has an un-normalized green row (its coefficients sum to
  //              1.0000100135803223), so with all three transmittances at 1.0 the luminance reaches
  //              about 1.0000072 - roughly 60 ULP past 1, a property of the constants rather than of
  //              float error. In every path traced so far the inscatter is simultaneously zero
  //              there, so the pre-existing (_insc_lum > 0.0001f) test already suppressed the clamp
  //              and no artifact has been observed; this floor is defensive. It does change one
  //              case: if the luminance is NaN the comparison chain now drives the scale to zero
  //              rather than leaving inscatter untouched.
  // [SNOW_FOG_FIX]
  if (SNOW_FOG_FIX == 1.f) {
    float _ext_lum = dot(float3(_10491, _10492, _10493), float3(0.2126f, 0.7152f, 0.0722f));
    float _max_inscatter = max(0.0f, 1.0f - _ext_lum) * 100.0f;
    float _insc_lum = dot(float3(_10508, _10509, _10510), float3(0.2126f, 0.7152f, 0.0722f));
    if (_insc_lum > _max_inscatter && _insc_lum > 0.0001f) {
      float _clamp_scale = _max_inscatter / _insc_lum;
      _10508 *= _clamp_scale;
      _10509 *= _clamp_scale;
      _10510 *= _clamp_scale;
    }
  }
  // RenoDX: <<< [Patch: SnowFogInscatterClamp]
  // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
  // Description: Dawn/dusk GI probe energy reduction sub-feature: scales this probe's
  //              omnidirectional inscatter down toward DAWN_DUSK_GI_ENERGY (hardcoded 0.7f in
  //              shared.h; not a UI setting) at the peak of the dawn/dusk window before it feeds the
  //              GI cubemap. Without it the probe's directionless energy flattens and boosts
  //              indirect light at sunrise/sunset, washing out the directional contrast the
  //              companion SHDirectionalBias/DawnDuskAmbientBoost helpers restore. Gated by
  //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On per the
  //              addon.cpp settings list); when Off the block is skipped entirely, and outside the
  //              window _dawnDuskFactor = 0 makes the lerp identity, so Off is bit-exact vanilla.
  // [DAWN_DUSK_SKY_PROBE_ENERGY] Inscatter Energy Reduction
  if (DAWN_DUSK_IMPROVEMENTS == 1.f && DAWN_DUSK_GI_ENERGY < 1.f) {
    float _energyAtten = lerp(1.f, DAWN_DUSK_GI_ENERGY, _dawnDuskFactor);
    _10508 *= _energyAtten;
    _10509 *= _energyAtten;
    _10510 *= _energyAtten;
  }
  // RenoDX: <<< [Patch: DawnDuskImprovements]
  // RenoDX: >>> [Patch: NightSkyAttenuation] [Version: 1.13.00]
  // Description: Multiplies the final inscatter RGB by a sun-elevation brightness ramp as the last
  //              step before the UAV write (extinction untouched): 10% brightness while the sun is
  //              below ~+5 deg (0.087 rad), ramping to 100% by +10 deg (0.17 rad), unity above
  //              (NightSkyAttenuation, sky_dawn_dusk_common.hlsli). Vanilla scattering brightens the
  //              sky far too early (~3am-4:30am) and keeps it bright well after sunset; this keeps
  //              nights genuinely dark. Gated by NIGHT_SKY_ATTENUATION (UI "Darker Nights/Dawn/Dusk
  //             ", default On per the addon.cpp settings list); when Off the helper returns
  //              exactly 1.0 and the multiplies are bit-exact no-ops.
  // [NIGHT_SKY_ATTENUATION] Reduce sky brightness when sun is below horizon
  {
    float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
    _10508 *= _nightSkyAtten;
    _10509 *= _nightSkyAtten;
    _10510 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10508, _10509, _10510, 0.0f);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10491, _10492, _10493, 1.0f);
}
