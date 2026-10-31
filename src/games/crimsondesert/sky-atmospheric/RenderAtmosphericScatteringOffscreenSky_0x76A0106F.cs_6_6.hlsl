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
  float _63;
  float _66;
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
  float _869;
  float _881;
  float _897;
  int _898;
  float _1053;
  float _1054;
  float _1176;
  float _1177;
  float _1178;
  float _1179;
  float _1180;
  float _1181;
  float _1182;
  float _1187;
  float _1188;
  float _1189;
  float _1190;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1233;
  float _1266;
  float _1274;
  float _1292;
  float _1296;
  float _1299;
  bool _1329;
  float _1403;
  float _1442;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  float _1606;
  float _1616;
  float _1625;
  float _1626;
  float _1627;
  float _1628;
  int _1629;
  float _1787;
  float _1788;
  float _1910;
  float _1911;
  float _1912;
  float _1913;
  float _1914;
  float _1915;
  float _1916;
  float _1921;
  float _1922;
  float _1923;
  float _1924;
  float _1936;
  float _1937;
  float _1938;
  float _1939;
  float _1940;
  float _1941;
  float _1942;
  float _1967;
  float _2000;
  float _2008;
  float _2056;
  float _2067;
  float _2068;
  float _2069;
  float _2070;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2085;
  float _2086;
  float _2087;
  float _2090;
  float _2091;
  float _2092;
  float _2093;
  float _2108;
  float _2109;
  float _2110;
  float _2177;
  float _2178;
  float _2179;
  float _2180;
  float _2181;
  float _2182;
  float _2183;
  float _2184;
  int _2185;
  float _2286;
  float _2296;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2320;
  float _2321;
  float _2322;
  float _2323;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2347;
  float _2348;
  float _2349;
  float _2350;
  float _2351;
  float _2352;
  float _2353;
  float _2354;
  float _2423;
  float _2424;
  float _2425;
  float _2468;
  float _2469;
  float _2470;
  int _2514;
  float _2524;
  float _2525;
  int _2526;
  float _2591;
  float _2592;
  float _2596;
  float _2597;
  float _2627;
  int _2639;
  float _2640;
  float _2641;
  int _2642;
  float _2782;
  float _2783;
  bool _2813;
  float _2814;
  float _2815;
  float _2822;
  float _2823;
  int _2824;
  float _2828;
  float _2829;
  int _2830;
  float _2832;
  float _2833;
  int _2834;
  float _2847;
  float _2848;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  int _2856;
  float _3057;
  float _3058;
  float _3070;
  int _3071;
  float _3225;
  float _3226;
  float _3348;
  float _3349;
  float _3350;
  float _3351;
  float _3352;
  float _3353;
  float _3354;
  float _3359;
  float _3360;
  float _3361;
  float _3362;
  float _3374;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3379;
  float _3380;
  float _3405;
  float _3438;
  float _3446;
  float _3495;
  float _3500;
  float _3504;
  float _3507;
  float _3527;
  float _3539;
  float _3711;
  float _3723;
  float _3732;
  int _3733;
  float _3886;
  float _3887;
  float _4009;
  float _4010;
  float _4011;
  float _4012;
  float _4013;
  float _4014;
  float _4015;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4035;
  float _4036;
  float _4037;
  float _4038;
  float _4039;
  float _4040;
  float _4041;
  float _4066;
  float _4099;
  float _4107;
  float _4157;
  float _4162;
  float _4166;
  float _4169;
  float _4300;
  float _4310;
  float _4316;
  int _4317;
  float _4470;
  float _4471;
  float _4593;
  float _4594;
  float _4595;
  float _4596;
  float _4597;
  float _4598;
  float _4599;
  float _4604;
  float _4605;
  float _4606;
  float _4607;
  float _4619;
  float _4620;
  float _4621;
  float _4622;
  float _4623;
  float _4624;
  float _4625;
  float _4650;
  float _4683;
  float _4691;
  float _4741;
  float _4746;
  float _4750;
  float _4753;
  float _4760;
  float _4761;
  float _4806;
  float _4837;
  float _4861;
  float _4862;
  float _4863;
  float _4875;
  float _4876;
  float _4877;
  float _4890;
  float _4891;
  float _4892;
  float _5333;
  float _5334;
  float _5335;
  float _5336;
  float _5337;
  float _5338;
  float _5352;
  int _5353;
  int _5354;
  float _5355;
  float _5356;
  float _5357;
  float _5358;
  float _5359;
  float _5360;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5366;
  float _5367;
  float _5368;
  int _5369;
  int _5370;
  float _5396;
  float _5408;
  float _5457;
  float _5564;
  float _5604;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  float _5623;
  float _5778;
  float _5790;
  float _5804;
  int _5805;
  float _5959;
  float _5960;
  float _6082;
  float _6083;
  float _6084;
  float _6085;
  float _6086;
  float _6087;
  float _6088;
  float _6093;
  float _6094;
  float _6095;
  float _6096;
  float _6108;
  float _6109;
  float _6110;
  float _6111;
  float _6112;
  float _6113;
  float _6114;
  float _6139;
  float _6172;
  float _6180;
  float _6228;
  float _6233;
  float _6237;
  float _6240;
  float _6338;
  float _6339;
  float _6340;
  int _6385;
  float _6395;
  float _6396;
  int _6397;
  float _6462;
  float _6463;
  float _6467;
  float _6468;
  float _6498;
  int _6510;
  float _6511;
  float _6512;
  int _6513;
  float _6653;
  float _6654;
  bool _6684;
  float _6685;
  float _6686;
  float _6693;
  float _6694;
  int _6695;
  float _6699;
  float _6700;
  int _6701;
  float _6703;
  float _6704;
  int _6705;
  float _6718;
  float _6719;
  float _6720;
  float _6721;
  float _6722;
  float _6723;
  float _6724;
  float _6725;
  float _6726;
  int _6727;
  float _6928;
  float _6929;
  float _6941;
  int _6942;
  float _7096;
  float _7097;
  float _7219;
  float _7220;
  float _7221;
  float _7222;
  float _7223;
  float _7224;
  float _7225;
  float _7230;
  float _7231;
  float _7232;
  float _7233;
  float _7245;
  float _7246;
  float _7247;
  float _7248;
  float _7249;
  float _7250;
  float _7251;
  float _7276;
  float _7309;
  float _7317;
  float _7366;
  float _7371;
  float _7375;
  float _7378;
  float _7398;
  float _7410;
  float _7582;
  float _7594;
  float _7603;
  int _7604;
  float _7757;
  float _7758;
  float _7880;
  float _7881;
  float _7882;
  float _7883;
  float _7884;
  float _7885;
  float _7886;
  float _7891;
  float _7892;
  float _7893;
  float _7894;
  float _7906;
  float _7907;
  float _7908;
  float _7909;
  float _7910;
  float _7911;
  float _7912;
  float _7937;
  float _7970;
  float _7978;
  float _8028;
  float _8033;
  float _8037;
  float _8040;
  float _8171;
  float _8181;
  float _8187;
  int _8188;
  float _8341;
  float _8342;
  float _8464;
  float _8465;
  float _8466;
  float _8467;
  float _8468;
  float _8469;
  float _8470;
  float _8475;
  float _8476;
  float _8477;
  float _8478;
  float _8490;
  float _8491;
  float _8492;
  float _8493;
  float _8494;
  float _8495;
  float _8496;
  float _8521;
  float _8554;
  float _8562;
  float _8612;
  float _8617;
  float _8621;
  float _8624;
  float _8631;
  float _8632;
  float _8677;
  float _8708;
  float _8721;
  float _9062;
  float _9063;
  float _9064;
  float _9065;
  float _9066;
  float _9067;
  float _9068;
  float _9069;
  float _9070;
  float _9071;
  float _9072;
  float _9153;
  float _9260;
  float _9356;
  float _9362;
  float _9509;
  float _9569;
  float _9610;
  float _9615;
  float _9651;
  float _9652;
  float _9653;
  float _9654;
  float _9655;
  float _9656;
  float _9657;
  float _9658;
  float _9659;
  float _9783;
  float _9788;
  float _9789;
  float _9790;
  float _9791;
  float _9792;
  float _9793;
  float _9805;
  float _9806;
  float _9807;
  bool _168;
  float _185;
  float _191;
  float _195;
  float _200;
  float _203;
  float _210;
  float _211;
  float _212;
  float _219;
  float _220;
  float _222;
  float _228;
  float _229;
  float _236;
  float _238;
  float _257;
  float _262;
  float _264;
  float _265;
  float _272;
  float _280;
  float _283;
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
  float _674;
  float _678;
  float _679;
  float _680;
  float4 _702;
  int _709;
  int _713;
  int _717;
  float _721;
  float _722;
  float _723;
  float _727;
  float _728;
  float _732;
  float _739;
  float _742;
  float _745;
  float _750;
  float _759;
  float _783;
  float _784;
  float _800;
  float _801;
  float _803;
  float _815;
  float _819;
  float _823;
  float _840;
  float _862;
  bool _871;
  int _886;
  bool _887;
  bool _893;
  float _907;
  float _908;
  float _909;
  float _911;
  float _912;
  float _913;
  float _915;
  float _916;
  float _917;
  float _919;
  float _920;
  float _921;
  float _925;
  float _929;
  float _933;
  float _935;
  float _941;
  float _945;
  float _948;
  float _951;
  float _956;
  float _985;
  float _990;
  float _991;
  float _993;
  float _994;
  float _995;
  float _996;
  float _998;
  float _999;
  int _1001;
  int _1002;
  float _1004;
  float _1005;
  float _1006;
  float _1007;
  float _1009;
  float _1010;
  float _1011;
  float _1012;
  float _1014;
  float _1015;
  float _1016;
  float _1018;
  float _1019;
  float _1020;
  float _1022;
  float _1023;
  float _1024;
  float _1025;
  float _1031;
  float _1055;
  float _1056;
  float _1069;
  float _1073;
  float _1074;
  bool _1075;
  bool _1076;
  float _1080;
  float _1086;
  float _1089;
  float _1091;
  bool _1094;
  bool _1095;
  bool _1096;
  bool _1097;
  float _1107;
  float _1108;
  float _1119;
  float _1121;
  float _1122;
  float _1123;
  float _1128;
  float _1137;
  float _1140;
  float _1141;
  float _1142;
  float _1153;
  float _1155;
  float _1159;
  float _1166;
  float _1167;
  float _1168;
  float _1171;
  float _1174;
  float _1191;
  float _1192;
  float _1193;
  float _1211;
  float _1215;
  float _1238;
  bool _1241;
  bool _1242;
  bool _1243;
  bool _1244;
  float _1276;
  float _1282;
  int _1293;
  bool _1302;
  bool _1308;
  int _1310;
  uint _1313;
  float _1315;
  float _1342;
  float _1343;
  float _1345;
  float _1346;
  float _1348;
  float _1349;
  float _1350;
  float _1351;
  float _1352;
  float _1355;
  float _1365;
  float _1373;
  float _1380;
  bool _1381;
  float _1405;
  float4 _1412;
  float4 _1448;
  float _1470;
  float _1471;
  float _1480;
  float _1481;
  float _1482;
  float _1483;
  float _1486;
  float _1487;
  float _1491;
  float _1492;
  float _1493;
  float _1499;
  float _1523;
  float _1524;
  float _1540;
  float _1541;
  float _1543;
  float _1559;
  float _1563;
  float _1580;
  float _1599;
  float _1617;
  bool _1623;
  float _1638;
  float _1639;
  float _1640;
  float _1642;
  float _1643;
  float _1644;
  float _1646;
  float _1647;
  float _1648;
  float _1650;
  float _1651;
  float _1652;
  float _1656;
  float _1660;
  float _1664;
  float _1666;
  float _1672;
  float _1676;
  float _1679;
  float _1682;
  float _1687;
  float _1716;
  float _1717;
  float _1718;
  float _1720;
  float _1721;
  float _1722;
  float _1723;
  float _1725;
  float _1726;
  float _1727;
  float _1728;
  int _1730;
  int _1731;
  float _1733;
  float _1734;
  float _1735;
  float _1736;
  float _1738;
  float _1739;
  float _1740;
  float _1741;
  float _1743;
  float _1744;
  float _1745;
  float _1746;
  float _1748;
  float _1749;
  float _1750;
  float _1752;
  float _1753;
  float _1754;
  float _1755;
  float _1757;
  float _1758;
  float _1759;
  float _1765;
  float _1789;
  float _1790;
  float _1803;
  float _1807;
  float _1808;
  bool _1809;
  bool _1810;
  float _1814;
  float _1820;
  float _1823;
  float _1825;
  bool _1828;
  bool _1829;
  bool _1830;
  bool _1831;
  float _1841;
  float _1842;
  float _1853;
  float _1855;
  float _1856;
  float _1857;
  float _1862;
  float _1871;
  float _1874;
  float _1875;
  float _1876;
  float _1887;
  float _1889;
  float _1893;
  float _1900;
  float _1901;
  float _1902;
  float _1905;
  float _1908;
  float _1925;
  float _1926;
  float _1927;
  float _1945;
  float _1949;
  float _1972;
  bool _1975;
  bool _1976;
  bool _1977;
  bool _1978;
  float _2010;
  float _2016;
  float _2021;
  float _2028;
  float _2032;
  float _2058;
  int _2071;
  float _2080;
  float _2094;
  float _2103;
  float _2111;
  float _2113;
  float _2116;
  float _2122;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2155;
  float _2163;
  int _2171;
  float _2194;
  float _2195;
  float _2196;
  float _2198;
  float _2199;
  float _2200;
  float _2202;
  float _2203;
  float _2204;
  float _2206;
  float _2207;
  float _2208;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2215;
  float _2217;
  float _2218;
  float _2220;
  float _2221;
  float _2222;
  float _2226;
  float _2230;
  float _2234;
  float _2236;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2244;
  float _2245;
  float _2246;
  float _2257;
  float _2260;
  float _2261;
  float _2264;
  float _2266;
  float _2273;
  float _2283;
  float _2289;
  float _2297;
  int _2324;
  float _2337;
  float _2355;
  float _2357;
  float _2364;
  float _2365;
  float _2366;
  float _2381;
  float _2387;
  float _2395;
  float _2396;
  float _2399;
  float _2400;
  bool _2401;
  float _2427;
  float _2434;
  float _2435;
  float _2437;
  bool _2440;
  float _2441;
  float _2442;
  float _2443;
  bool _2444;
  float _2453;
  float _2456;
  float _2462;
  float _2484;
  float _2489;
  float _2491;
  float _2493;
  float _2499;
  float _2502;
  float _2503;
  float _2507;
  float _2535;
  float _2536;
  float _2537;
  float _2539;
  float _2540;
  float _2541;
  float _2543;
  float _2544;
  float _2545;
  float _2547;
  float _2548;
  float _2549;
  float _2553;
  float _2557;
  float _2561;
  float2 _2585;
  int _2593;
  float _2606;
  float _2612;
  float _2647;
  float _2648;
  float _2649;
  float _2651;
  float _2652;
  float _2653;
  float _2655;
  float _2656;
  float _2657;
  float _2659;
  float _2660;
  float _2661;
  float _2665;
  float _2669;
  float _2673;
  float _2676;
  float _2679;
  float _2682;
  float _2683;
  float _2689;
  float _2695;
  float _2710;
  float _2711;
  float _2712;
  float _2716;
  float _2717;
  float _2718;
  float _2722;
  float _2723;
  float _2724;
  float _2735;
  float _2736;
  float _2740;
  float _2741;
  float _2743;
  int _2745;
  float _2748;
  float _2749;
  float _2754;
  float _2759;
  float _2760;
  float _2761;
  float _2763;
  float _2784;
  float _2787;
  float _2788;
  float _2789;
  float _2792;
  float _2797;
  float _2800;
  float _2803;
  float _2807;
  float _2810;
  int _2825;
  float _2835;
  float _2839;
  int _2860;
  float _2861;
  float _2865;
  float _2870;
  float _2871;
  float _2875;
  float _2876;
  float _2880;
  float _2886;
  float _2891;
  bool _2892;
  float _2908;
  float _2913;
  float _2915;
  float _2916;
  float _2922;
  float _2966;
  float _2967;
  float _2983;
  float _2984;
  float _2986;
  float _2998;
  float _3002;
  float _3006;
  float _3025;
  float _3041;
  float _3044;
  float _3045;
  int _3062;
  bool _3068;
  float _3080;
  float _3081;
  float _3082;
  float _3084;
  float _3085;
  float _3086;
  float _3088;
  float _3089;
  float _3090;
  float _3092;
  float _3093;
  float _3094;
  float _3098;
  float _3102;
  float _3106;
  float _3108;
  float _3114;
  float _3118;
  float _3121;
  float _3124;
  float _3129;
  float _3158;
  float _3159;
  float _3160;
  float _3162;
  float _3163;
  float _3164;
  float _3165;
  float _3167;
  float _3168;
  float _3169;
  float _3170;
  int _3172;
  int _3173;
  float _3175;
  float _3176;
  float _3177;
  float _3178;
  float _3180;
  float _3181;
  float _3182;
  float _3183;
  float _3185;
  float _3186;
  float _3187;
  float _3188;
  float _3190;
  float _3191;
  float _3192;
  float _3194;
  float _3195;
  float _3196;
  float _3197;
  float _3203;
  float _3227;
  float _3228;
  float _3241;
  float _3245;
  float _3246;
  bool _3247;
  bool _3248;
  float _3252;
  float _3258;
  float _3261;
  float _3263;
  bool _3266;
  bool _3267;
  bool _3268;
  bool _3269;
  float _3279;
  float _3280;
  float _3291;
  float _3293;
  float _3294;
  float _3295;
  float _3300;
  float _3309;
  float _3312;
  float _3313;
  float _3314;
  float _3325;
  float _3327;
  float _3331;
  float _3338;
  float _3339;
  float _3340;
  float _3343;
  float _3346;
  float _3363;
  float _3364;
  float _3365;
  float _3383;
  float _3387;
  float _3410;
  bool _3413;
  bool _3414;
  bool _3415;
  bool _3416;
  float _3448;
  float _3454;
  float _3459;
  float _3467;
  float _3471;
  int _3501;
  float _3509;
  float _3528;
  float _3529;
  float _3530;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  int _3536;
  float4 _3569;
  int _3573;
  float _3574;
  float _3575;
  float _3576;
  float _3577;
  float _3581;
  float _3586;
  float _3589;
  float _3592;
  float _3593;
  float _3595;
  float _3601;
  float _3625;
  float _3626;
  float _3642;
  float _3643;
  float _3645;
  float _3657;
  float _3661;
  float _3665;
  float _3682;
  float _3704;
  bool _3713;
  bool _3727;
  bool _3730;
  float _3741;
  float _3742;
  float _3743;
  float _3745;
  float _3746;
  float _3747;
  float _3749;
  float _3750;
  float _3751;
  float _3753;
  float _3754;
  float _3755;
  float _3759;
  float _3763;
  float _3767;
  float _3769;
  float _3775;
  float _3779;
  float _3782;
  float _3785;
  float _3790;
  float _3819;
  float _3820;
  float _3821;
  float _3823;
  float _3824;
  float _3825;
  float _3826;
  float _3828;
  float _3829;
  float _3830;
  float _3831;
  int _3833;
  int _3834;
  float _3836;
  float _3837;
  float _3838;
  float _3839;
  float _3841;
  float _3842;
  float _3843;
  float _3844;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3851;
  float _3852;
  float _3853;
  float _3855;
  float _3856;
  float _3857;
  float _3858;
  float _3864;
  float _3888;
  float _3889;
  float _3902;
  float _3906;
  float _3907;
  bool _3908;
  bool _3909;
  float _3913;
  float _3919;
  float _3922;
  float _3924;
  bool _3927;
  bool _3928;
  bool _3929;
  bool _3930;
  float _3940;
  float _3941;
  float _3952;
  float _3954;
  float _3955;
  float _3956;
  float _3961;
  float _3970;
  float _3973;
  float _3974;
  float _3975;
  float _3986;
  float _3988;
  float _3992;
  float _3999;
  float _4000;
  float _4001;
  float _4004;
  float _4007;
  float _4024;
  float _4025;
  float _4026;
  float _4044;
  float _4048;
  float _4071;
  bool _4074;
  bool _4075;
  bool _4076;
  bool _4077;
  float _4109;
  float _4115;
  float _4120;
  float _4129;
  float _4133;
  int _4163;
  float _4172;
  float _4173;
  float _4174;
  float _4178;
  float _4183;
  float _4190;
  float _4214;
  float _4215;
  float _4231;
  float _4232;
  float _4234;
  float _4246;
  float _4250;
  float _4254;
  float _4271;
  float _4293;
  bool _4314;
  float _4325;
  float _4326;
  float _4327;
  float _4329;
  float _4330;
  float _4331;
  float _4333;
  float _4334;
  float _4335;
  float _4337;
  float _4338;
  float _4339;
  float _4343;
  float _4347;
  float _4351;
  float _4353;
  float _4359;
  float _4363;
  float _4366;
  float _4369;
  float _4374;
  float _4403;
  float _4404;
  float _4405;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  int _4417;
  int _4418;
  float _4420;
  float _4421;
  float _4422;
  float _4423;
  float _4425;
  float _4426;
  float _4427;
  float _4428;
  float _4430;
  float _4431;
  float _4432;
  float _4433;
  float _4435;
  float _4436;
  float _4437;
  float _4439;
  float _4440;
  float _4441;
  float _4442;
  float _4448;
  float _4472;
  float _4473;
  float _4486;
  float _4490;
  float _4491;
  bool _4492;
  bool _4493;
  float _4497;
  float _4503;
  float _4506;
  float _4508;
  bool _4511;
  bool _4512;
  bool _4513;
  bool _4514;
  float _4524;
  float _4525;
  float _4536;
  float _4538;
  float _4539;
  float _4540;
  float _4545;
  float _4554;
  float _4557;
  float _4558;
  float _4559;
  float _4570;
  float _4572;
  float _4576;
  float _4583;
  float _4584;
  float _4585;
  float _4588;
  float _4591;
  float _4608;
  float _4609;
  float _4610;
  float _4628;
  float _4632;
  float _4655;
  bool _4658;
  bool _4659;
  bool _4660;
  bool _4661;
  float _4693;
  float _4699;
  float _4704;
  float _4713;
  float _4717;
  int _4747;
  float _4762;
  float _4766;
  float _4774;
  float _4783;
  float _4808;
  float2 _4811;
  float _4814;
  float2 _4838;
  bool _4848;
  float _4850;
  float _4864;
  float _4870;
  float _4879;
  float _4897;
  float _4902;
  float _4903;
  float _4904;
  float _4905;
  float _4906;
  float _4907;
  float _4914;
  float _4917;
  float _4919;
  float _4926;
  float _4927;
  float _4928;
  float _4937;
  float _4938;
  float _4939;
  float _4940;
  float _4941;
  float _4943;
  float _4944;
  float _4946;
  float _4947;
  float _4952;
  float _4953;
  float _4954;
  float _4967;
  float _4968;
  float _4969;
  float _4970;
  float _4971;
  float _4972;
  float _4973;
  float _4980;
  float _4984;
  float _4987;
  float _4988;
  float _4996;
  float _5002;
  float _5009;
  float _5015;
  float _5022;
  float _5024;
  float _5031;
  float _5034;
  float _5037;
  float _5040;
  float _5070;
  float _5079;
  float _5080;
  float _5081;
  float _5100;
  float _5118;
  float _5123;
  float _5126;
  float _5131;
  float _5134;
  float _5139;
  float _5140;
  float _5142;
  float _5143;
  float _5144;
  float _5146;
  float _5148;
  float _5153;
  float _5154;
  float _5155;
  float _5172;
  float _5183;
  float _5188;
  float _5194;
  float _5210;
  float _5217;
  float _5224;
  float _5228;
  float _5229;
  float _5242;
  float _5243;
  float _5246;
  float _5247;
  float _5254;
  float _5255;
  float _5256;
  float _5273;
  float _5275;
  float _5276;
  float _5280;
  float _5284;
  float _5297;
  float _5298;
  float _5305;
  float _5306;
  float _5307;
  float _5339;
  uint _5371;
  float _5379;
  float _5384;
  float _5388;
  float _5400;
  float _5414;
  float _5415;
  float _5417;
  float _5418;
  float _5419;
  float _5420;
  float _5428;
  float _5429;
  float4 _5433;
  float _5445;
  float _5449;
  float _5458;
  float _5487;
  int _5490;
  float _5499;
  float _5502;
  float _5503;
  float _5504;
  float _5506;
  float _5507;
  float _5509;
  float _5510;
  float _5511;
  float _5512;
  float _5513;
  float _5516;
  float _5526;
  float _5534;
  float _5541;
  bool _5542;
  float _5566;
  float4 _5574;
  float4 _5610;
  float _5632;
  float _5633;
  float _5642;
  float _5643;
  float _5647;
  float _5648;
  float _5651;
  float _5652;
  float _5658;
  float _5659;
  float _5662;
  float _5665;
  float _5668;
  float _5675;
  float _5698;
  float _5699;
  float _5713;
  float _5714;
  float _5716;
  float _5732;
  float _5736;
  float _5753;
  float _5771;
  int _5795;
  bool _5802;
  float _5814;
  float _5815;
  float _5816;
  float _5818;
  float _5819;
  float _5820;
  float _5822;
  float _5823;
  float _5824;
  float _5826;
  float _5827;
  float _5828;
  float _5832;
  float _5836;
  float _5840;
  float _5842;
  float _5848;
  float _5852;
  float _5855;
  float _5858;
  float _5863;
  float _5892;
  float _5893;
  float _5894;
  float _5896;
  float _5897;
  float _5898;
  float _5899;
  float _5901;
  float _5902;
  float _5903;
  float _5904;
  int _5906;
  int _5907;
  float _5909;
  float _5910;
  float _5911;
  float _5912;
  float _5914;
  float _5915;
  float _5916;
  float _5917;
  float _5919;
  float _5920;
  float _5921;
  float _5922;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5937;
  float _5961;
  float _5962;
  float _5975;
  float _5979;
  float _5980;
  bool _5981;
  bool _5982;
  float _5986;
  float _5992;
  float _5995;
  float _5997;
  bool _6000;
  bool _6001;
  bool _6002;
  bool _6003;
  float _6013;
  float _6014;
  float _6025;
  float _6027;
  float _6028;
  float _6029;
  float _6034;
  float _6043;
  float _6046;
  float _6047;
  float _6048;
  float _6059;
  float _6061;
  float _6065;
  float _6072;
  float _6073;
  float _6074;
  float _6077;
  float _6080;
  float _6097;
  float _6098;
  float _6099;
  float _6117;
  float _6121;
  float _6144;
  bool _6147;
  bool _6148;
  bool _6149;
  bool _6150;
  float _6182;
  float _6188;
  float _6193;
  float _6200;
  float _6204;
  int _6234;
  float _6244;
  float _6247;
  float _6253;
  float _6254;
  float _6255;
  float _6256;
  float _6257;
  float _6258;
  float _6279;
  float _6287;
  float _6304;
  float _6305;
  float _6307;
  bool _6310;
  float _6311;
  float _6312;
  float _6313;
  bool _6314;
  float _6323;
  float _6326;
  float _6332;
  float _6355;
  float _6360;
  float _6362;
  float _6364;
  float _6370;
  float _6373;
  float _6374;
  float _6378;
  float _6406;
  float _6407;
  float _6408;
  float _6410;
  float _6411;
  float _6412;
  float _6414;
  float _6415;
  float _6416;
  float _6418;
  float _6419;
  float _6420;
  float _6424;
  float _6428;
  float _6432;
  float2 _6456;
  int _6464;
  float _6477;
  float _6483;
  float _6518;
  float _6519;
  float _6520;
  float _6522;
  float _6523;
  float _6524;
  float _6526;
  float _6527;
  float _6528;
  float _6530;
  float _6531;
  float _6532;
  float _6536;
  float _6540;
  float _6544;
  float _6547;
  float _6550;
  float _6553;
  float _6554;
  float _6560;
  float _6566;
  float _6581;
  float _6582;
  float _6583;
  float _6587;
  float _6588;
  float _6589;
  float _6593;
  float _6594;
  float _6595;
  float _6606;
  float _6607;
  float _6611;
  float _6612;
  float _6614;
  int _6616;
  float _6619;
  float _6620;
  float _6625;
  float _6630;
  float _6631;
  float _6632;
  float _6634;
  float _6655;
  float _6658;
  float _6659;
  float _6660;
  float _6663;
  float _6668;
  float _6671;
  float _6674;
  float _6678;
  float _6681;
  int _6696;
  float _6706;
  float _6710;
  int _6731;
  float _6732;
  float _6736;
  float _6741;
  float _6742;
  float _6746;
  float _6747;
  float _6751;
  float _6757;
  float _6762;
  bool _6763;
  float _6779;
  float _6784;
  float _6786;
  float _6787;
  float _6793;
  float _6837;
  float _6838;
  float _6854;
  float _6855;
  float _6857;
  float _6869;
  float _6873;
  float _6877;
  float _6896;
  float _6912;
  float _6915;
  float _6916;
  int _6933;
  bool _6939;
  float _6951;
  float _6952;
  float _6953;
  float _6955;
  float _6956;
  float _6957;
  float _6959;
  float _6960;
  float _6961;
  float _6963;
  float _6964;
  float _6965;
  float _6969;
  float _6973;
  float _6977;
  float _6979;
  float _6985;
  float _6989;
  float _6992;
  float _6995;
  float _7000;
  float _7029;
  float _7030;
  float _7031;
  float _7033;
  float _7034;
  float _7035;
  float _7036;
  float _7038;
  float _7039;
  float _7040;
  float _7041;
  int _7043;
  int _7044;
  float _7046;
  float _7047;
  float _7048;
  float _7049;
  float _7051;
  float _7052;
  float _7053;
  float _7054;
  float _7056;
  float _7057;
  float _7058;
  float _7059;
  float _7061;
  float _7062;
  float _7063;
  float _7065;
  float _7066;
  float _7067;
  float _7068;
  float _7074;
  float _7098;
  float _7099;
  float _7112;
  float _7116;
  float _7117;
  bool _7118;
  bool _7119;
  float _7123;
  float _7129;
  float _7132;
  float _7134;
  bool _7137;
  bool _7138;
  bool _7139;
  bool _7140;
  float _7150;
  float _7151;
  float _7162;
  float _7164;
  float _7165;
  float _7166;
  float _7171;
  float _7180;
  float _7183;
  float _7184;
  float _7185;
  float _7196;
  float _7198;
  float _7202;
  float _7209;
  float _7210;
  float _7211;
  float _7214;
  float _7217;
  float _7234;
  float _7235;
  float _7236;
  float _7254;
  float _7258;
  float _7281;
  bool _7284;
  bool _7285;
  bool _7286;
  bool _7287;
  float _7319;
  float _7325;
  float _7330;
  float _7338;
  float _7342;
  int _7372;
  float _7380;
  float _7399;
  float _7400;
  float _7401;
  float _7402;
  float _7403;
  float _7404;
  float _7405;
  float _7406;
  int _7407;
  float4 _7440;
  int _7444;
  float _7445;
  float _7446;
  float _7447;
  float _7448;
  float _7452;
  float _7457;
  float _7460;
  float _7463;
  float _7464;
  float _7466;
  float _7472;
  float _7496;
  float _7497;
  float _7513;
  float _7514;
  float _7516;
  float _7528;
  float _7532;
  float _7536;
  float _7553;
  float _7575;
  bool _7584;
  bool _7598;
  bool _7601;
  float _7612;
  float _7613;
  float _7614;
  float _7616;
  float _7617;
  float _7618;
  float _7620;
  float _7621;
  float _7622;
  float _7624;
  float _7625;
  float _7626;
  float _7630;
  float _7634;
  float _7638;
  float _7640;
  float _7646;
  float _7650;
  float _7653;
  float _7656;
  float _7661;
  float _7690;
  float _7691;
  float _7692;
  float _7694;
  float _7695;
  float _7696;
  float _7697;
  float _7699;
  float _7700;
  float _7701;
  float _7702;
  int _7704;
  int _7705;
  float _7707;
  float _7708;
  float _7709;
  float _7710;
  float _7712;
  float _7713;
  float _7714;
  float _7715;
  float _7717;
  float _7718;
  float _7719;
  float _7720;
  float _7722;
  float _7723;
  float _7724;
  float _7726;
  float _7727;
  float _7728;
  float _7729;
  float _7735;
  float _7759;
  float _7760;
  float _7773;
  float _7777;
  float _7778;
  bool _7779;
  bool _7780;
  float _7784;
  float _7790;
  float _7793;
  float _7795;
  bool _7798;
  bool _7799;
  bool _7800;
  bool _7801;
  float _7811;
  float _7812;
  float _7823;
  float _7825;
  float _7826;
  float _7827;
  float _7832;
  float _7841;
  float _7844;
  float _7845;
  float _7846;
  float _7857;
  float _7859;
  float _7863;
  float _7870;
  float _7871;
  float _7872;
  float _7875;
  float _7878;
  float _7895;
  float _7896;
  float _7897;
  float _7915;
  float _7919;
  float _7942;
  bool _7945;
  bool _7946;
  bool _7947;
  bool _7948;
  float _7980;
  float _7986;
  float _7991;
  float _8000;
  float _8004;
  int _8034;
  float _8043;
  float _8044;
  float _8045;
  float _8049;
  float _8054;
  float _8061;
  float _8085;
  float _8086;
  float _8102;
  float _8103;
  float _8105;
  float _8117;
  float _8121;
  float _8125;
  float _8142;
  float _8164;
  bool _8185;
  float _8196;
  float _8197;
  float _8198;
  float _8200;
  float _8201;
  float _8202;
  float _8204;
  float _8205;
  float _8206;
  float _8208;
  float _8209;
  float _8210;
  float _8214;
  float _8218;
  float _8222;
  float _8224;
  float _8230;
  float _8234;
  float _8237;
  float _8240;
  float _8245;
  float _8274;
  float _8275;
  float _8276;
  float _8278;
  float _8279;
  float _8280;
  float _8281;
  float _8283;
  float _8284;
  float _8285;
  float _8286;
  int _8288;
  int _8289;
  float _8291;
  float _8292;
  float _8293;
  float _8294;
  float _8296;
  float _8297;
  float _8298;
  float _8299;
  float _8301;
  float _8302;
  float _8303;
  float _8304;
  float _8306;
  float _8307;
  float _8308;
  float _8310;
  float _8311;
  float _8312;
  float _8313;
  float _8319;
  float _8343;
  float _8344;
  float _8357;
  float _8361;
  float _8362;
  bool _8363;
  bool _8364;
  float _8368;
  float _8374;
  float _8377;
  float _8379;
  bool _8382;
  bool _8383;
  bool _8384;
  bool _8385;
  float _8395;
  float _8396;
  float _8407;
  float _8409;
  float _8410;
  float _8411;
  float _8416;
  float _8425;
  float _8428;
  float _8429;
  float _8430;
  float _8441;
  float _8443;
  float _8447;
  float _8454;
  float _8455;
  float _8456;
  float _8459;
  float _8462;
  float _8479;
  float _8480;
  float _8481;
  float _8499;
  float _8503;
  float _8526;
  bool _8529;
  bool _8530;
  bool _8531;
  bool _8532;
  float _8564;
  float _8570;
  float _8575;
  float _8584;
  float _8588;
  int _8618;
  float _8633;
  float _8637;
  float _8645;
  float _8654;
  float _8679;
  float2 _8682;
  float _8685;
  float2 _8709;
  float _8730;
  float _8731;
  float _8732;
  float _8733;
  float _8734;
  float _8735;
  float _8742;
  float _8745;
  float _8747;
  float _8754;
  float _8755;
  float _8765;
  float _8766;
  float _8767;
  float _8769;
  float _8771;
  float _8774;
  float _8780;
  float _8781;
  float _8782;
  float _8795;
  float _8796;
  float _8797;
  float _8798;
  float _8799;
  float _8800;
  float _8801;
  float _8808;
  float _8812;
  float _8813;
  float _8817;
  float _8822;
  float _8828;
  float _8835;
  float _8841;
  float _8848;
  float _8850;
  float _8857;
  float _8858;
  float _8860;
  float _8862;
  float _8870;
  float _8874;
  float _8895;
  float _8904;
  float _8905;
  float _8906;
  float _8919;
  float _8920;
  float _8921;
  float _8925;
  float _8930;
  float _8935;
  float _8941;
  float _8942;
  float _8946;
  float _8952;
  float _8956;
  float _8962;
  float _8965;
  float _8969;
  float _8978;
  float _8979;
  float _8980;
  float _8993;
  float _8994;
  float _8995;
  float _8996;
  float _9007;
  float _9012;
  float _9018;
  float _9078;
  float _9079;
  float _9083;
  float _9087;
  float _9088;
  float _9095;
  float _9096;
  float _9102;
  float _9103;
  float _9104;
  float _9105;
  float _9108;
  float _9110;
  float _9113;
  float _9115;
  float _9117;
  float _9123;
  float _9124;
  float _9130;
  bool _9131;
  float _9155;
  float _9160;
  float4 _9163;
  float4 _9168;
  float _9175;
  float _9176;
  float _9180;
  float _9186;
  float _9187;
  float _9194;
  float _9195;
  float4 _9200;
  float4 _9205;
  float _9209;
  float _9215;
  float _9216;
  float _9217;
  float _9218;
  float _9221;
  float _9224;
  float _9231;
  float _9237;
  bool _9238;
  float _9262;
  float _9267;
  float4 _9268;
  float4 _9272;
  float4 _9282;
  float4 _9286;
  float _9299;
  float _9300;
  float _9301;
  float _9302;
  float _9303;
  float _9304;
  float _9310;
  float _9317;
  float _9318;
  float _9320;
  float _9321;
  float _9322;
  float _9323;
  float _9324;
  float _9345;
  float _9346;
  float _9347;
  float _9348;
  float _9349;
  float _9350;
  bool _9351;
  bool _9357;
  float _9393;
  float _9399;
  float _9406;
  float _9411;
  float _9418;
  float _9419;
  float _9420;
  float _9423;
  float _9443;
  float _9444;
  float _9449;
  float _9452;
  float _9455;
  float _9461;
  float _9462;
  float _9463;
  float _9487;
  float _9514;
  float4 _9515;
  float4 _9519;
  float _9524;
  float _9525;
  float _9535;
  float4 _9539;
  float4 _9543;
  float _9574;
  float4 _9575;
  float4 _9579;
  float4 _9589;
  float4 _9593;
  float _9618;
  float _9619;
  float _9693;
  float _9704;
  float _9705;
  float _9706;
  float _9725;
  float _9726;
  float _9727;
  float _9728;
  float _9729;
  float _9730;
  float _9774;
  int __loop_jump_target = -1;
  float _40[4];
  _41 = (float)((uint)(SV_DispatchThreadID.x));
  _42 = (float)((uint)(SV_DispatchThreadID.y));
  _63 = ((_bufferSizeAndInvSize.z * 2.0f) * ((((_41 + 0.5f) * 2.0f) + -0.5f) + ((float)((uint)((uint)(_frameNumber.x & 1)))))) + -1.0f;
  _66 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * ((((_42 + 0.5f) * 2.0f) + -0.5f) + ((float)((uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))));
  _104 = mad((_invViewProjRelative[3].z), 1e-07f, mad((_invViewProjRelative[3].y), _66, (_63 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
  _105 = (mad((_invViewProjRelative[0].z), 1e-07f, mad((_invViewProjRelative[0].y), _66, (_63 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _104;
  _106 = (mad((_invViewProjRelative[1].z), 1e-07f, mad((_invViewProjRelative[1].y), _66, (_63 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _104;
  _107 = (mad((_invViewProjRelative[2].z), 1e-07f, mad((_invViewProjRelative[2].y), _66, (_63 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _104;
  _109 = rsqrt(dot(float3(_105, _106, _107), float3(_105, _106, _107)));  // [sem: invLength]
  _110 = _109 * _105;
  _111 = _109 * _106;
  _112 = _109 * _107;
  _115 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 255)));
  _123 = frac(frac(dot(float2(((_115 * 32.665f) + _41), ((_115 * 11.815f) + _42)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _142 = _atmosphereThickness + _earthRadius;
  _143 = _earthRadius + _viewPos.y;
  _144 = dot(float3(_110, _111, _112), float3(_110, _111, _112));
  _146 = dot(float3(_viewPos.x, _143, _viewPos.z), float3(_110, _111, _112)) * 2.0f;
  _147 = dot(float3(_viewPos.x, _143, _viewPos.z), float3(_viewPos.x, _143, _viewPos.z));
  _150 = _146 * _146;
  _151 = _144 * 4.0f;
  _153 = _150 - ((_147 - (_142 * _142)) * _151);
  if (!(_153 < 0.0f)) {
    _161 = ((sqrt(_153) - _146) / (_144 * 2.0f));
  } else {
    _161 = -1.0f;
  }
  if (!(_161 <= 0.0f)) {
    _168 = (_underwaterLightExtinction == 0.0f);
    if (!_168) {
      // [sem: expr_sat]
      _181 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _181 = 0.0f;  // [sem: expr_sat]
    }
    _185 = -0.0f - (_underwatertExtinctionScale.x * _underwaterLightExtinction);
    _191 = min(_inverseExposureBoostMax, max(1.0f, _exposure0.x));
    _195 = exp2(((_181 * _185) / _191) * 1.442695f) * _precomputedAmbient7.y;
    _200 = dot(float3(_110, _111, _112), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
    _203 = _cloudPhaseConstFront * _cloudPhaseConstFront;
    _210 = (_200 * _200) + 1.0f;
    _211 = _203 + 1.0f;
    _212 = _200 * 2.0f;
    _219 = (((1.0f - _203) * 3.0f) / ((_203 + 2.0f) * 2.0f)) * 0.07957747f;
    _220 = (_210 / exp2(log2(_211 - (_cloudPhaseConstFront * _212)) * 1.5f)) * _219;
    _222 = _cloudPhaseConstBack * _cloudPhaseConstBack;
    _228 = _222 + 1.0f;
    _229 = _cloudPhaseConstBack * -2.0f;
    _236 = (((1.0f - _222) * 3.0f) / ((_222 + 2.0f) * 2.0f)) * 0.039788734f;
    _238 = ((_210 / exp2(log2(_228 - (_229 * _200)) * 1.5f)) * _236) + _220;
    if (!_168) {
      // [sem: expr_sat]
      _252 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _252 = 0.0f;  // [sem: expr_sat]
    }
    _257 = exp2(((_252 * _185) / _191) * 1.442695f) * _precomputedAmbient7.w;
    _262 = dot(float3(_110, _111, _112), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
    _264 = (_262 * _262) + 1.0f;
    _265 = _262 * 2.0f;
    _272 = (_264 / exp2(log2(_211 - (_265 * _cloudPhaseConstFront)) * 1.5f)) * _219;
    _280 = ((_264 / exp2(log2(_228 - (_229 * _262)) * 1.5f)) * _236) + _272;
    _283 = min(_cloudVisibleRange, (((_cloudVisibleRange * -0.9f) * saturate(_111 * 8.0f)) + _cloudVisibleRange));
    if (_renderFlags.x > 0.5f) {
      if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_cloudDensityVolumeInfo.y & 1) == 0) {
          _492 = 0.0f;
          _493 = 3.4028235e+38f;
          _494 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _299 = 0;
          _300 = 3.4028235e+38f;
          _301 = 0.0f;
          _302 = 0;
          while(true) {
            if ((uint)_299 < (uint)_cloudDensityVolumeInfo.x) {
              _307 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[0].x;
              _308 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[1].x;
              _309 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[2].x;
              _311 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[0].y;
              _312 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[1].y;
              _313 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[2].y;
              _315 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[0].z;
              _316 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[1].z;
              _317 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[2].z;
              _319 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[0].w;
              _320 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[1].w;
              _321 = __3__37__0__0__g_cloudDensityVolumes[_299]._relativeWorldToLocal[2].w;
              _325 = mad(_315, _viewPos.z, mad(_311, _viewPos.y, (_307 * _viewPos.x))) + _319;
              _329 = mad(_316, _viewPos.z, mad(_312, _viewPos.y, (_308 * _viewPos.x))) + _320;
              _333 = mad(_317, _viewPos.z, mad(_313, _viewPos.y, (_309 * _viewPos.x))) + _321;
              _336 = mad(_315, _112, mad(_311, _111, (_307 * _110)));
              _339 = mad(_316, _112, mad(_312, _111, (_308 * _110)));
              _342 = mad(_317, _112, mad(_313, _111, (_309 * _110)));
              _343 = abs(_336);
              if (!(_343 < 1e-06f) || !(abs(_325) > 0.5f)) {
                _349 = abs(_339);
                if (!(_349 < 1e-06f) || !(abs(_329) > 0.5f)) {
                  _355 = abs(_342);
                  if (!(_355 < 1e-06f) || !(abs(_333) > 0.5f)) {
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
                        if (_449 < 1e-12f) {
                          _473 = (_452 < 0.0f);
                          _474 = _395;
                          _475 = _396;
                          if (_473) {
                            _482 = min(_300, _474);
                            _483 = max(_301, _475);
                            _484 = ((int)(_302) | (int)((int)((uint)(1) << _299)));
                          } else {
                            _482 = _300;
                            _483 = _301;
                            _484 = _302;
                          }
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
                            if (_473) {
                              _482 = min(_300, _474);
                              _483 = max(_301, _475);
                              _484 = ((int)(_302) | (int)((int)((uint)(1) << _299)));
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
              } else {
                _482 = _300;
                _483 = _301;
                _484 = _302;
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
      if (!((uint)((int)((uint)((uint)(_heightFogDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_heightFogDensityVolumeInfo.y & 1) == 0) {
          _624 = 0.0f;
          _625 = 3.4028235e+38f;
          _626 = ((int)((uint)((uint)(1) << (_heightFogDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _509 = 0;
          _510 = 3.4028235e+38f;
          _511 = 0.0f;
          _512 = 0;
          while(true) {
            if ((uint)_509 < (uint)_heightFogDensityVolumeInfo.x) {
              _517 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[0].x;
              _518 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[1].x;
              _519 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[2].x;
              _521 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[0].y;
              _522 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[1].y;
              _523 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[2].y;
              _525 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[0].z;
              _526 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[1].z;
              _527 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[2].z;
              _529 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[0].w;
              _530 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[1].w;
              _531 = __3__37__0__0__g_heightFogDensityVolumes[_509]._relativeWorldToLocal[2].w;
              _535 = mad(_525, _viewPos.z, mad(_521, _viewPos.y, (_517 * _viewPos.x))) + _529;
              _539 = mad(_526, _viewPos.z, mad(_522, _viewPos.y, (_518 * _viewPos.x))) + _530;
              _543 = mad(_527, _viewPos.z, mad(_523, _viewPos.y, (_519 * _viewPos.x))) + _531;
              _546 = mad(_525, _112, mad(_521, _111, (_517 * _110)));
              _549 = mad(_526, _112, mad(_522, _111, (_518 * _110)));
              _552 = mad(_527, _112, mad(_523, _111, (_519 * _110)));
              _553 = abs(_546);
              if (!(_553 < 1e-06f) || !(abs(_535) > 0.5f)) {
                _559 = abs(_549);
                if (!(_559 < 1e-06f) || !(abs(_539) > 0.5f)) {
                  _565 = abs(_552);
                  if (!(_565 < 1e-06f) || !(abs(_543) > 0.5f)) {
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
                  } else {
                    _614 = _510;
                    _615 = _511;
                    _616 = _512;
                  }
                } else {
                  _614 = _510;
                  _615 = _511;
                  _616 = _512;
                }
              } else {
                _614 = _510;
                _615 = _511;
                _616 = _512;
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
      _632 = log2(exp2(log2(max(1.0f, (_cloudVisibleRange * 0.00033333333f))) * 0.015625f));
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
        _674 = _distanceScale * _669;
        _678 = (_671 * _110) + _viewPos.x;
        _679 = (_671 * _111) + _viewPos.y;
        _680 = (_671 * _112) + _viewPos.z;
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _702 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_678 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_680 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
        _709 = select(((_671 >= _492) && (_671 <= _493)), _494, 0);
        _713 = select(((_667 >= _492) && (_667 <= _493)), _494, 0);
        _717 = select(((_671 >= _624) && (_671 <= _625)), _626, 0);
        _721 = (_667 * _110) + _viewPos.x;
        _722 = (_667 * _111) + _viewPos.y;
        _723 = (_667 * _112) + _viewPos.z;
        _727 = _721 - _viewPos.x;
        _728 = _723 - _viewPos.z;
        _732 = sqrt((_727 * _727) + (_728 * _728));
        _739 = _cloudAltitude - (max(((_732 * _732) + -400000.0f), 0.0f) * 1e-06f);
        _742 = _cloudDetailScale * 0.004f;
        _745 = _cloudBaseScale * 0.0004f;
        _750 = _earthRadius + _722;
        _759 = ((sqrt(((_723 * _723) + (_721 * _721)) + (_750 * _750)) - _739) - _earthRadius) / _cloudThickness;
        if (!((_759 < 0.0f) || (_759 > 1.0f))) {
          _783 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
          _784 = _722 - _739;
          _800 = _742 / _745;
          _801 = _800 * _745;
          _803 = _800 * _783;
          _815 = saturate(max((_732 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
          _819 = (4.0f - (_815 * 3.0f)) * (_cloudDetailScale * 0.001884f);
          _823 = _801 * 4.355f;
          _840 = 1.0f - sqrt(saturate((1.0f - _759) * 1.4285715f));
          _862 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_742 * _721) - (_801 * _cloudScroll.x)), ((_784 * _742) - _803), ((_742 * _723) - (_801 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_815 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_819 * _721) - (_823 * _cloudScroll.x)), ((_819 * _784) - (_803 * 4.355f)), ((_819 * _723) - (_823 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_759 * 4.0f) * 0.8f) + 0.2f);
          _869 = (saturate(((saturate(saturate(((_702.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_745 * (_721 - _cloudScroll.x)), ((_745 * _784) - _783), (_745 * (_723 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_840 * 0.5f), ((_840 * _840) * _840))) * saturate(_759 * 10.0f)) - _862) / (1.0f - _862)) * _cloudAlpha);
        } else {
          _869 = 0.0f;
        }
        _871 = (_cloudFadeRange > 1e-05f);
        if (_871) {
          _881 = saturate((((1.0f - _cloudNear) * _732) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
        } else {
          _881 = 1.0f;  // [sem: expr_sat]
        }
        _886 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
        _887 = (_886 == 0);
        if (!((_713 == 0) || _887)) {
          _893 = ((_cloudDensityVolumeInfo.y & 32) != 0);
          _897 = 0.0f;
          _898 = 0;
          while(true) {
            if ((uint)_898 < (uint)_886) {
              if (!((((int)((uint)(1) << _898)) & _713) == 0)) {
                _907 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[0].x;
                _908 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[1].x;
                _909 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[2].x;
                _911 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[0].y;
                _912 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[1].y;
                _913 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[2].y;
                _915 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[0].z;
                _916 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[1].z;
                _917 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[2].z;
                _919 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[0].w;
                _920 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[1].w;
                _921 = __3__37__0__0__g_cloudDensityVolumes[_898]._relativeWorldToLocal[2].w;
                _925 = mad(_915, _723, mad(_911, _722, (_907 * _721))) + _919;
                _929 = mad(_916, _723, mad(_912, _722, (_908 * _721))) + _920;
                _933 = mad(_917, _723, mad(_913, _722, (_909 * _721))) + _921;
                _935 = abs(_929);
                _941 = max((abs(_925) + -0.5f), max((_935 + -0.5f), (abs(_933) + -0.5f)));
                if (!(_941 >= 0.0f)) {
                  _945 = __3__37__0__0__g_cloudDensityVolumes[_898]._shapeParameter.y;
                  _948 = max((saturate(_945) * 0.5f), 0.0001f);
                  _951 = saturate((_948 + _941) / _948);  // [sem: expr_sat]
                  _956 = 1.0f - ((_951 * _951) * (3.0f - (_951 * 2.0f)));
                  if (!(_956 <= 0.0f)) {
                    if (!(_893) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_925 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_929 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_933 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_898)) << 3))), 0))).x) > 0.5f)) {
                      _985 = __3__37__0__0__g_cloudDensityVolumes[_898]._shapeParameter.x;
                      if ((_cloudDensityVolumeInfo.y & 96) == 96) {
                        _1292 = ((_956 * _985) + _897);
                      } else {
                        _990 = __3__37__0__0__g_cloudDensityVolumes[_898]._shapeParameter.z;
                        _991 = __3__37__0__0__g_cloudDensityVolumes[_898]._shapeParameter.w;
                        _993 = __3__37__0__0__g_cloudDensityVolumes[_898]._macroNoiseParameter.x;
                        _994 = __3__37__0__0__g_cloudDensityVolumes[_898]._macroNoiseParameter.y;
                        _995 = __3__37__0__0__g_cloudDensityVolumes[_898]._macroNoiseParameter.z;
                        _996 = __3__37__0__0__g_cloudDensityVolumes[_898]._macroNoiseParameter.w;
                        _998 = __3__37__0__0__g_cloudDensityVolumes[_898]._detailNoiseParameter.z;
                        _999 = __3__37__0__0__g_cloudDensityVolumes[_898]._detailNoiseParameter.w;
                        _1001 = __3__37__0__0__g_cloudDensityVolumes[_898]._modeParameter.x;
                        _1002 = __3__37__0__0__g_cloudDensityVolumes[_898]._modeParameter.y;
                        _1004 = __3__37__0__0__g_cloudDensityVolumes[_898]._vortexParameter.x;
                        _1005 = __3__37__0__0__g_cloudDensityVolumes[_898]._vortexParameter.y;
                        _1006 = __3__37__0__0__g_cloudDensityVolumes[_898]._vortexParameter.z;
                        _1007 = __3__37__0__0__g_cloudDensityVolumes[_898]._vortexParameter.w;
                        _1009 = __3__37__0__0__g_cloudDensityVolumes[_898]._spiralParameter.x;
                        _1010 = __3__37__0__0__g_cloudDensityVolumes[_898]._spiralParameter.y;
                        _1011 = __3__37__0__0__g_cloudDensityVolumes[_898]._spiralParameter.z;
                        _1012 = __3__37__0__0__g_cloudDensityVolumes[_898]._spiralParameter.w;
                        _1014 = __3__37__0__0__g_cloudDensityVolumes[_898]._animationParameter.x;
                        _1015 = __3__37__0__0__g_cloudDensityVolumes[_898]._animationParameter.y;
                        _1016 = __3__37__0__0__g_cloudDensityVolumes[_898]._animationParameter.w;
                        _1018 = __3__37__0__0__g_cloudDensityVolumes[_898]._flowParameter.x;
                        _1019 = __3__37__0__0__g_cloudDensityVolumes[_898]._flowParameter.y;
                        _1020 = __3__37__0__0__g_cloudDensityVolumes[_898]._flowParameter.z;
                        _1022 = __3__37__0__0__g_cloudDensityVolumes[_898]._tornadoParameter.x;
                        _1023 = __3__37__0__0__g_cloudDensityVolumes[_898]._tornadoParameter.y;
                        _1024 = __3__37__0__0__g_cloudDensityVolumes[_898]._tornadoParameter.z;
                        _1025 = __3__37__0__0__g_cloudDensityVolumes[_898]._tornadoParameter.w;
                        if (_893) {
                          _1069 = sqrt((_933 * _933) + (_925 * _925)) * 2.0f;
                          _1073 = saturate(1.0f - (_1069 / max(_1005, 0.0001f)));  // [sem: expr_sat]
                          _1074 = _time.x * _1016;
                          _1075 = (_1001 == 1);
                          _1076 = (_1001 == 2);
                          if (_1075) {
                            _1153 = exp2(log2(_1073) * max(_1012, 0.0001f));
                            _1155 = max(_1011, 0.0001f);
                            _1159 = _929 / (((max(_1010, 0.0001f) - _1155) * _1153) + _1155);
                            _1166 = (((_1073 * _1073) * _1004) * ((_1069 * _1006) + _929)) - (_1073 * _1074);
                            _1167 = sin(_1166);
                            _1168 = cos(_1166);
                            _1171 = (_1168 * _925) - (_1167 * _933);
                            _1174 = (_1168 * _933) + (_1167 * _925);
                            if (_1076) {
                              _1176 = 0.0f;
                              _1177 = 1.0f;
                              _1178 = _1153;
                              _1179 = _1073;
                              _1180 = _1171;
                              _1181 = _1159;
                              _1182 = _1174;
                              _1202 = _1177;
                              _1203 = _1178;
                              _1204 = _1179;
                              _1205 = _1180;
                              _1206 = _1181;
                              _1207 = _1182;
                              _1208 = max(_1176, ((_935 * 2.0f) + -1.0f));
                            } else {
                              _1187 = _1153;
                              _1188 = _1171;
                              _1189 = _1159;
                              _1190 = _1174;
                              _1191 = _1188 * 2.0f;
                              _1192 = _1189 * 2.0f;
                              _1193 = _1190 * 2.0f;
                              _1202 = 1.0f;
                              _1203 = _1187;
                              _1204 = _1073;
                              _1205 = _1188;
                              _1206 = _1189;
                              _1207 = _1190;
                              _1208 = (sqrt(((_1192 * _1192) + (_1191 * _1191)) + (_1193 * _1193)) + -1.0f);
                            }
                          } else {
                            if (_1076) {
                              _1080 = saturate(_929 + 0.5f);  // [sem: expr_sat]
                              _1086 = max(_1022, 0.0001f);
                              _1089 = ((max(_1023, 0.0001f) - _1086) * exp2(log2(_1080) * max(_1024, 0.0001f))) + _1086;
                              _1091 = atan(_933 / _925);
                              _1094 = (_925 < 0.0f);
                              _1095 = (_925 == 0.0f);
                              _1096 = (_933 >= 0.0f);
                              _1097 = (_933 < 0.0f);
                              _1107 = max(((float)((uint)((uint)(_1002)))), 1.0f);
                              _1108 = _1080 * _1006;
                              _1119 = _1089 * _999;
                              _1121 = max((_1089 - _1119), 0.0f);
                              _1122 = _1069 - _1121;
                              _1123 = _1121 * (acos(min(max(cos(((((_1108 * -6.2831855f) - _1074) + select((_1095 && _1096), 1.5707964f, select((_1095 && _1097), -1.5707964f, select((_1094 && _1097), (_1091 + -3.1415927f), select((_1094 && _1096), (_1091 + 3.1415927f), _1091))))) * _1107) + _1009), -1.0f), 1.0f)) / _1107);
                              _1128 = _1069 - _1089;
                              _1137 = saturate(1.0f - (_1069 / _1089));  // [sem: expr_sat]
                              _1140 = ((_1137 + _1108) * _1004) - _1074;
                              _1141 = sin(_1140);
                              _1142 = cos(_1140);
                              _1176 = ((saturate(_1007) * (((-0.0f - _1128) - _1119) + sqrt((_1122 * _1122) + (_1123 * _1123)))) + _1128);
                              _1177 = _1089;
                              _1178 = 0.0f;
                              _1179 = _1137;
                              _1180 = ((_1142 * _925) - (_1141 * _933));
                              _1181 = _929;
                              _1182 = ((_1142 * _933) + (_1141 * _925));
                              _1202 = _1177;
                              _1203 = _1178;
                              _1204 = _1179;
                              _1205 = _1180;
                              _1206 = _1181;
                              _1207 = _1182;
                              _1208 = max(_1176, ((_935 * 2.0f) + -1.0f));
                            } else {
                              _1187 = 0.0f;
                              _1188 = _925;
                              _1189 = _929;
                              _1190 = _933;
                              _1191 = _1188 * 2.0f;
                              _1192 = _1189 * 2.0f;
                              _1193 = _1190 * 2.0f;
                              _1202 = 1.0f;
                              _1203 = _1187;
                              _1204 = _1073;
                              _1205 = _1188;
                              _1206 = _1189;
                              _1207 = _1190;
                              _1208 = (sqrt(((_1192 * _1192) + (_1191 * _1191)) + (_1193 * _1193)) + -1.0f);
                            }
                          }
                          if (_994 > 0.0f) {
                            _1211 = _time.x * _1015;
                            _1215 = max(_993, 0.0001f);
                            _1233 = (_1208 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1211 * _1018) + _995) + (_1215 * _1205)), (((_1211 * _1019) + _996) + (_1215 * _1206)), (((_1211 * _1020) + _998) + (_1215 * _1207))), 0.0f)).x) + -0.5f) * _994));
                          } else {
                            _1233 = _1208;
                          }
                          if (_1075 && (_1007 > 0.0f)) {
                            _1238 = atan(_933 / _925);
                            _1241 = (_925 < 0.0f);
                            _1242 = (_925 == 0.0f);
                            _1243 = (_933 >= 0.0f);
                            _1244 = (_933 < 0.0f);
                            _1266 = (_1233 - (((_1007 * 0.5f) * _1204) * cos(((((_1069 * _1006) - _1074) + select((_1242 && _1243), 1.5707964f, select((_1242 && _1244), -1.5707964f, select((_1241 && _1244), (_1238 + -3.1415927f), select((_1241 && _1243), (_1238 + 3.1415927f), _1238))))) * max(((float)((uint)((uint)(_1002)))), 1.0f)) + _1009)));
                          } else {
                            _1266 = _1233;
                          }
                          if (_1076 && (_1025 > 0.0f)) {
                            _1274 = max(_1266, ((_1202 * _1025) - _1069));
                          } else {
                            _1274 = _1266;
                          }
                          _1276 = max(_991, 0.0001f);
                          _1282 = saturate((((_990 - (_1203 * _1014)) + _1274) + _1276) / (_1276 * 2.0f));  // [sem: expr_sat]
                          _1292 = (((_956 * _985) * (1.0f - ((_1282 * _1282) * (3.0f - (_1282 * 2.0f))))) + _897);
                        } else {
                          _1031 = (max(_994, 0.0f) * 0.5f) + (max(_991, 0.0001f) - _990);
                          if (_1001 == 1) {
                            _1053 = (((_1031 + 1.001f) + max(_1014, 0.0f)) + (max(_1007, 0.0f) * 0.5f));
                            _1054 = (1.0f / max(max(_1010, _1011), 0.0001f));
                          } else {
                            if (_1001 == 2) {
                              _1053 = ((_1031 + 0.001f) + max(max(_1022, _1023), 0.0001f));
                              _1054 = 0.0f;
                            } else {
                              _1053 = (_1031 + 1.001f);
                              _1054 = 1.0f;
                            }
                          }
                          _1055 = _1053 * 0.5f;
                          _1056 = _1054 * _929;
                          if (_1055 > 0.0f) {
                            if (dot(float3(_925, _1056, _933), float3(_925, _1056, _933)) < (_1055 * _1055)) {
                              _1069 = sqrt((_933 * _933) + (_925 * _925)) * 2.0f;
                              _1073 = saturate(1.0f - (_1069 / max(_1005, 0.0001f)));  // [sem: expr_sat]
                              _1074 = _time.x * _1016;
                              _1075 = (_1001 == 1);
                              _1076 = (_1001 == 2);
                              if (_1075) {
                                _1153 = exp2(log2(_1073) * max(_1012, 0.0001f));
                                _1155 = max(_1011, 0.0001f);
                                _1159 = _929 / (((max(_1010, 0.0001f) - _1155) * _1153) + _1155);
                                _1166 = (((_1073 * _1073) * _1004) * ((_1069 * _1006) + _929)) - (_1073 * _1074);
                                _1167 = sin(_1166);
                                _1168 = cos(_1166);
                                _1171 = (_1168 * _925) - (_1167 * _933);
                                _1174 = (_1168 * _933) + (_1167 * _925);
                                if (_1076) {
                                  _1176 = 0.0f;
                                  _1177 = 1.0f;
                                  _1178 = _1153;
                                  _1179 = _1073;
                                  _1180 = _1171;
                                  _1181 = _1159;
                                  _1182 = _1174;
                                  _1202 = _1177;
                                  _1203 = _1178;
                                  _1204 = _1179;
                                  _1205 = _1180;
                                  _1206 = _1181;
                                  _1207 = _1182;
                                  _1208 = max(_1176, ((_935 * 2.0f) + -1.0f));
                                } else {
                                  _1187 = _1153;
                                  _1188 = _1171;
                                  _1189 = _1159;
                                  _1190 = _1174;
                                  _1191 = _1188 * 2.0f;
                                  _1192 = _1189 * 2.0f;
                                  _1193 = _1190 * 2.0f;
                                  _1202 = 1.0f;
                                  _1203 = _1187;
                                  _1204 = _1073;
                                  _1205 = _1188;
                                  _1206 = _1189;
                                  _1207 = _1190;
                                  _1208 = (sqrt(((_1192 * _1192) + (_1191 * _1191)) + (_1193 * _1193)) + -1.0f);
                                }
                              } else {
                                if (_1076) {
                                  _1080 = saturate(_929 + 0.5f);  // [sem: expr_sat]
                                  _1086 = max(_1022, 0.0001f);
                                  _1089 = ((max(_1023, 0.0001f) - _1086) * exp2(log2(_1080) * max(_1024, 0.0001f))) + _1086;
                                  _1091 = atan(_933 / _925);
                                  _1094 = (_925 < 0.0f);
                                  _1095 = (_925 == 0.0f);
                                  _1096 = (_933 >= 0.0f);
                                  _1097 = (_933 < 0.0f);
                                  _1107 = max(((float)((uint)((uint)(_1002)))), 1.0f);
                                  _1108 = _1080 * _1006;
                                  _1119 = _1089 * _999;
                                  _1121 = max((_1089 - _1119), 0.0f);
                                  _1122 = _1069 - _1121;
                                  _1123 = _1121 * (acos(min(max(cos(((((_1108 * -6.2831855f) - _1074) + select((_1095 && _1096), 1.5707964f, select((_1095 && _1097), -1.5707964f, select((_1094 && _1097), (_1091 + -3.1415927f), select((_1094 && _1096), (_1091 + 3.1415927f), _1091))))) * _1107) + _1009), -1.0f), 1.0f)) / _1107);
                                  _1128 = _1069 - _1089;
                                  _1137 = saturate(1.0f - (_1069 / _1089));  // [sem: expr_sat]
                                  _1140 = ((_1137 + _1108) * _1004) - _1074;
                                  _1141 = sin(_1140);
                                  _1142 = cos(_1140);
                                  _1176 = ((saturate(_1007) * (((-0.0f - _1128) - _1119) + sqrt((_1122 * _1122) + (_1123 * _1123)))) + _1128);
                                  _1177 = _1089;
                                  _1178 = 0.0f;
                                  _1179 = _1137;
                                  _1180 = ((_1142 * _925) - (_1141 * _933));
                                  _1181 = _929;
                                  _1182 = ((_1142 * _933) + (_1141 * _925));
                                  _1202 = _1177;
                                  _1203 = _1178;
                                  _1204 = _1179;
                                  _1205 = _1180;
                                  _1206 = _1181;
                                  _1207 = _1182;
                                  _1208 = max(_1176, ((_935 * 2.0f) + -1.0f));
                                } else {
                                  _1187 = 0.0f;
                                  _1188 = _925;
                                  _1189 = _929;
                                  _1190 = _933;
                                  _1191 = _1188 * 2.0f;
                                  _1192 = _1189 * 2.0f;
                                  _1193 = _1190 * 2.0f;
                                  _1202 = 1.0f;
                                  _1203 = _1187;
                                  _1204 = _1073;
                                  _1205 = _1188;
                                  _1206 = _1189;
                                  _1207 = _1190;
                                  _1208 = (sqrt(((_1192 * _1192) + (_1191 * _1191)) + (_1193 * _1193)) + -1.0f);
                                }
                              }
                              if (_994 > 0.0f) {
                                _1211 = _time.x * _1015;
                                _1215 = max(_993, 0.0001f);
                                _1233 = (_1208 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1211 * _1018) + _995) + (_1215 * _1205)), (((_1211 * _1019) + _996) + (_1215 * _1206)), (((_1211 * _1020) + _998) + (_1215 * _1207))), 0.0f)).x) + -0.5f) * _994));
                              } else {
                                _1233 = _1208;
                              }
                              if (_1075 && (_1007 > 0.0f)) {
                                _1238 = atan(_933 / _925);
                                _1241 = (_925 < 0.0f);
                                _1242 = (_925 == 0.0f);
                                _1243 = (_933 >= 0.0f);
                                _1244 = (_933 < 0.0f);
                                _1266 = (_1233 - (((_1007 * 0.5f) * _1204) * cos(((((_1069 * _1006) - _1074) + select((_1242 && _1243), 1.5707964f, select((_1242 && _1244), -1.5707964f, select((_1241 && _1244), (_1238 + -3.1415927f), select((_1241 && _1243), (_1238 + 3.1415927f), _1238))))) * max(((float)((uint)((uint)(_1002)))), 1.0f)) + _1009)));
                              } else {
                                _1266 = _1233;
                              }
                              if (_1076 && (_1025 > 0.0f)) {
                                _1274 = max(_1266, ((_1202 * _1025) - _1069));
                              } else {
                                _1274 = _1266;
                              }
                              _1276 = max(_991, 0.0001f);
                              _1282 = saturate((((_990 - (_1203 * _1014)) + _1274) + _1276) / (_1276 * 2.0f));  // [sem: expr_sat]
                              _1292 = (((_956 * _985) * (1.0f - ((_1282 * _1282) * (3.0f - (_1282 * 2.0f))))) + _897);
                            } else {
                              _1292 = _897;
                            }
                          } else {
                            _1292 = _897;
                          }
                        }
                      }
                    } else {
                      _1292 = _897;
                    }
                  } else {
                    _1292 = _897;
                  }
                } else {
                  _1292 = _897;
                }
              } else {
                _1292 = _897;
              }
              _1293 = (int)(_898) + (int)(1);
              if ((uint)_1293 < (uint)16) {
                _897 = _1292;
                _898 = _1293;
                continue;
              } else {
                _1296 = _1292;
              }
            } else {
              _1296 = _897;
            }
            _1299 = saturate(_1296);  // [sem: _1296_sat]
            break;
          }
        } else {
          _1299 = 0.0f;  // [sem: _1296_sat]
        }
        _1302 = (saturate(_1299 + (_881 * _869)) > 0.001f);
        if ((_653 != 0) && _1302) {
          _5352 = _654;
          _5353 = 0;
          _5354 = ((int)((uint)((uint)(_652)) + (uint)(-2)));
          _5355 = _651;
          _5356 = _650;
          _5357 = _649;
          _5358 = _648;
          _5359 = _647;
          _5360 = _646;
          _5361 = _645;
          _5362 = _644;
          _5363 = _643;
          _5364 = _642;
          _5365 = _641;
          _5366 = _640;
          _5367 = _639;
          _5368 = _638;
          _5369 = _637;
          _5370 = 0;
        } else {
          _1308 = ((uint)_652 < (uint)62);
          _1310 = ((int)(uint)(_1302)) ^ 1;
          _1313 = (uint)((uint)(_652)) + (uint)((uint)(select(_1308, _1310, 0)));
          _1315 = _cloudThickness + _cloudAltitude;
          if (!(_666 < _161) || !(((_626 != 0) && (_666 < _625)) || (((_494 != 0) && (_666 < _493)) || (_679 < _1315)))) {
            _1329 = (_viewPos.y > _1315);
          } else {
            _1329 = true;
          }
          _1342 = _679 + _earthRadius;
          _1343 = _678 * _678;
          _1345 = _680 * _680;
          _1346 = _1345 + _1343;
          _1348 = sqrt(_1346 + (_1342 * _1342));
          _1349 = _678 / _1348;
          _1350 = _1342 / _1348;
          _1351 = _680 / _1348;
          _1352 = _1348 - _earthRadius;
          if (_1352 > 0.0f) {
            _1355 = dot(float3(_1349, _1350, _1351), float3(_110, _111, _112));
            _1365 = min(max(_1352, 16.0f), (_atmosphereThickness + -16.0f));
            _1373 = max(_1365, 0.0f);
            _1380 = (-0.0f - sqrt((_1373 + (_earthRadius * 2.0f)) * _1373)) / (_1373 + _earthRadius);
            _1381 = (_1355 > _1380);
            if (_1381) {
              _1403 = ((exp2(log2(saturate((_1355 - _1380) / (1.0f - _1380))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1403 = ((exp2(log2(saturate((_1380 - _1355) / (_1380 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1405 = (exp2(log2(saturate((_1365 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1412 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1405, _1403, ((1.0f - exp2(-1.1541561f - (dot(float3(_1349, _1350, _1351), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            if (_1381) {
              _1442 = ((exp2(log2(saturate((_1355 - _1380) / (1.0f - _1380))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1442 = ((exp2(log2(saturate((_1380 - _1355) / (_1380 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1448 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1405, _1442, ((1.0f - exp2(-1.1541561f - (dot(float3(_1349, _1350, _1351), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1456 = _1412.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1457 = _1412.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1458 = _1412.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1459 = (_1448.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1460 = (_1448.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1461 = (_1448.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1456 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1457 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1458 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1459 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1460 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1461 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1470 = max(_1352, 0.01f);
          _1471 = -0.0f - _1470;
          _1480 = exp2((_1471 / _rayleighScaledHeight) * 1.442695f);
          _1481 = exp2((_1471 / _mieScaledHeight) * 1.442695f);
          _1482 = _678 - _viewPos.x;
          _1483 = _680 - _viewPos.z;
          _1486 = (_1482 * _1482) + (_1483 * _1483);
          _1487 = sqrt(_1486);
          _1491 = max(((_1487 * _1487) + -400000.0f), 0.0f) * 1e-06f;
          _1492 = _cloudAltitude - _1491;
          _1493 = _earthRadius + _679;
          _1499 = ((sqrt((_1493 * _1493) + _1346) - _earthRadius) - _1492) / _cloudThickness;
          if (!((_1499 < 0.0f) || (_1499 > 1.0f))) {
            _1523 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
            _1524 = _679 - _1492;
            _1540 = _742 / _745;
            _1541 = _1540 * _745;
            _1543 = _1540 * _1523;
            _1559 = (4.0f - (saturate(max((_1487 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _1563 = _1541 * 4.355f;
            _1580 = 1.0f - sqrt(saturate((1.0f - _1499) * 1.4285715f));
            _1599 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_742 * _678) - (_1541 * _cloudScroll.x)), ((_1524 * _742) - _1543), ((_742 * _680) - (_1541 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1559 * _678) - (_1563 * _cloudScroll.x)), ((_1559 * _1524) - (_1543 * 4.355f)), ((_1559 * _680) - (_1563 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_1499 * 4.0f) * 0.8f) + 0.2f);
            _1606 = (saturate(((saturate(saturate(((_702.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_745 * (_678 - _cloudScroll.x)), ((_1524 * _745) - _1523), (_745 * (_680 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_1580 * 0.5f), ((_1580 * _1580) * _1580))) * saturate(_1499 * 10.0f)) - _1599) / (1.0f - _1599)) * _cloudAlpha);
          } else {
            _1606 = 0.0f;
          }
          if (_871) {
            _1616 = saturate(((_1487 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _1616 = 1.0f;  // [sem: expr_sat]
          }
          _1617 = _1616 * _1606;
          if (!((_709 == 0) || _887)) {
            _1623 = ((_cloudDensityVolumeInfo.y & 32) != 0);
            _1625 = 0.0f;
            _1626 = 0.0f;
            _1627 = 0.0f;
            _1628 = 0.0f;
            _1629 = 0;
            while(true) {
              if ((uint)_1629 < (uint)_886) {
                if (!((((int)((uint)(1) << _1629)) & _709) == 0)) {
                  _1638 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[0].x;
                  _1639 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[1].x;
                  _1640 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[2].x;
                  _1642 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[0].y;
                  _1643 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[1].y;
                  _1644 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[2].y;
                  _1646 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[0].z;
                  _1647 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[1].z;
                  _1648 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[2].z;
                  _1650 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[0].w;
                  _1651 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[1].w;
                  _1652 = __3__37__0__0__g_cloudDensityVolumes[_1629]._relativeWorldToLocal[2].w;
                  _1656 = mad(_1646, _680, mad(_1642, _679, (_1638 * _678))) + _1650;
                  _1660 = mad(_1647, _680, mad(_1643, _679, (_1639 * _678))) + _1651;
                  _1664 = mad(_1648, _680, mad(_1644, _679, (_1640 * _678))) + _1652;
                  _1666 = abs(_1660);
                  _1672 = max((abs(_1656) + -0.5f), max((_1666 + -0.5f), (abs(_1664) + -0.5f)));
                  if (!(_1672 >= 0.0f)) {
                    _1676 = __3__37__0__0__g_cloudDensityVolumes[_1629]._shapeParameter.y;
                    _1679 = max((saturate(_1676) * 0.5f), 0.0001f);
                    _1682 = saturate((_1679 + _1672) / _1679);  // [sem: expr_sat]
                    _1687 = 1.0f - ((_1682 * _1682) * (3.0f - (_1682 * 2.0f)));
                    if (!(_1687 <= 0.0f)) {
                      if (!(_1623) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1656 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1660 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1664 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1629)) << 3))), 0))).x) > 0.5f)) {
                        _1716 = __3__37__0__0__g_cloudDensityVolumes[_1629]._shapeParameter.x;
                        _1717 = __3__37__0__0__g_cloudDensityVolumes[_1629]._shapeParameter.z;
                        _1718 = __3__37__0__0__g_cloudDensityVolumes[_1629]._shapeParameter.w;
                        _1720 = __3__37__0__0__g_cloudDensityVolumes[_1629]._macroNoiseParameter.x;
                        _1721 = __3__37__0__0__g_cloudDensityVolumes[_1629]._macroNoiseParameter.y;
                        _1722 = __3__37__0__0__g_cloudDensityVolumes[_1629]._macroNoiseParameter.z;
                        _1723 = __3__37__0__0__g_cloudDensityVolumes[_1629]._macroNoiseParameter.w;
                        _1725 = __3__37__0__0__g_cloudDensityVolumes[_1629]._detailNoiseParameter.x;
                        _1726 = __3__37__0__0__g_cloudDensityVolumes[_1629]._detailNoiseParameter.y;
                        _1727 = __3__37__0__0__g_cloudDensityVolumes[_1629]._detailNoiseParameter.z;
                        _1728 = __3__37__0__0__g_cloudDensityVolumes[_1629]._detailNoiseParameter.w;
                        _1730 = __3__37__0__0__g_cloudDensityVolumes[_1629]._modeParameter.x;
                        _1731 = __3__37__0__0__g_cloudDensityVolumes[_1629]._modeParameter.y;
                        _1733 = __3__37__0__0__g_cloudDensityVolumes[_1629]._vortexParameter.x;
                        _1734 = __3__37__0__0__g_cloudDensityVolumes[_1629]._vortexParameter.y;
                        _1735 = __3__37__0__0__g_cloudDensityVolumes[_1629]._vortexParameter.z;
                        _1736 = __3__37__0__0__g_cloudDensityVolumes[_1629]._vortexParameter.w;
                        _1738 = __3__37__0__0__g_cloudDensityVolumes[_1629]._spiralParameter.x;
                        _1739 = __3__37__0__0__g_cloudDensityVolumes[_1629]._spiralParameter.y;
                        _1740 = __3__37__0__0__g_cloudDensityVolumes[_1629]._spiralParameter.z;
                        _1741 = __3__37__0__0__g_cloudDensityVolumes[_1629]._spiralParameter.w;
                        _1743 = __3__37__0__0__g_cloudDensityVolumes[_1629]._animationParameter.x;
                        _1744 = __3__37__0__0__g_cloudDensityVolumes[_1629]._animationParameter.y;
                        _1745 = __3__37__0__0__g_cloudDensityVolumes[_1629]._animationParameter.z;
                        _1746 = __3__37__0__0__g_cloudDensityVolumes[_1629]._animationParameter.w;
                        _1748 = __3__37__0__0__g_cloudDensityVolumes[_1629]._flowParameter.x;
                        _1749 = __3__37__0__0__g_cloudDensityVolumes[_1629]._flowParameter.y;
                        _1750 = __3__37__0__0__g_cloudDensityVolumes[_1629]._flowParameter.z;
                        _1752 = __3__37__0__0__g_cloudDensityVolumes[_1629]._tornadoParameter.x;
                        _1753 = __3__37__0__0__g_cloudDensityVolumes[_1629]._tornadoParameter.y;
                        _1754 = __3__37__0__0__g_cloudDensityVolumes[_1629]._tornadoParameter.z;
                        _1755 = __3__37__0__0__g_cloudDensityVolumes[_1629]._tornadoParameter.w;
                        _1757 = __3__37__0__0__g_cloudDensityVolumes[_1629]._scatteringTint.x;
                        _1758 = __3__37__0__0__g_cloudDensityVolumes[_1629]._scatteringTint.y;
                        _1759 = __3__37__0__0__g_cloudDensityVolumes[_1629]._scatteringTint.z;
                        if (_1623) {
                          _1803 = sqrt((_1664 * _1664) + (_1656 * _1656)) * 2.0f;
                          _1807 = saturate(1.0f - (_1803 / max(_1734, 0.0001f)));  // [sem: expr_sat]
                          _1808 = _time.x * _1746;
                          _1809 = (_1730 == 1);
                          _1810 = (_1730 == 2);
                          if (_1809) {
                            _1887 = exp2(log2(_1807) * max(_1741, 0.0001f));
                            _1889 = max(_1740, 0.0001f);
                            _1893 = _1660 / (((max(_1739, 0.0001f) - _1889) * _1887) + _1889);
                            _1900 = (((_1807 * _1807) * _1733) * ((_1803 * _1735) + _1660)) - (_1807 * _1808);
                            _1901 = sin(_1900);
                            _1902 = cos(_1900);
                            _1905 = (_1902 * _1656) - (_1901 * _1664);
                            _1908 = (_1902 * _1664) + (_1901 * _1656);
                            if (_1810) {
                              _1910 = 0.0f;
                              _1911 = 1.0f;
                              _1912 = _1887;
                              _1913 = _1807;
                              _1914 = _1905;
                              _1915 = _1893;
                              _1916 = _1908;
                              _1936 = _1911;
                              _1937 = _1912;
                              _1938 = _1913;
                              _1939 = _1914;
                              _1940 = _1915;
                              _1941 = _1916;
                              _1942 = max(_1910, ((_1666 * 2.0f) + -1.0f));
                            } else {
                              _1921 = _1887;
                              _1922 = _1905;
                              _1923 = _1893;
                              _1924 = _1908;
                              _1925 = _1922 * 2.0f;
                              _1926 = _1923 * 2.0f;
                              _1927 = _1924 * 2.0f;
                              _1936 = 1.0f;
                              _1937 = _1921;
                              _1938 = _1807;
                              _1939 = _1922;
                              _1940 = _1923;
                              _1941 = _1924;
                              _1942 = (sqrt(((_1926 * _1926) + (_1925 * _1925)) + (_1927 * _1927)) + -1.0f);
                            }
                          } else {
                            if (_1810) {
                              _1814 = saturate(_1660 + 0.5f);  // [sem: expr_sat]
                              _1820 = max(_1752, 0.0001f);
                              _1823 = ((max(_1753, 0.0001f) - _1820) * exp2(log2(_1814) * max(_1754, 0.0001f))) + _1820;
                              _1825 = atan(_1664 / _1656);
                              _1828 = (_1656 < 0.0f);
                              _1829 = (_1656 == 0.0f);
                              _1830 = (_1664 >= 0.0f);
                              _1831 = (_1664 < 0.0f);
                              _1841 = max(((float)((uint)((uint)(_1731)))), 1.0f);
                              _1842 = _1814 * _1735;
                              _1853 = _1823 * _1728;
                              _1855 = max((_1823 - _1853), 0.0f);
                              _1856 = _1803 - _1855;
                              _1857 = _1855 * (acos(min(max(cos(((((_1842 * -6.2831855f) - _1808) + select((_1829 && _1830), 1.5707964f, select((_1829 && _1831), -1.5707964f, select((_1828 && _1831), (_1825 + -3.1415927f), select((_1828 && _1830), (_1825 + 3.1415927f), _1825))))) * _1841) + _1738), -1.0f), 1.0f)) / _1841);
                              _1862 = _1803 - _1823;
                              _1871 = saturate(1.0f - (_1803 / _1823));  // [sem: expr_sat]
                              _1874 = ((_1871 + _1842) * _1733) - _1808;
                              _1875 = sin(_1874);
                              _1876 = cos(_1874);
                              _1910 = ((saturate(_1736) * (((-0.0f - _1862) - _1853) + sqrt((_1856 * _1856) + (_1857 * _1857)))) + _1862);
                              _1911 = _1823;
                              _1912 = 0.0f;
                              _1913 = _1871;
                              _1914 = ((_1876 * _1656) - (_1875 * _1664));
                              _1915 = _1660;
                              _1916 = ((_1876 * _1664) + (_1875 * _1656));
                              _1936 = _1911;
                              _1937 = _1912;
                              _1938 = _1913;
                              _1939 = _1914;
                              _1940 = _1915;
                              _1941 = _1916;
                              _1942 = max(_1910, ((_1666 * 2.0f) + -1.0f));
                            } else {
                              _1921 = 0.0f;
                              _1922 = _1656;
                              _1923 = _1660;
                              _1924 = _1664;
                              _1925 = _1922 * 2.0f;
                              _1926 = _1923 * 2.0f;
                              _1927 = _1924 * 2.0f;
                              _1936 = 1.0f;
                              _1937 = _1921;
                              _1938 = _1807;
                              _1939 = _1922;
                              _1940 = _1923;
                              _1941 = _1924;
                              _1942 = (sqrt(((_1926 * _1926) + (_1925 * _1925)) + (_1927 * _1927)) + -1.0f);
                            }
                          }
                          if (_1721 > 0.0f) {
                            _1945 = _time.x * _1744;
                            _1949 = max(_1720, 0.0001f);
                            _1967 = (_1942 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1945 * _1748) + _1722) + (_1949 * _1939)), (((_1945 * _1749) + _1723) + (_1949 * _1940)), (((_1945 * _1750) + _1727) + (_1949 * _1941))), 0.0f)).x) + -0.5f) * _1721));
                          } else {
                            _1967 = _1942;
                          }
                          if (_1809 && (_1736 > 0.0f)) {
                            _1972 = atan(_1664 / _1656);
                            _1975 = (_1656 < 0.0f);
                            _1976 = (_1656 == 0.0f);
                            _1977 = (_1664 >= 0.0f);
                            _1978 = (_1664 < 0.0f);
                            _2000 = (_1967 - (((_1736 * 0.5f) * _1938) * cos(((((_1803 * _1735) - _1808) + select((_1976 && _1977), 1.5707964f, select((_1976 && _1978), -1.5707964f, select((_1975 && _1978), (_1972 + -3.1415927f), select((_1975 && _1977), (_1972 + 3.1415927f), _1972))))) * max(((float)((uint)((uint)(_1731)))), 1.0f)) + _1738)));
                          } else {
                            _2000 = _1967;
                          }
                          if (_1810 && (_1755 > 0.0f)) {
                            _2008 = max(_2000, ((_1936 * _1755) - _1803));
                          } else {
                            _2008 = _2000;
                          }
                          _2010 = max(_1718, 0.0001f);
                          _2016 = saturate((((_1717 - (_1937 * _1743)) + _2008) + _2010) / (_2010 * 2.0f));  // [sem: expr_sat]
                          _2021 = 1.0f - ((_2016 * _2016) * (3.0f - (_2016 * 2.0f)));
                          if (!((_2021 >= 1.0f) || ((_1726 <= 0.0f) || (_2021 <= 0.0f)))) {
                            _2028 = _time.x * _1745;
                            _2032 = max(_1725, 0.0001f);
                            // [sem: expr_sat]
                            _2056 = saturate(_2021 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2028 * _1748) + _1722) + (_2032 * _1939)), (((_2028 * _1749) + _1723) + (_2032 * _1940)), (((_2028 * _1750) + _1727) + (_2032 * _1941))), 0.0f)).x) * _1726) * saturate(1.0f - abs((_2021 * 2.0f) + -1.0f))));
                          } else {
                            _2056 = _2021;  // [sem: expr_sat]
                          }
                          _2058 = (_1687 * _1716) * _2056;
                          _2067 = (_2058 + _1625);
                          _2068 = ((_2058 * _1757) + _1626);
                          _2069 = ((_2058 * _1758) + _1627);
                          _2070 = ((_2058 * _1759) + _1628);
                        } else {
                          _1765 = (max(_1721, 0.0f) * 0.5f) + (max(_1718, 0.0001f) - _1717);
                          if (_1730 == 1) {
                            _1787 = (((_1765 + 1.001f) + max(_1743, 0.0f)) + (max(_1736, 0.0f) * 0.5f));
                            _1788 = (1.0f / max(max(_1739, _1740), 0.0001f));
                          } else {
                            if (_1730 == 2) {
                              _1787 = ((_1765 + 0.001f) + max(max(_1752, _1753), 0.0001f));
                              _1788 = 0.0f;
                            } else {
                              _1787 = (_1765 + 1.001f);
                              _1788 = 1.0f;
                            }
                          }
                          _1789 = _1787 * 0.5f;
                          _1790 = _1788 * _1660;
                          if (_1789 > 0.0f) {
                            if (dot(float3(_1656, _1790, _1664), float3(_1656, _1790, _1664)) < (_1789 * _1789)) {
                              _1803 = sqrt((_1664 * _1664) + (_1656 * _1656)) * 2.0f;
                              _1807 = saturate(1.0f - (_1803 / max(_1734, 0.0001f)));  // [sem: expr_sat]
                              _1808 = _time.x * _1746;
                              _1809 = (_1730 == 1);
                              _1810 = (_1730 == 2);
                              if (_1809) {
                                _1887 = exp2(log2(_1807) * max(_1741, 0.0001f));
                                _1889 = max(_1740, 0.0001f);
                                _1893 = _1660 / (((max(_1739, 0.0001f) - _1889) * _1887) + _1889);
                                _1900 = (((_1807 * _1807) * _1733) * ((_1803 * _1735) + _1660)) - (_1807 * _1808);
                                _1901 = sin(_1900);
                                _1902 = cos(_1900);
                                _1905 = (_1902 * _1656) - (_1901 * _1664);
                                _1908 = (_1902 * _1664) + (_1901 * _1656);
                                if (_1810) {
                                  _1910 = 0.0f;
                                  _1911 = 1.0f;
                                  _1912 = _1887;
                                  _1913 = _1807;
                                  _1914 = _1905;
                                  _1915 = _1893;
                                  _1916 = _1908;
                                  _1936 = _1911;
                                  _1937 = _1912;
                                  _1938 = _1913;
                                  _1939 = _1914;
                                  _1940 = _1915;
                                  _1941 = _1916;
                                  _1942 = max(_1910, ((_1666 * 2.0f) + -1.0f));
                                } else {
                                  _1921 = _1887;
                                  _1922 = _1905;
                                  _1923 = _1893;
                                  _1924 = _1908;
                                  _1925 = _1922 * 2.0f;
                                  _1926 = _1923 * 2.0f;
                                  _1927 = _1924 * 2.0f;
                                  _1936 = 1.0f;
                                  _1937 = _1921;
                                  _1938 = _1807;
                                  _1939 = _1922;
                                  _1940 = _1923;
                                  _1941 = _1924;
                                  _1942 = (sqrt(((_1926 * _1926) + (_1925 * _1925)) + (_1927 * _1927)) + -1.0f);
                                }
                              } else {
                                if (_1810) {
                                  _1814 = saturate(_1660 + 0.5f);  // [sem: expr_sat]
                                  _1820 = max(_1752, 0.0001f);
                                  _1823 = ((max(_1753, 0.0001f) - _1820) * exp2(log2(_1814) * max(_1754, 0.0001f))) + _1820;
                                  _1825 = atan(_1664 / _1656);
                                  _1828 = (_1656 < 0.0f);
                                  _1829 = (_1656 == 0.0f);
                                  _1830 = (_1664 >= 0.0f);
                                  _1831 = (_1664 < 0.0f);
                                  _1841 = max(((float)((uint)((uint)(_1731)))), 1.0f);
                                  _1842 = _1814 * _1735;
                                  _1853 = _1823 * _1728;
                                  _1855 = max((_1823 - _1853), 0.0f);
                                  _1856 = _1803 - _1855;
                                  _1857 = _1855 * (acos(min(max(cos(((((_1842 * -6.2831855f) - _1808) + select((_1829 && _1830), 1.5707964f, select((_1829 && _1831), -1.5707964f, select((_1828 && _1831), (_1825 + -3.1415927f), select((_1828 && _1830), (_1825 + 3.1415927f), _1825))))) * _1841) + _1738), -1.0f), 1.0f)) / _1841);
                                  _1862 = _1803 - _1823;
                                  _1871 = saturate(1.0f - (_1803 / _1823));  // [sem: expr_sat]
                                  _1874 = ((_1871 + _1842) * _1733) - _1808;
                                  _1875 = sin(_1874);
                                  _1876 = cos(_1874);
                                  _1910 = ((saturate(_1736) * (((-0.0f - _1862) - _1853) + sqrt((_1856 * _1856) + (_1857 * _1857)))) + _1862);
                                  _1911 = _1823;
                                  _1912 = 0.0f;
                                  _1913 = _1871;
                                  _1914 = ((_1876 * _1656) - (_1875 * _1664));
                                  _1915 = _1660;
                                  _1916 = ((_1876 * _1664) + (_1875 * _1656));
                                  _1936 = _1911;
                                  _1937 = _1912;
                                  _1938 = _1913;
                                  _1939 = _1914;
                                  _1940 = _1915;
                                  _1941 = _1916;
                                  _1942 = max(_1910, ((_1666 * 2.0f) + -1.0f));
                                } else {
                                  _1921 = 0.0f;
                                  _1922 = _1656;
                                  _1923 = _1660;
                                  _1924 = _1664;
                                  _1925 = _1922 * 2.0f;
                                  _1926 = _1923 * 2.0f;
                                  _1927 = _1924 * 2.0f;
                                  _1936 = 1.0f;
                                  _1937 = _1921;
                                  _1938 = _1807;
                                  _1939 = _1922;
                                  _1940 = _1923;
                                  _1941 = _1924;
                                  _1942 = (sqrt(((_1926 * _1926) + (_1925 * _1925)) + (_1927 * _1927)) + -1.0f);
                                }
                              }
                              if (_1721 > 0.0f) {
                                _1945 = _time.x * _1744;
                                _1949 = max(_1720, 0.0001f);
                                _1967 = (_1942 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1945 * _1748) + _1722) + (_1949 * _1939)), (((_1945 * _1749) + _1723) + (_1949 * _1940)), (((_1945 * _1750) + _1727) + (_1949 * _1941))), 0.0f)).x) + -0.5f) * _1721));
                              } else {
                                _1967 = _1942;
                              }
                              if (_1809 && (_1736 > 0.0f)) {
                                _1972 = atan(_1664 / _1656);
                                _1975 = (_1656 < 0.0f);
                                _1976 = (_1656 == 0.0f);
                                _1977 = (_1664 >= 0.0f);
                                _1978 = (_1664 < 0.0f);
                                _2000 = (_1967 - (((_1736 * 0.5f) * _1938) * cos(((((_1803 * _1735) - _1808) + select((_1976 && _1977), 1.5707964f, select((_1976 && _1978), -1.5707964f, select((_1975 && _1978), (_1972 + -3.1415927f), select((_1975 && _1977), (_1972 + 3.1415927f), _1972))))) * max(((float)((uint)((uint)(_1731)))), 1.0f)) + _1738)));
                              } else {
                                _2000 = _1967;
                              }
                              if (_1810 && (_1755 > 0.0f)) {
                                _2008 = max(_2000, ((_1936 * _1755) - _1803));
                              } else {
                                _2008 = _2000;
                              }
                              _2010 = max(_1718, 0.0001f);
                              _2016 = saturate((((_1717 - (_1937 * _1743)) + _2008) + _2010) / (_2010 * 2.0f));  // [sem: expr_sat]
                              _2021 = 1.0f - ((_2016 * _2016) * (3.0f - (_2016 * 2.0f)));
                              if (!((_2021 >= 1.0f) || ((_1726 <= 0.0f) || (_2021 <= 0.0f)))) {
                                _2028 = _time.x * _1745;
                                _2032 = max(_1725, 0.0001f);
                                // [sem: expr_sat]
                                _2056 = saturate(_2021 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2028 * _1748) + _1722) + (_2032 * _1939)), (((_2028 * _1749) + _1723) + (_2032 * _1940)), (((_2028 * _1750) + _1727) + (_2032 * _1941))), 0.0f)).x) * _1726) * saturate(1.0f - abs((_2021 * 2.0f) + -1.0f))));
                              } else {
                                _2056 = _2021;  // [sem: expr_sat]
                              }
                              _2058 = (_1687 * _1716) * _2056;
                              _2067 = (_2058 + _1625);
                              _2068 = ((_2058 * _1757) + _1626);
                              _2069 = ((_2058 * _1758) + _1627);
                              _2070 = ((_2058 * _1759) + _1628);
                            } else {
                              _2067 = _1625;
                              _2068 = _1626;
                              _2069 = _1627;
                              _2070 = _1628;
                            }
                          } else {
                            _2067 = _1625;
                            _2068 = _1626;
                            _2069 = _1627;
                            _2070 = _1628;
                          }
                        }
                      } else {
                        _2067 = _1625;
                        _2068 = _1626;
                        _2069 = _1627;
                        _2070 = _1628;
                      }
                    } else {
                      _2067 = _1625;
                      _2068 = _1626;
                      _2069 = _1627;
                      _2070 = _1628;
                    }
                  } else {
                    _2067 = _1625;
                    _2068 = _1626;
                    _2069 = _1627;
                    _2070 = _1628;
                  }
                } else {
                  _2067 = _1625;
                  _2068 = _1626;
                  _2069 = _1627;
                  _2070 = _1628;
                }
                _2071 = (int)(_1629) + (int)(1);
                if ((uint)_2071 < (uint)16) {
                  _1625 = _2067;
                  _1626 = _2068;
                  _1627 = _2069;
                  _1628 = _2070;
                  _1629 = _2071;
                  continue;
                } else {
                  _2074 = _2067;
                  _2075 = _2068;
                  _2076 = _2069;
                  _2077 = _2070;
                }
              } else {
                _2074 = _1625;
                _2075 = _1626;
                _2076 = _1627;
                _2077 = _1628;
              }
              if (_2074 > 1e-06f) {
                _2080 = max(_2074, 1e-06f);
                _2085 = (_2075 / _2080);
                _2086 = (_2076 / _2080);
                _2087 = (_2077 / _2080);
              } else {
                _2085 = 1.0f;
                _2086 = 1.0f;
                _2087 = 1.0f;
              }
              _2090 = saturate(_2074);  // [sem: _2074_sat]
              _2091 = _2085;
              _2092 = _2086;
              _2093 = _2087;
              break;
            }
          } else {
            _2090 = 0.0f;  // [sem: _2074_sat]
            _2091 = 1.0f;
            _2092 = 1.0f;
            _2093 = 1.0f;
          }
          _2094 = _2090 + _1617;
          if (_2094 > 1e-06f) {
            _2103 = max(_2094, 1e-06f);
            _2108 = (((_2091 * _2090) + _1617) / _2103);
            _2109 = (((_2092 * _2090) + _1617) / _2103);
            _2110 = (((_2093 * _2090) + _1617) / _2103);
          } else {
            _2108 = 1.0f;
            _2109 = 1.0f;
            _2110 = 1.0f;
          }
          _2111 = saturate(_2094);  // [sem: _2094_sat]
          _2113 = _679 - _viewPos.y;
          _2116 = sqrt(_1486 + (_2113 * _2113));
          _2122 = max(1e-06f, (_heightFogScale * 0.0025f));
          _2125 = _2122 * _cloudScroll.x;
          _2126 = _2122 * _cloudScroll.y;
          _2127 = _2122 * _678;
          _2128 = _2122 * _679;
          _2129 = _2122 * _680;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _2155 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2127 * 6.393882f) - (_2125 * 1.871f)), (_2128 * 6.393882f), ((_2129 * 6.393882f) - (_2126 * 1.871f))), 0.0f);
          _2163 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
          _2171 = select(((uint)_heightFogDensityVolumeInfo.x < (uint)17), _heightFogDensityVolumeInfo.x, 0);
          if (!((_717 == 0) || (_2171 == 0))) {
            _2177 = 0.0f;
            _2178 = 0.0f;
            _2179 = 0.0f;
            _2180 = 0.0f;
            _2181 = 0.0f;
            _2182 = 0.0f;
            _2183 = 0.0f;
            _2184 = 0.0f;
            _2185 = 0;
            while(true) {
              if ((uint)_2185 < (uint)_2171) {
                if (!((((int)((uint)(1) << _2185)) & _717) == 0)) {
                  _2194 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[0].x;
                  _2195 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[1].x;
                  _2196 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[2].x;
                  _2198 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[0].y;
                  _2199 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[1].y;
                  _2200 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[2].y;
                  _2202 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[0].z;
                  _2203 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[1].z;
                  _2204 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[2].z;
                  _2206 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[0].w;
                  _2207 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[1].w;
                  _2208 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._relativeWorldToLocal[2].w;
                  _2210 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._fogParameter.x;
                  _2211 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._fogParameter.y;
                  _2212 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._fogParameter.z;
                  _2213 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._fogParameter.w;
                  _2215 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._maskParameter.y;
                  _2217 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._shapeParameter.x;
                  _2218 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._shapeParameter.z;
                  _2220 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._scatteringTint.x;
                  _2221 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._scatteringTint.y;
                  _2222 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._scatteringTint.z;
                  _2226 = mad(_2202, _680, mad(_2198, _679, (_2194 * _678))) + _2206;
                  _2230 = mad(_2203, _680, mad(_2199, _679, (_2195 * _678))) + _2207;
                  _2234 = mad(_2204, _680, mad(_2200, _679, (_2196 * _678))) + _2208;
                  _2236 = saturate(_2217) * 0.5f;
                  _2240 = 0.5f - _2236;
                  _2241 = abs(_2226) - _2240;
                  _2242 = abs(_2230) - _2240;
                  _2243 = abs(_2234) - _2240;
                  _2244 = max(_2241, 0.0f);
                  _2245 = max(_2242, 0.0f);
                  _2246 = max(_2243, 0.0f);
                  _2257 = min(max(_2241, max(_2242, _2243)), 0.0f) + (sqrt(((_2245 * _2245) + (_2244 * _2244)) + (_2246 * _2246)) - _2236);
                  if (!(_2257 >= 0.0f)) {
                    _2260 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._shapeParameter.y;
                    _2261 = __3__37__0__0__g_heightFogDensityVolumes[_2185]._maskParameter.x;
                    _2264 = max((saturate(_2261) * 0.5f), 0.0001f);
                    _2266 = saturate(_2260) * 0.25f;
                    bool __branch_chain_2259;
                    if (!(_2266 > 0.0f)) {
                      _2286 = _2257;
                      __branch_chain_2259 = true;
                    } else {
                      if (!(_2257 > ((-0.0f - _2264) - _2266))) {
                        _2286 = _2257;
                        __branch_chain_2259 = true;
                      } else {
                        _2273 = max(_2218, 0.0001f);
                        _2283 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2273 * _2226), (_2273 * _2230), (_2273 * _2234)), 0.0f)).x)) * _2266) + _2257;
                        if (!(_2283 >= 0.0f)) {
                          _2286 = _2283;
                          __branch_chain_2259 = true;
                        } else {
                          _2296 = 0.0f;
                          __branch_chain_2259 = false;
                        }
                      }
                    }
                    if (__branch_chain_2259) {
                      _2289 = saturate((_2286 + _2264) / _2264);  // [sem: expr_sat]
                      _2296 = (1.0f - ((_2289 * _2289) * (3.0f - (_2289 * 2.0f))));
                    }
                  } else {
                    _2296 = 0.0f;
                  }
                  _2297 = _2296 * _2215;
                  if (!(_2297 <= 0.0f)) {
                    _2316 = (_2297 + _2177);
                    _2317 = ((_2297 * _2210) + _2178);
                    _2318 = ((_2297 * _2211) + _2179);
                    _2319 = ((_2297 * _2212) + _2180);
                    _2320 = ((_2297 * _2213) + _2181);
                    _2321 = ((_2297 * _2220) + _2182);
                    _2322 = ((_2297 * _2221) + _2183);
                    _2323 = ((_2297 * _2222) + _2184);
                  } else {
                    _2316 = _2177;
                    _2317 = _2178;
                    _2318 = _2179;
                    _2319 = _2180;
                    _2320 = _2181;
                    _2321 = _2182;
                    _2322 = _2183;
                    _2323 = _2184;
                  }
                } else {
                  _2316 = _2177;
                  _2317 = _2178;
                  _2318 = _2179;
                  _2319 = _2180;
                  _2320 = _2181;
                  _2321 = _2182;
                  _2322 = _2183;
                  _2323 = _2184;
                }
                _2324 = (int)(_2185) + (int)(1);
                if ((uint)_2324 < (uint)16) {
                  _2177 = _2316;
                  _2178 = _2317;
                  _2179 = _2318;
                  _2180 = _2319;
                  _2181 = _2320;
                  _2182 = _2321;
                  _2183 = _2322;
                  _2184 = _2323;
                  _2185 = _2324;
                  continue;
                } else {
                  _2327 = _2316;
                  _2328 = _2317;
                  _2329 = _2318;
                  _2330 = _2319;
                  _2331 = _2320;
                  _2332 = _2321;
                  _2333 = _2322;
                  _2334 = _2323;
                }
              } else {
                _2327 = _2177;
                _2328 = _2178;
                _2329 = _2179;
                _2330 = _2180;
                _2331 = _2181;
                _2332 = _2182;
                _2333 = _2183;
                _2334 = _2184;
              }
              if (_2327 > 1e-06f) {
                _2337 = 1.0f / _2327;
                _2347 = (_2337 * _2332);
                _2348 = (_2337 * _2333);
                _2349 = (_2337 * _2334);
                _2350 = (_2337 * _2331);
                _2351 = (_2337 * _2328);
                _2352 = (_2337 * _2329);
                _2353 = (_2337 * _2330);
                _2354 = saturate(_2327);  // [sem: _2327_sat]
              } else {
                _2347 = 1.0f;
                _2348 = 1.0f;
                _2349 = 1.0f;
                _2350 = 1.0f;
                _2351 = 0.0f;
                _2352 = 0.0f;
                _2353 = 0.0f;
                _2354 = 0.0f;  // [sem: _2327_sat]
              }
              break;
            }
          } else {
            _2347 = 1.0f;
            _2348 = 1.0f;
            _2349 = 1.0f;
            _2350 = 1.0f;
            _2351 = 0.0f;
            _2352 = 0.0f;
            _2353 = 0.0f;
            _2354 = 0.0f;  // [sem: _2327_sat]
          }
          _2355 = saturate(_2090);  // [sem: _2074_sat_sat]
          _2357 = (1.0f - _2355) * _2354;
          _2364 = (_2355 * (_2108 - _2347)) + _2347;
          _2365 = (_2355 * (_2109 - _2348)) + _2348;
          _2366 = (_2355 * (_2110 - _2349)) + _2349;
          _2381 = exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_1470 - _heightFogBaseline))) * _heightFogDensity;
          _2387 = exp2((_2353 * -0.14426951f) * max(0.001f, (_1470 - _2352))) * _2351;
          _2395 = (((_2357 * (_2350 + -1.0f)) + 1.0f) * _702.y) * exp2((((_2357 * (_2353 - _heightFogFalloff)) + _heightFogFalloff) * -0.14426951f) * max(0.001f, ((_1470 - _heightScaleMin) - ((_heightScaleMax - _heightScaleMin) * _702.z))));
          _2396 = _2387 * _2357;
          _2399 = _2395 + (_2381 * (1.0f - _2357));
          _2400 = _2399 + _2396;
          _2401 = (_2400 > 1e-06f);
          if (_2401) {
            _2423 = ((_2399 + (_2396 * _2364)) / _2400);
            _2424 = ((_2399 + (_2396 * _2365)) / _2400);
            _2425 = ((_2399 + (_2396 * _2366)) / _2400);
          } else {
            _2423 = (((_2364 + -1.0f) * _2357) + 1.0f);
            _2424 = (((_2365 + -1.0f) * _2357) + 1.0f);
            _2425 = (((_2366 + -1.0f) * _2357) + 1.0f);
          }
          _2427 = select(_2401, (_2396 / _2400), _2357);
          _2434 = ((saturate(_2116 * 0.0078125f) * 2.0f) * ((((1.0f - _2163) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2127 * 0.5127f) - _2125), (_2128 * 0.5127f), ((_2129 * 0.5127f) - _2126)), 0.0f)).x))) * (((0.5f - _2155.x) * saturate((_2116 + -300.0f) * 0.0025f)) + _2155.x)) + _2163)) * ((lerp(_2381, _2387, _2357)) + _2395);
          _2435 = _679 - _cloudAltitude;
          _2437 = (_1491 + _2435) / _cloudThickness;
          _2440 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
          _2441 = select(_2440, _sunDirection.x, _moonDirection.x);
          _2442 = select(_2440, _sunDirection.y, _moonDirection.y);
          _2443 = select(_2440, _sunDirection.z, _moonDirection.z);
          _2444 = (_2442 > 0.0f);
          _2453 = ((0.5f - (((float)((int)((int)((int)(uint)(_2444)) - (int)((int)(uint)((int)(_2442 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _1492;
          if (_679 < _1492) {
            _2456 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2441, _2442, _2443));
            _2462 = select((abs(_2456) < 1e-08f), 1e+08f, ((_2453 - dot(float3(0.0f, 1.0f, 0.0f), float3(_678, _679, _680))) / _2456));
            _2468 = ((_2462 * _2441) + _678);
            _2469 = _2453;
            _2470 = ((_2462 * _2443) + _680);
          } else {
            _2468 = _678;
            _2469 = _679;
            _2470 = _680;
          }
          _2484 = _cloudScatteringCoefficient / _distanceScale;
          _2489 = abs(_2442);
          _2491 = saturate(_2489 * 4.0f);  // [sem: expr_sat]
          _2493 = (_2491 * _2491) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2468 - _viewPos.x) * 5e-05f) + 0.5f), ((_2469 - _cloudAltitude) / _cloudThickness), (((_2470 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2484);
          _2499 = ((1.0f - _2493) * saturate((_2435 - _cloudThickness) * 0.1f)) + _2493;
          _2502 = -0.0f - _2484;
          _2503 = (log2(_2499) * 0.6931472f) / _2502;
          _2507 = (log2(max(_2499, 0.5f)) * 0.6931472f) / _2502;
          bool __branch_chain_2467;
          if ((_2437 >= 0.0f) && (_2437 <= 1.0f)) {
            _2514 = 16;
            __branch_chain_2467 = true;
          } else {
            if (_2090 > 0.001f) {
              _2514 = 8;
              __branch_chain_2467 = true;
            } else {
              _4760 = _2503;
              _4761 = _2507;
              __branch_chain_2467 = false;
            }
          }
          if (__branch_chain_2467) {
            if (_2111 > 0.001f) {
              if ((!(_2090 > 0.001f)) || ((_2514 & _cloudDensityVolumeInfo.y) == 0)) {
                _2612 = (_679 - _1492) / _cloudThickness;
                if (((_2612 >= 0.0f) && (_2612 <= 1.0f)) && (_2489 > 0.001f)) {
                  _2627 = min(300.0f, (((_1492 - _679) + select(_2444, _cloudThickness, 0.0f)) / _2442));
                } else {
                  _2627 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                  if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                    _2832 = 0.0f;
                    _2833 = 3.4028235e+38f;
                    _2834 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                  } else {
                    _2639 = 0;
                    _2640 = 3.4028235e+38f;
                    _2641 = 0.0f;
                    _2642 = 0;
                    while(true) {
                      if ((uint)_2639 < (uint)_cloudDensityVolumeInfo.x) {
                        _2647 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[0].x;
                        _2648 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[1].x;
                        _2649 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[2].x;
                        _2651 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[0].y;
                        _2652 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[1].y;
                        _2653 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[2].y;
                        _2655 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[0].z;
                        _2656 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[1].z;
                        _2657 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[2].z;
                        _2659 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[0].w;
                        _2660 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[1].w;
                        _2661 = __3__37__0__0__g_cloudDensityVolumes[_2639]._relativeWorldToLocal[2].w;
                        _2665 = mad(_2655, _680, mad(_2651, _679, (_2647 * _678))) + _2659;
                        _2669 = mad(_2656, _680, mad(_2652, _679, (_2648 * _678))) + _2660;
                        _2673 = mad(_2657, _680, mad(_2653, _679, (_2649 * _678))) + _2661;
                        _2676 = mad(_2655, _2443, mad(_2651, _2442, (_2647 * _2441)));
                        _2679 = mad(_2656, _2443, mad(_2652, _2442, (_2648 * _2441)));
                        _2682 = mad(_2657, _2443, mad(_2653, _2442, (_2649 * _2441)));
                        _2683 = abs(_2676);
                        if (!(_2683 < 1e-06f) || !(abs(_2665) > 0.5f)) {
                          _2689 = abs(_2679);
                          if (!(_2689 < 1e-06f) || !(abs(_2669) > 0.5f)) {
                            _2695 = abs(_2682);
                            if (!(_2695 < 1e-06f) || !(abs(_2673) > 0.5f)) {
                              _2710 = max(_2683, 1e-06f) * select((_2676 < 0.0f), -1.0f, 1.0f);
                              _2711 = max(_2689, 1e-06f) * select((_2679 < 0.0f), -1.0f, 1.0f);
                              _2712 = max(_2695, 1e-06f) * select((_2682 < 0.0f), -1.0f, 1.0f);
                              _2716 = (-0.5f - _2665) / _2710;
                              _2717 = (-0.5f - _2669) / _2711;
                              _2718 = (-0.5f - _2673) / _2712;
                              _2722 = (0.5f - _2665) / _2710;
                              _2723 = (0.5f - _2669) / _2711;
                              _2724 = (0.5f - _2673) / _2712;
                              _2735 = max(max(max(min(_2716, _2722), min(_2717, _2723)), min(_2718, _2724)), 0.0f);
                              _2736 = min(min(min(max(_2716, _2722), max(_2717, _2723)), max(_2718, _2724)), 3.4028235e+38f);
                              if (!(_2736 < _2735)) {
                                _2740 = __3__37__0__0__g_cloudDensityVolumes[_2639]._shapeParameter.z;
                                _2741 = __3__37__0__0__g_cloudDensityVolumes[_2639]._shapeParameter.w;
                                _2743 = __3__37__0__0__g_cloudDensityVolumes[_2639]._macroNoiseParameter.y;
                                _2745 = __3__37__0__0__g_cloudDensityVolumes[_2639]._modeParameter.x;
                                _2748 = __3__37__0__0__g_cloudDensityVolumes[_2639]._tornadoParameter.x;
                                _2749 = __3__37__0__0__g_cloudDensityVolumes[_2639]._tornadoParameter.y;
                                _2754 = (max(_2743, 0.0f) * 0.5f) + (max(_2741, 0.0001f) - _2740);
                                if (_2745 == 1) {
                                  _2759 = __3__37__0__0__g_cloudDensityVolumes[_2639]._animationParameter.x;
                                  _2760 = __3__37__0__0__g_cloudDensityVolumes[_2639]._spiralParameter.z;
                                  _2761 = __3__37__0__0__g_cloudDensityVolumes[_2639]._spiralParameter.y;
                                  _2763 = __3__37__0__0__g_cloudDensityVolumes[_2639]._vortexParameter.w;
                                  _2782 = (((_2754 + 1.001f) + max(_2759, 0.0f)) + (max(_2763, 0.0f) * 0.5f));
                                  _2783 = (1.0f / max(max(_2761, _2760), 0.0001f));
                                } else {
                                  if (_2745 == 2) {
                                    _2782 = ((_2754 + 0.001f) + max(max(_2748, _2749), 0.0001f));
                                    _2783 = 0.0f;
                                  } else {
                                    _2782 = (_2754 + 1.001f);
                                    _2783 = 1.0f;
                                  }
                                }
                                _2784 = _2782 * 0.5f;
                                if (!(_2784 <= 0.0f)) {
                                  _2787 = _2783 * _2669;
                                  _2788 = _2783 * _2679;
                                  _2789 = dot(float3(_2676, _2788, _2682), float3(_2676, _2788, _2682));
                                  _2792 = dot(float3(_2665, _2787, _2673), float3(_2665, _2787, _2673)) - (_2784 * _2784);
                                  if (_2789 < 1e-12f) {
                                    _2813 = (_2792 < 0.0f);
                                    _2814 = _2735;
                                    _2815 = _2736;
                                    if (_2813) {
                                      _2822 = min(_2640, _2814);
                                      _2823 = max(_2641, _2815);
                                      _2824 = ((int)(_2642) | (int)((int)((uint)(1) << _2639)));
                                    } else {
                                      _2822 = _2640;
                                      _2823 = _2641;
                                      _2824 = _2642;
                                    }
                                  } else {
                                    _2797 = dot(float3(_2665, _2787, _2673), float3(_2676, _2788, _2682));
                                    _2800 = (_2797 * _2797) - (_2792 * _2789);
                                    if (!(_2800 < 0.0f)) {
                                      _2803 = sqrt(_2800);
                                      _2807 = max(_2735, (((-0.0f - _2797) - _2803) / _2789));
                                      _2810 = min(_2736, ((_2803 - _2797) / _2789));
                                      _2813 = (_2810 >= _2807);
                                      _2814 = _2807;
                                      _2815 = _2810;
                                      if (_2813) {
                                        _2822 = min(_2640, _2814);
                                        _2823 = max(_2641, _2815);
                                        _2824 = ((int)(_2642) | (int)((int)((uint)(1) << _2639)));
                                      } else {
                                        _2822 = _2640;
                                        _2823 = _2641;
                                        _2824 = _2642;
                                      }
                                    } else {
                                      _2822 = _2640;
                                      _2823 = _2641;
                                      _2824 = _2642;
                                    }
                                  }
                                } else {
                                  _2822 = _2640;
                                  _2823 = _2641;
                                  _2824 = _2642;
                                }
                              } else {
                                _2822 = _2640;
                                _2823 = _2641;
                                _2824 = _2642;
                              }
                            } else {
                              _2822 = _2640;
                              _2823 = _2641;
                              _2824 = _2642;
                            }
                          } else {
                            _2822 = _2640;
                            _2823 = _2641;
                            _2824 = _2642;
                          }
                        } else {
                          _2822 = _2640;
                          _2823 = _2641;
                          _2824 = _2642;
                        }
                        _2825 = (int)(_2639) + (int)(1);
                        if ((uint)_2825 < (uint)16) {
                          _2639 = _2825;
                          _2640 = _2822;
                          _2641 = _2823;
                          _2642 = _2824;
                          continue;
                        } else {
                          _2828 = _2822;
                          _2829 = _2823;
                          _2830 = _2824;
                        }
                      } else {
                        _2828 = _2640;
                        _2829 = _2641;
                        _2830 = _2642;
                      }
                      _2832 = _2828;
                      _2833 = _2829;
                      _2834 = _2830;
                      break;
                    }
                  }
                } else {
                  _2832 = 3.4028235e+38f;
                  _2833 = 0.0f;
                  _2834 = 0;
                }
                _2835 = _2627 * 0.2f;
                _2839 = _2627 * 0.1f;
                _2847 = 0.0f;
                _2848 = _2835;
                _2849 = (_2835 * _2441);
                _2850 = (_2835 * _2442);
                _2851 = (_2835 * _2443);
                _2852 = _2839;
                _2853 = ((_2839 * _2441) + _678);
                _2854 = ((_2839 * _2442) + _679);
                _2855 = ((_2839 * _2443) + _680);
                _2856 = 0;
                while(true) {
                  _2860 = select(((_2852 >= _2832) && (_2852 <= _2833)), _2834, 0);
                  _2861 = _2854 + _earthRadius;
                  _2865 = (_2855 * _2855) + (_2853 * _2853);
                  _2870 = -0.0f - _earthRadius;
                  _2871 = sqrt(_2865 + (_2861 * _2861)) - _earthRadius;
                  _2875 = _2853 - _viewPos.x;
                  _2876 = _2855 - _viewPos.z;
                  _2880 = sqrt((_2875 * _2875) + (_2876 * _2876));
                  _2886 = max(((_2880 * _2880) + -400000.0f), 0.0f) * 1e-06f;
                  _2891 = ((_2871 - _cloudAltitude) + _2886) / _cloudThickness;
                  _2892 = (_2860 == 0);
                  if (!(_2892) || ((_2892) && (!((_2891 < 0.0f) || (_2891 > 1.0f))))) {
                    _2908 = _cloudAltitude - _2886;
                    _2913 = _cloudDetailScale * 0.004f;
                    _2915 = _cloudBaseScale * 0.0004f;
                    _2916 = _earthRadius + _2854;
                    _2922 = ((_2870 - _2908) + sqrt(_2865 + (_2916 * _2916))) / _cloudThickness;
                    if (!((_2922 < 0.0f) || (_2922 > 1.0f))) {
                      _2966 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _2967 = _2854 - _2908;
                      _2983 = _2913 / _2915;
                      _2984 = _2983 * _2915;
                      _2986 = _2983 * _2966;
                      _2998 = saturate(max((_2880 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _3002 = (4.0f - (_2998 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _3006 = _2984 * 4.355f;
                      _3025 = 1.0f - sqrt(saturate((1.0f - _2922) * 1.4285715f));
                      // [sem: expr_sat]
                      _3041 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_2853 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_2855 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2915 * (_2853 - _cloudScroll.x)), ((_2915 * _2967) - _2966), (_2915 * (_2855 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3025 * 0.5f), ((_3025 * _3025) * _3025))) * saturate(_2922 * 10.0f);
                      _3044 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3002 * _2853) - (_3006 * _cloudScroll.x)), ((_3002 * _2967) - (_2986 * 4.355f)), ((_3002 * _2855) - (_3006 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2913 * _2853) - (_2984 * _cloudScroll.x)), ((_2913 * _2967) - _2986), ((_2913 * _2855) - (_2984 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_2922 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                      _3045 = _3044 * ((_2998 * 0.4f) + 0.1f);
                      _3057 = (saturate((_3041 - _3044) / (1.0f - _3044)) * _cloudAlpha);
                      _3058 = (saturate((_3041 - _3045) / (1.0f - _3045)) * _cloudAlpha);
                    } else {
                      _3057 = 0.0f;
                      _3058 = 0.0f;
                    }
                    _3062 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                    if (!(_2892 || (_3062 == 0))) {
                      _3068 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _3070 = 0.0f;
                      _3071 = 0;
                      while(true) {
                        if ((uint)_3071 < (uint)_3062) {
                          if (!((((int)((uint)(1) << _3071)) & _2860) == 0)) {
                            _3080 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[0].x;
                            _3081 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[1].x;
                            _3082 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[2].x;
                            _3084 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[0].y;
                            _3085 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[1].y;
                            _3086 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[2].y;
                            _3088 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[0].z;
                            _3089 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[1].z;
                            _3090 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[2].z;
                            _3092 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[0].w;
                            _3093 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[1].w;
                            _3094 = __3__37__0__0__g_cloudDensityVolumes[_3071]._relativeWorldToLocal[2].w;
                            _3098 = mad(_3088, _2855, mad(_3084, _2854, (_3080 * _2853))) + _3092;
                            _3102 = mad(_3089, _2855, mad(_3085, _2854, (_3081 * _2853))) + _3093;
                            _3106 = mad(_3090, _2855, mad(_3086, _2854, (_3082 * _2853))) + _3094;
                            _3108 = abs(_3102);
                            _3114 = max((abs(_3098) + -0.5f), max((_3108 + -0.5f), (abs(_3106) + -0.5f)));
                            if (!(_3114 >= 0.0f)) {
                              _3118 = __3__37__0__0__g_cloudDensityVolumes[_3071]._shapeParameter.y;
                              _3121 = max((saturate(_3118) * 0.5f), 0.0001f);
                              _3124 = saturate((_3121 + _3114) / _3121);  // [sem: expr_sat]
                              _3129 = 1.0f - ((_3124 * _3124) * (3.0f - (_3124 * 2.0f)));
                              if (!(_3129 <= 0.0f)) {
                                if (!(_3068) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3098 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3102 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3106 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3071)) << 3))), 0))).x) > 0.5f)) {
                                  _3158 = __3__37__0__0__g_cloudDensityVolumes[_3071]._shapeParameter.x;
                                  _3159 = __3__37__0__0__g_cloudDensityVolumes[_3071]._shapeParameter.z;
                                  _3160 = __3__37__0__0__g_cloudDensityVolumes[_3071]._shapeParameter.w;
                                  _3162 = __3__37__0__0__g_cloudDensityVolumes[_3071]._macroNoiseParameter.x;
                                  _3163 = __3__37__0__0__g_cloudDensityVolumes[_3071]._macroNoiseParameter.y;
                                  _3164 = __3__37__0__0__g_cloudDensityVolumes[_3071]._macroNoiseParameter.z;
                                  _3165 = __3__37__0__0__g_cloudDensityVolumes[_3071]._macroNoiseParameter.w;
                                  _3167 = __3__37__0__0__g_cloudDensityVolumes[_3071]._detailNoiseParameter.x;
                                  _3168 = __3__37__0__0__g_cloudDensityVolumes[_3071]._detailNoiseParameter.y;
                                  _3169 = __3__37__0__0__g_cloudDensityVolumes[_3071]._detailNoiseParameter.z;
                                  _3170 = __3__37__0__0__g_cloudDensityVolumes[_3071]._detailNoiseParameter.w;
                                  _3172 = __3__37__0__0__g_cloudDensityVolumes[_3071]._modeParameter.x;
                                  _3173 = __3__37__0__0__g_cloudDensityVolumes[_3071]._modeParameter.y;
                                  _3175 = __3__37__0__0__g_cloudDensityVolumes[_3071]._vortexParameter.x;
                                  _3176 = __3__37__0__0__g_cloudDensityVolumes[_3071]._vortexParameter.y;
                                  _3177 = __3__37__0__0__g_cloudDensityVolumes[_3071]._vortexParameter.z;
                                  _3178 = __3__37__0__0__g_cloudDensityVolumes[_3071]._vortexParameter.w;
                                  _3180 = __3__37__0__0__g_cloudDensityVolumes[_3071]._spiralParameter.x;
                                  _3181 = __3__37__0__0__g_cloudDensityVolumes[_3071]._spiralParameter.y;
                                  _3182 = __3__37__0__0__g_cloudDensityVolumes[_3071]._spiralParameter.z;
                                  _3183 = __3__37__0__0__g_cloudDensityVolumes[_3071]._spiralParameter.w;
                                  _3185 = __3__37__0__0__g_cloudDensityVolumes[_3071]._animationParameter.x;
                                  _3186 = __3__37__0__0__g_cloudDensityVolumes[_3071]._animationParameter.y;
                                  _3187 = __3__37__0__0__g_cloudDensityVolumes[_3071]._animationParameter.z;
                                  _3188 = __3__37__0__0__g_cloudDensityVolumes[_3071]._animationParameter.w;
                                  _3190 = __3__37__0__0__g_cloudDensityVolumes[_3071]._flowParameter.x;
                                  _3191 = __3__37__0__0__g_cloudDensityVolumes[_3071]._flowParameter.y;
                                  _3192 = __3__37__0__0__g_cloudDensityVolumes[_3071]._flowParameter.z;
                                  _3194 = __3__37__0__0__g_cloudDensityVolumes[_3071]._tornadoParameter.x;
                                  _3195 = __3__37__0__0__g_cloudDensityVolumes[_3071]._tornadoParameter.y;
                                  _3196 = __3__37__0__0__g_cloudDensityVolumes[_3071]._tornadoParameter.z;
                                  _3197 = __3__37__0__0__g_cloudDensityVolumes[_3071]._tornadoParameter.w;
                                  if (_3068) {
                                    _3241 = sqrt((_3106 * _3106) + (_3098 * _3098)) * 2.0f;
                                    _3245 = saturate(1.0f - (_3241 / max(_3176, 0.0001f)));  // [sem: expr_sat]
                                    _3246 = _time.x * _3188;
                                    _3247 = (_3172 == 1);
                                    _3248 = (_3172 == 2);
                                    if (_3247) {
                                      _3325 = exp2(log2(_3245) * max(_3183, 0.0001f));
                                      _3327 = max(_3182, 0.0001f);
                                      _3331 = _3102 / (((max(_3181, 0.0001f) - _3327) * _3325) + _3327);
                                      _3338 = (((_3245 * _3245) * _3175) * ((_3241 * _3177) + _3102)) - (_3245 * _3246);
                                      _3339 = sin(_3338);
                                      _3340 = cos(_3338);
                                      _3343 = (_3340 * _3098) - (_3339 * _3106);
                                      _3346 = (_3340 * _3106) + (_3339 * _3098);
                                      if (_3248) {
                                        _3348 = 0.0f;
                                        _3349 = 1.0f;
                                        _3350 = _3325;
                                        _3351 = _3245;
                                        _3352 = _3343;
                                        _3353 = _3331;
                                        _3354 = _3346;
                                        _3374 = _3349;
                                        _3375 = _3350;
                                        _3376 = _3351;
                                        _3377 = _3352;
                                        _3378 = _3353;
                                        _3379 = _3354;
                                        _3380 = max(_3348, ((_3108 * 2.0f) + -1.0f));
                                      } else {
                                        _3359 = _3325;
                                        _3360 = _3343;
                                        _3361 = _3331;
                                        _3362 = _3346;
                                        _3363 = _3360 * 2.0f;
                                        _3364 = _3361 * 2.0f;
                                        _3365 = _3362 * 2.0f;
                                        _3374 = 1.0f;
                                        _3375 = _3359;
                                        _3376 = _3245;
                                        _3377 = _3360;
                                        _3378 = _3361;
                                        _3379 = _3362;
                                        _3380 = (sqrt(((_3364 * _3364) + (_3363 * _3363)) + (_3365 * _3365)) + -1.0f);
                                      }
                                    } else {
                                      if (_3248) {
                                        _3252 = saturate(_3102 + 0.5f);  // [sem: expr_sat]
                                        _3258 = max(_3194, 0.0001f);
                                        _3261 = ((max(_3195, 0.0001f) - _3258) * exp2(log2(_3252) * max(_3196, 0.0001f))) + _3258;
                                        _3263 = atan(_3106 / _3098);
                                        _3266 = (_3098 < 0.0f);
                                        _3267 = (_3098 == 0.0f);
                                        _3268 = (_3106 >= 0.0f);
                                        _3269 = (_3106 < 0.0f);
                                        _3279 = max(((float)((uint)((uint)(_3173)))), 1.0f);
                                        _3280 = _3252 * _3177;
                                        _3291 = _3261 * _3170;
                                        _3293 = max((_3261 - _3291), 0.0f);
                                        _3294 = _3241 - _3293;
                                        _3295 = _3293 * (acos(min(max(cos(((((_3280 * -6.2831855f) - _3246) + select((_3267 && _3268), 1.5707964f, select((_3267 && _3269), -1.5707964f, select((_3266 && _3269), (_3263 + -3.1415927f), select((_3266 && _3268), (_3263 + 3.1415927f), _3263))))) * _3279) + _3180), -1.0f), 1.0f)) / _3279);
                                        _3300 = _3241 - _3261;
                                        _3309 = saturate(1.0f - (_3241 / _3261));  // [sem: expr_sat]
                                        _3312 = ((_3309 + _3280) * _3175) - _3246;
                                        _3313 = sin(_3312);
                                        _3314 = cos(_3312);
                                        _3348 = ((saturate(_3178) * (((-0.0f - _3300) - _3291) + sqrt((_3294 * _3294) + (_3295 * _3295)))) + _3300);
                                        _3349 = _3261;
                                        _3350 = 0.0f;
                                        _3351 = _3309;
                                        _3352 = ((_3314 * _3098) - (_3313 * _3106));
                                        _3353 = _3102;
                                        _3354 = ((_3314 * _3106) + (_3313 * _3098));
                                        _3374 = _3349;
                                        _3375 = _3350;
                                        _3376 = _3351;
                                        _3377 = _3352;
                                        _3378 = _3353;
                                        _3379 = _3354;
                                        _3380 = max(_3348, ((_3108 * 2.0f) + -1.0f));
                                      } else {
                                        _3359 = 0.0f;
                                        _3360 = _3098;
                                        _3361 = _3102;
                                        _3362 = _3106;
                                        _3363 = _3360 * 2.0f;
                                        _3364 = _3361 * 2.0f;
                                        _3365 = _3362 * 2.0f;
                                        _3374 = 1.0f;
                                        _3375 = _3359;
                                        _3376 = _3245;
                                        _3377 = _3360;
                                        _3378 = _3361;
                                        _3379 = _3362;
                                        _3380 = (sqrt(((_3364 * _3364) + (_3363 * _3363)) + (_3365 * _3365)) + -1.0f);
                                      }
                                    }
                                    if (_3163 > 0.0f) {
                                      _3383 = _time.x * _3186;
                                      _3387 = max(_3162, 0.0001f);
                                      _3405 = (_3380 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3383 * _3190) + _3164) + (_3387 * _3377)), (((_3383 * _3191) + _3165) + (_3387 * _3378)), (((_3383 * _3192) + _3169) + (_3387 * _3379))), 0.0f)).x) + -0.5f) * _3163));
                                    } else {
                                      _3405 = _3380;
                                    }
                                    if (_3247 && (_3178 > 0.0f)) {
                                      _3410 = atan(_3106 / _3098);
                                      _3413 = (_3098 < 0.0f);
                                      _3414 = (_3098 == 0.0f);
                                      _3415 = (_3106 >= 0.0f);
                                      _3416 = (_3106 < 0.0f);
                                      _3438 = (_3405 - (((_3178 * 0.5f) * _3376) * cos(((((_3241 * _3177) - _3246) + select((_3414 && _3415), 1.5707964f, select((_3414 && _3416), -1.5707964f, select((_3413 && _3416), (_3410 + -3.1415927f), select((_3413 && _3415), (_3410 + 3.1415927f), _3410))))) * max(((float)((uint)((uint)(_3173)))), 1.0f)) + _3180)));
                                    } else {
                                      _3438 = _3405;
                                    }
                                    if (_3248 && (_3197 > 0.0f)) {
                                      _3446 = max(_3438, ((_3374 * _3197) - _3241));
                                    } else {
                                      _3446 = _3438;
                                    }
                                    _3448 = max(_3160, 0.0001f);
                                    _3454 = saturate((((_3159 - (_3375 * _3185)) + _3446) + _3448) / (_3448 * 2.0f));  // [sem: expr_sat]
                                    _3459 = 1.0f - ((_3454 * _3454) * (3.0f - (_3454 * 2.0f)));
                                    if (!((_3459 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3168 <= 0.0f)) || (_3459 <= 0.0f)))) {
                                      _3467 = _time.x * _3187;
                                      _3471 = max(_3167, 0.0001f);
                                      // [sem: expr_sat]
                                      _3495 = saturate(_3459 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3467 * _3190) + _3164) + (_3471 * _3377)), (((_3467 * _3191) + _3165) + (_3471 * _3378)), (((_3467 * _3192) + _3169) + (_3471 * _3379))), 0.0f)).x) * _3168) * saturate(1.0f - abs((_3459 * 2.0f) + -1.0f))));
                                    } else {
                                      _3495 = _3459;  // [sem: expr_sat]
                                    }
                                    _3500 = (((_3129 * _3158) * _3495) + _3070);
                                  } else {
                                    _3203 = (max(_3163, 0.0f) * 0.5f) + (max(_3160, 0.0001f) - _3159);
                                    if (_3172 == 1) {
                                      _3225 = (((_3203 + 1.001f) + max(_3185, 0.0f)) + (max(_3178, 0.0f) * 0.5f));
                                      _3226 = (1.0f / max(max(_3181, _3182), 0.0001f));
                                    } else {
                                      if (_3172 == 2) {
                                        _3225 = ((_3203 + 0.001f) + max(max(_3194, _3195), 0.0001f));
                                        _3226 = 0.0f;
                                      } else {
                                        _3225 = (_3203 + 1.001f);
                                        _3226 = 1.0f;
                                      }
                                    }
                                    _3227 = _3225 * 0.5f;
                                    _3228 = _3226 * _3102;
                                    if (_3227 > 0.0f) {
                                      if (dot(float3(_3098, _3228, _3106), float3(_3098, _3228, _3106)) < (_3227 * _3227)) {
                                        _3241 = sqrt((_3106 * _3106) + (_3098 * _3098)) * 2.0f;
                                        _3245 = saturate(1.0f - (_3241 / max(_3176, 0.0001f)));  // [sem: expr_sat]
                                        _3246 = _time.x * _3188;
                                        _3247 = (_3172 == 1);
                                        _3248 = (_3172 == 2);
                                        if (_3247) {
                                          _3325 = exp2(log2(_3245) * max(_3183, 0.0001f));
                                          _3327 = max(_3182, 0.0001f);
                                          _3331 = _3102 / (((max(_3181, 0.0001f) - _3327) * _3325) + _3327);
                                          _3338 = (((_3245 * _3245) * _3175) * ((_3241 * _3177) + _3102)) - (_3245 * _3246);
                                          _3339 = sin(_3338);
                                          _3340 = cos(_3338);
                                          _3343 = (_3340 * _3098) - (_3339 * _3106);
                                          _3346 = (_3340 * _3106) + (_3339 * _3098);
                                          if (_3248) {
                                            _3348 = 0.0f;
                                            _3349 = 1.0f;
                                            _3350 = _3325;
                                            _3351 = _3245;
                                            _3352 = _3343;
                                            _3353 = _3331;
                                            _3354 = _3346;
                                            _3374 = _3349;
                                            _3375 = _3350;
                                            _3376 = _3351;
                                            _3377 = _3352;
                                            _3378 = _3353;
                                            _3379 = _3354;
                                            _3380 = max(_3348, ((_3108 * 2.0f) + -1.0f));
                                          } else {
                                            _3359 = _3325;
                                            _3360 = _3343;
                                            _3361 = _3331;
                                            _3362 = _3346;
                                            _3363 = _3360 * 2.0f;
                                            _3364 = _3361 * 2.0f;
                                            _3365 = _3362 * 2.0f;
                                            _3374 = 1.0f;
                                            _3375 = _3359;
                                            _3376 = _3245;
                                            _3377 = _3360;
                                            _3378 = _3361;
                                            _3379 = _3362;
                                            _3380 = (sqrt(((_3364 * _3364) + (_3363 * _3363)) + (_3365 * _3365)) + -1.0f);
                                          }
                                        } else {
                                          if (_3248) {
                                            _3252 = saturate(_3102 + 0.5f);  // [sem: expr_sat]
                                            _3258 = max(_3194, 0.0001f);
                                            _3261 = ((max(_3195, 0.0001f) - _3258) * exp2(log2(_3252) * max(_3196, 0.0001f))) + _3258;
                                            _3263 = atan(_3106 / _3098);
                                            _3266 = (_3098 < 0.0f);
                                            _3267 = (_3098 == 0.0f);
                                            _3268 = (_3106 >= 0.0f);
                                            _3269 = (_3106 < 0.0f);
                                            _3279 = max(((float)((uint)((uint)(_3173)))), 1.0f);
                                            _3280 = _3252 * _3177;
                                            _3291 = _3261 * _3170;
                                            _3293 = max((_3261 - _3291), 0.0f);
                                            _3294 = _3241 - _3293;
                                            _3295 = _3293 * (acos(min(max(cos(((((_3280 * -6.2831855f) - _3246) + select((_3267 && _3268), 1.5707964f, select((_3267 && _3269), -1.5707964f, select((_3266 && _3269), (_3263 + -3.1415927f), select((_3266 && _3268), (_3263 + 3.1415927f), _3263))))) * _3279) + _3180), -1.0f), 1.0f)) / _3279);
                                            _3300 = _3241 - _3261;
                                            _3309 = saturate(1.0f - (_3241 / _3261));  // [sem: expr_sat]
                                            _3312 = ((_3309 + _3280) * _3175) - _3246;
                                            _3313 = sin(_3312);
                                            _3314 = cos(_3312);
                                            _3348 = ((saturate(_3178) * (((-0.0f - _3300) - _3291) + sqrt((_3294 * _3294) + (_3295 * _3295)))) + _3300);
                                            _3349 = _3261;
                                            _3350 = 0.0f;
                                            _3351 = _3309;
                                            _3352 = ((_3314 * _3098) - (_3313 * _3106));
                                            _3353 = _3102;
                                            _3354 = ((_3314 * _3106) + (_3313 * _3098));
                                            _3374 = _3349;
                                            _3375 = _3350;
                                            _3376 = _3351;
                                            _3377 = _3352;
                                            _3378 = _3353;
                                            _3379 = _3354;
                                            _3380 = max(_3348, ((_3108 * 2.0f) + -1.0f));
                                          } else {
                                            _3359 = 0.0f;
                                            _3360 = _3098;
                                            _3361 = _3102;
                                            _3362 = _3106;
                                            _3363 = _3360 * 2.0f;
                                            _3364 = _3361 * 2.0f;
                                            _3365 = _3362 * 2.0f;
                                            _3374 = 1.0f;
                                            _3375 = _3359;
                                            _3376 = _3245;
                                            _3377 = _3360;
                                            _3378 = _3361;
                                            _3379 = _3362;
                                            _3380 = (sqrt(((_3364 * _3364) + (_3363 * _3363)) + (_3365 * _3365)) + -1.0f);
                                          }
                                        }
                                        if (_3163 > 0.0f) {
                                          _3383 = _time.x * _3186;
                                          _3387 = max(_3162, 0.0001f);
                                          _3405 = (_3380 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3383 * _3190) + _3164) + (_3387 * _3377)), (((_3383 * _3191) + _3165) + (_3387 * _3378)), (((_3383 * _3192) + _3169) + (_3387 * _3379))), 0.0f)).x) + -0.5f) * _3163));
                                        } else {
                                          _3405 = _3380;
                                        }
                                        if (_3247 && (_3178 > 0.0f)) {
                                          _3410 = atan(_3106 / _3098);
                                          _3413 = (_3098 < 0.0f);
                                          _3414 = (_3098 == 0.0f);
                                          _3415 = (_3106 >= 0.0f);
                                          _3416 = (_3106 < 0.0f);
                                          _3438 = (_3405 - (((_3178 * 0.5f) * _3376) * cos(((((_3241 * _3177) - _3246) + select((_3414 && _3415), 1.5707964f, select((_3414 && _3416), -1.5707964f, select((_3413 && _3416), (_3410 + -3.1415927f), select((_3413 && _3415), (_3410 + 3.1415927f), _3410))))) * max(((float)((uint)((uint)(_3173)))), 1.0f)) + _3180)));
                                        } else {
                                          _3438 = _3405;
                                        }
                                        if (_3248 && (_3197 > 0.0f)) {
                                          _3446 = max(_3438, ((_3374 * _3197) - _3241));
                                        } else {
                                          _3446 = _3438;
                                        }
                                        _3448 = max(_3160, 0.0001f);
                                        // [sem: expr_sat]
                                        _3454 = saturate((((_3159 - (_3375 * _3185)) + _3446) + _3448) / (_3448 * 2.0f));
                                        _3459 = 1.0f - ((_3454 * _3454) * (3.0f - (_3454 * 2.0f)));
                                        if (!((_3459 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3168 <= 0.0f)) || (_3459 <= 0.0f)))) {
                                          _3467 = _time.x * _3187;
                                          _3471 = max(_3167, 0.0001f);
                                          // [sem: expr_sat]
                                          _3495 = saturate(_3459 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3467 * _3190) + _3164) + (_3471 * _3377)), (((_3467 * _3191) + _3165) + (_3471 * _3378)), (((_3467 * _3192) + _3169) + (_3471 * _3379))), 0.0f)).x) * _3168) * saturate(1.0f - abs((_3459 * 2.0f) + -1.0f))));
                                        } else {
                                          _3495 = _3459;  // [sem: expr_sat]
                                        }
                                        _3500 = (((_3129 * _3158) * _3495) + _3070);
                                      } else {
                                        _3500 = _3070;
                                      }
                                    } else {
                                      _3500 = _3070;
                                    }
                                  }
                                } else {
                                  _3500 = _3070;
                                }
                              } else {
                                _3500 = _3070;
                              }
                            } else {
                              _3500 = _3070;
                            }
                          } else {
                            _3500 = _3070;
                          }
                          _3501 = (int)(_3071) + (int)(1);
                          if ((uint)_3501 < (uint)16) {
                            _3070 = _3500;
                            _3071 = _3501;
                            continue;
                          } else {
                            _3504 = _3500;
                          }
                        } else {
                          _3504 = _3070;
                        }
                        _3507 = saturate(_3504);  // [sem: _3504_sat]
                        break;
                      }
                    } else {
                      _3507 = 0.0f;  // [sem: _3504_sat]
                    }
                    _3509 = saturate(_3507 + _3058);  // [sem: expr_sat]
                    _3527 = ((((exp2((((_2847 * -0.0072134747f) * _2848) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_3507 + _3057) - _3509)) + _3509) * _2848) + _2847);
                    _3528 = _2852 + _2848;
                    _3529 = _2853 + _2849;
                    _3530 = _2854 + _2850;
                    _3531 = _2855 + _2851;
                    _3532 = _2848 * 1.3f;
                    _3533 = _2849 * 1.3f;
                    _3534 = _2850 * 1.3f;
                    _3535 = _2851 * 1.3f;
                    _3536 = (int)(_2856) + (int)(1);
                    if ((uint)_3536 < (uint)6) {
                      _2847 = _3527;
                      _2848 = _3532;
                      _2849 = _3533;
                      _2850 = _3534;
                      _2851 = _3535;
                      _2852 = _3528;
                      _2853 = _3529;
                      _2854 = _3530;
                      _2855 = _3531;
                      _2856 = _3536;
                      continue;
                    } else {
                      _3539 = _3527;
                    }
                  } else {
                    bool __branch_chain_2897;
                    if (!((_2852 > _2833) && (_2871 > (_cloudThickness + _cloudAltitude)))) {
                      _3527 = _2847;
                      __branch_chain_2897 = true;
                    } else {
                      if (!(dot(float3(_2853, _2861, _2855), float3(_2441, _2442, _2443)) >= 0.0f)) {
                        _3527 = _2847;
                        __branch_chain_2897 = true;
                      } else {
                        _3539 = _2847;
                        __branch_chain_2897 = false;
                      }
                    }
                    if (__branch_chain_2897) {
                      _3528 = _2852 + _2848;
                      _3529 = _2853 + _2849;
                      _3530 = _2854 + _2850;
                      _3531 = _2855 + _2851;
                      _3532 = _2848 * 1.3f;
                      _3533 = _2849 * 1.3f;
                      _3534 = _2850 * 1.3f;
                      _3535 = _2851 * 1.3f;
                      _3536 = (int)(_2856) + (int)(1);
                      if ((uint)_3536 < (uint)6) {
                        _2847 = _3527;
                        _2848 = _3532;
                        _2849 = _3533;
                        _2850 = _3534;
                        _2851 = _3535;
                        _2852 = _3528;
                        _2853 = _3529;
                        _2854 = _3530;
                        _2855 = _3531;
                        _2856 = _3536;
                        continue;
                      } else {
                        _3539 = _3527;
                      }
                    }
                  }
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                  _3569 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_678 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_680 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _3573 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                  _3574 = _678 + 50.0f;
                  _3575 = _679 + 200.0f;
                  _3576 = _3574 - _viewPos.x;
                  _3577 = _680 - _viewPos.z;
                  _3581 = sqrt((_3576 * _3576) + (_3577 * _3577));
                  _3586 = _cloudAltitude - (max(((_3581 * _3581) + -400000.0f), 0.0f) * 1e-06f);
                  _3589 = _cloudDetailScale * 0.004f;
                  _3592 = _cloudBaseScale * 0.0004f;
                  _3593 = _earthRadius + _3575;
                  _3595 = _3593 * _3593;
                  _3601 = ((_2870 - _3586) + sqrt(((_3574 * _3574) + _1345) + _3595)) / _cloudThickness;
                  if (!((_3601 < 0.0f) || (_3601 > 1.0f))) {
                    _3625 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _3626 = _3575 - _3586;
                    _3642 = _3589 / _3592;
                    _3643 = _3642 * _3592;
                    _3645 = _3642 * _3625;
                    _3657 = saturate(max((_3581 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _3661 = (4.0f - (_3657 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _3665 = _3643 * 4.355f;
                    _3682 = 1.0f - sqrt(saturate((1.0f - _3601) * 1.4285715f));
                    _3704 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3589 * _3574) - (_3643 * _cloudScroll.x)), ((_3626 * _3589) - _3645), ((_3589 * _680) - (_3643 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_3657 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3661 * _3574) - (_3665 * _cloudScroll.x)), ((_3661 * _3626) - (_3645 * 4.355f)), ((_3661 * _680) - (_3665 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_3601 * 4.0f) * 0.8f) + 0.2f);
                    _3711 = (saturate(((saturate(saturate(((_3569.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3592 * (_3574 - _cloudScroll.x)), ((_3592 * _3626) - _3625), (_3592 * (_680 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3682 * 0.5f), ((_3682 * _3682) * _3682))) * saturate(_3601 * 10.0f)) - _3704) / (1.0f - _3704)) * _cloudAlpha);
                  } else {
                    _3711 = 0.0f;
                  }
                  _3713 = (_cloudFadeRange > 1e-05f);
                  if (_3713) {
                    _3723 = saturate(((_3581 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _3723 = 1.0f;  // [sem: expr_sat]
                  }
                  _3727 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                  if (!_3727) {
                    _3730 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _3732 = 0.0f;
                    _3733 = 0;
                    while(true) {
                      if ((uint)_3733 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_3733 & 16) > (uint)15)) {
                          _3741 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[0].x;
                          _3742 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[1].x;
                          _3743 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[2].x;
                          _3745 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[0].y;
                          _3746 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[1].y;
                          _3747 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[2].y;
                          _3749 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[0].z;
                          _3750 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[1].z;
                          _3751 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[2].z;
                          _3753 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[0].w;
                          _3754 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[1].w;
                          _3755 = __3__37__0__0__g_cloudDensityVolumes[_3733]._relativeWorldToLocal[2].w;
                          _3759 = mad(_3749, _680, mad(_3745, _3575, (_3741 * _3574))) + _3753;
                          _3763 = mad(_3750, _680, mad(_3746, _3575, (_3742 * _3574))) + _3754;
                          _3767 = mad(_3751, _680, mad(_3747, _3575, (_3743 * _3574))) + _3755;
                          _3769 = abs(_3763);
                          _3775 = max((abs(_3759) + -0.5f), max((_3769 + -0.5f), (abs(_3767) + -0.5f)));
                          if (!(_3775 >= 0.0f)) {
                            _3779 = __3__37__0__0__g_cloudDensityVolumes[_3733]._shapeParameter.y;
                            _3782 = max((saturate(_3779) * 0.5f), 0.0001f);
                            _3785 = saturate((_3782 + _3775) / _3782);  // [sem: expr_sat]
                            _3790 = 1.0f - ((_3785 * _3785) * (3.0f - (_3785 * 2.0f)));
                            if (!(_3790 <= 0.0f)) {
                              if (!(_3730) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3759 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3763 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3767 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3733)) << 3))), 0))).x) > 0.5f)) {
                                _3819 = __3__37__0__0__g_cloudDensityVolumes[_3733]._shapeParameter.x;
                                _3820 = __3__37__0__0__g_cloudDensityVolumes[_3733]._shapeParameter.z;
                                _3821 = __3__37__0__0__g_cloudDensityVolumes[_3733]._shapeParameter.w;
                                _3823 = __3__37__0__0__g_cloudDensityVolumes[_3733]._macroNoiseParameter.x;
                                _3824 = __3__37__0__0__g_cloudDensityVolumes[_3733]._macroNoiseParameter.y;
                                _3825 = __3__37__0__0__g_cloudDensityVolumes[_3733]._macroNoiseParameter.z;
                                _3826 = __3__37__0__0__g_cloudDensityVolumes[_3733]._macroNoiseParameter.w;
                                _3828 = __3__37__0__0__g_cloudDensityVolumes[_3733]._detailNoiseParameter.x;
                                _3829 = __3__37__0__0__g_cloudDensityVolumes[_3733]._detailNoiseParameter.y;
                                _3830 = __3__37__0__0__g_cloudDensityVolumes[_3733]._detailNoiseParameter.z;
                                _3831 = __3__37__0__0__g_cloudDensityVolumes[_3733]._detailNoiseParameter.w;
                                _3833 = __3__37__0__0__g_cloudDensityVolumes[_3733]._modeParameter.x;
                                _3834 = __3__37__0__0__g_cloudDensityVolumes[_3733]._modeParameter.y;
                                _3836 = __3__37__0__0__g_cloudDensityVolumes[_3733]._vortexParameter.x;
                                _3837 = __3__37__0__0__g_cloudDensityVolumes[_3733]._vortexParameter.y;
                                _3838 = __3__37__0__0__g_cloudDensityVolumes[_3733]._vortexParameter.z;
                                _3839 = __3__37__0__0__g_cloudDensityVolumes[_3733]._vortexParameter.w;
                                _3841 = __3__37__0__0__g_cloudDensityVolumes[_3733]._spiralParameter.x;
                                _3842 = __3__37__0__0__g_cloudDensityVolumes[_3733]._spiralParameter.y;
                                _3843 = __3__37__0__0__g_cloudDensityVolumes[_3733]._spiralParameter.z;
                                _3844 = __3__37__0__0__g_cloudDensityVolumes[_3733]._spiralParameter.w;
                                _3846 = __3__37__0__0__g_cloudDensityVolumes[_3733]._animationParameter.x;
                                _3847 = __3__37__0__0__g_cloudDensityVolumes[_3733]._animationParameter.y;
                                _3848 = __3__37__0__0__g_cloudDensityVolumes[_3733]._animationParameter.z;
                                _3849 = __3__37__0__0__g_cloudDensityVolumes[_3733]._animationParameter.w;
                                _3851 = __3__37__0__0__g_cloudDensityVolumes[_3733]._flowParameter.x;
                                _3852 = __3__37__0__0__g_cloudDensityVolumes[_3733]._flowParameter.y;
                                _3853 = __3__37__0__0__g_cloudDensityVolumes[_3733]._flowParameter.z;
                                _3855 = __3__37__0__0__g_cloudDensityVolumes[_3733]._tornadoParameter.x;
                                _3856 = __3__37__0__0__g_cloudDensityVolumes[_3733]._tornadoParameter.y;
                                _3857 = __3__37__0__0__g_cloudDensityVolumes[_3733]._tornadoParameter.z;
                                _3858 = __3__37__0__0__g_cloudDensityVolumes[_3733]._tornadoParameter.w;
                                if (_3730) {
                                  _3902 = sqrt((_3767 * _3767) + (_3759 * _3759)) * 2.0f;
                                  _3906 = saturate(1.0f - (_3902 / max(_3837, 0.0001f)));  // [sem: expr_sat]
                                  _3907 = _time.x * _3849;
                                  _3908 = (_3833 == 1);
                                  _3909 = (_3833 == 2);
                                  if (_3908) {
                                    _3986 = exp2(log2(_3906) * max(_3844, 0.0001f));
                                    _3988 = max(_3843, 0.0001f);
                                    _3992 = _3763 / (((max(_3842, 0.0001f) - _3988) * _3986) + _3988);
                                    _3999 = (((_3906 * _3906) * _3836) * ((_3902 * _3838) + _3763)) - (_3906 * _3907);
                                    _4000 = sin(_3999);
                                    _4001 = cos(_3999);
                                    _4004 = (_4001 * _3759) - (_4000 * _3767);
                                    _4007 = (_4001 * _3767) + (_4000 * _3759);
                                    if (_3909) {
                                      _4009 = 0.0f;
                                      _4010 = 1.0f;
                                      _4011 = _3986;
                                      _4012 = _3906;
                                      _4013 = _4004;
                                      _4014 = _3992;
                                      _4015 = _4007;
                                      _4035 = _4010;
                                      _4036 = _4011;
                                      _4037 = _4012;
                                      _4038 = _4013;
                                      _4039 = _4014;
                                      _4040 = _4015;
                                      _4041 = max(_4009, ((_3769 * 2.0f) + -1.0f));
                                    } else {
                                      _4020 = _3986;
                                      _4021 = _4004;
                                      _4022 = _3992;
                                      _4023 = _4007;
                                      _4024 = _4021 * 2.0f;
                                      _4025 = _4022 * 2.0f;
                                      _4026 = _4023 * 2.0f;
                                      _4035 = 1.0f;
                                      _4036 = _4020;
                                      _4037 = _3906;
                                      _4038 = _4021;
                                      _4039 = _4022;
                                      _4040 = _4023;
                                      _4041 = (sqrt(((_4025 * _4025) + (_4024 * _4024)) + (_4026 * _4026)) + -1.0f);
                                    }
                                  } else {
                                    if (_3909) {
                                      _3913 = saturate(_3763 + 0.5f);  // [sem: expr_sat]
                                      _3919 = max(_3855, 0.0001f);
                                      _3922 = ((max(_3856, 0.0001f) - _3919) * exp2(log2(_3913) * max(_3857, 0.0001f))) + _3919;
                                      _3924 = atan(_3767 / _3759);
                                      _3927 = (_3759 < 0.0f);
                                      _3928 = (_3759 == 0.0f);
                                      _3929 = (_3767 >= 0.0f);
                                      _3930 = (_3767 < 0.0f);
                                      _3940 = max(((float)((uint)((uint)(_3834)))), 1.0f);
                                      _3941 = _3913 * _3838;
                                      _3952 = _3922 * _3831;
                                      _3954 = max((_3922 - _3952), 0.0f);
                                      _3955 = _3902 - _3954;
                                      _3956 = _3954 * (acos(min(max(cos(((((_3941 * -6.2831855f) - _3907) + select((_3928 && _3929), 1.5707964f, select((_3928 && _3930), -1.5707964f, select((_3927 && _3930), (_3924 + -3.1415927f), select((_3927 && _3929), (_3924 + 3.1415927f), _3924))))) * _3940) + _3841), -1.0f), 1.0f)) / _3940);
                                      _3961 = _3902 - _3922;
                                      _3970 = saturate(1.0f - (_3902 / _3922));  // [sem: expr_sat]
                                      _3973 = ((_3970 + _3941) * _3836) - _3907;
                                      _3974 = sin(_3973);
                                      _3975 = cos(_3973);
                                      _4009 = ((saturate(_3839) * (((-0.0f - _3961) - _3952) + sqrt((_3955 * _3955) + (_3956 * _3956)))) + _3961);
                                      _4010 = _3922;
                                      _4011 = 0.0f;
                                      _4012 = _3970;
                                      _4013 = ((_3975 * _3759) - (_3974 * _3767));
                                      _4014 = _3763;
                                      _4015 = ((_3975 * _3767) + (_3974 * _3759));
                                      _4035 = _4010;
                                      _4036 = _4011;
                                      _4037 = _4012;
                                      _4038 = _4013;
                                      _4039 = _4014;
                                      _4040 = _4015;
                                      _4041 = max(_4009, ((_3769 * 2.0f) + -1.0f));
                                    } else {
                                      _4020 = 0.0f;
                                      _4021 = _3759;
                                      _4022 = _3763;
                                      _4023 = _3767;
                                      _4024 = _4021 * 2.0f;
                                      _4025 = _4022 * 2.0f;
                                      _4026 = _4023 * 2.0f;
                                      _4035 = 1.0f;
                                      _4036 = _4020;
                                      _4037 = _3906;
                                      _4038 = _4021;
                                      _4039 = _4022;
                                      _4040 = _4023;
                                      _4041 = (sqrt(((_4025 * _4025) + (_4024 * _4024)) + (_4026 * _4026)) + -1.0f);
                                    }
                                  }
                                  if (_3824 > 0.0f) {
                                    _4044 = _time.x * _3847;
                                    _4048 = max(_3823, 0.0001f);
                                    _4066 = (_4041 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4044 * _3851) + _3825) + (_4048 * _4038)), (((_4044 * _3852) + _3826) + (_4048 * _4039)), (((_4044 * _3853) + _3830) + (_4048 * _4040))), 0.0f)).x) + -0.5f) * _3824));
                                  } else {
                                    _4066 = _4041;
                                  }
                                  if (_3908 && (_3839 > 0.0f)) {
                                    _4071 = atan(_3767 / _3759);
                                    _4074 = (_3759 < 0.0f);
                                    _4075 = (_3759 == 0.0f);
                                    _4076 = (_3767 >= 0.0f);
                                    _4077 = (_3767 < 0.0f);
                                    _4099 = (_4066 - (((_3839 * 0.5f) * _4037) * cos(((((_3902 * _3838) - _3907) + select((_4075 && _4076), 1.5707964f, select((_4075 && _4077), -1.5707964f, select((_4074 && _4077), (_4071 + -3.1415927f), select((_4074 && _4076), (_4071 + 3.1415927f), _4071))))) * max(((float)((uint)((uint)(_3834)))), 1.0f)) + _3841)));
                                  } else {
                                    _4099 = _4066;
                                  }
                                  if (_3909 && (_3858 > 0.0f)) {
                                    _4107 = max(_4099, ((_4035 * _3858) - _3902));
                                  } else {
                                    _4107 = _4099;
                                  }
                                  _4109 = max(_3821, 0.0001f);
                                  _4115 = saturate((((_3820 - (_4036 * _3846)) + _4107) + _4109) / (_4109 * 2.0f));  // [sem: expr_sat]
                                  _4120 = 1.0f - ((_4115 * _4115) * (3.0f - (_4115 * 2.0f)));
                                  if (!((_4120 >= 1.0f) || (((_3573 == 1) || (_3829 <= 0.0f)) || (_4120 <= 0.0f)))) {
                                    _4129 = _time.x * _3848;
                                    _4133 = max(_3828, 0.0001f);
                                    // [sem: expr_sat]
                                    _4157 = saturate(_4120 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4129 * _3851) + _3825) + (_4133 * _4038)), (((_4129 * _3852) + _3826) + (_4133 * _4039)), (((_4129 * _3853) + _3830) + (_4133 * _4040))), 0.0f)).x) * _3829) * saturate(1.0f - abs((_4120 * 2.0f) + -1.0f))));
                                  } else {
                                    _4157 = _4120;  // [sem: expr_sat]
                                  }
                                  _4162 = (((_3790 * _3819) * _4157) + _3732);
                                } else {
                                  _3864 = (max(_3824, 0.0f) * 0.5f) + (max(_3821, 0.0001f) - _3820);
                                  if (_3833 == 1) {
                                    _3886 = (((_3864 + 1.001f) + max(_3846, 0.0f)) + (max(_3839, 0.0f) * 0.5f));
                                    _3887 = (1.0f / max(max(_3842, _3843), 0.0001f));
                                  } else {
                                    if (_3833 == 2) {
                                      _3886 = ((_3864 + 0.001f) + max(max(_3855, _3856), 0.0001f));
                                      _3887 = 0.0f;
                                    } else {
                                      _3886 = (_3864 + 1.001f);
                                      _3887 = 1.0f;
                                    }
                                  }
                                  _3888 = _3886 * 0.5f;
                                  _3889 = _3887 * _3763;
                                  if (_3888 > 0.0f) {
                                    if (dot(float3(_3759, _3889, _3767), float3(_3759, _3889, _3767)) < (_3888 * _3888)) {
                                      _3902 = sqrt((_3767 * _3767) + (_3759 * _3759)) * 2.0f;
                                      _3906 = saturate(1.0f - (_3902 / max(_3837, 0.0001f)));  // [sem: expr_sat]
                                      _3907 = _time.x * _3849;
                                      _3908 = (_3833 == 1);
                                      _3909 = (_3833 == 2);
                                      if (_3908) {
                                        _3986 = exp2(log2(_3906) * max(_3844, 0.0001f));
                                        _3988 = max(_3843, 0.0001f);
                                        _3992 = _3763 / (((max(_3842, 0.0001f) - _3988) * _3986) + _3988);
                                        _3999 = (((_3906 * _3906) * _3836) * ((_3902 * _3838) + _3763)) - (_3906 * _3907);
                                        _4000 = sin(_3999);
                                        _4001 = cos(_3999);
                                        _4004 = (_4001 * _3759) - (_4000 * _3767);
                                        _4007 = (_4001 * _3767) + (_4000 * _3759);
                                        if (_3909) {
                                          _4009 = 0.0f;
                                          _4010 = 1.0f;
                                          _4011 = _3986;
                                          _4012 = _3906;
                                          _4013 = _4004;
                                          _4014 = _3992;
                                          _4015 = _4007;
                                          _4035 = _4010;
                                          _4036 = _4011;
                                          _4037 = _4012;
                                          _4038 = _4013;
                                          _4039 = _4014;
                                          _4040 = _4015;
                                          _4041 = max(_4009, ((_3769 * 2.0f) + -1.0f));
                                        } else {
                                          _4020 = _3986;
                                          _4021 = _4004;
                                          _4022 = _3992;
                                          _4023 = _4007;
                                          _4024 = _4021 * 2.0f;
                                          _4025 = _4022 * 2.0f;
                                          _4026 = _4023 * 2.0f;
                                          _4035 = 1.0f;
                                          _4036 = _4020;
                                          _4037 = _3906;
                                          _4038 = _4021;
                                          _4039 = _4022;
                                          _4040 = _4023;
                                          _4041 = (sqrt(((_4025 * _4025) + (_4024 * _4024)) + (_4026 * _4026)) + -1.0f);
                                        }
                                      } else {
                                        if (_3909) {
                                          _3913 = saturate(_3763 + 0.5f);  // [sem: expr_sat]
                                          _3919 = max(_3855, 0.0001f);
                                          _3922 = ((max(_3856, 0.0001f) - _3919) * exp2(log2(_3913) * max(_3857, 0.0001f))) + _3919;
                                          _3924 = atan(_3767 / _3759);
                                          _3927 = (_3759 < 0.0f);
                                          _3928 = (_3759 == 0.0f);
                                          _3929 = (_3767 >= 0.0f);
                                          _3930 = (_3767 < 0.0f);
                                          _3940 = max(((float)((uint)((uint)(_3834)))), 1.0f);
                                          _3941 = _3913 * _3838;
                                          _3952 = _3922 * _3831;
                                          _3954 = max((_3922 - _3952), 0.0f);
                                          _3955 = _3902 - _3954;
                                          _3956 = _3954 * (acos(min(max(cos(((((_3941 * -6.2831855f) - _3907) + select((_3928 && _3929), 1.5707964f, select((_3928 && _3930), -1.5707964f, select((_3927 && _3930), (_3924 + -3.1415927f), select((_3927 && _3929), (_3924 + 3.1415927f), _3924))))) * _3940) + _3841), -1.0f), 1.0f)) / _3940);
                                          _3961 = _3902 - _3922;
                                          _3970 = saturate(1.0f - (_3902 / _3922));  // [sem: expr_sat]
                                          _3973 = ((_3970 + _3941) * _3836) - _3907;
                                          _3974 = sin(_3973);
                                          _3975 = cos(_3973);
                                          _4009 = ((saturate(_3839) * (((-0.0f - _3961) - _3952) + sqrt((_3955 * _3955) + (_3956 * _3956)))) + _3961);
                                          _4010 = _3922;
                                          _4011 = 0.0f;
                                          _4012 = _3970;
                                          _4013 = ((_3975 * _3759) - (_3974 * _3767));
                                          _4014 = _3763;
                                          _4015 = ((_3975 * _3767) + (_3974 * _3759));
                                          _4035 = _4010;
                                          _4036 = _4011;
                                          _4037 = _4012;
                                          _4038 = _4013;
                                          _4039 = _4014;
                                          _4040 = _4015;
                                          _4041 = max(_4009, ((_3769 * 2.0f) + -1.0f));
                                        } else {
                                          _4020 = 0.0f;
                                          _4021 = _3759;
                                          _4022 = _3763;
                                          _4023 = _3767;
                                          _4024 = _4021 * 2.0f;
                                          _4025 = _4022 * 2.0f;
                                          _4026 = _4023 * 2.0f;
                                          _4035 = 1.0f;
                                          _4036 = _4020;
                                          _4037 = _3906;
                                          _4038 = _4021;
                                          _4039 = _4022;
                                          _4040 = _4023;
                                          _4041 = (sqrt(((_4025 * _4025) + (_4024 * _4024)) + (_4026 * _4026)) + -1.0f);
                                        }
                                      }
                                      if (_3824 > 0.0f) {
                                        _4044 = _time.x * _3847;
                                        _4048 = max(_3823, 0.0001f);
                                        _4066 = (_4041 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4044 * _3851) + _3825) + (_4048 * _4038)), (((_4044 * _3852) + _3826) + (_4048 * _4039)), (((_4044 * _3853) + _3830) + (_4048 * _4040))), 0.0f)).x) + -0.5f) * _3824));
                                      } else {
                                        _4066 = _4041;
                                      }
                                      if (_3908 && (_3839 > 0.0f)) {
                                        _4071 = atan(_3767 / _3759);
                                        _4074 = (_3759 < 0.0f);
                                        _4075 = (_3759 == 0.0f);
                                        _4076 = (_3767 >= 0.0f);
                                        _4077 = (_3767 < 0.0f);
                                        _4099 = (_4066 - (((_3839 * 0.5f) * _4037) * cos(((((_3902 * _3838) - _3907) + select((_4075 && _4076), 1.5707964f, select((_4075 && _4077), -1.5707964f, select((_4074 && _4077), (_4071 + -3.1415927f), select((_4074 && _4076), (_4071 + 3.1415927f), _4071))))) * max(((float)((uint)((uint)(_3834)))), 1.0f)) + _3841)));
                                      } else {
                                        _4099 = _4066;
                                      }
                                      if (_3909 && (_3858 > 0.0f)) {
                                        _4107 = max(_4099, ((_4035 * _3858) - _3902));
                                      } else {
                                        _4107 = _4099;
                                      }
                                      _4109 = max(_3821, 0.0001f);
                                      _4115 = saturate((((_3820 - (_4036 * _3846)) + _4107) + _4109) / (_4109 * 2.0f));  // [sem: expr_sat]
                                      _4120 = 1.0f - ((_4115 * _4115) * (3.0f - (_4115 * 2.0f)));
                                      if (!((_4120 >= 1.0f) || (((_3573 == 1) || (_3829 <= 0.0f)) || (_4120 <= 0.0f)))) {
                                        _4129 = _time.x * _3848;
                                        _4133 = max(_3828, 0.0001f);
                                        // [sem: expr_sat]
                                        _4157 = saturate(_4120 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4129 * _3851) + _3825) + (_4133 * _4038)), (((_4129 * _3852) + _3826) + (_4133 * _4039)), (((_4129 * _3853) + _3830) + (_4133 * _4040))), 0.0f)).x) * _3829) * saturate(1.0f - abs((_4120 * 2.0f) + -1.0f))));
                                      } else {
                                        _4157 = _4120;  // [sem: expr_sat]
                                      }
                                      _4162 = (((_3790 * _3819) * _4157) + _3732);
                                    } else {
                                      _4162 = _3732;
                                    }
                                  } else {
                                    _4162 = _3732;
                                  }
                                }
                              } else {
                                _4162 = _3732;
                              }
                            } else {
                              _4162 = _3732;
                            }
                          } else {
                            _4162 = _3732;
                          }
                        } else {
                          _4162 = _3732;
                        }
                        _4163 = (int)(_3733) + (int)(1);
                        if ((uint)_4163 < (uint)16) {
                          _3732 = _4162;
                          _3733 = _4163;
                          continue;
                        } else {
                          _4166 = _4162;
                        }
                      } else {
                        _4166 = _3732;
                      }
                      _4169 = saturate(_4166);  // [sem: _4166_sat]
                      break;
                    }
                  } else {
                    _4169 = 0.0f;  // [sem: _4166_sat]
                  }
                  _4172 = _680 + -50.0f;
                  _4173 = _678 - _viewPos.x;
                  _4174 = _4172 - _viewPos.z;
                  _4178 = sqrt((_4173 * _4173) + (_4174 * _4174));
                  _4183 = _cloudAltitude - (max(((_4178 * _4178) + -400000.0f), 0.0f) * 1e-06f);
                  _4190 = ((sqrt(((_4172 * _4172) + _1343) + _3595) - _earthRadius) - _4183) / _cloudThickness;
                  if (!((_4190 < 0.0f) || (_4190 > 1.0f))) {
                    _4214 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _4215 = _3575 - _4183;
                    _4231 = _3589 / _3592;
                    _4232 = _4231 * _3592;
                    _4234 = _4231 * _4214;
                    _4246 = saturate(max((_4178 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4250 = (4.0f - (_4246 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _4254 = _4232 * 4.355f;
                    _4271 = 1.0f - sqrt(saturate((1.0f - _4190) * 1.4285715f));
                    _4293 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3589 * _678) - (_4232 * _cloudScroll.x)), ((_4215 * _3589) - _4234), ((_3589 * _4172) - (_4232 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_4246 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4250 * _678) - (_4254 * _cloudScroll.x)), ((_4250 * _4215) - (_4234 * 4.355f)), ((_4250 * _4172) - (_4254 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_4190 * 4.0f) * 0.8f) + 0.2f);
                    _4300 = (saturate(((saturate(saturate(((_3569.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3592 * (_678 - _cloudScroll.x)), ((_4215 * _3592) - _4214), (_3592 * (_4172 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_4271 * 0.5f), ((_4271 * _4271) * _4271))) * saturate(_4190 * 10.0f)) - _4293) / (1.0f - _4293)) * _cloudAlpha);
                  } else {
                    _4300 = 0.0f;
                  }
                  if (_3713) {
                    _4310 = saturate(((_4178 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _4310 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_3727) {
                    _4314 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _4316 = 0.0f;
                    _4317 = 0;
                    while(true) {
                      if ((uint)_4317 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_4317 & 16) > (uint)15)) {
                          _4325 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[0].x;
                          _4326 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[1].x;
                          _4327 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[2].x;
                          _4329 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[0].y;
                          _4330 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[1].y;
                          _4331 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[2].y;
                          _4333 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[0].z;
                          _4334 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[1].z;
                          _4335 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[2].z;
                          _4337 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[0].w;
                          _4338 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[1].w;
                          _4339 = __3__37__0__0__g_cloudDensityVolumes[_4317]._relativeWorldToLocal[2].w;
                          _4343 = mad(_4333, _4172, mad(_4329, _3575, (_4325 * _678))) + _4337;
                          _4347 = mad(_4334, _4172, mad(_4330, _3575, (_4326 * _678))) + _4338;
                          _4351 = mad(_4335, _4172, mad(_4331, _3575, (_4327 * _678))) + _4339;
                          _4353 = abs(_4347);
                          _4359 = max((abs(_4343) + -0.5f), max((_4353 + -0.5f), (abs(_4351) + -0.5f)));
                          if (!(_4359 >= 0.0f)) {
                            _4363 = __3__37__0__0__g_cloudDensityVolumes[_4317]._shapeParameter.y;
                            _4366 = max((saturate(_4363) * 0.5f), 0.0001f);
                            _4369 = saturate((_4366 + _4359) / _4366);  // [sem: expr_sat]
                            _4374 = 1.0f - ((_4369 * _4369) * (3.0f - (_4369 * 2.0f)));
                            if (!(_4374 <= 0.0f)) {
                              if (!(_4314) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4343 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4347 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4351 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4317)) << 3))), 0))).x) > 0.5f)) {
                                _4403 = __3__37__0__0__g_cloudDensityVolumes[_4317]._shapeParameter.x;
                                _4404 = __3__37__0__0__g_cloudDensityVolumes[_4317]._shapeParameter.z;
                                _4405 = __3__37__0__0__g_cloudDensityVolumes[_4317]._shapeParameter.w;
                                _4407 = __3__37__0__0__g_cloudDensityVolumes[_4317]._macroNoiseParameter.x;
                                _4408 = __3__37__0__0__g_cloudDensityVolumes[_4317]._macroNoiseParameter.y;
                                _4409 = __3__37__0__0__g_cloudDensityVolumes[_4317]._macroNoiseParameter.z;
                                _4410 = __3__37__0__0__g_cloudDensityVolumes[_4317]._macroNoiseParameter.w;
                                _4412 = __3__37__0__0__g_cloudDensityVolumes[_4317]._detailNoiseParameter.x;
                                _4413 = __3__37__0__0__g_cloudDensityVolumes[_4317]._detailNoiseParameter.y;
                                _4414 = __3__37__0__0__g_cloudDensityVolumes[_4317]._detailNoiseParameter.z;
                                _4415 = __3__37__0__0__g_cloudDensityVolumes[_4317]._detailNoiseParameter.w;
                                _4417 = __3__37__0__0__g_cloudDensityVolumes[_4317]._modeParameter.x;
                                _4418 = __3__37__0__0__g_cloudDensityVolumes[_4317]._modeParameter.y;
                                _4420 = __3__37__0__0__g_cloudDensityVolumes[_4317]._vortexParameter.x;
                                _4421 = __3__37__0__0__g_cloudDensityVolumes[_4317]._vortexParameter.y;
                                _4422 = __3__37__0__0__g_cloudDensityVolumes[_4317]._vortexParameter.z;
                                _4423 = __3__37__0__0__g_cloudDensityVolumes[_4317]._vortexParameter.w;
                                _4425 = __3__37__0__0__g_cloudDensityVolumes[_4317]._spiralParameter.x;
                                _4426 = __3__37__0__0__g_cloudDensityVolumes[_4317]._spiralParameter.y;
                                _4427 = __3__37__0__0__g_cloudDensityVolumes[_4317]._spiralParameter.z;
                                _4428 = __3__37__0__0__g_cloudDensityVolumes[_4317]._spiralParameter.w;
                                _4430 = __3__37__0__0__g_cloudDensityVolumes[_4317]._animationParameter.x;
                                _4431 = __3__37__0__0__g_cloudDensityVolumes[_4317]._animationParameter.y;
                                _4432 = __3__37__0__0__g_cloudDensityVolumes[_4317]._animationParameter.z;
                                _4433 = __3__37__0__0__g_cloudDensityVolumes[_4317]._animationParameter.w;
                                _4435 = __3__37__0__0__g_cloudDensityVolumes[_4317]._flowParameter.x;
                                _4436 = __3__37__0__0__g_cloudDensityVolumes[_4317]._flowParameter.y;
                                _4437 = __3__37__0__0__g_cloudDensityVolumes[_4317]._flowParameter.z;
                                _4439 = __3__37__0__0__g_cloudDensityVolumes[_4317]._tornadoParameter.x;
                                _4440 = __3__37__0__0__g_cloudDensityVolumes[_4317]._tornadoParameter.y;
                                _4441 = __3__37__0__0__g_cloudDensityVolumes[_4317]._tornadoParameter.z;
                                _4442 = __3__37__0__0__g_cloudDensityVolumes[_4317]._tornadoParameter.w;
                                if (_4314) {
                                  _4486 = sqrt((_4351 * _4351) + (_4343 * _4343)) * 2.0f;
                                  _4490 = saturate(1.0f - (_4486 / max(_4421, 0.0001f)));  // [sem: expr_sat]
                                  _4491 = _time.x * _4433;
                                  _4492 = (_4417 == 1);
                                  _4493 = (_4417 == 2);
                                  if (_4492) {
                                    _4570 = exp2(log2(_4490) * max(_4428, 0.0001f));
                                    _4572 = max(_4427, 0.0001f);
                                    _4576 = _4347 / (((max(_4426, 0.0001f) - _4572) * _4570) + _4572);
                                    _4583 = (((_4490 * _4490) * _4420) * ((_4486 * _4422) + _4347)) - (_4490 * _4491);
                                    _4584 = sin(_4583);
                                    _4585 = cos(_4583);
                                    _4588 = (_4585 * _4343) - (_4584 * _4351);
                                    _4591 = (_4585 * _4351) + (_4584 * _4343);
                                    if (_4493) {
                                      _4593 = 0.0f;
                                      _4594 = 1.0f;
                                      _4595 = _4570;
                                      _4596 = _4490;
                                      _4597 = _4588;
                                      _4598 = _4576;
                                      _4599 = _4591;
                                      _4619 = _4594;
                                      _4620 = _4595;
                                      _4621 = _4596;
                                      _4622 = _4597;
                                      _4623 = _4598;
                                      _4624 = _4599;
                                      _4625 = max(_4593, ((_4353 * 2.0f) + -1.0f));
                                    } else {
                                      _4604 = _4570;
                                      _4605 = _4588;
                                      _4606 = _4576;
                                      _4607 = _4591;
                                      _4608 = _4605 * 2.0f;
                                      _4609 = _4606 * 2.0f;
                                      _4610 = _4607 * 2.0f;
                                      _4619 = 1.0f;
                                      _4620 = _4604;
                                      _4621 = _4490;
                                      _4622 = _4605;
                                      _4623 = _4606;
                                      _4624 = _4607;
                                      _4625 = (sqrt(((_4609 * _4609) + (_4608 * _4608)) + (_4610 * _4610)) + -1.0f);
                                    }
                                  } else {
                                    if (_4493) {
                                      _4497 = saturate(_4347 + 0.5f);  // [sem: expr_sat]
                                      _4503 = max(_4439, 0.0001f);
                                      _4506 = ((max(_4440, 0.0001f) - _4503) * exp2(log2(_4497) * max(_4441, 0.0001f))) + _4503;
                                      _4508 = atan(_4351 / _4343);
                                      _4511 = (_4343 < 0.0f);
                                      _4512 = (_4343 == 0.0f);
                                      _4513 = (_4351 >= 0.0f);
                                      _4514 = (_4351 < 0.0f);
                                      _4524 = max(((float)((uint)((uint)(_4418)))), 1.0f);
                                      _4525 = _4497 * _4422;
                                      _4536 = _4506 * _4415;
                                      _4538 = max((_4506 - _4536), 0.0f);
                                      _4539 = _4486 - _4538;
                                      _4540 = _4538 * (acos(min(max(cos(((((_4525 * -6.2831855f) - _4491) + select((_4512 && _4513), 1.5707964f, select((_4512 && _4514), -1.5707964f, select((_4511 && _4514), (_4508 + -3.1415927f), select((_4511 && _4513), (_4508 + 3.1415927f), _4508))))) * _4524) + _4425), -1.0f), 1.0f)) / _4524);
                                      _4545 = _4486 - _4506;
                                      _4554 = saturate(1.0f - (_4486 / _4506));  // [sem: expr_sat]
                                      _4557 = ((_4554 + _4525) * _4420) - _4491;
                                      _4558 = sin(_4557);
                                      _4559 = cos(_4557);
                                      _4593 = ((saturate(_4423) * (((-0.0f - _4545) - _4536) + sqrt((_4539 * _4539) + (_4540 * _4540)))) + _4545);
                                      _4594 = _4506;
                                      _4595 = 0.0f;
                                      _4596 = _4554;
                                      _4597 = ((_4559 * _4343) - (_4558 * _4351));
                                      _4598 = _4347;
                                      _4599 = ((_4559 * _4351) + (_4558 * _4343));
                                      _4619 = _4594;
                                      _4620 = _4595;
                                      _4621 = _4596;
                                      _4622 = _4597;
                                      _4623 = _4598;
                                      _4624 = _4599;
                                      _4625 = max(_4593, ((_4353 * 2.0f) + -1.0f));
                                    } else {
                                      _4604 = 0.0f;
                                      _4605 = _4343;
                                      _4606 = _4347;
                                      _4607 = _4351;
                                      _4608 = _4605 * 2.0f;
                                      _4609 = _4606 * 2.0f;
                                      _4610 = _4607 * 2.0f;
                                      _4619 = 1.0f;
                                      _4620 = _4604;
                                      _4621 = _4490;
                                      _4622 = _4605;
                                      _4623 = _4606;
                                      _4624 = _4607;
                                      _4625 = (sqrt(((_4609 * _4609) + (_4608 * _4608)) + (_4610 * _4610)) + -1.0f);
                                    }
                                  }
                                  if (_4408 > 0.0f) {
                                    _4628 = _time.x * _4431;
                                    _4632 = max(_4407, 0.0001f);
                                    _4650 = (_4625 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4628 * _4435) + _4409) + (_4632 * _4622)), (((_4628 * _4436) + _4410) + (_4632 * _4623)), (((_4628 * _4437) + _4414) + (_4632 * _4624))), 0.0f)).x) + -0.5f) * _4408));
                                  } else {
                                    _4650 = _4625;
                                  }
                                  if (_4492 && (_4423 > 0.0f)) {
                                    _4655 = atan(_4351 / _4343);
                                    _4658 = (_4343 < 0.0f);
                                    _4659 = (_4343 == 0.0f);
                                    _4660 = (_4351 >= 0.0f);
                                    _4661 = (_4351 < 0.0f);
                                    _4683 = (_4650 - (((_4423 * 0.5f) * _4621) * cos(((((_4486 * _4422) - _4491) + select((_4659 && _4660), 1.5707964f, select((_4659 && _4661), -1.5707964f, select((_4658 && _4661), (_4655 + -3.1415927f), select((_4658 && _4660), (_4655 + 3.1415927f), _4655))))) * max(((float)((uint)((uint)(_4418)))), 1.0f)) + _4425)));
                                  } else {
                                    _4683 = _4650;
                                  }
                                  if (_4493 && (_4442 > 0.0f)) {
                                    _4691 = max(_4683, ((_4619 * _4442) - _4486));
                                  } else {
                                    _4691 = _4683;
                                  }
                                  _4693 = max(_4405, 0.0001f);
                                  _4699 = saturate((((_4404 - (_4620 * _4430)) + _4691) + _4693) / (_4693 * 2.0f));  // [sem: expr_sat]
                                  _4704 = 1.0f - ((_4699 * _4699) * (3.0f - (_4699 * 2.0f)));
                                  if (!((_4704 >= 1.0f) || (((_3573 == 1) || (_4413 <= 0.0f)) || (_4704 <= 0.0f)))) {
                                    _4713 = _time.x * _4432;
                                    _4717 = max(_4412, 0.0001f);
                                    // [sem: expr_sat]
                                    _4741 = saturate(_4704 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4713 * _4435) + _4409) + (_4717 * _4622)), (((_4713 * _4436) + _4410) + (_4717 * _4623)), (((_4713 * _4437) + _4414) + (_4717 * _4624))), 0.0f)).x) * _4413) * saturate(1.0f - abs((_4704 * 2.0f) + -1.0f))));
                                  } else {
                                    _4741 = _4704;  // [sem: expr_sat]
                                  }
                                  _4746 = (((_4374 * _4403) * _4741) + _4316);
                                } else {
                                  _4448 = (max(_4408, 0.0f) * 0.5f) + (max(_4405, 0.0001f) - _4404);
                                  if (_4417 == 1) {
                                    _4470 = (((_4448 + 1.001f) + max(_4430, 0.0f)) + (max(_4423, 0.0f) * 0.5f));
                                    _4471 = (1.0f / max(max(_4426, _4427), 0.0001f));
                                  } else {
                                    if (_4417 == 2) {
                                      _4470 = ((_4448 + 0.001f) + max(max(_4439, _4440), 0.0001f));
                                      _4471 = 0.0f;
                                    } else {
                                      _4470 = (_4448 + 1.001f);
                                      _4471 = 1.0f;
                                    }
                                  }
                                  _4472 = _4470 * 0.5f;
                                  _4473 = _4471 * _4347;
                                  if (_4472 > 0.0f) {
                                    if (dot(float3(_4343, _4473, _4351), float3(_4343, _4473, _4351)) < (_4472 * _4472)) {
                                      _4486 = sqrt((_4351 * _4351) + (_4343 * _4343)) * 2.0f;
                                      _4490 = saturate(1.0f - (_4486 / max(_4421, 0.0001f)));  // [sem: expr_sat]
                                      _4491 = _time.x * _4433;
                                      _4492 = (_4417 == 1);
                                      _4493 = (_4417 == 2);
                                      if (_4492) {
                                        _4570 = exp2(log2(_4490) * max(_4428, 0.0001f));
                                        _4572 = max(_4427, 0.0001f);
                                        _4576 = _4347 / (((max(_4426, 0.0001f) - _4572) * _4570) + _4572);
                                        _4583 = (((_4490 * _4490) * _4420) * ((_4486 * _4422) + _4347)) - (_4490 * _4491);
                                        _4584 = sin(_4583);
                                        _4585 = cos(_4583);
                                        _4588 = (_4585 * _4343) - (_4584 * _4351);
                                        _4591 = (_4585 * _4351) + (_4584 * _4343);
                                        if (_4493) {
                                          _4593 = 0.0f;
                                          _4594 = 1.0f;
                                          _4595 = _4570;
                                          _4596 = _4490;
                                          _4597 = _4588;
                                          _4598 = _4576;
                                          _4599 = _4591;
                                          _4619 = _4594;
                                          _4620 = _4595;
                                          _4621 = _4596;
                                          _4622 = _4597;
                                          _4623 = _4598;
                                          _4624 = _4599;
                                          _4625 = max(_4593, ((_4353 * 2.0f) + -1.0f));
                                        } else {
                                          _4604 = _4570;
                                          _4605 = _4588;
                                          _4606 = _4576;
                                          _4607 = _4591;
                                          _4608 = _4605 * 2.0f;
                                          _4609 = _4606 * 2.0f;
                                          _4610 = _4607 * 2.0f;
                                          _4619 = 1.0f;
                                          _4620 = _4604;
                                          _4621 = _4490;
                                          _4622 = _4605;
                                          _4623 = _4606;
                                          _4624 = _4607;
                                          _4625 = (sqrt(((_4609 * _4609) + (_4608 * _4608)) + (_4610 * _4610)) + -1.0f);
                                        }
                                      } else {
                                        if (_4493) {
                                          _4497 = saturate(_4347 + 0.5f);  // [sem: expr_sat]
                                          _4503 = max(_4439, 0.0001f);
                                          _4506 = ((max(_4440, 0.0001f) - _4503) * exp2(log2(_4497) * max(_4441, 0.0001f))) + _4503;
                                          _4508 = atan(_4351 / _4343);
                                          _4511 = (_4343 < 0.0f);
                                          _4512 = (_4343 == 0.0f);
                                          _4513 = (_4351 >= 0.0f);
                                          _4514 = (_4351 < 0.0f);
                                          _4524 = max(((float)((uint)((uint)(_4418)))), 1.0f);
                                          _4525 = _4497 * _4422;
                                          _4536 = _4506 * _4415;
                                          _4538 = max((_4506 - _4536), 0.0f);
                                          _4539 = _4486 - _4538;
                                          _4540 = _4538 * (acos(min(max(cos(((((_4525 * -6.2831855f) - _4491) + select((_4512 && _4513), 1.5707964f, select((_4512 && _4514), -1.5707964f, select((_4511 && _4514), (_4508 + -3.1415927f), select((_4511 && _4513), (_4508 + 3.1415927f), _4508))))) * _4524) + _4425), -1.0f), 1.0f)) / _4524);
                                          _4545 = _4486 - _4506;
                                          _4554 = saturate(1.0f - (_4486 / _4506));  // [sem: expr_sat]
                                          _4557 = ((_4554 + _4525) * _4420) - _4491;
                                          _4558 = sin(_4557);
                                          _4559 = cos(_4557);
                                          _4593 = ((saturate(_4423) * (((-0.0f - _4545) - _4536) + sqrt((_4539 * _4539) + (_4540 * _4540)))) + _4545);
                                          _4594 = _4506;
                                          _4595 = 0.0f;
                                          _4596 = _4554;
                                          _4597 = ((_4559 * _4343) - (_4558 * _4351));
                                          _4598 = _4347;
                                          _4599 = ((_4559 * _4351) + (_4558 * _4343));
                                          _4619 = _4594;
                                          _4620 = _4595;
                                          _4621 = _4596;
                                          _4622 = _4597;
                                          _4623 = _4598;
                                          _4624 = _4599;
                                          _4625 = max(_4593, ((_4353 * 2.0f) + -1.0f));
                                        } else {
                                          _4604 = 0.0f;
                                          _4605 = _4343;
                                          _4606 = _4347;
                                          _4607 = _4351;
                                          _4608 = _4605 * 2.0f;
                                          _4609 = _4606 * 2.0f;
                                          _4610 = _4607 * 2.0f;
                                          _4619 = 1.0f;
                                          _4620 = _4604;
                                          _4621 = _4490;
                                          _4622 = _4605;
                                          _4623 = _4606;
                                          _4624 = _4607;
                                          _4625 = (sqrt(((_4609 * _4609) + (_4608 * _4608)) + (_4610 * _4610)) + -1.0f);
                                        }
                                      }
                                      if (_4408 > 0.0f) {
                                        _4628 = _time.x * _4431;
                                        _4632 = max(_4407, 0.0001f);
                                        _4650 = (_4625 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4628 * _4435) + _4409) + (_4632 * _4622)), (((_4628 * _4436) + _4410) + (_4632 * _4623)), (((_4628 * _4437) + _4414) + (_4632 * _4624))), 0.0f)).x) + -0.5f) * _4408));
                                      } else {
                                        _4650 = _4625;
                                      }
                                      if (_4492 && (_4423 > 0.0f)) {
                                        _4655 = atan(_4351 / _4343);
                                        _4658 = (_4343 < 0.0f);
                                        _4659 = (_4343 == 0.0f);
                                        _4660 = (_4351 >= 0.0f);
                                        _4661 = (_4351 < 0.0f);
                                        _4683 = (_4650 - (((_4423 * 0.5f) * _4621) * cos(((((_4486 * _4422) - _4491) + select((_4659 && _4660), 1.5707964f, select((_4659 && _4661), -1.5707964f, select((_4658 && _4661), (_4655 + -3.1415927f), select((_4658 && _4660), (_4655 + 3.1415927f), _4655))))) * max(((float)((uint)((uint)(_4418)))), 1.0f)) + _4425)));
                                      } else {
                                        _4683 = _4650;
                                      }
                                      if (_4493 && (_4442 > 0.0f)) {
                                        _4691 = max(_4683, ((_4619 * _4442) - _4486));
                                      } else {
                                        _4691 = _4683;
                                      }
                                      _4693 = max(_4405, 0.0001f);
                                      _4699 = saturate((((_4404 - (_4620 * _4430)) + _4691) + _4693) / (_4693 * 2.0f));  // [sem: expr_sat]
                                      _4704 = 1.0f - ((_4699 * _4699) * (3.0f - (_4699 * 2.0f)));
                                      if (!((_4704 >= 1.0f) || (((_3573 == 1) || (_4413 <= 0.0f)) || (_4704 <= 0.0f)))) {
                                        _4713 = _time.x * _4432;
                                        _4717 = max(_4412, 0.0001f);
                                        // [sem: expr_sat]
                                        _4741 = saturate(_4704 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4713 * _4435) + _4409) + (_4717 * _4622)), (((_4713 * _4436) + _4410) + (_4717 * _4623)), (((_4713 * _4437) + _4414) + (_4717 * _4624))), 0.0f)).x) * _4413) * saturate(1.0f - abs((_4704 * 2.0f) + -1.0f))));
                                      } else {
                                        _4741 = _4704;  // [sem: expr_sat]
                                      }
                                      _4746 = (((_4374 * _4403) * _4741) + _4316);
                                    } else {
                                      _4746 = _4316;
                                    }
                                  } else {
                                    _4746 = _4316;
                                  }
                                }
                              } else {
                                _4746 = _4316;
                              }
                            } else {
                              _4746 = _4316;
                            }
                          } else {
                            _4746 = _4316;
                          }
                        } else {
                          _4746 = _4316;
                        }
                        _4747 = (int)(_4317) + (int)(1);
                        if ((uint)_4747 < (uint)16) {
                          _4316 = _4746;
                          _4317 = _4747;
                          continue;
                        } else {
                          _4750 = _4746;
                        }
                      } else {
                        _4750 = _4316;
                      }
                      _4753 = saturate(_4750);  // [sem: _4750_sat]
                      break;
                    }
                  } else {
                    _4753 = 0.0f;  // [sem: _4750_sat]
                  }
                  _4760 = max(_2503, (_distanceScale * _3539));
                  _4761 = ((_distanceScale * 20.0f) * (saturate(_4753 + (_4310 * _4300)) + saturate(_4169 + (_3723 * _3711))));
                  break;
                }
              } else {
                _2524 = 0.0f;
                _2525 = 0.0f;
                _2526 = 0;
                while(true) {
                  if ((uint)_2526 < (uint)_886) {
                    if (!((((int)((uint)(1) << _2526)) & _709) == 0)) {
                      _2535 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[0].x;
                      _2536 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[1].x;
                      _2537 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[2].x;
                      _2539 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[0].y;
                      _2540 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[1].y;
                      _2541 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[2].y;
                      _2543 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[0].z;
                      _2544 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[1].z;
                      _2545 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[2].z;
                      _2547 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[0].w;
                      _2548 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[1].w;
                      _2549 = __3__37__0__0__g_cloudDensityVolumes[_2526]._relativeWorldToLocal[2].w;
                      _2553 = mad(_2543, _680, mad(_2539, _679, (_2535 * _678))) + _2547;
                      _2557 = mad(_2544, _680, mad(_2540, _679, (_2536 * _678))) + _2548;
                      _2561 = mad(_2545, _680, mad(_2541, _679, (_2537 * _678))) + _2549;
                      if (!(((abs(_2553) >= 0.5f) || (abs(_2557) >= 0.5f)) || (abs(_2561) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _2585 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2553 + 0.5f), 0.03125f), 0.96875f), min(max((_2557 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2561 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2526))))) * 0.0625f)), 0.0f);
                        _2591 = max(_2524, _2585.x);
                        _2592 = max(_2525, _2585.y);
                      } else {
                        _2591 = _2524;
                        _2592 = _2525;
                      }
                    } else {
                      _2591 = _2524;
                      _2592 = _2525;
                    }
                    _2593 = (int)(_2526) + (int)(1);
                    if ((uint)_2593 < (uint)16) {
                      _2524 = _2591;
                      _2525 = _2592;
                      _2526 = _2593;
                      continue;
                    } else {
                      _2596 = _2591;
                      _2597 = _2592;
                    }
                  } else {
                    _2596 = _2524;
                    _2597 = _2525;
                  }
                  _2606 = max(_2484, 1e-20f);
                  _4760 = max(_2503, ((log2(max((1.0f - _2596), 0.0019607844f)) * -1.3862944f) / _2606));
                  _4761 = ((log2(max((1.0f - _2597), 0.0019607844f)) * -1.3862944f) / _2606);
                  break;
                }
              }
            } else {
              _4760 = _2503;
              _4761 = _2507;
            }
          }
          _4762 = dot(float3(_1349, _1350, _1351), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _4766 = min(max(_1470, 16.0f), (_atmosphereThickness + -16.0f));
          _4774 = max(_4766, 0.0f);
          _4783 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _4774) * _4774)) / (_earthRadius + _4774);
          if (_4762 > _4783) {
            _4806 = ((exp2(log2(saturate((_4762 - _4783) / (1.0f - _4783))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _4806 = ((exp2(log2(saturate((_4783 - _4762) / (_4783 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _4808 = (exp2(log2(saturate((_4766 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _4811 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4808, _4806), 0.0f);
          _4814 = dot(float3(_1349, _1350, _1351), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_4814 > _4783) {
            _4837 = ((exp2(log2(saturate((_4814 - _4783) / (1.0f - _4783))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _4837 = ((exp2(log2(saturate((_4783 - _4814) / (_4783 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _4838 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4808, _4837), 0.0f);
          _4848 = (_2427 > 0.0f);
          if (_4848) {
            _4850 = 1.0f - _2427;
            _4861 = (((_volumeFogScatterColor.x + -1.0f) * _4850) + _2423);
            _4862 = (((_volumeFogScatterColor.y + -1.0f) * _4850) + _2424);
            _4863 = (((_volumeFogScatterColor.z + -1.0f) * _4850) + _2425);
          } else {
            _4861 = (_volumeFogScatterColor.x * _2423);
            _4862 = (_volumeFogScatterColor.y * _2424);
            _4863 = (_volumeFogScatterColor.z * _2425);
          }
          _4864 = _2111 * saturate((1.0f - saturate(_671 / _283)) * 10.0f);
          if (_4864 > 1e-06f) {
            _4870 = max(_4864, 1e-06f);
            _4875 = ((_4864 * _2108) / _4870);
            _4876 = ((_4864 * _2109) / _4870);
            _4877 = ((_4864 * _2110) / _4870);
          } else {
            _4875 = 1.0f;
            _4876 = 1.0f;
            _4877 = 1.0f;
          }
          if (_4848) {
            _4879 = 1.0f - _2427;
            _4890 = (((_4875 + -1.0f) * _4879) + _2423);
            _4891 = (((_4876 + -1.0f) * _4879) + _2424);
            _4892 = (((_4877 + -1.0f) * _4879) + _2425);
          } else {
            _4890 = _4875;
            _4891 = _4876;
            _4892 = _4877;
          }
          _4897 = _674 * 0.5f;
          _4902 = ((_1480 + _641) * _4897) + _645;
          _4903 = ((_1481 + _640) * _4897) + _644;
          _4904 = ((_4864 + _639) * _4897) + _643;
          _4905 = ((_2434 + _638) * _4897) + _642;
          _4906 = _4905 + _4904;
          _4907 = _4811.x + _4902;
          _4914 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _4917 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _4919 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _4926 = _mieAerosolDensity * 2e-05f;
          _4927 = _4926 * (_mieAerosolAbsorption + 1.0f);
          _4928 = _4927 * (_4811.y + _4903);
          _4937 = _cloudScatteringCoefficient / _distanceScale;
          _4938 = _4937 * (_4760 + _4906);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _4939 = (_4914 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _4940 = _4939 * _4907;
          _4941 = _4938 + _4928;
          _4943 = (_4917 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _4944 = _4943 * _4907;
          _4946 = (_4919 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _4947 = _4946 * _4907;
          _4952 = exp2((_4940 + _4941) * -1.442695f);
          _4953 = exp2((_4944 + _4941) * -1.442695f);
          _4954 = exp2((_4947 + _4941) * -1.442695f);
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
          float _cloudRedFactor = CloudReddeningFactor(_4938, _dawnDuskFactor, true);
          _4952 *= 1.f;               // R unchanged
          _4953 *= _cloudRedFactor;   // G attenuated
          _4954 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _4967 = ((_4953 * 0.33951f) + (_4952 * 0.61312f)) + (_4954 * 0.04737f);
          _4968 = ((_4953 * 0.91636f) + (_4952 * 0.0702f)) + (_4954 * 0.01345f);
          _4969 = ((_4953 * 0.10958f) + (_4952 * 0.02062f)) + (_4954 * 0.8698f);
          _4970 = _4967 * _1481;
          _4971 = _4968 * _1481;
          _4972 = _4969 * _1481;
          _4973 = _4937 * _distanceScale;
          _4980 = exp2(log2(1.0f - exp2((_4973 * -14.42695f) * _4864)) * 1.25f);
          _4984 = 1.0f - exp2((_4973 * -288.539f) * _2434);
          _4987 = _1480 * 1.9607843e-07f;
          _4988 = (_210 * 0.059683103f) * _4987;
          _4996 = _miePhaseConst * _miePhaseConst;
          _5002 = _4996 + 1.0f;
          _5009 = (((1.0f - _4996) * 3.0f) / ((_4996 + 2.0f) * 2.0f)) * 0.07957747f;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the boosted phase for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG (_5183)
          //              keeps the vanilla _5002/_5009. When Dawn/Dusk Improvements is Off (or the
          //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
          //              it mirrors.
          // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_5183) still uses vanilla _5002/_5009
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _4996b = _boostedMieG * _boostedMieG;
            float _5002b = _4996b + 1.0f;
            float _5009b = (((1.0f - _4996b) * 3.0f) / ((_4996b + 2.0f) * 2.0f)) * 0.07957746833562851f;
            _5015 = (_5009b * _4926) * (_210 / exp2(log2(_5002b - (_boostedMieG * _212)) * 1.5f));
          } else {
            _5015 = (_5009 * _4926) * (_210 / exp2(log2(_5002 - (_miePhaseConst * _212)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _5022 = _4864 * 64.0f;
          _5024 = _4980 * (_5022 * _220);
          _5031 = (_2434 * 2.0f) * _238;
          _5034 = ((_5031 * _4861) * _4967) * _4984;
          _5037 = ((_5031 * _4862) * _4968) * _4984;
          _5040 = ((_5031 * _4863) * _4969) * _4984;
          _5070 = (_4937 * (_4761 + _4906)) + (_4927 * _4903);
          _5079 = exp2(((_4939 * _4902) + _5070) * -1.442695f);
          _5080 = exp2(((_4943 * _4902) + _5070) * -1.442695f);
          _5081 = exp2(((_4946 * _4902) + _5070) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5081 = CloudReddeningFactor((_4906 * (_4761 + _4937)), _dawnDuskFactor, true);
          _5080 *= _rndx_cloud_red_2_5081;
          _5081 *= _rndx_cloud_red_2_5081;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5100 = _1481 * _4926;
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
          //              triple (_4952/_4953/_4954) with the sun phase carrier _4988, and it takes
          //              the same spectral conversion. The volume-fog, cloud-density and Mie terms
          //              standing beside it carry artist colour and keep the vanilla matrix. 2.04.00
          //              gives the cloud and fog in-scatter per-channel weights (_4875.._4877,
          //              _4890.._4892); they stay inside the SKY_VAN_DOT factor as the native has them.
          _5118 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(0, _5079, _5080, _5081, _4914, _4917, _4919, _4987) + SKY_VAN_DOT(0, _5079, _5080, _5081) * ((_mieScatterColor.x * _5100) + (_4937 * ((_4890 * _2434) + (_4875 * _4864)))))
            : (((_mieScatterColor.x * _5100) + (_4914 * _4987)) + (_4937 * ((_4890 * _2434) + (_4875 * _4864)))) * (((_5080 * 0.33951f) + (_5079 * 0.61312f)) + (_5081 * 0.04737f));
          _5123 = SKY_SCATTERING
            ? ((((((_5034 + ((_5024 * _4875) * _4967)) * _4937) + SKY_RAY_INSCATTER(0, _4952, _4953, _4954, _4914, _4917, _4919, _4988)) + ((_5015 * _4970) * _mieScatterColor.x)) + (_5118 * _1456)) * _674)
            : (((((_5034 + ((_5024 * _4875) * _4967)) * _4937) + ((_4914 * _4988) * _4967)) + ((_5015 * _4970) * _mieScatterColor.x)) + (_5118 * _1456)) * _674;
          _5126 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(1, _5079, _5080, _5081, _4914, _4917, _4919, _4987) + SKY_VAN_DOT(1, _5079, _5080, _5081) * ((_mieScatterColor.y * _5100) + (_4937 * ((_4891 * _2434) + (_4876 * _4864)))))
            : (((_mieScatterColor.y * _5100) + (_4917 * _4987)) + (_4937 * ((_4891 * _2434) + (_4876 * _4864)))) * (((_5080 * 0.91636f) + (_5079 * 0.0702f)) + (_5081 * 0.01345f));
          _5131 = SKY_SCATTERING
            ? ((((((_5037 + ((_5024 * _4876) * _4968)) * _4937) + SKY_RAY_INSCATTER(1, _4952, _4953, _4954, _4914, _4917, _4919, _4988)) + ((_5015 * _4971) * _mieScatterColor.y)) + (_5126 * _1457)) * _674)
            : (((((_5037 + ((_5024 * _4876) * _4968)) * _4937) + ((_4917 * _4988) * _4968)) + ((_5015 * _4971) * _mieScatterColor.y)) + (_5126 * _1457)) * _674;
          _5134 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(2, _5079, _5080, _5081, _4914, _4917, _4919, _4987) + SKY_VAN_DOT(2, _5079, _5080, _5081) * ((_mieScatterColor.z * _5100) + (_4937 * ((_4892 * _2434) + (_4877 * _4864)))))
            : (((_mieScatterColor.z * _5100) + (_4919 * _4987)) + (_4937 * ((_4892 * _2434) + (_4877 * _4864)))) * (((_5080 * 0.10958f) + (_5079 * 0.02062f)) + (_5081 * 0.8698f));
          _5139 = SKY_SCATTERING
            ? ((((((_5040 + ((_5024 * _4877) * _4969)) * _4937) + SKY_RAY_INSCATTER(2, _4952, _4953, _4954, _4914, _4917, _4919, _4988)) + ((_5015 * _4972) * _mieScatterColor.z)) + (_5134 * _1458)) * _674)
            : (((((_5040 + ((_5024 * _4877) * _4969)) * _4937) + ((_4919 * _4988) * _4969)) + ((_5015 * _4972) * _mieScatterColor.z)) + (_5134 * _1458)) * _674;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _5140 = _4838.x + _4902;
          _5142 = _4927 * (_4838.y + _4903);
          _5143 = _4939 * _5140;
          _5144 = _4938 + _5142;
          _5146 = _4943 * _5140;
          _5148 = _4946 * _5140;
          _5153 = exp2((_5143 + _5144) * -1.442695f);
          _5154 = exp2((_5146 + _5144) * -1.442695f);
          _5155 = exp2((_5148 + _5144) * -1.442695f);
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
          float _cloudRedFactor3 = CloudReddeningFactor(_4938, _dawnDuskFactor, true);
          _5153 *= 1.f;                // R unchanged
          _5154 *= _cloudRedFactor3;   // G attenuated
          _5155 *= _cloudRedFactor3;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5172 = (_264 * 0.059683103f) * _4987;
          _5183 = (_5100 * _5009) * (_264 / exp2(log2(_5002 - (_miePhaseConst * _265)) * 1.5f));
          _5188 = _4980 * (_5022 * _272);
          _5194 = _4984 * ((_280 * 2.0f) * _2434);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second offscreen in-scatter cluster's Rayleigh radiance with
          //              the spectral matrix instead of the vanilla RGB matrix, on the same rule as
          //              the cluster above: Rayleigh radiance takes the spectral conversion, the
          //              Mie artist-colour term stays on SKY_VAN_DOT, and beta is the native packed
          //              value in both branches. Each disabled branch is the complete native RGB expression.
          _5210 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(0, _5153, _5154, _5155, _4914, _4917, _4919, _5172) + SKY_VAN_DOT(0, _5153, _5154, _5155) * ((_4937 * ((_5188 * _4875) + (_5194 * _2423))) + (_5183 * _mieScatterColor.x)) + (_5118 * _1459)) * _674) + _651)
            : ((((((_4914 * _5172) + (_4937 * ((_5188 * _4875) + (_5194 * _2423)))) + (_5183 * _mieScatterColor.x)) * (((_5154 * 0.33951f) + (_5153 * 0.61312f)) + (_5155 * 0.04737f))) + (_5118 * _1459)) * _674) + _651;
          _5217 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(1, _5153, _5154, _5155, _4914, _4917, _4919, _5172) + SKY_VAN_DOT(1, _5153, _5154, _5155) * ((_4937 * ((_5188 * _4876) + (_5194 * _2424))) + (_5183 * _mieScatterColor.y)) + (_5126 * _1460)) * _674) + _650)
            : ((((((_4917 * _5172) + (_4937 * ((_5188 * _4876) + (_5194 * _2424)))) + (_5183 * _mieScatterColor.y)) * (((_5154 * 0.91636f) + (_5153 * 0.0702f)) + (_5155 * 0.01345f))) + (_5126 * _1460)) * _674) + _650;
          _5224 = SKY_SCATTERING
            ? (((SKY_RAY_INSCATTER(2, _5153, _5154, _5155, _4914, _4917, _4919, _5172) + SKY_VAN_DOT(2, _5153, _5154, _5155) * ((_4937 * ((_5188 * _4877) + (_5194 * _2425))) + (_5183 * _mieScatterColor.z)) + (_5134 * _1461)) * _674) + _649)
            : ((((((_4937 * ((_5188 * _4877) + (_5194 * _2425))) + (_4919 * _5172)) + (_5183 * _mieScatterColor.z)) * (((_5154 * 0.10958f) + (_5153 * 0.02062f)) + (_5155 * 0.8698f))) + (_5134 * _1461)) * _674) + _649;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_4864 > 0.001f) {
            _5228 = _cloudPhaseConstFront * 0.5f;
            _5229 = _5228 * _5228;
            _5242 = (((1.0f - _5229) * 3.0f) / ((_5229 + 2.0f) * 2.0f)) * 0.07957747f;
            _5243 = (_210 / exp2(log2((1.0f - (_cloudPhaseConstFront * _200)) + _5229) * 1.5f)) * _5242;
            _5246 = _4937 * ((_4760 * 0.2f) + _4906);
            _5247 = _5246 + _4928;
            _5254 = exp2((_4940 + _5247) * -1.442695f);
            _5255 = exp2((_4944 + _5247) * -1.442695f);
            _5256 = exp2((_4947 + _5247) * -1.442695f);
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
            float _cloudRedFactor4 = CloudReddeningFactor(_5246, _dawnDuskFactor, true);
            _5254 *= 1.f;                // R unchanged
            _5255 *= _cloudRedFactor4;   // G attenuated
            _5256 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5273 = (_674 * 51.2f) * _4864;
            _5275 = _4980 * _4937;
            _5276 = _5275 * (_4875 * _5273);
            _5280 = _5275 * (_4876 * _5273);
            _5284 = _5275 * (_4877 * _5273);
            _5297 = (_264 / exp2(log2((1.0f - (_cloudPhaseConstFront * _262)) + _5229) * 1.5f)) * _5242;
            _5298 = _5246 + _5142;
            _5305 = exp2((_5143 + _5298) * -1.442695f);
            _5306 = exp2((_5146 + _5298) * -1.442695f);
            _5307 = exp2((_5148 + _5298) * -1.442695f);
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
            float _cloudRedFactor5 = CloudReddeningFactor(_5246, _dawnDuskFactor, true);
            _5305 *= 1.f;                // R unchanged
            _5306 *= _cloudRedFactor5;   // G attenuated
            _5307 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5333 = (((_5276 * _5243) * (((_5255 * 0.33951f) + (_5254 * 0.61312f)) + (_5256 * 0.04737f))) + _5123);
            _5334 = (((_5280 * _5243) * (((_5255 * 0.91636f) + (_5254 * 0.0702f)) + (_5256 * 0.01345f))) + _5131);
            _5335 = (((_5284 * _5243) * (((_5255 * 0.10958f) + (_5254 * 0.02062f)) + (_5256 * 0.8698f))) + _5139);
            _5336 = (((_5276 * _5297) * (((_5306 * 0.33951f) + (_5305 * 0.61312f)) + (_5307 * 0.04737f))) + _5210);
            _5337 = (((_5280 * _5297) * (((_5306 * 0.91636f) + (_5305 * 0.0702f)) + (_5307 * 0.01345f))) + _5217);
            _5338 = (((_5284 * _5297) * (((_5306 * 0.10958f) + (_5305 * 0.02062f)) + (_5307 * 0.8698f))) + _5224);
          } else {
            _5333 = _5123;
            _5334 = _5131;
            _5335 = _5139;
            _5336 = _5210;
            _5337 = _5217;
            _5338 = _5224;
          }
          _5339 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1313)))) * 0.33f)))) + _123) * _195;
          _5352 = _667;
          _5353 = select(_1308, _1310, 0);
          _5354 = _1313;
          _5355 = _5336;
          _5356 = _5337;
          _5357 = _5338;
          _5358 = (((((_5034 + (_4970 * _4926)) * _674) * (_precomputedAmbients[48].x)) + _648) + (_5333 * _5339));
          _5359 = (((((_5037 + (_4971 * _4926)) * _674) * (_precomputedAmbients[48].y)) + _647) + (_5334 * _5339));
          _5360 = (((((_5040 + (_4972 * _4926)) * _674) * (_precomputedAmbients[48].z)) + _646) + (_5335 * _5339));
          _5361 = _4902;
          _5362 = _4903;
          _5363 = _4904;
          _5364 = _4905;
          _5365 = _1480;
          _5366 = _1481;
          _5367 = _4864;
          _5368 = _2434;
          _5369 = ((int)(uint)(_1329));
          _5370 = ((int)(uint)((int)(exp2((_4906 * -1.442695f) * _4937) < 0.001f)));
        }
        _5371 = (uint)((uint)(_5354)) + (uint)(1);
        if ((((uint)_5371 < (uint)64) && (_5369 != 0)) && (_5370 == 0)) {
          _637 = _5369;
          _638 = _5368;
          _639 = _5367;
          _640 = _5366;
          _641 = _5365;
          _642 = _5364;
          _643 = _5363;
          _644 = _5362;
          _645 = _5361;
          _646 = _5360;
          _647 = _5359;
          _648 = _5358;
          _649 = _5357;
          _650 = _5356;
          _651 = _5355;
          _652 = _5371;
          _653 = _5353;
          _654 = _5352;
          continue;
        }
        _5379 = select((_5370 != 0), 1e+06f, _5363);
        _5384 = _cloudCirrusAltitude + _earthRadius;
        _5388 = _150 - ((_147 - (_5384 * _5384)) * _151);
        if (!(_5388 < 0.0f)) {
          _5396 = ((sqrt(_5388) - _146) / (_144 * 2.0f));
        } else {
          _5396 = -1.0f;
        }
        _5400 = _150 - ((_147 - (_earthRadius * _earthRadius)) * _151);
        if (!(_5400 < 0.0f)) {
          _5408 = ((sqrt(_5400) - _146) / (_144 * 2.0f));
        } else {
          _5408 = -1.0f;
        }
        if ((_5396 >= 0.0f) && (_5408 <= 0.0f)) {
          _5414 = _cloudCirrusScale * 5e-05f;
          _5415 = _5396 * _110;
          _5417 = _5396 * _112;
          _5418 = _5415 + _viewPos.x;
          _5419 = (_5396 * _111) + _viewPos.y;
          _5420 = _5417 + _viewPos.z;
          _5428 = (_5418 * _5414) - (_cloudScroll.y * 0.0003f);
          _5429 = (_5420 * _5414) - (_cloudScroll.x * 0.0003f);
          // [sem: _3__36__0__0__g_texCirrus_SampleBias]
          _5433 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5428, _5429), -1.0f, int2(0, 0));
          _40[0] = _5433.x;
          _40[1] = _5433.y;
          _40[2] = _5433.z;
          _40[3] = _5433.w;
          _5445 = max(0.01f, ((3.0f - _cloudCirrusDensity) * 20000.0f));
          _5449 = sqrt((_5415 * _5415) + (_5417 * _5417));
          if (!(_5449 > _5445)) {
            _5457 = (1.0f - cos((1.5707964f / _5445) * _5449));
          } else {
            _5457 = 1.0f;
          }
          _5458 = _5457 * _cloudCirrusDensity;
          _40[0] = ((_5433.x * _cloudCirrusWeightR) * _5458);
          _40[1] = ((_5458 * _5433.y) * _cloudCirrusWeightG);
          _40[2] = ((_5458 * _5433.z) * _cloudCirrusWeightB);
          _5487 = ((((sin(mad(_5429, -0.6f, (_5428 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5429, 0.8f, (_5428 * 0.6f)) * 3.03f)) + ((sin(_5428 * 1.5f) * 0.5f) * sin(_5429 * 1.5f))) * 1.6000001f) + 1.5f;
          _5490 = (int)(min(max(_5487, 0.0f), 2.0f));
          _5499 = _40[min((uint)(_5490), 3u)];
          _5502 = (((_40[min((uint)(((int)((int)(_5490) + (int)(1)) % (int)(3))), 3u)]) - _5499) * saturate(_5487 - ((float)((int)(_5490))))) + _5499;
          _5503 = _5419 + _earthRadius;
          _5504 = _5418 * _5418;
          _5506 = _5420 * _5420;
          _5507 = _5506 + _5504;
          _5509 = sqrt(_5507 + (_5503 * _5503));
          _5510 = _5418 / _5509;
          _5511 = _5503 / _5509;
          _5512 = _5420 / _5509;
          _5513 = _5509 - _earthRadius;
          if (_5513 > 0.0f) {
            _5516 = dot(float3(_5510, _5511, _5512), float3(_110, _111, _112));
            _5526 = min(max(_5513, 16.0f), (_atmosphereThickness + -16.0f));
            _5534 = max(_5526, 0.0f);
            _5541 = (-0.0f - sqrt((_5534 + (_earthRadius * 2.0f)) * _5534)) / (_5534 + _earthRadius);
            _5542 = (_5516 > _5541);
            if (_5542) {
              _5564 = ((exp2(log2(saturate((_5516 - _5541) / (1.0f - _5541))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5564 = ((exp2(log2(saturate((_5541 - _5516) / (_5541 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _5566 = (exp2(log2(saturate((_5526 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _5574 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5566, _5564, ((1.0f - exp2(-1.1541561f - (dot(float3(_5510, _5511, _5512), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            if (_5542) {
              _5604 = ((exp2(log2(saturate((_5516 - _5541) / (1.0f - _5541))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5604 = ((exp2(log2(saturate((_5541 - _5516) / (_5541 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _5610 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5566, _5604, ((1.0f - exp2(-1.1541561f - (dot(float3(_5510, _5511, _5512), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _5618 = _5574.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5619 = _5574.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5620 = _5574.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5621 = (_5610.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5622 = (_5610.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5623 = (_5610.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _5618 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5619 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5620 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5621 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5622 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5623 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _5632 = max(_5513, 0.01f);
          _5633 = -0.0f - _5632;
          _5642 = exp2((_5633 / _rayleighScaledHeight) * 1.442695f);
          _5643 = exp2((_5633 / _mieScaledHeight) * 1.442695f);
          _5647 = _5418 - _viewPos.x;
          _5648 = _5420 - _viewPos.z;
          _5651 = (_5647 * _5647) + (_5648 * _5648);
          _5652 = sqrt(_5651);
          _5658 = max(((_5652 * _5652) + -400000.0f), 0.0f) * 1e-06f;
          _5659 = _cloudAltitude - _5658;
          _5662 = _cloudDetailScale * 0.004f;
          _5665 = _cloudBaseScale * 0.0004f;
          _5668 = _5419 + _earthRadius;
          _5675 = (((-0.0f - _earthRadius) - _5659) + sqrt(_5507 + (_5668 * _5668))) / _cloudThickness;
          if (!((_5675 < 0.0f) || (_5675 > 1.0f))) {
            _5698 = (((_cloudFlow * 0.001f) * _cloudScrollMultiplier) * _time.x) + _cloudSeed;
            _5699 = _5419 - _5659;
            _5713 = _5662 / _5665;
            _5714 = _5713 * _5665;
            _5716 = _5713 * _5698;
            _5732 = (4.0f - (saturate(max((_5652 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _5736 = _5714 * 4.355f;
            _5753 = 1.0f - sqrt(saturate((1.0f - _5675) * 1.4285715f));
            _5771 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5662 * _5418) - (_5714 * _cloudScroll.x)), ((_5699 * _5662) - _5716), ((_5662 * _5420) - (_5714 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5732 * _5418) - (_5736 * _cloudScroll.x)), ((_5732 * _5699) - (_5716 * 4.355f)), ((_5732 * _5420) - (_5736 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_5675 * 4.0f) * 0.8f) + 0.2f);
            _5778 = (saturate(((saturate(saturate(((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5665 * (_5418 - _cloudScroll.x)), ((_5665 * _5699) - _5698), (_5665 * (_5420 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5753 * 0.5f), ((_5753 * _5753) * _5753))) * saturate(_5675 * 10.0f)) - _5771) / (1.0f - _5771)) * _cloudAlpha);
          } else {
            _5778 = 0.0f;
          }
          if (_cloudFadeRange > 1e-05f) {
            _5790 = saturate((((1.0f - _cloudNear) * _5652) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _5790 = 1.0f;  // [sem: expr_sat]
          }
          _5795 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
          if (!((_494 == 0) || (_5795 == 0))) {
            _5802 = ((_cloudDensityVolumeInfo.y & 32) != 0);
            _5804 = 0.0f;
            _5805 = 0;
            while(true) {
              if ((uint)_5805 < (uint)_5795) {
                if (!((((int)((uint)(1) << _5805)) & _494) == 0)) {
                  _5814 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[0].x;
                  _5815 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[1].x;
                  _5816 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[2].x;
                  _5818 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[0].y;
                  _5819 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[1].y;
                  _5820 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[2].y;
                  _5822 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[0].z;
                  _5823 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[1].z;
                  _5824 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[2].z;
                  _5826 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[0].w;
                  _5827 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[1].w;
                  _5828 = __3__37__0__0__g_cloudDensityVolumes[_5805]._relativeWorldToLocal[2].w;
                  _5832 = mad(_5822, _5420, mad(_5818, _5419, (_5814 * _5418))) + _5826;
                  _5836 = mad(_5823, _5420, mad(_5819, _5419, (_5815 * _5418))) + _5827;
                  _5840 = mad(_5824, _5420, mad(_5820, _5419, (_5816 * _5418))) + _5828;
                  _5842 = abs(_5836);
                  _5848 = max((abs(_5832) + -0.5f), max((_5842 + -0.5f), (abs(_5840) + -0.5f)));
                  if (!(_5848 >= 0.0f)) {
                    _5852 = __3__37__0__0__g_cloudDensityVolumes[_5805]._shapeParameter.y;
                    _5855 = max((saturate(_5852) * 0.5f), 0.0001f);
                    _5858 = saturate((_5855 + _5848) / _5855);  // [sem: expr_sat]
                    _5863 = 1.0f - ((_5858 * _5858) * (3.0f - (_5858 * 2.0f)));
                    if (!(_5863 <= 0.0f)) {
                      if (!(_5802) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_5832 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_5836 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_5840 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_5805)) << 3))), 0))).x) > 0.5f)) {
                        _5892 = __3__37__0__0__g_cloudDensityVolumes[_5805]._shapeParameter.x;
                        _5893 = __3__37__0__0__g_cloudDensityVolumes[_5805]._shapeParameter.z;
                        _5894 = __3__37__0__0__g_cloudDensityVolumes[_5805]._shapeParameter.w;
                        _5896 = __3__37__0__0__g_cloudDensityVolumes[_5805]._macroNoiseParameter.x;
                        _5897 = __3__37__0__0__g_cloudDensityVolumes[_5805]._macroNoiseParameter.y;
                        _5898 = __3__37__0__0__g_cloudDensityVolumes[_5805]._macroNoiseParameter.z;
                        _5899 = __3__37__0__0__g_cloudDensityVolumes[_5805]._macroNoiseParameter.w;
                        _5901 = __3__37__0__0__g_cloudDensityVolumes[_5805]._detailNoiseParameter.x;
                        _5902 = __3__37__0__0__g_cloudDensityVolumes[_5805]._detailNoiseParameter.y;
                        _5903 = __3__37__0__0__g_cloudDensityVolumes[_5805]._detailNoiseParameter.z;
                        _5904 = __3__37__0__0__g_cloudDensityVolumes[_5805]._detailNoiseParameter.w;
                        _5906 = __3__37__0__0__g_cloudDensityVolumes[_5805]._modeParameter.x;
                        _5907 = __3__37__0__0__g_cloudDensityVolumes[_5805]._modeParameter.y;
                        _5909 = __3__37__0__0__g_cloudDensityVolumes[_5805]._vortexParameter.x;
                        _5910 = __3__37__0__0__g_cloudDensityVolumes[_5805]._vortexParameter.y;
                        _5911 = __3__37__0__0__g_cloudDensityVolumes[_5805]._vortexParameter.z;
                        _5912 = __3__37__0__0__g_cloudDensityVolumes[_5805]._vortexParameter.w;
                        _5914 = __3__37__0__0__g_cloudDensityVolumes[_5805]._spiralParameter.x;
                        _5915 = __3__37__0__0__g_cloudDensityVolumes[_5805]._spiralParameter.y;
                        _5916 = __3__37__0__0__g_cloudDensityVolumes[_5805]._spiralParameter.z;
                        _5917 = __3__37__0__0__g_cloudDensityVolumes[_5805]._spiralParameter.w;
                        _5919 = __3__37__0__0__g_cloudDensityVolumes[_5805]._animationParameter.x;
                        _5920 = __3__37__0__0__g_cloudDensityVolumes[_5805]._animationParameter.y;
                        _5921 = __3__37__0__0__g_cloudDensityVolumes[_5805]._animationParameter.z;
                        _5922 = __3__37__0__0__g_cloudDensityVolumes[_5805]._animationParameter.w;
                        _5924 = __3__37__0__0__g_cloudDensityVolumes[_5805]._flowParameter.x;
                        _5925 = __3__37__0__0__g_cloudDensityVolumes[_5805]._flowParameter.y;
                        _5926 = __3__37__0__0__g_cloudDensityVolumes[_5805]._flowParameter.z;
                        _5928 = __3__37__0__0__g_cloudDensityVolumes[_5805]._tornadoParameter.x;
                        _5929 = __3__37__0__0__g_cloudDensityVolumes[_5805]._tornadoParameter.y;
                        _5930 = __3__37__0__0__g_cloudDensityVolumes[_5805]._tornadoParameter.z;
                        _5931 = __3__37__0__0__g_cloudDensityVolumes[_5805]._tornadoParameter.w;
                        if (_5802) {
                          _5975 = sqrt((_5840 * _5840) + (_5832 * _5832)) * 2.0f;
                          _5979 = saturate(1.0f - (_5975 / max(_5910, 0.0001f)));  // [sem: expr_sat]
                          _5980 = _time.x * _5922;
                          _5981 = (_5906 == 1);
                          _5982 = (_5906 == 2);
                          if (_5981) {
                            _6059 = exp2(log2(_5979) * max(_5917, 0.0001f));
                            _6061 = max(_5916, 0.0001f);
                            _6065 = _5836 / (((max(_5915, 0.0001f) - _6061) * _6059) + _6061);
                            _6072 = (((_5979 * _5979) * _5909) * ((_5975 * _5911) + _5836)) - (_5979 * _5980);
                            _6073 = sin(_6072);
                            _6074 = cos(_6072);
                            _6077 = (_6074 * _5832) - (_6073 * _5840);
                            _6080 = (_6074 * _5840) + (_6073 * _5832);
                            if (_5982) {
                              _6082 = 0.0f;
                              _6083 = 1.0f;
                              _6084 = _6059;
                              _6085 = _5979;
                              _6086 = _6077;
                              _6087 = _6065;
                              _6088 = _6080;
                              _6108 = _6083;
                              _6109 = _6084;
                              _6110 = _6085;
                              _6111 = _6086;
                              _6112 = _6087;
                              _6113 = _6088;
                              _6114 = max(_6082, ((_5842 * 2.0f) + -1.0f));
                            } else {
                              _6093 = _6059;
                              _6094 = _6077;
                              _6095 = _6065;
                              _6096 = _6080;
                              _6097 = _6094 * 2.0f;
                              _6098 = _6095 * 2.0f;
                              _6099 = _6096 * 2.0f;
                              _6108 = 1.0f;
                              _6109 = _6093;
                              _6110 = _5979;
                              _6111 = _6094;
                              _6112 = _6095;
                              _6113 = _6096;
                              _6114 = (sqrt(((_6098 * _6098) + (_6097 * _6097)) + (_6099 * _6099)) + -1.0f);
                            }
                          } else {
                            if (_5982) {
                              _5986 = saturate(_5836 + 0.5f);  // [sem: expr_sat]
                              _5992 = max(_5928, 0.0001f);
                              _5995 = ((max(_5929, 0.0001f) - _5992) * exp2(log2(_5986) * max(_5930, 0.0001f))) + _5992;
                              _5997 = atan(_5840 / _5832);
                              _6000 = (_5832 < 0.0f);
                              _6001 = (_5832 == 0.0f);
                              _6002 = (_5840 >= 0.0f);
                              _6003 = (_5840 < 0.0f);
                              _6013 = max(((float)((uint)((uint)(_5907)))), 1.0f);
                              _6014 = _5986 * _5911;
                              _6025 = _5995 * _5904;
                              _6027 = max((_5995 - _6025), 0.0f);
                              _6028 = _5975 - _6027;
                              _6029 = _6027 * (acos(min(max(cos(((((_6014 * -6.2831855f) - _5980) + select((_6001 && _6002), 1.5707964f, select((_6001 && _6003), -1.5707964f, select((_6000 && _6003), (_5997 + -3.1415927f), select((_6000 && _6002), (_5997 + 3.1415927f), _5997))))) * _6013) + _5914), -1.0f), 1.0f)) / _6013);
                              _6034 = _5975 - _5995;
                              _6043 = saturate(1.0f - (_5975 / _5995));  // [sem: expr_sat]
                              _6046 = ((_6043 + _6014) * _5909) - _5980;
                              _6047 = sin(_6046);
                              _6048 = cos(_6046);
                              _6082 = ((saturate(_5912) * (((-0.0f - _6034) - _6025) + sqrt((_6028 * _6028) + (_6029 * _6029)))) + _6034);
                              _6083 = _5995;
                              _6084 = 0.0f;
                              _6085 = _6043;
                              _6086 = ((_6048 * _5832) - (_6047 * _5840));
                              _6087 = _5836;
                              _6088 = ((_6048 * _5840) + (_6047 * _5832));
                              _6108 = _6083;
                              _6109 = _6084;
                              _6110 = _6085;
                              _6111 = _6086;
                              _6112 = _6087;
                              _6113 = _6088;
                              _6114 = max(_6082, ((_5842 * 2.0f) + -1.0f));
                            } else {
                              _6093 = 0.0f;
                              _6094 = _5832;
                              _6095 = _5836;
                              _6096 = _5840;
                              _6097 = _6094 * 2.0f;
                              _6098 = _6095 * 2.0f;
                              _6099 = _6096 * 2.0f;
                              _6108 = 1.0f;
                              _6109 = _6093;
                              _6110 = _5979;
                              _6111 = _6094;
                              _6112 = _6095;
                              _6113 = _6096;
                              _6114 = (sqrt(((_6098 * _6098) + (_6097 * _6097)) + (_6099 * _6099)) + -1.0f);
                            }
                          }
                          if (_5897 > 0.0f) {
                            _6117 = _time.x * _5920;
                            _6121 = max(_5896, 0.0001f);
                            _6139 = (_6114 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6117 * _5924) + _5898) + (_6121 * _6111)), (((_6117 * _5925) + _5899) + (_6121 * _6112)), (((_6117 * _5926) + _5903) + (_6121 * _6113))), 0.0f)).x) + -0.5f) * _5897));
                          } else {
                            _6139 = _6114;
                          }
                          if (_5981 && (_5912 > 0.0f)) {
                            _6144 = atan(_5840 / _5832);
                            _6147 = (_5832 < 0.0f);
                            _6148 = (_5832 == 0.0f);
                            _6149 = (_5840 >= 0.0f);
                            _6150 = (_5840 < 0.0f);
                            _6172 = (_6139 - (((_5912 * 0.5f) * _6110) * cos(((((_5975 * _5911) - _5980) + select((_6148 && _6149), 1.5707964f, select((_6148 && _6150), -1.5707964f, select((_6147 && _6150), (_6144 + -3.1415927f), select((_6147 && _6149), (_6144 + 3.1415927f), _6144))))) * max(((float)((uint)((uint)(_5907)))), 1.0f)) + _5914)));
                          } else {
                            _6172 = _6139;
                          }
                          if (_5982 && (_5931 > 0.0f)) {
                            _6180 = max(_6172, ((_6108 * _5931) - _5975));
                          } else {
                            _6180 = _6172;
                          }
                          _6182 = max(_5894, 0.0001f);
                          _6188 = saturate((((_5893 - (_6109 * _5919)) + _6180) + _6182) / (_6182 * 2.0f));  // [sem: expr_sat]
                          _6193 = 1.0f - ((_6188 * _6188) * (3.0f - (_6188 * 2.0f)));
                          if (!((_6193 >= 1.0f) || ((_5902 <= 0.0f) || (_6193 <= 0.0f)))) {
                            _6200 = _time.x * _5921;
                            _6204 = max(_5901, 0.0001f);
                            // [sem: expr_sat]
                            _6228 = saturate(_6193 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6200 * _5924) + _5898) + (_6204 * _6111)), (((_6200 * _5925) + _5899) + (_6204 * _6112)), (((_6200 * _5926) + _5903) + (_6204 * _6113))), 0.0f)).x) * _5902) * saturate(1.0f - abs((_6193 * 2.0f) + -1.0f))));
                          } else {
                            _6228 = _6193;  // [sem: expr_sat]
                          }
                          _6233 = (((_5863 * _5892) * _6228) + _5804);
                        } else {
                          _5937 = (max(_5897, 0.0f) * 0.5f) + (max(_5894, 0.0001f) - _5893);
                          if (_5906 == 1) {
                            _5959 = (((_5937 + 1.001f) + max(_5919, 0.0f)) + (max(_5912, 0.0f) * 0.5f));
                            _5960 = (1.0f / max(max(_5915, _5916), 0.0001f));
                          } else {
                            if (_5906 == 2) {
                              _5959 = ((_5937 + 0.001f) + max(max(_5928, _5929), 0.0001f));
                              _5960 = 0.0f;
                            } else {
                              _5959 = (_5937 + 1.001f);
                              _5960 = 1.0f;
                            }
                          }
                          _5961 = _5959 * 0.5f;
                          _5962 = _5960 * _5836;
                          if (_5961 > 0.0f) {
                            if (dot(float3(_5832, _5962, _5840), float3(_5832, _5962, _5840)) < (_5961 * _5961)) {
                              _5975 = sqrt((_5840 * _5840) + (_5832 * _5832)) * 2.0f;
                              _5979 = saturate(1.0f - (_5975 / max(_5910, 0.0001f)));  // [sem: expr_sat]
                              _5980 = _time.x * _5922;
                              _5981 = (_5906 == 1);
                              _5982 = (_5906 == 2);
                              if (_5981) {
                                _6059 = exp2(log2(_5979) * max(_5917, 0.0001f));
                                _6061 = max(_5916, 0.0001f);
                                _6065 = _5836 / (((max(_5915, 0.0001f) - _6061) * _6059) + _6061);
                                _6072 = (((_5979 * _5979) * _5909) * ((_5975 * _5911) + _5836)) - (_5979 * _5980);
                                _6073 = sin(_6072);
                                _6074 = cos(_6072);
                                _6077 = (_6074 * _5832) - (_6073 * _5840);
                                _6080 = (_6074 * _5840) + (_6073 * _5832);
                                if (_5982) {
                                  _6082 = 0.0f;
                                  _6083 = 1.0f;
                                  _6084 = _6059;
                                  _6085 = _5979;
                                  _6086 = _6077;
                                  _6087 = _6065;
                                  _6088 = _6080;
                                  _6108 = _6083;
                                  _6109 = _6084;
                                  _6110 = _6085;
                                  _6111 = _6086;
                                  _6112 = _6087;
                                  _6113 = _6088;
                                  _6114 = max(_6082, ((_5842 * 2.0f) + -1.0f));
                                } else {
                                  _6093 = _6059;
                                  _6094 = _6077;
                                  _6095 = _6065;
                                  _6096 = _6080;
                                  _6097 = _6094 * 2.0f;
                                  _6098 = _6095 * 2.0f;
                                  _6099 = _6096 * 2.0f;
                                  _6108 = 1.0f;
                                  _6109 = _6093;
                                  _6110 = _5979;
                                  _6111 = _6094;
                                  _6112 = _6095;
                                  _6113 = _6096;
                                  _6114 = (sqrt(((_6098 * _6098) + (_6097 * _6097)) + (_6099 * _6099)) + -1.0f);
                                }
                              } else {
                                if (_5982) {
                                  _5986 = saturate(_5836 + 0.5f);  // [sem: expr_sat]
                                  _5992 = max(_5928, 0.0001f);
                                  _5995 = ((max(_5929, 0.0001f) - _5992) * exp2(log2(_5986) * max(_5930, 0.0001f))) + _5992;
                                  _5997 = atan(_5840 / _5832);
                                  _6000 = (_5832 < 0.0f);
                                  _6001 = (_5832 == 0.0f);
                                  _6002 = (_5840 >= 0.0f);
                                  _6003 = (_5840 < 0.0f);
                                  _6013 = max(((float)((uint)((uint)(_5907)))), 1.0f);
                                  _6014 = _5986 * _5911;
                                  _6025 = _5995 * _5904;
                                  _6027 = max((_5995 - _6025), 0.0f);
                                  _6028 = _5975 - _6027;
                                  _6029 = _6027 * (acos(min(max(cos(((((_6014 * -6.2831855f) - _5980) + select((_6001 && _6002), 1.5707964f, select((_6001 && _6003), -1.5707964f, select((_6000 && _6003), (_5997 + -3.1415927f), select((_6000 && _6002), (_5997 + 3.1415927f), _5997))))) * _6013) + _5914), -1.0f), 1.0f)) / _6013);
                                  _6034 = _5975 - _5995;
                                  _6043 = saturate(1.0f - (_5975 / _5995));  // [sem: expr_sat]
                                  _6046 = ((_6043 + _6014) * _5909) - _5980;
                                  _6047 = sin(_6046);
                                  _6048 = cos(_6046);
                                  _6082 = ((saturate(_5912) * (((-0.0f - _6034) - _6025) + sqrt((_6028 * _6028) + (_6029 * _6029)))) + _6034);
                                  _6083 = _5995;
                                  _6084 = 0.0f;
                                  _6085 = _6043;
                                  _6086 = ((_6048 * _5832) - (_6047 * _5840));
                                  _6087 = _5836;
                                  _6088 = ((_6048 * _5840) + (_6047 * _5832));
                                  _6108 = _6083;
                                  _6109 = _6084;
                                  _6110 = _6085;
                                  _6111 = _6086;
                                  _6112 = _6087;
                                  _6113 = _6088;
                                  _6114 = max(_6082, ((_5842 * 2.0f) + -1.0f));
                                } else {
                                  _6093 = 0.0f;
                                  _6094 = _5832;
                                  _6095 = _5836;
                                  _6096 = _5840;
                                  _6097 = _6094 * 2.0f;
                                  _6098 = _6095 * 2.0f;
                                  _6099 = _6096 * 2.0f;
                                  _6108 = 1.0f;
                                  _6109 = _6093;
                                  _6110 = _5979;
                                  _6111 = _6094;
                                  _6112 = _6095;
                                  _6113 = _6096;
                                  _6114 = (sqrt(((_6098 * _6098) + (_6097 * _6097)) + (_6099 * _6099)) + -1.0f);
                                }
                              }
                              if (_5897 > 0.0f) {
                                _6117 = _time.x * _5920;
                                _6121 = max(_5896, 0.0001f);
                                _6139 = (_6114 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6117 * _5924) + _5898) + (_6121 * _6111)), (((_6117 * _5925) + _5899) + (_6121 * _6112)), (((_6117 * _5926) + _5903) + (_6121 * _6113))), 0.0f)).x) + -0.5f) * _5897));
                              } else {
                                _6139 = _6114;
                              }
                              if (_5981 && (_5912 > 0.0f)) {
                                _6144 = atan(_5840 / _5832);
                                _6147 = (_5832 < 0.0f);
                                _6148 = (_5832 == 0.0f);
                                _6149 = (_5840 >= 0.0f);
                                _6150 = (_5840 < 0.0f);
                                _6172 = (_6139 - (((_5912 * 0.5f) * _6110) * cos(((((_5975 * _5911) - _5980) + select((_6148 && _6149), 1.5707964f, select((_6148 && _6150), -1.5707964f, select((_6147 && _6150), (_6144 + -3.1415927f), select((_6147 && _6149), (_6144 + 3.1415927f), _6144))))) * max(((float)((uint)((uint)(_5907)))), 1.0f)) + _5914)));
                              } else {
                                _6172 = _6139;
                              }
                              if (_5982 && (_5931 > 0.0f)) {
                                _6180 = max(_6172, ((_6108 * _5931) - _5975));
                              } else {
                                _6180 = _6172;
                              }
                              _6182 = max(_5894, 0.0001f);
                              _6188 = saturate((((_5893 - (_6109 * _5919)) + _6180) + _6182) / (_6182 * 2.0f));  // [sem: expr_sat]
                              _6193 = 1.0f - ((_6188 * _6188) * (3.0f - (_6188 * 2.0f)));
                              if (!((_6193 >= 1.0f) || ((_5902 <= 0.0f) || (_6193 <= 0.0f)))) {
                                _6200 = _time.x * _5921;
                                _6204 = max(_5901, 0.0001f);
                                // [sem: expr_sat]
                                _6228 = saturate(_6193 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6200 * _5924) + _5898) + (_6204 * _6111)), (((_6200 * _5925) + _5899) + (_6204 * _6112)), (((_6200 * _5926) + _5903) + (_6204 * _6113))), 0.0f)).x) * _5902) * saturate(1.0f - abs((_6193 * 2.0f) + -1.0f))));
                              } else {
                                _6228 = _6193;  // [sem: expr_sat]
                              }
                              _6233 = (((_5863 * _5892) * _6228) + _5804);
                            } else {
                              _6233 = _5804;
                            }
                          } else {
                            _6233 = _5804;
                          }
                        }
                      } else {
                        _6233 = _5804;
                      }
                    } else {
                      _6233 = _5804;
                    }
                  } else {
                    _6233 = _5804;
                  }
                } else {
                  _6233 = _5804;
                }
                _6234 = (int)(_5805) + (int)(1);
                if ((uint)_6234 < (uint)16) {
                  _5804 = _6233;
                  _5805 = _6234;
                  continue;
                } else {
                  _6237 = _6233;
                }
              } else {
                _6237 = _5804;
              }
              _6240 = saturate(_6237);  // [sem: _6237_sat]
              break;
            }
          } else {
            _6240 = 0.0f;  // [sem: _6237_sat]
          }
          _6244 = _5419 - _viewPos.y;
          _6247 = sqrt(_5651 + (_6244 * _6244));
          _6253 = max(1e-06f, (_heightFogScale * 0.0025f));
          _6254 = _6253 * _cloudScroll.x;
          _6255 = _6253 * _cloudScroll.y;
          _6256 = _6253 * _5418;
          _6257 = _6253 * _5419;
          _6258 = _6253 * _5420;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _6279 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6256 * 6.393882f) - (_6254 * 1.871f)), (_6257 * 6.393882f), ((_6258 * 6.393882f) - (_6255 * 1.871f))), 0.0f);
          _6287 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
          _6304 = (((saturate(_6247 * 0.0078125f) * 2.0f) * exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_5632 - _heightFogBaseline)))) * ((((1.0f - _6287) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6256 * 0.5127f) - _6254), (_6257 * 0.5127f), ((_6258 * 0.5127f) - _6255)), 0.0f)).x))) * (((0.5f - _6279.x) * saturate((_6247 + -300.0f) * 0.0025f)) + _6279.x)) + _6287)) * _heightFogDensity;
          _6305 = _5419 - _cloudAltitude;
          _6307 = (_6305 + _5658) / _cloudThickness;
          _6310 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
          _6311 = select(_6310, _sunDirection.x, _moonDirection.x);
          _6312 = select(_6310, _sunDirection.y, _moonDirection.y);
          _6313 = select(_6310, _sunDirection.z, _moonDirection.z);
          _6314 = (_6312 > 0.0f);
          _6323 = ((0.5f - (((float)((int)((int)((int)(uint)(_6314)) - (int)((int)(uint)((int)(_6312 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _5659;
          if (_5419 < _5659) {
            _6326 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6311, _6312, _6313));
            _6332 = select((abs(_6326) < 1e-08f), 1e+08f, ((_6323 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5418, _5419, _5420))) / _6326));
            _6338 = ((_6332 * _6311) + _5418);
            _6339 = _6323;
            _6340 = ((_6332 * _6313) + _5420);
          } else {
            _6338 = _5418;
            _6339 = _5419;
            _6340 = _5420;
          }
          _6355 = _cloudScatteringCoefficient / _distanceScale;
          _6360 = abs(_6312);
          _6362 = saturate(_6360 * 4.0f);  // [sem: expr_sat]
          _6364 = (_6362 * _6362) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6338 - _viewPos.x) * 5e-05f) + 0.5f), ((_6339 - _cloudAltitude) / _cloudThickness), (((_6340 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6355);
          _6370 = ((1.0f - _6364) * saturate((_6305 - _cloudThickness) * 0.1f)) + _6364;
          _6373 = -0.0f - _6355;
          _6374 = (log2(_6370) * 0.6931472f) / _6373;
          _6378 = (log2(max(_6370, 0.5f)) * 0.6931472f) / _6373;
          bool __branch_chain_6337;
          if ((_6307 >= 0.0f) && (_6307 <= 1.0f)) {
            _6385 = 16;
            __branch_chain_6337 = true;
          } else {
            if (_6240 > 0.001f) {
              _6385 = 8;
              __branch_chain_6337 = true;
            } else {
              _8631 = _6374;
              _8632 = _6378;
              __branch_chain_6337 = false;
            }
          }
          if (__branch_chain_6337) {
            if (saturate(_6240 + (_5790 * _5778)) > 0.001f) {
              if ((!(_6240 > 0.001f)) || ((_6385 & _cloudDensityVolumeInfo.y) == 0)) {
                _6483 = (_5419 - _5659) / _cloudThickness;
                if (((_6483 >= 0.0f) && (_6483 <= 1.0f)) && (_6360 > 0.001f)) {
                  _6498 = min(300.0f, (((_5659 - _5419) + select(_6314, _cloudThickness, 0.0f)) / _6312));
                } else {
                  _6498 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                  if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                    _6703 = 0.0f;
                    _6704 = 3.4028235e+38f;
                    _6705 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                  } else {
                    _6510 = 0;
                    _6511 = 3.4028235e+38f;
                    _6512 = 0.0f;
                    _6513 = 0;
                    while(true) {
                      if ((uint)_6510 < (uint)_cloudDensityVolumeInfo.x) {
                        _6518 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[0].x;
                        _6519 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[1].x;
                        _6520 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[2].x;
                        _6522 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[0].y;
                        _6523 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[1].y;
                        _6524 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[2].y;
                        _6526 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[0].z;
                        _6527 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[1].z;
                        _6528 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[2].z;
                        _6530 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[0].w;
                        _6531 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[1].w;
                        _6532 = __3__37__0__0__g_cloudDensityVolumes[_6510]._relativeWorldToLocal[2].w;
                        _6536 = mad(_6526, _5420, mad(_6522, _5419, (_6518 * _5418))) + _6530;
                        _6540 = mad(_6527, _5420, mad(_6523, _5419, (_6519 * _5418))) + _6531;
                        _6544 = mad(_6528, _5420, mad(_6524, _5419, (_6520 * _5418))) + _6532;
                        _6547 = mad(_6526, _6313, mad(_6522, _6312, (_6518 * _6311)));
                        _6550 = mad(_6527, _6313, mad(_6523, _6312, (_6519 * _6311)));
                        _6553 = mad(_6528, _6313, mad(_6524, _6312, (_6520 * _6311)));
                        _6554 = abs(_6547);
                        if (!(_6554 < 1e-06f) || !(abs(_6536) > 0.5f)) {
                          _6560 = abs(_6550);
                          if (!(_6560 < 1e-06f) || !(abs(_6540) > 0.5f)) {
                            _6566 = abs(_6553);
                            if (!(_6566 < 1e-06f) || !(abs(_6544) > 0.5f)) {
                              _6581 = max(_6554, 1e-06f) * select((_6547 < 0.0f), -1.0f, 1.0f);
                              _6582 = max(_6560, 1e-06f) * select((_6550 < 0.0f), -1.0f, 1.0f);
                              _6583 = max(_6566, 1e-06f) * select((_6553 < 0.0f), -1.0f, 1.0f);
                              _6587 = (-0.5f - _6536) / _6581;
                              _6588 = (-0.5f - _6540) / _6582;
                              _6589 = (-0.5f - _6544) / _6583;
                              _6593 = (0.5f - _6536) / _6581;
                              _6594 = (0.5f - _6540) / _6582;
                              _6595 = (0.5f - _6544) / _6583;
                              _6606 = max(max(max(min(_6587, _6593), min(_6588, _6594)), min(_6589, _6595)), 0.0f);
                              _6607 = min(min(min(max(_6587, _6593), max(_6588, _6594)), max(_6589, _6595)), 3.4028235e+38f);
                              if (!(_6607 < _6606)) {
                                _6611 = __3__37__0__0__g_cloudDensityVolumes[_6510]._shapeParameter.z;
                                _6612 = __3__37__0__0__g_cloudDensityVolumes[_6510]._shapeParameter.w;
                                _6614 = __3__37__0__0__g_cloudDensityVolumes[_6510]._macroNoiseParameter.y;
                                _6616 = __3__37__0__0__g_cloudDensityVolumes[_6510]._modeParameter.x;
                                _6619 = __3__37__0__0__g_cloudDensityVolumes[_6510]._tornadoParameter.x;
                                _6620 = __3__37__0__0__g_cloudDensityVolumes[_6510]._tornadoParameter.y;
                                _6625 = (max(_6614, 0.0f) * 0.5f) + (max(_6612, 0.0001f) - _6611);
                                if (_6616 == 1) {
                                  _6630 = __3__37__0__0__g_cloudDensityVolumes[_6510]._animationParameter.x;
                                  _6631 = __3__37__0__0__g_cloudDensityVolumes[_6510]._spiralParameter.z;
                                  _6632 = __3__37__0__0__g_cloudDensityVolumes[_6510]._spiralParameter.y;
                                  _6634 = __3__37__0__0__g_cloudDensityVolumes[_6510]._vortexParameter.w;
                                  _6653 = (((_6625 + 1.001f) + max(_6630, 0.0f)) + (max(_6634, 0.0f) * 0.5f));
                                  _6654 = (1.0f / max(max(_6632, _6631), 0.0001f));
                                } else {
                                  if (_6616 == 2) {
                                    _6653 = ((_6625 + 0.001f) + max(max(_6619, _6620), 0.0001f));
                                    _6654 = 0.0f;
                                  } else {
                                    _6653 = (_6625 + 1.001f);
                                    _6654 = 1.0f;
                                  }
                                }
                                _6655 = _6653 * 0.5f;
                                if (!(_6655 <= 0.0f)) {
                                  _6658 = _6654 * _6540;
                                  _6659 = _6654 * _6550;
                                  _6660 = dot(float3(_6547, _6659, _6553), float3(_6547, _6659, _6553));
                                  _6663 = dot(float3(_6536, _6658, _6544), float3(_6536, _6658, _6544)) - (_6655 * _6655);
                                  if (_6660 < 1e-12f) {
                                    _6684 = (_6663 < 0.0f);
                                    _6685 = _6606;
                                    _6686 = _6607;
                                    if (_6684) {
                                      _6693 = min(_6511, _6685);
                                      _6694 = max(_6512, _6686);
                                      _6695 = ((int)(_6513) | (int)((int)((uint)(1) << _6510)));
                                    } else {
                                      _6693 = _6511;
                                      _6694 = _6512;
                                      _6695 = _6513;
                                    }
                                  } else {
                                    _6668 = dot(float3(_6536, _6658, _6544), float3(_6547, _6659, _6553));
                                    _6671 = (_6668 * _6668) - (_6663 * _6660);
                                    if (!(_6671 < 0.0f)) {
                                      _6674 = sqrt(_6671);
                                      _6678 = max(_6606, (((-0.0f - _6668) - _6674) / _6660));
                                      _6681 = min(_6607, ((_6674 - _6668) / _6660));
                                      _6684 = (_6681 >= _6678);
                                      _6685 = _6678;
                                      _6686 = _6681;
                                      if (_6684) {
                                        _6693 = min(_6511, _6685);
                                        _6694 = max(_6512, _6686);
                                        _6695 = ((int)(_6513) | (int)((int)((uint)(1) << _6510)));
                                      } else {
                                        _6693 = _6511;
                                        _6694 = _6512;
                                        _6695 = _6513;
                                      }
                                    } else {
                                      _6693 = _6511;
                                      _6694 = _6512;
                                      _6695 = _6513;
                                    }
                                  }
                                } else {
                                  _6693 = _6511;
                                  _6694 = _6512;
                                  _6695 = _6513;
                                }
                              } else {
                                _6693 = _6511;
                                _6694 = _6512;
                                _6695 = _6513;
                              }
                            } else {
                              _6693 = _6511;
                              _6694 = _6512;
                              _6695 = _6513;
                            }
                          } else {
                            _6693 = _6511;
                            _6694 = _6512;
                            _6695 = _6513;
                          }
                        } else {
                          _6693 = _6511;
                          _6694 = _6512;
                          _6695 = _6513;
                        }
                        _6696 = (int)(_6510) + (int)(1);
                        if ((uint)_6696 < (uint)16) {
                          _6510 = _6696;
                          _6511 = _6693;
                          _6512 = _6694;
                          _6513 = _6695;
                          continue;
                        } else {
                          _6699 = _6693;
                          _6700 = _6694;
                          _6701 = _6695;
                        }
                      } else {
                        _6699 = _6511;
                        _6700 = _6512;
                        _6701 = _6513;
                      }
                      _6703 = _6699;
                      _6704 = _6700;
                      _6705 = _6701;
                      break;
                    }
                  }
                } else {
                  _6703 = 3.4028235e+38f;
                  _6704 = 0.0f;
                  _6705 = 0;
                }
                _6706 = _6498 * 0.2f;
                _6710 = _6498 * 0.1f;
                _6718 = 0.0f;
                _6719 = _6706;
                _6720 = (_6706 * _6311);
                _6721 = (_6706 * _6312);
                _6722 = (_6706 * _6313);
                _6723 = _6710;
                _6724 = ((_6710 * _6311) + _5418);
                _6725 = ((_6710 * _6312) + _5419);
                _6726 = ((_6710 * _6313) + _5420);
                _6727 = 0;
                while(true) {
                  _6731 = select(((_6723 >= _6703) && (_6723 <= _6704)), _6705, 0);
                  _6732 = _6725 + _earthRadius;
                  _6736 = (_6726 * _6726) + (_6724 * _6724);
                  _6741 = -0.0f - _earthRadius;
                  _6742 = sqrt(_6736 + (_6732 * _6732)) - _earthRadius;
                  _6746 = _6724 - _viewPos.x;
                  _6747 = _6726 - _viewPos.z;
                  _6751 = sqrt((_6746 * _6746) + (_6747 * _6747));
                  _6757 = max(((_6751 * _6751) + -400000.0f), 0.0f) * 1e-06f;
                  _6762 = ((_6742 - _cloudAltitude) + _6757) / _cloudThickness;
                  _6763 = (_6731 == 0);
                  if (!(_6763) || ((_6763) && (!((_6762 < 0.0f) || (_6762 > 1.0f))))) {
                    _6779 = _cloudAltitude - _6757;
                    _6784 = _cloudDetailScale * 0.004f;
                    _6786 = _cloudBaseScale * 0.0004f;
                    _6787 = _earthRadius + _6725;
                    _6793 = ((_6741 - _6779) + sqrt(_6736 + (_6787 * _6787))) / _cloudThickness;
                    if (!((_6793 < 0.0f) || (_6793 > 1.0f))) {
                      _6837 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _6838 = _6725 - _6779;
                      _6854 = _6784 / _6786;
                      _6855 = _6854 * _6786;
                      _6857 = _6854 * _6837;
                      _6869 = saturate(max((_6751 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _6873 = (4.0f - (_6869 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _6877 = _6855 * 4.355f;
                      _6896 = 1.0f - sqrt(saturate((1.0f - _6793) * 1.4285715f));
                      // [sem: expr_sat]
                      _6912 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_6724 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_6726 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6786 * (_6724 - _cloudScroll.x)), ((_6786 * _6838) - _6837), (_6786 * (_6726 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_6896 * 0.5f), ((_6896 * _6896) * _6896))) * saturate(_6793 * 10.0f);
                      _6915 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6873 * _6724) - (_6877 * _cloudScroll.x)), ((_6873 * _6838) - (_6857 * 4.355f)), ((_6873 * _6726) - (_6877 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6784 * _6724) - (_6855 * _cloudScroll.x)), ((_6784 * _6838) - _6857), ((_6784 * _6726) - (_6855 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_6793 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                      _6916 = _6915 * ((_6869 * 0.4f) + 0.1f);
                      _6928 = (saturate((_6912 - _6915) / (1.0f - _6915)) * _cloudAlpha);
                      _6929 = (saturate((_6912 - _6916) / (1.0f - _6916)) * _cloudAlpha);
                    } else {
                      _6928 = 0.0f;
                      _6929 = 0.0f;
                    }
                    _6933 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                    if (!(_6763 || (_6933 == 0))) {
                      _6939 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _6941 = 0.0f;
                      _6942 = 0;
                      while(true) {
                        if ((uint)_6942 < (uint)_6933) {
                          if (!((((int)((uint)(1) << _6942)) & _6731) == 0)) {
                            _6951 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[0].x;
                            _6952 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[1].x;
                            _6953 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[2].x;
                            _6955 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[0].y;
                            _6956 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[1].y;
                            _6957 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[2].y;
                            _6959 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[0].z;
                            _6960 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[1].z;
                            _6961 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[2].z;
                            _6963 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[0].w;
                            _6964 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[1].w;
                            _6965 = __3__37__0__0__g_cloudDensityVolumes[_6942]._relativeWorldToLocal[2].w;
                            _6969 = mad(_6959, _6726, mad(_6955, _6725, (_6951 * _6724))) + _6963;
                            _6973 = mad(_6960, _6726, mad(_6956, _6725, (_6952 * _6724))) + _6964;
                            _6977 = mad(_6961, _6726, mad(_6957, _6725, (_6953 * _6724))) + _6965;
                            _6979 = abs(_6973);
                            _6985 = max((abs(_6969) + -0.5f), max((_6979 + -0.5f), (abs(_6977) + -0.5f)));
                            if (!(_6985 >= 0.0f)) {
                              _6989 = __3__37__0__0__g_cloudDensityVolumes[_6942]._shapeParameter.y;
                              _6992 = max((saturate(_6989) * 0.5f), 0.0001f);
                              _6995 = saturate((_6992 + _6985) / _6992);  // [sem: expr_sat]
                              _7000 = 1.0f - ((_6995 * _6995) * (3.0f - (_6995 * 2.0f)));
                              if (!(_7000 <= 0.0f)) {
                                if (!(_6939) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6969 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6973 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6977 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6942)) << 3))), 0))).x) > 0.5f)) {
                                  _7029 = __3__37__0__0__g_cloudDensityVolumes[_6942]._shapeParameter.x;
                                  _7030 = __3__37__0__0__g_cloudDensityVolumes[_6942]._shapeParameter.z;
                                  _7031 = __3__37__0__0__g_cloudDensityVolumes[_6942]._shapeParameter.w;
                                  _7033 = __3__37__0__0__g_cloudDensityVolumes[_6942]._macroNoiseParameter.x;
                                  _7034 = __3__37__0__0__g_cloudDensityVolumes[_6942]._macroNoiseParameter.y;
                                  _7035 = __3__37__0__0__g_cloudDensityVolumes[_6942]._macroNoiseParameter.z;
                                  _7036 = __3__37__0__0__g_cloudDensityVolumes[_6942]._macroNoiseParameter.w;
                                  _7038 = __3__37__0__0__g_cloudDensityVolumes[_6942]._detailNoiseParameter.x;
                                  _7039 = __3__37__0__0__g_cloudDensityVolumes[_6942]._detailNoiseParameter.y;
                                  _7040 = __3__37__0__0__g_cloudDensityVolumes[_6942]._detailNoiseParameter.z;
                                  _7041 = __3__37__0__0__g_cloudDensityVolumes[_6942]._detailNoiseParameter.w;
                                  _7043 = __3__37__0__0__g_cloudDensityVolumes[_6942]._modeParameter.x;
                                  _7044 = __3__37__0__0__g_cloudDensityVolumes[_6942]._modeParameter.y;
                                  _7046 = __3__37__0__0__g_cloudDensityVolumes[_6942]._vortexParameter.x;
                                  _7047 = __3__37__0__0__g_cloudDensityVolumes[_6942]._vortexParameter.y;
                                  _7048 = __3__37__0__0__g_cloudDensityVolumes[_6942]._vortexParameter.z;
                                  _7049 = __3__37__0__0__g_cloudDensityVolumes[_6942]._vortexParameter.w;
                                  _7051 = __3__37__0__0__g_cloudDensityVolumes[_6942]._spiralParameter.x;
                                  _7052 = __3__37__0__0__g_cloudDensityVolumes[_6942]._spiralParameter.y;
                                  _7053 = __3__37__0__0__g_cloudDensityVolumes[_6942]._spiralParameter.z;
                                  _7054 = __3__37__0__0__g_cloudDensityVolumes[_6942]._spiralParameter.w;
                                  _7056 = __3__37__0__0__g_cloudDensityVolumes[_6942]._animationParameter.x;
                                  _7057 = __3__37__0__0__g_cloudDensityVolumes[_6942]._animationParameter.y;
                                  _7058 = __3__37__0__0__g_cloudDensityVolumes[_6942]._animationParameter.z;
                                  _7059 = __3__37__0__0__g_cloudDensityVolumes[_6942]._animationParameter.w;
                                  _7061 = __3__37__0__0__g_cloudDensityVolumes[_6942]._flowParameter.x;
                                  _7062 = __3__37__0__0__g_cloudDensityVolumes[_6942]._flowParameter.y;
                                  _7063 = __3__37__0__0__g_cloudDensityVolumes[_6942]._flowParameter.z;
                                  _7065 = __3__37__0__0__g_cloudDensityVolumes[_6942]._tornadoParameter.x;
                                  _7066 = __3__37__0__0__g_cloudDensityVolumes[_6942]._tornadoParameter.y;
                                  _7067 = __3__37__0__0__g_cloudDensityVolumes[_6942]._tornadoParameter.z;
                                  _7068 = __3__37__0__0__g_cloudDensityVolumes[_6942]._tornadoParameter.w;
                                  if (_6939) {
                                    _7112 = sqrt((_6977 * _6977) + (_6969 * _6969)) * 2.0f;
                                    _7116 = saturate(1.0f - (_7112 / max(_7047, 0.0001f)));  // [sem: expr_sat]
                                    _7117 = _time.x * _7059;
                                    _7118 = (_7043 == 1);
                                    _7119 = (_7043 == 2);
                                    if (_7118) {
                                      _7196 = exp2(log2(_7116) * max(_7054, 0.0001f));
                                      _7198 = max(_7053, 0.0001f);
                                      _7202 = _6973 / (((max(_7052, 0.0001f) - _7198) * _7196) + _7198);
                                      _7209 = (((_7116 * _7116) * _7046) * ((_7112 * _7048) + _6973)) - (_7116 * _7117);
                                      _7210 = sin(_7209);
                                      _7211 = cos(_7209);
                                      _7214 = (_7211 * _6969) - (_7210 * _6977);
                                      _7217 = (_7211 * _6977) + (_7210 * _6969);
                                      if (_7119) {
                                        _7219 = 0.0f;
                                        _7220 = 1.0f;
                                        _7221 = _7196;
                                        _7222 = _7116;
                                        _7223 = _7214;
                                        _7224 = _7202;
                                        _7225 = _7217;
                                        _7245 = _7220;
                                        _7246 = _7221;
                                        _7247 = _7222;
                                        _7248 = _7223;
                                        _7249 = _7224;
                                        _7250 = _7225;
                                        _7251 = max(_7219, ((_6979 * 2.0f) + -1.0f));
                                      } else {
                                        _7230 = _7196;
                                        _7231 = _7214;
                                        _7232 = _7202;
                                        _7233 = _7217;
                                        _7234 = _7231 * 2.0f;
                                        _7235 = _7232 * 2.0f;
                                        _7236 = _7233 * 2.0f;
                                        _7245 = 1.0f;
                                        _7246 = _7230;
                                        _7247 = _7116;
                                        _7248 = _7231;
                                        _7249 = _7232;
                                        _7250 = _7233;
                                        _7251 = (sqrt(((_7235 * _7235) + (_7234 * _7234)) + (_7236 * _7236)) + -1.0f);
                                      }
                                    } else {
                                      if (_7119) {
                                        _7123 = saturate(_6973 + 0.5f);  // [sem: expr_sat]
                                        _7129 = max(_7065, 0.0001f);
                                        _7132 = ((max(_7066, 0.0001f) - _7129) * exp2(log2(_7123) * max(_7067, 0.0001f))) + _7129;
                                        _7134 = atan(_6977 / _6969);
                                        _7137 = (_6969 < 0.0f);
                                        _7138 = (_6969 == 0.0f);
                                        _7139 = (_6977 >= 0.0f);
                                        _7140 = (_6977 < 0.0f);
                                        _7150 = max(((float)((uint)((uint)(_7044)))), 1.0f);
                                        _7151 = _7123 * _7048;
                                        _7162 = _7132 * _7041;
                                        _7164 = max((_7132 - _7162), 0.0f);
                                        _7165 = _7112 - _7164;
                                        _7166 = _7164 * (acos(min(max(cos(((((_7151 * -6.2831855f) - _7117) + select((_7138 && _7139), 1.5707964f, select((_7138 && _7140), -1.5707964f, select((_7137 && _7140), (_7134 + -3.1415927f), select((_7137 && _7139), (_7134 + 3.1415927f), _7134))))) * _7150) + _7051), -1.0f), 1.0f)) / _7150);
                                        _7171 = _7112 - _7132;
                                        _7180 = saturate(1.0f - (_7112 / _7132));  // [sem: expr_sat]
                                        _7183 = ((_7180 + _7151) * _7046) - _7117;
                                        _7184 = sin(_7183);
                                        _7185 = cos(_7183);
                                        _7219 = ((saturate(_7049) * (((-0.0f - _7171) - _7162) + sqrt((_7165 * _7165) + (_7166 * _7166)))) + _7171);
                                        _7220 = _7132;
                                        _7221 = 0.0f;
                                        _7222 = _7180;
                                        _7223 = ((_7185 * _6969) - (_7184 * _6977));
                                        _7224 = _6973;
                                        _7225 = ((_7185 * _6977) + (_7184 * _6969));
                                        _7245 = _7220;
                                        _7246 = _7221;
                                        _7247 = _7222;
                                        _7248 = _7223;
                                        _7249 = _7224;
                                        _7250 = _7225;
                                        _7251 = max(_7219, ((_6979 * 2.0f) + -1.0f));
                                      } else {
                                        _7230 = 0.0f;
                                        _7231 = _6969;
                                        _7232 = _6973;
                                        _7233 = _6977;
                                        _7234 = _7231 * 2.0f;
                                        _7235 = _7232 * 2.0f;
                                        _7236 = _7233 * 2.0f;
                                        _7245 = 1.0f;
                                        _7246 = _7230;
                                        _7247 = _7116;
                                        _7248 = _7231;
                                        _7249 = _7232;
                                        _7250 = _7233;
                                        _7251 = (sqrt(((_7235 * _7235) + (_7234 * _7234)) + (_7236 * _7236)) + -1.0f);
                                      }
                                    }
                                    if (_7034 > 0.0f) {
                                      _7254 = _time.x * _7057;
                                      _7258 = max(_7033, 0.0001f);
                                      _7276 = (_7251 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7254 * _7061) + _7035) + (_7258 * _7248)), (((_7254 * _7062) + _7036) + (_7258 * _7249)), (((_7254 * _7063) + _7040) + (_7258 * _7250))), 0.0f)).x) + -0.5f) * _7034));
                                    } else {
                                      _7276 = _7251;
                                    }
                                    if (_7118 && (_7049 > 0.0f)) {
                                      _7281 = atan(_6977 / _6969);
                                      _7284 = (_6969 < 0.0f);
                                      _7285 = (_6969 == 0.0f);
                                      _7286 = (_6977 >= 0.0f);
                                      _7287 = (_6977 < 0.0f);
                                      _7309 = (_7276 - (((_7049 * 0.5f) * _7247) * cos(((((_7112 * _7048) - _7117) + select((_7285 && _7286), 1.5707964f, select((_7285 && _7287), -1.5707964f, select((_7284 && _7287), (_7281 + -3.1415927f), select((_7284 && _7286), (_7281 + 3.1415927f), _7281))))) * max(((float)((uint)((uint)(_7044)))), 1.0f)) + _7051)));
                                    } else {
                                      _7309 = _7276;
                                    }
                                    if (_7119 && (_7068 > 0.0f)) {
                                      _7317 = max(_7309, ((_7245 * _7068) - _7112));
                                    } else {
                                      _7317 = _7309;
                                    }
                                    _7319 = max(_7031, 0.0001f);
                                    _7325 = saturate((((_7030 - (_7246 * _7056)) + _7317) + _7319) / (_7319 * 2.0f));  // [sem: expr_sat]
                                    _7330 = 1.0f - ((_7325 * _7325) * (3.0f - (_7325 * 2.0f)));
                                    if (!((_7330 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_7039 <= 0.0f)) || (_7330 <= 0.0f)))) {
                                      _7338 = _time.x * _7058;
                                      _7342 = max(_7038, 0.0001f);
                                      // [sem: expr_sat]
                                      _7366 = saturate(_7330 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7338 * _7061) + _7035) + (_7342 * _7248)), (((_7338 * _7062) + _7036) + (_7342 * _7249)), (((_7338 * _7063) + _7040) + (_7342 * _7250))), 0.0f)).x) * _7039) * saturate(1.0f - abs((_7330 * 2.0f) + -1.0f))));
                                    } else {
                                      _7366 = _7330;  // [sem: expr_sat]
                                    }
                                    _7371 = (((_7000 * _7029) * _7366) + _6941);
                                  } else {
                                    _7074 = (max(_7034, 0.0f) * 0.5f) + (max(_7031, 0.0001f) - _7030);
                                    if (_7043 == 1) {
                                      _7096 = (((_7074 + 1.001f) + max(_7056, 0.0f)) + (max(_7049, 0.0f) * 0.5f));
                                      _7097 = (1.0f / max(max(_7052, _7053), 0.0001f));
                                    } else {
                                      if (_7043 == 2) {
                                        _7096 = ((_7074 + 0.001f) + max(max(_7065, _7066), 0.0001f));
                                        _7097 = 0.0f;
                                      } else {
                                        _7096 = (_7074 + 1.001f);
                                        _7097 = 1.0f;
                                      }
                                    }
                                    _7098 = _7096 * 0.5f;
                                    _7099 = _7097 * _6973;
                                    if (_7098 > 0.0f) {
                                      if (dot(float3(_6969, _7099, _6977), float3(_6969, _7099, _6977)) < (_7098 * _7098)) {
                                        _7112 = sqrt((_6977 * _6977) + (_6969 * _6969)) * 2.0f;
                                        _7116 = saturate(1.0f - (_7112 / max(_7047, 0.0001f)));  // [sem: expr_sat]
                                        _7117 = _time.x * _7059;
                                        _7118 = (_7043 == 1);
                                        _7119 = (_7043 == 2);
                                        if (_7118) {
                                          _7196 = exp2(log2(_7116) * max(_7054, 0.0001f));
                                          _7198 = max(_7053, 0.0001f);
                                          _7202 = _6973 / (((max(_7052, 0.0001f) - _7198) * _7196) + _7198);
                                          _7209 = (((_7116 * _7116) * _7046) * ((_7112 * _7048) + _6973)) - (_7116 * _7117);
                                          _7210 = sin(_7209);
                                          _7211 = cos(_7209);
                                          _7214 = (_7211 * _6969) - (_7210 * _6977);
                                          _7217 = (_7211 * _6977) + (_7210 * _6969);
                                          if (_7119) {
                                            _7219 = 0.0f;
                                            _7220 = 1.0f;
                                            _7221 = _7196;
                                            _7222 = _7116;
                                            _7223 = _7214;
                                            _7224 = _7202;
                                            _7225 = _7217;
                                            _7245 = _7220;
                                            _7246 = _7221;
                                            _7247 = _7222;
                                            _7248 = _7223;
                                            _7249 = _7224;
                                            _7250 = _7225;
                                            _7251 = max(_7219, ((_6979 * 2.0f) + -1.0f));
                                          } else {
                                            _7230 = _7196;
                                            _7231 = _7214;
                                            _7232 = _7202;
                                            _7233 = _7217;
                                            _7234 = _7231 * 2.0f;
                                            _7235 = _7232 * 2.0f;
                                            _7236 = _7233 * 2.0f;
                                            _7245 = 1.0f;
                                            _7246 = _7230;
                                            _7247 = _7116;
                                            _7248 = _7231;
                                            _7249 = _7232;
                                            _7250 = _7233;
                                            _7251 = (sqrt(((_7235 * _7235) + (_7234 * _7234)) + (_7236 * _7236)) + -1.0f);
                                          }
                                        } else {
                                          if (_7119) {
                                            _7123 = saturate(_6973 + 0.5f);  // [sem: expr_sat]
                                            _7129 = max(_7065, 0.0001f);
                                            _7132 = ((max(_7066, 0.0001f) - _7129) * exp2(log2(_7123) * max(_7067, 0.0001f))) + _7129;
                                            _7134 = atan(_6977 / _6969);
                                            _7137 = (_6969 < 0.0f);
                                            _7138 = (_6969 == 0.0f);
                                            _7139 = (_6977 >= 0.0f);
                                            _7140 = (_6977 < 0.0f);
                                            _7150 = max(((float)((uint)((uint)(_7044)))), 1.0f);
                                            _7151 = _7123 * _7048;
                                            _7162 = _7132 * _7041;
                                            _7164 = max((_7132 - _7162), 0.0f);
                                            _7165 = _7112 - _7164;
                                            _7166 = _7164 * (acos(min(max(cos(((((_7151 * -6.2831855f) - _7117) + select((_7138 && _7139), 1.5707964f, select((_7138 && _7140), -1.5707964f, select((_7137 && _7140), (_7134 + -3.1415927f), select((_7137 && _7139), (_7134 + 3.1415927f), _7134))))) * _7150) + _7051), -1.0f), 1.0f)) / _7150);
                                            _7171 = _7112 - _7132;
                                            _7180 = saturate(1.0f - (_7112 / _7132));  // [sem: expr_sat]
                                            _7183 = ((_7180 + _7151) * _7046) - _7117;
                                            _7184 = sin(_7183);
                                            _7185 = cos(_7183);
                                            _7219 = ((saturate(_7049) * (((-0.0f - _7171) - _7162) + sqrt((_7165 * _7165) + (_7166 * _7166)))) + _7171);
                                            _7220 = _7132;
                                            _7221 = 0.0f;
                                            _7222 = _7180;
                                            _7223 = ((_7185 * _6969) - (_7184 * _6977));
                                            _7224 = _6973;
                                            _7225 = ((_7185 * _6977) + (_7184 * _6969));
                                            _7245 = _7220;
                                            _7246 = _7221;
                                            _7247 = _7222;
                                            _7248 = _7223;
                                            _7249 = _7224;
                                            _7250 = _7225;
                                            _7251 = max(_7219, ((_6979 * 2.0f) + -1.0f));
                                          } else {
                                            _7230 = 0.0f;
                                            _7231 = _6969;
                                            _7232 = _6973;
                                            _7233 = _6977;
                                            _7234 = _7231 * 2.0f;
                                            _7235 = _7232 * 2.0f;
                                            _7236 = _7233 * 2.0f;
                                            _7245 = 1.0f;
                                            _7246 = _7230;
                                            _7247 = _7116;
                                            _7248 = _7231;
                                            _7249 = _7232;
                                            _7250 = _7233;
                                            _7251 = (sqrt(((_7235 * _7235) + (_7234 * _7234)) + (_7236 * _7236)) + -1.0f);
                                          }
                                        }
                                        if (_7034 > 0.0f) {
                                          _7254 = _time.x * _7057;
                                          _7258 = max(_7033, 0.0001f);
                                          _7276 = (_7251 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7254 * _7061) + _7035) + (_7258 * _7248)), (((_7254 * _7062) + _7036) + (_7258 * _7249)), (((_7254 * _7063) + _7040) + (_7258 * _7250))), 0.0f)).x) + -0.5f) * _7034));
                                        } else {
                                          _7276 = _7251;
                                        }
                                        if (_7118 && (_7049 > 0.0f)) {
                                          _7281 = atan(_6977 / _6969);
                                          _7284 = (_6969 < 0.0f);
                                          _7285 = (_6969 == 0.0f);
                                          _7286 = (_6977 >= 0.0f);
                                          _7287 = (_6977 < 0.0f);
                                          _7309 = (_7276 - (((_7049 * 0.5f) * _7247) * cos(((((_7112 * _7048) - _7117) + select((_7285 && _7286), 1.5707964f, select((_7285 && _7287), -1.5707964f, select((_7284 && _7287), (_7281 + -3.1415927f), select((_7284 && _7286), (_7281 + 3.1415927f), _7281))))) * max(((float)((uint)((uint)(_7044)))), 1.0f)) + _7051)));
                                        } else {
                                          _7309 = _7276;
                                        }
                                        if (_7119 && (_7068 > 0.0f)) {
                                          _7317 = max(_7309, ((_7245 * _7068) - _7112));
                                        } else {
                                          _7317 = _7309;
                                        }
                                        _7319 = max(_7031, 0.0001f);
                                        // [sem: expr_sat]
                                        _7325 = saturate((((_7030 - (_7246 * _7056)) + _7317) + _7319) / (_7319 * 2.0f));
                                        _7330 = 1.0f - ((_7325 * _7325) * (3.0f - (_7325 * 2.0f)));
                                        if (!((_7330 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_7039 <= 0.0f)) || (_7330 <= 0.0f)))) {
                                          _7338 = _time.x * _7058;
                                          _7342 = max(_7038, 0.0001f);
                                          // [sem: expr_sat]
                                          _7366 = saturate(_7330 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7338 * _7061) + _7035) + (_7342 * _7248)), (((_7338 * _7062) + _7036) + (_7342 * _7249)), (((_7338 * _7063) + _7040) + (_7342 * _7250))), 0.0f)).x) * _7039) * saturate(1.0f - abs((_7330 * 2.0f) + -1.0f))));
                                        } else {
                                          _7366 = _7330;  // [sem: expr_sat]
                                        }
                                        _7371 = (((_7000 * _7029) * _7366) + _6941);
                                      } else {
                                        _7371 = _6941;
                                      }
                                    } else {
                                      _7371 = _6941;
                                    }
                                  }
                                } else {
                                  _7371 = _6941;
                                }
                              } else {
                                _7371 = _6941;
                              }
                            } else {
                              _7371 = _6941;
                            }
                          } else {
                            _7371 = _6941;
                          }
                          _7372 = (int)(_6942) + (int)(1);
                          if ((uint)_7372 < (uint)16) {
                            _6941 = _7371;
                            _6942 = _7372;
                            continue;
                          } else {
                            _7375 = _7371;
                          }
                        } else {
                          _7375 = _6941;
                        }
                        _7378 = saturate(_7375);  // [sem: _7375_sat]
                        break;
                      }
                    } else {
                      _7378 = 0.0f;  // [sem: _7375_sat]
                    }
                    _7380 = saturate(_7378 + _6929);  // [sem: expr_sat]
                    _7398 = ((((exp2((((_6718 * -0.0072134747f) * _6719) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_7378 + _6928) - _7380)) + _7380) * _6719) + _6718);
                    _7399 = _6723 + _6719;
                    _7400 = _6724 + _6720;
                    _7401 = _6725 + _6721;
                    _7402 = _6726 + _6722;
                    _7403 = _6719 * 1.3f;
                    _7404 = _6720 * 1.3f;
                    _7405 = _6721 * 1.3f;
                    _7406 = _6722 * 1.3f;
                    _7407 = (int)(_6727) + (int)(1);
                    if ((uint)_7407 < (uint)6) {
                      _6718 = _7398;
                      _6719 = _7403;
                      _6720 = _7404;
                      _6721 = _7405;
                      _6722 = _7406;
                      _6723 = _7399;
                      _6724 = _7400;
                      _6725 = _7401;
                      _6726 = _7402;
                      _6727 = _7407;
                      continue;
                    } else {
                      _7410 = _7398;
                    }
                  } else {
                    bool __branch_chain_6768;
                    if (!((_6723 > _6704) && (_6742 > (_cloudThickness + _cloudAltitude)))) {
                      _7398 = _6718;
                      __branch_chain_6768 = true;
                    } else {
                      if (!(dot(float3(_6724, _6732, _6726), float3(_6311, _6312, _6313)) >= 0.0f)) {
                        _7398 = _6718;
                        __branch_chain_6768 = true;
                      } else {
                        _7410 = _6718;
                        __branch_chain_6768 = false;
                      }
                    }
                    if (__branch_chain_6768) {
                      _7399 = _6723 + _6719;
                      _7400 = _6724 + _6720;
                      _7401 = _6725 + _6721;
                      _7402 = _6726 + _6722;
                      _7403 = _6719 * 1.3f;
                      _7404 = _6720 * 1.3f;
                      _7405 = _6721 * 1.3f;
                      _7406 = _6722 * 1.3f;
                      _7407 = (int)(_6727) + (int)(1);
                      if ((uint)_7407 < (uint)6) {
                        _6718 = _7398;
                        _6719 = _7403;
                        _6720 = _7404;
                        _6721 = _7405;
                        _6722 = _7406;
                        _6723 = _7399;
                        _6724 = _7400;
                        _6725 = _7401;
                        _6726 = _7402;
                        _6727 = _7407;
                        continue;
                      } else {
                        _7410 = _7398;
                      }
                    }
                  }
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                  _7440 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_5418 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_5420 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _7444 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                  _7445 = _5418 + 50.0f;
                  _7446 = _5419 + 200.0f;
                  _7447 = _7445 - _viewPos.x;
                  _7448 = _5420 - _viewPos.z;
                  _7452 = sqrt((_7447 * _7447) + (_7448 * _7448));
                  _7457 = _cloudAltitude - (max(((_7452 * _7452) + -400000.0f), 0.0f) * 1e-06f);
                  _7460 = _cloudDetailScale * 0.004f;
                  _7463 = _cloudBaseScale * 0.0004f;
                  _7464 = _earthRadius + _7446;
                  _7466 = _7464 * _7464;
                  _7472 = ((_6741 - _7457) + sqrt(((_7445 * _7445) + _5506) + _7466)) / _cloudThickness;
                  if (!((_7472 < 0.0f) || (_7472 > 1.0f))) {
                    _7496 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _7497 = _7446 - _7457;
                    _7513 = _7460 / _7463;
                    _7514 = _7513 * _7463;
                    _7516 = _7513 * _7496;
                    _7528 = saturate(max((_7452 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _7532 = (4.0f - (_7528 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _7536 = _7514 * 4.355f;
                    _7553 = 1.0f - sqrt(saturate((1.0f - _7472) * 1.4285715f));
                    _7575 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7460 * _7445) - (_7514 * _cloudScroll.x)), ((_7497 * _7460) - _7516), ((_7460 * _5420) - (_7514 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_7528 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7532 * _7445) - (_7536 * _cloudScroll.x)), ((_7532 * _7497) - (_7516 * 4.355f)), ((_7532 * _5420) - (_7536 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_7472 * 4.0f) * 0.8f) + 0.2f);
                    _7582 = (saturate(((saturate(saturate(((_7440.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7463 * (_7445 - _cloudScroll.x)), ((_7463 * _7497) - _7496), (_7463 * (_5420 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_7553 * 0.5f), ((_7553 * _7553) * _7553))) * saturate(_7472 * 10.0f)) - _7575) / (1.0f - _7575)) * _cloudAlpha);
                  } else {
                    _7582 = 0.0f;
                  }
                  _7584 = (_cloudFadeRange > 1e-05f);
                  if (_7584) {
                    _7594 = saturate(((_7452 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _7594 = 1.0f;  // [sem: expr_sat]
                  }
                  _7598 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                  if (!_7598) {
                    _7601 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _7603 = 0.0f;
                    _7604 = 0;
                    while(true) {
                      if ((uint)_7604 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_7604 & 16) > (uint)15)) {
                          _7612 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[0].x;
                          _7613 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[1].x;
                          _7614 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[2].x;
                          _7616 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[0].y;
                          _7617 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[1].y;
                          _7618 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[2].y;
                          _7620 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[0].z;
                          _7621 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[1].z;
                          _7622 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[2].z;
                          _7624 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[0].w;
                          _7625 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[1].w;
                          _7626 = __3__37__0__0__g_cloudDensityVolumes[_7604]._relativeWorldToLocal[2].w;
                          _7630 = mad(_7620, _5420, mad(_7616, _7446, (_7612 * _7445))) + _7624;
                          _7634 = mad(_7621, _5420, mad(_7617, _7446, (_7613 * _7445))) + _7625;
                          _7638 = mad(_7622, _5420, mad(_7618, _7446, (_7614 * _7445))) + _7626;
                          _7640 = abs(_7634);
                          _7646 = max((abs(_7630) + -0.5f), max((_7640 + -0.5f), (abs(_7638) + -0.5f)));
                          if (!(_7646 >= 0.0f)) {
                            _7650 = __3__37__0__0__g_cloudDensityVolumes[_7604]._shapeParameter.y;
                            _7653 = max((saturate(_7650) * 0.5f), 0.0001f);
                            _7656 = saturate((_7653 + _7646) / _7653);  // [sem: expr_sat]
                            _7661 = 1.0f - ((_7656 * _7656) * (3.0f - (_7656 * 2.0f)));
                            if (!(_7661 <= 0.0f)) {
                              if (!(_7601) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7630 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7634 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7638 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7604)) << 3))), 0))).x) > 0.5f)) {
                                _7690 = __3__37__0__0__g_cloudDensityVolumes[_7604]._shapeParameter.x;
                                _7691 = __3__37__0__0__g_cloudDensityVolumes[_7604]._shapeParameter.z;
                                _7692 = __3__37__0__0__g_cloudDensityVolumes[_7604]._shapeParameter.w;
                                _7694 = __3__37__0__0__g_cloudDensityVolumes[_7604]._macroNoiseParameter.x;
                                _7695 = __3__37__0__0__g_cloudDensityVolumes[_7604]._macroNoiseParameter.y;
                                _7696 = __3__37__0__0__g_cloudDensityVolumes[_7604]._macroNoiseParameter.z;
                                _7697 = __3__37__0__0__g_cloudDensityVolumes[_7604]._macroNoiseParameter.w;
                                _7699 = __3__37__0__0__g_cloudDensityVolumes[_7604]._detailNoiseParameter.x;
                                _7700 = __3__37__0__0__g_cloudDensityVolumes[_7604]._detailNoiseParameter.y;
                                _7701 = __3__37__0__0__g_cloudDensityVolumes[_7604]._detailNoiseParameter.z;
                                _7702 = __3__37__0__0__g_cloudDensityVolumes[_7604]._detailNoiseParameter.w;
                                _7704 = __3__37__0__0__g_cloudDensityVolumes[_7604]._modeParameter.x;
                                _7705 = __3__37__0__0__g_cloudDensityVolumes[_7604]._modeParameter.y;
                                _7707 = __3__37__0__0__g_cloudDensityVolumes[_7604]._vortexParameter.x;
                                _7708 = __3__37__0__0__g_cloudDensityVolumes[_7604]._vortexParameter.y;
                                _7709 = __3__37__0__0__g_cloudDensityVolumes[_7604]._vortexParameter.z;
                                _7710 = __3__37__0__0__g_cloudDensityVolumes[_7604]._vortexParameter.w;
                                _7712 = __3__37__0__0__g_cloudDensityVolumes[_7604]._spiralParameter.x;
                                _7713 = __3__37__0__0__g_cloudDensityVolumes[_7604]._spiralParameter.y;
                                _7714 = __3__37__0__0__g_cloudDensityVolumes[_7604]._spiralParameter.z;
                                _7715 = __3__37__0__0__g_cloudDensityVolumes[_7604]._spiralParameter.w;
                                _7717 = __3__37__0__0__g_cloudDensityVolumes[_7604]._animationParameter.x;
                                _7718 = __3__37__0__0__g_cloudDensityVolumes[_7604]._animationParameter.y;
                                _7719 = __3__37__0__0__g_cloudDensityVolumes[_7604]._animationParameter.z;
                                _7720 = __3__37__0__0__g_cloudDensityVolumes[_7604]._animationParameter.w;
                                _7722 = __3__37__0__0__g_cloudDensityVolumes[_7604]._flowParameter.x;
                                _7723 = __3__37__0__0__g_cloudDensityVolumes[_7604]._flowParameter.y;
                                _7724 = __3__37__0__0__g_cloudDensityVolumes[_7604]._flowParameter.z;
                                _7726 = __3__37__0__0__g_cloudDensityVolumes[_7604]._tornadoParameter.x;
                                _7727 = __3__37__0__0__g_cloudDensityVolumes[_7604]._tornadoParameter.y;
                                _7728 = __3__37__0__0__g_cloudDensityVolumes[_7604]._tornadoParameter.z;
                                _7729 = __3__37__0__0__g_cloudDensityVolumes[_7604]._tornadoParameter.w;
                                if (_7601) {
                                  _7773 = sqrt((_7638 * _7638) + (_7630 * _7630)) * 2.0f;
                                  _7777 = saturate(1.0f - (_7773 / max(_7708, 0.0001f)));  // [sem: expr_sat]
                                  _7778 = _time.x * _7720;
                                  _7779 = (_7704 == 1);
                                  _7780 = (_7704 == 2);
                                  if (_7779) {
                                    _7857 = exp2(log2(_7777) * max(_7715, 0.0001f));
                                    _7859 = max(_7714, 0.0001f);
                                    _7863 = _7634 / (((max(_7713, 0.0001f) - _7859) * _7857) + _7859);
                                    _7870 = (((_7777 * _7777) * _7707) * ((_7773 * _7709) + _7634)) - (_7777 * _7778);
                                    _7871 = sin(_7870);
                                    _7872 = cos(_7870);
                                    _7875 = (_7872 * _7630) - (_7871 * _7638);
                                    _7878 = (_7872 * _7638) + (_7871 * _7630);
                                    if (_7780) {
                                      _7880 = 0.0f;
                                      _7881 = 1.0f;
                                      _7882 = _7857;
                                      _7883 = _7777;
                                      _7884 = _7875;
                                      _7885 = _7863;
                                      _7886 = _7878;
                                      _7906 = _7881;
                                      _7907 = _7882;
                                      _7908 = _7883;
                                      _7909 = _7884;
                                      _7910 = _7885;
                                      _7911 = _7886;
                                      _7912 = max(_7880, ((_7640 * 2.0f) + -1.0f));
                                    } else {
                                      _7891 = _7857;
                                      _7892 = _7875;
                                      _7893 = _7863;
                                      _7894 = _7878;
                                      _7895 = _7892 * 2.0f;
                                      _7896 = _7893 * 2.0f;
                                      _7897 = _7894 * 2.0f;
                                      _7906 = 1.0f;
                                      _7907 = _7891;
                                      _7908 = _7777;
                                      _7909 = _7892;
                                      _7910 = _7893;
                                      _7911 = _7894;
                                      _7912 = (sqrt(((_7896 * _7896) + (_7895 * _7895)) + (_7897 * _7897)) + -1.0f);
                                    }
                                  } else {
                                    if (_7780) {
                                      _7784 = saturate(_7634 + 0.5f);  // [sem: expr_sat]
                                      _7790 = max(_7726, 0.0001f);
                                      _7793 = ((max(_7727, 0.0001f) - _7790) * exp2(log2(_7784) * max(_7728, 0.0001f))) + _7790;
                                      _7795 = atan(_7638 / _7630);
                                      _7798 = (_7630 < 0.0f);
                                      _7799 = (_7630 == 0.0f);
                                      _7800 = (_7638 >= 0.0f);
                                      _7801 = (_7638 < 0.0f);
                                      _7811 = max(((float)((uint)((uint)(_7705)))), 1.0f);
                                      _7812 = _7784 * _7709;
                                      _7823 = _7793 * _7702;
                                      _7825 = max((_7793 - _7823), 0.0f);
                                      _7826 = _7773 - _7825;
                                      _7827 = _7825 * (acos(min(max(cos(((((_7812 * -6.2831855f) - _7778) + select((_7799 && _7800), 1.5707964f, select((_7799 && _7801), -1.5707964f, select((_7798 && _7801), (_7795 + -3.1415927f), select((_7798 && _7800), (_7795 + 3.1415927f), _7795))))) * _7811) + _7712), -1.0f), 1.0f)) / _7811);
                                      _7832 = _7773 - _7793;
                                      _7841 = saturate(1.0f - (_7773 / _7793));  // [sem: expr_sat]
                                      _7844 = ((_7841 + _7812) * _7707) - _7778;
                                      _7845 = sin(_7844);
                                      _7846 = cos(_7844);
                                      _7880 = ((saturate(_7710) * (((-0.0f - _7832) - _7823) + sqrt((_7826 * _7826) + (_7827 * _7827)))) + _7832);
                                      _7881 = _7793;
                                      _7882 = 0.0f;
                                      _7883 = _7841;
                                      _7884 = ((_7846 * _7630) - (_7845 * _7638));
                                      _7885 = _7634;
                                      _7886 = ((_7846 * _7638) + (_7845 * _7630));
                                      _7906 = _7881;
                                      _7907 = _7882;
                                      _7908 = _7883;
                                      _7909 = _7884;
                                      _7910 = _7885;
                                      _7911 = _7886;
                                      _7912 = max(_7880, ((_7640 * 2.0f) + -1.0f));
                                    } else {
                                      _7891 = 0.0f;
                                      _7892 = _7630;
                                      _7893 = _7634;
                                      _7894 = _7638;
                                      _7895 = _7892 * 2.0f;
                                      _7896 = _7893 * 2.0f;
                                      _7897 = _7894 * 2.0f;
                                      _7906 = 1.0f;
                                      _7907 = _7891;
                                      _7908 = _7777;
                                      _7909 = _7892;
                                      _7910 = _7893;
                                      _7911 = _7894;
                                      _7912 = (sqrt(((_7896 * _7896) + (_7895 * _7895)) + (_7897 * _7897)) + -1.0f);
                                    }
                                  }
                                  if (_7695 > 0.0f) {
                                    _7915 = _time.x * _7718;
                                    _7919 = max(_7694, 0.0001f);
                                    _7937 = (_7912 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7915 * _7722) + _7696) + (_7919 * _7909)), (((_7915 * _7723) + _7697) + (_7919 * _7910)), (((_7915 * _7724) + _7701) + (_7919 * _7911))), 0.0f)).x) + -0.5f) * _7695));
                                  } else {
                                    _7937 = _7912;
                                  }
                                  if (_7779 && (_7710 > 0.0f)) {
                                    _7942 = atan(_7638 / _7630);
                                    _7945 = (_7630 < 0.0f);
                                    _7946 = (_7630 == 0.0f);
                                    _7947 = (_7638 >= 0.0f);
                                    _7948 = (_7638 < 0.0f);
                                    _7970 = (_7937 - (((_7710 * 0.5f) * _7908) * cos(((((_7773 * _7709) - _7778) + select((_7946 && _7947), 1.5707964f, select((_7946 && _7948), -1.5707964f, select((_7945 && _7948), (_7942 + -3.1415927f), select((_7945 && _7947), (_7942 + 3.1415927f), _7942))))) * max(((float)((uint)((uint)(_7705)))), 1.0f)) + _7712)));
                                  } else {
                                    _7970 = _7937;
                                  }
                                  if (_7780 && (_7729 > 0.0f)) {
                                    _7978 = max(_7970, ((_7906 * _7729) - _7773));
                                  } else {
                                    _7978 = _7970;
                                  }
                                  _7980 = max(_7692, 0.0001f);
                                  _7986 = saturate((((_7691 - (_7907 * _7717)) + _7978) + _7980) / (_7980 * 2.0f));  // [sem: expr_sat]
                                  _7991 = 1.0f - ((_7986 * _7986) * (3.0f - (_7986 * 2.0f)));
                                  if (!((_7991 >= 1.0f) || (((_7444 == 1) || (_7700 <= 0.0f)) || (_7991 <= 0.0f)))) {
                                    _8000 = _time.x * _7719;
                                    _8004 = max(_7699, 0.0001f);
                                    // [sem: expr_sat]
                                    _8028 = saturate(_7991 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8000 * _7722) + _7696) + (_8004 * _7909)), (((_8000 * _7723) + _7697) + (_8004 * _7910)), (((_8000 * _7724) + _7701) + (_8004 * _7911))), 0.0f)).x) * _7700) * saturate(1.0f - abs((_7991 * 2.0f) + -1.0f))));
                                  } else {
                                    _8028 = _7991;  // [sem: expr_sat]
                                  }
                                  _8033 = (((_7661 * _7690) * _8028) + _7603);
                                } else {
                                  _7735 = (max(_7695, 0.0f) * 0.5f) + (max(_7692, 0.0001f) - _7691);
                                  if (_7704 == 1) {
                                    _7757 = (((_7735 + 1.001f) + max(_7717, 0.0f)) + (max(_7710, 0.0f) * 0.5f));
                                    _7758 = (1.0f / max(max(_7713, _7714), 0.0001f));
                                  } else {
                                    if (_7704 == 2) {
                                      _7757 = ((_7735 + 0.001f) + max(max(_7726, _7727), 0.0001f));
                                      _7758 = 0.0f;
                                    } else {
                                      _7757 = (_7735 + 1.001f);
                                      _7758 = 1.0f;
                                    }
                                  }
                                  _7759 = _7757 * 0.5f;
                                  _7760 = _7758 * _7634;
                                  if (_7759 > 0.0f) {
                                    if (dot(float3(_7630, _7760, _7638), float3(_7630, _7760, _7638)) < (_7759 * _7759)) {
                                      _7773 = sqrt((_7638 * _7638) + (_7630 * _7630)) * 2.0f;
                                      _7777 = saturate(1.0f - (_7773 / max(_7708, 0.0001f)));  // [sem: expr_sat]
                                      _7778 = _time.x * _7720;
                                      _7779 = (_7704 == 1);
                                      _7780 = (_7704 == 2);
                                      if (_7779) {
                                        _7857 = exp2(log2(_7777) * max(_7715, 0.0001f));
                                        _7859 = max(_7714, 0.0001f);
                                        _7863 = _7634 / (((max(_7713, 0.0001f) - _7859) * _7857) + _7859);
                                        _7870 = (((_7777 * _7777) * _7707) * ((_7773 * _7709) + _7634)) - (_7777 * _7778);
                                        _7871 = sin(_7870);
                                        _7872 = cos(_7870);
                                        _7875 = (_7872 * _7630) - (_7871 * _7638);
                                        _7878 = (_7872 * _7638) + (_7871 * _7630);
                                        if (_7780) {
                                          _7880 = 0.0f;
                                          _7881 = 1.0f;
                                          _7882 = _7857;
                                          _7883 = _7777;
                                          _7884 = _7875;
                                          _7885 = _7863;
                                          _7886 = _7878;
                                          _7906 = _7881;
                                          _7907 = _7882;
                                          _7908 = _7883;
                                          _7909 = _7884;
                                          _7910 = _7885;
                                          _7911 = _7886;
                                          _7912 = max(_7880, ((_7640 * 2.0f) + -1.0f));
                                        } else {
                                          _7891 = _7857;
                                          _7892 = _7875;
                                          _7893 = _7863;
                                          _7894 = _7878;
                                          _7895 = _7892 * 2.0f;
                                          _7896 = _7893 * 2.0f;
                                          _7897 = _7894 * 2.0f;
                                          _7906 = 1.0f;
                                          _7907 = _7891;
                                          _7908 = _7777;
                                          _7909 = _7892;
                                          _7910 = _7893;
                                          _7911 = _7894;
                                          _7912 = (sqrt(((_7896 * _7896) + (_7895 * _7895)) + (_7897 * _7897)) + -1.0f);
                                        }
                                      } else {
                                        if (_7780) {
                                          _7784 = saturate(_7634 + 0.5f);  // [sem: expr_sat]
                                          _7790 = max(_7726, 0.0001f);
                                          _7793 = ((max(_7727, 0.0001f) - _7790) * exp2(log2(_7784) * max(_7728, 0.0001f))) + _7790;
                                          _7795 = atan(_7638 / _7630);
                                          _7798 = (_7630 < 0.0f);
                                          _7799 = (_7630 == 0.0f);
                                          _7800 = (_7638 >= 0.0f);
                                          _7801 = (_7638 < 0.0f);
                                          _7811 = max(((float)((uint)((uint)(_7705)))), 1.0f);
                                          _7812 = _7784 * _7709;
                                          _7823 = _7793 * _7702;
                                          _7825 = max((_7793 - _7823), 0.0f);
                                          _7826 = _7773 - _7825;
                                          _7827 = _7825 * (acos(min(max(cos(((((_7812 * -6.2831855f) - _7778) + select((_7799 && _7800), 1.5707964f, select((_7799 && _7801), -1.5707964f, select((_7798 && _7801), (_7795 + -3.1415927f), select((_7798 && _7800), (_7795 + 3.1415927f), _7795))))) * _7811) + _7712), -1.0f), 1.0f)) / _7811);
                                          _7832 = _7773 - _7793;
                                          _7841 = saturate(1.0f - (_7773 / _7793));  // [sem: expr_sat]
                                          _7844 = ((_7841 + _7812) * _7707) - _7778;
                                          _7845 = sin(_7844);
                                          _7846 = cos(_7844);
                                          _7880 = ((saturate(_7710) * (((-0.0f - _7832) - _7823) + sqrt((_7826 * _7826) + (_7827 * _7827)))) + _7832);
                                          _7881 = _7793;
                                          _7882 = 0.0f;
                                          _7883 = _7841;
                                          _7884 = ((_7846 * _7630) - (_7845 * _7638));
                                          _7885 = _7634;
                                          _7886 = ((_7846 * _7638) + (_7845 * _7630));
                                          _7906 = _7881;
                                          _7907 = _7882;
                                          _7908 = _7883;
                                          _7909 = _7884;
                                          _7910 = _7885;
                                          _7911 = _7886;
                                          _7912 = max(_7880, ((_7640 * 2.0f) + -1.0f));
                                        } else {
                                          _7891 = 0.0f;
                                          _7892 = _7630;
                                          _7893 = _7634;
                                          _7894 = _7638;
                                          _7895 = _7892 * 2.0f;
                                          _7896 = _7893 * 2.0f;
                                          _7897 = _7894 * 2.0f;
                                          _7906 = 1.0f;
                                          _7907 = _7891;
                                          _7908 = _7777;
                                          _7909 = _7892;
                                          _7910 = _7893;
                                          _7911 = _7894;
                                          _7912 = (sqrt(((_7896 * _7896) + (_7895 * _7895)) + (_7897 * _7897)) + -1.0f);
                                        }
                                      }
                                      if (_7695 > 0.0f) {
                                        _7915 = _time.x * _7718;
                                        _7919 = max(_7694, 0.0001f);
                                        _7937 = (_7912 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7915 * _7722) + _7696) + (_7919 * _7909)), (((_7915 * _7723) + _7697) + (_7919 * _7910)), (((_7915 * _7724) + _7701) + (_7919 * _7911))), 0.0f)).x) + -0.5f) * _7695));
                                      } else {
                                        _7937 = _7912;
                                      }
                                      if (_7779 && (_7710 > 0.0f)) {
                                        _7942 = atan(_7638 / _7630);
                                        _7945 = (_7630 < 0.0f);
                                        _7946 = (_7630 == 0.0f);
                                        _7947 = (_7638 >= 0.0f);
                                        _7948 = (_7638 < 0.0f);
                                        _7970 = (_7937 - (((_7710 * 0.5f) * _7908) * cos(((((_7773 * _7709) - _7778) + select((_7946 && _7947), 1.5707964f, select((_7946 && _7948), -1.5707964f, select((_7945 && _7948), (_7942 + -3.1415927f), select((_7945 && _7947), (_7942 + 3.1415927f), _7942))))) * max(((float)((uint)((uint)(_7705)))), 1.0f)) + _7712)));
                                      } else {
                                        _7970 = _7937;
                                      }
                                      if (_7780 && (_7729 > 0.0f)) {
                                        _7978 = max(_7970, ((_7906 * _7729) - _7773));
                                      } else {
                                        _7978 = _7970;
                                      }
                                      _7980 = max(_7692, 0.0001f);
                                      _7986 = saturate((((_7691 - (_7907 * _7717)) + _7978) + _7980) / (_7980 * 2.0f));  // [sem: expr_sat]
                                      _7991 = 1.0f - ((_7986 * _7986) * (3.0f - (_7986 * 2.0f)));
                                      if (!((_7991 >= 1.0f) || (((_7444 == 1) || (_7700 <= 0.0f)) || (_7991 <= 0.0f)))) {
                                        _8000 = _time.x * _7719;
                                        _8004 = max(_7699, 0.0001f);
                                        // [sem: expr_sat]
                                        _8028 = saturate(_7991 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8000 * _7722) + _7696) + (_8004 * _7909)), (((_8000 * _7723) + _7697) + (_8004 * _7910)), (((_8000 * _7724) + _7701) + (_8004 * _7911))), 0.0f)).x) * _7700) * saturate(1.0f - abs((_7991 * 2.0f) + -1.0f))));
                                      } else {
                                        _8028 = _7991;  // [sem: expr_sat]
                                      }
                                      _8033 = (((_7661 * _7690) * _8028) + _7603);
                                    } else {
                                      _8033 = _7603;
                                    }
                                  } else {
                                    _8033 = _7603;
                                  }
                                }
                              } else {
                                _8033 = _7603;
                              }
                            } else {
                              _8033 = _7603;
                            }
                          } else {
                            _8033 = _7603;
                          }
                        } else {
                          _8033 = _7603;
                        }
                        _8034 = (int)(_7604) + (int)(1);
                        if ((uint)_8034 < (uint)16) {
                          _7603 = _8033;
                          _7604 = _8034;
                          continue;
                        } else {
                          _8037 = _8033;
                        }
                      } else {
                        _8037 = _7603;
                      }
                      _8040 = saturate(_8037);  // [sem: _8037_sat]
                      break;
                    }
                  } else {
                    _8040 = 0.0f;  // [sem: _8037_sat]
                  }
                  _8043 = _5420 + -50.0f;
                  _8044 = _5418 - _viewPos.x;
                  _8045 = _8043 - _viewPos.z;
                  _8049 = sqrt((_8044 * _8044) + (_8045 * _8045));
                  _8054 = _cloudAltitude - (max(((_8049 * _8049) + -400000.0f), 0.0f) * 1e-06f);
                  _8061 = ((sqrt(((_8043 * _8043) + _5504) + _7466) - _earthRadius) - _8054) / _cloudThickness;
                  if (!((_8061 < 0.0f) || (_8061 > 1.0f))) {
                    _8085 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _8086 = _7446 - _8054;
                    _8102 = _7460 / _7463;
                    _8103 = _8102 * _7463;
                    _8105 = _8102 * _8085;
                    _8117 = saturate(max((_8049 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8121 = (4.0f - (_8117 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _8125 = _8103 * 4.355f;
                    _8142 = 1.0f - sqrt(saturate((1.0f - _8061) * 1.4285715f));
                    _8164 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7460 * _5418) - (_8103 * _cloudScroll.x)), ((_8086 * _7460) - _8105), ((_7460 * _8043) - (_8103 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_8117 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8121 * _5418) - (_8125 * _cloudScroll.x)), ((_8121 * _8086) - (_8105 * 4.355f)), ((_8121 * _8043) - (_8125 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_8061 * 4.0f) * 0.8f) + 0.2f);
                    _8171 = (saturate(((saturate(saturate(((_7440.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7463 * (_5418 - _cloudScroll.x)), ((_8086 * _7463) - _8085), (_7463 * (_8043 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_8142 * 0.5f), ((_8142 * _8142) * _8142))) * saturate(_8061 * 10.0f)) - _8164) / (1.0f - _8164)) * _cloudAlpha);
                  } else {
                    _8171 = 0.0f;
                  }
                  if (_7584) {
                    _8181 = saturate(((_8049 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _8181 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_7598) {
                    _8185 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _8187 = 0.0f;
                    _8188 = 0;
                    while(true) {
                      if ((uint)_8188 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_8188 & 16) > (uint)15)) {
                          _8196 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[0].x;
                          _8197 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[1].x;
                          _8198 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[2].x;
                          _8200 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[0].y;
                          _8201 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[1].y;
                          _8202 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[2].y;
                          _8204 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[0].z;
                          _8205 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[1].z;
                          _8206 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[2].z;
                          _8208 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[0].w;
                          _8209 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[1].w;
                          _8210 = __3__37__0__0__g_cloudDensityVolumes[_8188]._relativeWorldToLocal[2].w;
                          _8214 = mad(_8204, _8043, mad(_8200, _7446, (_8196 * _5418))) + _8208;
                          _8218 = mad(_8205, _8043, mad(_8201, _7446, (_8197 * _5418))) + _8209;
                          _8222 = mad(_8206, _8043, mad(_8202, _7446, (_8198 * _5418))) + _8210;
                          _8224 = abs(_8218);
                          _8230 = max((abs(_8214) + -0.5f), max((_8224 + -0.5f), (abs(_8222) + -0.5f)));
                          if (!(_8230 >= 0.0f)) {
                            _8234 = __3__37__0__0__g_cloudDensityVolumes[_8188]._shapeParameter.y;
                            _8237 = max((saturate(_8234) * 0.5f), 0.0001f);
                            _8240 = saturate((_8237 + _8230) / _8237);  // [sem: expr_sat]
                            _8245 = 1.0f - ((_8240 * _8240) * (3.0f - (_8240 * 2.0f)));
                            if (!(_8245 <= 0.0f)) {
                              if (!(_8185) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8214 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8218 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8222 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8188)) << 3))), 0))).x) > 0.5f)) {
                                _8274 = __3__37__0__0__g_cloudDensityVolumes[_8188]._shapeParameter.x;
                                _8275 = __3__37__0__0__g_cloudDensityVolumes[_8188]._shapeParameter.z;
                                _8276 = __3__37__0__0__g_cloudDensityVolumes[_8188]._shapeParameter.w;
                                _8278 = __3__37__0__0__g_cloudDensityVolumes[_8188]._macroNoiseParameter.x;
                                _8279 = __3__37__0__0__g_cloudDensityVolumes[_8188]._macroNoiseParameter.y;
                                _8280 = __3__37__0__0__g_cloudDensityVolumes[_8188]._macroNoiseParameter.z;
                                _8281 = __3__37__0__0__g_cloudDensityVolumes[_8188]._macroNoiseParameter.w;
                                _8283 = __3__37__0__0__g_cloudDensityVolumes[_8188]._detailNoiseParameter.x;
                                _8284 = __3__37__0__0__g_cloudDensityVolumes[_8188]._detailNoiseParameter.y;
                                _8285 = __3__37__0__0__g_cloudDensityVolumes[_8188]._detailNoiseParameter.z;
                                _8286 = __3__37__0__0__g_cloudDensityVolumes[_8188]._detailNoiseParameter.w;
                                _8288 = __3__37__0__0__g_cloudDensityVolumes[_8188]._modeParameter.x;
                                _8289 = __3__37__0__0__g_cloudDensityVolumes[_8188]._modeParameter.y;
                                _8291 = __3__37__0__0__g_cloudDensityVolumes[_8188]._vortexParameter.x;
                                _8292 = __3__37__0__0__g_cloudDensityVolumes[_8188]._vortexParameter.y;
                                _8293 = __3__37__0__0__g_cloudDensityVolumes[_8188]._vortexParameter.z;
                                _8294 = __3__37__0__0__g_cloudDensityVolumes[_8188]._vortexParameter.w;
                                _8296 = __3__37__0__0__g_cloudDensityVolumes[_8188]._spiralParameter.x;
                                _8297 = __3__37__0__0__g_cloudDensityVolumes[_8188]._spiralParameter.y;
                                _8298 = __3__37__0__0__g_cloudDensityVolumes[_8188]._spiralParameter.z;
                                _8299 = __3__37__0__0__g_cloudDensityVolumes[_8188]._spiralParameter.w;
                                _8301 = __3__37__0__0__g_cloudDensityVolumes[_8188]._animationParameter.x;
                                _8302 = __3__37__0__0__g_cloudDensityVolumes[_8188]._animationParameter.y;
                                _8303 = __3__37__0__0__g_cloudDensityVolumes[_8188]._animationParameter.z;
                                _8304 = __3__37__0__0__g_cloudDensityVolumes[_8188]._animationParameter.w;
                                _8306 = __3__37__0__0__g_cloudDensityVolumes[_8188]._flowParameter.x;
                                _8307 = __3__37__0__0__g_cloudDensityVolumes[_8188]._flowParameter.y;
                                _8308 = __3__37__0__0__g_cloudDensityVolumes[_8188]._flowParameter.z;
                                _8310 = __3__37__0__0__g_cloudDensityVolumes[_8188]._tornadoParameter.x;
                                _8311 = __3__37__0__0__g_cloudDensityVolumes[_8188]._tornadoParameter.y;
                                _8312 = __3__37__0__0__g_cloudDensityVolumes[_8188]._tornadoParameter.z;
                                _8313 = __3__37__0__0__g_cloudDensityVolumes[_8188]._tornadoParameter.w;
                                if (_8185) {
                                  _8357 = sqrt((_8222 * _8222) + (_8214 * _8214)) * 2.0f;
                                  _8361 = saturate(1.0f - (_8357 / max(_8292, 0.0001f)));  // [sem: expr_sat]
                                  _8362 = _time.x * _8304;
                                  _8363 = (_8288 == 1);
                                  _8364 = (_8288 == 2);
                                  if (_8363) {
                                    _8441 = exp2(log2(_8361) * max(_8299, 0.0001f));
                                    _8443 = max(_8298, 0.0001f);
                                    _8447 = _8218 / (((max(_8297, 0.0001f) - _8443) * _8441) + _8443);
                                    _8454 = (((_8361 * _8361) * _8291) * ((_8357 * _8293) + _8218)) - (_8361 * _8362);
                                    _8455 = sin(_8454);
                                    _8456 = cos(_8454);
                                    _8459 = (_8456 * _8214) - (_8455 * _8222);
                                    _8462 = (_8456 * _8222) + (_8455 * _8214);
                                    if (_8364) {
                                      _8464 = 0.0f;
                                      _8465 = 1.0f;
                                      _8466 = _8441;
                                      _8467 = _8361;
                                      _8468 = _8459;
                                      _8469 = _8447;
                                      _8470 = _8462;
                                      _8490 = _8465;
                                      _8491 = _8466;
                                      _8492 = _8467;
                                      _8493 = _8468;
                                      _8494 = _8469;
                                      _8495 = _8470;
                                      _8496 = max(_8464, ((_8224 * 2.0f) + -1.0f));
                                    } else {
                                      _8475 = _8441;
                                      _8476 = _8459;
                                      _8477 = _8447;
                                      _8478 = _8462;
                                      _8479 = _8476 * 2.0f;
                                      _8480 = _8477 * 2.0f;
                                      _8481 = _8478 * 2.0f;
                                      _8490 = 1.0f;
                                      _8491 = _8475;
                                      _8492 = _8361;
                                      _8493 = _8476;
                                      _8494 = _8477;
                                      _8495 = _8478;
                                      _8496 = (sqrt(((_8480 * _8480) + (_8479 * _8479)) + (_8481 * _8481)) + -1.0f);
                                    }
                                  } else {
                                    if (_8364) {
                                      _8368 = saturate(_8218 + 0.5f);  // [sem: expr_sat]
                                      _8374 = max(_8310, 0.0001f);
                                      _8377 = ((max(_8311, 0.0001f) - _8374) * exp2(log2(_8368) * max(_8312, 0.0001f))) + _8374;
                                      _8379 = atan(_8222 / _8214);
                                      _8382 = (_8214 < 0.0f);
                                      _8383 = (_8214 == 0.0f);
                                      _8384 = (_8222 >= 0.0f);
                                      _8385 = (_8222 < 0.0f);
                                      _8395 = max(((float)((uint)((uint)(_8289)))), 1.0f);
                                      _8396 = _8368 * _8293;
                                      _8407 = _8377 * _8286;
                                      _8409 = max((_8377 - _8407), 0.0f);
                                      _8410 = _8357 - _8409;
                                      _8411 = _8409 * (acos(min(max(cos(((((_8396 * -6.2831855f) - _8362) + select((_8383 && _8384), 1.5707964f, select((_8383 && _8385), -1.5707964f, select((_8382 && _8385), (_8379 + -3.1415927f), select((_8382 && _8384), (_8379 + 3.1415927f), _8379))))) * _8395) + _8296), -1.0f), 1.0f)) / _8395);
                                      _8416 = _8357 - _8377;
                                      _8425 = saturate(1.0f - (_8357 / _8377));  // [sem: expr_sat]
                                      _8428 = ((_8425 + _8396) * _8291) - _8362;
                                      _8429 = sin(_8428);
                                      _8430 = cos(_8428);
                                      _8464 = ((saturate(_8294) * (((-0.0f - _8416) - _8407) + sqrt((_8410 * _8410) + (_8411 * _8411)))) + _8416);
                                      _8465 = _8377;
                                      _8466 = 0.0f;
                                      _8467 = _8425;
                                      _8468 = ((_8430 * _8214) - (_8429 * _8222));
                                      _8469 = _8218;
                                      _8470 = ((_8430 * _8222) + (_8429 * _8214));
                                      _8490 = _8465;
                                      _8491 = _8466;
                                      _8492 = _8467;
                                      _8493 = _8468;
                                      _8494 = _8469;
                                      _8495 = _8470;
                                      _8496 = max(_8464, ((_8224 * 2.0f) + -1.0f));
                                    } else {
                                      _8475 = 0.0f;
                                      _8476 = _8214;
                                      _8477 = _8218;
                                      _8478 = _8222;
                                      _8479 = _8476 * 2.0f;
                                      _8480 = _8477 * 2.0f;
                                      _8481 = _8478 * 2.0f;
                                      _8490 = 1.0f;
                                      _8491 = _8475;
                                      _8492 = _8361;
                                      _8493 = _8476;
                                      _8494 = _8477;
                                      _8495 = _8478;
                                      _8496 = (sqrt(((_8480 * _8480) + (_8479 * _8479)) + (_8481 * _8481)) + -1.0f);
                                    }
                                  }
                                  if (_8279 > 0.0f) {
                                    _8499 = _time.x * _8302;
                                    _8503 = max(_8278, 0.0001f);
                                    _8521 = (_8496 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8499 * _8306) + _8280) + (_8503 * _8493)), (((_8499 * _8307) + _8281) + (_8503 * _8494)), (((_8499 * _8308) + _8285) + (_8503 * _8495))), 0.0f)).x) + -0.5f) * _8279));
                                  } else {
                                    _8521 = _8496;
                                  }
                                  if (_8363 && (_8294 > 0.0f)) {
                                    _8526 = atan(_8222 / _8214);
                                    _8529 = (_8214 < 0.0f);
                                    _8530 = (_8214 == 0.0f);
                                    _8531 = (_8222 >= 0.0f);
                                    _8532 = (_8222 < 0.0f);
                                    _8554 = (_8521 - (((_8294 * 0.5f) * _8492) * cos(((((_8357 * _8293) - _8362) + select((_8530 && _8531), 1.5707964f, select((_8530 && _8532), -1.5707964f, select((_8529 && _8532), (_8526 + -3.1415927f), select((_8529 && _8531), (_8526 + 3.1415927f), _8526))))) * max(((float)((uint)((uint)(_8289)))), 1.0f)) + _8296)));
                                  } else {
                                    _8554 = _8521;
                                  }
                                  if (_8364 && (_8313 > 0.0f)) {
                                    _8562 = max(_8554, ((_8490 * _8313) - _8357));
                                  } else {
                                    _8562 = _8554;
                                  }
                                  _8564 = max(_8276, 0.0001f);
                                  _8570 = saturate((((_8275 - (_8491 * _8301)) + _8562) + _8564) / (_8564 * 2.0f));  // [sem: expr_sat]
                                  _8575 = 1.0f - ((_8570 * _8570) * (3.0f - (_8570 * 2.0f)));
                                  if (!((_8575 >= 1.0f) || (((_7444 == 1) || (_8284 <= 0.0f)) || (_8575 <= 0.0f)))) {
                                    _8584 = _time.x * _8303;
                                    _8588 = max(_8283, 0.0001f);
                                    // [sem: expr_sat]
                                    _8612 = saturate(_8575 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8584 * _8306) + _8280) + (_8588 * _8493)), (((_8584 * _8307) + _8281) + (_8588 * _8494)), (((_8584 * _8308) + _8285) + (_8588 * _8495))), 0.0f)).x) * _8284) * saturate(1.0f - abs((_8575 * 2.0f) + -1.0f))));
                                  } else {
                                    _8612 = _8575;  // [sem: expr_sat]
                                  }
                                  _8617 = (((_8245 * _8274) * _8612) + _8187);
                                } else {
                                  _8319 = (max(_8279, 0.0f) * 0.5f) + (max(_8276, 0.0001f) - _8275);
                                  if (_8288 == 1) {
                                    _8341 = (((_8319 + 1.001f) + max(_8301, 0.0f)) + (max(_8294, 0.0f) * 0.5f));
                                    _8342 = (1.0f / max(max(_8297, _8298), 0.0001f));
                                  } else {
                                    if (_8288 == 2) {
                                      _8341 = ((_8319 + 0.001f) + max(max(_8310, _8311), 0.0001f));
                                      _8342 = 0.0f;
                                    } else {
                                      _8341 = (_8319 + 1.001f);
                                      _8342 = 1.0f;
                                    }
                                  }
                                  _8343 = _8341 * 0.5f;
                                  _8344 = _8342 * _8218;
                                  if (_8343 > 0.0f) {
                                    if (dot(float3(_8214, _8344, _8222), float3(_8214, _8344, _8222)) < (_8343 * _8343)) {
                                      _8357 = sqrt((_8222 * _8222) + (_8214 * _8214)) * 2.0f;
                                      _8361 = saturate(1.0f - (_8357 / max(_8292, 0.0001f)));  // [sem: expr_sat]
                                      _8362 = _time.x * _8304;
                                      _8363 = (_8288 == 1);
                                      _8364 = (_8288 == 2);
                                      if (_8363) {
                                        _8441 = exp2(log2(_8361) * max(_8299, 0.0001f));
                                        _8443 = max(_8298, 0.0001f);
                                        _8447 = _8218 / (((max(_8297, 0.0001f) - _8443) * _8441) + _8443);
                                        _8454 = (((_8361 * _8361) * _8291) * ((_8357 * _8293) + _8218)) - (_8361 * _8362);
                                        _8455 = sin(_8454);
                                        _8456 = cos(_8454);
                                        _8459 = (_8456 * _8214) - (_8455 * _8222);
                                        _8462 = (_8456 * _8222) + (_8455 * _8214);
                                        if (_8364) {
                                          _8464 = 0.0f;
                                          _8465 = 1.0f;
                                          _8466 = _8441;
                                          _8467 = _8361;
                                          _8468 = _8459;
                                          _8469 = _8447;
                                          _8470 = _8462;
                                          _8490 = _8465;
                                          _8491 = _8466;
                                          _8492 = _8467;
                                          _8493 = _8468;
                                          _8494 = _8469;
                                          _8495 = _8470;
                                          _8496 = max(_8464, ((_8224 * 2.0f) + -1.0f));
                                        } else {
                                          _8475 = _8441;
                                          _8476 = _8459;
                                          _8477 = _8447;
                                          _8478 = _8462;
                                          _8479 = _8476 * 2.0f;
                                          _8480 = _8477 * 2.0f;
                                          _8481 = _8478 * 2.0f;
                                          _8490 = 1.0f;
                                          _8491 = _8475;
                                          _8492 = _8361;
                                          _8493 = _8476;
                                          _8494 = _8477;
                                          _8495 = _8478;
                                          _8496 = (sqrt(((_8480 * _8480) + (_8479 * _8479)) + (_8481 * _8481)) + -1.0f);
                                        }
                                      } else {
                                        if (_8364) {
                                          _8368 = saturate(_8218 + 0.5f);  // [sem: expr_sat]
                                          _8374 = max(_8310, 0.0001f);
                                          _8377 = ((max(_8311, 0.0001f) - _8374) * exp2(log2(_8368) * max(_8312, 0.0001f))) + _8374;
                                          _8379 = atan(_8222 / _8214);
                                          _8382 = (_8214 < 0.0f);
                                          _8383 = (_8214 == 0.0f);
                                          _8384 = (_8222 >= 0.0f);
                                          _8385 = (_8222 < 0.0f);
                                          _8395 = max(((float)((uint)((uint)(_8289)))), 1.0f);
                                          _8396 = _8368 * _8293;
                                          _8407 = _8377 * _8286;
                                          _8409 = max((_8377 - _8407), 0.0f);
                                          _8410 = _8357 - _8409;
                                          _8411 = _8409 * (acos(min(max(cos(((((_8396 * -6.2831855f) - _8362) + select((_8383 && _8384), 1.5707964f, select((_8383 && _8385), -1.5707964f, select((_8382 && _8385), (_8379 + -3.1415927f), select((_8382 && _8384), (_8379 + 3.1415927f), _8379))))) * _8395) + _8296), -1.0f), 1.0f)) / _8395);
                                          _8416 = _8357 - _8377;
                                          _8425 = saturate(1.0f - (_8357 / _8377));  // [sem: expr_sat]
                                          _8428 = ((_8425 + _8396) * _8291) - _8362;
                                          _8429 = sin(_8428);
                                          _8430 = cos(_8428);
                                          _8464 = ((saturate(_8294) * (((-0.0f - _8416) - _8407) + sqrt((_8410 * _8410) + (_8411 * _8411)))) + _8416);
                                          _8465 = _8377;
                                          _8466 = 0.0f;
                                          _8467 = _8425;
                                          _8468 = ((_8430 * _8214) - (_8429 * _8222));
                                          _8469 = _8218;
                                          _8470 = ((_8430 * _8222) + (_8429 * _8214));
                                          _8490 = _8465;
                                          _8491 = _8466;
                                          _8492 = _8467;
                                          _8493 = _8468;
                                          _8494 = _8469;
                                          _8495 = _8470;
                                          _8496 = max(_8464, ((_8224 * 2.0f) + -1.0f));
                                        } else {
                                          _8475 = 0.0f;
                                          _8476 = _8214;
                                          _8477 = _8218;
                                          _8478 = _8222;
                                          _8479 = _8476 * 2.0f;
                                          _8480 = _8477 * 2.0f;
                                          _8481 = _8478 * 2.0f;
                                          _8490 = 1.0f;
                                          _8491 = _8475;
                                          _8492 = _8361;
                                          _8493 = _8476;
                                          _8494 = _8477;
                                          _8495 = _8478;
                                          _8496 = (sqrt(((_8480 * _8480) + (_8479 * _8479)) + (_8481 * _8481)) + -1.0f);
                                        }
                                      }
                                      if (_8279 > 0.0f) {
                                        _8499 = _time.x * _8302;
                                        _8503 = max(_8278, 0.0001f);
                                        _8521 = (_8496 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8499 * _8306) + _8280) + (_8503 * _8493)), (((_8499 * _8307) + _8281) + (_8503 * _8494)), (((_8499 * _8308) + _8285) + (_8503 * _8495))), 0.0f)).x) + -0.5f) * _8279));
                                      } else {
                                        _8521 = _8496;
                                      }
                                      if (_8363 && (_8294 > 0.0f)) {
                                        _8526 = atan(_8222 / _8214);
                                        _8529 = (_8214 < 0.0f);
                                        _8530 = (_8214 == 0.0f);
                                        _8531 = (_8222 >= 0.0f);
                                        _8532 = (_8222 < 0.0f);
                                        _8554 = (_8521 - (((_8294 * 0.5f) * _8492) * cos(((((_8357 * _8293) - _8362) + select((_8530 && _8531), 1.5707964f, select((_8530 && _8532), -1.5707964f, select((_8529 && _8532), (_8526 + -3.1415927f), select((_8529 && _8531), (_8526 + 3.1415927f), _8526))))) * max(((float)((uint)((uint)(_8289)))), 1.0f)) + _8296)));
                                      } else {
                                        _8554 = _8521;
                                      }
                                      if (_8364 && (_8313 > 0.0f)) {
                                        _8562 = max(_8554, ((_8490 * _8313) - _8357));
                                      } else {
                                        _8562 = _8554;
                                      }
                                      _8564 = max(_8276, 0.0001f);
                                      _8570 = saturate((((_8275 - (_8491 * _8301)) + _8562) + _8564) / (_8564 * 2.0f));  // [sem: expr_sat]
                                      _8575 = 1.0f - ((_8570 * _8570) * (3.0f - (_8570 * 2.0f)));
                                      if (!((_8575 >= 1.0f) || (((_7444 == 1) || (_8284 <= 0.0f)) || (_8575 <= 0.0f)))) {
                                        _8584 = _time.x * _8303;
                                        _8588 = max(_8283, 0.0001f);
                                        // [sem: expr_sat]
                                        _8612 = saturate(_8575 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8584 * _8306) + _8280) + (_8588 * _8493)), (((_8584 * _8307) + _8281) + (_8588 * _8494)), (((_8584 * _8308) + _8285) + (_8588 * _8495))), 0.0f)).x) * _8284) * saturate(1.0f - abs((_8575 * 2.0f) + -1.0f))));
                                      } else {
                                        _8612 = _8575;  // [sem: expr_sat]
                                      }
                                      _8617 = (((_8245 * _8274) * _8612) + _8187);
                                    } else {
                                      _8617 = _8187;
                                    }
                                  } else {
                                    _8617 = _8187;
                                  }
                                }
                              } else {
                                _8617 = _8187;
                              }
                            } else {
                              _8617 = _8187;
                            }
                          } else {
                            _8617 = _8187;
                          }
                        } else {
                          _8617 = _8187;
                        }
                        _8618 = (int)(_8188) + (int)(1);
                        if ((uint)_8618 < (uint)16) {
                          _8187 = _8617;
                          _8188 = _8618;
                          continue;
                        } else {
                          _8621 = _8617;
                        }
                      } else {
                        _8621 = _8187;
                      }
                      _8624 = saturate(_8621);  // [sem: _8621_sat]
                      break;
                    }
                  } else {
                    _8624 = 0.0f;  // [sem: _8621_sat]
                  }
                  _8631 = max(_6374, (_distanceScale * _7410));
                  _8632 = ((_distanceScale * 20.0f) * (saturate(_8624 + (_8181 * _8171)) + saturate(_8040 + (_7594 * _7582))));
                  break;
                }
              } else {
                _6395 = 0.0f;
                _6396 = 0.0f;
                _6397 = 0;
                while(true) {
                  if ((uint)_6397 < (uint)_5795) {
                    if (!((((int)((uint)(1) << _6397)) & _494) == 0)) {
                      _6406 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[0].x;
                      _6407 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[1].x;
                      _6408 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[2].x;
                      _6410 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[0].y;
                      _6411 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[1].y;
                      _6412 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[2].y;
                      _6414 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[0].z;
                      _6415 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[1].z;
                      _6416 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[2].z;
                      _6418 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[0].w;
                      _6419 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[1].w;
                      _6420 = __3__37__0__0__g_cloudDensityVolumes[_6397]._relativeWorldToLocal[2].w;
                      _6424 = mad(_6414, _5420, mad(_6410, _5419, (_6406 * _5418))) + _6418;
                      _6428 = mad(_6415, _5420, mad(_6411, _5419, (_6407 * _5418))) + _6419;
                      _6432 = mad(_6416, _5420, mad(_6412, _5419, (_6408 * _5418))) + _6420;
                      if (!(((abs(_6424) >= 0.5f) || (abs(_6428) >= 0.5f)) || (abs(_6432) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _6456 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6424 + 0.5f), 0.03125f), 0.96875f), min(max((_6428 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6432 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6397))))) * 0.0625f)), 0.0f);
                        _6462 = max(_6395, _6456.x);
                        _6463 = max(_6396, _6456.y);
                      } else {
                        _6462 = _6395;
                        _6463 = _6396;
                      }
                    } else {
                      _6462 = _6395;
                      _6463 = _6396;
                    }
                    _6464 = (int)(_6397) + (int)(1);
                    if ((uint)_6464 < (uint)16) {
                      _6395 = _6462;
                      _6396 = _6463;
                      _6397 = _6464;
                      continue;
                    } else {
                      _6467 = _6462;
                      _6468 = _6463;
                    }
                  } else {
                    _6467 = _6395;
                    _6468 = _6396;
                  }
                  _6477 = max(_6355, 1e-20f);
                  _8631 = max(_6374, ((log2(max((1.0f - _6467), 0.0019607844f)) * -1.3862944f) / _6477));
                  _8632 = ((log2(max((1.0f - _6468), 0.0019607844f)) * -1.3862944f) / _6477);
                  break;
                }
              }
            } else {
              _8631 = _6374;
              _8632 = _6378;
            }
          }
          _8633 = dot(float3(_5510, _5511, _5512), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _8637 = min(max(_5632, 16.0f), (_atmosphereThickness + -16.0f));
          _8645 = max(_8637, 0.0f);
          _8654 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _8645) * _8645)) / (_earthRadius + _8645);
          if (_8633 > _8654) {
            _8677 = ((exp2(log2(saturate((_8633 - _8654) / (1.0f - _8654))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _8677 = ((exp2(log2(saturate((_8654 - _8633) / (_8654 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _8679 = (exp2(log2(saturate((_8637 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _8682 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8679, _8677), 0.0f);
          _8685 = dot(float3(_5510, _5511, _5512), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_8685 > _8654) {
            _8708 = ((exp2(log2(saturate((_8685 - _8654) / (1.0f - _8654))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _8708 = ((exp2(log2(saturate((_8654 - _8685) / (_8654 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _8709 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8679, _8708), 0.0f);
          if (_5502 > 1e-06f) {
            _8721 = (_5502 / max(_5502, 1e-06f));
          } else {
            _8721 = 1.0f;
          }
          _8730 = ((_5642 + _5365) * 12.5f) + _5361;
          _8731 = ((_5643 + _5366) * 12.5f) + _5362;
          _8732 = ((_5502 + _5367) * 12.5f) + _5379;
          _8733 = ((_6304 + _5368) * 12.5f) + _5364;
          _8734 = _8733 + _8732;
          _8735 = _8682.x + _8730;
          _8742 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _8745 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _8747 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _8754 = _mieAerosolDensity * 2e-05f;
          _8755 = _8754 * (_mieAerosolAbsorption + 1.0f);
          _8765 = _cloudScatteringCoefficient / _distanceScale;
          _8766 = _8765 * (_8631 + _8734);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _8767 = (_8742 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _8769 = _8766 + (_8755 * (_8682.y + _8731));
          _8771 = (_8745 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _8774 = (_8747 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _8780 = exp2(((_8767 * _8735) + _8769) * -1.442695f);
          _8781 = exp2(((_8771 * _8735) + _8769) * -1.442695f);
          _8782 = exp2(((_8774 * _8735) + _8769) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_6_8782 = CloudReddeningFactor(_8766, _dawnDuskFactor, true);
          _8781 *= _rndx_cloud_red_6_8782;
          _8782 *= _rndx_cloud_red_6_8782;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _8795 = ((_8781 * 0.33951f) + (_8780 * 0.61312f)) + (_8782 * 0.04737f);
          _8796 = ((_8781 * 0.91636f) + (_8780 * 0.0702f)) + (_8782 * 0.01345f);
          _8797 = ((_8781 * 0.10958f) + (_8780 * 0.02062f)) + (_8782 * 0.8698f);
          _8798 = _8795 * _5643;
          _8799 = _8796 * _5643;
          _8800 = _8797 * _5643;
          _8801 = _8765 * _distanceScale;
          _8808 = exp2(log2(1.0f - exp2((_8801 * -14.42695f) * _5502)) * 1.25f);
          _8812 = 1.0f - exp2((_8801 * -288.539f) * _6304);
          _8813 = _8812 * _6304;
          _8817 = _210 * 0.059683103f;
          _8822 = _miePhaseConst * _miePhaseConst;
          _8828 = _8822 + 1.0f;
          _8835 = (((1.0f - _8822) * 3.0f) / ((_8822 + 2.0f) * 2.0f)) * 0.07957747f;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _rndx_mie_g2_8841 = _boostedMieG * _boostedMieG;
            float _rndx_mie_g2p1_8841 = _rndx_mie_g2_8841 + 1.0f;
            float _rndx_mie_norm_8841 = (((1.0f - _rndx_mie_g2_8841) * 3.0f) / ((_rndx_mie_g2_8841 + 2.0f) * 2.0f)) * 0.07957747f;
            _8841 = (_rndx_mie_norm_8841 * _8754) * (_210 / exp2(log2(_rndx_mie_g2p1_8841 - (_boostedMieG * _212)) * 1.5f));
          } else {
            _8841 = (_8835 * _8754) * (_210 / exp2(log2(_8828 - (_miePhaseConst * _212)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _8848 = _5502 * 64.0f;
          _8850 = _8808 * (_8848 * _220);
          _8857 = _238 * 2.0f;
          _8858 = (_8813 * _8795) * _volumeFogScatterColor.x;
          _8860 = (_8813 * _8796) * _volumeFogScatterColor.y;
          _8862 = (_8813 * _8797) * _volumeFogScatterColor.z;
          _8870 = _mieAerosolDensity * 0.00049999997f;
          _8874 = _238 * 50.0f;
          _8895 = (_8765 * (_8632 + _8734)) + (_8755 * _8731);
          _8904 = exp2(((_8767 * _8730) + _8895) * -1.442695f);
          _8905 = exp2(((_8771 * _8730) + _8895) * -1.442695f);
          _8906 = exp2(((_8774 * _8730) + _8895) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_7_8906 = CloudReddeningFactor((_8765 * (_8632 + _8734)), _dawnDuskFactor, true);
          _8905 *= _rndx_cloud_red_7_8906;
          _8906 *= _rndx_cloud_red_7_8906;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _8919 = ((_8905 * 0.33951f) + (_8904 * 0.61312f)) + (_8906 * 0.04737f);
          _8920 = ((_8905 * 0.91636f) + (_8904 * 0.0702f)) + (_8906 * 0.01345f);
          _8921 = ((_8905 * 0.10958f) + (_8904 * 0.02062f)) + (_8906 * 0.8698f);
          _8925 = _5643 * _8754;
          _8930 = _8765 * (_6304 + _5502);
          _8935 = _8919 * ((_mieScatterColor.x * _8925) + (_8930 * _8721));
          _8941 = _5642 * 4.901961e-06f;
          _8942 = _8941 * _8742;
          _8946 = _8920 * ((_mieScatterColor.y * _8925) + (_8930 * _8721));
          _8952 = _8941 * _8745;
          _8956 = _8921 * ((_mieScatterColor.z * _8925) + (_8930 * _8721));
          _8962 = _8941 * _8747;
          _8965 = _8709.x + _8730;
          _8969 = _8766 + (_8755 * (_8709.y + _8731));
          _8978 = exp2(((_8767 * _8965) + _8969) * -1.442695f);
          _8979 = exp2(((_8771 * _8965) + _8969) * -1.442695f);
          _8980 = exp2(((_8774 * _8965) + _8969) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_8_8980 = CloudReddeningFactor(_8766, _dawnDuskFactor, true);
          _8979 *= _rndx_cloud_red_8_8980;
          _8980 *= _rndx_cloud_red_8_8980;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _8993 = ((_8979 * 0.33951f) + (_8978 * 0.61312f)) + (_8980 * 0.04737f);
          _8994 = ((_8979 * 0.91636f) + (_8978 * 0.0702f)) + (_8980 * 0.01345f);
          _8995 = ((_8979 * 0.10958f) + (_8978 * 0.02062f)) + (_8980 * 0.8698f);
          _8996 = _264 * 0.059683103f;
          _9007 = (_8925 * _8835) * (_264 / exp2(log2(_8828 - (_miePhaseConst * _265)) * 1.5f));
          _9012 = _8808 * (_8848 * _272);
          _9018 = ((_280 * 2.0f) * _6304) * _8812;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second-region Rayleigh in-scatter radiance of both bodies with
          //              the spectral matrix instead of the vanilla RGB matrix. Each row carries two
          //              Rayleigh terms: the multi-scatter gather term against the view-only
          //              transmittance triple (_8904/_8905/_8906), whose gather scalar stays factored
          //              onto the row, and the single-scatter term against that body's body+view
          //              transmittance triple: _8780/_8781/_8782 with the sun phase _8817, and
          //              _8978/_8979/_8980 with the moon phase _8996. Beta is the native packed
          //              triple (_8742/_8745/_8747) in both branches and the region's density carrier
          //              _8941 rides through as the phase argument, so the region-2 scale is
          //              preserved exactly. The volume-fog, cloud-density and Mie terms beside them
          //              carry artist colour and keep the vanilla matrix. Each disabled branch is the
          //              complete native RGB expression.
          _9062 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(0, _8978, _8979, _8980, _8742, _8745, _8747, (_8996 * _8941)) + (SKY_RAY_INSCATTER(0, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5621)) + _5355) + (((((_9007 * _mieScatterColor.x) + ((_9018 + (_9012 * _8721)) * _8765)) * _8993) + (_8935 * _5621)) * 25.0f)))
            : (((_8942 * ((_8993 * _8996) + (_8919 * _5621))) + _5355) + (((((_9007 * _mieScatterColor.x) + ((_9018 + (_9012 * _8721)) * _8765)) * _8993) + (_8935 * _5621)) * 25.0f));
          _9063 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(1, _8978, _8979, _8980, _8742, _8745, _8747, (_8996 * _8941)) + (SKY_RAY_INSCATTER(1, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5622)) + _5356) + (((((_9007 * _mieScatterColor.y) + ((_9018 + (_9012 * _8721)) * _8765)) * _8994) + (_8946 * _5622)) * 25.0f)))
            : (((_8952 * ((_8994 * _8996) + (_8920 * _5622))) + _5356) + (((((_9007 * _mieScatterColor.y) + ((_9018 + (_9012 * _8721)) * _8765)) * _8994) + (_8946 * _5622)) * 25.0f));
          _9064 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(2, _8978, _8979, _8980, _8742, _8745, _8747, (_8996 * _8941)) + (SKY_RAY_INSCATTER(2, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5623)) + _5357) + (((((_9007 * _mieScatterColor.z) + ((_9018 + (_9012 * _8721)) * _8765)) * _8995) + (_8956 * _5623)) * 25.0f)))
            : (((_8962 * ((_8995 * _8996) + (_8921 * _5623))) + _5357) + (((((_9007 * _mieScatterColor.z) + ((_9018 + (_9012 * _8721)) * _8765)) * _8995) + (_8956 * _5623)) * 25.0f));
          _9065 = SKY_SCATTERING
            ? (((((_precomputedAmbients[48].x) * ((_8798 * _8870) + (_8858 * _8874))) + _5358) + ((((SKY_RAY_INSCATTER(0, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5618) + SKY_RAY_INSCATTER(0, _8780, _8781, _8782, _8742, _8745, _8747, (_8817 * _8941))) + (((((_8841 * _8798) * _mieScatterColor.x) + ((((_8850 * _8721) * _8795) + (_8858 * _8857)) * _8765)) + (_8935 * _5618)) * 25.0f)) * _195)))
            : ((((_precomputedAmbients[48].x) * ((_8798 * _8870) + (_8858 * _8874))) + _5358) + (((_8942 * ((_8919 * _5618) + (_8795 * _8817))) + (((((_8841 * _8798) * _mieScatterColor.x) + ((((_8850 * _8721) * _8795) + (_8858 * _8857)) * _8765)) + (_8935 * _5618)) * 25.0f)) * _195));
          _9066 = SKY_SCATTERING
            ? (((((_precomputedAmbients[48].y) * ((_8799 * _8870) + (_8860 * _8874))) + _5359) + ((((SKY_RAY_INSCATTER(1, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5619) + SKY_RAY_INSCATTER(1, _8780, _8781, _8782, _8742, _8745, _8747, (_8817 * _8941))) + (((((_8841 * _8799) * _mieScatterColor.y) + ((((_8850 * _8721) * _8796) + (_8860 * _8857)) * _8765)) + (_8946 * _5619)) * 25.0f)) * _195)))
            : ((((_precomputedAmbients[48].y) * ((_8799 * _8870) + (_8860 * _8874))) + _5359) + (((_8952 * ((_8920 * _5619) + (_8796 * _8817))) + (((((_8841 * _8799) * _mieScatterColor.y) + ((((_8850 * _8721) * _8796) + (_8860 * _8857)) * _8765)) + (_8946 * _5619)) * 25.0f)) * _195));
          _9067 = SKY_SCATTERING
            ? (((((_precomputedAmbients[48].z) * ((_8800 * _8870) + (_8862 * _8874))) + _5360) + ((((SKY_RAY_INSCATTER(2, _8904, _8905, _8906, _8742, _8745, _8747, _8941) * _5620) + SKY_RAY_INSCATTER(2, _8780, _8781, _8782, _8742, _8745, _8747, (_8817 * _8941))) + (((((_8841 * _8800) * _mieScatterColor.z) + ((((_8850 * _8721) * _8797) + (_8862 * _8857)) * _8765)) + (_8956 * _5620)) * 25.0f)) * _195)))
            : ((((_precomputedAmbients[48].z) * ((_8800 * _8870) + (_8862 * _8874))) + _5360) + (((_8962 * ((_8921 * _5620) + (_8797 * _8817))) + (((((_8841 * _8800) * _mieScatterColor.z) + ((((_8850 * _8721) * _8797) + (_8862 * _8857)) * _8765)) + (_8956 * _5620)) * 25.0f)) * _195));
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _9068 = _8730;
          _9069 = _8731;
          _9070 = _8732;
          _9071 = _8733;
          _9072 = _666;
        } else {
          _9062 = _5355;
          _9063 = _5356;
          _9064 = _5357;
          _9065 = _5358;
          _9066 = _5359;
          _9067 = _5360;
          _9068 = _5361;
          _9069 = _5362;
          _9070 = _5379;
          _9071 = _5364;
          _9072 = _666;
        }
        break;
      }
    } else {
      _9062 = 0.0f;
      _9063 = 0.0f;
      _9064 = 0.0f;
      _9065 = 0.0f;
      _9066 = 0.0f;
      _9067 = 0.0f;
      _9068 = 0.0f;
      _9069 = 0.0f;
      _9070 = 0.0f;
      _9071 = 0.0f;
      _9072 = 0.0f;
    }
    if (_9072 < _161) {
      _9078 = (_161 * _110) + _viewPos.x;
      _9079 = (_161 * _112) + _viewPos.z;
      _9083 = min((_distanceScale * _9072), _161);
      _9087 = (_9083 * _110) + _viewPos.x;
      _9088 = (_9083 * _112) + _viewPos.z;
      _9095 = _earthRadius + _viewPos.y;
      _9096 = _9095 + (_9083 * _111);
      _9102 = sqrt(((_9088 * _9088) + (_9087 * _9087)) + (_9096 * _9096));
      _9103 = _9087 / _9102;
      _9104 = _9096 / _9102;
      _9105 = _9088 / _9102;
      _9108 = dot(float3(_9103, _9104, _9105), float3(_110, _111, _112));
      _9110 = dot(float3(_110, _111, _112), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
      _9113 = _atmosphereThickness + -16.0f;
      _9115 = min(max(max((_9102 - _earthRadius), 0.01f), 16.0f), _9113);
      _9117 = _atmosphereThickness + -32.0f;
      _9123 = max(_9115, 0.0f);
      _9124 = _earthRadius * 2.0f;
      _9130 = (-0.0f - sqrt((_9123 + _9124) * _9123)) / (_9123 + _earthRadius);
      _9131 = (_9108 > _9130);
      if (_9131) {
        _9153 = ((exp2(log2(saturate((_9108 - _9130) / (1.0f - _9130))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9153 = ((exp2(log2(saturate((_9130 - _9108) / (_9130 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9155 = (exp2(log2(saturate((_9115 + -16.0f) / _9117)) * 0.5f) * 0.96875f) + 0.015625f;
      _9160 = (1.0f - exp2(-1.1541561f - (dot(float3(_9103, _9104, _9105), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9163 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9153, _9160), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9168 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9153, _9160), 0.0f);
      _9175 = (_9110 * _9110) + 1.0f;
      _9176 = _9175 * 0.059683103f;
      _9180 = _miePhaseConst * _miePhaseConst;
      _9186 = _9180 + 1.0f;
      _9187 = _miePhaseConst * 2.0f;
      _9194 = (((1.0f - _9180) * 3.0f) / ((_9180 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
      //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
      //              the top of main): the sun LUT path consumes the boosted phase for a stronger
      //              forward-scatter lobe around the low sun, while the moon LUT phase (_9535)
      //              keeps the vanilla _9186/_9194. When Dawn/Dusk Improvements is Off (or the sun
      //              is outside the dawn/dusk window) _boostedMieG equals the vanilla
      //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term it
      //              mirrors.
      // [DAWN_DUSK] Sun LUT HG uses boosted g - moon LUT HG (_9535) still uses vanilla _9186/_9194
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _9180b = _boostedMieG * _boostedMieG;
        float _9186b = _9180b + 1.0f;
        float _9187b = _boostedMieG * 2.0f;
        float _9194b = (((1.0f - _9180b) * 3.0f) / ((_9180b + 2.0f) * 2.0f)) * 0.07957746833562851f;
        _9195 = (_9175 / exp2(log2(_9186b - (_9187b * _9110)) * 1.5f)) * _9194b;
      } else {
        _9195 = (_9175 / exp2(log2(_9186 - (_9187 * _9110)) * 1.5f)) * _9194;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9200 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9153, _9160), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9205 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9153, _9160), 0.0f);
      _9209 = _9095 + (_161 * _111);
      _9215 = sqrt(((_9079 * _9079) + (_9078 * _9078)) + (_9209 * _9209));
      _9216 = _9078 / _9215;
      _9217 = _9209 / _9215;
      _9218 = _9079 / _9215;
      _9221 = dot(float3(_9216, _9217, _9218), float3(_110, _111, _112));
      _9224 = min(max(max((_9215 - _earthRadius), 0.01f), 16.0f), _9113);
      _9231 = max(_9224, 0.0f);
      _9237 = (-0.0f - sqrt((_9231 + _9124) * _9231)) / (_9231 + _earthRadius);
      _9238 = (_9221 > _9237);
      if (_9238) {
        _9260 = ((exp2(log2(saturate((_9221 - _9237) / (1.0f - _9237))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9260 = ((exp2(log2(saturate((_9237 - _9221) / (_9237 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9262 = (exp2(log2(saturate((_9224 + -16.0f) / _9117)) * 0.5f) * 0.96875f) + 0.015625f;
      _9267 = (1.0f - exp2(-1.1541561f - (dot(float3(_9216, _9217, _9218), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9268 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9260, _9267), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9272 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9260, _9267), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9282 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9260, _9267), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9286 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9260, _9267), 0.0f);
      _9299 = dot(float3(_9087, _9096, _9088), float3(_110, _111, _112));
      _9300 = _9299 / _9102;
      _9301 = _9083 - _161;
      _9302 = _9301 * _110;
      _9303 = _9301 * _111;
      _9304 = _9301 * _112;
      _9310 = sqrt(((_9302 * _9302) + (_9303 * _9303)) + (_9304 * _9304));
      _9317 = sqrt((0.5f / _rayleighScaledHeight) * _9102);
      _9318 = sqrt((0.5f / _mieScaledHeight) * _9102);
      _9320 = (_9310 + _9299) / _9102;
      _9321 = _9317 * _9300;
      _9322 = _9320 * _9317;
      _9323 = _9318 * _9300;
      _9324 = _9320 * _9318;
      _9345 = (float)((int)((int)((int)(uint)((int)(_9321 > 0.0f))) - (int)((int)(uint)((int)(_9321 < 0.0f)))));
      _9346 = (float)((int)((int)((int)(uint)((int)(_9322 > 0.0f))) - (int)((int)(uint)((int)(_9322 < 0.0f)))));
      _9347 = (float)((int)((int)((int)(uint)((int)(_9323 > 0.0f))) - (int)((int)(uint)((int)(_9323 < 0.0f)))));
      _9348 = (float)((int)((int)((int)(uint)((int)(_9324 > 0.0f))) - (int)((int)(uint)((int)(_9324 < 0.0f)))));
      _9349 = _9321 * _9321;
      _9350 = _9323 * _9323;
      _9351 = (_9346 > _9345);
      if (_9351) {
        _9356 = exp2(_9349 * 1.442695f);
      } else {
        _9356 = 0.0f;
      }
      _9357 = (_9348 > _9347);
      if (_9357) {
        _9362 = exp2(_9350 * 1.442695f);
      } else {
        _9362 = 0.0f;
      }
      _9393 = -0.0f - _9310;
      _9399 = ((_9310 / (_9102 * 2.0f)) + _9300) * 1.442695f;
      _9406 = _9102 * 6.2831f;
      _9411 = _earthRadius - _9102;
      _9418 = exp2((_9411 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9406);
      _9419 = dot(float2((_9345 / (sqrt((_9349 * 1.52f) + 4.0f) + (abs(_9321) * 2.3193f))), (exp2(_9399 * (_9393 / _rayleighScaledHeight)) * (_9346 / (sqrt(((_9322 * _9322) * 1.52f) + 4.0f) + (abs(_9322) * 2.3193f))))), float2(1.0f, -1.0f));
      _9420 = dot(float2((_9347 / (sqrt((_9350 * 1.52f) + 4.0f) + (abs(_9323) * 2.3193f))), (exp2(_9399 * (_9393 / _mieScaledHeight)) * (_9348 / (sqrt(((_9324 * _9324) * 1.52f) + 4.0f) + (abs(_9324) * 2.3193f))))), float2(1.0f, -1.0f));
      _9423 = (_9419 + _9356) * _9418;
      _9443 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _9406) * 2e-05f) * exp2((_9411 / _mieScaledHeight) * 1.442695f));
      _9444 = _9443 * (_9420 + _9362);
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _9449 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
      _9452 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
      _9455 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _9461 = exp2(((_9449 * _9423) + _9444) * -1.442695f);
      _9462 = exp2(((_9452 * _9423) + _9444) * -1.442695f);
      _9463 = exp2(((_9455 * _9423) + _9444) * -1.442695f);
      _9487 = dot(float3(_110, _111, _112), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
      if (_9131) {
        _9509 = ((exp2(log2(saturate((_9108 - _9130) / (1.0f - _9130))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9509 = ((exp2(log2(saturate((_9130 - _9108) / (_9130 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9514 = (1.0f - exp2(-1.1541561f - (dot(float3(_9103, _9104, _9105), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9515 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9509, _9514), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9519 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9509, _9514), 0.0f);
      _9524 = (_9487 * _9487) + 1.0f;
      _9525 = _9524 * 0.059683103f;
      _9535 = (_9524 / exp2(log2(_9186 - (_9187 * _9487)) * 1.5f)) * _9194;
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9539 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9509, _9514), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9543 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9155, _9509, _9514), 0.0f);
      if (_9238) {
        _9569 = ((exp2(log2(saturate((_9221 - _9237) / (1.0f - _9237))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9569 = ((exp2(log2(saturate((_9237 - _9221) / (_9237 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9574 = (1.0f - exp2(-1.1541561f - (dot(float3(_9216, _9217, _9218), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9575 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9569, _9574), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9579 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9569, _9574), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9589 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9569, _9574), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9593 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9262, _9569, _9574), 0.0f);
      if (_9351) {
        _9610 = exp2(_9349 * 1.442695f);
      } else {
        _9610 = 0.0f;
      }
      if (_9357) {
        _9615 = exp2(_9350 * 1.442695f);
      } else {
        _9615 = 0.0f;
      }
      _9618 = (_9610 + _9419) * _9418;
      _9619 = _9443 * (_9615 + _9420);
      _9651 = _9461;
      _9652 = _9462;
      _9653 = _9463;
      _9654 = max(0.0f, (((((_9195 * _9168.x) + (_9163.x * _9176)) + _9200.x) + _9205.x) - (_9461 * ((((_9272.x * _9195) + (_9268.x * _9176)) + _9282.x) + _9286.x))));
      _9655 = max(0.0f, (((((_9195 * _9168.y) + (_9163.y * _9176)) + _9200.y) + _9205.y) - (_9462 * ((((_9272.y * _9195) + (_9268.y * _9176)) + _9282.y) + _9286.y))));
      _9656 = max(0.0f, (((((_9195 * _9168.z) + (_9163.z * _9176)) + _9200.z) + _9205.z) - (_9463 * ((((_9272.z * _9195) + (_9268.z * _9176)) + _9282.z) + _9286.z))));
      _9657 = max(0.0f, (((((_9535 * _9519.x) + (_9515.x * _9525)) + _9539.x) + _9543.x) - (exp2((_9619 + (_9618 * _9449)) * -1.442695f) * ((((_9579.x * _9535) + (_9575.x * _9525)) + _9589.x) + _9593.x))));
      _9658 = max(0.0f, (((((_9535 * _9519.y) + (_9515.y * _9525)) + _9539.y) + _9543.y) - (exp2((_9619 + (_9618 * _9452)) * -1.442695f) * ((((_9579.y * _9535) + (_9575.y * _9525)) + _9589.y) + _9593.y))));
      _9659 = max(0.0f, (((((_9535 * _9519.z) + (_9515.z * _9525)) + _9539.z) + _9543.z) - (exp2((_9619 + (_9618 * _9455)) * -1.442695f) * ((((_9579.z * _9535) + (_9575.z * _9525)) + _9589.z) + _9593.z))));
    } else {
      _9651 = 1.0f;
      _9652 = 1.0f;
      _9653 = 1.0f;
      _9654 = 0.0f;
      _9655 = 0.0f;
      _9656 = 0.0f;
      _9657 = 0.0f;
      _9658 = 0.0f;
      _9659 = 0.0f;
    }
    _9693 = ((_cloudScatteringCoefficient / _distanceScale) * (_9071 + _9070)) + (((_9069 * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _9704 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9068) + _9693) * -1.442695f);
    _9705 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9068) + _9693) * -1.442695f);
    _9706 = exp2((_9693 + (((_ozoneRatio * SKY_OZONE_3) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _9068)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _9725 = (((_9654 * _195) * _9704) + _9065) + (((_9704 * _9657) + _9062) * _257);
    _9726 = (((_9655 * _195) * _9705) + _9066) + (((_9705 * _9658) + _9063) * _257);
    _9727 = (((_9656 * _195) * _9706) + _9067) + (((_9706 * _9659) + _9064) * _257);
    _9728 = _9704 * _9651;
    _9729 = _9705 * _9652;
    _9730 = _9706 * _9653;
    if (!((_atmosphereSeaBaseline - _viewPos.y) <= 0.0f)) {
      _9774 = saturate(max(0.0f, ((((_nearFarProj.x * -1e+07f) * _111) - _viewPos.y) + _atmosphereSeaBaseline)) * 2.0f);  // [sem: expr_sat]
      _9783 = (((1.0f - ((_9774 * _9774) * (3.0f - (_9774 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _9783 = 1.0f;
    }
    _9788 = (((_9729 * 0.33951f) + (_9728 * 0.61312f)) + (_9730 * 0.04737f));
    _9789 = (((_9729 * 0.91636f) + (_9728 * 0.0702f)) + (_9730 * 0.01345f));
    _9790 = (((_9729 * 0.10958f) + (_9728 * 0.02062f)) + (_9730 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter written to g_texSkyInscatterUAV with
    //              the spectral matrix, on the LUT-driven component only. The triple
    //              (_9725/_9726/_9727) is the sum of two components with different colour status,
    //              so the On arm splits it and converts each with the matrix that suits it.
    //              _rndx_ap_lut_* is the precomputed-LUT aerial term, near minus far already
    //              clamped at zero upstream, weighted by the segment transmittance
    //              (_9704/_9705/_9706) and blended over sun and moon. The LUT stores per-wavelength
    //              Rayleigh radiance at 680/550/440 nm with beta folded in and no colour matrix
    //              applied, so this is exactly the radiance the spectral fit is for. Its converted
    //              result is clamped at zero because the fitted matrix carries negative
    //              off-diagonal terms and in-scatter cannot be negative.
    //              _rndx_ap_acc_* is the ray-march accumulator, which already reached working space
    //              through the in-scatter conversions upstream. It keeps SKY_VAN_DOT, matching the
    //              native second application, so that component's appearance is unchanged.
    //              The adjacent extinction write (_9788/_9789/_9790) is a transmittance and stays
    //              on the vanilla matrix permanently. Each disabled branch is the complete native RGB
    //              expression over the unsplit triple. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_195 = atten * ambient7.y,
    //              _257 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_ap_lut_x = ((_9654 * _195) * _9704) + ((_9704 * _9657) * _257);
    float _rndx_ap_lut_y = ((_9655 * _195) * _9705) + ((_9705 * _9658) * _257);
    float _rndx_ap_lut_z = ((_9656 * _195) * _9706) + ((_9706 * _9659) * _257);
    float _rndx_ap_acc_x = _9065 + (_9062 * _257);
    float _rndx_ap_acc_y = _9066 + (_9063 * _257);
    float _rndx_ap_acc_z = _9067 + (_9064 * _257);
    _9791 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9783 * (max(0.0f, SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(0, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_9783 * (((_9726 * 0.33951f) + (_9725 * 0.61312f)) + (_9727 * 0.04737f)));
    _9792 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9783 * (max(0.0f, SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(1, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_9783 * (((_9726 * 0.91636f) + (_9725 * 0.0702f)) + (_9727 * 0.01345f)));
    _9793 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9783 * (max(0.0f, SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z)) + SKY_VAN_DOT(2, _rndx_ap_acc_x, _rndx_ap_acc_y, _rndx_ap_acc_z)))
      : (_9783 * (((_9726 * 0.10958f) + (_9725 * 0.02062f)) + (_9727 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _9788 = 1.0f;
    _9789 = 1.0f;
    _9790 = 1.0f;
    _9791 = 0.0f;
    _9792 = 0.0f;
    _9793 = 0.0f;
  }
  if ((_sunDirection.y > 0.0f) || !((_111 < 0.0f) && (!(_sunDirection.y > _moonDirection.y)))) {
    _9805 = _9791;
    _9806 = _9792;
    _9807 = _9793;
  } else {
    _9805 = 0.0f;
    _9806 = 0.0f;
    _9807 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBiasProbe(_viewSunDot, _dawnDuskFactor, float3(_9788, _9789, _9790));
  _9805 *= _inscatterBias.x;
  _9806 *= _inscatterBias.y;
  _9807 *= _inscatterBias.z;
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
    float _ext_lum = dot(float3(_9788, _9789, _9790), float3(0.2126f, 0.7152f, 0.0722f));
    float _max_inscatter = max(0.0f, 1.0f - _ext_lum) * 100.0f;
    float _insc_lum = dot(float3(_9805, _9806, _9807), float3(0.2126f, 0.7152f, 0.0722f));
    if (_insc_lum > _max_inscatter && _insc_lum > 0.0001f) {
      float _clamp_scale = _max_inscatter / _insc_lum;
      _9805 *= _clamp_scale;
      _9806 *= _clamp_scale;
      _9807 *= _clamp_scale;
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
    _9805 *= _energyAtten;
    _9806 *= _energyAtten;
    _9807 *= _energyAtten;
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
    _9805 *= _nightSkyAtten;
    _9806 *= _nightSkyAtten;
    _9807 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_9805, _9806, _9807, 0.0f);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_9788, _9789, _9790, 1.0f);
}
