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

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u4, space38);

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
  uint2 _glareSourceSpecularSize : packoffset(c004.x);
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
  uint _54;
  uint _55;
  float _57;
  float _60;
  float _62;
  float _63;
  float _85;
  float _89;
  float _93;
  float _97;
  float _99;
  float _100;
  float _101;
  float _102;
  float _106;
  float _108;
  float _109;
  float _110;
  float4 _112;
  uint2 _118;
  int _120;
  uint4 _122;
  float4 _125;
  float _131;
  float _132;
  bool _136;
  float _146;
  float _147;
  float _148;
  float _150;
  float _151;
  float _152;
  float _153;
  float _221;
  float _222;
  float _223;
  float _224;
  float _228;
  float _229;
  float _230;
  float _231;
  float _232;
  float _246;
  float _249;
  bool _250;
  float _294;
  float _304;
  float _305;
  float _373;
  float _374;
  float _375;
  float _376;
  float _377;
  float _378;
  float _400;
  float _401;
  float _402;
  float _493;
  float _494;
  float _560;
  float _561;
  float _562;
  float _563;
  float _564;
  float _565;
  int _809;
  float _845;
  float _846;
  float _847;
  float _848;
  int _849;
  int _888;
  float _924;
  float _925;
  float _926;
  float _927;
  int _928;
  int _929;
  int _930;
  int _985;
  float _1022;
  float _1023;
  float _1024;
  float _1025;
  int _1026;
  int _1027;
  int _1073;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  int _1108;
  int _1109;
  float _1128;
  float _1200;
  float _1216;
  float _1217;
  float _1218;
  float _1240;
  float _1272;
  float _1296;
  float _1354;
  float _1454;
  float _1455;
  float _1456;
  int _1499;
  int _1557;
  int _1636;
  int _1694;
  int _1696;
  int _1754;
  int _1812;
  float _1860;
  float _1861;
  float _1862;
  float _1863;
  float _1875;
  float _1876;
  float _1877;
  float _1878;
  float _1981;
  float _1992;
  float _2303;
  float _2304;
  float _2305;
  float _2480;
  float _2534;
  float _2626;
  float _2627;
  float _2628;
  float _2672;
  float _2673;
  float _2674;
  float _2685;
  float _2686;
  float _2687;
  float _2728;
  float _2750;
  float _2808;
  float _2809;
  float _2810;
  float _2893;
  float _2894;
  float _2895;
  float _2896;
  float _2897;
  float _2898;
  float _166;
  float _167;
  float _170;
  float _171;
  float _175;
  float _177;
  float _178;
  float _179;
  float _180;
  float _182;
  float _185;
  float _187;
  float _199;
  float _203;
  float _207;
  float _209;
  float _215;
  float _216;
  float _217;
  float _218;
  bool _234;
  bool _235;
  float _236;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _266;
  float _267;
  float _269;
  float _270;
  float _274;
  float _278;
  float _279;
  float _280;
  float _283;
  float _284;
  float _285;
  float _288;
  float _295;
  int _308;
  int _309;
  float _314;
  float _315;
  float _336;
  float _337;
  float _345;
  float _346;
  float _347;
  float _348;
  float _351;
  float _352;
  float _353;
  float _354;
  float _360;
  float _361;
  float _362;
  float _363;
  float _364;
  float _379;
  float _384;
  float _392;
  float _409;
  float _417;
  float _421;
  float _422;
  float _423;
  float _451;
  float _460;
  float _463;
  float _465;
  float _487;
  float _499;
  float _503;
  float _504;
  float _505;
  int _508;
  int _509;
  float _514;
  float _515;
  float _532;
  float _534;
  float _536;
  float _537;
  float _553;
  float4 _576;
  float _581;
  float _594;
  float _595;
  float _596;
  float _597;
  float _598;
  float _599;
  float _612;
  float _613;
  float _614;
  float _627;
  float _628;
  float _629;
  float _661;
  float _664;
  float _666;
  uint _676;
  uint _684;
  uint _692;
  uint _700;
  uint _708;
  uint _716;
  uint _724;
  uint _732;
  uint _740;
  uint _748;
  uint _756;
  uint _764;
  uint _772;
  uint _780;
  uint _788;
  uint _796;
  bool _798;
  float _824;
  float _825;
  float _826;
  float _827;
  bool _838;
  float _877;
  float _903;
  float _904;
  bool _915;
  bool _931;
  float _937;
  float _938;
  float _939;
  float _944;
  float _945;
  float _946;
  float _974;
  float _986;
  float _987;
  float _994;
  float _996;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  bool _1014;
  float _1032;
  float _1033;
  float _1034;
  float _1062;
  float _1084;
  float _1085;
  bool _1096;
  float _1112;
  float _1113;
  float _1148;
  float _1152;
  float _1156;
  float _1171;
  float4 _1175;
  float _1180;
  float _1185;
  float _1187;
  float _1194;
  bool _1204;
  float _1299;
  float _1305;
  float _1310;
  float _1316;
  float _1324;
  float _1331;
  float2 _1359;
  float _1381;
  float _1399;
  float _1400;
  float _1401;
  float _1420;
  float _1427;
  float _1439;
  float _1442;
  float _1448;
  float _1478;
  float _1480;
  float _1487;
  float _1491;
  float _1493;
  float _1495;
  float _1497;
  float4 _1501;
  float4 _1529;
  int _1539;
  int _1540;
  int _1541;
  int _1554;
  float _1571;
  float _1572;
  float _1573;
  float _1577;
  float _1578;
  float _1579;
  float _1581;
  float _1590;
  float4 _1593;
  float4 _1599;
  float _1615;
  float _1618;
  float _1620;
  float _1621;
  float _1622;
  int _1632;
  float4 _1638;
  float4 _1666;
  int _1676;
  int _1677;
  int _1678;
  int _1691;
  float _1702;
  float _1703;
  float _1704;
  float _1706;
  float _1715;
  float4 _1716;
  float4 _1721;
  float _1737;
  float _1740;
  float _1742;
  float _1743;
  float _1744;
  float4 _1756;
  float4 _1784;
  int _1794;
  int _1795;
  int _1796;
  int _1809;
  float _1816;
  float _1817;
  float _1818;
  float _1820;
  float _1829;
  float4 _1830;
  float4 _1835;
  float _1851;
  float _1854;
  float _1864;
  float _1916;
  float _1917;
  float _1918;
  float _1920;
  float _1921;
  float _1922;
  float _1925;
  float _1926;
  float _1927;
  float _1955;
  float _1956;
  float _1957;
  float _1963;
  float _1993;
  float _2003;
  float _2004;
  float _2005;
  float _2006;
  float _2020;
  float _2024;
  float _2025;
  float _2026;
  float _2036;
  float _2037;
  float _2038;
  float _2040;
  float _2041;
  float _2042;
  float _2043;
  float _2044;
  float _2045;
  float _2047;
  float _2049;
  float _2050;
  float _2063;
  float _2066;
  float _2067;
  float _2069;
  float _2077;
  float _2087;
  float _2088;
  float _2089;
  float _2115;
  float _2124;
  float _2137;
  float _2138;
  float _2139;
  float _2141;
  float _2145;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  bool _2152;
  float _2156;
  float _2157;
  float _2158;
  bool _2159;
  float _2163;
  float _2164;
  float _2165;
  float _2166;
  float _2167;
  float _2168;
  float _2169;
  float _2173;
  bool _2174;
  float _2175;
  float _2176;
  float _2177;
  float _2180;
  float _2187;
  float _2188;
  float _2189;
  float _2192;
  float _2196;
  bool _2197;
  float _2200;
  float _2207;
  float _2208;
  float _2209;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2222;
  float _2225;
  float _2228;
  float _2231;
  float _2241;
  float _2245;
  float _2251;
  float _2254;
  float _2257;
  float _2259;
  float _2264;
  float _2267;
  float _2274;
  float _2279;
  float _2284;
  float _2298;
  float _2306;
  float _2307;
  float _2308;
  float _2309;
  float _2310;
  float _2311;
  float _2315;
  float _2316;
  float _2317;
  float _2321;
  float _2322;
  float _2323;
  float _2340;
  float _2342;
  int _2346;
  int _2347;
  float _2370;
  float _2371;
  float _2372;
  float _2378;
  float _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2383;
  float _2399;
  float _2400;
  float _2401;
  int _2404;
  int _2413;
  uint2 _2417;
  int _2424;
  float _2434;
  float _2435;
  float _2436;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  int _2443;
  int _2444;
  int _2446;
  int _2447;
  float _2448;
  float _2449;
  float _2450;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  float _2460;
  bool _2461;
  float _2481;
  float _2482;
  float _2487;
  float _2491;
  float _2492;
  float _2493;
  float _2495;
  float _2496;
  float _2497;
  float _2498;
  float _2499;
  float _2501;
  float _2503;
  float _2508;
  float _2509;
  float _2511;
  float _2526;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2565;
  float _2569;
  float _2570;
  float _2571;
  float _2573;
  float _2574;
  float _2575;
  float _2576;
  float _2586;
  float _2589;
  float _2597;
  bool _2600;
  bool _2601;
  bool _2602;
  bool _2603;
  float _2620;
  float _2629;
  float _2630;
  float _2631;
  float _2633;
  float _2634;
  float _2635;
  float _2636;
  float _2637;
  float _2638;
  float _2642;
  float _2643;
  float _2645;
  float _2657;
  float _2664;
  float4 _2693;
  float _2706;
  float _2707;
  float _2729;
  float _2752;
  float _2772;
  float _2773;
  float4 _2776;
  float4 _2781;
  float _2791;
  float _2792;
  float _2793;
  float _2797;
  bool _2820;
  int _2825;
  int _2826;
  float _2866;
  float _2867;
  float _2868;
  float _2869;
  float _2882;
  float _2883;
  float _2884;
  float _2885;
  float _2888;
  float4 _2900;
  float _2904;
  float4 _2915;
  uint4 _2923;
  float _2929;
  float _2932;
  float _2936;
  float _2940;
  float _2941;
  float _2942;
  float4 _2962;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2973;
  float _2981;
  float _2982;
  float _2983;
  float _2984;
  float _2986;
  float _3013;
  float _3056;
  int __loop_jump_target = -1;
  _54 = (uint)(SV_Position.x);
  _55 = (uint)(SV_Position.y);
  _57 = __3__36__0__0__g_depthTranslucent.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _60 = (TEXCOORD.x * 2.0f) + -1.0f;
  _62 = 1.0f - (TEXCOORD.y * 2.0f);
  _63 = max(1e-07f, _57.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _85 = mad((_invViewProjRelative[0].y), _62, ((_invViewProjRelative[0].x) * _60));
  _89 = mad((_invViewProjRelative[1].y), _62, ((_invViewProjRelative[1].x) * _60));
  _93 = mad((_invViewProjRelative[2].y), _62, ((_invViewProjRelative[2].x) * _60));
  _97 = mad((_invViewProjRelative[3].y), _62, ((_invViewProjRelative[3].x) * _60));
  _99 = mad((_invViewProjRelative[3].z), _63, _97) + (_invViewProjRelative[3].w);
  _100 = (mad((_invViewProjRelative[0].z), _63, _85) + (_invViewProjRelative[0].w)) / _99;
  _101 = (mad((_invViewProjRelative[1].z), _63, _89) + (_invViewProjRelative[1].w)) / _99;
  _102 = (mad((_invViewProjRelative[2].z), _63, _93) + (_invViewProjRelative[2].w)) / _99;
  _106 = -0.0f - _viewPos.y;
  _108 = _viewPos.x + _100;
  _109 = _viewPos.y + _101;
  _110 = _viewPos.z + _102;
  _112 = __3__36__0__0__g_character.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_character_load]
  _118 = __3__36__0__0__g_stencilTranslucent.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _120 = _118.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  _122 = __3__36__0__0__g_baseColor.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _125 = __3__36__0__0__g_normal.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_normal_load]
  _131 = (float)((uint)((uint)(_122.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _132 = _131 * 0.003921569f;
  _136 = (((int)((uint)((_125.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
  _146 = (saturate(_125.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _147 = (saturate(_125.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _148 = (saturate(_125.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _150 = rsqrt(dot(float3(_146, _147, _148), float3(_146, _147, _148)));  // [sem: invLength]
  _151 = _150 * _146;
  _152 = _150 * _147;
  _153 = _148 * _150;
  if ((_118.x & 126) == 24) {
    _215 = rsqrt(dot(float3(_151, _152, _153), float3(_151, _152, _153)));  // [sem: invLength]
    _216 = _215 * _151;
    _217 = _215 * _152;
    _218 = _215 * _153;
    if (!(_120 == 24)) {
      _221 = _216;
      _222 = _217;
      _223 = _218;
      _224 = _132;
      _228 = _221;
      _229 = _222;
      _230 = _223;
      _231 = _224;
      _232 = select((_120 == 25), 0.6f, 0.0f);
    } else {
      _228 = _216;
      _229 = _217;
      _230 = _218;
      _231 = _132;
      _232 = 1.0f;
    }
  } else {
    _166 = (((float)((uint)((uint)(((uint)((uint)(_122.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _167 = (_131 * 0.007843138f) + -1.0f;
    _170 = (_166 + _167) * 0.5f;
    _171 = (_166 - _167) * 0.5f;
    _175 = (1.0f - abs(_170)) - abs(_171);
    _177 = rsqrt(dot(float3(_170, _171, _175), float3(_170, _171, _175)));  // [sem: invLength]
    _178 = _177 * _170;
    _179 = _177 * _171;
    _180 = _177 * _175;
    _182 = select((_153 >= 0.0f), 1.0f, -1.0f);
    _185 = -0.0f - (1.0f / (_182 + _153));
    _187 = (_151 * _152) * _185;
    _199 = mad(_180, _151, mad(_179, _187, (((((_151 * _151) * _182) * _185) + 1.0f) * _178)));
    _203 = mad(_180, _152, mad(_179, (((_152 * _152) * _185) + _182), ((_178 * _182) * _187)));
    _207 = mad(_180, _153, mad(_179, (-0.0f - _152), (-0.0f - ((_182 * _151) * _178))));
    _209 = rsqrt(dot(float3(_199, _203, _207), float3(_199, _203, _207)));  // [sem: invLength]
    _221 = (_209 * _199);
    _222 = (_209 * _203);
    _223 = (_209 * _207);
    _224 = (((float)((uint)((uint)(_122.z & 255)))) * 0.003921569f);
    _228 = _221;
    _229 = _222;
    _230 = _223;
    _231 = _224;
    _232 = select((_120 == 25), 0.6f, 0.0f);
  }
  _234 = (_120 == 29);
  _235 = _234 || _136;
  _236 = select(_235, 1.0f, 0.0f);
  if (_136) {
    if (_234) {
      _246 = select(((((int)((uint)(_231 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
      _249 = _246;
      _250 = (_229 < 0.0f);
    } else {
      _249 = 0.0f;
      _250 = false;
    }
  } else {
    if (_234) {
      _246 = 0.0f;
      _249 = _246;
      _250 = (_229 < 0.0f);
    } else {
      _249 = 0.0f;
      _250 = false;
    }
  }
  _259 = sqrt(((_101 * _101) + (_100 * _100)) + (_102 * _102));
  _260 = max(1e-05f, _259);
  _261 = (-0.0f - _100) / _260;
  _262 = (-0.0f - _101) / _260;
  _263 = (-0.0f - _102) / _260;
  _264 = dot(float3(_228, _229, _230), float3(_261, _262, _263));
  if (_234) {
    _266 = select(_250, 1.33f, 1.0f);
    _267 = select(_250, 1.0f, 1.33f);
    _269 = saturate(saturate(_264));  // [sem: expr_sat]
    _270 = _266 / _267;
    _274 = (_270 * _270) * (1.0f - (_269 * _269));
    if (!(_274 >= 1.0f)) {
      _278 = sqrt(1.0f - _274);
      _279 = _269 * _266;
      _280 = _278 * _267;
      _283 = (_279 - _280) / (_280 + _279);
      _284 = _269 * _267;
      _285 = _278 * _266;
      _288 = (_284 - _285) / (_285 + _284);
      _294 = (((_288 * _288) + (_283 * _283)) * 0.5f);
    } else {
      _294 = 1.0f;
    }
    _295 = 1.0f - _294;
    if (_250) {
      _304 = _295;
      _305 = max(((5.0f - (saturate(_259 * 0.015625f) * 4.0f)) * _294), 1.0f);
    } else {
      _304 = _295;
      _305 = 1.0f;
    }
  } else {
    _304 = 1.0f;
    _305 = 1.0f;
  }
  _308 = (int)(floor(TEXCOORD.x));
  _309 = (int)(floor(TEXCOORD.y));
  _314 = abs(TEXCOORD.x - ((float)((int)(_308))));
  _315 = abs(TEXCOORD.y - ((float)((int)(_309))));
  _336 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_bufferSizeAndInvSize.x * select(((_308 & 1) == 0), _314, (1.0f - _314)))), ((int)(select(((_309 & 1) == 0), _315, (1.0f - _315)) * _bufferSizeAndInvSize.y)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _337 = max(1e-07f, _336);
  _345 = mad((_invViewProjRelative[3].z), _337, _97) + (_invViewProjRelative[3].w);
  _346 = (mad((_invViewProjRelative[0].z), _337, _85) + (_invViewProjRelative[0].w)) / _345;
  _347 = (mad((_invViewProjRelative[1].z), _337, _89) + (_invViewProjRelative[1].w)) / _345;
  _348 = (mad((_invViewProjRelative[2].z), _337, _93) + (_invViewProjRelative[2].w)) / _345;
  _351 = _nearFarProj.x / _63;
  _352 = _100 - _346;
  _353 = _101 - _347;
  _354 = _102 - _348;
  _360 = sqrt(((_353 * _353) + (_352 * _352)) + (_354 * _354));
  _361 = -0.0f - _261;
  _362 = -0.0f - _262;
  _363 = -0.0f - _263;
  _364 = dot(float3(_361, _362, _363), float3(_228, _229, _230));
  if (_364 < 0.0f) {
    _373 = _228;
    _374 = _229;
    _375 = _230;
    _376 = (-0.0f - _364);
    _377 = 1.0f;
    _378 = 1.33f;
  } else {
    _373 = (-0.0f - _228);
    _374 = (-0.0f - _229);
    _375 = (-0.0f - _230);
    _376 = _364;
    _377 = 1.33f;
    _378 = 1.0f;
  }
  _379 = _377 / _378;
  _384 = 1.0f - ((_379 * _379) * (1.0f - (_376 * _376)));
  if (!(_384 < 0.0f)) {
    _392 = (_379 * _376) - sqrt(_384);
    _400 = ((_392 * _373) + (_379 * _361));
    _401 = ((_392 * _374) + (_379 * _362));
    _402 = ((_392 * _375) + (_379 * _363));
  } else {
    _400 = 0.0f;
    _401 = 0.0f;
    _402 = 0.0f;
  }
  _409 = max(0.001f, sqrt(((_401 * _401) + (_400 * _400)) + (_402 * _402)));
  if (_236 < 0.5f) {
    _417 = ((_360 - _231) * _236) + _231;
    _421 = ((_400 / _409) * _417) + _100;
    _422 = ((_401 / _409) * _417) + _101;
    _423 = ((_402 / _409) * _417) + _102;
    _451 = mad((_viewProjRelative[3].z), _423, mad((_viewProjRelative[3].y), _422, ((_viewProjRelative[3].x) * _421))) + (_viewProjRelative[3].w);
    _493 = ((((mad((_viewProjRelative[0].z), _423, mad((_viewProjRelative[0].y), _422, ((_viewProjRelative[0].x) * _421))) + (_viewProjRelative[0].w)) / _451) * 0.5f) + 0.5f);
    _494 = (0.5f - (((mad((_viewProjRelative[1].z), _423, mad((_viewProjRelative[1].y), _422, ((_viewProjRelative[1].x) * _421))) + (_viewProjRelative[1].w)) / _451) * 0.5f));
  } else {
    _460 = select((_153 >= 0.0f), 1.0f, -1.0f);
    _463 = -0.0f - (1.0f / (_460 + _153));
    _465 = (_151 * _152) * _463;
    _487 = saturate(_360 * 5.0f) * (0.33000004f / (_351 + 1.0f));  // [sem: expr_sat]
    _493 = ((_487 * min(max(dot(float3(_228, _229, _230), float3(((((_151 * _151) * _460) * _463) + 1.0f), (_465 * _460), (-0.0f - (_460 * _151)))), -0.2f), 0.2f)) + TEXCOORD.x);
    _494 = ((_487 * min(max(dot(float3(_228, _229, _230), float3(_465, (((_152 * _152) * _463) + _460), (-0.0f - _152))), -0.2f), 0.2f)) + TEXCOORD.y);
  }
  _499 = abs(_264) + 0.001f;
  _503 = _100 - ((_261 * _231) / _499);
  _504 = _101 - ((_262 * _231) / _499);
  _505 = _102 - ((_263 * _231) / _499);
  _508 = (int)(floor(_493));
  _509 = (int)(floor(_494));
  _514 = abs(_493 - ((float)((int)(_508))));
  _515 = abs(_494 - ((float)((int)(_509))));
  _532 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_508 & 1) == 0), _514, (1.0f - _514)) * _bufferSizeAndInvSize.x)), ((int)(select(((_509 & 1) == 0), _515, (1.0f - _515)) * _bufferSizeAndInvSize.y)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _534 = (_493 * 2.0f) + -1.0f;
  _536 = 1.0f - (_494 * 2.0f);
  _537 = max(1e-07f, _532);
  _553 = mad((_invViewProjRelative[3].z), _537, mad((_invViewProjRelative[3].y), _536, (_534 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
  if (!(!(_532 >= _57.x))) {
    _560 = TEXCOORD.x;
    _561 = TEXCOORD.y;
    _562 = _336;
    _563 = _346;
    _564 = _347;
    _565 = _348;
  } else {
    _560 = _493;
    _561 = _494;
    _562 = _532;
    _563 = ((mad((_invViewProjRelative[0].z), _537, mad((_invViewProjRelative[0].y), _536, (_534 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _553);
    _564 = ((mad((_invViewProjRelative[1].z), _537, mad((_invViewProjRelative[1].y), _536, (_534 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _553);
    _565 = ((mad((_invViewProjRelative[2].z), _537, mad((_invViewProjRelative[2].y), _536, (_534 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _553);
  }
  _576 = __3__36__0__0__g_extinction.Load(int3(_54, _55, 0));  // [sem: _3__36__0__0__g_extinction_load]
  _581 = _576.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
  _594 = _581 / (((max(0.001f, _576.x) + -1.0f) * _232) + 1.0f);
  _595 = _581 / (((max(0.001f, _576.y) + -1.0f) * _232) + 1.0f);
  _596 = _581 / (((max(0.001f, _576.z) + -1.0f) * _232) + 1.0f);
  _597 = _594 * _576.x;
  _598 = _595 * _576.y;
  _599 = _596 * _576.z;
  _612 = ((_595 * 0.33951f) + (_594 * 0.61312f)) + (_596 * 0.04737f);
  _613 = ((_595 * 0.91636f) + (_594 * 0.0702f)) + (_596 * 0.01345f);
  _614 = ((_595 * 0.10958f) + (_594 * 0.02062f)) + (_596 * 0.8698f);
  _627 = ((_598 * 0.33951f) + (_597 * 0.61312f)) + (_599 * 0.04737f);
  _628 = ((_598 * 0.91636f) + (_597 * 0.0702f)) + (_599 * 0.01345f);
  _629 = ((_598 * 0.10958f) + (_597 * 0.02062f)) + (_599 * 0.8698f);
  _661 = mad((_dynamicShadowProjRelativeTexScale[1][2].z), _102, mad((_dynamicShadowProjRelativeTexScale[1][2].y), _101, ((_dynamicShadowProjRelativeTexScale[1][2].x) * _100))) + (_dynamicShadowProjRelativeTexScale[1][2].w);
  _664 = (float)((uint)((uint)(_55)));
  _666 = (float)((uint)((uint)(_54)));
  _676 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_bufferSizeAndInvSize.x * _664) + _666));
  _684 = (uint)((uint)((((int)((uint)((uint)((uint)(_676)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_676)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_676)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
  _692 = (uint)((uint)((((int)((uint)((uint)((uint)(_684)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_684)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_684)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_676));
  _700 = (uint)((uint)((((int)((uint)((uint)((uint)(_692)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_692)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_692)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_684));
  _708 = (uint)((uint)((((int)((uint)((uint)((uint)(_700)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_700)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_700)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_692));
  _716 = (uint)((uint)((((int)((uint)((uint)((uint)(_708)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_708)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_708)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_700));
  _724 = (uint)((uint)((((int)((uint)((uint)((uint)(_716)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_716)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_716)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_708));
  _732 = (uint)((uint)((((int)((uint)((uint)((uint)(_724)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_724)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_724)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_716));
  _740 = (uint)((uint)((((int)((uint)((uint)((uint)(_732)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_732)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_732)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_724));
  _748 = (uint)((uint)((((int)((uint)((uint)((uint)(_740)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_740)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_740)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_732));
  _756 = (uint)((uint)((((int)((uint)((uint)((uint)(_748)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_748)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_748)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_740));
  _764 = (uint)((uint)((((int)((uint)((uint)((uint)(_756)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_756)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_756)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_748));
  _772 = (uint)((uint)((((int)((uint)((uint)((uint)(_764)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_764)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_764)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_756));
  _780 = (uint)((uint)((((int)((uint)((uint)((uint)(_772)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_772)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_772)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_764));
  _788 = (uint)((uint)((((int)((uint)((uint)((uint)(_780)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_780)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_780)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_772));
  _796 = (uint)((uint)((((int)((uint)((uint)((uint)(_788)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_788)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_788)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_780));
  _798 = ((_788 & 16777215) == 0);
  if (_798) {
    _809 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788))));
  } else {
    _809 = _788;
  }
  _824 = (mad((_dynamicShadowProjRelativeTexScale[1][0].z), _102, mad((_dynamicShadowProjRelativeTexScale[1][0].y), _101, ((_dynamicShadowProjRelativeTexScale[1][0].x) * _100))) + (_dynamicShadowProjRelativeTexScale[1][0].w)) + (((_dynmaicShadowSizeAndInvSize.z * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_809)) * (uint)(48271))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.z * 0.82500005f));
  _825 = (mad((_dynamicShadowProjRelativeTexScale[1][1].z), _102, mad((_dynamicShadowProjRelativeTexScale[1][1].y), _101, ((_dynamicShadowProjRelativeTexScale[1][1].x) * _100))) + (_dynamicShadowProjRelativeTexScale[1][1].w)) + (((_dynmaicShadowSizeAndInvSize.w * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_809)) * (uint)(-1964877855))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.w * 0.82500005f));
  _826 = 4.0f / _dynmaicShadowSizeAndInvSize.y;
  _827 = 1.0f - _826;
  if (!(((!(_824 >= _826)) || (!(_824 <= _827))) || (!(_825 <= _827)))) {
    _838 = (_661 >= -1.0f) && ((_661 <= 1.0f) && (_825 >= _826));
    _845 = select(_838, _824, 0.0f);
    _846 = select(_838, _825, 0.0f);
    _847 = select(_838, _661, 0.0f);
    _848 = select(_838, 2e-05f, 0.0f);
    _849 = ((int)(uint)(_838));
  } else {
    _845 = 0.0f;
    _846 = 0.0f;
    _847 = 0.0f;
    _848 = 0.0f;
    _849 = 0;
  }
  _877 = mad((_dynamicShadowProjRelativeTexScale[0][2].z), _102, mad((_dynamicShadowProjRelativeTexScale[0][2].y), _101, ((_dynamicShadowProjRelativeTexScale[0][2].x) * _100))) + (_dynamicShadowProjRelativeTexScale[0][2].w);
  if (_798) {
    _888 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788))));
  } else {
    _888 = _788;
  }
  _903 = (mad((_dynamicShadowProjRelativeTexScale[0][0].z), _102, mad((_dynamicShadowProjRelativeTexScale[0][0].y), _101, ((_dynamicShadowProjRelativeTexScale[0][0].x) * _100))) + (_dynamicShadowProjRelativeTexScale[0][0].w)) + (((_dynmaicShadowSizeAndInvSize.z * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_888)) * (uint)(48271))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.z * 1.6500001f));
  _904 = (mad((_dynamicShadowProjRelativeTexScale[0][1].z), _102, mad((_dynamicShadowProjRelativeTexScale[0][1].y), _101, ((_dynamicShadowProjRelativeTexScale[0][1].x) * _100))) + (_dynamicShadowProjRelativeTexScale[0][1].w)) + (((_dynmaicShadowSizeAndInvSize.w * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_888)) * (uint)(-1964877855))) & 16777215))))) - (_dynmaicShadowSizeAndInvSize.w * 1.6500001f));
  if (!(((!(_903 >= _826)) || (!(_903 <= _827))) || (!(_904 <= _827)))) {
    _915 = (_877 >= -1.0f) && ((_877 <= 1.0f) && (_904 >= _826));
    _924 = select(_915, _903, _845);
    _925 = select(_915, _904, _846);
    _926 = select(_915, _877, _847);
    _927 = select(_915, 5e-06f, _848);
    _928 = select(_915, 1, _849);
    _929 = select(_915, 1, _849);
    _930 = select(_915, 0, _849);
  } else {
    _924 = _845;
    _925 = _846;
    _926 = _847;
    _927 = _848;
    _928 = _849;
    _929 = _849;
    _930 = _849;
  }
  _931 = (_929 == 0);
  [branch]
  if (_931) {
    _937 = _100 + _viewPos.x;
    _938 = _101 + _viewPos.y;
    _939 = _102 + _viewPos.z;
    _944 = _937 - (_staticShadowPosition[1].x);
    _945 = _938 - (_staticShadowPosition[1].y);
    _946 = _939 - (_staticShadowPosition[1].z);
    _974 = mad((_shadowProjRelativeTexScale[1][2].z), _946, mad((_shadowProjRelativeTexScale[1][2].y), _945, ((_shadowProjRelativeTexScale[1][2].x) * _944))) + (_shadowProjRelativeTexScale[1][2].w);
    if (_798) {
      _985 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788))));
    } else {
      _985 = _788;
    }
    _986 = _shadowSizeAndInvSize.z * 2.0f;
    _987 = _shadowSizeAndInvSize.w * 2.0f;
    _994 = _shadowSizeAndInvSize.z * 2.3841858e-07f;
    _996 = _shadowSizeAndInvSize.w * 2.3841858e-07f;
    _1000 = (mad((_shadowProjRelativeTexScale[1][0].z), _946, mad((_shadowProjRelativeTexScale[1][0].y), _945, ((_shadowProjRelativeTexScale[1][0].x) * _944))) + (_shadowProjRelativeTexScale[1][0].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_985)) * (uint)(48271))) & 16777215)))) * _994) - _986);
    _1001 = (mad((_shadowProjRelativeTexScale[1][1].z), _946, mad((_shadowProjRelativeTexScale[1][1].y), _945, ((_shadowProjRelativeTexScale[1][1].x) * _944))) + (_shadowProjRelativeTexScale[1][1].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_985)) * (uint)(-1964877855))) & 16777215)))) * _996) - _987);
    _1002 = 2.0f / _shadowSizeAndInvSize.y;
    _1003 = 1.0f - _1002;
    if (!(((!(_1000 >= _1002)) || (!(_1000 <= _1003))) || (!(_1001 <= _1003)))) {
      _1014 = (_974 >= 0.0001f) && ((_974 <= 1.0f) && (_1001 >= _1002));
      _1022 = select(_1014, _1000, _924);
      _1023 = select(_1014, _1001, _925);
      _1024 = select(_1014, _974, _926);
      _1025 = select(_1014, 0.0002f, _927);
      _1026 = select(_1014, 1, _928);
      _1027 = select(_1014, 1, _930);
    } else {
      _1022 = _924;
      _1023 = _925;
      _1024 = _926;
      _1025 = _927;
      _1026 = _928;
      _1027 = _930;
    }
    _1032 = _937 - (_staticShadowPosition[0].x);
    _1033 = _938 - (_staticShadowPosition[0].y);
    _1034 = _939 - (_staticShadowPosition[0].z);
    _1062 = mad((_shadowProjRelativeTexScale[0][2].z), _1034, mad((_shadowProjRelativeTexScale[0][2].y), _1033, ((_shadowProjRelativeTexScale[0][2].x) * _1032))) + (_shadowProjRelativeTexScale[0][2].w);
    if (_798) {
      _1073 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788))));
    } else {
      _1073 = _788;
    }
    _1084 = (mad((_shadowProjRelativeTexScale[0][0].z), _1034, mad((_shadowProjRelativeTexScale[0][0].y), _1033, ((_shadowProjRelativeTexScale[0][0].x) * _1032))) + (_shadowProjRelativeTexScale[0][0].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1073)) * (uint)(48271))) & 16777215)))) * _994) - _986);
    _1085 = (mad((_shadowProjRelativeTexScale[0][1].z), _1034, mad((_shadowProjRelativeTexScale[0][1].y), _1033, ((_shadowProjRelativeTexScale[0][1].x) * _1032))) + (_shadowProjRelativeTexScale[0][1].w)) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1073)) * (uint)(-1964877855))) & 16777215)))) * _996) - _987);
    if (!(((!(_1084 >= _1002)) || (!(_1084 <= _1003))) || (!(_1085 <= _1003)))) {
      _1096 = (_1062 >= 0.0001f) && ((_1062 <= 1.0f) && (_1085 >= _1002));
      _1104 = select(_1096, _1084, _1022);
      _1105 = select(_1096, _1085, _1023);
      _1106 = select(_1096, _1062, _1024);
      _1107 = select(_1096, 0.0002f, _1025);
      _1108 = select(_1096, 1, _1026);
      _1109 = select(_1096, 0, _1027);
    } else {
      _1104 = _1022;
      _1105 = _1023;
      _1106 = _1024;
      _1107 = _1025;
      _1108 = _1026;
      _1109 = _1027;
    }
  } else {
    _1104 = _924;
    _1105 = _925;
    _1106 = _926;
    _1107 = _927;
    _1108 = _928;
    _1109 = _930;
  }
  [branch]
  if (!(_1108 == 0)) {
    _1112 = _1106 - _1107;
    _1113 = (float)((uint)((uint)(_1109)));
    if (_931) {
      // [sem: expr_sat]
      _1128 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1104, _1105, _1113), _1112)).x));
    } else {
      // [sem: expr_sat]
      _1128 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1104, _1105, _1113), _1112)).x));
    }
  } else {
    _1128 = 1.0f;  // [sem: expr_sat]
  }
  _1148 = mad((_terrainShadowProjRelativeTexScale[0].z), _102, mad((_terrainShadowProjRelativeTexScale[0].y), _101, ((_terrainShadowProjRelativeTexScale[0].x) * _100))) + (_terrainShadowProjRelativeTexScale[0].w);
  _1152 = mad((_terrainShadowProjRelativeTexScale[1].z), _102, mad((_terrainShadowProjRelativeTexScale[1].y), _101, ((_terrainShadowProjRelativeTexScale[1].x) * _100))) + (_terrainShadowProjRelativeTexScale[1].w);
  _1156 = mad((_terrainShadowProjRelativeTexScale[2].z), _102, mad((_terrainShadowProjRelativeTexScale[2].y), _101, ((_terrainShadowProjRelativeTexScale[2].x) * _100))) + (_terrainShadowProjRelativeTexScale[2].w);
  if (saturate(_1148) == _1148) {
    if ((_1156 >= 0.0001f) && ((_1156 <= 1.0f) && (saturate(_1152) == _1152))) {
      _1171 = frac((_1148 * 1024.0f) + -0.5f);
      _1175 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1148, _1152));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
      _1180 = _1156 + -0.005f;
      _1185 = select((_1175.w > _1180), 1.0f, 0.0f);
      _1187 = select((_1175.x > _1180), 1.0f, 0.0f);
      _1194 = ((select((_1175.z > _1180), 1.0f, 0.0f) - _1185) * _1171) + _1185;
      // [sem: expr_sat]
      _1200 = saturate((((((select((_1175.y > _1180), 1.0f, 0.0f) - _1187) * _1171) + _1187) - _1194) * frac((_1152 * 1024.0f) + -0.5f)) + _1194);
    } else {
      _1200 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    _1200 = 1.0f;  // [sem: expr_sat]
  }
  _1204 = (_sunDirection.y > 0.0f);
  if ((_1204) || ((!(_1204)) && (_sunDirection.y > _moonDirection.y))) {
    _1216 = _sunDirection.x;
    _1217 = _sunDirection.y;
    _1218 = _sunDirection.z;
  } else {
    _1216 = _moonDirection.x;
    _1217 = _moonDirection.y;
    _1218 = _moonDirection.z;
  }
  if ((_1204) || ((!(_1204)) && (_sunDirection.y > _moonDirection.y))) {
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _1240 = saturate(((_106 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _1240 = 0.0f;  // [sem: expr_sat]
    }
    _1296 = (exp2(((-0.0f - ((_underwaterLightExtinction * _1240) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
  } else {
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _1272 = saturate(((_106 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _1272 = 0.0f;  // [sem: expr_sat]
    }
    _1296 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _1272) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
  }
  _1299 = _earthRadius + _109;
  _1305 = sqrt(((_110 * _110) + (_108 * _108)) + (_1299 * _1299));
  _1310 = dot(float3((_108 / _1305), (_1299 / _1305), (_110 / _1305)), float3(_1216, _1217, _1218));
  _1316 = min(max(((_1305 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
  _1324 = max(_1316, 0.0f);
  _1331 = (-0.0f - sqrt((_1324 + (_earthRadius * 2.0f)) * _1324)) / (_1324 + _earthRadius);
  if (_1310 > _1331) {
    _1354 = ((exp2(log2(saturate((_1310 - _1331) / (1.0f - _1331))) * 0.2f) * 0.4921875f) + 0.50390625f);
  } else {
    _1354 = ((exp2(log2(saturate((_1331 - _1310) / (_1331 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
  }
  // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
  _1359 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1316 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1354), 0.0f);
  _1381 = ((_1359.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
  _1399 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _1359.x) + _1381) * -1.442695f);
  _1400 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _1359.x) + _1381) * -1.442695f);
  _1401 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _1359.x) + _1381) * -1.442695f);
  _1420 = sqrt((_100 * _100) + (_102 * _102));
  _1427 = _cloudAltitude - (max(((_1420 * _1420) + -400000.0f), 0.0f) * 1e-06f);
  _1439 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1217 > 0.0f))) - (int)((int)(uint)((int)(_1217 < 0.0f)))))) * 0.5f))) + _1427;
  if (_109 < _1427) {
    _1442 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1216, _1217, _1218));
    _1448 = select((abs(_1442) < 1e-08f), 1e+08f, ((_1439 - dot(float3(0.0f, 1.0f, 0.0f), float3(_108, _109, _110))) / _1442));
    _1454 = ((_1448 * _1216) + _108);
    _1455 = _1439;
    _1456 = ((_1448 * _1218) + _110);
  } else {
    _1454 = _108;
    _1455 = _109;
    _1456 = _110;
  }
  _1478 = saturate(abs(_1217) * 4.0f);  // [sem: expr_sat]
  _1480 = (_1478 * _1478) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1454 - _viewPos.x) * 5e-05f) + 0.5f), ((_1455 - _cloudAltitude) / _cloudThickness), (((_1456 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
  _1487 = ((1.0f - _1480) * saturate(((_109 - _cloudAltitude) - _cloudThickness) * 0.1f)) + _1480;
  _1491 = _cubemapViewPosRelative.w * (_1296 * min(_1128, _1200));
  _1493 = (_1491 * (((_1400 * 0.33951f) + (_1399 * 0.61312f)) + (_1401 * 0.04737f))) * _1487;
  _1495 = (_1491 * (((_1400 * 0.91636f) + (_1399 * 0.0702f)) + (_1401 * 0.01345f))) * _1487;
  _1497 = (_1491 * (((_1400 * 0.10958f) + (_1399 * 0.02062f)) + (_1401 * 0.8698f))) * _1487;
  _1499 = 0;
  while(true) {
    _1501 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1499) + (int)(20)))];
    _1529 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1499) + (int)(36)))];
    _1539 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _100) * _1501.w) + _1529.x));
    _1540 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _101) * _1501.w) + _1529.y));
    _1541 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _102) * _1501.w) + _1529.z));
    if (!(((((int)_1539 >= (int)((int)(_1501.x + -63.0f))) && ((int)_1539 < (int)((int)(_1501.x + 63.0f)))) && (((int)_1540 >= (int)((int)(_1501.y + -31.0f))) && ((int)_1540 < (int)((int)(_1501.y + 31.0f))))) && (((int)_1541 >= (int)((int)(_1501.z + -63.0f))) && ((int)_1541 < (int)((int)(_1501.z + 63.0f)))))) {
      _1554 = (int)(_1499) + (int)(1);
      if ((uint)_1554 < (uint)8) {
        _1499 = _1554;
        continue;
      } else {
        _1557 = -10000;
      }
    } else {
      _1557 = _1499;
    }
    if ((uint)_1557 < (uint)3) {
      _1571 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _100) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1572 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _101) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1573 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _102) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1577 = 1.0f / ((float)((uint)((uint)(1) << (_1557 & 31))));
      _1578 = _1571 * _1577;
      _1579 = _1572 * _1577;
      _1581 = frac(_1573 * _1577);
      _1590 = ((((float)((uint)((uint)((uint)(_1557)) * (uint)(66)))) + 1.0f) + ((select((_1581 < 0.0f), 1.0f, 0.0f) + _1581) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1593 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1578, _1579, _1590), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1599 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1578, _1579, _1590), 0.0f);
      _1615 = (max(0.0f, ((sqrt(((_1593.y * _1593.y) + (_1593.z * _1593.z)) + (_1593.w * _1593.w)) * 1.0233277f) + (_1593.x * 0.88622755f))) * 1.3333309f) - (_1599.y * 0.5f);
      _1618 = _1615 - (_1599.x * 0.5f);
      _1620 = max(0.0f, (_1618 + _1599.x));
      _1621 = max(0.0f, (_1615 + _1599.y));
      _1622 = max(0.0f, _1618);
      [branch]
      if ((_1599.z == 0.0f) && (((_1620 == 0.0f) && (_1621 == 0.0f)) && (_1622 == 0.0f))) {
        _1632 = min((int)(3), (int)(((int)(_1557) + (int)(1))));
        if ((uint)_1632 < (uint)8) {
          _1636 = _1632;
          while(true) {
            _1638 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1636)) + (uint)(20)))];
            _1666 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1636)) + (uint)(36)))];
            _1676 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _100) * _1638.w) + _1666.x));
            _1677 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _101) * _1638.w) + _1666.y));
            _1678 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _102) * _1638.w) + _1666.z));
            if (!(((((int)_1676 >= (int)((int)(_1638.x + -63.0f))) && ((int)_1676 < (int)((int)(_1638.x + 63.0f)))) && (((int)_1677 >= (int)((int)(_1638.y + -31.0f))) && ((int)_1677 < (int)((int)(_1638.y + 31.0f))))) && (((int)_1678 >= (int)((int)(_1638.z + -63.0f))) && ((int)_1678 < (int)((int)(_1638.z + 63.0f)))))) {
              _1691 = (int)(_1636) + (int)(1);
              if ((uint)_1691 < (uint)8) {
                _1636 = _1691;
                continue;
              } else {
                _1694 = -10000;
              }
            } else {
              _1694 = _1636;
            }
            _1696 = _1694;
            break;
          }
        } else {
          _1696 = -10000;
        }
        if ((uint)_1696 < (uint)4) {
          _1702 = 1.0f / ((float)((uint)((uint)(1) << (_1696 & 31))));
          _1703 = _1702 * _1571;
          _1704 = _1702 * _1572;
          _1706 = frac(_1702 * _1573);
          _1715 = ((((float)((uint)((uint)((uint)(_1696)) * (uint)(66)))) + 1.0f) + ((select((_1706 < 0.0f), 1.0f, 0.0f) + _1706) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1716 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1703, _1704, _1715), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1721 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1703, _1704, _1715), 0.0f);
          _1737 = (max(0.0f, ((sqrt(((_1716.y * _1716.y) + (_1716.z * _1716.z)) + (_1716.w * _1716.w)) * 1.0233277f) + (_1716.x * 0.88622755f))) * 1.3333309f) - (_1721.y * 0.5f);
          _1740 = _1737 - (_1721.x * 0.5f);
          _1742 = max(0.0f, (_1740 + _1721.x));
          _1743 = max(0.0f, (_1737 + _1721.y));
          _1744 = max(0.0f, _1740);
          if ((_1721.z == 0.0f) && (((_1742 == 0.0f) && (_1743 == 0.0f)) && (_1744 == 0.0f))) {
            _1754 = 3;
            while(true) {
              _1756 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1754) + (int)(20)))];
              _1784 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1754) + (int)(36)))];
              _1794 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _100) * _1756.w) + _1784.x));
              _1795 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _101) * _1756.w) + _1784.y));
              _1796 = (int)(floor(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _102) * _1756.w) + _1784.z));
              if (!(((((int)_1794 >= (int)((int)(_1756.x + -63.0f))) && ((int)_1794 < (int)((int)(_1756.x + 63.0f)))) && (((int)_1795 >= (int)((int)(_1756.y + -31.0f))) && ((int)_1795 < (int)((int)(_1756.y + 31.0f))))) && (((int)_1796 >= (int)((int)(_1756.z + -63.0f))) && ((int)_1796 < (int)((int)(_1756.z + 63.0f)))))) {
                _1809 = (int)(_1754) + (int)(1);
                if ((uint)_1809 < (uint)8) {
                  _1754 = _1809;
                  continue;
                } else {
                  _1812 = -10000;
                }
              } else {
                _1812 = _1754;
              }
              _1816 = 1.0f / ((float)((uint)((uint)(1) << (_1812 & 31))));
              _1817 = _1816 * _1571;
              _1818 = _1816 * _1572;
              _1820 = frac(_1816 * _1573);
              _1829 = ((((float)((uint)((uint)((uint)(_1812)) * (uint)(66)))) + 1.0f) + ((select((_1820 < 0.0f), 1.0f, 0.0f) + _1820) * 64.0f)) * 0.003787879f;
              // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
              _1830 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1817, _1818, _1829), 0.0f);
              // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
              _1835 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1817, _1818, _1829), 0.0f);
              _1851 = (max(0.0f, ((sqrt(((_1830.y * _1830.y) + (_1830.z * _1830.z)) + (_1830.w * _1830.w)) * 1.0233277f) + (_1830.x * 0.88622755f))) * 1.3333309f) - (_1835.y * 0.5f);
              _1854 = _1851 - (_1835.x * 0.5f);
              _1860 = max(0.0f, (_1854 + _1835.x));
              _1861 = max(0.0f, (_1851 + _1835.y));
              _1862 = max(0.0f, _1854);
              _1863 = _1835.z;
              break;
            }
          } else {
            _1860 = _1742;
            _1861 = _1743;
            _1862 = _1744;
            _1863 = _1721.z;
          }
        } else {
          _1860 = _1620;
          _1861 = _1621;
          _1862 = _1622;
          _1863 = _1599.z;
        }
      } else {
        _1860 = _1620;
        _1861 = _1621;
        _1862 = _1622;
        _1863 = _1599.z;
      }
      _1864 = max(0.01f, _1863);
      _1875 = ((_1860 / _1864) * 3.1415927f);
      _1876 = ((_1861 / _1864) * 3.1415927f);
      _1877 = ((_1862 / _1864) * 3.1415927f);
      _1878 = saturate((_351 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1875 = 0.0f;
      _1876 = 0.0f;
      _1877 = 0.0f;
      _1878 = 1.0f;  // [sem: expr_sat]
    }
    _1916 = _229 * -1.0233277f;
    _1917 = _230 * 1.0233277f;
    _1918 = _228 * -1.0233277f;
    _1920 = (_228 * 0.8580852f) * _229;
    _1921 = _230 * -0.8580852f;
    _1922 = _1921 * _229;
    _1925 = ((_230 * _230) * 0.74312484f) + -0.24770829f;
    _1926 = _1921 * _228;
    _1927 = ((_228 * _228) - (_229 * _229)) * 0.4290426f;
    _1955 = _100 - (_503 + (_236 * (_563 - _503)));
    _1956 = _101 - (_504 + (_236 * (_564 - _504)));
    _1957 = _102 - (_505 + (_236 * (_565 - _505)));
    _1963 = sqrt(((_1956 * _1956) + (_1955 * _1955)) + (_1957 * _1957));
    if (_259 > 5000.0f) {
      _1981 = (((saturate(max((_259 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_60, _62), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _1963);
    } else {
      _1981 = _1963;
    }
    if (_235) {
      _1992 = ((saturate(_1981 * 10.0f) * ((_231 - _1981) + ((_1981 - _231) * ((float)((bool)(_136)))))) + _1981);
    } else {
      _1992 = _1981;
    }
    _1993 = _1992 * 2.0f;
    _2003 = -0.0f - max(1e-05f, ((_1993 * _612) / _1992));
    _2004 = -0.0f - max(1e-05f, ((_1993 * _613) / _1992));
    _2005 = -0.0f - max(1e-05f, ((_1993 * _614) / _1992));
    _2006 = _1992 * 1.442695f;
    _2020 = max(1e-05f, _1992) * -1.442695f;
    _2024 = exp2(_2020 * _612);
    _2025 = exp2(_2020 * _613);
    _2026 = exp2(_2020 * _614);
    _2036 = _1216 + _261;
    _2037 = _1217 + _262;
    _2038 = _1218 + _263;
    _2040 = rsqrt(dot(float3(_2036, _2037, _2038), float3(_2036, _2037, _2038)));  // [sem: invLength]
    _2041 = _2040 * _2036;
    _2042 = _2040 * _2037;
    _2043 = _2040 * _2038;
    _2044 = dot(float3(_228, _229, _230), float3(_1216, _1217, _1218));
    _2045 = dot(float3(_228, _229, _230), float3(_2041, _2042, _2043));
    _2047 = dot(float3(_361, _362, _363), float3(_1216, _1217, _1218));
    _2049 = (_2047 * _2047) + 1.0f;
    _2050 = _2047 * 0.5f;
    _2063 = max(((_2049 / exp2(log2(1.0625f - _2050) * 1.5f)) * 0.054257367f), ((_2049 / exp2(log2(_2050 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2066 = saturate(1.0f - saturate(dot(float3(_261, _262, _263), float3(_2041, _2042, _2043))));  // [sem: expr_sat]
    _2067 = _2066 * _2066;
    _2069 = (_2067 * _2067) * _2066;
    _2077 = (((dot(float3(_261, _262, _263), float3(_1216, _1217, _1218)) * 0.5f) + 0.5f) * _1992) + _1992;
    _2087 = -0.0f - max(1e-05f, ((_2077 * _612) / _1992));
    _2088 = -0.0f - max(1e-05f, ((_2077 * _613) / _1992));
    _2089 = -0.0f - max(1e-05f, ((_2077 * _614) / _1992));
    _2115 = (_264 * 0.9996f) + 0.0004f;
    _2124 = 1.0f - ((_2045 * _2045) * 0.9999998f);
    _2137 = -0.0f - min(0.0f, (-0.0f - ((((_627 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1920, _1922, _1925, _1926), float4(_precomputedAmbient1.x, _precomputedAmbient1.y, _precomputedAmbient1.z, _precomputedAmbient1.w)) + dot(float4(0.88622755f, _1916, _1917, _1918), float4(_precomputedAmbient0.x, _precomputedAmbient0.y, _precomputedAmbient0.z, _precomputedAmbient0.w))) + (_precomputedAmbient6.x * _1927))) - _1875) * _1878) + _1875)) * ((exp2(_2006 * _2003) + -1.0f) / _2003)) + (((_1493 * _627) * _2063) * ((exp2(_2006 * _2087) + -1.0f) / _2087)))));
    _2138 = -0.0f - min(0.0f, (-0.0f - ((((_628 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1916, _1917, _1918), float4(_precomputedAmbient2.x, _precomputedAmbient2.y, _precomputedAmbient2.z, _precomputedAmbient2.w)) + (_precomputedAmbient6.y * _1927)) + dot(float4(_1920, _1922, _1925, _1926), float4(_precomputedAmbient3.x, _precomputedAmbient3.y, _precomputedAmbient3.z, _precomputedAmbient3.w)))) - _1876) * _1878) + _1876)) * ((exp2(_2006 * _2004) + -1.0f) / _2004)) + (((_1495 * _628) * _2063) * ((exp2(_2006 * _2088) + -1.0f) / _2088)))));
    _2139 = -0.0f - min(0.0f, (-0.0f - ((((_629 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1916, _1917, _1918), float4(_precomputedAmbient4.x, _precomputedAmbient4.y, _precomputedAmbient4.z, _precomputedAmbient4.w)) + (_precomputedAmbient6.z * _1927)) + dot(float4(_1920, _1922, _1925, _1926), float4(_precomputedAmbient5.x, _precomputedAmbient5.y, _precomputedAmbient5.z, _precomputedAmbient5.w)))) - _1877) * _1878) + _1877)) * ((exp2(_2006 * _2005) + -1.0f) / _2005)) + (((_1497 * _629) * _2063) * ((exp2(_2006 * _2089) + -1.0f) / _2089)))));
    _2141 = -0.0f - (saturate(_2044) * max((((0.5f / ((((_2044 * 0.9996f) + 0.0004f) * _264) + (_2044 * _2115))) * (lerp(_2069, 1.0f, 0.04f))) * (5.0929575e-08f / (_2124 * _2124))), 0.0f));
    _2145 = min(0.0f, (_1493 * _2141));
    _2146 = min(0.0f, (_1495 * _2141));
    _2147 = min(0.0f, (_1497 * _2141));
    _2148 = -0.0f - _2145;
    _2149 = -0.0f - _2146;
    _2150 = -0.0f - _2147;
    if (_250) {
      _2152 = (_229 < 0.0f);
      _2156 = select(_2152, (-0.0f - _228), _228);
      _2157 = select(_2152, (-0.0f - _229), _229);
      _2158 = select(_2152, (-0.0f - _230), _230);
      _2159 = (_152 < 0.0f);
      _2163 = select(_2159, (-0.0f - _151), _151);
      _2164 = select(_2159, (-0.0f - _152), _152);
      _2165 = select(_2159, (-0.0f - _153), _153);
      _2166 = -0.0f - _1216;
      _2167 = -0.0f - _1217;
      _2168 = -0.0f - _1218;
      _2169 = dot(float3(_2166, _2167, _2168), float3(_2156, _2157, _2158));
      _2173 = 1.0f - ((1.0f - (_2169 * _2169)) * 0.5627814f);
      _2174 = (_2173 >= 0.0f);
      _2175 = _1216 * -0.7501876f;
      _2176 = _1217 * -0.7501876f;
      _2177 = _1218 * -0.7501876f;
      _2180 = (_2169 * 0.7501876f) + sqrt(_2173);
      _2187 = select(_2174, (_2175 - (_2180 * _2156)), 0.0f);
      _2188 = select(_2174, (_2176 - (_2180 * _2157)), 0.0f);
      _2189 = select(_2174, (_2177 - (_2180 * _2158)), 0.0f);
      _2192 = dot(float3(_2166, _2167, _2168), float3(_2163, _2164, _2165));
      _2196 = 1.0f - ((1.0f - (_2192 * _2192)) * 0.5627814f);
      _2197 = (_2196 >= 0.0f);
      _2200 = (_2192 * 0.7501876f) + sqrt(_2196);
      _2207 = select(_2197, (_2175 - (_2200 * _2163)), 0.0f);
      _2208 = select(_2197, (_2176 - (_2200 * _2164)), 0.0f);
      _2209 = select(_2197, (_2177 - (_2200 * _2165)), 0.0f);
      _2212 = -0.0f - rsqrt(dot(float3(_2187, _2188, _2189), float3(_2187, _2188, _2189)));
      _2213 = _2187 * _2212;
      _2214 = _2188 * _2212;
      _2215 = _2189 * _2212;
      _2216 = -0.0f - rsqrt(dot(float3(_2207, _2208, _2209), float3(_2207, _2208, _2209)));
      _2217 = _2207 * _2216;
      _2218 = _2208 * _2216;
      _2219 = _2209 * _2216;
      _2222 = (_2218 * _1218) - (_2219 * _1217);
      _2225 = (_2219 * _1216) - (_2217 * _1218);
      _2228 = (_2217 * _1217) - (_2218 * _1216);
      _2231 = min(max(dot(float3(_2217, _2218, _2219), float3(_1216, _1217, _1218)), -0.999f), 1.0f);
      _2241 = dot(float3(_2222, _2225, _2228), float3(_2213, _2214, _2215));
      _2245 = _2231 + 1.0f;
      _2251 = ((((_2222 * _2241) / _2245) + (_2231 * _2213)) - (_2228 * _2214)) + (_2225 * _2215);
      _2254 = ((((_2225 * _2241) / _2245) + (_2231 * _2214)) - (_2222 * _2215)) + (_2228 * _2213);
      _2257 = (((_2231 * _2215) - (_2225 * _2213)) + (_2222 * _2214)) + ((_2228 * _2241) / _2245);
      _2259 = rsqrt(dot(float3(_2251, _2254, _2257), float3(_2251, _2254, _2257)));  // [sem: invLength]
      _2264 = saturate(dot(float3(_361, _362, _363), float3((_2251 * _2259), (_2254 * _2259), (_2257 * _2259))));  // [sem: expr_sat]
      _2267 = saturate((_1217 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2274 = saturate((_2264 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2279 = saturate((_2264 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2284 = saturate((_2264 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2298 = ((_2267 * _2267) * (3.0f - (_2267 * 2.0f))) * (((((_2279 * _2279) * 0.012f) * (3.0f - (_2279 * 2.0f))) + (((_2274 * _2274) * 0.075f) * (3.0f - (_2274 * 2.0f)))) + (((_2284 * _2284) * 0.025f) * (3.0f - (_2284 * 2.0f))));
      _2303 = (_2298 * _1493);
      _2304 = (_2298 * _1495);
      _2305 = (_2298 * _1497);
    } else {
      _2303 = 0.0f;
      _2304 = 0.0f;
      _2305 = 0.0f;
    }
    _2306 = QuadReadLaneAt(_2148, 0);
    _2307 = QuadReadLaneAt(_2149, 0);
    _2308 = QuadReadLaneAt(_2150, 0);
    _2309 = QuadReadLaneAt(_2148, 1);
    _2310 = QuadReadLaneAt(_2149, 1);
    _2311 = QuadReadLaneAt(_2150, 1);
    _2315 = QuadReadLaneAt(_2148, 2);
    _2316 = QuadReadLaneAt(_2149, 2);
    _2317 = QuadReadLaneAt(_2150, 2);
    _2321 = QuadReadLaneAt(_2148, 3);
    _2322 = QuadReadLaneAt(_2149, 3);
    _2323 = QuadReadLaneAt(_2150, 3);
    _2340 = ((float)((uint)((uint)(_glareSourceSpecularSize.x)))) * _bufferSizeAndInvSize.z;
    _2342 = ((float)((uint)((uint)(_glareSourceSpecularSize.y)))) * _bufferSizeAndInvSize.w;
    _2346 = (int)(floor(_2340 * (_666 + 1.0f)));
    _2347 = (int)(floor(_2342 * (_664 + 1.0f)));
    if ((((int)(_55) | (int)(_54)) & 1) == 0) {
      [branch]
      if ((_2347 != ((int)(floor(_2342 * (_664 + -1.0f))))) && (_2346 != ((int)(floor(_2340 * (_666 + -1.0f)))))) {
        _2370 = log2(((((_2309 + _2306) + _2315) + _2321) * 0.25f) + 1.0f) * 0.30103f;
        _2371 = log2(((((_2310 + _2307) + _2316) + _2322) * 0.25f) + 1.0f) * 0.30103f;
        _2372 = log2(((((_2311 + _2308) + _2317) + _2323) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2346, _2347)] = float3((_2370 * _2370), (_2371 * _2371), (_2372 * _2372));
      }
    }
    _2378 = _2145 * -20.0f;
    _2379 = _2146 * -20.0f;
    _2380 = _2147 * -20.0f;
    _2381 = select(_234, _2378, _2148);
    _2382 = select(_234, _2379, _2149);
    _2383 = select(_234, _2380, _2150);
    if (_234) {
      _2399 = _108 - _viewPos.x;
      _2400 = _109 - _viewPos.y;
      _2401 = _110 - _viewPos.z;
      _2404 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2413 = ((int)((uint)(_tiledRadianceCacheParams.x))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2417 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_bufferSizeAndInvSize.x * TEXCOORD.x)) >> _2413), ((int)((int)(_bufferSizeAndInvSize.y * TEXCOORD.y)) >> _2413), 0));
      _2424 = select((((int)(_2417.x) | (int)(_2417.y)) != 0), (((uint)((uint)(_2417.x)) >> 16) & 32767), 32767);
      if ((_2424 != 32767) && ((uint)_2424 < (uint)_2404)) {
        _2434 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._position.x;
        _2435 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._position.y;
        _2436 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._position.z;
        _2438 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._color.x;
        _2439 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._color.y;
        _2440 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._color.z;
        _2441 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._color.w;
        _2443 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._up.x;
        _2444 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._up.y;
        _2446 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._look.x;
        _2447 = __3__37__0__0__g_manyLightsDataBuffer[_2424]._look.y;
        _2448 = _2434 - _2399;
        _2449 = _2435 - _2400;
        _2450 = _2436 - _2401;
        _2456 = sqrt(((_2448 * _2448) + (_2449 * _2449)) + (_2450 * _2450));
        _2457 = 1.0f / _2456;
        _2458 = _2457 * _2448;
        _2459 = _2457 * _2449;
        _2460 = _2457 * _2450;
        _2461 = (_2441 > 99999.0f);
        if (!_2461) {
          _2480 = min(min(512.0f, ((_cavityParams.w * 192.0f) + 128.0f)), ((((min(0.6f, ((_cavityParams.w * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_exposure2.x * 8.0f))) * dot(float3(_2438, _2439, _2440), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2480 = _2441;
        }
        _2481 = abs(_2441);
        _2482 = _2456 * _2456;
        _2487 = select((_2481 > 99999.0f), 1.0f, (1.0f / max((_2481 * _2481), _2482)));
        _2491 = _2458 - _261;
        _2492 = _2459 - _262;
        _2493 = _2460 - _263;
        _2495 = rsqrt(dot(float3(_2491, _2492, _2493), float3(_2491, _2492, _2493)));  // [sem: invLength]
        _2496 = _2495 * _2491;
        _2497 = _2495 * _2492;
        _2498 = _2495 * _2493;
        _2499 = dot(float3(_151, _152, _153), float3(_2458, _2459, _2460));
        _2501 = saturate(dot(float3(_151, _152, _153), float3(_361, _362, _363)));  // [sem: expr_sat]
        _2503 = saturate(dot(float3(_151, _152, _153), float3(_2496, _2497, _2498)));  // [sem: expr_sat]
        if (!(_2499 <= 0.0f)) {
          _2508 = saturate(1.0f - dot(float3(_361, _362, _363), float3(_2496, _2497, _2498)));  // [sem: expr_sat]
          _2509 = _2508 * _2508;
          _2511 = (_2509 * _2509) * _2508;
          _2526 = 1.0f - ((_2503 * _2503) * 0.99f);
          _2534 = (max((((0.003183099f / (_2526 * _2526)) * (0.5f / ((((_2501 * 0.99f) + 0.010000001f) * _2499) + (_2501 * ((_2499 * 0.99f) + 0.010000001f))))) * (lerp(_2511, 1.0f, 0.04f))), 0.0f) * saturate(_2499));
        } else {
          _2534 = 0.0f;
        }
        if ((_2461) || ((_2456 < _2480) && (dot(float3(((_2487 * _2438) * _2534), ((_2487 * _2439) * _2534), ((_2487 * _2440) * _2534)), float3(0.212671f, 0.71516f, 0.072169f)) > (_exposure2.x * ((saturate(dot(float3(_viewPos.x, _viewPos.y, _viewPos.z), float3(_2399, _2400, _2401)) * 0.03125f) * 0.99f) + 0.01f))))) {
          _2552 = select(_2461, 1.0f, saturate(select(_2461, 1.0f, (1.0f / max((_2441 * _2441), _2482))))) * ((float)((bool)((((float)((uint)((uint)(_2417.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2553 = _2552 * _2438;
          _2554 = _2552 * _2439;
          _2555 = _2552 * _2440;
          _2560 = f16tof32(((uint)(_2443 & 65535)));
          _2561 = f16tof32(((uint)((uint)((uint)(_2443)) >> 16)));
          _2562 = f16tof32(((uint)(_2444 & 65535)));
          _2563 = f16tof32(((uint)((uint)((uint)(_2444)) >> 16)));
          _2565 = rsqrt(dot(float3(_2560, _2561, _2562), float3(_2560, _2561, _2562)));  // [sem: invLength]
          _2569 = f16tof32(((uint)(_2446 & 65535)));
          _2570 = f16tof32(((uint)((uint)((uint)(_2446)) >> 16)));
          _2571 = f16tof32(((uint)(_2447 & 65535)));
          _2573 = rsqrt(dot(float3(_2569, _2570, _2571), float3(_2569, _2570, _2571)));  // [sem: invLength]
          _2574 = _2573 * _2569;
          _2575 = _2573 * _2570;
          _2576 = _2573 * _2571;
          if (!(!(_2563 >= 0.0f))) {
            _2586 = mad(_2460, (_2565 * _2562), mad(_2459, (_2565 * _2561), ((_2560 * _2458) * _2565)));
            _2589 = mad(_2460, _2576, mad(_2459, _2575, (_2574 * _2458)));
            _2597 = atan((-0.0f - _2589) / (-0.0f - _2586));
            _2600 = (_2586 > -0.0f);
            _2601 = (_2586 == -0.0f);
            _2602 = (_2589 <= -0.0f);
            _2603 = (_2589 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2620 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2458, _2459, _2460), float3(_2574, _2575, _2576))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2447)) >> 16)))) * saturate(abs(select((_2601 && _2602), 0.5f, select((_2601 && _2603), -0.5f, (select((_2600 && _2603), (_2597 + -3.1415927f), select((_2600 && _2602), (_2597 + 3.1415927f), _2597)) * 0.31830987f)))))) + _2563)), 0.0f);
            _2626 = (_2620.x * _2553);
            _2627 = (_2620.x * _2554);
            _2628 = (_2620.x * _2555);
          } else {
            _2626 = _2553;
            _2627 = _2554;
            _2628 = _2555;
          }
          _2629 = _2458 + _261;
          _2630 = _2459 + _262;
          _2631 = _2460 + _263;
          _2633 = rsqrt(dot(float3(_2629, _2630, _2631), float3(_2629, _2630, _2631)));  // [sem: invLength]
          _2634 = _2633 * _2629;
          _2635 = _2633 * _2630;
          _2636 = _2633 * _2631;
          _2637 = dot(float3(_228, _229, _230), float3(_2458, _2459, _2460));
          _2638 = dot(float3(_228, _229, _230), float3(_2634, _2635, _2636));
          _2642 = saturate(1.0f - saturate(dot(float3(_261, _262, _263), float3(_2634, _2635, _2636))));  // [sem: expr_sat]
          _2643 = _2642 * _2642;
          _2645 = (_2643 * _2643) * _2642;
          _2657 = 1.0f - ((_2638 * _2638) * 0.9999998f);
          // [sem: expr_sat]
          _2664 = saturate(_2637) * max((((5.0929575e-08f / (_2657 * _2657)) * (0.5f / ((((_2637 * 0.9996f) + 0.0004f) * _264) + (_2637 * _2115)))) * (lerp(_2645, 1.0f, 0.04f))), 0.0f);
          _2672 = ((_2664 * _2626) + _2381);
          _2673 = ((_2664 * _2627) + _2382);
          _2674 = ((_2664 * _2628) + _2383);
        } else {
          _2672 = _2381;
          _2673 = _2382;
          _2674 = _2383;
        }
        _2685 = (-0.0f - min(0.0f, (-0.0f - _2672)));
        _2686 = (-0.0f - min(0.0f, (-0.0f - _2673)));
        _2687 = (-0.0f - min(0.0f, (-0.0f - _2674)));
      } else {
        _2685 = _2378;
        _2686 = _2379;
        _2687 = _2380;
      }
    } else {
      _2685 = _2148;
      _2686 = _2149;
      _2687 = _2150;
    }
    _2693 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_560, _561), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2706 = max(0.0f, (_volumeSize.z + -48.0f));
    _2707 = max(0.0f, sqrt(((_564 * _564) + (_563 * _563)) + (_565 * _565)));
    if (!(_2707 <= 128.0f)) {
      if (!(_2706 <= 0.0f)) {
        _2728 = ((log2((((_2707 + -128.0f) * 0.0078125f) * (exp2(_2706 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2728 = 48.0f;
      }
    } else {
      _2728 = (log2((_2707 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2729 = max(0.0f, _259);
    if (!(_2729 <= 128.0f)) {
      if (!(_2706 <= 0.0f)) {
        _2750 = ((log2((((_2729 + -128.0f) * 0.0078125f) * (exp2(_2706 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2750 = 48.0f;
      }
    } else {
      _2750 = (log2((_2729 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2752 = _2750 / _volumeSize.z;
    _2772 = min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.x - (_volumeSize.x * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.x)), _560);
    _2773 = min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.y - (_volumeSize.y * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.y)), _561);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2776 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2772, _2773, (_2728 / _volumeSize.z)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2781 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2772, _2773, _2752), 0.0f);
    _2791 = max(0.0f, (_2776.x - _2781.x));
    _2792 = max(0.0f, (_2776.y - _2781.y));
    _2793 = max(0.0f, (_2776.z - _2781.z));
    if (_136) {
      _2797 = saturate((_2752 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _2808 = ((_2797 * (_2137 - _2791)) + _2791);
      _2809 = ((_2797 * (_2138 - _2792)) + _2792);
      _2810 = ((_2797 * (_2139 - _2793)) + _2793);
    } else {
      _2808 = _2137;
      _2809 = _2138;
      _2810 = _2139;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
    // Description: _2808/_2809/_2810 are the atmospheric in-scattering terms that this refraction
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
      _2808 *= _nightAtten;
      _2809 *= _nightAtten;
      _2810 *= _nightAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _2820 = (_120 == 24);
    _2825 = (int)((_bufferSizeAndInvSize.x * _560) + 0.5f);
    _2826 = (int)((_bufferSizeAndInvSize.y * _561) + 0.5f);
    [branch]
    if (_2820) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_2825, _2826, 0)))).x) & 1073741824) == 0)) {
        _2866 = exp2((saturate(_112.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2867 = _2866 * select((_112.x < 0.04045f), (_112.x * 0.07739938f), exp2(log2((_112.x + 0.055f) * 0.94786733f) * 2.4f));
        _2868 = _2866 * select((_112.y < 0.04045f), (_112.y * 0.07739938f), exp2(log2((_112.y + 0.055f) * 0.94786733f) * 2.4f));
        _2869 = _2866 * select((_112.z < 0.04045f), (_112.z * 0.07739938f), exp2(log2((_112.z + 0.055f) * 0.94786733f) * 2.4f));
        _2882 = ((_2867 * 0.61312f) + (_2868 * 0.33951f)) + (_2869 * 0.04737f);
        _2883 = ((_2867 * 0.0702f) + (_2868 * 0.91636f)) + (_2869 * 0.01345f);
        _2884 = ((_2867 * 0.02062f) + (_2868 * 0.10958f)) + (_2869 * 0.8698f);
        _2885 = dot(float3(_2882, _2883, _2884), float3(0.212671f, 0.71516f, 0.072169f));
        _2888 = max(_2885, 1.0f) / max(_2885, 0.1f);
        _2893 = (_2882 * _2888);
        _2894 = (_2883 * _2888);
        _2895 = (_2884 * _2888);
        _2896 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2897 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2898 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _2893 = 0.0f;
        _2894 = 0.0f;
        _2895 = 0.0f;
        _2896 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2897 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _2898 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _2893 = 0.0f;
      _2894 = 0.0f;
      _2895 = 0.0f;
      _2896 = (_112.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _2897 = (_112.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _2898 = (_112.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _2900 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2772, _2773, _2752), 0.0f);
    _2904 = 1.0f - _249;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _2915 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _2923 = __3__36__0__0__g_baseColor.Load(int3(_2825, _2826, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _2929 = ((float)((uint)((uint)(((uint)((uint)(_2923.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2932 = ((float)((uint)((uint)(_2923.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2936 = ((float)((uint)((uint)(((uint)((uint)(_2923.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _2940 = saturate(_2929 * _2929);  // [sem: expr_sat]
    _2941 = saturate(_2932 * _2932);  // [sem: expr_sat]
    _2942 = saturate(_2936 * _2936);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _2962 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_560, _561), 0.0f);
    _2968 = rsqrt(dot(float3(_2962.x, _2962.y, _2962.z), float3(_2962.x, _2962.y, _2962.z)));  // [sem: invLength]
    _2969 = _2968 * _2962.x;
    _2970 = _2968 * _2962.y;
    _2971 = _2968 * _2962.z;
    _2973 = rsqrt(dot(float3(_563, _564, _565), float3(_563, _564, _565)));  // [sem: invLength]
    _2981 = _2962.w * _2962.w;
    _2982 = abs(dot(float3(_2969, _2970, _2971), float3((-0.0f - (_563 * _2973)), (-0.0f - (_564 * _2973)), (-0.0f - (_565 * _2973)))));
    _2983 = _2982 * _2982;
    _2984 = _2983 * _2982;
    _2986 = (_2981 * _2981) * _2981;
    _3013 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _2984, mad(3.59685f, _2983, 1.0f)), mad(9.22949f, _2984, mad(-16.3174f, _2983, 9.04401f)), mad(-20.2123f, _2984, mad(19.7886f, _2983, 5.56589f))), float3(1.0f, _2981, _2986))) * dot(float2(mad(3.32707f, _2982, 0.0365463f), mad(-9.04756f, _2982, 9.0632f)), float2(1.0f, _2981)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _2984, mad(2.92338f, _2982, 1.0f)), mad(222.592f, _2984, mad(-27.0302f, _2982, 20.3225f)), mad(316.627f, _2984, mad(626.13f, _2982, 121.563f))), float3(1.0f, _2981, _2986))) * dot(float2(mad(-1.28514f, _2982, 0.99044f), mad(-0.755907f, _2982, 1.29678f)), float2(1.0f, _2981)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_54, _55)] = float4(saturate(((_2941 * 0.33951f) + (_2940 * 0.61312f)) + (_2942 * 0.04737f)), saturate(((_2941 * 0.91636f) + (_2940 * 0.0702f)) + (_2942 * 0.01345f)), saturate(((_2941 * 0.10958f) + (_2940 * 0.02062f)) + (_2942 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_54, _55)] = float4(_3013, _3013, _3013, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_54, _55)] = float4(_2969, _2970, _2971, _2962.w);
    [branch]
    if (_2820) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_54, _55)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)(((_nearFarProj.x / min((_nearFarProj.x / max(1e-07f, _562)), 32.0f)) * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)((int)((uint)((uint)(saturate(sqrt(saturate(_2024))) * 255.0f)) << 16)) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2025))) * 255.0f)) << 8)) & 65280)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2026))) * 255.0f))) & 255)) | (int)(-16777216)));
    }
    _3056 = (_2776.w * _304) * (1.0f / max(0.01f, _2781.w));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    SV_Target.x = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2685) * _2904) + _2303) + _2808) + 0.0f) + 0.0f) + ((_3056 * _2024) * (_2893 + _2693.x))) + select(_235, (_2896 * _2900.x), 0.0f)) + (_2915.x * _305))) : (((((((((min(60000.0f, _2685) * _2904) + _2303) + (_2808 * 0.61312f)) + (_2809 * 0.33951f)) + (_2810 * 0.04737f)) + ((_3056 * _2024) * (_2893 + _2693.x))) + select(_235, (_2896 * _2900.x), 0.0f)) + (_2915.x * _305)));
    SV_Target.y = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2686) * _2904) + _2304) + 0.0f) + _2809) + 0.0f) + ((_3056 * _2025) * (_2894 + _2693.y))) + select(_235, (_2897 * _2900.y), 0.0f)) + (_2915.y * _305))) : (((((((((min(60000.0f, _2686) * _2904) + _2304) + (_2808 * 0.0702f)) + (_2809 * 0.91636f)) + (_2810 * 0.01345f)) + ((_3056 * _2025) * (_2894 + _2693.y))) + select(_235, (_2897 * _2900.y), 0.0f)) + (_2915.y * _305)));
    SV_Target.z = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2687) * _2904) + _2305) + 0.0f) + 0.0f) + _2810) + ((_3056 * _2026) * (_2895 + _2693.z))) + select(_235, (_2898 * _2900.z), 0.0f)) + (_2915.z * _305))) : (((((((((min(60000.0f, _2687) * _2904) + _2305) + (_2808 * 0.02062f)) + (_2809 * 0.10958f)) + (_2810 * 0.8698f)) + ((_3056 * _2026) * (_2895 + _2693.z))) + select(_235, (_2898 * _2900.z), 0.0f)) + (_2915.z * _305)));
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
    float _rndx_refraction_shadow_weight = saturate(_232 * float((bool)_235) * saturate((_1992 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1128, _1200);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_3056 * _2024) * (_2893 + _2693.x),
        (_3056 * _2025) * (_2894 + _2693.y),
        (_3056 * _2026) * (_2895 + _2693.z)
      );
      SV_Target.xyz = (SV_Target.xyz - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
    break;
  }
  return SV_Target;
}
