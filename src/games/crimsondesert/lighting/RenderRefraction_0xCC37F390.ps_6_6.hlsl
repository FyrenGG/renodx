// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct ManyLightsData {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
};


Texture2D<float> __3__36__0__0__g_lightProfile : register(t77, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t66, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t96, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t72, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t109, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t112, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav : register(t99, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav : register(t100, space36);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t51, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t20, space37);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t1, space37);

Texture3D<float4> __3__36__0__0__g_texFroxelLight : register(t94, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t95, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t54, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t55, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t56, space36);

Texture2D<float4> __3__36__0__0__g_extinction : register(t22, space36);

Texture2D<float> __3__36__0__0__g_depthTranslucent : register(t24, space36);

Texture2D<uint2> __3__36__0__0__g_stencilTranslucent : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t27, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t29, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecular : register(t30, space36);

Texture2D<float4> __3__36__0__0__g_dlssRRNormalRoughnessOpaque : register(t58, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRDiffuseAlbedoUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRSpecularAlbedoUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRNormalRoughnessUAV : register(u3, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b17, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b18, space35) {
  float4 _shadowDepthRanges : packoffset(c000.x);
  float4 _massiveShadowSizeAndInvSize : packoffset(c001.x);
  uint4 _shadowParam : packoffset(c002.x);
  int4 _updateIndex : packoffset(c003.x);
  float4 _jitterOffset[8] : packoffset(c004.x);
  float4 _shadowRelativePosition : packoffset(c012.x);
  float4 _dynmaicShadowSizeAndInvSize : packoffset(c013.x);
  column_major float4x4 _dynamicShadowProjTexScale[2] : packoffset(c014.x);
  column_major float4x4 _dynamicShadowProjRelativeTexScale[2] : packoffset(c022.x);
  float4 _dynamicShadowFrustumPlanes0[6] : packoffset(c030.x);
  float4 _dynamicShadowFrustumPlanes1[6] : packoffset(c036.x);
  column_major float4x4 _dynamicShadowViewProj[2] : packoffset(c042.x);
  column_major float4x4 _dynamicShadowViewProjPrev[2] : packoffset(c050.x);
  column_major float4x4 _invDynamicShadowViewProj[2] : packoffset(c058.x);
  column_major float4x4 _invDynamicShadowViewProjPrev[2] : packoffset(c066.x);
  float4 _dynamicShadowPosition[2] : packoffset(c074.x);
  float4 _shadowSizeAndInvSize : packoffset(c076.x);
  column_major float4x4 _shadowProjTexScale[2] : packoffset(c077.x);
  column_major float4x4 _shadowProjRelativeTexScale[2] : packoffset(c085.x);
  float4 _staticShadowPosition[2] : packoffset(c093.x);
  column_major float4x4 _shadowViewProj[2] : packoffset(c095.x);
  column_major float4x4 _shadowViewProjRelative[2] : packoffset(c103.x);
  column_major float4x4 _invShadowViewProj[2] : packoffset(c111.x);
  float4 _currShadowFrustumPlanes[6] : packoffset(c119.x);
  column_major float4x4 _currShadowViewProjRelative : packoffset(c125.x);
  column_major float4x4 _currInvShadowViewProjRelative : packoffset(c129.x);
  float4 _currStaticShadowPosition : packoffset(c133.x);
  float4 _currTerrainShadowFrustumPlanes[6] : packoffset(c134.x);
  column_major float4x4 _terrainShadowProjTexScale : packoffset(c140.x);
  column_major float4x4 _terrainShadowProjRelativeTexScale : packoffset(c144.x);
  column_major float4x4 _terrainShadowViewProj : packoffset(c148.x);
  column_major float4x4 _nearFieldShadowViewProj : packoffset(c152.x);
  float4 _nearFieldShadowFlag : packoffset(c156.x);
  float4 _nearFieldShadowFrustumPlanes[6] : packoffset(c157.x);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b27, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b28, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b1, space35) {
  struct {
    float4 _voxelParams;
    float4 _invClipmapExtent;
    float4 _wrappedViewPosForInject;
    float4 _clipmapOffsetsForInject[8];
    float4 _clipmapRelativeIndexOffsetsForInject[8];
    float4 _wrappedViewPos;
    float4 _clipmapOffsets[8];
    float4 _clipmapOffsetsPrev[8];
    float4 _clipmapRelativeIndexOffsets[8];
    float4 _clipmapUVParams[2];
    float4 _clipmapUVRelativeOffset;
    uint4 _surfelTimestamps;
  } __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[48] : packoffset(c0);
  uint4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw_uint[48] : packoffset(c0);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _debugColor : packoffset(c000.x);
  float4 _cubemapViewPosRelative : packoffset(c001.x);
  float4 _volumeSize : packoffset(c002.x);
  float4 _tiledRadianceCacheParams : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointMirror : register(s9, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticVoxelSampler : register(s12, space4);

SamplerComparisonState __3__40__0__0__g_samplerShadow : register(s0, space40);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  uint _53;
  uint _54;
  float _56;
  float _59;
  float _61;
  float _62;
  float _84;
  float _88;
  float _92;
  float _96;
  float _98;
  float _99;
  float _100;
  float _101;
  float _105;
  float _107;
  float _108;
  float _109;
  float4 _111;
  uint2 _117;
  int _119;
  uint4 _121;
  float4 _124;
  float _130;
  float _131;
  bool _135;
  float _145;
  float _146;
  float _147;
  float _149;
  float _150;
  float _151;
  float _152;
  float _220;
  float _221;
  float _222;
  float _223;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _245;
  float _248;
  bool _249;
  float _293;
  float _303;
  float _304;
  float _372;
  float _373;
  float _374;
  float _375;
  float _376;
  float _377;
  float _399;
  float _400;
  float _401;
  float _492;
  float _493;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _564;
  int _808;
  float _844;
  float _845;
  float _846;
  float _847;
  int _848;
  int _887;
  float _923;
  float _924;
  float _925;
  float _926;
  int _927;
  int _928;
  int _929;
  int _984;
  float _1021;
  float _1022;
  float _1023;
  float _1024;
  int _1025;
  int _1026;
  int _1072;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  int _1107;
  int _1108;
  float _1127;
  float _1199;
  float _1215;
  float _1216;
  float _1217;
  float _1239;
  float _1271;
  float _1295;
  float _1353;
  float _1453;
  float _1454;
  float _1455;
  int _1498;
  int _1556;
  int _1635;
  int _1693;
  int _1695;
  int _1753;
  int _1811;
  float _1859;
  float _1860;
  float _1861;
  float _1862;
  float _1874;
  float _1875;
  float _1876;
  float _1877;
  float _1980;
  float _1991;
  float _2302;
  float _2303;
  float _2304;
  float _2397;
  float _2451;
  float _2542;
  float _2543;
  float _2544;
  float _2588;
  float _2589;
  float _2590;
  float _2601;
  float _2602;
  float _2603;
  float _2644;
  float _2666;
  float _2720;
  float _2721;
  float _2722;
  float _2805;
  float _2806;
  float _2807;
  float _2808;
  float _2809;
  float _2810;
  float _165;
  float _166;
  float _169;
  float _170;
  float _174;
  float _176;
  float _177;
  float _178;
  float _179;
  float _181;
  float _184;
  float _186;
  float _198;
  float _202;
  float _206;
  float _208;
  float _214;
  float _215;
  float _216;
  float _217;
  bool _233;
  bool _234;
  float _235;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _265;
  float _266;
  float _268;
  float _269;
  float _273;
  float _277;
  float _278;
  float _279;
  float _282;
  float _283;
  float _284;
  float _287;
  float _294;
  int _307;
  int _308;
  float _313;
  float _314;
  float _335;
  float _336;
  float _344;
  float _345;
  float _346;
  float _347;
  float _350;
  float _351;
  float _352;
  float _353;
  float _359;
  float _360;
  float _361;
  float _362;
  float _363;
  float _378;
  float _383;
  float _391;
  float _408;
  float _416;
  float _420;
  float _421;
  float _422;
  float _450;
  float _459;
  float _462;
  float _464;
  float _486;
  float _498;
  float _502;
  float _503;
  float _504;
  int _507;
  int _508;
  float _513;
  float _514;
  float _531;
  float _533;
  float _535;
  float _536;
  float _552;
  float4 _575;
  float _580;
  float _593;
  float _594;
  float _595;
  float _596;
  float _597;
  float _598;
  float _611;
  float _612;
  float _613;
  float _626;
  float _627;
  float _628;
  float _660;
  uint _675;
  uint _683;
  uint _691;
  uint _699;
  uint _707;
  uint _715;
  uint _723;
  uint _731;
  uint _739;
  uint _747;
  uint _755;
  uint _763;
  uint _771;
  uint _779;
  uint _787;
  uint _795;
  bool _797;
  float _823;
  float _824;
  float _825;
  float _826;
  bool _837;
  float _876;
  float _902;
  float _903;
  bool _914;
  bool _930;
  float _936;
  float _937;
  float _938;
  float _943;
  float _944;
  float _945;
  float _973;
  float _985;
  float _986;
  float _993;
  float _995;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  bool _1013;
  float _1031;
  float _1032;
  float _1033;
  float _1061;
  float _1083;
  float _1084;
  bool _1095;
  float _1111;
  float _1112;
  float _1147;
  float _1151;
  float _1155;
  float _1170;
  float4 _1174;
  float _1179;
  float _1184;
  float _1186;
  float _1193;
  bool _1203;
  float _1298;
  float _1304;
  float _1309;
  float _1315;
  float _1323;
  float _1330;
  float2 _1358;
  float _1380;
  float _1398;
  float _1399;
  float _1400;
  float _1419;
  float _1426;
  float _1438;
  float _1441;
  float _1447;
  float _1477;
  float _1479;
  float _1486;
  float _1490;
  float _1492;
  float _1494;
  float _1496;
  float4 _1500;
  float4 _1528;
  int _1538;
  int _1539;
  int _1540;
  int _1553;
  float _1570;
  float _1571;
  float _1572;
  float _1576;
  float _1577;
  float _1578;
  float _1580;
  float _1589;
  float4 _1592;
  float4 _1598;
  float _1614;
  float _1617;
  float _1619;
  float _1620;
  float _1621;
  int _1631;
  float4 _1637;
  float4 _1665;
  int _1675;
  int _1676;
  int _1677;
  int _1690;
  float _1701;
  float _1702;
  float _1703;
  float _1705;
  float _1714;
  float4 _1715;
  float4 _1720;
  float _1736;
  float _1739;
  float _1741;
  float _1742;
  float _1743;
  float4 _1755;
  float4 _1783;
  int _1793;
  int _1794;
  int _1795;
  int _1808;
  float _1815;
  float _1816;
  float _1817;
  float _1819;
  float _1828;
  float4 _1829;
  float4 _1834;
  float _1850;
  float _1853;
  float _1863;
  float _1915;
  float _1916;
  float _1917;
  float _1919;
  float _1920;
  float _1921;
  float _1924;
  float _1925;
  float _1926;
  float _1954;
  float _1955;
  float _1956;
  float _1962;
  float _1992;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2019;
  float _2023;
  float _2024;
  float _2025;
  float _2035;
  float _2036;
  float _2037;
  float _2039;
  float _2040;
  float _2041;
  float _2042;
  float _2043;
  float _2044;
  float _2046;
  float _2048;
  float _2049;
  float _2062;
  float _2065;
  float _2066;
  float _2068;
  float _2076;
  float _2086;
  float _2087;
  float _2088;
  float _2114;
  float _2123;
  float _2136;
  float _2137;
  float _2138;
  float _2140;
  float _2144;
  float _2145;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  bool _2151;
  float _2155;
  float _2156;
  float _2157;
  bool _2158;
  float _2162;
  float _2163;
  float _2164;
  float _2165;
  float _2166;
  float _2167;
  float _2168;
  float _2172;
  bool _2173;
  float _2174;
  float _2175;
  float _2176;
  float _2179;
  float _2186;
  float _2187;
  float _2188;
  float _2191;
  float _2195;
  bool _2196;
  float _2199;
  float _2206;
  float _2207;
  float _2208;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2221;
  float _2224;
  float _2227;
  float _2230;
  float _2240;
  float _2244;
  float _2250;
  float _2253;
  float _2256;
  float _2258;
  float _2263;
  float _2266;
  float _2273;
  float _2278;
  float _2283;
  float _2297;
  float _2305;
  float _2306;
  float _2307;
  float _2308;
  float _2309;
  float _2310;
  int _2321;
  int _2330;
  uint2 _2334;
  int _2341;
  float _2351;
  float _2352;
  float _2353;
  float _2355;
  float _2356;
  float _2357;
  float _2358;
  int _2360;
  int _2361;
  int _2363;
  int _2364;
  float _2365;
  float _2366;
  float _2367;
  float _2373;
  float _2374;
  float _2375;
  float _2376;
  float _2377;
  bool _2378;
  float _2398;
  float _2399;
  float _2404;
  float _2408;
  float _2409;
  float _2410;
  float _2412;
  float _2413;
  float _2414;
  float _2415;
  float _2416;
  float _2418;
  float _2420;
  float _2425;
  float _2426;
  float _2428;
  float _2443;
  float _2469;
  float _2470;
  float _2471;
  float _2472;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
  float _2482;
  float _2486;
  float _2487;
  float _2488;
  float _2490;
  float _2491;
  float _2492;
  float _2493;
  float _2503;
  float _2506;
  float _2514;
  bool _2517;
  bool _2518;
  bool _2519;
  bool _2520;
  float _2536;
  float _2545;
  float _2546;
  float _2547;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  float _2553;
  float _2554;
  float _2558;
  float _2559;
  float _2561;
  float _2573;
  float _2580;
  float4 _2609;
  float _2622;
  float _2623;
  float _2645;
  float _2668;
  float _2685;
  float _2686;
  float4 _2688;
  float4 _2693;
  float _2703;
  float _2704;
  float _2705;
  float _2709;
  bool _2732;
  int _2737;
  int _2738;
  float _2778;
  float _2779;
  float _2780;
  float _2781;
  float _2794;
  float _2795;
  float _2796;
  float _2797;
  float _2800;
  float4 _2812;
  float _2816;
  float4 _2827;
  uint4 _2834;
  float _2840;
  float _2843;
  float _2847;
  float _2851;
  float _2852;
  float _2853;
  float4 _2873;
  float _2879;
  float _2880;
  float _2881;
  float _2882;
  float _2884;
  float _2892;
  float _2893;
  float _2894;
  float _2895;
  float _2897;
  float _2924;
  float _2967;
  int __loop_jump_target = -1;
  _53 = (uint)(SV_Position.x);
  _54 = (uint)(SV_Position.y);
  _56 = __3__36__0__0__g_depthTranslucent.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _59 = (TEXCOORD.x * 2.0f) + -1.0f;
  _61 = 1.0f - (TEXCOORD.y * 2.0f);
  _62 = max(1e-07f, _56.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _84 = mad((_invViewProjRelative[0].y), _61, ((_invViewProjRelative[0].x) * _59));
  _88 = mad((_invViewProjRelative[1].y), _61, ((_invViewProjRelative[1].x) * _59));
  _92 = mad((_invViewProjRelative[2].y), _61, ((_invViewProjRelative[2].x) * _59));
  _96 = mad((_invViewProjRelative[3].y), _61, ((_invViewProjRelative[3].x) * _59));
  _98 = mad((_invViewProjRelative[3].z), _62, _96) + (_invViewProjRelative[3].w);
  _99 = (mad((_invViewProjRelative[0].z), _62, _84) + (_invViewProjRelative[0].w)) / _98;
  _100 = (mad((_invViewProjRelative[1].z), _62, _88) + (_invViewProjRelative[1].w)) / _98;
  _101 = (mad((_invViewProjRelative[2].z), _62, _92) + (_invViewProjRelative[2].w)) / _98;
  _105 = -0.0f - _viewPos.y;
  _107 = _viewPos.x + _99;
  _108 = _viewPos.y + _100;
  _109 = _viewPos.z + _101;
  _111 = __3__36__0__0__g_character.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_character_load]
  _117 = __3__36__0__0__g_stencilTranslucent.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _119 = _117.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  _121 = __3__36__0__0__g_baseColor.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _124 = __3__36__0__0__g_normal.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_normal_load]
  _130 = (float)((uint)((uint)(_121.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _131 = _130 * 0.003921569f;
  _135 = (((int)((uint)((_124.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
  _145 = (saturate(_124.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _146 = (saturate(_124.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _147 = (saturate(_124.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _149 = rsqrt(dot(float3(_145, _146, _147), float3(_145, _146, _147)));  // [sem: invLength]
  _150 = _149 * _145;
  _151 = _149 * _146;
  _152 = _147 * _149;
  if ((_117.x & 126) == 24) {
    _214 = rsqrt(dot(float3(_150, _151, _152), float3(_150, _151, _152)));  // [sem: invLength]
    _215 = _214 * _150;
    _216 = _214 * _151;
    _217 = _214 * _152;
    if (!(_119 == 24)) {
      _220 = _215;
      _221 = _216;
      _222 = _217;
      _223 = _131;
      _227 = _220;
      _228 = _221;
      _229 = _222;
      _230 = _223;
      _231 = select((_119 == 25), 0.6f, 0.0f);
    } else {
      _227 = _215;
      _228 = _216;
      _229 = _217;
      _230 = _131;
      _231 = 1.0f;
    }
  } else {
    _165 = (((float)((uint)((uint)(((uint)((uint)(_121.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _166 = (_130 * 0.007843138f) + -1.0f;
    _169 = (_165 + _166) * 0.5f;
    _170 = (_165 - _166) * 0.5f;
    _174 = (1.0f - abs(_169)) - abs(_170);
    _176 = rsqrt(dot(float3(_169, _170, _174), float3(_169, _170, _174)));  // [sem: invLength]
    _177 = _176 * _169;
    _178 = _176 * _170;
    _179 = _176 * _174;
    _181 = select((_152 >= 0.0f), 1.0f, -1.0f);
    _184 = -0.0f - (1.0f / (_181 + _152));
    _186 = (_150 * _151) * _184;
    _198 = mad(_179, _150, mad(_178, _186, (((((_150 * _150) * _181) * _184) + 1.0f) * _177)));
    _202 = mad(_179, _151, mad(_178, (((_151 * _151) * _184) + _181), ((_177 * _181) * _186)));
    _206 = mad(_179, _152, mad(_178, (-0.0f - _151), (-0.0f - ((_181 * _150) * _177))));
    _208 = rsqrt(dot(float3(_198, _202, _206), float3(_198, _202, _206)));  // [sem: invLength]
    _220 = (_208 * _198);
    _221 = (_208 * _202);
    _222 = (_208 * _206);
    _223 = (((float)((uint)((uint)(_121.z & 255)))) * 0.003921569f);
    _227 = _220;
    _228 = _221;
    _229 = _222;
    _230 = _223;
    _231 = select((_119 == 25), 0.6f, 0.0f);
  }
  _233 = (_119 == 29);
  _234 = _233 || _135;
  _235 = select(_234, 1.0f, 0.0f);
  if (_135) {
    if (_233) {
      _245 = select(((((int)((uint)(_230 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
      _248 = _245;
      _249 = (_228 < 0.0f);
    } else {
      _248 = 0.0f;
      _249 = false;
    }
  } else {
    if (_233) {
      _245 = 0.0f;
      _248 = _245;
      _249 = (_228 < 0.0f);
    } else {
      _248 = 0.0f;
      _249 = false;
    }
  }
  _258 = sqrt(((_100 * _100) + (_99 * _99)) + (_101 * _101));
  _259 = max(1e-05f, _258);
  _260 = (-0.0f - _99) / _259;
  _261 = (-0.0f - _100) / _259;
  _262 = (-0.0f - _101) / _259;
  _263 = dot(float3(_227, _228, _229), float3(_260, _261, _262));
  if (_233) {
    _265 = select(_249, 1.33f, 1.0f);
    _266 = select(_249, 1.0f, 1.33f);
    _268 = saturate(saturate(_263));  // [sem: expr_sat]
    _269 = _265 / _266;
    _273 = (_269 * _269) * (1.0f - (_268 * _268));
    if (!(_273 >= 1.0f)) {
      _277 = sqrt(1.0f - _273);
      _278 = _268 * _265;
      _279 = _277 * _266;
      _282 = (_278 - _279) / (_279 + _278);
      _283 = _268 * _266;
      _284 = _277 * _265;
      _287 = (_283 - _284) / (_284 + _283);
      _293 = (((_287 * _287) + (_282 * _282)) * 0.5f);
    } else {
      _293 = 1.0f;
    }
    _294 = 1.0f - _293;
    if (_249) {
      _303 = _294;
      _304 = max(((5.0f - (saturate(_258 * 0.015625f) * 4.0f)) * _293), 1.0f);
    } else {
      _303 = _294;
      _304 = 1.0f;
    }
  } else {
    _303 = 1.0f;
    _304 = 1.0f;
  }
  _307 = (int)(floor(TEXCOORD.x));
  _308 = (int)(floor(TEXCOORD.y));
  _313 = abs(TEXCOORD.x - ((float)((int)(_307))));
  _314 = abs(TEXCOORD.y - ((float)((int)(_308))));
  _335 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_bufferSizeAndInvSize.x * select(((_307 & 1) == 0), _313, (1.0f - _313)))), ((int)(select(((_308 & 1) == 0), _314, (1.0f - _314)) * _bufferSizeAndInvSize.y)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _336 = max(1e-07f, _335);
  _344 = mad((_invViewProjRelative[3].z), _336, _96) + (_invViewProjRelative[3].w);
  _345 = (mad((_invViewProjRelative[0].z), _336, _84) + (_invViewProjRelative[0].w)) / _344;
  _346 = (mad((_invViewProjRelative[1].z), _336, _88) + (_invViewProjRelative[1].w)) / _344;
  _347 = (mad((_invViewProjRelative[2].z), _336, _92) + (_invViewProjRelative[2].w)) / _344;
  _350 = _nearFarProj.x / _62;
  _351 = _99 - _345;
  _352 = _100 - _346;
  _353 = _101 - _347;
  _359 = sqrt(((_352 * _352) + (_351 * _351)) + (_353 * _353));
  _360 = -0.0f - _260;
  _361 = -0.0f - _261;
  _362 = -0.0f - _262;
  _363 = dot(float3(_360, _361, _362), float3(_227, _228, _229));
  if (_363 < 0.0f) {
    _372 = _227;
    _373 = _228;
    _374 = _229;
    _375 = (-0.0f - _363);
    _376 = 1.0f;
    _377 = 1.33f;
  } else {
    _372 = (-0.0f - _227);
    _373 = (-0.0f - _228);
    _374 = (-0.0f - _229);
    _375 = _363;
    _376 = 1.33f;
    _377 = 1.0f;
  }
  _378 = _376 / _377;
  _383 = 1.0f - ((_378 * _378) * (1.0f - (_375 * _375)));
  if (!(_383 < 0.0f)) {
    _391 = (_378 * _375) - sqrt(_383);
    _399 = ((_391 * _372) + (_378 * _360));
    _400 = ((_391 * _373) + (_378 * _361));
    _401 = ((_391 * _374) + (_378 * _362));
  } else {
    _399 = 0.0f;
    _400 = 0.0f;
    _401 = 0.0f;
  }
  _408 = max(0.001f, sqrt(((_400 * _400) + (_399 * _399)) + (_401 * _401)));
  if (_235 < 0.5f) {
    _416 = ((_359 - _230) * _235) + _230;
    _420 = ((_399 / _408) * _416) + _99;
    _421 = ((_400 / _408) * _416) + _100;
    _422 = ((_401 / _408) * _416) + _101;
    _450 = mad((_viewProjRelative[3].z), _422, mad((_viewProjRelative[3].y), _421, ((_viewProjRelative[3].x) * _420))) + (_viewProjRelative[3].w);
    _492 = ((((mad((_viewProjRelative[0].z), _422, mad((_viewProjRelative[0].y), _421, ((_viewProjRelative[0].x) * _420))) + (_viewProjRelative[0].w)) / _450) * 0.5f) + 0.5f);
    _493 = (0.5f - (((mad((_viewProjRelative[1].z), _422, mad((_viewProjRelative[1].y), _421, ((_viewProjRelative[1].x) * _420))) + (_viewProjRelative[1].w)) / _450) * 0.5f));
  } else {
    _459 = select((_152 >= 0.0f), 1.0f, -1.0f);
    _462 = -0.0f - (1.0f / (_459 + _152));
    _464 = (_150 * _151) * _462;
    _486 = saturate(_359 * 5.0f) * (0.33000004f / (_350 + 1.0f));  // [sem: expr_sat]
    _492 = ((_486 * min(max(dot(float3(_227, _228, _229), float3(((((_150 * _150) * _459) * _462) + 1.0f), (_464 * _459), (-0.0f - (_459 * _150)))), -0.2f), 0.2f)) + TEXCOORD.x);
    _493 = ((_486 * min(max(dot(float3(_227, _228, _229), float3(_464, (((_151 * _151) * _462) + _459), (-0.0f - _151))), -0.2f), 0.2f)) + TEXCOORD.y);
  }
  _498 = abs(_263) + 0.001f;
  _502 = _99 - ((_260 * _230) / _498);
  _503 = _100 - ((_261 * _230) / _498);
  _504 = _101 - ((_262 * _230) / _498);
  _507 = (int)(floor(_492));
  _508 = (int)(floor(_493));
  _513 = abs(_492 - ((float)((int)(_507))));
  _514 = abs(_493 - ((float)((int)(_508))));
  _531 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_507 & 1) == 0), _513, (1.0f - _513)) * _bufferSizeAndInvSize.x)), ((int)(select(((_508 & 1) == 0), _514, (1.0f - _514)) * _bufferSizeAndInvSize.y)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _533 = (_492 * 2.0f) + -1.0f;
  _535 = 1.0f - (_493 * 2.0f);
  _536 = max(1e-07f, _531);
  _552 = mad((_invViewProjRelative[3].z), _536, mad((_invViewProjRelative[3].y), _535, (_533 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
  if (!(!(_531 >= _56.x))) {
    _559 = TEXCOORD.x;
    _560 = TEXCOORD.y;
    _561 = _335;
    _562 = _345;
    _563 = _346;
    _564 = _347;
  } else {
    _559 = _492;
    _560 = _493;
    _561 = _531;
    _562 = ((mad((_invViewProjRelative[0].z), _536, mad((_invViewProjRelative[0].y), _535, (_533 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _552);
    _563 = ((mad((_invViewProjRelative[1].z), _536, mad((_invViewProjRelative[1].y), _535, (_533 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _552);
    _564 = ((mad((_invViewProjRelative[2].z), _536, mad((_invViewProjRelative[2].y), _535, (_533 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _552);
  }
  _575 = __3__36__0__0__g_extinction.Load(int3(_53, _54, 0));  // [sem: _3__36__0__0__g_extinction_load]
  _580 = _575.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
  _593 = _580 / (((max(0.001f, _575.x) + -1.0f) * _231) + 1.0f);
  _594 = _580 / (((max(0.001f, _575.y) + -1.0f) * _231) + 1.0f);
  _595 = _580 / (((max(0.001f, _575.z) + -1.0f) * _231) + 1.0f);
  _596 = _593 * _575.x;
  _597 = _594 * _575.y;
  _598 = _595 * _575.z;
  _611 = ((_594 * 0.33951f) + (_593 * 0.61312f)) + (_595 * 0.04737f);
  _612 = ((_594 * 0.91636f) + (_593 * 0.0702f)) + (_595 * 0.01345f);
  _613 = ((_594 * 0.10958f) + (_593 * 0.02062f)) + (_595 * 0.8698f);
  _626 = ((_597 * 0.33951f) + (_596 * 0.61312f)) + (_598 * 0.04737f);
  _627 = ((_597 * 0.91636f) + (_596 * 0.0702f)) + (_598 * 0.01345f);
  _628 = ((_597 * 0.10958f) + (_596 * 0.02062f)) + (_598 * 0.8698f);
  _660 = mad((_dynamicShadowProjRelativeTexScale[1][2].z), _101, mad((_dynamicShadowProjRelativeTexScale[1][2].y), _100, ((_dynamicShadowProjRelativeTexScale[1][2].x) * _99))) + (_dynamicShadowProjRelativeTexScale[1][2].w);
  _675 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((uint)((uint)(_54))))) + ((float)((uint)((uint)(_53))))));
  _683 = (uint)((uint)((((int)((uint)((uint)((uint)(_675)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_675)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_675)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
  _691 = (uint)((uint)((((int)((uint)((uint)((uint)(_683)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_683)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_683)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_675));
  _699 = (uint)((uint)((((int)((uint)((uint)((uint)(_691)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_691)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_691)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_683));
  _707 = (uint)((uint)((((int)((uint)((uint)((uint)(_699)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_699)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_699)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_691));
  _715 = (uint)((uint)((((int)((uint)((uint)((uint)(_707)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_707)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_707)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_699));
  _723 = (uint)((uint)((((int)((uint)((uint)((uint)(_715)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_715)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_715)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_707));
  _731 = (uint)((uint)((((int)((uint)((uint)((uint)(_723)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_723)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_723)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_715));
  _739 = (uint)((uint)((((int)((uint)((uint)((uint)(_731)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_731)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_731)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_723));
  _747 = (uint)((uint)((((int)((uint)((uint)((uint)(_739)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_739)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_739)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_731));
  _755 = (uint)((uint)((((int)((uint)((uint)((uint)(_747)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_747)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_747)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_739));
  _763 = (uint)((uint)((((int)((uint)((uint)((uint)(_755)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_755)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_755)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_747));
  _771 = (uint)((uint)((((int)((uint)((uint)((uint)(_763)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_763)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_763)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_755));
  _779 = (uint)((uint)((((int)((uint)((uint)((uint)(_771)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_771)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_771)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_763));
  _787 = (uint)((uint)((((int)((uint)((uint)((uint)(_779)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_779)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_779)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_771));
  _795 = (uint)((uint)((((int)((uint)((uint)((uint)(_787)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_787)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_787)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_779));
  _797 = ((_787 & 16777215) == 0);
  if (_797) {
    _808 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787))));
  } else {
    _808 = _787;
  }
  _823 = (mad((_dynamicShadowProjRelativeTexScale[1][0].z), _101, mad((_dynamicShadowProjRelativeTexScale[1][0].y), _100, ((_dynamicShadowProjRelativeTexScale[1][0].x) * _99))) + (_dynamicShadowProjRelativeTexScale[1][0].w)) + (((_dynmaicShadowSizeAndInvSize.z * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_808)) * (uint)(48271))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.z * 0.82500005f));
  _824 = (mad((_dynamicShadowProjRelativeTexScale[1][1].z), _101, mad((_dynamicShadowProjRelativeTexScale[1][1].y), _100, ((_dynamicShadowProjRelativeTexScale[1][1].x) * _99))) + (_dynamicShadowProjRelativeTexScale[1][1].w)) + (((_dynmaicShadowSizeAndInvSize.w * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_808)) * (uint)(-1964877855))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.w * 0.82500005f));
  _825 = 4.0f / _dynmaicShadowSizeAndInvSize.y;
  _826 = 1.0f - _825;
  if (!(((!(_823 >= _825)) || (!(_823 <= _826))) || (!(_824 <= _826)))) {
    _837 = (_660 >= -1.0f) && ((_660 <= 1.0f) && (_824 >= _825));
    _844 = select(_837, _823, 0.0f);
    _845 = select(_837, _824, 0.0f);
    _846 = select(_837, _660, 0.0f);
    _847 = select(_837, 2e-05f, 0.0f);
    _848 = ((int)(uint)(_837));
  } else {
    _844 = 0.0f;
    _845 = 0.0f;
    _846 = 0.0f;
    _847 = 0.0f;
    _848 = 0;
  }
  _876 = mad((_dynamicShadowProjRelativeTexScale[0][2].z), _101, mad((_dynamicShadowProjRelativeTexScale[0][2].y), _100, ((_dynamicShadowProjRelativeTexScale[0][2].x) * _99))) + (_dynamicShadowProjRelativeTexScale[0][2].w);
  if (_797) {
    _887 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787))));
  } else {
    _887 = _787;
  }
  _902 = (mad((_dynamicShadowProjRelativeTexScale[0][0].z), _101, mad((_dynamicShadowProjRelativeTexScale[0][0].y), _100, ((_dynamicShadowProjRelativeTexScale[0][0].x) * _99))) + (_dynamicShadowProjRelativeTexScale[0][0].w)) + (((_dynmaicShadowSizeAndInvSize.z * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_887)) * (uint)(48271))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.z * 1.6500001f));
  _903 = (mad((_dynamicShadowProjRelativeTexScale[0][1].z), _101, mad((_dynamicShadowProjRelativeTexScale[0][1].y), _100, ((_dynamicShadowProjRelativeTexScale[0][1].x) * _99))) + (_dynamicShadowProjRelativeTexScale[0][1].w)) + (((_dynmaicShadowSizeAndInvSize.w * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_887)) * (uint)(-1964877855))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.w * 1.6500001f));
  if (!(((!(_902 >= _825)) || (!(_902 <= _826))) || (!(_903 <= _826)))) {
    _914 = (_876 >= -1.0f) && ((_876 <= 1.0f) && (_903 >= _825));
    _923 = select(_914, _902, _844);
    _924 = select(_914, _903, _845);
    _925 = select(_914, _876, _846);
    _926 = select(_914, 5e-06f, _847);
    _927 = select(_914, 1, _848);
    _928 = select(_914, 1, _848);
    _929 = select(_914, 0, _848);
  } else {
    _923 = _844;
    _924 = _845;
    _925 = _846;
    _926 = _847;
    _927 = _848;
    _928 = _848;
    _929 = _848;
  }
  _930 = (_928 == 0);
  [branch]
  if (_930) {
    _936 = _99 + _viewPos.x;
    _937 = _100 + _viewPos.y;
    _938 = _101 + _viewPos.z;
    _943 = _936 - (_staticShadowPosition[1].x);
    _944 = _937 - (_staticShadowPosition[1].y);
    _945 = _938 - (_staticShadowPosition[1].z);
    _973 = mad((_shadowProjRelativeTexScale[1][2].z), _945, mad((_shadowProjRelativeTexScale[1][2].y), _944, ((_shadowProjRelativeTexScale[1][2].x) * _943))) + (_shadowProjRelativeTexScale[1][2].w);
    if (_797) {
      _984 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787))));
    } else {
      _984 = _787;
    }
    _985 = _shadowSizeAndInvSize.z * 2.0f;
    _986 = _shadowSizeAndInvSize.w * 2.0f;
    _993 = _shadowSizeAndInvSize.z * 2.3841858e-07f;
    _995 = _shadowSizeAndInvSize.w * 2.3841858e-07f;
    _999 = (mad((_shadowProjRelativeTexScale[1][0].z), _945, mad((_shadowProjRelativeTexScale[1][0].y), _944, ((_shadowProjRelativeTexScale[1][0].x) * _943))) + (_shadowProjRelativeTexScale[1][0].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(48271))) & 16777215)))) * _993) - _985);
    _1000 = (mad((_shadowProjRelativeTexScale[1][1].z), _945, mad((_shadowProjRelativeTexScale[1][1].y), _944, ((_shadowProjRelativeTexScale[1][1].x) * _943))) + (_shadowProjRelativeTexScale[1][1].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1964877855))) & 16777215)))) * _995) - _986);
    _1001 = 2.0f / _shadowSizeAndInvSize.y;
    _1002 = 1.0f - _1001;
    if (!(((!(_999 >= _1001)) || (!(_999 <= _1002))) || (!(_1000 <= _1002)))) {
      _1013 = (_973 >= 0.0001f) && ((_973 <= 1.0f) && (_1000 >= _1001));
      _1021 = select(_1013, _999, _923);
      _1022 = select(_1013, _1000, _924);
      _1023 = select(_1013, _973, _925);
      _1024 = select(_1013, 0.0002f, _926);
      _1025 = select(_1013, 1, _927);
      _1026 = select(_1013, 1, _929);
    } else {
      _1021 = _923;
      _1022 = _924;
      _1023 = _925;
      _1024 = _926;
      _1025 = _927;
      _1026 = _929;
    }
    _1031 = _936 - (_staticShadowPosition[0].x);
    _1032 = _937 - (_staticShadowPosition[0].y);
    _1033 = _938 - (_staticShadowPosition[0].z);
    _1061 = mad((_shadowProjRelativeTexScale[0][2].z), _1033, mad((_shadowProjRelativeTexScale[0][2].y), _1032, ((_shadowProjRelativeTexScale[0][2].x) * _1031))) + (_shadowProjRelativeTexScale[0][2].w);
    if (_797) {
      _1072 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787))));
    } else {
      _1072 = _787;
    }
    _1083 = (mad((_shadowProjRelativeTexScale[0][0].z), _1033, mad((_shadowProjRelativeTexScale[0][0].y), _1032, ((_shadowProjRelativeTexScale[0][0].x) * _1031))) + (_shadowProjRelativeTexScale[0][0].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1072)) * (uint)(48271))) & 16777215)))) * _993) - _985);
    _1084 = (mad((_shadowProjRelativeTexScale[0][1].z), _1033, mad((_shadowProjRelativeTexScale[0][1].y), _1032, ((_shadowProjRelativeTexScale[0][1].x) * _1031))) + (_shadowProjRelativeTexScale[0][1].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1072)) * (uint)(-1964877855))) & 16777215)))) * _995) - _986);
    if (!(((!(_1083 >= _1001)) || (!(_1083 <= _1002))) || (!(_1084 <= _1002)))) {
      _1095 = (_1061 >= 0.0001f) && ((_1061 <= 1.0f) && (_1084 >= _1001));
      _1103 = select(_1095, _1083, _1021);
      _1104 = select(_1095, _1084, _1022);
      _1105 = select(_1095, _1061, _1023);
      _1106 = select(_1095, 0.0002f, _1024);
      _1107 = select(_1095, 1, _1025);
      _1108 = select(_1095, 0, _1026);
    } else {
      _1103 = _1021;
      _1104 = _1022;
      _1105 = _1023;
      _1106 = _1024;
      _1107 = _1025;
      _1108 = _1026;
    }
  } else {
    _1103 = _923;
    _1104 = _924;
    _1105 = _925;
    _1106 = _926;
    _1107 = _927;
    _1108 = _929;
  }
  [branch]
  if (!(_1107 == 0)) {
    _1111 = _1105 - _1106;
    _1112 = (float)((uint)((uint)(_1108)));
    if (_930) {
      // [sem: expr_sat]
      _1127 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1103, _1104, _1112), _1111)).x));
    } else {
      // [sem: expr_sat]
      _1127 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1103, _1104, _1112), _1111)).x));
    }
  } else {
    _1127 = 1.0f;  // [sem: expr_sat]
  }
  _1147 = mad((_terrainShadowProjRelativeTexScale[0].z), _101, mad((_terrainShadowProjRelativeTexScale[0].y), _100, ((_terrainShadowProjRelativeTexScale[0].x) * _99))) + (_terrainShadowProjRelativeTexScale[0].w);
  _1151 = mad((_terrainShadowProjRelativeTexScale[1].z), _101, mad((_terrainShadowProjRelativeTexScale[1].y), _100, ((_terrainShadowProjRelativeTexScale[1].x) * _99))) + (_terrainShadowProjRelativeTexScale[1].w);
  _1155 = mad((_terrainShadowProjRelativeTexScale[2].z), _101, mad((_terrainShadowProjRelativeTexScale[2].y), _100, ((_terrainShadowProjRelativeTexScale[2].x) * _99))) + (_terrainShadowProjRelativeTexScale[2].w);
  if (saturate(_1147) == _1147) {
    if ((_1155 >= 0.0001f) && ((_1155 <= 1.0f) && (saturate(_1151) == _1151))) {
      _1170 = frac((_1147 * 1024.0f) + -0.5f);
      _1174 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1147, _1151));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
      _1179 = _1155 + -0.005f;
      _1184 = select((_1174.w > _1179), 1.0f, 0.0f);
      _1186 = select((_1174.x > _1179), 1.0f, 0.0f);
      _1193 = ((select((_1174.z > _1179), 1.0f, 0.0f) - _1184) * _1170) + _1184;
      // [sem: expr_sat]
      _1199 = saturate((((((select((_1174.y > _1179), 1.0f, 0.0f) - _1186) * _1170) + _1186) - _1193) * frac((_1151 * 1024.0f) + -0.5f)) + _1193);
    } else {
      _1199 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    _1199 = 1.0f;  // [sem: expr_sat]
  }
  _1203 = (_sunDirection.y > 0.0f);
  if ((_1203) || ((!(_1203)) && (_sunDirection.y > _moonDirection.y))) {
    _1215 = _sunDirection.x;
    _1216 = _sunDirection.y;
    _1217 = _sunDirection.z;
  } else {
    _1215 = _moonDirection.x;
    _1216 = _moonDirection.y;
    _1217 = _moonDirection.z;
  }
  if ((_1203) || ((!(_1203)) && (_sunDirection.y > _moonDirection.y))) {
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _1239 = saturate(((_105 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _1239 = 0.0f;  // [sem: expr_sat]
    }
    _1295 = (exp2(((-0.0f - ((_underwaterLightExtinction * _1239) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
  } else {
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _1271 = saturate(((_105 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _1271 = 0.0f;  // [sem: expr_sat]
    }
    _1295 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _1271) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
  }
  _1298 = _earthRadius + _108;
  _1304 = sqrt(((_109 * _109) + (_107 * _107)) + (_1298 * _1298));
  _1309 = dot(float3((_107 / _1304), (_1298 / _1304), (_109 / _1304)), float3(_1215, _1216, _1217));
  _1315 = min(max(((_1304 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
  _1323 = max(_1315, 0.0f);
  _1330 = (-0.0f - sqrt((_1323 + (_earthRadius * 2.0f)) * _1323)) / (_1323 + _earthRadius);
  if (_1309 > _1330) {
    _1353 = ((exp2(log2(saturate((_1309 - _1330) / (1.0f - _1330))) * 0.2f) * 0.4921875f) + 0.50390625f);
  } else {
    _1353 = ((exp2(log2(saturate((_1330 - _1309) / (_1330 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
  }
  // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
  _1358 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1315 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1353), 0.0f);
  _1380 = ((_1358.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
  _1398 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _1358.x) + _1380) * -1.442695f);
  _1399 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _1358.x) + _1380) * -1.442695f);
  _1400 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _1358.x) + _1380) * -1.442695f);
  _1419 = sqrt((_99 * _99) + (_101 * _101));
  _1426 = _cloudAltitude - (max(((_1419 * _1419) + -400000.0f), 0.0f) * 1e-06f);
  _1438 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1216 > 0.0f))) - (int)((int)(uint)((int)(_1216 < 0.0f)))))) * 0.5f))) + _1426;
  if (_108 < _1426) {
    _1441 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1215, _1216, _1217));
    _1447 = select((abs(_1441) < 1e-08f), 1e+08f, ((_1438 - dot(float3(0.0f, 1.0f, 0.0f), float3(_107, _108, _109))) / _1441));
    _1453 = ((_1447 * _1215) + _107);
    _1454 = _1438;
    _1455 = ((_1447 * _1217) + _109);
  } else {
    _1453 = _107;
    _1454 = _108;
    _1455 = _109;
  }
  _1477 = saturate(abs(_1216) * 4.0f);  // [sem: expr_sat]
  _1479 = (_1477 * _1477) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1453 - _viewPos.x) * 5e-05f) + 0.5f), ((_1454 - _cloudAltitude) / _cloudThickness), (((_1455 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
  _1486 = ((1.0f - _1479) * saturate(((_108 - _cloudAltitude) - _cloudThickness) * 0.1f)) + _1479;
  _1490 = _cubemapViewPosRelative.w * (_1295 * min(_1127, _1199));
  _1492 = (_1490 * (((_1399 * 0.33951f) + (_1398 * 0.61312f)) + (_1400 * 0.04737f))) * _1486;
  _1494 = (_1490 * (((_1399 * 0.91636f) + (_1398 * 0.0702f)) + (_1400 * 0.01345f))) * _1486;
  _1496 = (_1490 * (((_1399 * 0.10958f) + (_1398 * 0.02062f)) + (_1400 * 0.8698f))) * _1486;
  _1498 = 0;
  while(true) {
    _1500 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1498) + (int)(20)))];
    _1528 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1498) + (int)(36)))];
    _1538 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _99) * _1500.w) + _1528.x));
    _1539 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _100) * _1500.w) + _1528.y));
    _1540 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _101) * _1500.w) + _1528.z));
    if (!(((((int)_1538 >= (int)((int)(_1500.x + -63.0f))) && ((int)_1538 < (int)((int)(_1500.x + 63.0f)))) && (((int)_1539 >= (int)((int)(_1500.y + -31.0f))) && ((int)_1539 < (int)((int)(_1500.y + 31.0f))))) && (((int)_1540 >= (int)((int)(_1500.z + -63.0f))) && ((int)_1540 < (int)((int)(_1500.z + 63.0f)))))) {
      _1553 = (int)(_1498) + (int)(1);
      if ((uint)_1553 < (uint)8) {
        _1498 = _1553;
        continue;
      } else {
        _1556 = -10000;
      }
    } else {
      _1556 = _1498;
    }
    if ((uint)_1556 < (uint)3) {
      _1570 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _99) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1571 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _100) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1572 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _101) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1576 = 1.0f / ((float)((uint)((uint)(1) << (_1556 & 31))));
      _1577 = _1570 * _1576;
      _1578 = _1571 * _1576;
      _1580 = frac(_1572 * _1576);
      _1589 = ((((float)((uint)((uint)((uint)(_1556)) * (uint)(66)))) + 1.0f) + ((select((_1580 < 0.0f), 1.0f, 0.0f) + _1580) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1592 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1577, _1578, _1589), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1598 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1577, _1578, _1589), 0.0f);
      _1614 = (max(0.0f, ((sqrt(((_1592.y * _1592.y) + (_1592.z * _1592.z)) + (_1592.w * _1592.w)) * 1.0233277f) + (_1592.x * 0.88622755f))) * 1.3333309f) - (_1598.y * 0.5f);
      _1617 = _1614 - (_1598.x * 0.5f);
      _1619 = max(0.0f, (_1617 + _1598.x));
      _1620 = max(0.0f, (_1614 + _1598.y));
      _1621 = max(0.0f, _1617);
      [branch]
      if ((_1598.z == 0.0f) && (((_1619 == 0.0f) && (_1620 == 0.0f)) && (_1621 == 0.0f))) {
        _1631 = min((int)(3), (int)(((int)(_1556) + (int)(1))));
        if ((uint)_1631 < (uint)8) {
          _1635 = _1631;
          while(true) {
            _1637 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1635)) + (uint)(20)))];
            _1665 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1635)) + (uint)(36)))];
            _1675 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _99) * _1637.w) + _1665.x));
            _1676 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _100) * _1637.w) + _1665.y));
            _1677 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _101) * _1637.w) + _1665.z));
            if (!(((((int)_1675 >= (int)((int)(_1637.x + -63.0f))) && ((int)_1675 < (int)((int)(_1637.x + 63.0f)))) && (((int)_1676 >= (int)((int)(_1637.y + -31.0f))) && ((int)_1676 < (int)((int)(_1637.y + 31.0f))))) && (((int)_1677 >= (int)((int)(_1637.z + -63.0f))) && ((int)_1677 < (int)((int)(_1637.z + 63.0f)))))) {
              _1690 = (int)(_1635) + (int)(1);
              if ((uint)_1690 < (uint)8) {
                _1635 = _1690;
                continue;
              } else {
                _1693 = -10000;
              }
            } else {
              _1693 = _1635;
            }
            _1695 = _1693;
            break;
          }
        } else {
          _1695 = -10000;
        }
        if ((uint)_1695 < (uint)4) {
          _1701 = 1.0f / ((float)((uint)((uint)(1) << (_1695 & 31))));
          _1702 = _1701 * _1570;
          _1703 = _1701 * _1571;
          _1705 = frac(_1701 * _1572);
          _1714 = ((((float)((uint)((uint)((uint)(_1695)) * (uint)(66)))) + 1.0f) + ((select((_1705 < 0.0f), 1.0f, 0.0f) + _1705) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1715 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1702, _1703, _1714), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1720 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1702, _1703, _1714), 0.0f);
          _1736 = (max(0.0f, ((sqrt(((_1715.y * _1715.y) + (_1715.z * _1715.z)) + (_1715.w * _1715.w)) * 1.0233277f) + (_1715.x * 0.88622755f))) * 1.3333309f) - (_1720.y * 0.5f);
          _1739 = _1736 - (_1720.x * 0.5f);
          _1741 = max(0.0f, (_1739 + _1720.x));
          _1742 = max(0.0f, (_1736 + _1720.y));
          _1743 = max(0.0f, _1739);
          if ((_1720.z == 0.0f) && (((_1741 == 0.0f) && (_1742 == 0.0f)) && (_1743 == 0.0f))) {
            _1753 = 3;
            while(true) {
              _1755 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1753) + (int)(20)))];
              _1783 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1753) + (int)(36)))];
              _1793 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _99) * _1755.w) + _1783.x));
              _1794 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _100) * _1755.w) + _1783.y));
              _1795 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _101) * _1755.w) + _1783.z));
              if (!(((((int)_1793 >= (int)((int)(_1755.x + -63.0f))) && ((int)_1793 < (int)((int)(_1755.x + 63.0f)))) && (((int)_1794 >= (int)((int)(_1755.y + -31.0f))) && ((int)_1794 < (int)((int)(_1755.y + 31.0f))))) && (((int)_1795 >= (int)((int)(_1755.z + -63.0f))) && ((int)_1795 < (int)((int)(_1755.z + 63.0f)))))) {
                _1808 = (int)(_1753) + (int)(1);
                if ((uint)_1808 < (uint)8) {
                  _1753 = _1808;
                  continue;
                } else {
                  _1811 = -10000;
                }
              } else {
                _1811 = _1753;
              }
              _1815 = 1.0f / ((float)((uint)((uint)(1) << (_1811 & 31))));
              _1816 = _1815 * _1570;
              _1817 = _1815 * _1571;
              _1819 = frac(_1815 * _1572);
              _1828 = ((((float)((uint)((uint)((uint)(_1811)) * (uint)(66)))) + 1.0f) + ((select((_1819 < 0.0f), 1.0f, 0.0f) + _1819) * 64.0f)) * 0.003787879f;
              // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
              _1829 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1816, _1817, _1828), 0.0f);
              // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
              _1834 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1816, _1817, _1828), 0.0f);
              _1850 = (max(0.0f, ((sqrt(((_1829.y * _1829.y) + (_1829.z * _1829.z)) + (_1829.w * _1829.w)) * 1.0233277f) + (_1829.x * 0.88622755f))) * 1.3333309f) - (_1834.y * 0.5f);
              _1853 = _1850 - (_1834.x * 0.5f);
              _1859 = max(0.0f, (_1853 + _1834.x));
              _1860 = max(0.0f, (_1850 + _1834.y));
              _1861 = max(0.0f, _1853);
              _1862 = _1834.z;
              break;
            }
          } else {
            _1859 = _1741;
            _1860 = _1742;
            _1861 = _1743;
            _1862 = _1720.z;
          }
        } else {
          _1859 = _1619;
          _1860 = _1620;
          _1861 = _1621;
          _1862 = _1598.z;
        }
      } else {
        _1859 = _1619;
        _1860 = _1620;
        _1861 = _1621;
        _1862 = _1598.z;
      }
      _1863 = max(0.01f, _1862);
      _1874 = ((_1859 / _1863) * 3.1415927f);
      _1875 = ((_1860 / _1863) * 3.1415927f);
      _1876 = ((_1861 / _1863) * 3.1415927f);
      _1877 = saturate((_350 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1874 = 0.0f;
      _1875 = 0.0f;
      _1876 = 0.0f;
      _1877 = 1.0f;  // [sem: expr_sat]
    }
    _1915 = _228 * -1.0233277f;
    _1916 = _229 * 1.0233277f;
    _1917 = _227 * -1.0233277f;
    _1919 = (_227 * 0.8580852f) * _228;
    _1920 = _229 * -0.8580852f;
    _1921 = _1920 * _228;
    _1924 = ((_229 * _229) * 0.74312484f) + -0.24770829f;
    _1925 = _1920 * _227;
    _1926 = ((_227 * _227) - (_228 * _228)) * 0.4290426f;
    _1954 = _99 - (_502 + (_235 * (_562 - _502)));
    _1955 = _100 - (_503 + (_235 * (_563 - _503)));
    _1956 = _101 - (_504 + (_235 * (_564 - _504)));
    _1962 = sqrt(((_1955 * _1955) + (_1954 * _1954)) + (_1956 * _1956));
    if (_258 > 5000.0f) {
      _1980 = (((saturate(max((_258 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_59, _61), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _1962);
    } else {
      _1980 = _1962;
    }
    if (_234) {
      _1991 = ((saturate(_1980 * 10.0f) * ((_230 - _1980) + ((_1980 - _230) * ((float)((bool)(_135)))))) + _1980);
    } else {
      _1991 = _1980;
    }
    _1992 = _1991 * 2.0f;
    _2002 = -0.0f - max(1e-05f, ((_1992 * _611) / _1991));
    _2003 = -0.0f - max(1e-05f, ((_1992 * _612) / _1991));
    _2004 = -0.0f - max(1e-05f, ((_1992 * _613) / _1991));
    _2005 = _1991 * 1.442695f;
    _2019 = max(1e-05f, _1991) * -1.442695f;
    _2023 = exp2(_2019 * _611);
    _2024 = exp2(_2019 * _612);
    _2025 = exp2(_2019 * _613);
    _2035 = _1215 + _260;
    _2036 = _1216 + _261;
    _2037 = _1217 + _262;
    _2039 = rsqrt(dot(float3(_2035, _2036, _2037), float3(_2035, _2036, _2037)));  // [sem: invLength]
    _2040 = _2039 * _2035;
    _2041 = _2039 * _2036;
    _2042 = _2039 * _2037;
    _2043 = dot(float3(_227, _228, _229), float3(_1215, _1216, _1217));
    _2044 = dot(float3(_227, _228, _229), float3(_2040, _2041, _2042));
    _2046 = dot(float3(_360, _361, _362), float3(_1215, _1216, _1217));
    _2048 = (_2046 * _2046) + 1.0f;
    _2049 = _2046 * 0.5f;
    _2062 = max(((_2048 / exp2(log2(1.0625f - _2049) * 1.5f)) * 0.054257367f), ((_2048 / exp2(log2(_2049 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2065 = saturate(1.0f - saturate(dot(float3(_260, _261, _262), float3(_2040, _2041, _2042))));  // [sem: expr_sat]
    _2066 = _2065 * _2065;
    _2068 = (_2066 * _2066) * _2065;
    _2076 = (((dot(float3(_260, _261, _262), float3(_1215, _1216, _1217)) * 0.5f) + 0.5f) * _1991) + _1991;
    _2086 = -0.0f - max(1e-05f, ((_2076 * _611) / _1991));
    _2087 = -0.0f - max(1e-05f, ((_2076 * _612) / _1991));
    _2088 = -0.0f - max(1e-05f, ((_2076 * _613) / _1991));
    _2114 = (_263 * 0.9996f) + 0.0004f;
    _2123 = 1.0f - ((_2044 * _2044) * 0.9999998f);
    _2136 = -0.0f - min(0.0f, (-0.0f - ((((_626 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1919, _1921, _1924, _1925), float4(_precomputedAmbient1.x, _precomputedAmbient1.y, _precomputedAmbient1.z, _precomputedAmbient1.w)) + dot(float4(0.88622755f, _1915, _1916, _1917), float4(_precomputedAmbient0.x, _precomputedAmbient0.y, _precomputedAmbient0.z, _precomputedAmbient0.w))) + (_precomputedAmbient6.x * _1926))) - _1874) * _1877) + _1874)) * ((exp2(_2005 * _2002) + -1.0f) / _2002)) + (((_1492 * _626) * _2062) * ((exp2(_2005 * _2086) + -1.0f) / _2086)))));
    _2137 = -0.0f - min(0.0f, (-0.0f - ((((_627 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1915, _1916, _1917), float4(_precomputedAmbient2.x, _precomputedAmbient2.y, _precomputedAmbient2.z, _precomputedAmbient2.w)) + (_precomputedAmbient6.y * _1926)) + dot(float4(_1919, _1921, _1924, _1925), float4(_precomputedAmbient3.x, _precomputedAmbient3.y, _precomputedAmbient3.z, _precomputedAmbient3.w)))) - _1875) * _1877) + _1875)) * ((exp2(_2005 * _2003) + -1.0f) / _2003)) + (((_1494 * _627) * _2062) * ((exp2(_2005 * _2087) + -1.0f) / _2087)))));
    _2138 = -0.0f - min(0.0f, (-0.0f - ((((_628 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1915, _1916, _1917), float4(_precomputedAmbient4.x, _precomputedAmbient4.y, _precomputedAmbient4.z, _precomputedAmbient4.w)) + (_precomputedAmbient6.z * _1926)) + dot(float4(_1919, _1921, _1924, _1925), float4(_precomputedAmbient5.x, _precomputedAmbient5.y, _precomputedAmbient5.z, _precomputedAmbient5.w)))) - _1876) * _1877) + _1876)) * ((exp2(_2005 * _2004) + -1.0f) / _2004)) + (((_1496 * _628) * _2062) * ((exp2(_2005 * _2088) + -1.0f) / _2088)))));
    _2140 = -0.0f - (saturate(_2043) * max((((0.5f / ((((_2043 * 0.9996f) + 0.0004f) * _263) + (_2043 * _2114))) * (lerp(_2068, 1.0f, 0.04f))) * (5.0929575e-08f / (_2123 * _2123))), 0.0f));
    _2144 = min(0.0f, (_1492 * _2140));
    _2145 = min(0.0f, (_1494 * _2140));
    _2146 = min(0.0f, (_1496 * _2140));
    _2147 = -0.0f - _2144;
    _2148 = -0.0f - _2145;
    _2149 = -0.0f - _2146;
    if (_249) {
      _2151 = (_228 < 0.0f);
      _2155 = select(_2151, (-0.0f - _227), _227);
      _2156 = select(_2151, (-0.0f - _228), _228);
      _2157 = select(_2151, (-0.0f - _229), _229);
      _2158 = (_151 < 0.0f);
      _2162 = select(_2158, (-0.0f - _150), _150);
      _2163 = select(_2158, (-0.0f - _151), _151);
      _2164 = select(_2158, (-0.0f - _152), _152);
      _2165 = -0.0f - _1215;
      _2166 = -0.0f - _1216;
      _2167 = -0.0f - _1217;
      _2168 = dot(float3(_2165, _2166, _2167), float3(_2155, _2156, _2157));
      _2172 = 1.0f - ((1.0f - (_2168 * _2168)) * 0.5627814f);
      _2173 = (_2172 >= 0.0f);
      _2174 = _1215 * -0.7501876f;
      _2175 = _1216 * -0.7501876f;
      _2176 = _1217 * -0.7501876f;
      _2179 = (_2168 * 0.7501876f) + sqrt(_2172);
      _2186 = select(_2173, (_2174 - (_2179 * _2155)), 0.0f);
      _2187 = select(_2173, (_2175 - (_2179 * _2156)), 0.0f);
      _2188 = select(_2173, (_2176 - (_2179 * _2157)), 0.0f);
      _2191 = dot(float3(_2165, _2166, _2167), float3(_2162, _2163, _2164));
      _2195 = 1.0f - ((1.0f - (_2191 * _2191)) * 0.5627814f);
      _2196 = (_2195 >= 0.0f);
      _2199 = (_2191 * 0.7501876f) + sqrt(_2195);
      _2206 = select(_2196, (_2174 - (_2199 * _2162)), 0.0f);
      _2207 = select(_2196, (_2175 - (_2199 * _2163)), 0.0f);
      _2208 = select(_2196, (_2176 - (_2199 * _2164)), 0.0f);
      _2211 = -0.0f - rsqrt(dot(float3(_2186, _2187, _2188), float3(_2186, _2187, _2188)));
      _2212 = _2186 * _2211;
      _2213 = _2187 * _2211;
      _2214 = _2188 * _2211;
      _2215 = -0.0f - rsqrt(dot(float3(_2206, _2207, _2208), float3(_2206, _2207, _2208)));
      _2216 = _2206 * _2215;
      _2217 = _2207 * _2215;
      _2218 = _2208 * _2215;
      _2221 = (_2217 * _1217) - (_2218 * _1216);
      _2224 = (_2218 * _1215) - (_2216 * _1217);
      _2227 = (_2216 * _1216) - (_2217 * _1215);
      _2230 = min(max(dot(float3(_2216, _2217, _2218), float3(_1215, _1216, _1217)), -0.999f), 1.0f);
      _2240 = dot(float3(_2221, _2224, _2227), float3(_2212, _2213, _2214));
      _2244 = _2230 + 1.0f;
      _2250 = ((((_2221 * _2240) / _2244) + (_2230 * _2212)) - (_2227 * _2213)) + (_2224 * _2214);
      _2253 = ((((_2224 * _2240) / _2244) + (_2230 * _2213)) - (_2221 * _2214)) + (_2227 * _2212);
      _2256 = (((_2230 * _2214) - (_2224 * _2212)) + (_2221 * _2213)) + ((_2227 * _2240) / _2244);
      _2258 = rsqrt(dot(float3(_2250, _2253, _2256), float3(_2250, _2253, _2256)));  // [sem: invLength]
      _2263 = saturate(dot(float3(_360, _361, _362), float3((_2250 * _2258), (_2253 * _2258), (_2256 * _2258))));  // [sem: expr_sat]
      _2266 = saturate((_1216 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2273 = saturate((_2263 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2278 = saturate((_2263 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2283 = saturate((_2263 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2297 = ((_2266 * _2266) * (3.0f - (_2266 * 2.0f))) * (((((_2278 * _2278) * 0.012f) * (3.0f - (_2278 * 2.0f))) + (((_2273 * _2273) * 0.075f) * (3.0f - (_2273 * 2.0f)))) + (((_2283 * _2283) * 0.025f) * (3.0f - (_2283 * 2.0f))));
      _2302 = (_2297 * _1492);
      _2303 = (_2297 * _1494);
      _2304 = (_2297 * _1496);
    } else {
      _2302 = 0.0f;
      _2303 = 0.0f;
      _2304 = 0.0f;
    }
    _2305 = _2144 * -20.0f;
    _2306 = _2145 * -20.0f;
    _2307 = _2146 * -20.0f;
    _2308 = select(_233, _2305, _2147);
    _2309 = select(_233, _2306, _2148);
    _2310 = select(_233, _2307, _2149);
    if (_233) {
      _2321 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2330 = ((int)((uint)(_tiledRadianceCacheParams.x))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2334 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_bufferSizeAndInvSize.x * TEXCOORD.x)) >> _2330), ((int)((int)(_bufferSizeAndInvSize.y * TEXCOORD.y)) >> _2330), 0));
      _2341 = select((((int)(_2334.x) | (int)(_2334.y)) != 0), (((uint)((uint)(_2334.x)) >> 16) & 32767), 32767);
      if ((_2341 != 32767) && ((uint)_2341 < (uint)_2321)) {
        _2351 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._position.x;
        _2352 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._position.y;
        _2353 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._position.z;
        _2355 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._color.x;
        _2356 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._color.y;
        _2357 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._color.z;
        _2358 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._color.w;
        _2360 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._up.x;
        _2361 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._up.y;
        _2363 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._look.x;
        _2364 = __3__37__0__0__g_manyLightsDataBuffer[_2341]._look.y;
        _2365 = _2351 - _99;
        _2366 = _2352 - _100;
        _2367 = _2353 - _101;
        _2373 = sqrt(((_2365 * _2365) + (_2366 * _2366)) + (_2367 * _2367));
        _2374 = 1.0f / _2373;
        _2375 = _2374 * _2365;
        _2376 = _2374 * _2366;
        _2377 = _2374 * _2367;
        _2378 = (_2358 > 99999.0f);
        if (!_2378) {
          _2397 = min(min(512.0f, ((_cavityParams.w * 192.0f) + 128.0f)), ((((min(0.6f, ((_cavityParams.w * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_exposure2.x * 8.0f))) * dot(float3(_2355, _2356, _2357), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2397 = _2358;
        }
        _2398 = abs(_2358);
        _2399 = _2373 * _2373;
        _2404 = select((_2398 > 99999.0f), 1.0f, (1.0f / max((_2398 * _2398), _2399)));
        _2408 = _2375 - _260;
        _2409 = _2376 - _261;
        _2410 = _2377 - _262;
        _2412 = rsqrt(dot(float3(_2408, _2409, _2410), float3(_2408, _2409, _2410)));  // [sem: invLength]
        _2413 = _2412 * _2408;
        _2414 = _2412 * _2409;
        _2415 = _2412 * _2410;
        _2416 = dot(float3(_150, _151, _152), float3(_2375, _2376, _2377));
        _2418 = saturate(dot(float3(_150, _151, _152), float3(_360, _361, _362)));  // [sem: expr_sat]
        _2420 = saturate(dot(float3(_150, _151, _152), float3(_2413, _2414, _2415)));  // [sem: expr_sat]
        if (!(_2416 <= 0.0f)) {
          _2425 = saturate(1.0f - dot(float3(_360, _361, _362), float3(_2413, _2414, _2415)));  // [sem: expr_sat]
          _2426 = _2425 * _2425;
          _2428 = (_2426 * _2426) * _2425;
          _2443 = 1.0f - ((_2420 * _2420) * 0.99f);
          _2451 = (max((((0.003183099f / (_2443 * _2443)) * (0.5f / ((((_2418 * 0.99f) + 0.010000001f) * _2416) + (_2418 * ((_2416 * 0.99f) + 0.010000001f))))) * (lerp(_2428, 1.0f, 0.04f))), 0.0f) * saturate(_2416));
        } else {
          _2451 = 0.0f;
        }
        if ((_2378) || ((_2373 < _2397) && (dot(float3(((_2404 * _2355) * _2451), ((_2404 * _2356) * _2451), ((_2404 * _2357) * _2451)), float3(0.212671f, 0.71516f, 0.072169f)) > (_exposure2.x * ((saturate(dot(float3(_viewPos.x, _viewPos.y, _viewPos.z), float3(_99, _100, _101)) * 0.03125f) * 0.99f) + 0.01f))))) {
          _2469 = select(_2378, 1.0f, saturate(select(_2378, 1.0f, (1.0f / max((_2358 * _2358), _2399))))) * ((float)((bool)((((float)((uint)((uint)(_2334.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2470 = _2469 * _2355;
          _2471 = _2469 * _2356;
          _2472 = _2469 * _2357;
          _2477 = f16tof32(((uint)(_2360 & 65535)));
          _2478 = f16tof32(((uint)((uint)((uint)(_2360)) >> 16)));
          _2479 = f16tof32(((uint)(_2361 & 65535)));
          _2480 = f16tof32(((uint)((uint)((uint)(_2361)) >> 16)));
          _2482 = rsqrt(dot(float3(_2477, _2478, _2479), float3(_2477, _2478, _2479)));  // [sem: invLength]
          _2486 = f16tof32(((uint)(_2363 & 65535)));
          _2487 = f16tof32(((uint)((uint)((uint)(_2363)) >> 16)));
          _2488 = f16tof32(((uint)(_2364 & 65535)));
          _2490 = rsqrt(dot(float3(_2486, _2487, _2488), float3(_2486, _2487, _2488)));  // [sem: invLength]
          _2491 = _2490 * _2486;
          _2492 = _2490 * _2487;
          _2493 = _2490 * _2488;
          if (!(!(_2480 >= 0.0f))) {
            _2503 = mad(_2377, (_2482 * _2479), mad(_2376, (_2482 * _2478), ((_2477 * _2375) * _2482)));
            _2506 = mad(_2377, _2493, mad(_2376, _2492, (_2491 * _2375)));
            _2514 = atan((-0.0f - _2506) / (-0.0f - _2503));
            _2517 = (_2503 > -0.0f);
            _2518 = (_2503 == -0.0f);
            _2519 = (_2506 <= -0.0f);
            _2520 = (_2506 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2536 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2375, _2376, _2377), float3(_2491, _2492, _2493))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2364)) >> 16)))) * saturate(abs(select((_2518 && _2519), 0.5f, select((_2518 && _2520), -0.5f, (select((_2517 && _2520), (_2514 + -3.1415927f), select((_2517 && _2519), (_2514 + 3.1415927f), _2514)) * 0.31830987f)))))) + _2480)), 0.0f);
            _2542 = (_2536.x * _2470);
            _2543 = (_2536.x * _2471);
            _2544 = (_2536.x * _2472);
          } else {
            _2542 = _2470;
            _2543 = _2471;
            _2544 = _2472;
          }
          _2545 = _2375 + _260;
          _2546 = _2376 + _261;
          _2547 = _2377 + _262;
          _2549 = rsqrt(dot(float3(_2545, _2546, _2547), float3(_2545, _2546, _2547)));  // [sem: invLength]
          _2550 = _2549 * _2545;
          _2551 = _2549 * _2546;
          _2552 = _2549 * _2547;
          _2553 = dot(float3(_227, _228, _229), float3(_2375, _2376, _2377));
          _2554 = dot(float3(_227, _228, _229), float3(_2550, _2551, _2552));
          _2558 = saturate(1.0f - saturate(dot(float3(_260, _261, _262), float3(_2550, _2551, _2552))));  // [sem: expr_sat]
          _2559 = _2558 * _2558;
          _2561 = (_2559 * _2559) * _2558;
          _2573 = 1.0f - ((_2554 * _2554) * 0.9999998f);
          // [sem: expr_sat]
          _2580 = saturate(_2553) * max((((5.0929575e-08f / (_2573 * _2573)) * (0.5f / ((((_2553 * 0.9996f) + 0.0004f) * _263) + (_2553 * _2114)))) * (lerp(_2561, 1.0f, 0.04f))), 0.0f);
          _2588 = ((_2580 * _2542) + _2308);
          _2589 = ((_2580 * _2543) + _2309);
          _2590 = ((_2580 * _2544) + _2310);
        } else {
          _2588 = _2308;
          _2589 = _2309;
          _2590 = _2310;
        }
        _2601 = (-0.0f - min(0.0f, (-0.0f - _2588)));
        _2602 = (-0.0f - min(0.0f, (-0.0f - _2589)));
        _2603 = (-0.0f - min(0.0f, (-0.0f - _2590)));
      } else {
        _2601 = _2305;
        _2602 = _2306;
        _2603 = _2307;
      }
    } else {
      _2601 = _2147;
      _2602 = _2148;
      _2603 = _2149;
    }
    _2609 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_559, _560), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2622 = max(0.0f, (_volumeSize.z + -48.0f));
    _2623 = max(0.0f, sqrt(((_563 * _563) + (_562 * _562)) + (_564 * _564)));
    if (!(_2623 <= 128.0f)) {
      if (!(_2622 <= 0.0f)) {
        _2644 = ((log2((((_2623 + -128.0f) * 0.0078125f) * (exp2(_2622 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2644 = 48.0f;
      }
    } else {
      _2644 = (log2((_2623 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2645 = max(0.0f, _258);
    if (!(_2645 <= 128.0f)) {
      if (!(_2622 <= 0.0f)) {
        _2666 = ((log2((((_2645 + -128.0f) * 0.0078125f) * (exp2(_2622 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2666 = 48.0f;
      }
    } else {
      _2666 = (log2((_2645 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2668 = _2666 / _volumeSize.z;
    _2685 = min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.x - (_volumeSize.x * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.x)), _559);
    _2686 = min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.y - (_volumeSize.y * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.y)), _560);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2688 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2685, _2686, (_2644 / _volumeSize.z)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2693 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2685, _2686, _2668), 0.0f);
    _2703 = max(0.0f, (_2688.x - _2693.x));
    _2704 = max(0.0f, (_2688.y - _2693.y));
    _2705 = max(0.0f, (_2688.z - _2693.z));
    if (_135) {
      _2709 = saturate((_2668 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _2720 = ((_2709 * (_2136 - _2703)) + _2703);
      _2721 = ((_2709 * (_2137 - _2704)) + _2704);
      _2722 = ((_2709 * (_2138 - _2705)) + _2705);
    } else {
      _2720 = _2136;
      _2721 = _2137;
      _2722 = _2138;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
    // Description: _2720/_2721/_2722 are the atmospheric in-scattering terms that this refraction
    //              pass adds on top of the refracted scene colour for water, ice and other special
    //              refraction surfaces. When the night sky attenuation feature is enabled, the sky
    //              itself is darkened in a separate pass, but this in-scattering is computed from
    //              the unmodified atmosphere constants and therefore stays at daytime brightness -
    //              refracting surfaces end up glowing brighter than the sky behind them at night.
    //              This block scales the in-scattering by sun elevation: fully unattenuated while
    //              the sun is at or above the horizon, ramping to 15% once the sun is more than
    //              about 14 degrees below it, matching the separate sky darkening.
    if (NIGHT_SKY_ATTENUATION == 1.f) {
      float _nightFactor = saturate(-_sunDirection.y * 4.0f);
      float _nightAtten = lerp(1.0f, 0.15f, _nightFactor);
      _2720 *= _nightAtten;
      _2721 *= _nightAtten;
      _2722 *= _nightAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _2732 = (_119 == 24);
    _2737 = (int)((_559 * _bufferSizeAndInvSize.x) + 0.5f);
    _2738 = (int)((_560 * _bufferSizeAndInvSize.y) + 0.5f);
    [branch]
    if (_2732) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_2737, _2738, 0)))).x) & 1073741824) == 0)) {
        _2778 = exp2((saturate(_111.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2779 = _2778 * select((_111.x < 0.04045f), (_111.x * 0.07739938f), exp2(log2((_111.x + 0.055f) * 0.94786733f) * 2.4f));
        _2780 = _2778 * select((_111.y < 0.04045f), (_111.y * 0.07739938f), exp2(log2((_111.y + 0.055f) * 0.94786733f) * 2.4f));
        _2781 = _2778 * select((_111.z < 0.04045f), (_111.z * 0.07739938f), exp2(log2((_111.z + 0.055f) * 0.94786733f) * 2.4f));
        _2794 = ((_2779 * 0.61312f) + (_2780 * 0.33951f)) + (_2781 * 0.04737f);
        _2795 = ((_2779 * 0.0702f) + (_2780 * 0.91636f)) + (_2781 * 0.01345f);
        _2796 = ((_2779 * 0.02062f) + (_2780 * 0.10958f)) + (_2781 * 0.8698f);
        _2797 = dot(float3(_2794, _2795, _2796), float3(0.212671f, 0.71516f, 0.072169f));
        _2800 = max(_2797, 1.0f) / max(_2797, 0.1f);
        _2805 = (_2794 * _2800);
        _2806 = (_2795 * _2800);
        _2807 = (_2796 * _2800);
        _2808 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2809 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2810 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _2805 = 0.0f;
        _2806 = 0.0f;
        _2807 = 0.0f;
        _2808 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2809 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2810 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _2805 = 0.0f;
      _2806 = 0.0f;
      _2807 = 0.0f;
      _2808 = (_111.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _2809 = (_111.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _2810 = (_111.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _2812 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2685, _2686, _2668), 0.0f);
    _2816 = 1.0f - _248;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _2827 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _2834 = __3__36__0__0__g_baseColor.Load(int3(_2737, _2738, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _2840 = ((float)((uint)((uint)(((uint)((uint)(_2834.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2843 = ((float)((uint)((uint)(_2834.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2847 = ((float)((uint)((uint)(((uint)((uint)(_2834.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2851 = saturate(_2840 * _2840);  // [sem: expr_sat]
    _2852 = saturate(_2843 * _2843);  // [sem: expr_sat]
    _2853 = saturate(_2847 * _2847);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _2873 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_559, _560), 0.0f);
    _2879 = rsqrt(dot(float3(_2873.x, _2873.y, _2873.z), float3(_2873.x, _2873.y, _2873.z)));  // [sem: invLength]
    _2880 = _2879 * _2873.x;
    _2881 = _2879 * _2873.y;
    _2882 = _2879 * _2873.z;
    _2884 = rsqrt(dot(float3(_562, _563, _564), float3(_562, _563, _564)));  // [sem: invLength]
    _2892 = _2873.w * _2873.w;
    _2893 = abs(dot(float3(_2880, _2881, _2882), float3((-0.0f - (_562 * _2884)), (-0.0f - (_563 * _2884)), (-0.0f - (_564 * _2884)))));
    _2894 = _2893 * _2893;
    _2895 = _2894 * _2893;
    _2897 = (_2892 * _2892) * _2892;
    _2924 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _2895, mad(3.59685f, _2894, 1.0f)), mad(9.22949f, _2895, mad(-16.3174f, _2894, 9.04401f)), mad(-20.2123f, _2895, mad(19.7886f, _2894, 5.56589f))), float3(1.0f, _2892, _2897))) * dot(float2(mad(3.32707f, _2893, 0.0365463f), mad(-9.04756f, _2893, 9.0632f)), float2(1.0f, _2892)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _2895, mad(2.92338f, _2893, 1.0f)), mad(222.592f, _2895, mad(-27.0302f, _2893, 20.3225f)), mad(316.627f, _2895, mad(626.13f, _2893, 121.563f))), float3(1.0f, _2892, _2897))) * dot(float2(mad(-1.28514f, _2893, 0.99044f), mad(-0.755907f, _2893, 1.29678f)), float2(1.0f, _2892)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_53, _54)] = float4(saturate(((_2852 * 0.33951f) + (_2851 * 0.61312f)) + (_2853 * 0.04737f)), saturate(((_2852 * 0.91636f) + (_2851 * 0.0702f)) + (_2853 * 0.01345f)), saturate(((_2852 * 0.10958f) + (_2851 * 0.02062f)) + (_2853 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_53, _54)] = float4(_2924, _2924, _2924, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_53, _54)] = float4(_2880, _2881, _2882, _2873.w);
    [branch]
    if (_2732) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_53, _54)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)(((_nearFarProj.x / min((_nearFarProj.x / max(1e-07f, _561)), 32.0f)) * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)((int)((uint)((uint)(saturate(sqrt(saturate(_2023))) * 255.0f)) << 16)) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2024))) * 255.0f)) << 8)) & 65280)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2025))) * 255.0f))) & 255)) | (int)(-16777216)));
    }
    _2967 = (_2688.w * _303) * (1.0f / max(0.01f, _2693.w));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    SV_Target.x = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2601) * _2816) + _2302) + _2720) + 0.0f) + 0.0f) + ((_2967 * _2023) * (_2805 + _2609.x))) + select(_234, (_2808 * _2812.x), 0.0f)) + (_2827.x * _304))) : (((((((((min(60000.0f, _2601) * _2816) + _2302) + (_2720 * 0.61312f)) + (_2721 * 0.33951f)) + (_2722 * 0.04737f)) + ((_2967 * _2023) * (_2805 + _2609.x))) + select(_234, (_2808 * _2812.x), 0.0f)) + (_2827.x * _304)));
    SV_Target.y = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2602) * _2816) + _2303) + 0.0f) + _2721) + 0.0f) + ((_2967 * _2024) * (_2806 + _2609.y))) + select(_234, (_2809 * _2812.y), 0.0f)) + (_2827.y * _304))) : (((((((((min(60000.0f, _2602) * _2816) + _2303) + (_2720 * 0.0702f)) + (_2721 * 0.91636f)) + (_2722 * 0.01345f)) + ((_2967 * _2024) * (_2806 + _2609.y))) + select(_234, (_2809 * _2812.y), 0.0f)) + (_2827.y * _304)));
    SV_Target.z = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2603) * _2816) + _2304) + 0.0f) + 0.0f) + _2722) + ((_2967 * _2025) * (_2807 + _2609.z))) + select(_234, (_2810 * _2812.z), 0.0f)) + (_2827.z * _304))) : (((((((((min(60000.0f, _2603) * _2816) + _2304) + (_2720 * 0.02062f)) + (_2721 * 0.10958f)) + (_2722 * 0.8698f)) + ((_2967 * _2025) * (_2807 + _2609.z))) + select(_234, (_2810 * _2812.z), 0.0f)) + (_2827.z * _304)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    SV_Target.w = 1.0f;
    // RenoDX: >>> [Patch: RefractionSurfaceShadowGate] [Version: 1.16.00]
    // Description: Restores visible sun/cloud shadowing on the surface of refracting materials such
    //              as water and ice. Vanilla only accounts for that shadowing inside the
    //              in-scattering integral, so a shadowed water surface still reads at full daylight
    //              brightness against shadowed terrain around it. The weight gates the effect to
    //              pixels that actually take the special refraction path (the refraction material
    //              weight, and the flag marking the special refraction/underwater path) and that
    //              have enough optical thickness, ramped in above 0.04, so thin stencil-only
    //              interior glass keeps the original blending. Where the gate passes, everything
    //              except the light transmitted straight through the surface is multiplied by the
    //              combined cascade and terrain shadow term, floored at 0.3 so shadowed water never
    //              goes fully black, and blended in by the gate weight. The transmitted component is
    //              subtracted out first and added back afterwards so light coming from behind the
    //              surface is not double-shadowed. Only active when the material improvements
    //              feature is enabled.
    float _rndx_refraction_shadow_weight = saturate(_231 * float((bool)_234) * saturate((_1991 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1127, _1199);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_2967 * _2023) * (_2805 + _2609.x),
        (_2967 * _2024) * (_2806 + _2609.y),
        (_2967 * _2025) * (_2807 + _2609.z)
      );
      SV_Target.xyz = (SV_Target.xyz - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
    break;
  }
  return SV_Target;
}
