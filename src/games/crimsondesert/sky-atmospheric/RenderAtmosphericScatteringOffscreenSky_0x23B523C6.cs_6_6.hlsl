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

RWTexture2D<float4> __3__38__0__1__g_texSkyInscatterUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_texSkyExtinctionUAV : register(u3, space38);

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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b18, space35) {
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
  float _5711;
  float _5818;
  float _5858;
  float _5872;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5877;
  float _6087;
  float _6106;
  float _6118;
  float _6132;
  int _6133;
  float _6287;
  float _6288;
  float _6410;
  float _6411;
  float _6412;
  float _6413;
  float _6414;
  float _6415;
  float _6416;
  float _6421;
  float _6422;
  float _6423;
  float _6424;
  float _6436;
  float _6437;
  float _6438;
  float _6439;
  float _6440;
  float _6441;
  float _6442;
  float _6467;
  float _6500;
  float _6508;
  float _6556;
  float _6561;
  float _6565;
  float _6568;
  float _6666;
  float _6667;
  float _6668;
  int _6713;
  float _6723;
  float _6724;
  int _6725;
  float _6790;
  float _6791;
  float _6795;
  float _6796;
  float _6826;
  int _6838;
  float _6839;
  float _6840;
  int _6841;
  float _6981;
  float _6982;
  bool _7012;
  float _7013;
  float _7014;
  float _7021;
  float _7022;
  int _7023;
  float _7027;
  float _7028;
  int _7029;
  float _7031;
  float _7032;
  int _7033;
  float _7058;
  float _7059;
  float _7060;
  float _7061;
  float _7062;
  float _7063;
  float _7064;
  float _7065;
  float _7066;
  int _7067;
  float _7295;
  float _7330;
  float _7331;
  float _7343;
  int _7344;
  float _7498;
  float _7499;
  float _7621;
  float _7622;
  float _7623;
  float _7624;
  float _7625;
  float _7626;
  float _7627;
  float _7632;
  float _7633;
  float _7634;
  float _7635;
  float _7647;
  float _7648;
  float _7649;
  float _7650;
  float _7651;
  float _7652;
  float _7653;
  float _7678;
  float _7711;
  float _7719;
  float _7768;
  float _7773;
  float _7777;
  float _7780;
  float _7800;
  float _7812;
  float _8025;
  float _8047;
  float _8059;
  float _8068;
  int _8069;
  float _8222;
  float _8223;
  float _8345;
  float _8346;
  float _8347;
  float _8348;
  float _8349;
  float _8350;
  float _8351;
  float _8356;
  float _8357;
  float _8358;
  float _8359;
  float _8371;
  float _8372;
  float _8373;
  float _8374;
  float _8375;
  float _8376;
  float _8377;
  float _8402;
  float _8435;
  float _8443;
  float _8493;
  float _8498;
  float _8502;
  float _8505;
  float _8684;
  float _8706;
  float _8716;
  float _8722;
  int _8723;
  float _8876;
  float _8877;
  float _8999;
  float _9000;
  float _9001;
  float _9002;
  float _9003;
  float _9004;
  float _9005;
  float _9010;
  float _9011;
  float _9012;
  float _9013;
  float _9025;
  float _9026;
  float _9027;
  float _9028;
  float _9029;
  float _9030;
  float _9031;
  float _9056;
  float _9089;
  float _9097;
  float _9147;
  float _9152;
  float _9156;
  float _9159;
  float _9166;
  float _9167;
  float _9212;
  float _9243;
  float _9256;
  float _9597;
  float _9598;
  float _9599;
  float _9600;
  float _9601;
  float _9602;
  float _9603;
  float _9604;
  float _9605;
  float _9606;
  float _9607;
  float _9688;
  float _9795;
  float _9891;
  float _9897;
  float _10044;
  float _10104;
  float _10145;
  float _10150;
  float _10186;
  float _10187;
  float _10188;
  float _10189;
  float _10190;
  float _10191;
  float _10192;
  float _10193;
  float _10194;
  float _10318;
  float _10323;
  float _10324;
  float _10325;
  float _10326;
  float _10327;
  float _10328;
  float _10340;
  float _10341;
  float _10342;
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
  float4 _5687;
  float _5696;
  float _5699;
  float _5703;
  float _5712;
  float _5713;
  float _5715;
  float _5716;
  float _5741;
  int _5744;
  float _5753;
  float _5756;
  float _5757;
  float _5758;
  float _5760;
  float _5761;
  float _5763;
  float _5764;
  float _5765;
  float _5766;
  float _5767;
  float _5770;
  float _5772;
  float _5773;
  float _5774;
  float _5777;
  float _5780;
  float _5788;
  float _5795;
  bool _5796;
  float _5820;
  float4 _5828;
  float _5833;
  float _5834;
  float _5835;
  float4 _5864;
  float _5879;
  float _5880;
  float _5881;
  float _5883;
  float _5884;
  float _5885;
  float _5886;
  float _5887;
  float _5889;
  float _5891;
  float _5896;
  float _5897;
  float _5899;
  float _5900;
  float _5901;
  float _5902;
  float _5905;
  float _5906;
  float _5908;
  float _5912;
  float _5913;
  float _5915;
  float _5917;
  float _5918;
  float _5919;
  float _5920;
  float _5921;
  float _5922;
  float _5924;
  float _5925;
  float _5932;
  float _5939;
  float _5944;
  float _5946;
  float _5947;
  float _5948;
  float _5952;
  float _5953;
  float _5954;
  float _5956;
  float _5957;
  float _5958;
  float _5959;
  float _5960;
  float _5967;
  float _5968;
  float _5971;
  float _5974;
  float _5988;
  float _5990;
  float _5994;
  float _5995;
  float _5996;
  float _6006;
  float _6013;
  float _6018;
  float _6020;
  float _6021;
  float _6026;
  float _6035;
  float _6037;
  float _6038;
  float _6039;
  float _6041;
  float _6045;
  float _6046;
  float _6047;
  float _6055;
  float _6062;
  float _6063;
  float _6064;
  float _6088;
  float _6095;
  float _6107;
  float _6110;
  int _6121;
  int _6123;
  int _6128;
  bool _6130;
  float _6142;
  float _6143;
  float _6144;
  float _6146;
  float _6147;
  float _6148;
  float _6150;
  float _6151;
  float _6152;
  float _6154;
  float _6155;
  float _6156;
  float _6160;
  float _6164;
  float _6168;
  float _6170;
  float _6176;
  float _6180;
  float _6183;
  float _6186;
  float _6191;
  float _6220;
  float _6221;
  float _6222;
  float _6224;
  float _6225;
  float _6226;
  float _6227;
  float _6229;
  float _6230;
  float _6231;
  float _6232;
  int _6234;
  int _6235;
  float _6237;
  float _6238;
  float _6239;
  float _6240;
  float _6242;
  float _6243;
  float _6244;
  float _6245;
  float _6247;
  float _6248;
  float _6249;
  float _6250;
  float _6252;
  float _6253;
  float _6254;
  float _6256;
  float _6257;
  float _6258;
  float _6259;
  float _6265;
  float _6289;
  float _6290;
  float _6298;
  float _6303;
  float _6307;
  float _6308;
  bool _6309;
  bool _6310;
  float _6314;
  float _6320;
  float _6323;
  float _6325;
  bool _6328;
  bool _6329;
  bool _6330;
  bool _6331;
  float _6341;
  float _6342;
  float _6353;
  float _6355;
  float _6356;
  float _6357;
  float _6362;
  float _6371;
  float _6374;
  float _6375;
  float _6376;
  float _6387;
  float _6389;
  float _6393;
  float _6400;
  float _6401;
  float _6402;
  float _6405;
  float _6408;
  float _6425;
  float _6426;
  float _6427;
  float _6445;
  float _6449;
  float _6472;
  bool _6475;
  bool _6476;
  bool _6477;
  bool _6478;
  float _6510;
  float _6516;
  float _6521;
  float _6528;
  float _6532;
  int _6562;
  float _6571;
  float _6572;
  float _6575;
  float _6579;
  float _6581;
  float _6582;
  float _6583;
  float _6584;
  float _6585;
  float _6586;
  float _6607;
  float _6613;
  float _6615;
  float _6620;
  float _6623;
  float _6628;
  float _6632;
  float _6633;
  float _6635;
  bool _6638;
  float _6639;
  float _6640;
  float _6641;
  bool _6642;
  float _6651;
  float _6654;
  float _6660;
  float _6681;
  float _6682;
  float _6683;
  float _6688;
  float _6690;
  float _6692;
  float _6698;
  float _6701;
  float _6702;
  float _6706;
  int _6717;
  float _6734;
  float _6735;
  float _6736;
  float _6738;
  float _6739;
  float _6740;
  float _6742;
  float _6743;
  float _6744;
  float _6746;
  float _6747;
  float _6748;
  float _6752;
  float _6756;
  float _6760;
  float2 _6784;
  int _6792;
  float _6805;
  float _6811;
  float _6846;
  float _6847;
  float _6848;
  float _6850;
  float _6851;
  float _6852;
  float _6854;
  float _6855;
  float _6856;
  float _6858;
  float _6859;
  float _6860;
  float _6864;
  float _6868;
  float _6872;
  float _6875;
  float _6878;
  float _6881;
  float _6882;
  float _6888;
  float _6894;
  float _6909;
  float _6910;
  float _6911;
  float _6915;
  float _6916;
  float _6917;
  float _6921;
  float _6922;
  float _6923;
  float _6934;
  float _6935;
  float _6939;
  float _6940;
  float _6942;
  int _6944;
  float _6947;
  float _6948;
  float _6953;
  float _6958;
  float _6959;
  float _6960;
  float _6962;
  float _6983;
  float _6986;
  float _6987;
  float _6988;
  float _6991;
  float _6996;
  float _6999;
  float _7002;
  float _7006;
  float _7009;
  int _7024;
  float _7034;
  float _7038;
  float _7045;
  float _7046;
  int _7071;
  float _7072;
  float _7076;
  float _7080;
  float _7081;
  float _7082;
  float _7084;
  float _7085;
  float _7086;
  float _7087;
  float _7091;
  float _7093;
  float _7097;
  float _7101;
  float _7102;
  bool _7103;
  float _7117;
  float _7119;
  float _7121;
  float _7122;
  float _7123;
  float _7124;
  float _7125;
  float _7126;
  float _7127;
  float _7133;
  float _7140;
  float _7146;
  float _7148;
  float _7149;
  float _7150;
  float _7154;
  float _7155;
  float _7156;
  float _7158;
  float _7159;
  float _7161;
  float _7162;
  float _7163;
  float _7164;
  float _7165;
  float _7172;
  float _7173;
  float _7176;
  float _7179;
  float _7193;
  float _7195;
  float _7199;
  float _7200;
  float _7202;
  float _7212;
  float _7219;
  float _7224;
  float _7226;
  float _7227;
  float _7232;
  float _7241;
  float _7243;
  float _7244;
  float _7245;
  float _7247;
  float _7251;
  float _7252;
  float _7253;
  float _7261;
  float _7269;
  float _7270;
  float _7271;
  float _7272;
  float _7298;
  float _7299;
  float _7304;
  float _7309;
  float _7314;
  int _7333;
  int _7335;
  int _7339;
  bool _7341;
  float _7353;
  float _7354;
  float _7355;
  float _7357;
  float _7358;
  float _7359;
  float _7361;
  float _7362;
  float _7363;
  float _7365;
  float _7366;
  float _7367;
  float _7371;
  float _7375;
  float _7379;
  float _7381;
  float _7387;
  float _7391;
  float _7394;
  float _7397;
  float _7402;
  float _7431;
  float _7432;
  float _7433;
  float _7435;
  float _7436;
  float _7437;
  float _7438;
  float _7440;
  float _7441;
  float _7442;
  float _7443;
  int _7445;
  int _7446;
  float _7448;
  float _7449;
  float _7450;
  float _7451;
  float _7453;
  float _7454;
  float _7455;
  float _7456;
  float _7458;
  float _7459;
  float _7460;
  float _7461;
  float _7463;
  float _7464;
  float _7465;
  float _7467;
  float _7468;
  float _7469;
  float _7470;
  float _7476;
  float _7500;
  float _7501;
  float _7509;
  float _7514;
  float _7518;
  float _7519;
  bool _7520;
  bool _7521;
  float _7525;
  float _7531;
  float _7534;
  float _7536;
  bool _7539;
  bool _7540;
  bool _7541;
  bool _7542;
  float _7552;
  float _7553;
  float _7564;
  float _7566;
  float _7567;
  float _7568;
  float _7573;
  float _7582;
  float _7585;
  float _7586;
  float _7587;
  float _7598;
  float _7600;
  float _7604;
  float _7611;
  float _7612;
  float _7613;
  float _7616;
  float _7619;
  float _7636;
  float _7637;
  float _7638;
  float _7656;
  float _7660;
  float _7683;
  bool _7686;
  bool _7687;
  bool _7688;
  bool _7689;
  float _7721;
  float _7727;
  float _7732;
  float _7740;
  float _7744;
  int _7774;
  float _7782;
  float _7786;
  float _7787;
  float _7801;
  float _7802;
  float _7803;
  float _7804;
  float _7805;
  float _7806;
  float _7807;
  float _7808;
  int _7809;
  float _7814;
  int _7818;
  float _7822;
  float _7823;
  float4 _7831;
  int _7835;
  float _7836;
  float _7837;
  float _7838;
  float _7839;
  float _7843;
  float _7848;
  float _7850;
  float _7852;
  float _7853;
  float _7854;
  float _7855;
  float _7856;
  float _7857;
  float _7858;
  float _7859;
  float _7861;
  float _7867;
  float _7873;
  float _7879;
  float _7881;
  float _7882;
  float _7883;
  float _7887;
  float _7888;
  float _7889;
  float _7891;
  float _7892;
  float _7893;
  float _7894;
  float _7895;
  float _7896;
  float _7897;
  float _7904;
  float _7905;
  float _7908;
  float _7911;
  float _7925;
  float _7927;
  float _7931;
  float _7932;
  float _7934;
  float _7944;
  float _7951;
  float _7956;
  float _7958;
  float _7959;
  float _7964;
  float _7973;
  float _7975;
  float _7976;
  float _7977;
  float _7979;
  float _7983;
  float _7984;
  float _7985;
  float _7993;
  float _8000;
  float _8001;
  float _8002;
  float _8028;
  float _8029;
  float _8036;
  float _8048;
  bool _8049;
  float _8051;
  int _8061;
  bool _8063;
  bool _8066;
  float _8077;
  float _8078;
  float _8079;
  float _8081;
  float _8082;
  float _8083;
  float _8085;
  float _8086;
  float _8087;
  float _8089;
  float _8090;
  float _8091;
  float _8095;
  float _8099;
  float _8103;
  float _8105;
  float _8111;
  float _8115;
  float _8118;
  float _8121;
  float _8126;
  float _8155;
  float _8156;
  float _8157;
  float _8159;
  float _8160;
  float _8161;
  float _8162;
  float _8164;
  float _8165;
  float _8166;
  float _8167;
  int _8169;
  int _8170;
  float _8172;
  float _8173;
  float _8174;
  float _8175;
  float _8177;
  float _8178;
  float _8179;
  float _8180;
  float _8182;
  float _8183;
  float _8184;
  float _8185;
  float _8187;
  float _8188;
  float _8189;
  float _8191;
  float _8192;
  float _8193;
  float _8194;
  float _8200;
  float _8224;
  float _8225;
  float _8233;
  float _8238;
  float _8242;
  float _8243;
  bool _8244;
  bool _8245;
  float _8249;
  float _8255;
  float _8258;
  float _8260;
  bool _8263;
  bool _8264;
  bool _8265;
  bool _8266;
  float _8276;
  float _8277;
  float _8288;
  float _8290;
  float _8291;
  float _8292;
  float _8297;
  float _8306;
  float _8309;
  float _8310;
  float _8311;
  float _8322;
  float _8324;
  float _8328;
  float _8335;
  float _8336;
  float _8337;
  float _8340;
  float _8343;
  float _8360;
  float _8361;
  float _8362;
  float _8380;
  float _8384;
  float _8407;
  bool _8410;
  bool _8411;
  bool _8412;
  bool _8413;
  float _8445;
  float _8451;
  float _8456;
  float _8465;
  float _8469;
  int _8499;
  float _8508;
  float _8509;
  float _8510;
  float _8514;
  float _8519;
  float _8526;
  float _8532;
  float _8538;
  float _8540;
  float _8541;
  float _8542;
  float _8546;
  float _8547;
  float _8548;
  float _8550;
  float _8551;
  float _8552;
  float _8553;
  float _8554;
  float _8555;
  float _8556;
  float _8563;
  float _8564;
  float _8567;
  float _8570;
  float _8584;
  float _8586;
  float _8590;
  float _8591;
  float _8593;
  float _8603;
  float _8610;
  float _8615;
  float _8617;
  float _8618;
  float _8623;
  float _8632;
  float _8634;
  float _8635;
  float _8636;
  float _8638;
  float _8642;
  float _8643;
  float _8644;
  float _8652;
  float _8659;
  float _8660;
  float _8661;
  float _8687;
  float _8688;
  float _8695;
  float _8708;
  bool _8720;
  float _8731;
  float _8732;
  float _8733;
  float _8735;
  float _8736;
  float _8737;
  float _8739;
  float _8740;
  float _8741;
  float _8743;
  float _8744;
  float _8745;
  float _8749;
  float _8753;
  float _8757;
  float _8759;
  float _8765;
  float _8769;
  float _8772;
  float _8775;
  float _8780;
  float _8809;
  float _8810;
  float _8811;
  float _8813;
  float _8814;
  float _8815;
  float _8816;
  float _8818;
  float _8819;
  float _8820;
  float _8821;
  int _8823;
  int _8824;
  float _8826;
  float _8827;
  float _8828;
  float _8829;
  float _8831;
  float _8832;
  float _8833;
  float _8834;
  float _8836;
  float _8837;
  float _8838;
  float _8839;
  float _8841;
  float _8842;
  float _8843;
  float _8845;
  float _8846;
  float _8847;
  float _8848;
  float _8854;
  float _8878;
  float _8879;
  float _8887;
  float _8892;
  float _8896;
  float _8897;
  bool _8898;
  bool _8899;
  float _8903;
  float _8909;
  float _8912;
  float _8914;
  bool _8917;
  bool _8918;
  bool _8919;
  bool _8920;
  float _8930;
  float _8931;
  float _8942;
  float _8944;
  float _8945;
  float _8946;
  float _8951;
  float _8960;
  float _8963;
  float _8964;
  float _8965;
  float _8976;
  float _8978;
  float _8982;
  float _8989;
  float _8990;
  float _8991;
  float _8994;
  float _8997;
  float _9014;
  float _9015;
  float _9016;
  float _9034;
  float _9038;
  float _9061;
  bool _9064;
  bool _9065;
  bool _9066;
  bool _9067;
  float _9099;
  float _9105;
  float _9110;
  float _9119;
  float _9123;
  int _9153;
  float _9168;
  float _9169;
  float _9172;
  float _9180;
  float _9182;
  float _9189;
  float _9214;
  float2 _9217;
  float _9220;
  float2 _9244;
  float _9248;
  float _9249;
  float _9250;
  float _9265;
  float _9266;
  float _9267;
  float _9268;
  float _9269;
  float _9270;
  int _9274;
  float _9277;
  float _9280;
  float _9282;
  float _9286;
  float _9287;
  float _9289;
  float _9290;
  float _9293;
  float _9298;
  float _9299;
  float _9300;
  float _9301;
  float _9302;
  float _9304;
  float _9306;
  float _9309;
  float _9315;
  float _9316;
  float _9317;
  float _9330;
  float _9331;
  float _9332;
  float _9333;
  float _9334;
  float _9335;
  float _9336;
  float _9343;
  float _9347;
  float _9348;
  float _9352;
  float _9356;
  float _9357;
  float _9363;
  float _9370;
  float _9372;
  float _9373;
  float _9374;
  float _9376;
  float _9383;
  float _9385;
  float _9392;
  float _9393;
  float _9395;
  float _9397;
  float _9405;
  float _9409;
  float _9417;
  float _9418;
  float _9419;
  float _9430;
  float _9439;
  float _9440;
  float _9441;
  float _9454;
  float _9455;
  float _9456;
  float _9460;
  float _9465;
  float _9470;
  float _9476;
  float _9477;
  float _9481;
  float _9487;
  float _9491;
  float _9497;
  float _9500;
  float _9504;
  float _9513;
  float _9514;
  float _9515;
  float _9528;
  float _9529;
  float _9530;
  float _9531;
  float _9542;
  float _9547;
  float _9553;
  float _9613;
  float _9614;
  float _9616;
  float _9618;
  float _9622;
  float _9623;
  float _9625;
  float _9626;
  float _9627;
  float _9629;
  float _9630;
  float _9631;
  float _9637;
  float _9638;
  float _9639;
  float _9640;
  float _9643;
  float _9645;
  float _9647;
  float _9648;
  float _9650;
  float _9652;
  float _9658;
  float _9659;
  float _9665;
  bool _9666;
  float _9690;
  float _9695;
  float4 _9698;
  float4 _9703;
  float _9708;
  float _9710;
  float _9711;
  float _9715;
  float _9721;
  float _9722;
  float _9729;
  float _9730;
  float4 _9735;
  float4 _9740;
  float _9744;
  float _9750;
  float _9751;
  float _9752;
  float _9753;
  float _9756;
  float _9759;
  float _9766;
  float _9772;
  bool _9773;
  float _9797;
  float _9802;
  float4 _9803;
  float4 _9807;
  float4 _9817;
  float4 _9821;
  float _9834;
  float _9835;
  float _9836;
  float _9837;
  float _9838;
  float _9839;
  float _9845;
  float _9846;
  float _9847;
  float _9852;
  float _9853;
  float _9855;
  float _9856;
  float _9857;
  float _9858;
  float _9859;
  float _9880;
  float _9881;
  float _9882;
  float _9883;
  float _9884;
  float _9885;
  bool _9886;
  bool _9892;
  float _9928;
  float _9934;
  float _9941;
  float _9946;
  float _9953;
  float _9954;
  float _9955;
  float _9958;
  int _9960;
  float _9972;
  float _9973;
  float _9978;
  float _9979;
  float _9980;
  float _9984;
  float _9987;
  float _9990;
  float _9996;
  float _9997;
  float _9998;
  float _10018;
  float _10019;
  float _10020;
  float _10022;
  float _10049;
  float4 _10050;
  float4 _10054;
  float _10059;
  float _10060;
  float _10070;
  float4 _10074;
  float4 _10078;
  float _10109;
  float4 _10110;
  float4 _10114;
  float4 _10124;
  float4 _10128;
  float _10153;
  float _10154;
  int _10197;
  float _10210;
  float _10211;
  float _10217;
  float _10222;
  float _10223;
  float _10228;
  float _10239;
  float _10240;
  float _10241;
  float _10260;
  float _10261;
  float _10262;
  float _10263;
  float _10264;
  float _10265;
  float _10297;
  float _10299;
  float _10309;
  float _10330;
  float _10334;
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
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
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
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1397 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1390, _1388, ((1.0f - exp2(-1.1541561f - (dot(float3(_1334, _1335, _1336), float3(_1342, _1343, _1344)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1402 = _moonDirection.x;
            _1403 = _moonDirection.y;
            _1404 = _moonDirection.z;
            if (_1366) {
              _1427 = ((exp2(log2(saturate((_1340 - _1365) / (1.0f - _1365))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1427 = ((exp2(log2(saturate((_1365 - _1340) / (_1365 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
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
                            // [sem: expr_sat]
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
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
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
                                      // [sem: expr_sat]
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
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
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
                                  // [sem: expr_sat]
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
                                  // [sem: expr_sat]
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
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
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
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5065 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5062, _5060), 0.0f);
          _5068 = dot(float3(_1334, _1335, _1336), float3(_1448, _1449, _1450));
          if (_5068 > _5037) {
            _5091 = ((exp2(log2(saturate((_5068 - _5037) / (1.0f - _5037))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5091 = ((exp2(log2(saturate((_5037 - _5068) / (_5037 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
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
          float _rndx_cloud_red_2_5335 = CloudReddeningFactor((_5160 * (_5015 + _5191)), _dawnDuskFactor, true);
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
        // [sem: _3__36__0__0__g_texCirrus_SampleBias]
        _5687 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5682, _5683), -1.0f, int2(0, 0));
        _40[0] = _5687.x;
        _40[1] = _5687.y;
        _40[2] = _5687.z;
        _40[3] = _5687.w;
        _5696 = _cloudCirrusDensity;
        _5699 = max(0.01f, ((3.0f - _5696) * 20000.0f));
        _5703 = sqrt((_5669 * _5669) + (_5671 * _5671));
        if (!(_5703 > _5699)) {
          _5711 = (1.0f - cos((1.5707964f / _5699) * _5703));
        } else {
          _5711 = 1.0f;
        }
        _5712 = _5711 * _5696;
        _5713 = _cloudCirrusWeightR;
        _5715 = _cloudCirrusWeightG;
        _5716 = _cloudCirrusWeightB;
        _40[0] = ((_5687.x * _5713) * _5712);
        _40[1] = ((_5712 * _5687.y) * _5715);
        _40[2] = ((_5712 * _5687.z) * _5716);
        _5741 = ((((sin(mad(_5683, -0.6f, (_5682 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5683, 0.8f, (_5682 * 0.6f)) * 3.03f)) + ((sin(_5682 * 1.5f) * 0.5f) * sin(_5683 * 1.5f))) * 1.6000001f) + 1.5f;
        _5744 = (int)(min(max(_5741, 0.0f), 2.0f));
        _5753 = _40[min((uint)(_5744), 3u)];
        _5756 = (((_40[min((uint)(((int)((int)(_5744) + (int)(1)) % (int)(3))), 3u)]) - _5753) * saturate(_5741 - ((float)((int)(_5744))))) + _5753;
        _5757 = _5673 + _139;
        _5758 = _5672 * _5672;
        _5760 = _5674 * _5674;
        _5761 = _5760 + _5758;
        _5763 = sqrt(_5761 + (_5757 * _5757));
        _5764 = _5672 / _5763;
        _5765 = _5757 / _5763;
        _5766 = _5674 / _5763;
        _5767 = _5763 - _5635;
        if (_5767 > 0.0f) {
          _5770 = dot(float3(_5764, _5765, _5766), float3(_110, _111, _112));
          _5772 = _sunDirection.x;
          _5773 = _sunDirection.y;
          _5774 = _sunDirection.z;
          _5777 = _atmosphereThickness;
          _5780 = min(max(_5767, 16.0f), (_5777 + -16.0f));
          _5788 = max(_5780, 0.0f);
          _5795 = (-0.0f - sqrt((_5788 + (_5635 * 2.0f)) * _5788)) / (_5788 + _5635);
          _5796 = (_5770 > _5795);
          if (_5796) {
            _5818 = ((exp2(log2(saturate((_5770 - _5795) / (1.0f - _5795))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5818 = ((exp2(log2(saturate((_5795 - _5770) / (_5795 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5820 = (exp2(log2(saturate((_5780 + -16.0f) / (_5777 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
          _5828 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5820, _5818, ((1.0f - exp2(-1.1541561f - (dot(float3(_5764, _5765, _5766), float3(_5772, _5773, _5774)) * 4.039546f))) * 1.0280913f)), 0.0f);
          _5833 = _moonDirection.x;
          _5834 = _moonDirection.y;
          _5835 = _moonDirection.z;
          if (_5796) {
            _5858 = ((exp2(log2(saturate((_5770 - _5795) / (1.0f - _5795))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5858 = ((exp2(log2(saturate((_5795 - _5770) / (_5795 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
          _5864 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5820, _5858, ((1.0f - exp2(-1.1541561f - (dot(float3(_5764, _5765, _5766), float3(_5833, _5834, _5835)) * 4.039546f))) * 1.0280913f)), 0.0f);
          _5872 = _5828.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5873 = _5828.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5874 = _5828.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5875 = (_5864.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5876 = (_5864.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5877 = (_5864.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
        } else {
          _5872 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5873 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5874 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5875 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5876 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          _5877 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
        }
        _5879 = _moonDirection.x;
        _5880 = _moonDirection.y;
        _5881 = _moonDirection.z;
        _5883 = _sunDirection.x;
        _5884 = _sunDirection.y;
        _5885 = _sunDirection.z;
        _5886 = max(_5767, 0.01f);
        _5887 = -0.0f - _5886;
        _5889 = _rayleighScaledHeight;
        _5891 = _mieScaledHeight;
        _5896 = exp2((_5887 / _5889) * 1.442695f);
        _5897 = exp2((_5887 / _5891) * 1.442695f);
        _5899 = _viewPos.x;
        _5900 = _viewPos.z;
        _5901 = _5672 - _5899;
        _5902 = _5674 - _5900;
        _5905 = (_5901 * _5901) + (_5902 * _5902);
        _5906 = sqrt(_5905);
        _5908 = _cloudAltitude;
        _5912 = max(((_5906 * _5906) + -400000.0f), 0.0f) * 1e-06f;
        _5913 = _5908 - _5912;
        _5915 = _cloudAlpha;
        _5917 = _cloudDetailScale;
        _5918 = _5917 * 0.004f;
        _5919 = _cloudDetailRatio;
        _5920 = _cloudBaseScale;
        _5921 = _5920 * 0.0004f;
        _5922 = _cloudBaseContrast;
        _5924 = _cloudThickness;
        _5925 = _5673 + _5635;
        _5932 = (((-0.0f - _5635) - _5913) + sqrt(_5761 + (_5925 * _5925))) / _5924;
        if (!or((_5932 < 0.0f), (_5932 > 1.0f))) {
          _5939 = _cloudBaseDensity;
          _5944 = _cloudSeed;
          _5946 = _time.x;
          _5947 = _cloudFlow;
          _5948 = _cloudScrollMultiplier;
          _5952 = (((_5947 * 0.001f) * _5948) * _5946) + _5944;
          _5953 = _5673 - _5913;
          _5954 = _5921 * _5672;
          _5956 = _5921 * _5674;
          _5957 = (_5921 * _5953) - _5952;
          _5958 = _5920 * -0.0019999999f;
          _5959 = _5958 * _5678;
          _5960 = _5958 * _5679;
          _5967 = _5921 * _5678;
          _5968 = _5921 * _5679;
          _5971 = (_5967 * -0.9863413f) - (_5968 * 0.3600427f);
          _5974 = (_5967 * 0.3600427f) - (_5968 * 0.9863413f);
          _5988 = 1.0f - sqrt(saturate((1.0f - _5932) * 1.4285715f));
          _5990 = saturate(_5932 * 10.0f);  // [sem: expr_sat]
          _5994 = max((_5988 * 0.5f), ((_5988 * _5988) * _5988));
          _5995 = (_5922 * 10.0f) + 1.0f;
          _5996 = (saturate((_5939 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
          _6006 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5954 * 0.7f) + 0.37f) + _5971), (_5957 + 0.29f), (((_5956 * 0.7f) + 0.71f) + _5974)), 0.0f)).x) + -0.5f) + (_5996 / _5995)) * ((_5922 * 12.857142f) + 1.2857143f)) - _5994) * _5990;
          _6013 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5959 + _5954), _5957, (_5960 + _5956)), 0.0f)).x) + -0.5f) * _5995) + _5996) - _5994) * _5990;
          if (!and((_6006 <= 0.0f), (_6013 <= 0.0f))) {
            _6018 = _5918 * _5672;
            _6020 = _5918 * _5674;
            _6021 = _5918 / _5921;
            _6026 = (_5918 * _5953) - (_6021 * _5952);
            _6035 = saturate(max((_5906 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
            _6037 = 1.884f - (_6035 * 1.413f);
            _6038 = _6037 * _5918;
            _6039 = _6038 * _5672;
            _6041 = _6038 * _5674;
            _6045 = -1.2355001f - (_6035 * 0.7065f);
            _6046 = _5967 * _6045;
            _6047 = _5968 * _6045;
            _6055 = (_6038 * _5953) - ((_5952 * 4.355f) * _6021);
            _6062 = (saturate(_5932 * 4.0f) * 0.8f) + 0.2f;
            _6063 = _5971 * 1.4285715f;
            _6064 = _5974 * 1.4285715f;
            [branch]
            if (_6006 > 0.0f) {
              _6087 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6021 * _6063) + _6018), _6026, ((_6021 * _6064) + _6020)), 0.0f)).x)) * _6062) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6046 + (_6037 * _6063)) * _6021) + _6039), _6055, (((_6047 + (_6037 * _6064)) * _6021) + _6041)), 0.0f)).x));
            } else {
              _6087 = 0.0f;
            }
            _6088 = _6087 * _5919;
            _6095 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6021 * _5959) + _6018), _6026, ((_6021 * _5960) + _6020)), 0.0f)).x)) * _5919) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6046 + (_6037 * _5959)) * _6021) + _6039), _6055, (((_6047 + (_6037 * _5960)) * _6021) + _6041)), 0.0f)).x)) * _6062;
            _6106 = ((1.0f - ((1.0f - saturate((_6013 - _6095) / (1.0f - _6095))) * (1.0f - saturate((_6006 - _6088) / (1.0f - _6088))))) * _5915);
          } else {
            _6106 = 0.0f;
          }
        } else {
          _6106 = 0.0f;
        }
        _6107 = _cloudFadeRange;
        if (_6107 > 1e-05f) {
          _6110 = _cloudNear;
          _6118 = saturate((((1.0f - _6110) * _5906) / max(1e-05f, _6107)) + _6110);  // [sem: expr_sat]
        } else {
          _6118 = 1.0f;  // [sem: expr_sat]
        }
        _6121 = _cloudDensityVolumeInfo.x;
        _6123 = select(((uint)_6121 < (uint)17), _6121, 0);
        if (!or((_494 == 0), (_6123 == 0))) {
          _6128 = _cloudDensityVolumeInfo.y;
          _6130 = ((_6128 & 32) != 0);
          _6132 = 0.0f;
          _6133 = 0;
          while(true) {
            if ((uint)_6133 < (uint)_6123) {
              if (!((((int)((uint)(1) << _6133)) & _494) == 0)) {
                _6142 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[0].x;
                _6143 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[1].x;
                _6144 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[2].x;
                _6146 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[0].y;
                _6147 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[1].y;
                _6148 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[2].y;
                _6150 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[0].z;
                _6151 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[1].z;
                _6152 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[2].z;
                _6154 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[0].w;
                _6155 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[1].w;
                _6156 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6133]._relativeWorldToLocal)[2].w;
                _6160 = mad(_6150, _5674, mad(_6146, _5673, (_6142 * _5672))) + _6154;
                _6164 = mad(_6151, _5674, mad(_6147, _5673, (_6143 * _5672))) + _6155;
                _6168 = mad(_6152, _5674, mad(_6148, _5673, (_6144 * _5672))) + _6156;
                _6170 = abs(_6164);
                _6176 = max((abs(_6160) + -0.5f), max((_6170 + -0.5f), (abs(_6168) + -0.5f)));
                if (!(_6176 >= 0.0f)) {
                  _6180 = __3__37__0__0__g_cloudDensityVolumes[_6133]._shapeParameter.y;
                  _6183 = max((saturate(_6180) * 0.5f), 0.0001f);
                  _6186 = saturate((_6183 + _6176) / _6183);  // [sem: expr_sat]
                  _6191 = 1.0f - ((_6186 * _6186) * (3.0f - (_6186 * 2.0f)));
                  if (!(_6191 <= 0.0f)) {
                    bool __defer_6193_6219 = false;
                    if (!(_6130) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6160 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6164 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6168 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6133)) << 3))), 0))).x) > 0.5f)) {
                      __defer_6193_6219 = true;
                    } else {
                      _6561 = _6132;
                    }
                    if (__defer_6193_6219) {
                      _6220 = __3__37__0__0__g_cloudDensityVolumes[_6133]._shapeParameter.x;
                      _6221 = __3__37__0__0__g_cloudDensityVolumes[_6133]._shapeParameter.z;
                      _6222 = __3__37__0__0__g_cloudDensityVolumes[_6133]._shapeParameter.w;
                      _6224 = __3__37__0__0__g_cloudDensityVolumes[_6133]._macroNoiseParameter.x;
                      _6225 = __3__37__0__0__g_cloudDensityVolumes[_6133]._macroNoiseParameter.y;
                      _6226 = __3__37__0__0__g_cloudDensityVolumes[_6133]._macroNoiseParameter.z;
                      _6227 = __3__37__0__0__g_cloudDensityVolumes[_6133]._macroNoiseParameter.w;
                      _6229 = __3__37__0__0__g_cloudDensityVolumes[_6133]._detailNoiseParameter.x;
                      _6230 = __3__37__0__0__g_cloudDensityVolumes[_6133]._detailNoiseParameter.y;
                      _6231 = __3__37__0__0__g_cloudDensityVolumes[_6133]._detailNoiseParameter.z;
                      _6232 = __3__37__0__0__g_cloudDensityVolumes[_6133]._detailNoiseParameter.w;
                      _6234 = __3__37__0__0__g_cloudDensityVolumes[_6133]._modeParameter.x;
                      _6235 = __3__37__0__0__g_cloudDensityVolumes[_6133]._modeParameter.y;
                      _6237 = __3__37__0__0__g_cloudDensityVolumes[_6133]._vortexParameter.x;
                      _6238 = __3__37__0__0__g_cloudDensityVolumes[_6133]._vortexParameter.y;
                      _6239 = __3__37__0__0__g_cloudDensityVolumes[_6133]._vortexParameter.z;
                      _6240 = __3__37__0__0__g_cloudDensityVolumes[_6133]._vortexParameter.w;
                      _6242 = __3__37__0__0__g_cloudDensityVolumes[_6133]._spiralParameter.x;
                      _6243 = __3__37__0__0__g_cloudDensityVolumes[_6133]._spiralParameter.y;
                      _6244 = __3__37__0__0__g_cloudDensityVolumes[_6133]._spiralParameter.z;
                      _6245 = __3__37__0__0__g_cloudDensityVolumes[_6133]._spiralParameter.w;
                      _6247 = __3__37__0__0__g_cloudDensityVolumes[_6133]._animationParameter.x;
                      _6248 = __3__37__0__0__g_cloudDensityVolumes[_6133]._animationParameter.y;
                      _6249 = __3__37__0__0__g_cloudDensityVolumes[_6133]._animationParameter.z;
                      _6250 = __3__37__0__0__g_cloudDensityVolumes[_6133]._animationParameter.w;
                      _6252 = __3__37__0__0__g_cloudDensityVolumes[_6133]._flowParameter.x;
                      _6253 = __3__37__0__0__g_cloudDensityVolumes[_6133]._flowParameter.y;
                      _6254 = __3__37__0__0__g_cloudDensityVolumes[_6133]._flowParameter.z;
                      _6256 = __3__37__0__0__g_cloudDensityVolumes[_6133]._tornadoParameter.x;
                      _6257 = __3__37__0__0__g_cloudDensityVolumes[_6133]._tornadoParameter.y;
                      _6258 = __3__37__0__0__g_cloudDensityVolumes[_6133]._tornadoParameter.z;
                      _6259 = __3__37__0__0__g_cloudDensityVolumes[_6133]._tornadoParameter.w;
                      bool __defer_6219_6296 = false;
                      if (_6130) {
                        __defer_6219_6296 = true;
                      } else {
                        _6265 = (max(_6225, 0.0f) * 0.5f) + (max(_6222, 0.0001f) - _6221);
                        if (_6234 == 1) {
                          _6287 = (((_6265 + 1.001f) + max(_6247, 0.0f)) + (max(_6240, 0.0f) * 0.5f));
                          _6288 = (1.0f / max(max(_6243, _6244), 0.0001f));
                        } else {
                          if (_6234 == 2) {
                            _6287 = ((_6265 + 0.001f) + max(max(_6256, _6257), 0.0001f));
                            _6288 = 0.0f;
                          } else {
                            _6287 = (_6265 + 1.001f);
                            _6288 = 1.0f;
                          }
                        }
                        _6289 = _6287 * 0.5f;
                        _6290 = _6288 * _6164;
                        if (_6289 > 0.0f) {
                          if (dot(float3(_6160, _6290, _6168), float3(_6160, _6290, _6168)) < (_6289 * _6289)) {
                            __defer_6219_6296 = true;
                          } else {
                            _6561 = _6132;
                          }
                        } else {
                          _6561 = _6132;
                        }
                      }
                      if (__defer_6219_6296) {
                        _6298 = _time.x;
                        _6303 = sqrt((_6168 * _6168) + (_6160 * _6160)) * 2.0f;
                        _6307 = saturate(1.0f - (_6303 / max(_6238, 0.0001f)));  // [sem: expr_sat]
                        _6308 = _6298 * _6250;
                        _6309 = (_6234 == 1);
                        _6310 = (_6234 == 2);
                        bool __defer_6296_6420 = false;
                        bool __defer_6296_6409 = false;
                        if (_6309) {
                          _6387 = exp2(log2(_6307) * max(_6245, 0.0001f));
                          _6389 = max(_6244, 0.0001f);
                          _6393 = _6164 / (((max(_6243, 0.0001f) - _6389) * _6387) + _6389);
                          _6400 = (((_6307 * _6307) * _6237) * ((_6303 * _6239) + _6164)) - (_6307 * _6308);
                          _6401 = sin(_6400);
                          _6402 = cos(_6400);
                          _6405 = (_6402 * _6160) - (_6401 * _6168);
                          _6408 = (_6402 * _6168) + (_6401 * _6160);
                          if (_6310) {
                            _6410 = 0.0f;
                            _6411 = 1.0f;
                            _6412 = _6387;
                            _6413 = _6307;
                            _6414 = _6405;
                            _6415 = _6393;
                            _6416 = _6408;
                            __defer_6296_6409 = true;
                          } else {
                            _6421 = _6387;
                            _6422 = _6405;
                            _6423 = _6393;
                            _6424 = _6408;
                            __defer_6296_6420 = true;
                          }
                        } else {
                          if (_6310) {
                            _6314 = saturate(_6164 + 0.5f);  // [sem: expr_sat]
                            _6320 = max(_6256, 0.0001f);
                            _6323 = ((max(_6257, 0.0001f) - _6320) * exp2(log2(_6314) * max(_6258, 0.0001f))) + _6320;
                            _6325 = atan(_6168 / _6160);
                            _6328 = (_6160 < 0.0f);
                            _6329 = (_6160 == 0.0f);
                            _6330 = (_6168 >= 0.0f);
                            _6331 = (_6168 < 0.0f);
                            _6341 = max(((float)((uint)((uint)(_6235)))), 1.0f);
                            _6342 = _6314 * _6239;
                            _6353 = _6323 * _6232;
                            _6355 = max((_6323 - _6353), 0.0f);
                            _6356 = _6303 - _6355;
                            _6357 = _6355 * (acos(min(max(cos(((((_6342 * -6.2831855f) - _6308) + select(and(_6329, _6330), 1.5707964f, select(and(_6329, _6331), -1.5707964f, select(and(_6328, _6331), (_6325 + -3.1415927f), select(and(_6328, _6330), (_6325 + 3.1415927f), _6325))))) * _6341) + _6242), -1.0f), 1.0f)) / _6341);
                            _6362 = _6303 - _6323;
                            _6371 = saturate(1.0f - (_6303 / _6323));  // [sem: expr_sat]
                            _6374 = ((_6371 + _6342) * _6237) - _6308;
                            _6375 = sin(_6374);
                            _6376 = cos(_6374);
                            _6410 = ((saturate(_6240) * (((-0.0f - _6362) - _6353) + sqrt((_6356 * _6356) + (_6357 * _6357)))) + _6362);
                            _6411 = _6323;
                            _6412 = 0.0f;
                            _6413 = _6371;
                            _6414 = ((_6376 * _6160) - (_6375 * _6168));
                            _6415 = _6164;
                            _6416 = ((_6376 * _6168) + (_6375 * _6160));
                            __defer_6296_6409 = true;
                          } else {
                            _6421 = 0.0f;
                            _6422 = _6160;
                            _6423 = _6164;
                            _6424 = _6168;
                            __defer_6296_6420 = true;
                          }
                        }
                        if (__defer_6296_6409) {
                          _6436 = _6411;
                          _6437 = _6412;
                          _6438 = _6413;
                          _6439 = _6414;
                          _6440 = _6415;
                          _6441 = _6416;
                          _6442 = max(_6410, ((_6170 * 2.0f) + -1.0f));
                        }
                        if (__defer_6296_6420) {
                          _6425 = _6422 * 2.0f;
                          _6426 = _6423 * 2.0f;
                          _6427 = _6424 * 2.0f;
                          _6436 = 1.0f;
                          _6437 = _6421;
                          _6438 = _6307;
                          _6439 = _6422;
                          _6440 = _6423;
                          _6441 = _6424;
                          _6442 = (sqrt(((_6426 * _6426) + (_6425 * _6425)) + (_6427 * _6427)) + -1.0f);
                        }
                        if (_6225 > 0.0f) {
                          _6445 = _6298 * _6248;
                          _6449 = max(_6224, 0.0001f);
                          _6467 = (_6442 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6445 * _6252) + _6226) + (_6449 * _6439)), (((_6445 * _6253) + _6227) + (_6449 * _6440)), (((_6445 * _6254) + _6231) + (_6449 * _6441))), 0.0f)).x) + -0.5f) * _6225));
                        } else {
                          _6467 = _6442;
                        }
                        if (and(_6309, (_6240 > 0.0f))) {
                          _6472 = atan(_6168 / _6160);
                          _6475 = (_6160 < 0.0f);
                          _6476 = (_6160 == 0.0f);
                          _6477 = (_6168 >= 0.0f);
                          _6478 = (_6168 < 0.0f);
                          _6500 = (_6467 - (((_6240 * 0.5f) * _6438) * cos(((((_6303 * _6239) - _6308) + select(and(_6476, _6477), 1.5707964f, select(and(_6476, _6478), -1.5707964f, select(and(_6475, _6478), (_6472 + -3.1415927f), select(and(_6475, _6477), (_6472 + 3.1415927f), _6472))))) * max(((float)((uint)((uint)(_6235)))), 1.0f)) + _6242)));
                        } else {
                          _6500 = _6467;
                        }
                        if (and(_6310, (_6259 > 0.0f))) {
                          _6508 = max(_6500, ((_6436 * _6259) - _6303));
                        } else {
                          _6508 = _6500;
                        }
                        _6510 = max(_6222, 0.0001f);
                        _6516 = saturate((((_6221 - (_6437 * _6247)) + _6508) + _6510) / (_6510 * 2.0f));  // [sem: expr_sat]
                        _6521 = 1.0f - ((_6516 * _6516) * (3.0f - (_6516 * 2.0f)));
                        if (!or((_6521 >= 1.0f), or((_6230 <= 0.0f), (_6521 <= 0.0f)))) {
                          _6528 = _6298 * _6249;
                          _6532 = max(_6229, 0.0001f);
                          // [sem: expr_sat]
                          _6556 = saturate(_6521 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6528 * _6252) + _6226) + (_6532 * _6439)), (((_6528 * _6253) + _6227) + (_6532 * _6440)), (((_6528 * _6254) + _6231) + (_6532 * _6441))), 0.0f)).x) * _6230) * saturate(1.0f - abs((_6521 * 2.0f) + -1.0f))));
                        } else {
                          _6556 = _6521;  // [sem: expr_sat]
                        }
                        _6561 = (((_6191 * _6220) * _6556) + _6132);
                      }
                    }
                  } else {
                    _6561 = _6132;
                  }
                } else {
                  _6561 = _6132;
                }
              } else {
                _6561 = _6132;
              }
              _6562 = (int)(_6133) + (int)(1);
              if ((uint)_6562 < (uint)16) {
                _6132 = _6561;
                _6133 = _6562;
                continue;
              } else {
                _6565 = _6561;
              }
            } else {
              _6565 = _6132;
            }
            break;
            break;
          }
          _6568 = saturate(_6565);  // [sem: _6565_sat]
        } else {
          _6568 = 0.0f;  // [sem: _6565_sat]
        }
        _6571 = _viewPos.y;
        _6572 = _5673 - _6571;
        _6575 = sqrt(_5905 + (_6572 * _6572));
        _6579 = _heightFogScale;
        _6581 = max(1e-06f, (_6579 * 0.0025f));
        _6582 = _6581 * _5678;
        _6583 = _6581 * _5679;
        _6584 = _6581 * _5672;
        _6585 = _6581 * _5673;
        _6586 = _6581 * _5674;
        // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
        _6607 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6584 * 6.393882f) - (_6582 * 1.871f)), (_6585 * 6.393882f), ((_6586 * 6.393882f) - (_6583 * 1.871f))), 0.0f);
        _6613 = _heightFogNoiseRange_reserved.x;
        _6615 = saturate(1.0f - _6613);  // [sem: expr_sat]
        _6620 = _heightFogBaseline;
        _6623 = _heightFogFalloff;
        _6628 = _heightFogDensity;
        _6632 = (((saturate(_6575 * 0.0078125f) * 2.0f) * exp2((_6623 * -0.14426951f) * max(0.001f, (_5886 - _6620)))) * ((((1.0f - _6615) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6584 * 0.5127f) - _6582), (_6585 * 0.5127f), ((_6586 * 0.5127f) - _6583)), 0.0f)).x))) * (((0.5f - _6607.x) * saturate((_6575 + -300.0f) * 0.0025f)) + _6607.x)) + _6615)) * _6628;
        _6633 = _5673 - _5908;
        _6635 = (_6633 + _5912) / _5924;
        _6638 = or((_5884 > 0.0f), (_5884 > _5880));
        _6639 = select(_6638, _5883, _5879);
        _6640 = select(_6638, _5884, _5880);
        _6641 = select(_6638, _5885, _5881);
        _6642 = (_6640 > 0.0f);
        _6651 = ((0.5f - (((float)((int)((int)((int)(uint)(_6642)) - (int)((int)(uint)((int)(_6640 < 0.0f)))))) * 0.5f)) * _5924) + _5913;
        if (_5673 < _5913) {
          _6654 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6639, _6640, _6641));
          _6660 = select((abs(_6654) < 1e-08f), 1e+08f, ((_6651 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5672, _5673, _5674))) / _6654));
          _6666 = ((_6660 * _6639) + _5672);
          _6667 = _6651;
          _6668 = ((_6660 * _6641) + _5674);
        } else {
          _6666 = _5672;
          _6667 = _5673;
          _6668 = _5674;
        }
        _6681 = _cloudScatteringCoefficient;
        _6682 = _distanceScale;
        _6683 = _6681 / _6682;
        _6688 = abs(_6640);
        _6690 = saturate(_6688 * 4.0f);  // [sem: expr_sat]
        _6692 = (_6690 * _6690) * exp2(((_6682 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6666 - _5899) * 5e-05f) + 0.5f), ((_6667 - _5908) / _5924), (((_6668 - _5900) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6683);
        _6698 = ((1.0f - _6692) * saturate((_6633 - _5924) * 0.1f)) + _6692;
        _6701 = -0.0f - _6683;
        _6702 = (log2(_6698) * 0.6931472f) / _6701;
        _6706 = (log2(max(_6698, 0.5f)) * 0.6931472f) / _6701;
        bool __branch_chain_6665;
        if (and((_6635 >= 0.0f), (_6635 <= 1.0f))) {
          _6713 = 16;
          __branch_chain_6665 = true;
        } else {
          if (_6568 > 0.001f) {
            _6713 = 8;
            __branch_chain_6665 = true;
          } else {
            _9166 = _6702;
            _9167 = _6706;
            __branch_chain_6665 = false;
          }
        }
        if (__branch_chain_6665) {
          if (saturate(_6568 + (_6118 * _6106)) > 0.001f) {
            _6717 = _cloudDensityVolumeInfo.y;
            if (or((!(_6568 > 0.001f)), ((_6713 & _6717) == 0))) {
              _6811 = (_5673 - _5913) / _5924;
              if (and(and((_6811 >= 0.0f), (_6811 <= 1.0f)), (_6688 > 0.001f))) {
                _6826 = min(300.0f, (((_5913 - _5673) + select(_6642, _5924, 0.0f)) / _6640));
              } else {
                _6826 = 300.0f;
              }
              if (!((uint)((int)((uint)((uint)(_6121)) + (uint)(-1))) > (uint)15)) {
                if ((_6717 & 1) == 0) {
                  _7031 = 0.0f;
                  _7032 = 3.4028235e+38f;
                  _7033 = ((int)((uint)((uint)(1) << (_6121 & 31)) + (uint)(-1)));
                } else {
                  _6838 = 0;
                  _6839 = 3.4028235e+38f;
                  _6840 = 0.0f;
                  _6841 = 0;
                  while(true) {
                    if ((uint)_6838 < (uint)_6121) {
                      _6846 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[0].x;
                      _6847 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[1].x;
                      _6848 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[2].x;
                      _6850 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[0].y;
                      _6851 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[1].y;
                      _6852 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[2].y;
                      _6854 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[0].z;
                      _6855 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[1].z;
                      _6856 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[2].z;
                      _6858 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[0].w;
                      _6859 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[1].w;
                      _6860 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6838]._relativeWorldToLocal)[2].w;
                      _6864 = mad(_6854, _5674, mad(_6850, _5673, (_6846 * _5672))) + _6858;
                      _6868 = mad(_6855, _5674, mad(_6851, _5673, (_6847 * _5672))) + _6859;
                      _6872 = mad(_6856, _5674, mad(_6852, _5673, (_6848 * _5672))) + _6860;
                      _6875 = mad(_6854, _6641, mad(_6850, _6640, (_6846 * _6639)));
                      _6878 = mad(_6855, _6641, mad(_6851, _6640, (_6847 * _6639)));
                      _6881 = mad(_6856, _6641, mad(_6852, _6640, (_6848 * _6639)));
                      _6882 = abs(_6875);
                      bool __defer_6843_6887 = false;
                      if (!(_6882 < 1e-06f) || !(abs(_6864) > 0.5f)) {
                        __defer_6843_6887 = true;
                      } else {
                        _7021 = _6839;
                        _7022 = _6840;
                        _7023 = _6841;
                      }
                      if (__defer_6843_6887) {
                        _6888 = abs(_6878);
                        bool __defer_6887_6893 = false;
                        if (!(_6888 < 1e-06f) || !(abs(_6868) > 0.5f)) {
                          __defer_6887_6893 = true;
                        } else {
                          _7021 = _6839;
                          _7022 = _6840;
                          _7023 = _6841;
                        }
                        if (__defer_6887_6893) {
                          _6894 = abs(_6881);
                          bool __defer_6893_6899 = false;
                          if (!(_6894 < 1e-06f) || !(abs(_6872) > 0.5f)) {
                            __defer_6893_6899 = true;
                          } else {
                            _7021 = _6839;
                            _7022 = _6840;
                            _7023 = _6841;
                          }
                          if (__defer_6893_6899) {
                            _6909 = max(_6882, 1e-06f) * select((_6875 < 0.0f), -1.0f, 1.0f);
                            _6910 = max(_6888, 1e-06f) * select((_6878 < 0.0f), -1.0f, 1.0f);
                            _6911 = max(_6894, 1e-06f) * select((_6881 < 0.0f), -1.0f, 1.0f);
                            _6915 = (-0.5f - _6864) / _6909;
                            _6916 = (-0.5f - _6868) / _6910;
                            _6917 = (-0.5f - _6872) / _6911;
                            _6921 = (0.5f - _6864) / _6909;
                            _6922 = (0.5f - _6868) / _6910;
                            _6923 = (0.5f - _6872) / _6911;
                            _6934 = max(max(max(min(_6915, _6921), min(_6916, _6922)), min(_6917, _6923)), 0.0f);
                            _6935 = min(min(min(max(_6915, _6921), max(_6916, _6922)), max(_6917, _6923)), 3.4028235e+38f);
                            if (!(_6935 < _6934)) {
                              _6939 = __3__37__0__0__g_cloudDensityVolumes[_6838]._shapeParameter.z;
                              _6940 = __3__37__0__0__g_cloudDensityVolumes[_6838]._shapeParameter.w;
                              _6942 = __3__37__0__0__g_cloudDensityVolumes[_6838]._macroNoiseParameter.y;
                              _6944 = __3__37__0__0__g_cloudDensityVolumes[_6838]._modeParameter.x;
                              _6947 = __3__37__0__0__g_cloudDensityVolumes[_6838]._tornadoParameter.x;
                              _6948 = __3__37__0__0__g_cloudDensityVolumes[_6838]._tornadoParameter.y;
                              _6953 = (max(_6942, 0.0f) * 0.5f) + (max(_6940, 0.0001f) - _6939);
                              if (_6944 == 1) {
                                _6958 = __3__37__0__0__g_cloudDensityVolumes[_6838]._animationParameter.x;
                                _6959 = __3__37__0__0__g_cloudDensityVolumes[_6838]._spiralParameter.z;
                                _6960 = __3__37__0__0__g_cloudDensityVolumes[_6838]._spiralParameter.y;
                                _6962 = __3__37__0__0__g_cloudDensityVolumes[_6838]._vortexParameter.w;
                                _6981 = (((_6953 + 1.001f) + max(_6958, 0.0f)) + (max(_6962, 0.0f) * 0.5f));
                                _6982 = (1.0f / max(max(_6960, _6959), 0.0001f));
                              } else {
                                if (_6944 == 2) {
                                  _6981 = ((_6953 + 0.001f) + max(max(_6947, _6948), 0.0001f));
                                  _6982 = 0.0f;
                                } else {
                                  _6981 = (_6953 + 1.001f);
                                  _6982 = 1.0f;
                                }
                              }
                              _6983 = _6981 * 0.5f;
                              if (!(_6983 <= 0.0f)) {
                                _6986 = _6982 * _6868;
                                _6987 = _6982 * _6878;
                                _6988 = dot(float3(_6875, _6987, _6881), float3(_6875, _6987, _6881));
                                _6991 = dot(float3(_6864, _6986, _6872), float3(_6864, _6986, _6872)) - (_6983 * _6983);
                                bool __defer_6985_7011 = false;
                                if (_6988 < 1e-12f) {
                                  _7012 = (_6991 < 0.0f);
                                  _7013 = _6934;
                                  _7014 = _6935;
                                  __defer_6985_7011 = true;
                                } else {
                                  _6996 = dot(float3(_6864, _6986, _6872), float3(_6875, _6987, _6881));
                                  _6999 = (_6996 * _6996) - (_6991 * _6988);
                                  if (!(_6999 < 0.0f)) {
                                    _7002 = sqrt(_6999);
                                    _7006 = max(_6934, (((-0.0f - _6996) - _7002) / _6988));
                                    _7009 = min(_6935, ((_7002 - _6996) / _6988));
                                    _7012 = (_7009 >= _7006);
                                    _7013 = _7006;
                                    _7014 = _7009;
                                    __defer_6985_7011 = true;
                                  } else {
                                    _7021 = _6839;
                                    _7022 = _6840;
                                    _7023 = _6841;
                                  }
                                }
                                if (__defer_6985_7011) {
                                  if (_7012) {
                                    _7021 = min(_6839, _7013);
                                    _7022 = max(_6840, _7014);
                                    _7023 = ((int)(_6841) | (int)((int)((uint)(1) << _6838)));
                                  } else {
                                    _7021 = _6839;
                                    _7022 = _6840;
                                    _7023 = _6841;
                                  }
                                }
                              } else {
                                _7021 = _6839;
                                _7022 = _6840;
                                _7023 = _6841;
                              }
                            } else {
                              _7021 = _6839;
                              _7022 = _6840;
                              _7023 = _6841;
                            }
                          }
                        }
                      }
                      _7024 = (int)(_6838) + (int)(1);
                      if ((uint)_7024 < (uint)16) {
                        _6838 = _7024;
                        _6839 = _7021;
                        _6840 = _7022;
                        _6841 = _7023;
                        continue;
                      } else {
                        _7027 = _7021;
                        _7028 = _7022;
                        _7029 = _7023;
                      }
                    } else {
                      _7027 = _6839;
                      _7028 = _6840;
                      _7029 = _6841;
                    }
                    _7031 = _7027;
                    _7032 = _7028;
                    _7033 = _7029;
                    break;
                  }
                }
              } else {
                _7031 = 3.4028235e+38f;
                _7032 = 0.0f;
                _7033 = 0;
              }
              _7034 = _6826 * 0.2f;
              _7038 = _6826 * 0.1f;
              _7045 = _climateTextureOnePixelMeter.x;
              _7046 = _climateTextureOnePixelMeter.y;
              _7058 = 0.0f;
              _7059 = _7034;
              _7060 = (_7034 * _6639);
              _7061 = (_7034 * _6640);
              _7062 = (_7034 * _6641);
              _7063 = _7038;
              _7064 = ((_7038 * _6639) + _5672);
              _7065 = ((_7038 * _6640) + _5673);
              _7066 = ((_7038 * _6641) + _5674);
              _7067 = 0;
              while(true) {
                _7071 = select(and((_7063 >= _7031), (_7063 <= _7032)), _7033, 0);
                _7072 = _7065 + _5635;
                _7076 = (_7066 * _7066) + (_7064 * _7064);
                _7080 = _earthRadius;
                _7081 = -0.0f - _7080;
                _7082 = sqrt(_7076 + (_7072 * _7072)) - _7080;
                _7084 = _viewPos.x;
                _7085 = _viewPos.z;
                _7086 = _7064 - _7084;
                _7087 = _7066 - _7085;
                _7091 = sqrt((_7086 * _7086) + (_7087 * _7087));
                _7093 = _cloudAltitude;
                _7097 = max(((_7091 * _7091) + -400000.0f), 0.0f) * 1e-06f;
                _7101 = _cloudThickness;
                _7102 = ((_7082 - _7093) + _7097) / _7101;
                _7103 = (_7071 == 0);
                bool __defer_7057_7799 = false;
                bool __defer_7057_7116 = false;
                if (!(_7103) || ((_7103) && (!(or((_7102 < 0.0f), (_7102 > 1.0f)))))) {
                  __defer_7057_7116 = true;
                } else {
                  bool __branch_chain_7108;
                  if (!and((_7063 > _7032), (_7082 > (_7101 + _7093)))) {
                    _7800 = _7058;
                    __branch_chain_7108 = true;
                  } else {
                    if (!(dot(float3(_7064, _7072, _7066), float3(_6639, _6640, _6641)) >= 0.0f)) {
                      _7800 = _7058;
                      __branch_chain_7108 = true;
                    } else {
                      _7812 = _7058;
                      __branch_chain_7108 = false;
                    }
                  }
                  if (__branch_chain_7108) {
                    __defer_7057_7799 = true;
                  }
                }
                if (__defer_7057_7116) {
                  _7117 = _7093 - _7097;
                  _7119 = _cloudAlpha;
                  _7121 = _cloudDetailScale;
                  _7122 = _7121 * 0.004f;
                  _7123 = _cloudDetailRatio;
                  _7124 = _cloudBaseScale;
                  _7125 = _7124 * 0.0004f;
                  _7126 = _cloudBaseContrast;
                  _7127 = _7080 + _7065;
                  _7133 = ((_7081 - _7117) + sqrt(_7076 + (_7127 * _7127))) / _7101;
                  if (!or((_7133 < 0.0f), (_7133 > 1.0f))) {
                    _7140 = _cloudBaseDensity;
                    _7146 = _cloudSeed;
                    _7148 = _time.x;
                    _7149 = _cloudFlow;
                    _7150 = _cloudScrollMultiplier;
                    _7154 = (((_7150 * 0.001f) * _7149) * _7148) + _7146;
                    _7155 = _7065 - _7117;
                    _7156 = _7125 * _7064;
                    _7158 = _7125 * _7066;
                    _7159 = (_7125 * _7155) - _7154;
                    _7161 = _cloudScroll.x;
                    _7162 = _cloudScroll.y;
                    _7163 = _7124 * -0.0019999999f;
                    _7164 = _7161 * _7163;
                    _7165 = _7162 * _7163;
                    _7172 = _7161 * _7125;
                    _7173 = _7162 * _7125;
                    _7176 = (_7172 * -0.9863413f) - (_7173 * 0.3600427f);
                    _7179 = (_7172 * 0.3600427f) - (_7173 * 0.9863413f);
                    _7193 = 1.0f - sqrt(saturate((1.0f - _7133) * 1.4285715f));
                    _7195 = saturate(_7133 * 10.0f);  // [sem: expr_sat]
                    _7199 = max((_7193 * 0.5f), ((_7193 * _7193) * _7193));
                    _7200 = (_7126 * 10.0f) + 1.0f;
                    _7202 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5672 / _7045) + _686) / _695), (1.0f - (((_5674 / _7046) + _687) / _696))), 0.0f))).x) + -1.55f) + (saturate((_7140 * 0.5f) + 0.175f) * 3.0f);
                    _7212 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7156 * 0.7f) + 0.37f) + _7176), (_7159 + 0.29f), (((_7158 * 0.7f) + 0.71f) + _7179)), 0.0f)).x) + -0.5f) + (_7202 / _7200)) * ((_7126 * 12.857142f) + 1.2857143f)) - _7199) * _7195;
                    _7219 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7164 + _7156), _7159, (_7165 + _7158)), 0.0f)).x) + -0.5f) * _7200) + _7202) - _7199) * _7195;
                    if (!and((_7212 <= 0.0f), (_7219 <= 0.0f))) {
                      _7224 = _7122 * _7064;
                      _7226 = _7122 * _7066;
                      _7227 = _7122 / _7125;
                      _7232 = (_7122 * _7155) - (_7227 * _7154);
                      _7241 = saturate(max((_7091 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _7243 = 1.884f - (_7241 * 1.413f);
                      _7244 = _7243 * _7122;
                      _7245 = _7244 * _7064;
                      _7247 = _7244 * _7066;
                      _7251 = -1.2355001f - (_7241 * 0.7065f);
                      _7252 = _7172 * _7251;
                      _7253 = _7173 * _7251;
                      _7261 = (_7244 * _7155) - ((_7154 * 4.355f) * _7227);
                      _7269 = (saturate(_7133 * 4.0f) * 0.8f) + 0.2f;
                      _7270 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7252 + (_7243 * _7164)) * _7227) + _7245), _7261, (((_7253 + (_7243 * _7165)) * _7227) + _7247)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7227 * _7164) + _7224), _7232, ((_7227 * _7165) + _7226)), 0.0f)).x))) * _7269;
                      _7271 = _7176 * 1.4285715f;
                      _7272 = _7179 * 1.4285715f;
                      [branch]
                      if (_7212 > 0.0f) {
                        _7295 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7227 * _7271) + _7224), _7232, ((_7227 * _7272) + _7226)), 0.0f)).x)) * _7269) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7252 + (_7243 * _7271)) * _7227) + _7245), _7261, (((_7253 + (_7243 * _7272)) * _7227) + _7247)), 0.0f)).x));
                      } else {
                        _7295 = 0.0f;
                      }
                      _7298 = ((_7241 * 0.4f) + 0.1f) * _7123;
                      _7299 = _7295 * _7298;
                      _7304 = _7270 * _7298;
                      _7309 = _7295 * _7123;
                      _7314 = _7270 * _7123;
                      _7330 = ((1.0f - ((1.0f - saturate((_7219 - _7304) / (1.0f - _7304))) * (1.0f - saturate((_7212 - _7299) / (1.0f - _7299))))) * _7119);
                      _7331 = ((1.0f - ((1.0f - saturate((_7219 - _7314) / (1.0f - _7314))) * (1.0f - saturate((_7212 - _7309) / (1.0f - _7309))))) * _7119);
                    } else {
                      _7330 = 0.0f;
                      _7331 = 0.0f;
                    }
                  } else {
                    _7330 = 0.0f;
                    _7331 = 0.0f;
                  }
                  _7333 = _cloudDensityVolumeInfo.x;
                  _7335 = select(((uint)_7333 < (uint)17), _7333, 0);
                  if (!or(_7103, (_7335 == 0))) {
                    _7339 = _cloudDensityVolumeInfo.y;
                    _7341 = ((_7339 & 32) != 0);
                    _7343 = 0.0f;
                    _7344 = 0;
                    while(true) {
                      if ((uint)_7344 < (uint)_7335) {
                        if (!((((int)((uint)(1) << _7344)) & _7071) == 0)) {
                          _7353 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[0].x;
                          _7354 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[1].x;
                          _7355 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[2].x;
                          _7357 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[0].y;
                          _7358 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[1].y;
                          _7359 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[2].y;
                          _7361 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[0].z;
                          _7362 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[1].z;
                          _7363 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[2].z;
                          _7365 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[0].w;
                          _7366 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[1].w;
                          _7367 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7344]._relativeWorldToLocal)[2].w;
                          _7371 = mad(_7361, _7066, mad(_7357, _7065, (_7353 * _7064))) + _7365;
                          _7375 = mad(_7362, _7066, mad(_7358, _7065, (_7354 * _7064))) + _7366;
                          _7379 = mad(_7363, _7066, mad(_7359, _7065, (_7355 * _7064))) + _7367;
                          _7381 = abs(_7375);
                          _7387 = max((abs(_7371) + -0.5f), max((_7381 + -0.5f), (abs(_7379) + -0.5f)));
                          if (!(_7387 >= 0.0f)) {
                            _7391 = __3__37__0__0__g_cloudDensityVolumes[_7344]._shapeParameter.y;
                            _7394 = max((saturate(_7391) * 0.5f), 0.0001f);
                            _7397 = saturate((_7394 + _7387) / _7394);  // [sem: expr_sat]
                            _7402 = 1.0f - ((_7397 * _7397) * (3.0f - (_7397 * 2.0f)));
                            if (!(_7402 <= 0.0f)) {
                              bool __defer_7404_7430 = false;
                              if (!(_7341) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7371 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7375 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7379 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7344)) << 3))), 0))).x) > 0.5f)) {
                                __defer_7404_7430 = true;
                              } else {
                                _7773 = _7343;
                              }
                              if (__defer_7404_7430) {
                                _7431 = __3__37__0__0__g_cloudDensityVolumes[_7344]._shapeParameter.x;
                                _7432 = __3__37__0__0__g_cloudDensityVolumes[_7344]._shapeParameter.z;
                                _7433 = __3__37__0__0__g_cloudDensityVolumes[_7344]._shapeParameter.w;
                                _7435 = __3__37__0__0__g_cloudDensityVolumes[_7344]._macroNoiseParameter.x;
                                _7436 = __3__37__0__0__g_cloudDensityVolumes[_7344]._macroNoiseParameter.y;
                                _7437 = __3__37__0__0__g_cloudDensityVolumes[_7344]._macroNoiseParameter.z;
                                _7438 = __3__37__0__0__g_cloudDensityVolumes[_7344]._macroNoiseParameter.w;
                                _7440 = __3__37__0__0__g_cloudDensityVolumes[_7344]._detailNoiseParameter.x;
                                _7441 = __3__37__0__0__g_cloudDensityVolumes[_7344]._detailNoiseParameter.y;
                                _7442 = __3__37__0__0__g_cloudDensityVolumes[_7344]._detailNoiseParameter.z;
                                _7443 = __3__37__0__0__g_cloudDensityVolumes[_7344]._detailNoiseParameter.w;
                                _7445 = __3__37__0__0__g_cloudDensityVolumes[_7344]._modeParameter.x;
                                _7446 = __3__37__0__0__g_cloudDensityVolumes[_7344]._modeParameter.y;
                                _7448 = __3__37__0__0__g_cloudDensityVolumes[_7344]._vortexParameter.x;
                                _7449 = __3__37__0__0__g_cloudDensityVolumes[_7344]._vortexParameter.y;
                                _7450 = __3__37__0__0__g_cloudDensityVolumes[_7344]._vortexParameter.z;
                                _7451 = __3__37__0__0__g_cloudDensityVolumes[_7344]._vortexParameter.w;
                                _7453 = __3__37__0__0__g_cloudDensityVolumes[_7344]._spiralParameter.x;
                                _7454 = __3__37__0__0__g_cloudDensityVolumes[_7344]._spiralParameter.y;
                                _7455 = __3__37__0__0__g_cloudDensityVolumes[_7344]._spiralParameter.z;
                                _7456 = __3__37__0__0__g_cloudDensityVolumes[_7344]._spiralParameter.w;
                                _7458 = __3__37__0__0__g_cloudDensityVolumes[_7344]._animationParameter.x;
                                _7459 = __3__37__0__0__g_cloudDensityVolumes[_7344]._animationParameter.y;
                                _7460 = __3__37__0__0__g_cloudDensityVolumes[_7344]._animationParameter.z;
                                _7461 = __3__37__0__0__g_cloudDensityVolumes[_7344]._animationParameter.w;
                                _7463 = __3__37__0__0__g_cloudDensityVolumes[_7344]._flowParameter.x;
                                _7464 = __3__37__0__0__g_cloudDensityVolumes[_7344]._flowParameter.y;
                                _7465 = __3__37__0__0__g_cloudDensityVolumes[_7344]._flowParameter.z;
                                _7467 = __3__37__0__0__g_cloudDensityVolumes[_7344]._tornadoParameter.x;
                                _7468 = __3__37__0__0__g_cloudDensityVolumes[_7344]._tornadoParameter.y;
                                _7469 = __3__37__0__0__g_cloudDensityVolumes[_7344]._tornadoParameter.z;
                                _7470 = __3__37__0__0__g_cloudDensityVolumes[_7344]._tornadoParameter.w;
                                bool __defer_7430_7507 = false;
                                if (_7341) {
                                  __defer_7430_7507 = true;
                                } else {
                                  _7476 = (max(_7436, 0.0f) * 0.5f) + (max(_7433, 0.0001f) - _7432);
                                  if (_7445 == 1) {
                                    _7498 = (((_7476 + 1.001f) + max(_7458, 0.0f)) + (max(_7451, 0.0f) * 0.5f));
                                    _7499 = (1.0f / max(max(_7454, _7455), 0.0001f));
                                  } else {
                                    if (_7445 == 2) {
                                      _7498 = ((_7476 + 0.001f) + max(max(_7467, _7468), 0.0001f));
                                      _7499 = 0.0f;
                                    } else {
                                      _7498 = (_7476 + 1.001f);
                                      _7499 = 1.0f;
                                    }
                                  }
                                  _7500 = _7498 * 0.5f;
                                  _7501 = _7499 * _7375;
                                  if (_7500 > 0.0f) {
                                    if (dot(float3(_7371, _7501, _7379), float3(_7371, _7501, _7379)) < (_7500 * _7500)) {
                                      __defer_7430_7507 = true;
                                    } else {
                                      _7773 = _7343;
                                    }
                                  } else {
                                    _7773 = _7343;
                                  }
                                }
                                if (__defer_7430_7507) {
                                  _7509 = _time.x;
                                  _7514 = sqrt((_7379 * _7379) + (_7371 * _7371)) * 2.0f;
                                  _7518 = saturate(1.0f - (_7514 / max(_7449, 0.0001f)));  // [sem: expr_sat]
                                  _7519 = _7509 * _7461;
                                  _7520 = (_7445 == 1);
                                  _7521 = (_7445 == 2);
                                  bool __defer_7507_7631 = false;
                                  bool __defer_7507_7620 = false;
                                  if (_7520) {
                                    _7598 = exp2(log2(_7518) * max(_7456, 0.0001f));
                                    _7600 = max(_7455, 0.0001f);
                                    _7604 = _7375 / (((max(_7454, 0.0001f) - _7600) * _7598) + _7600);
                                    _7611 = (((_7518 * _7518) * _7448) * ((_7514 * _7450) + _7375)) - (_7518 * _7519);
                                    _7612 = sin(_7611);
                                    _7613 = cos(_7611);
                                    _7616 = (_7613 * _7371) - (_7612 * _7379);
                                    _7619 = (_7613 * _7379) + (_7612 * _7371);
                                    if (_7521) {
                                      _7621 = 0.0f;
                                      _7622 = 1.0f;
                                      _7623 = _7598;
                                      _7624 = _7518;
                                      _7625 = _7616;
                                      _7626 = _7604;
                                      _7627 = _7619;
                                      __defer_7507_7620 = true;
                                    } else {
                                      _7632 = _7598;
                                      _7633 = _7616;
                                      _7634 = _7604;
                                      _7635 = _7619;
                                      __defer_7507_7631 = true;
                                    }
                                  } else {
                                    if (_7521) {
                                      _7525 = saturate(_7375 + 0.5f);  // [sem: expr_sat]
                                      _7531 = max(_7467, 0.0001f);
                                      _7534 = ((max(_7468, 0.0001f) - _7531) * exp2(log2(_7525) * max(_7469, 0.0001f))) + _7531;
                                      _7536 = atan(_7379 / _7371);
                                      _7539 = (_7371 < 0.0f);
                                      _7540 = (_7371 == 0.0f);
                                      _7541 = (_7379 >= 0.0f);
                                      _7542 = (_7379 < 0.0f);
                                      _7552 = max(((float)((uint)((uint)(_7446)))), 1.0f);
                                      _7553 = _7525 * _7450;
                                      _7564 = _7534 * _7443;
                                      _7566 = max((_7534 - _7564), 0.0f);
                                      _7567 = _7514 - _7566;
                                      _7568 = _7566 * (acos(min(max(cos(((((_7553 * -6.2831855f) - _7519) + select(and(_7540, _7541), 1.5707964f, select(and(_7540, _7542), -1.5707964f, select(and(_7539, _7542), (_7536 + -3.1415927f), select(and(_7539, _7541), (_7536 + 3.1415927f), _7536))))) * _7552) + _7453), -1.0f), 1.0f)) / _7552);
                                      _7573 = _7514 - _7534;
                                      _7582 = saturate(1.0f - (_7514 / _7534));  // [sem: expr_sat]
                                      _7585 = ((_7582 + _7553) * _7448) - _7519;
                                      _7586 = sin(_7585);
                                      _7587 = cos(_7585);
                                      _7621 = ((saturate(_7451) * (((-0.0f - _7573) - _7564) + sqrt((_7567 * _7567) + (_7568 * _7568)))) + _7573);
                                      _7622 = _7534;
                                      _7623 = 0.0f;
                                      _7624 = _7582;
                                      _7625 = ((_7587 * _7371) - (_7586 * _7379));
                                      _7626 = _7375;
                                      _7627 = ((_7587 * _7379) + (_7586 * _7371));
                                      __defer_7507_7620 = true;
                                    } else {
                                      _7632 = 0.0f;
                                      _7633 = _7371;
                                      _7634 = _7375;
                                      _7635 = _7379;
                                      __defer_7507_7631 = true;
                                    }
                                  }
                                  if (__defer_7507_7620) {
                                    _7647 = _7622;
                                    _7648 = _7623;
                                    _7649 = _7624;
                                    _7650 = _7625;
                                    _7651 = _7626;
                                    _7652 = _7627;
                                    _7653 = max(_7621, ((_7381 * 2.0f) + -1.0f));
                                  }
                                  if (__defer_7507_7631) {
                                    _7636 = _7633 * 2.0f;
                                    _7637 = _7634 * 2.0f;
                                    _7638 = _7635 * 2.0f;
                                    _7647 = 1.0f;
                                    _7648 = _7632;
                                    _7649 = _7518;
                                    _7650 = _7633;
                                    _7651 = _7634;
                                    _7652 = _7635;
                                    _7653 = (sqrt(((_7637 * _7637) + (_7636 * _7636)) + (_7638 * _7638)) + -1.0f);
                                  }
                                  if (_7436 > 0.0f) {
                                    _7656 = _7509 * _7459;
                                    _7660 = max(_7435, 0.0001f);
                                    _7678 = (_7653 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7656 * _7463) + _7437) + (_7660 * _7650)), (((_7656 * _7464) + _7438) + (_7660 * _7651)), (((_7656 * _7465) + _7442) + (_7660 * _7652))), 0.0f)).x) + -0.5f) * _7436));
                                  } else {
                                    _7678 = _7653;
                                  }
                                  if (and(_7520, (_7451 > 0.0f))) {
                                    _7683 = atan(_7379 / _7371);
                                    _7686 = (_7371 < 0.0f);
                                    _7687 = (_7371 == 0.0f);
                                    _7688 = (_7379 >= 0.0f);
                                    _7689 = (_7379 < 0.0f);
                                    _7711 = (_7678 - (((_7451 * 0.5f) * _7649) * cos(((((_7514 * _7450) - _7519) + select(and(_7687, _7688), 1.5707964f, select(and(_7687, _7689), -1.5707964f, select(and(_7686, _7689), (_7683 + -3.1415927f), select(and(_7686, _7688), (_7683 + 3.1415927f), _7683))))) * max(((float)((uint)((uint)(_7446)))), 1.0f)) + _7453)));
                                  } else {
                                    _7711 = _7678;
                                  }
                                  if (and(_7521, (_7470 > 0.0f))) {
                                    _7719 = max(_7711, ((_7647 * _7470) - _7514));
                                  } else {
                                    _7719 = _7711;
                                  }
                                  _7721 = max(_7433, 0.0001f);
                                  _7727 = saturate((((_7432 - (_7648 * _7458)) + _7719) + _7721) / (_7721 * 2.0f));  // [sem: expr_sat]
                                  _7732 = 1.0f - ((_7727 * _7727) * (3.0f - (_7727 * 2.0f)));
                                  if (!or((_7732 >= 1.0f), or(or(((_6717 & 2) != 0), (_7441 <= 0.0f)), (_7732 <= 0.0f)))) {
                                    _7740 = _7509 * _7460;
                                    _7744 = max(_7440, 0.0001f);
                                    // [sem: expr_sat]
                                    _7768 = saturate(_7732 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7740 * _7463) + _7437) + (_7744 * _7650)), (((_7740 * _7464) + _7438) + (_7744 * _7651)), (((_7740 * _7465) + _7442) + (_7744 * _7652))), 0.0f)).x) * _7441) * saturate(1.0f - abs((_7732 * 2.0f) + -1.0f))));
                                  } else {
                                    _7768 = _7732;  // [sem: expr_sat]
                                  }
                                  _7773 = (((_7402 * _7431) * _7768) + _7343);
                                }
                              }
                            } else {
                              _7773 = _7343;
                            }
                          } else {
                            _7773 = _7343;
                          }
                        } else {
                          _7773 = _7343;
                        }
                        _7774 = (int)(_7344) + (int)(1);
                        if ((uint)_7774 < (uint)16) {
                          _7343 = _7773;
                          _7344 = _7774;
                          continue;
                        } else {
                          _7777 = _7773;
                        }
                      } else {
                        _7777 = _7343;
                      }
                      break;
                      break;
                    }
                    _7780 = saturate(_7777);  // [sem: _7777_sat]
                  } else {
                    _7780 = 0.0f;  // [sem: _7777_sat]
                  }
                  _7782 = saturate(_7780 + _7330);  // [sem: expr_sat]
                  _7786 = _distanceScale;
                  _7787 = _cloudScatteringCoefficient;
                  _7800 = ((((exp2((((_7058 * -0.0072134747f) * _7059) * _7786) * (_7787 / _7786)) * (saturate(_7780 + _7331) - _7782)) + _7782) * _7059) + _7058);
                  __defer_7057_7799 = true;
                }
                if (__defer_7057_7799) {
                  _7801 = _7063 + _7059;
                  _7802 = _7064 + _7060;
                  _7803 = _7065 + _7061;
                  _7804 = _7066 + _7062;
                  _7805 = _7059 * 1.3f;
                  _7806 = _7060 * 1.3f;
                  _7807 = _7061 * 1.3f;
                  _7808 = _7062 * 1.3f;
                  _7809 = (int)(_7067) + (int)(1);
                  if ((uint)_7809 < (uint)6) {
                    _7058 = _7800;
                    _7059 = _7805;
                    _7060 = _7806;
                    _7061 = _7807;
                    _7062 = _7808;
                    _7063 = _7801;
                    _7064 = _7802;
                    _7065 = _7803;
                    _7066 = _7804;
                    _7067 = _7809;
                    continue;
                  } else {
                    _7812 = _7800;
                  }
                }
                break;
                break;
              }
              _7814 = _distanceScale;
              _7818 = _cloudDensityVolumeInfo.y;
              _7822 = _climateTextureOnePixelMeter.x;
              _7823 = _climateTextureOnePixelMeter.y;
              // [sem: _3__36__0__0__g_climateTex2_sampleLod]
              _7831 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5672 / _7822) + _686) / _695), (1.0f - (((_5674 / _7823) + _687) / _696))), 0.0f);
              _7835 = select(((_7818 & 4) != 0), 1, (((uint)((uint)(_7818)) >> 1) & 1));
              _7836 = _5672 + 50.0f;
              _7837 = _5673 + 200.0f;
              _7838 = _7836 - _7084;
              _7839 = _5674 - _7085;
              _7843 = sqrt((_7838 * _7838) + (_7839 * _7839));
              _7848 = _7093 - (max(((_7843 * _7843) + -400000.0f), 0.0f) * 1e-06f);
              _7850 = _cloudAlpha;
              _7852 = _cloudDetailScale;
              _7853 = _7852 * 0.004f;
              _7854 = _cloudDetailRatio;
              _7855 = _cloudBaseScale;
              _7856 = _7855 * 0.0004f;
              _7857 = _cloudBaseContrast;
              _7858 = _7857 * 10.0f;
              _7859 = _7080 + _7837;
              _7861 = _7859 * _7859;
              _7867 = ((_7081 - _7848) + sqrt(((_7836 * _7836) + _5760) + _7861)) / _7101;
              if (!or((_7867 < 0.0f), (_7867 > 1.0f))) {
                _7873 = _cloudBaseDensity;
                _7879 = _cloudSeed;
                _7881 = _time.x;
                _7882 = _cloudFlow;
                _7883 = _cloudScrollMultiplier;
                _7887 = (((_7883 * 0.001f) * _7882) * _7881) + _7879;
                _7888 = _7837 - _7848;
                _7889 = _7856 * _7836;
                _7891 = _7856 * _5674;
                _7892 = (_7856 * _7888) - _7887;
                _7893 = _cloudScroll.x;
                _7894 = _cloudScroll.y;
                _7895 = _7855 * -0.0019999999f;
                _7896 = _7895 * _7893;
                _7897 = _7895 * _7894;
                _7904 = _7856 * _7893;
                _7905 = _7856 * _7894;
                _7908 = (_7904 * -0.9863413f) - (_7905 * 0.3600427f);
                _7911 = (_7904 * 0.3600427f) - (_7905 * 0.9863413f);
                _7925 = 1.0f - sqrt(saturate((1.0f - _7867) * 1.4285715f));
                _7927 = saturate(_7867 * 10.0f);  // [sem: expr_sat]
                _7931 = max((_7925 * 0.5f), ((_7925 * _7925) * _7925));
                _7932 = _7858 + 1.0f;
                _7934 = (_7831.x + -1.55f) + (saturate((_7873 * 0.5f) + 0.175f) * 3.0f);
                _7944 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7889 * 0.7f) + 0.37f) + _7908), (_7892 + 0.29f), (((_7891 * 0.7f) + 0.71f) + _7911)), 0.0f)).x) + -0.5f) + (_7934 / _7932)) * ((_7857 * 12.857142f) + 1.2857143f)) - _7931) * _7927;
                _7951 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7896 + _7889), _7892, (_7897 + _7891)), 0.0f)).x) + -0.5f) * _7932) + _7934) - _7931) * _7927;
                if (!and((_7944 <= 0.0f), (_7951 <= 0.0f))) {
                  _7956 = _7853 * _7836;
                  _7958 = _7853 * _5674;
                  _7959 = _7853 / _7856;
                  _7964 = (_7853 * _7888) - (_7959 * _7887);
                  _7973 = saturate(max((_7843 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _7975 = 1.884f - (_7973 * 1.413f);
                  _7976 = _7975 * _7853;
                  _7977 = _7976 * _7836;
                  _7979 = _7976 * _5674;
                  _7983 = -1.2355001f - (_7973 * 0.7065f);
                  _7984 = _7904 * _7983;
                  _7985 = _7905 * _7983;
                  _7993 = (_7976 * _7888) - ((_7887 * 4.355f) * _7959);
                  _8000 = (saturate(_7867 * 4.0f) * 0.8f) + 0.2f;
                  _8001 = _7908 * 1.4285715f;
                  _8002 = _7911 * 1.4285715f;
                  [branch]
                  if (_7944 > 0.0f) {
                    _8025 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7959 * _8001) + _7956), _7964, ((_7959 * _8002) + _7958)), 0.0f)).x)) * _8000) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7984 + (_7975 * _8001)) * _7959) + _7977), _7993, (((_7985 + (_7975 * _8002)) * _7959) + _7979)), 0.0f)).x));
                  } else {
                    _8025 = 0.0f;
                  }
                  _8028 = ((_7973 * 0.4f) + 0.1f) * _7854;
                  _8029 = _8025 * _8028;
                  _8036 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7984 + (_7975 * _7896)) * _7959) + _7977), _7993, (((_7985 + (_7975 * _7897)) * _7959) + _7979)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7959 * _7896) + _7956), _7964, ((_7959 * _7897) + _7958)), 0.0f)).x))) * _8028) * _8000;
                  _8047 = ((1.0f - ((1.0f - saturate((_7951 - _8036) / (1.0f - _8036))) * (1.0f - saturate((_7944 - _8029) / (1.0f - _8029))))) * _7850);
                } else {
                  _8047 = 0.0f;
                }
              } else {
                _8047 = 0.0f;
              }
              _8048 = _cloudFadeRange;
              _8049 = (_8048 > 1e-05f);
              if (_8049) {
                _8051 = _cloudNear;
                _8059 = saturate(((_7843 * (1.0f - _8051)) / max(1e-05f, _8048)) + _8051);  // [sem: expr_sat]
              } else {
                _8059 = 1.0f;  // [sem: expr_sat]
              }
              _8061 = _cloudDensityVolumeInfo.x;
              _8063 = ((uint)((int)((uint)((uint)(_8061)) + (uint)(-1))) > (uint)15);
              if (!_8063) {
                _8066 = ((_7818 & 32) != 0);
                _8068 = 0.0f;
                _8069 = 0;
                while(true) {
                  if ((uint)_8069 < (uint)_8061) {
                    if (!((uint)(_8069 & 16) > (uint)15)) {
                      _8077 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[0].x;
                      _8078 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[1].x;
                      _8079 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[2].x;
                      _8081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[0].y;
                      _8082 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[1].y;
                      _8083 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[2].y;
                      _8085 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[0].z;
                      _8086 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[1].z;
                      _8087 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[2].z;
                      _8089 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[0].w;
                      _8090 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[1].w;
                      _8091 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8069]._relativeWorldToLocal)[2].w;
                      _8095 = mad(_8085, _5674, mad(_8081, _7837, (_8077 * _7836))) + _8089;
                      _8099 = mad(_8086, _5674, mad(_8082, _7837, (_8078 * _7836))) + _8090;
                      _8103 = mad(_8087, _5674, mad(_8083, _7837, (_8079 * _7836))) + _8091;
                      _8105 = abs(_8099);
                      _8111 = max((abs(_8095) + -0.5f), max((_8105 + -0.5f), (abs(_8103) + -0.5f)));
                      if (!(_8111 >= 0.0f)) {
                        _8115 = __3__37__0__0__g_cloudDensityVolumes[_8069]._shapeParameter.y;
                        _8118 = max((saturate(_8115) * 0.5f), 0.0001f);
                        _8121 = saturate((_8118 + _8111) / _8118);  // [sem: expr_sat]
                        _8126 = 1.0f - ((_8121 * _8121) * (3.0f - (_8121 * 2.0f)));
                        if (!(_8126 <= 0.0f)) {
                          bool __defer_8128_8154 = false;
                          if (!(_8066) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8095 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8099 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8103 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8069)) << 3))), 0))).x) > 0.5f)) {
                            __defer_8128_8154 = true;
                          } else {
                            _8498 = _8068;
                          }
                          if (__defer_8128_8154) {
                            _8155 = __3__37__0__0__g_cloudDensityVolumes[_8069]._shapeParameter.x;
                            _8156 = __3__37__0__0__g_cloudDensityVolumes[_8069]._shapeParameter.z;
                            _8157 = __3__37__0__0__g_cloudDensityVolumes[_8069]._shapeParameter.w;
                            _8159 = __3__37__0__0__g_cloudDensityVolumes[_8069]._macroNoiseParameter.x;
                            _8160 = __3__37__0__0__g_cloudDensityVolumes[_8069]._macroNoiseParameter.y;
                            _8161 = __3__37__0__0__g_cloudDensityVolumes[_8069]._macroNoiseParameter.z;
                            _8162 = __3__37__0__0__g_cloudDensityVolumes[_8069]._macroNoiseParameter.w;
                            _8164 = __3__37__0__0__g_cloudDensityVolumes[_8069]._detailNoiseParameter.x;
                            _8165 = __3__37__0__0__g_cloudDensityVolumes[_8069]._detailNoiseParameter.y;
                            _8166 = __3__37__0__0__g_cloudDensityVolumes[_8069]._detailNoiseParameter.z;
                            _8167 = __3__37__0__0__g_cloudDensityVolumes[_8069]._detailNoiseParameter.w;
                            _8169 = __3__37__0__0__g_cloudDensityVolumes[_8069]._modeParameter.x;
                            _8170 = __3__37__0__0__g_cloudDensityVolumes[_8069]._modeParameter.y;
                            _8172 = __3__37__0__0__g_cloudDensityVolumes[_8069]._vortexParameter.x;
                            _8173 = __3__37__0__0__g_cloudDensityVolumes[_8069]._vortexParameter.y;
                            _8174 = __3__37__0__0__g_cloudDensityVolumes[_8069]._vortexParameter.z;
                            _8175 = __3__37__0__0__g_cloudDensityVolumes[_8069]._vortexParameter.w;
                            _8177 = __3__37__0__0__g_cloudDensityVolumes[_8069]._spiralParameter.x;
                            _8178 = __3__37__0__0__g_cloudDensityVolumes[_8069]._spiralParameter.y;
                            _8179 = __3__37__0__0__g_cloudDensityVolumes[_8069]._spiralParameter.z;
                            _8180 = __3__37__0__0__g_cloudDensityVolumes[_8069]._spiralParameter.w;
                            _8182 = __3__37__0__0__g_cloudDensityVolumes[_8069]._animationParameter.x;
                            _8183 = __3__37__0__0__g_cloudDensityVolumes[_8069]._animationParameter.y;
                            _8184 = __3__37__0__0__g_cloudDensityVolumes[_8069]._animationParameter.z;
                            _8185 = __3__37__0__0__g_cloudDensityVolumes[_8069]._animationParameter.w;
                            _8187 = __3__37__0__0__g_cloudDensityVolumes[_8069]._flowParameter.x;
                            _8188 = __3__37__0__0__g_cloudDensityVolumes[_8069]._flowParameter.y;
                            _8189 = __3__37__0__0__g_cloudDensityVolumes[_8069]._flowParameter.z;
                            _8191 = __3__37__0__0__g_cloudDensityVolumes[_8069]._tornadoParameter.x;
                            _8192 = __3__37__0__0__g_cloudDensityVolumes[_8069]._tornadoParameter.y;
                            _8193 = __3__37__0__0__g_cloudDensityVolumes[_8069]._tornadoParameter.z;
                            _8194 = __3__37__0__0__g_cloudDensityVolumes[_8069]._tornadoParameter.w;
                            bool __defer_8154_8231 = false;
                            if (_8066) {
                              __defer_8154_8231 = true;
                            } else {
                              _8200 = (max(_8160, 0.0f) * 0.5f) + (max(_8157, 0.0001f) - _8156);
                              if (_8169 == 1) {
                                _8222 = (((_8200 + 1.001f) + max(_8182, 0.0f)) + (max(_8175, 0.0f) * 0.5f));
                                _8223 = (1.0f / max(max(_8178, _8179), 0.0001f));
                              } else {
                                if (_8169 == 2) {
                                  _8222 = ((_8200 + 0.001f) + max(max(_8191, _8192), 0.0001f));
                                  _8223 = 0.0f;
                                } else {
                                  _8222 = (_8200 + 1.001f);
                                  _8223 = 1.0f;
                                }
                              }
                              _8224 = _8222 * 0.5f;
                              _8225 = _8223 * _8099;
                              if (_8224 > 0.0f) {
                                if (dot(float3(_8095, _8225, _8103), float3(_8095, _8225, _8103)) < (_8224 * _8224)) {
                                  __defer_8154_8231 = true;
                                } else {
                                  _8498 = _8068;
                                }
                              } else {
                                _8498 = _8068;
                              }
                            }
                            if (__defer_8154_8231) {
                              _8233 = _time.x;
                              _8238 = sqrt((_8103 * _8103) + (_8095 * _8095)) * 2.0f;
                              _8242 = saturate(1.0f - (_8238 / max(_8173, 0.0001f)));  // [sem: expr_sat]
                              _8243 = _8233 * _8185;
                              _8244 = (_8169 == 1);
                              _8245 = (_8169 == 2);
                              bool __defer_8231_8355 = false;
                              bool __defer_8231_8344 = false;
                              if (_8244) {
                                _8322 = exp2(log2(_8242) * max(_8180, 0.0001f));
                                _8324 = max(_8179, 0.0001f);
                                _8328 = _8099 / (((max(_8178, 0.0001f) - _8324) * _8322) + _8324);
                                _8335 = (((_8242 * _8242) * _8172) * ((_8238 * _8174) + _8099)) - (_8242 * _8243);
                                _8336 = sin(_8335);
                                _8337 = cos(_8335);
                                _8340 = (_8337 * _8095) - (_8336 * _8103);
                                _8343 = (_8337 * _8103) + (_8336 * _8095);
                                if (_8245) {
                                  _8345 = 0.0f;
                                  _8346 = 1.0f;
                                  _8347 = _8322;
                                  _8348 = _8242;
                                  _8349 = _8340;
                                  _8350 = _8328;
                                  _8351 = _8343;
                                  __defer_8231_8344 = true;
                                } else {
                                  _8356 = _8322;
                                  _8357 = _8340;
                                  _8358 = _8328;
                                  _8359 = _8343;
                                  __defer_8231_8355 = true;
                                }
                              } else {
                                if (_8245) {
                                  _8249 = saturate(_8099 + 0.5f);  // [sem: expr_sat]
                                  _8255 = max(_8191, 0.0001f);
                                  _8258 = ((max(_8192, 0.0001f) - _8255) * exp2(log2(_8249) * max(_8193, 0.0001f))) + _8255;
                                  _8260 = atan(_8103 / _8095);
                                  _8263 = (_8095 < 0.0f);
                                  _8264 = (_8095 == 0.0f);
                                  _8265 = (_8103 >= 0.0f);
                                  _8266 = (_8103 < 0.0f);
                                  _8276 = max(((float)((uint)((uint)(_8170)))), 1.0f);
                                  _8277 = _8249 * _8174;
                                  _8288 = _8258 * _8167;
                                  _8290 = max((_8258 - _8288), 0.0f);
                                  _8291 = _8238 - _8290;
                                  _8292 = _8290 * (acos(min(max(cos(((((_8277 * -6.2831855f) - _8243) + select(and(_8264, _8265), 1.5707964f, select(and(_8264, _8266), -1.5707964f, select(and(_8263, _8266), (_8260 + -3.1415927f), select(and(_8263, _8265), (_8260 + 3.1415927f), _8260))))) * _8276) + _8177), -1.0f), 1.0f)) / _8276);
                                  _8297 = _8238 - _8258;
                                  _8306 = saturate(1.0f - (_8238 / _8258));  // [sem: expr_sat]
                                  _8309 = ((_8306 + _8277) * _8172) - _8243;
                                  _8310 = sin(_8309);
                                  _8311 = cos(_8309);
                                  _8345 = ((saturate(_8175) * (((-0.0f - _8297) - _8288) + sqrt((_8291 * _8291) + (_8292 * _8292)))) + _8297);
                                  _8346 = _8258;
                                  _8347 = 0.0f;
                                  _8348 = _8306;
                                  _8349 = ((_8311 * _8095) - (_8310 * _8103));
                                  _8350 = _8099;
                                  _8351 = ((_8311 * _8103) + (_8310 * _8095));
                                  __defer_8231_8344 = true;
                                } else {
                                  _8356 = 0.0f;
                                  _8357 = _8095;
                                  _8358 = _8099;
                                  _8359 = _8103;
                                  __defer_8231_8355 = true;
                                }
                              }
                              if (__defer_8231_8344) {
                                _8371 = _8346;
                                _8372 = _8347;
                                _8373 = _8348;
                                _8374 = _8349;
                                _8375 = _8350;
                                _8376 = _8351;
                                _8377 = max(_8345, ((_8105 * 2.0f) + -1.0f));
                              }
                              if (__defer_8231_8355) {
                                _8360 = _8357 * 2.0f;
                                _8361 = _8358 * 2.0f;
                                _8362 = _8359 * 2.0f;
                                _8371 = 1.0f;
                                _8372 = _8356;
                                _8373 = _8242;
                                _8374 = _8357;
                                _8375 = _8358;
                                _8376 = _8359;
                                _8377 = (sqrt(((_8361 * _8361) + (_8360 * _8360)) + (_8362 * _8362)) + -1.0f);
                              }
                              if (_8160 > 0.0f) {
                                _8380 = _8233 * _8183;
                                _8384 = max(_8159, 0.0001f);
                                _8402 = (_8377 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8380 * _8187) + _8161) + (_8384 * _8374)), (((_8380 * _8188) + _8162) + (_8384 * _8375)), (((_8380 * _8189) + _8166) + (_8384 * _8376))), 0.0f)).x) + -0.5f) * _8160));
                              } else {
                                _8402 = _8377;
                              }
                              if (and(_8244, (_8175 > 0.0f))) {
                                _8407 = atan(_8103 / _8095);
                                _8410 = (_8095 < 0.0f);
                                _8411 = (_8095 == 0.0f);
                                _8412 = (_8103 >= 0.0f);
                                _8413 = (_8103 < 0.0f);
                                _8435 = (_8402 - (((_8175 * 0.5f) * _8373) * cos(((((_8238 * _8174) - _8243) + select(and(_8411, _8412), 1.5707964f, select(and(_8411, _8413), -1.5707964f, select(and(_8410, _8413), (_8407 + -3.1415927f), select(and(_8410, _8412), (_8407 + 3.1415927f), _8407))))) * max(((float)((uint)((uint)(_8170)))), 1.0f)) + _8177)));
                              } else {
                                _8435 = _8402;
                              }
                              if (and(_8245, (_8194 > 0.0f))) {
                                _8443 = max(_8435, ((_8371 * _8194) - _8238));
                              } else {
                                _8443 = _8435;
                              }
                              _8445 = max(_8157, 0.0001f);
                              _8451 = saturate((((_8156 - (_8372 * _8182)) + _8443) + _8445) / (_8445 * 2.0f));  // [sem: expr_sat]
                              _8456 = 1.0f - ((_8451 * _8451) * (3.0f - (_8451 * 2.0f)));
                              if (!or((_8456 >= 1.0f), or(or((_7835 == 1), (_8165 <= 0.0f)), (_8456 <= 0.0f)))) {
                                _8465 = _8233 * _8184;
                                _8469 = max(_8164, 0.0001f);
                                // [sem: expr_sat]
                                _8493 = saturate(_8456 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8465 * _8187) + _8161) + (_8469 * _8374)), (((_8465 * _8188) + _8162) + (_8469 * _8375)), (((_8465 * _8189) + _8166) + (_8469 * _8376))), 0.0f)).x) * _8165) * saturate(1.0f - abs((_8456 * 2.0f) + -1.0f))));
                              } else {
                                _8493 = _8456;  // [sem: expr_sat]
                              }
                              _8498 = (((_8126 * _8155) * _8493) + _8068);
                            }
                          }
                        } else {
                          _8498 = _8068;
                        }
                      } else {
                        _8498 = _8068;
                      }
                    } else {
                      _8498 = _8068;
                    }
                    _8499 = (int)(_8069) + (int)(1);
                    if ((uint)_8499 < (uint)16) {
                      _8068 = _8498;
                      _8069 = _8499;
                      continue;
                    } else {
                      _8502 = _8498;
                    }
                  } else {
                    _8502 = _8068;
                  }
                  break;
                  break;
                }
                _8505 = saturate(_8502);  // [sem: _8502_sat]
              } else {
                _8505 = 0.0f;  // [sem: _8502_sat]
              }
              _8508 = _5674 + -50.0f;
              _8509 = _5672 - _7084;
              _8510 = _8508 - _7085;
              _8514 = sqrt((_8509 * _8509) + (_8510 * _8510));
              _8519 = _7093 - (max(((_8514 * _8514) + -400000.0f), 0.0f) * 1e-06f);
              _8526 = ((sqrt(((_8508 * _8508) + _5758) + _7861) - _7080) - _8519) / _7101;
              if (!or((_8526 < 0.0f), (_8526 > 1.0f))) {
                _8532 = _cloudBaseDensity;
                _8538 = _cloudSeed;
                _8540 = _time.x;
                _8541 = _cloudFlow;
                _8542 = _cloudScrollMultiplier;
                _8546 = (((_8542 * 0.001f) * _8541) * _8540) + _8538;
                _8547 = _7837 - _8519;
                _8548 = _7856 * _5672;
                _8550 = _7856 * _8508;
                _8551 = (_8547 * _7856) - _8546;
                _8552 = _cloudScroll.x;
                _8553 = _cloudScroll.y;
                _8554 = _7855 * -0.0019999999f;
                _8555 = _8554 * _8552;
                _8556 = _8554 * _8553;
                _8563 = _7856 * _8552;
                _8564 = _7856 * _8553;
                _8567 = (_8563 * -0.9863413f) - (_8564 * 0.3600427f);
                _8570 = (_8563 * 0.3600427f) - (_8564 * 0.9863413f);
                _8584 = 1.0f - sqrt(saturate((1.0f - _8526) * 1.4285715f));
                _8586 = saturate(_8526 * 10.0f);  // [sem: expr_sat]
                _8590 = max((_8584 * 0.5f), ((_8584 * _8584) * _8584));
                _8591 = _7858 + 1.0f;
                _8593 = (_7831.x + -1.55f) + (saturate((_8532 * 0.5f) + 0.175f) * 3.0f);
                _8603 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8548 * 0.7f) + 0.37f) + _8567), (_8551 + 0.29f), (((_8550 * 0.7f) + 0.71f) + _8570)), 0.0f)).x) + -0.5f) + (_8593 / _8591)) * ((_7857 * 12.857142f) + 1.2857143f)) - _8590) * _8586;
                _8610 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8555 + _8548), _8551, (_8556 + _8550)), 0.0f)).x) + -0.5f) * _8591) + _8593) - _8590) * _8586;
                if (!and((_8603 <= 0.0f), (_8610 <= 0.0f))) {
                  _8615 = _7853 * _5672;
                  _8617 = _7853 * _8508;
                  _8618 = _7853 / _7856;
                  _8623 = (_8547 * _7853) - (_8618 * _8546);
                  _8632 = saturate(max((_8514 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _8634 = 1.884f - (_8632 * 1.413f);
                  _8635 = _8634 * _7853;
                  _8636 = _8635 * _5672;
                  _8638 = _8635 * _8508;
                  _8642 = -1.2355001f - (_8632 * 0.7065f);
                  _8643 = _8563 * _8642;
                  _8644 = _8564 * _8642;
                  _8652 = (_8635 * _8547) - ((_8546 * 4.355f) * _8618);
                  _8659 = (saturate(_8526 * 4.0f) * 0.8f) + 0.2f;
                  _8660 = _8567 * 1.4285715f;
                  _8661 = _8570 * 1.4285715f;
                  [branch]
                  if (_8603 > 0.0f) {
                    _8684 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8618 * _8660) + _8615), _8623, ((_8618 * _8661) + _8617)), 0.0f)).x)) * _8659) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8643 + (_8634 * _8660)) * _8618) + _8636), _8652, (((_8644 + (_8634 * _8661)) * _8618) + _8638)), 0.0f)).x));
                  } else {
                    _8684 = 0.0f;
                  }
                  _8687 = ((_8632 * 0.4f) + 0.1f) * _7854;
                  _8688 = _8684 * _8687;
                  _8695 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8643 + (_8634 * _8555)) * _8618) + _8636), _8652, (((_8644 + (_8634 * _8556)) * _8618) + _8638)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8618 * _8555) + _8615), _8623, ((_8618 * _8556) + _8617)), 0.0f)).x))) * _8687) * _8659;
                  _8706 = ((1.0f - ((1.0f - saturate((_8610 - _8695) / (1.0f - _8695))) * (1.0f - saturate((_8603 - _8688) / (1.0f - _8688))))) * _7850);
                } else {
                  _8706 = 0.0f;
                }
              } else {
                _8706 = 0.0f;
              }
              if (_8049) {
                _8708 = _cloudNear;
                _8716 = saturate(((_8514 * (1.0f - _8708)) / max(1e-05f, _8048)) + _8708);  // [sem: expr_sat]
              } else {
                _8716 = 1.0f;  // [sem: expr_sat]
              }
              if (!_8063) {
                _8720 = ((_7818 & 32) != 0);
                _8722 = 0.0f;
                _8723 = 0;
                while(true) {
                  if ((uint)_8723 < (uint)_8061) {
                    if (!((uint)(_8723 & 16) > (uint)15)) {
                      _8731 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[0].x;
                      _8732 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[1].x;
                      _8733 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[2].x;
                      _8735 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[0].y;
                      _8736 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[1].y;
                      _8737 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[2].y;
                      _8739 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[0].z;
                      _8740 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[1].z;
                      _8741 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[2].z;
                      _8743 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[0].w;
                      _8744 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[1].w;
                      _8745 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8723]._relativeWorldToLocal)[2].w;
                      _8749 = mad(_8739, _8508, mad(_8735, _7837, (_8731 * _5672))) + _8743;
                      _8753 = mad(_8740, _8508, mad(_8736, _7837, (_8732 * _5672))) + _8744;
                      _8757 = mad(_8741, _8508, mad(_8737, _7837, (_8733 * _5672))) + _8745;
                      _8759 = abs(_8753);
                      _8765 = max((abs(_8749) + -0.5f), max((_8759 + -0.5f), (abs(_8757) + -0.5f)));
                      if (!(_8765 >= 0.0f)) {
                        _8769 = __3__37__0__0__g_cloudDensityVolumes[_8723]._shapeParameter.y;
                        _8772 = max((saturate(_8769) * 0.5f), 0.0001f);
                        _8775 = saturate((_8772 + _8765) / _8772);  // [sem: expr_sat]
                        _8780 = 1.0f - ((_8775 * _8775) * (3.0f - (_8775 * 2.0f)));
                        if (!(_8780 <= 0.0f)) {
                          bool __defer_8782_8808 = false;
                          if (!(_8720) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8749 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8753 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8757 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8723)) << 3))), 0))).x) > 0.5f)) {
                            __defer_8782_8808 = true;
                          } else {
                            _9152 = _8722;
                          }
                          if (__defer_8782_8808) {
                            _8809 = __3__37__0__0__g_cloudDensityVolumes[_8723]._shapeParameter.x;
                            _8810 = __3__37__0__0__g_cloudDensityVolumes[_8723]._shapeParameter.z;
                            _8811 = __3__37__0__0__g_cloudDensityVolumes[_8723]._shapeParameter.w;
                            _8813 = __3__37__0__0__g_cloudDensityVolumes[_8723]._macroNoiseParameter.x;
                            _8814 = __3__37__0__0__g_cloudDensityVolumes[_8723]._macroNoiseParameter.y;
                            _8815 = __3__37__0__0__g_cloudDensityVolumes[_8723]._macroNoiseParameter.z;
                            _8816 = __3__37__0__0__g_cloudDensityVolumes[_8723]._macroNoiseParameter.w;
                            _8818 = __3__37__0__0__g_cloudDensityVolumes[_8723]._detailNoiseParameter.x;
                            _8819 = __3__37__0__0__g_cloudDensityVolumes[_8723]._detailNoiseParameter.y;
                            _8820 = __3__37__0__0__g_cloudDensityVolumes[_8723]._detailNoiseParameter.z;
                            _8821 = __3__37__0__0__g_cloudDensityVolumes[_8723]._detailNoiseParameter.w;
                            _8823 = __3__37__0__0__g_cloudDensityVolumes[_8723]._modeParameter.x;
                            _8824 = __3__37__0__0__g_cloudDensityVolumes[_8723]._modeParameter.y;
                            _8826 = __3__37__0__0__g_cloudDensityVolumes[_8723]._vortexParameter.x;
                            _8827 = __3__37__0__0__g_cloudDensityVolumes[_8723]._vortexParameter.y;
                            _8828 = __3__37__0__0__g_cloudDensityVolumes[_8723]._vortexParameter.z;
                            _8829 = __3__37__0__0__g_cloudDensityVolumes[_8723]._vortexParameter.w;
                            _8831 = __3__37__0__0__g_cloudDensityVolumes[_8723]._spiralParameter.x;
                            _8832 = __3__37__0__0__g_cloudDensityVolumes[_8723]._spiralParameter.y;
                            _8833 = __3__37__0__0__g_cloudDensityVolumes[_8723]._spiralParameter.z;
                            _8834 = __3__37__0__0__g_cloudDensityVolumes[_8723]._spiralParameter.w;
                            _8836 = __3__37__0__0__g_cloudDensityVolumes[_8723]._animationParameter.x;
                            _8837 = __3__37__0__0__g_cloudDensityVolumes[_8723]._animationParameter.y;
                            _8838 = __3__37__0__0__g_cloudDensityVolumes[_8723]._animationParameter.z;
                            _8839 = __3__37__0__0__g_cloudDensityVolumes[_8723]._animationParameter.w;
                            _8841 = __3__37__0__0__g_cloudDensityVolumes[_8723]._flowParameter.x;
                            _8842 = __3__37__0__0__g_cloudDensityVolumes[_8723]._flowParameter.y;
                            _8843 = __3__37__0__0__g_cloudDensityVolumes[_8723]._flowParameter.z;
                            _8845 = __3__37__0__0__g_cloudDensityVolumes[_8723]._tornadoParameter.x;
                            _8846 = __3__37__0__0__g_cloudDensityVolumes[_8723]._tornadoParameter.y;
                            _8847 = __3__37__0__0__g_cloudDensityVolumes[_8723]._tornadoParameter.z;
                            _8848 = __3__37__0__0__g_cloudDensityVolumes[_8723]._tornadoParameter.w;
                            bool __defer_8808_8885 = false;
                            if (_8720) {
                              __defer_8808_8885 = true;
                            } else {
                              _8854 = (max(_8814, 0.0f) * 0.5f) + (max(_8811, 0.0001f) - _8810);
                              if (_8823 == 1) {
                                _8876 = (((_8854 + 1.001f) + max(_8836, 0.0f)) + (max(_8829, 0.0f) * 0.5f));
                                _8877 = (1.0f / max(max(_8832, _8833), 0.0001f));
                              } else {
                                if (_8823 == 2) {
                                  _8876 = ((_8854 + 0.001f) + max(max(_8845, _8846), 0.0001f));
                                  _8877 = 0.0f;
                                } else {
                                  _8876 = (_8854 + 1.001f);
                                  _8877 = 1.0f;
                                }
                              }
                              _8878 = _8876 * 0.5f;
                              _8879 = _8877 * _8753;
                              if (_8878 > 0.0f) {
                                if (dot(float3(_8749, _8879, _8757), float3(_8749, _8879, _8757)) < (_8878 * _8878)) {
                                  __defer_8808_8885 = true;
                                } else {
                                  _9152 = _8722;
                                }
                              } else {
                                _9152 = _8722;
                              }
                            }
                            if (__defer_8808_8885) {
                              _8887 = _time.x;
                              _8892 = sqrt((_8757 * _8757) + (_8749 * _8749)) * 2.0f;
                              _8896 = saturate(1.0f - (_8892 / max(_8827, 0.0001f)));  // [sem: expr_sat]
                              _8897 = _8887 * _8839;
                              _8898 = (_8823 == 1);
                              _8899 = (_8823 == 2);
                              bool __defer_8885_9009 = false;
                              bool __defer_8885_8998 = false;
                              if (_8898) {
                                _8976 = exp2(log2(_8896) * max(_8834, 0.0001f));
                                _8978 = max(_8833, 0.0001f);
                                _8982 = _8753 / (((max(_8832, 0.0001f) - _8978) * _8976) + _8978);
                                _8989 = (((_8896 * _8896) * _8826) * ((_8892 * _8828) + _8753)) - (_8896 * _8897);
                                _8990 = sin(_8989);
                                _8991 = cos(_8989);
                                _8994 = (_8991 * _8749) - (_8990 * _8757);
                                _8997 = (_8991 * _8757) + (_8990 * _8749);
                                if (_8899) {
                                  _8999 = 0.0f;
                                  _9000 = 1.0f;
                                  _9001 = _8976;
                                  _9002 = _8896;
                                  _9003 = _8994;
                                  _9004 = _8982;
                                  _9005 = _8997;
                                  __defer_8885_8998 = true;
                                } else {
                                  _9010 = _8976;
                                  _9011 = _8994;
                                  _9012 = _8982;
                                  _9013 = _8997;
                                  __defer_8885_9009 = true;
                                }
                              } else {
                                if (_8899) {
                                  _8903 = saturate(_8753 + 0.5f);  // [sem: expr_sat]
                                  _8909 = max(_8845, 0.0001f);
                                  _8912 = ((max(_8846, 0.0001f) - _8909) * exp2(log2(_8903) * max(_8847, 0.0001f))) + _8909;
                                  _8914 = atan(_8757 / _8749);
                                  _8917 = (_8749 < 0.0f);
                                  _8918 = (_8749 == 0.0f);
                                  _8919 = (_8757 >= 0.0f);
                                  _8920 = (_8757 < 0.0f);
                                  _8930 = max(((float)((uint)((uint)(_8824)))), 1.0f);
                                  _8931 = _8903 * _8828;
                                  _8942 = _8912 * _8821;
                                  _8944 = max((_8912 - _8942), 0.0f);
                                  _8945 = _8892 - _8944;
                                  _8946 = _8944 * (acos(min(max(cos(((((_8931 * -6.2831855f) - _8897) + select(and(_8918, _8919), 1.5707964f, select(and(_8918, _8920), -1.5707964f, select(and(_8917, _8920), (_8914 + -3.1415927f), select(and(_8917, _8919), (_8914 + 3.1415927f), _8914))))) * _8930) + _8831), -1.0f), 1.0f)) / _8930);
                                  _8951 = _8892 - _8912;
                                  _8960 = saturate(1.0f - (_8892 / _8912));  // [sem: expr_sat]
                                  _8963 = ((_8960 + _8931) * _8826) - _8897;
                                  _8964 = sin(_8963);
                                  _8965 = cos(_8963);
                                  _8999 = ((saturate(_8829) * (((-0.0f - _8951) - _8942) + sqrt((_8945 * _8945) + (_8946 * _8946)))) + _8951);
                                  _9000 = _8912;
                                  _9001 = 0.0f;
                                  _9002 = _8960;
                                  _9003 = ((_8965 * _8749) - (_8964 * _8757));
                                  _9004 = _8753;
                                  _9005 = ((_8965 * _8757) + (_8964 * _8749));
                                  __defer_8885_8998 = true;
                                } else {
                                  _9010 = 0.0f;
                                  _9011 = _8749;
                                  _9012 = _8753;
                                  _9013 = _8757;
                                  __defer_8885_9009 = true;
                                }
                              }
                              if (__defer_8885_8998) {
                                _9025 = _9000;
                                _9026 = _9001;
                                _9027 = _9002;
                                _9028 = _9003;
                                _9029 = _9004;
                                _9030 = _9005;
                                _9031 = max(_8999, ((_8759 * 2.0f) + -1.0f));
                              }
                              if (__defer_8885_9009) {
                                _9014 = _9011 * 2.0f;
                                _9015 = _9012 * 2.0f;
                                _9016 = _9013 * 2.0f;
                                _9025 = 1.0f;
                                _9026 = _9010;
                                _9027 = _8896;
                                _9028 = _9011;
                                _9029 = _9012;
                                _9030 = _9013;
                                _9031 = (sqrt(((_9015 * _9015) + (_9014 * _9014)) + (_9016 * _9016)) + -1.0f);
                              }
                              if (_8814 > 0.0f) {
                                _9034 = _8887 * _8837;
                                _9038 = max(_8813, 0.0001f);
                                _9056 = (_9031 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9034 * _8841) + _8815) + (_9038 * _9028)), (((_9034 * _8842) + _8816) + (_9038 * _9029)), (((_9034 * _8843) + _8820) + (_9038 * _9030))), 0.0f)).x) + -0.5f) * _8814));
                              } else {
                                _9056 = _9031;
                              }
                              if (and(_8898, (_8829 > 0.0f))) {
                                _9061 = atan(_8757 / _8749);
                                _9064 = (_8749 < 0.0f);
                                _9065 = (_8749 == 0.0f);
                                _9066 = (_8757 >= 0.0f);
                                _9067 = (_8757 < 0.0f);
                                _9089 = (_9056 - (((_8829 * 0.5f) * _9027) * cos(((((_8892 * _8828) - _8897) + select(and(_9065, _9066), 1.5707964f, select(and(_9065, _9067), -1.5707964f, select(and(_9064, _9067), (_9061 + -3.1415927f), select(and(_9064, _9066), (_9061 + 3.1415927f), _9061))))) * max(((float)((uint)((uint)(_8824)))), 1.0f)) + _8831)));
                              } else {
                                _9089 = _9056;
                              }
                              if (and(_8899, (_8848 > 0.0f))) {
                                _9097 = max(_9089, ((_9025 * _8848) - _8892));
                              } else {
                                _9097 = _9089;
                              }
                              _9099 = max(_8811, 0.0001f);
                              _9105 = saturate((((_8810 - (_9026 * _8836)) + _9097) + _9099) / (_9099 * 2.0f));  // [sem: expr_sat]
                              _9110 = 1.0f - ((_9105 * _9105) * (3.0f - (_9105 * 2.0f)));
                              if (!or((_9110 >= 1.0f), or(or((_7835 == 1), (_8819 <= 0.0f)), (_9110 <= 0.0f)))) {
                                _9119 = _8887 * _8838;
                                _9123 = max(_8818, 0.0001f);
                                // [sem: expr_sat]
                                _9147 = saturate(_9110 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9119 * _8841) + _8815) + (_9123 * _9028)), (((_9119 * _8842) + _8816) + (_9123 * _9029)), (((_9119 * _8843) + _8820) + (_9123 * _9030))), 0.0f)).x) * _8819) * saturate(1.0f - abs((_9110 * 2.0f) + -1.0f))));
                              } else {
                                _9147 = _9110;  // [sem: expr_sat]
                              }
                              _9152 = (((_8780 * _8809) * _9147) + _8722);
                            }
                          }
                        } else {
                          _9152 = _8722;
                        }
                      } else {
                        _9152 = _8722;
                      }
                    } else {
                      _9152 = _8722;
                    }
                    _9153 = (int)(_8723) + (int)(1);
                    if ((uint)_9153 < (uint)16) {
                      _8722 = _9152;
                      _8723 = _9153;
                      continue;
                    } else {
                      _9156 = _9152;
                    }
                  } else {
                    _9156 = _8722;
                  }
                  break;
                  break;
                }
                _9159 = saturate(_9156);  // [sem: _9156_sat]
              } else {
                _9159 = 0.0f;  // [sem: _9156_sat]
              }
              _9166 = max(_6702, (_7814 * _7812));
              _9167 = ((_7814 * 20.0f) * (saturate(_9159 + (_8716 * _8706)) + saturate(_8505 + (_8059 * _8047))));
            } else {
              _6723 = 0.0f;
              _6724 = 0.0f;
              _6725 = 0;
              while(true) {
                if ((uint)_6725 < (uint)_6123) {
                  if (!((((int)((uint)(1) << _6725)) & _494) == 0)) {
                    _6734 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[0].x;
                    _6735 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[1].x;
                    _6736 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[2].x;
                    _6738 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[0].y;
                    _6739 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[1].y;
                    _6740 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[2].y;
                    _6742 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[0].z;
                    _6743 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[1].z;
                    _6744 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[2].z;
                    _6746 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[0].w;
                    _6747 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[1].w;
                    _6748 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6725]._relativeWorldToLocal)[2].w;
                    _6752 = mad(_6742, _5674, mad(_6738, _5673, (_6734 * _5672))) + _6746;
                    _6756 = mad(_6743, _5674, mad(_6739, _5673, (_6735 * _5672))) + _6747;
                    _6760 = mad(_6744, _5674, mad(_6740, _5673, (_6736 * _5672))) + _6748;
                    if (!or(or((abs(_6752) >= 0.5f), (abs(_6756) >= 0.5f)), (abs(_6760) >= 0.5f))) {
                      // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                      _6784 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6752 + 0.5f), 0.03125f), 0.96875f), min(max((_6756 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6760 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6725))))) * 0.0625f)), 0.0f);
                      _6790 = max(_6723, _6784.x);
                      _6791 = max(_6724, _6784.y);
                    } else {
                      _6790 = _6723;
                      _6791 = _6724;
                    }
                  } else {
                    _6790 = _6723;
                    _6791 = _6724;
                  }
                  _6792 = (int)(_6725) + (int)(1);
                  if ((uint)_6792 < (uint)16) {
                    _6723 = _6790;
                    _6724 = _6791;
                    _6725 = _6792;
                    continue;
                  } else {
                    _6795 = _6790;
                    _6796 = _6791;
                  }
                } else {
                  _6795 = _6723;
                  _6796 = _6724;
                }
                break;
                break;
              }
              _6805 = max(_6683, 1e-20f);
              _9166 = max(_6702, ((log2(max((1.0f - _6795), 0.0019607844f)) * -1.3862944f) / _6805));
              _9167 = ((log2(max((1.0f - _6796), 0.0019607844f)) * -1.3862944f) / _6805);
            }
          } else {
            _9166 = _6702;
            _9167 = _6706;
          }
        }
        _9168 = dot(float3(_5764, _5765, _5766), float3(_5883, _5884, _5885));
        _9169 = _atmosphereThickness;
        _9172 = min(max(_5886, 16.0f), (_9169 + -16.0f));
        _9180 = max(_9172, 0.0f);
        _9182 = _earthRadius;
        _9189 = (-0.0f - sqrt(((_9182 * 2.0f) + _9180) * _9180)) / (_9182 + _9180);
        if (_9168 > _9189) {
          _9212 = ((exp2(log2(saturate((_9168 - _9189) / (1.0f - _9189))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9212 = ((exp2(log2(saturate((_9189 - _9168) / (_9189 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9214 = (exp2(log2(saturate((_9172 + -16.0f) / (_9169 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _9217 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9214, _9212), 0.0f);
        _9220 = dot(float3(_5764, _5765, _5766), float3(_5879, _5880, _5881));
        if (_9220 > _9189) {
          _9243 = ((exp2(log2(saturate((_9220 - _9189) / (1.0f - _9189))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9243 = ((exp2(log2(saturate((_9189 - _9220) / (_9189 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _9244 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9214, _9243), 0.0f);
        _9248 = _volumeFogScatterColor.x;
        _9249 = _volumeFogScatterColor.y;
        _9250 = _volumeFogScatterColor.z;
        if (_5756 > 1e-06f) {
          _9256 = (_5756 / max(_5756, 1e-06f));
        } else {
          _9256 = 1.0f;
        }
        _9265 = ((_5896 + _5619) * 12.5f) + _5615;
        _9266 = ((_5897 + _5620) * 12.5f) + _5616;
        _9267 = ((_5756 + _5621) * 12.5f) + _5633;
        _9268 = ((_6632 + _5622) * 12.5f) + _5618;
        _9269 = _9268 + _9267;
        _9270 = _9217.x + _9265;
        _9274 = _rayleighScatteringColor;
        _9277 = (float)((uint)((uint)(((uint)((uint)(_9274)) >> 16) & 255)));
        _9280 = (float)((uint)((uint)(((uint)((uint)(_9274)) >> 8) & 255)));
        _9282 = (float)((uint)((uint)(_9274 & 255)));
        _9286 = _mieAerosolDensity;
        _9287 = _mieAerosolAbsorption;
        _9289 = _9286 * 2e-05f;
        _9290 = _9289 * (_9287 + 1.0f);
        _9293 = _ozoneRatio;
        _9298 = _cloudScatteringCoefficient;
        _9299 = _distanceScale;
        _9300 = _9298 / _9299;
        _9301 = _9300 * (_9166 + _9269);
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _9302 = (_9277 * 1.9607843e-07f) + (_9293 * SKY_OZONE_1);
        _9304 = _9301 + (_9290 * (_9217.y + _9266));
        _9306 = (_9280 * 1.9607843e-07f) + (_9293 * SKY_OZONE_2);
        _9309 = (_9282 * 1.9607843e-07f) + (_9293 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _9315 = exp2(((_9302 * _9270) + _9304) * -1.442695f);
        _9316 = exp2(((_9306 * _9270) + _9304) * -1.442695f);
        _9317 = exp2(((_9309 * _9270) + _9304) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_6_9317 = CloudReddeningFactor(_9301, _dawnDuskFactor, true);
        _9316 *= _rndx_cloud_red_6_9317;
        _9317 *= _rndx_cloud_red_6_9317;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9330 = ((_9316 * 0.33951f) + (_9315 * 0.61312f)) + (_9317 * 0.04737f);
        _9331 = ((_9316 * 0.91636f) + (_9315 * 0.0702f)) + (_9317 * 0.01345f);
        _9332 = ((_9316 * 0.10958f) + (_9315 * 0.02062f)) + (_9317 * 0.8698f);
        _9333 = _9330 * _5897;
        _9334 = _9331 * _5897;
        _9335 = _9332 * _5897;
        _9336 = _9300 * _9299;
        _9343 = exp2(log2(1.0f - exp2((_9336 * -14.42695f) * _5756)) * 1.25f);
        _9347 = 1.0f - exp2((_9336 * -288.539f) * _6632);
        _9348 = _9347 * _6632;
        _9352 = _210 * 0.059683103f;
        _9356 = _miePhaseConst;
        _9357 = _9356 * _9356;
        _9363 = _9357 + 1.0f;
        _9370 = (((1.0f - _9357) * 3.0f) / ((_9357 + 2.0f) * 2.0f)) * 0.07957747f;
        _9372 = _mieScatterColor.x;
        _9373 = _mieScatterColor.y;
        _9374 = _mieScatterColor.z;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          float _rndx_mie_g2_9376 = _boostedMieG * _boostedMieG;
          float _rndx_mie_g2p1_9376 = _rndx_mie_g2_9376 + 1.0f;
          float _rndx_mie_norm_9376 = (((1.0f - _rndx_mie_g2_9376) * 3.0f) / ((_rndx_mie_g2_9376 + 2.0f) * 2.0f)) * 0.07957747f;
          _9376 = (_rndx_mie_norm_9376 * _9289) * (_210 / exp2(log2(_rndx_mie_g2p1_9376 - (_boostedMieG * _212)) * 1.5f));
        } else {
          _9376 = (_9370 * _9289) * (_210 / exp2(log2(_9363 - (_9356 * _212)) * 1.5f));
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        _9383 = _5756 * 64.0f;
        _9385 = _9343 * (_9383 * _220);
        _9392 = _238 * 2.0f;
        _9393 = (_9348 * _9330) * _9248;
        _9395 = (_9348 * _9331) * _9249;
        _9397 = (_9348 * _9332) * _9250;
        _9405 = _9286 * 0.00049999997f;
        _9409 = _238 * 50.0f;
        _9417 = _precomputedAmbients[48].x;
        _9418 = _precomputedAmbients[48].y;
        _9419 = _precomputedAmbients[48].z;
        _9430 = (_9300 * (_9167 + _9269)) + (_9290 * _9266);
        _9439 = exp2(((_9302 * _9265) + _9430) * -1.442695f);
        _9440 = exp2(((_9306 * _9265) + _9430) * -1.442695f);
        _9441 = exp2(((_9309 * _9265) + _9430) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_7_9441 = CloudReddeningFactor((_9300 * (_9167 + _9269)), _dawnDuskFactor, true);
        _9440 *= _rndx_cloud_red_7_9441;
        _9441 *= _rndx_cloud_red_7_9441;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9454 = ((_9440 * 0.33951f) + (_9439 * 0.61312f)) + (_9441 * 0.04737f);
        _9455 = ((_9440 * 0.91636f) + (_9439 * 0.0702f)) + (_9441 * 0.01345f);
        _9456 = ((_9440 * 0.10958f) + (_9439 * 0.02062f)) + (_9441 * 0.8698f);
        _9460 = _5897 * _9289;
        _9465 = _9300 * (_6632 + _5756);
        _9470 = _9454 * ((_9372 * _9460) + (_9465 * _9256));
        _9476 = _5896 * 4.901961e-06f;
        _9477 = _9476 * _9277;
        _9481 = _9455 * ((_9373 * _9460) + (_9465 * _9256));
        _9487 = _9476 * _9280;
        _9491 = _9456 * ((_9374 * _9460) + (_9465 * _9256));
        _9497 = _9476 * _9282;
        _9500 = _9244.x + _9265;
        _9504 = _9301 + (_9290 * (_9244.y + _9266));
        _9513 = exp2(((_9302 * _9500) + _9504) * -1.442695f);
        _9514 = exp2(((_9306 * _9500) + _9504) * -1.442695f);
        _9515 = exp2(((_9309 * _9500) + _9504) * -1.442695f);
        // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
        // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
        float _rndx_cloud_red_8_9515 = CloudReddeningFactor(_9301, _dawnDuskFactor, true);
        _9514 *= _rndx_cloud_red_8_9515;
        _9515 *= _rndx_cloud_red_8_9515;
        // RenoDX: <<< [Patch: DawnDuskCloudReddening]
        _9528 = ((_9514 * 0.33951f) + (_9513 * 0.61312f)) + (_9515 * 0.04737f);
        _9529 = ((_9514 * 0.91636f) + (_9513 * 0.0702f)) + (_9515 * 0.01345f);
        _9530 = ((_9514 * 0.10958f) + (_9513 * 0.02062f)) + (_9515 * 0.8698f);
        _9531 = _264 * 0.059683103f;
        _9542 = (_9460 * _9370) * (_264 / exp2(log2(_9363 - (_9356 * _265)) * 1.5f));
        _9547 = _9343 * (_9383 * _272);
        _9553 = ((_280 * 2.0f) * _6632) * _9347;
        // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
        // Description: Converts the second-region Rayleigh in-scatter radiance of both bodies with
        //              the spectral matrix instead of the vanilla RGB matrix. Each row carries two
        //              Rayleigh terms: the multi-scatter gather term against the view-only
        //              transmittance triple (_9439/_9440/_9441), whose gather scalar stays factored
        //              onto the row, and the single-scatter term against that body's body+view
        //              transmittance triple: _9315/_9316/_9317 with the sun phase _9352, and
        //              _9513/_9514/_9515 with the moon phase _9531. Beta is the native packed
        //              triple (_9277/_9280/_9282) in both branches and the region's density carrier
        //              _9476 rides through as the phase argument, so the region-2 scale is
        //              preserved exactly. The volume-fog, cloud-density and Mie terms beside them
        //              carry artist colour and keep the vanilla matrix. Each disabled branch is the
        //              complete native RGB expression.
        _9597 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(0, _9513, _9514, _9515, _9277, _9280, _9282, (_9531 * _9476)) + (SKY_RAY_INSCATTER(0, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5875)) + _5609) + (((((_9542 * _9372) + ((_9553 + (_9547 * _9256)) * _9300)) * _9528) + (_9470 * _5875)) * 25.0f)))
          : (((_9477 * ((_9528 * _9531) + (_9454 * _5875))) + _5609) + (((((_9542 * _9372) + ((_9553 + (_9547 * _9256)) * _9300)) * _9528) + (_9470 * _5875)) * 25.0f));
        _9598 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(1, _9513, _9514, _9515, _9277, _9280, _9282, (_9531 * _9476)) + (SKY_RAY_INSCATTER(1, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5876)) + _5610) + (((((_9542 * _9373) + ((_9553 + (_9547 * _9256)) * _9300)) * _9529) + (_9481 * _5876)) * 25.0f)))
          : (((_9487 * ((_9529 * _9531) + (_9455 * _5876))) + _5610) + (((((_9542 * _9373) + ((_9553 + (_9547 * _9256)) * _9300)) * _9529) + (_9481 * _5876)) * 25.0f));
        _9599 = SKY_SCATTERING
          ? ((((SKY_RAY_INSCATTER(2, _9513, _9514, _9515, _9277, _9280, _9282, (_9531 * _9476)) + (SKY_RAY_INSCATTER(2, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5877)) + _5611) + (((((_9542 * _9374) + ((_9553 + (_9547 * _9256)) * _9300)) * _9530) + (_9491 * _5877)) * 25.0f)))
          : (((_9497 * ((_9530 * _9531) + (_9456 * _5877))) + _5611) + (((((_9542 * _9374) + ((_9553 + (_9547 * _9256)) * _9300)) * _9530) + (_9491 * _5877)) * 25.0f));
        _9600 = SKY_SCATTERING
          ? ((((_9417 * ((_9333 * _9405) + (_9393 * _9409))) + _5612) + ((((SKY_RAY_INSCATTER(0, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5872) + SKY_RAY_INSCATTER(0, _9315, _9316, _9317, _9277, _9280, _9282, (_9352 * _9476))) + (((((_9376 * _9333) * _9372) + ((((_9385 * _9256) * _9330) + (_9393 * _9392)) * _9300)) + (_9470 * _5872)) * 25.0f)) * _195)))
          : (((_9417 * ((_9333 * _9405) + (_9393 * _9409))) + _5612) + (((_9477 * ((_9454 * _5872) + (_9330 * _9352))) + (((((_9376 * _9333) * _9372) + ((((_9385 * _9256) * _9330) + (_9393 * _9392)) * _9300)) + (_9470 * _5872)) * 25.0f)) * _195));
        _9601 = SKY_SCATTERING
          ? ((((_9418 * ((_9334 * _9405) + (_9395 * _9409))) + _5613) + ((((SKY_RAY_INSCATTER(1, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5873) + SKY_RAY_INSCATTER(1, _9315, _9316, _9317, _9277, _9280, _9282, (_9352 * _9476))) + (((((_9376 * _9334) * _9373) + ((((_9385 * _9256) * _9331) + (_9395 * _9392)) * _9300)) + (_9481 * _5873)) * 25.0f)) * _195)))
          : (((_9418 * ((_9334 * _9405) + (_9395 * _9409))) + _5613) + (((_9487 * ((_9455 * _5873) + (_9331 * _9352))) + (((((_9376 * _9334) * _9373) + ((((_9385 * _9256) * _9331) + (_9395 * _9392)) * _9300)) + (_9481 * _5873)) * 25.0f)) * _195));
        _9602 = SKY_SCATTERING
          ? ((((_9419 * ((_9335 * _9405) + (_9397 * _9409))) + _5614) + ((((SKY_RAY_INSCATTER(2, _9439, _9440, _9441, _9277, _9280, _9282, _9476) * _5874) + SKY_RAY_INSCATTER(2, _9315, _9316, _9317, _9277, _9280, _9282, (_9352 * _9476))) + (((((_9376 * _9335) * _9374) + ((((_9385 * _9256) * _9332) + (_9397 * _9392)) * _9300)) + (_9491 * _5874)) * 25.0f)) * _195)))
          : (((_9419 * ((_9335 * _9405) + (_9397 * _9409))) + _5614) + (((_9497 * ((_9456 * _5874) + (_9332 * _9352))) + (((((_9376 * _9335) * _9374) + ((((_9385 * _9256) * _9332) + (_9397 * _9392)) * _9300)) + (_9491 * _5874)) * 25.0f)) * _195));
        // RenoDX: <<< [Patch: SkySpectralRayleigh]
        _9603 = _9265;
        _9604 = _9266;
        _9605 = _9267;
        _9606 = _9268;
        _9607 = _666;
      } else {
        _9597 = _5609;
        _9598 = _5610;
        _9599 = _5611;
        _9600 = _5612;
        _9601 = _5613;
        _9602 = _5614;
        _9603 = _5615;
        _9604 = _5616;
        _9605 = _5633;
        _9606 = _5618;
        _9607 = _666;
      }
    } else {
      _9597 = 0.0f;
      _9598 = 0.0f;
      _9599 = 0.0f;
      _9600 = 0.0f;
      _9601 = 0.0f;
      _9602 = 0.0f;
      _9603 = 0.0f;
      _9604 = 0.0f;
      _9605 = 0.0f;
      _9606 = 0.0f;
      _9607 = 0.0f;
    }
    if (_9607 < _161) {
      _9613 = (_161 * _110) + _135;
      _9614 = (_161 * _112) + _137;
      _9616 = _distanceScale;
      _9618 = min((_9616 * _9607), _161);
      _9622 = (_9618 * _110) + _135;
      _9623 = (_9618 * _112) + _137;
      _9625 = _sunDirection.x;
      _9626 = _sunDirection.y;
      _9627 = _sunDirection.z;
      _9629 = _earthRadius;
      _9630 = _9629 + _136;
      _9631 = _9630 + (_9618 * _111);
      _9637 = sqrt(((_9623 * _9623) + (_9622 * _9622)) + (_9631 * _9631));
      _9638 = _9622 / _9637;
      _9639 = _9631 / _9637;
      _9640 = _9623 / _9637;
      _9643 = dot(float3(_9638, _9639, _9640), float3(_110, _111, _112));
      _9645 = dot(float3(_110, _111, _112), float3(_9625, _9626, _9627));
      _9647 = _atmosphereThickness;
      _9648 = _9647 + -16.0f;
      _9650 = min(max(max((_9637 - _9629), 0.01f), 16.0f), _9648);
      _9652 = _9647 + -32.0f;
      _9658 = max(_9650, 0.0f);
      _9659 = _9629 * 2.0f;
      _9665 = (-0.0f - sqrt((_9658 + _9659) * _9658)) / (_9658 + _9629);
      _9666 = (_9643 > _9665);
      if (_9666) {
        _9688 = ((exp2(log2(saturate((_9643 - _9665) / (1.0f - _9665))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9688 = ((exp2(log2(saturate((_9665 - _9643) / (_9665 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9690 = (exp2(log2(saturate((_9650 + -16.0f) / _9652)) * 0.5f) * 0.96875f) + 0.015625f;
      _9695 = (1.0f - exp2(-1.1541561f - (dot(float3(_9638, _9639, _9640), float3(_9625, _9626, _9627)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9698 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _9688, _9695), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9703 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _9688, _9695), 0.0f);
      _9708 = _miePhaseConst;
      _9710 = (_9645 * _9645) + 1.0f;
      _9711 = _9710 * 0.059683103f;
      _9715 = _9708 * _9708;
      _9721 = _9715 + 1.0f;
      _9722 = _9708 * 2.0f;
      _9729 = (((1.0f - _9715) * 3.0f) / ((_9715 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
      //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
      //              the top of main): the sun LUT path consumes the boosted phase for a stronger
      //              forward-scatter lobe around the low sun, while the moon LUT phase (_10070)
      //              keeps the vanilla _9721/_9729. When Dawn/Dusk Improvements is Off (or the sun
      //              is outside the dawn/dusk window) _boostedMieG equals the vanilla
      //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term it
      //              mirrors.
      // [DAWN_DUSK] Sun LUT HG uses boosted g - moon LUT HG (_10070) still uses vanilla _9721/_9729
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _9715b = _boostedMieG * _boostedMieG;
        float _9721b = _9715b + 1.0f;
        float _9722b = _boostedMieG * 2.0f;
        float _9729b = (((1.0f - _9715b) * 3.0f) / ((_9715b + 2.0f) * 2.0f)) * 0.07957746833562851f;
        _9730 = (_9710 / exp2(log2(_9721b - (_9722b * _9645)) * 1.5f)) * _9729b;
      } else {
        _9730 = (_9710 / exp2(log2(_9721 - (_9722 * _9645)) * 1.5f)) * _9729;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9735 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _9688, _9695), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9740 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _9688, _9695), 0.0f);
      _9744 = _9630 + (_161 * _111);
      _9750 = sqrt(((_9614 * _9614) + (_9613 * _9613)) + (_9744 * _9744));
      _9751 = _9613 / _9750;
      _9752 = _9744 / _9750;
      _9753 = _9614 / _9750;
      _9756 = dot(float3(_9751, _9752, _9753), float3(_110, _111, _112));
      _9759 = min(max(max((_9750 - _9629), 0.01f), 16.0f), _9648);
      _9766 = max(_9759, 0.0f);
      _9772 = (-0.0f - sqrt((_9766 + _9659) * _9766)) / (_9766 + _9629);
      _9773 = (_9756 > _9772);
      if (_9773) {
        _9795 = ((exp2(log2(saturate((_9756 - _9772) / (1.0f - _9772))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9795 = ((exp2(log2(saturate((_9772 - _9756) / (_9772 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9797 = (exp2(log2(saturate((_9759 + -16.0f) / _9652)) * 0.5f) * 0.96875f) + 0.015625f;
      _9802 = (1.0f - exp2(-1.1541561f - (dot(float3(_9751, _9752, _9753), float3(_9625, _9626, _9627)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9803 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _9795, _9802), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9807 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _9795, _9802), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9817 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _9795, _9802), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9821 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _9795, _9802), 0.0f);
      _9834 = dot(float3(_9622, _9631, _9623), float3(_110, _111, _112));
      _9835 = _9834 / _9637;
      _9836 = _9618 - _161;
      _9837 = _9836 * _110;
      _9838 = _9836 * _111;
      _9839 = _9836 * _112;
      _9845 = sqrt(((_9837 * _9837) + (_9838 * _9838)) + (_9839 * _9839));
      _9846 = _rayleighScaledHeight;
      _9847 = _mieScaledHeight;
      _9852 = sqrt((0.5f / _9846) * _9637);
      _9853 = sqrt((0.5f / _9847) * _9637);
      _9855 = (_9845 + _9834) / _9637;
      _9856 = _9852 * _9835;
      _9857 = _9855 * _9852;
      _9858 = _9853 * _9835;
      _9859 = _9855 * _9853;
      _9880 = (float)((int)((int)((int)(uint)((int)(_9856 > 0.0f))) - (int)((int)(uint)((int)(_9856 < 0.0f)))));
      _9881 = (float)((int)((int)((int)(uint)((int)(_9857 > 0.0f))) - (int)((int)(uint)((int)(_9857 < 0.0f)))));
      _9882 = (float)((int)((int)((int)(uint)((int)(_9858 > 0.0f))) - (int)((int)(uint)((int)(_9858 < 0.0f)))));
      _9883 = (float)((int)((int)((int)(uint)((int)(_9859 > 0.0f))) - (int)((int)(uint)((int)(_9859 < 0.0f)))));
      _9884 = _9856 * _9856;
      _9885 = _9858 * _9858;
      _9886 = (_9881 > _9880);
      if (_9886) {
        _9891 = exp2(_9884 * 1.442695f);
      } else {
        _9891 = 0.0f;
      }
      _9892 = (_9883 > _9882);
      if (_9892) {
        _9897 = exp2(_9885 * 1.442695f);
      } else {
        _9897 = 0.0f;
      }
      _9928 = -0.0f - _9845;
      _9934 = ((_9845 / (_9637 * 2.0f)) + _9835) * 1.442695f;
      _9941 = _9637 * 6.2831f;
      _9946 = _9629 - _9637;
      _9953 = exp2((_9946 / _9846) * 1.442695f) * sqrt(_9846 * _9941);
      _9954 = dot(float2((_9880 / (sqrt((_9884 * 1.52f) + 4.0f) + (abs(_9856) * 2.3193f))), (exp2(_9934 * (_9928 / _9846)) * (_9881 / (sqrt(((_9857 * _9857) * 1.52f) + 4.0f) + (abs(_9857) * 2.3193f))))), float2(1.0f, -1.0f));
      _9955 = dot(float2((_9882 / (sqrt((_9885 * 1.52f) + 4.0f) + (abs(_9858) * 2.3193f))), (exp2(_9934 * (_9928 / _9847)) * (_9883 / (sqrt(((_9859 * _9859) * 1.52f) + 4.0f) + (abs(_9859) * 2.3193f))))), float2(1.0f, -1.0f));
      _9958 = (_9954 + _9891) * _9953;
      _9960 = _rayleighScatteringColor;
      _9972 = _mieAerosolDensity;
      _9973 = _mieAerosolAbsorption;
      _9978 = ((_9973 + 1.0f) * _9972) * ((sqrt(_9847 * _9941) * 2e-05f) * exp2((_9946 / _9847) * 1.442695f));
      _9979 = _9978 * (_9955 + _9897);
      _9980 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _9984 = (((float)((uint)((uint)(((uint)((uint)(_9960)) >> 16) & 255)))) * 1.9607843e-07f) + (_9980 * SKY_OZONE_1);
      _9987 = (((float)((uint)((uint)(((uint)((uint)(_9960)) >> 8) & 255)))) * 1.9607843e-07f) + (_9980 * SKY_OZONE_2);
      _9990 = (((float)((uint)((uint)(_9960 & 255)))) * 1.9607843e-07f) + (_9980 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _9996 = exp2(((_9984 * _9958) + _9979) * -1.442695f);
      _9997 = exp2(((_9987 * _9958) + _9979) * -1.442695f);
      _9998 = exp2(((_9990 * _9958) + _9979) * -1.442695f);
      _10018 = _moonDirection.x;
      _10019 = _moonDirection.y;
      _10020 = _moonDirection.z;
      _10022 = dot(float3(_110, _111, _112), float3(_10018, _10019, _10020));
      if (_9666) {
        _10044 = ((exp2(log2(saturate((_9643 - _9665) / (1.0f - _9665))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10044 = ((exp2(log2(saturate((_9665 - _9643) / (_9665 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10049 = (1.0f - exp2(-1.1541561f - (dot(float3(_9638, _9639, _9640), float3(_10018, _10019, _10020)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10050 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _10044, _10049), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10054 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _10044, _10049), 0.0f);
      _10059 = (_10022 * _10022) + 1.0f;
      _10060 = _10059 * 0.059683103f;
      _10070 = (_10059 / exp2(log2(_9721 - (_9722 * _10022)) * 1.5f)) * _9729;
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10074 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _10044, _10049), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10078 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9690, _10044, _10049), 0.0f);
      if (_9773) {
        _10104 = ((exp2(log2(saturate((_9756 - _9772) / (1.0f - _9772))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10104 = ((exp2(log2(saturate((_9772 - _9756) / (_9772 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10109 = (1.0f - exp2(-1.1541561f - (dot(float3(_9751, _9752, _9753), float3(_10018, _10019, _10020)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10110 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _10104, _10109), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10114 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _10104, _10109), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10124 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _10104, _10109), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10128 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9797, _10104, _10109), 0.0f);
      if (_9886) {
        _10145 = exp2(_9884 * 1.442695f);
      } else {
        _10145 = 0.0f;
      }
      if (_9892) {
        _10150 = exp2(_9885 * 1.442695f);
      } else {
        _10150 = 0.0f;
      }
      _10153 = (_10145 + _9954) * _9953;
      _10154 = _9978 * (_10150 + _9955);
      _10186 = _9996;
      _10187 = _9997;
      _10188 = _9998;
      _10189 = max(0.0f, (((((_9730 * _9703.x) + (_9698.x * _9711)) + _9735.x) + _9740.x) - (_9996 * ((((_9807.x * _9730) + (_9803.x * _9711)) + _9817.x) + _9821.x))));
      _10190 = max(0.0f, (((((_9730 * _9703.y) + (_9698.y * _9711)) + _9735.y) + _9740.y) - (_9997 * ((((_9807.y * _9730) + (_9803.y * _9711)) + _9817.y) + _9821.y))));
      _10191 = max(0.0f, (((((_9730 * _9703.z) + (_9698.z * _9711)) + _9735.z) + _9740.z) - (_9998 * ((((_9807.z * _9730) + (_9803.z * _9711)) + _9817.z) + _9821.z))));
      _10192 = max(0.0f, (((((_10070 * _10054.x) + (_10050.x * _10060)) + _10074.x) + _10078.x) - (exp2((_10154 + (_10153 * _9984)) * -1.442695f) * ((((_10114.x * _10070) + (_10110.x * _10060)) + _10124.x) + _10128.x))));
      _10193 = max(0.0f, (((((_10070 * _10054.y) + (_10050.y * _10060)) + _10074.y) + _10078.y) - (exp2((_10154 + (_10153 * _9987)) * -1.442695f) * ((((_10114.y * _10070) + (_10110.y * _10060)) + _10124.y) + _10128.y))));
      _10194 = max(0.0f, (((((_10070 * _10054.z) + (_10050.z * _10060)) + _10074.z) + _10078.z) - (exp2((_10154 + (_10153 * _9990)) * -1.442695f) * ((((_10114.z * _10070) + (_10110.z * _10060)) + _10124.z) + _10128.z))));
    } else {
      _10186 = 1.0f;
      _10187 = 1.0f;
      _10188 = 1.0f;
      _10189 = 0.0f;
      _10190 = 0.0f;
      _10191 = 0.0f;
      _10192 = 0.0f;
      _10193 = 0.0f;
      _10194 = 0.0f;
    }
    _10197 = _rayleighScatteringColor;
    _10210 = _mieAerosolDensity;
    _10211 = _mieAerosolAbsorption;
    _10217 = _ozoneRatio;
    _10222 = _cloudScatteringCoefficient;
    _10223 = _distanceScale;
    _10228 = ((_10222 / _10223) * (_9606 + _9605)) + (((_9604 * 2e-05f) * _10210) * (_10211 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _10239 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10197)) >> 16) & 255)))) * 1.9607843e-07f) + (_10217 * SKY_OZONE_1)) * _9603) + _10228) * -1.442695f);
    _10240 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10197)) >> 8) & 255)))) * 1.9607843e-07f) + (_10217 * SKY_OZONE_2)) * _9603) + _10228) * -1.442695f);
    _10241 = exp2((_10228 + (((_10217 * SKY_OZONE_3) + (((float)((uint)((uint)(_10197 & 255)))) * 1.9607843e-07f)) * _9603)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _10260 = (((_10189 * _195) * _10239) + _9600) + (((_10239 * _10192) + _9597) * _257);
    _10261 = (((_10190 * _195) * _10240) + _9601) + (((_10240 * _10193) + _9598) * _257);
    _10262 = (((_10191 * _195) * _10241) + _9602) + (((_10241 * _10194) + _9599) * _257);
    _10263 = _10239 * _10186;
    _10264 = _10240 * _10187;
    _10265 = _10241 * _10188;
    _10297 = _atmosphereSeaBaseline;
    _10299 = _viewPos.y;
    if (!((_10297 - _10299) <= 0.0f)) {
      _10309 = saturate(max(0.0f, ((((_68 * -1e+07f) * _111) - _136) + _10297)) * 2.0f);  // [sem: expr_sat]
      _10318 = (((1.0f - ((_10309 * _10309) * (3.0f - (_10309 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10318 = 1.0f;
    }
    _10323 = (((_10264 * 0.33951f) + (_10263 * 0.61312f)) + (_10265 * 0.04737f));
    _10324 = (((_10264 * 0.91636f) + (_10263 * 0.0702f)) + (_10265 * 0.01345f));
    _10325 = (((_10264 * 0.10958f) + (_10263 * 0.02062f)) + (_10265 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter written to g_texSkyInscatterUAV with
    //              the spectral matrix, on the LUT-driven component only. The triple
    //              (_10260/_10261/_10262) is the sum of two components with different colour status,
    //              so the On arm splits it and converts each with the matrix that suits it.
    //              _rndx_ap_lut_* is the precomputed-LUT aerial term, near minus far already
    //              clamped at zero upstream, weighted by the segment transmittance
    //              (_10239/_10240/_10241) and blended over sun and moon. The LUT stores per-wavelength
    //              Rayleigh radiance at 680/550/440 nm with beta folded in and no colour matrix
    //              applied, so this is exactly the radiance the spectral fit is for. Its converted
    //              result is clamped at zero because the fitted matrix carries negative
    //              off-diagonal terms and in-scatter cannot be negative.
    //              _rndx_ap_acc_* is the ray-march accumulator, which already reached working space
    //              through the in-scatter conversions upstream. It keeps SKY_VAN_DOT, matching the
    //              native second application, so that component's appearance is unchanged.
    //              The adjacent extinction write (_10323/_10324/_10325) is a transmittance and stays
    //              on the vanilla matrix permanently. Each disabled branch is the complete native RGB
    //              expression over the unsplit triple. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_195 = atten * ambient7.y,
    //              _257 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_ap_lut_x = ((_10189 * _195) * _10239) + ((_10239 * _10192) * _257);
    float _rndx_ap_lut_y = ((_10190 * _195) * _10240) + ((_10240 * _10193) * _257);
    float _rndx_ap_lut_z = ((_10191 * _195) * _10241) + ((_10241 * _10194) * _257);
    float _rndx_ap_acc_x = _9600 + (_9597 * _257);
    float _rndx_ap_acc_y = _9601 + (_9598 * _257);
    float _rndx_ap_acc_z = _9602 + (_9599 * _257);
    _10326 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10318 * (max(0.0f, SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(0, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10318 * (((_10261 * 0.33951f) + (_10260 * 0.61312f)) + (_10262 * 0.04737f)));
    _10327 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10318 * (max(0.0f, SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(1, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10318 * (((_10261 * 0.91636f) + (_10260 * 0.0702f)) + (_10262 * 0.01345f)));
    _10328 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10318 * (max(0.0f, SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(2, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_10318 * (((_10261 * 0.10958f) + (_10260 * 0.02062f)) + (_10262 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10323 = 1.0f;
    _10324 = 1.0f;
    _10325 = 1.0f;
    _10326 = 0.0f;
    _10327 = 0.0f;
    _10328 = 0.0f;
  }
  _10330 = _sunDirection.y;
  if ((_10330 > 0.0f) || !(and((_111 < 0.0f), (!(_10330 > (_moonDirection.y)))))) {
    _10340 = _10326;
    _10341 = _10327;
    _10342 = _10328;
  } else {
    _10340 = 0.0f;
    _10341 = 0.0f;
    _10342 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBiasProbe(_viewSunDot, _dawnDuskFactor, float3(_10323, _10324, _10325));
  _10340 *= _inscatterBias.x;
  _10341 *= _inscatterBias.y;
  _10342 *= _inscatterBias.z;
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
    float _ext_lum = dot(float3(_10323, _10324, _10325), float3(0.2126f, 0.7152f, 0.0722f));
    float _max_inscatter = max(0.0f, 1.0f - _ext_lum) * 100.0f;
    float _insc_lum = dot(float3(_10340, _10341, _10342), float3(0.2126f, 0.7152f, 0.0722f));
    if (_insc_lum > _max_inscatter && _insc_lum > 0.0001f) {
      float _clamp_scale = _max_inscatter / _insc_lum;
      _10340 *= _clamp_scale;
      _10341 *= _clamp_scale;
      _10342 *= _clamp_scale;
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
    _10340 *= _energyAtten;
    _10341 *= _energyAtten;
    _10342 *= _energyAtten;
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
    _10340 *= _nightSkyAtten;
    _10341 *= _nightSkyAtten;
    _10342 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10340, _10341, _10342, 0.0f);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10323, _10324, _10325, 1.0f);
}
