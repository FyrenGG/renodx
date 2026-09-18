// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the exact shared option and helper declarations consumed by this shader's annotated RenoDX patches. This dependency-only prefix replaces no native executable statement.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct IndirectDrawParameters {
  uint16_t _vertexBufferViewIndex;
  uint16_t _staticMeshDataViewIndex;
  uint16_t _staticMeshDataIndex;
  uint16_t _lodData;
  uint _baseVertexLocation;
  uint _bindlessMaterialParametersViewIndex;
  uint _windParams;
};

struct InstanceData {
  float4 intancingInfo;
  float4 intancingInfo1;
  float4 intancingInfo2;
  float4 intancingInfo3;
};

struct MaterialOverrideParametersTreeStruct {
  uint _baseColorTexture;
  uint _normalTexture;
  uint _materialTexture;
  uint _heightTexture;
  uint _materialInfo;
};

struct PrimitiveBufferView {
  int4 _vertexBufferView;
  int4 _indexBufferView;
};

struct SceneTrailTransforms {
  column_major float4x4 _trailViewProj;
  column_major float4x4 _trailInvViewProjTexScale;
  column_major float4x4 _trailViewProjTexScale;
  float4 _trailUpdatedPosition;
};

struct SpeedTreeData {
  float4 _windVector;
  float4 _windGlobal;
  float4 _windGlobalData0;
  float4 _windBranchAndTwitch;
  float4 _windBranchData0;
  float4 _windLeaf1Data0;
  float4 _windLeaf1Data1;
  float4 _windLeaf1Data2;
  float4 _windLeaf1Data3;
  float4 _windLeaf1Data4;
  float4 _windLeaf2Data0;
  float4 _windLeaf2Data1;
  float4 _windLeaf2Data2;
  float4 _windLeaf2Data3;
  float4 _windLeaf2Data4;
};

struct SpeedTreeDataForBuffer {
  SpeedTreeData _curr;
  SpeedTreeData _prev;
};

struct pa_uint16_array_10_ {
  uint16_t _16[10];
};

struct StaticMeshData {
  PrimitiveBufferView _primitiveBufferView[11];
  uint _vertexBufferViewIndices[11];
  uint _indexBufferPoolEntryIndices[11];
  uint _indexBufferViewStartOffsets[11];
  float3 _aabbMin;
  float3 _aabbMax;
  uint _meshNodeDataStartIndex;
  uint _numPrimitives;
  uint _indexCount;
  uint _vertexCount;
  uint _windParams;
  int _minLodIndex;
  int _maxLodIndex;
  uint _maxNumLodMeshNodes;
  pa_uint16_array_10_ _meshNodeDataOffsetsForLods;
  pa_uint16_array_10_ _numMeshNodesForLods;
  pa_uint16_array_10_ _primitiveEndIndicesForLods;
  float _maxDeviationsForLods[10];
  uint _meshDataId;
  uint _impostorPrimitiveId;
  uint _isImpostorForLods;
  uint _flag;
  uint4 _treeShapeVariationParams;
};

struct TerrainHeightFieldRegionInfo {
  uint _regionIndex;
  uint _subLayerTextureSRVIndex;
  float _subLayerTileScale;
  uint _applyTerrainRulesOnObjects;
  uint4 _detailTextureIndex;
  uint4 _detailTextureDiffuseSRVIndex;
  uint4 _detailTextureNormalSRVIndex;
  uint4 _detailTextureMaterialSRVIndex;
  uint4 _detailTextureHeightSRVIndex;
  uint4 _physicsMaterialID;
  uint4 _physicsRepresentColor;
  uint4 _largeScalePlacementId;
  uint4 _smallScalePlacementId;
  float4 _detailHeightCut;
  float4 _detailHeightScale;
  float4 _detailColorLayerHeight;
  float4 _detailColorLayerHeightMin;
  float4 _useExtraRegionTintLayer;
  uint4 _detailTintColor;
  float4 _submaskLayerTextureDisplace;
  float4 _maskLayerTextureDisplace;
  float _deformedAmount;
  float _maskLerpRatio;
  float _baseColorDisplace;
};

struct TerrainLayerTexture {
  uint _heightTerrainTextureLayerSRVIndex;
  uint _normalTerrainTextureLayerSRVIndex;
  uint _regionTerrainTextureLayerSRVIndex;
  uint _maskTerrainTextureLayerSRVIndex;
  float _heightTerrainTextureLayerRange;
  float _heightTerrainTextureLayerOffset;
  uint _extraRegionTerrainTextureLayerSRVIndex;
  uint _padding;
};

struct TreeSurfacePositionData {
  float4 _worldPos;
  float4 _worldPosPrev;
};

struct VertexDataTree {
  uint16_t4 _position;
  uint _normal;
  half4 _diffuseTex;
  half4 _windNonBranch;
  half2 _windBranch;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

StructuredBuffer<TerrainHeightFieldRegionInfo> __3__37__0__0___terrainHeightFieldRegionInfo : register(t2, space37);

StructuredBuffer<StaticMeshData> __0__15__0__0__g_staticMeshDataBindless[] : register(t0, space15);

StructuredBuffer<IndirectDrawParameters> __3__37__0__0__g_indirectDrawParametersBuffer : register(t29, space37);

Texture2D<float4> __3__36__0__0__g_textureTrailInteraction : register(t78, space36);

Texture2D<float4> __3__36__0__0__g_textureTrailInteractionPrev : register(t58, space36);

Texture2D<float2> __3__36__0__0__g_textureTrailHeight : register(t57, space36);

Texture3D<float4> __3__36__0__0__g_windFluidInteractionVelocityHistory : register(t139, space36);

Texture3D<float4> __3__36__0__0__g_windFluidInteractionVelocityHistoryPrev : register(t140, space36);

Texture2D<float> __3__36__0__0__g_topDownClippingSpace : register(t83, space36);

StructuredBuffer<SpeedTreeDataForBuffer> __3__37__0__0__g_treeWindDataBuffer : register(t19, space37);

StructuredBuffer<VertexDataTree> __0__103__0__0__g_bindlessVertexBuffersTree[] : register(t0, space103);

StructuredBuffer<InstanceData> __0__9__0__0__g_instanceDataBuffer[] : register(t0, space9);

RWByteAddressBuffer __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV : register(u4, space39);

RWStructuredBuffer<TreeSurfacePositionData> __3__39__0__1__g_treeSurfacePositionsBufferUAV : register(u12, space39);

cbuffer __3__1__0__0__IndirectCommandConstants : register(b2, space1) {
  uint _drawIndex : packoffset(c000.x);
};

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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__TerrainLayerTextureConstBuffer : register(b6, space35) {
  TerrainLayerTexture _terrainLayerTextures[40][40] : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TerrainLayerTextureConstBuffer_raw[3200] : packoffset(c0);
  uint4 __3__35__0__0__TerrainLayerTextureConstBuffer_raw_uint[3200] : packoffset(c0);
};

cbuffer __3__35__0__0__TerrainCommonConstantBuffer : register(b8, space35) {
  float _regionLayerResolution : packoffset(c000.x);
  float _heightLayerResolution : packoffset(c000.y);
  int _globalWorldRadius : packoffset(c000.z);
  int _globalTextureOnePixelMeter : packoffset(c000.w);
  int _globalRegionMapOnePixelMeter : packoffset(c001.x);
  uint _globalColorMapSRVIndex : packoffset(c001.y);
  uint _globalExtraRegionTintColorMapSRVIndex : packoffset(c001.z);
  uint _globalRegionMapSRVIndex : packoffset(c001.w);
  uint _globalExtraRegionMapSRVIndex : packoffset(c002.x);
  uint _globalSmallScaleGroupMapSRVIndex : packoffset(c002.y);
  float _terrainTopLayerContrast : packoffset(c002.z);
  uint _useSSDM : packoffset(c002.w);
};

struct BindlessParameters_MaterialOverrideParametersTree {
  MaterialOverrideParametersTreeStruct BindlessParameters_MaterialOverrideParametersTree;
};

typedef BindlessParameters_MaterialOverrideParametersTree BindlessParameters_MaterialOverrideParametersTree_t;
ConstantBuffer<BindlessParameters_MaterialOverrideParametersTree_t> BindlessParameters_MaterialOverrideParametersTree[] : register(b0, space101);

cbuffer __3__35__0__0__SceneTrailHeightConstantBuffer : register(b2, space35) {
  SceneTrailTransforms _currSceneTrailHeight : packoffset(c000.x);
  SceneTrailTransforms _prevSceneTrailHeight : packoffset(c013.x);
  float4 _trailHeightTextureSizeAndInvSize : packoffset(c026.x);
};

cbuffer __3__35__0__0__SceneTrailInteractionConstantBuffer : register(b10, space35) {
  SceneTrailTransforms _currSceneTrailInteraction : packoffset(c000.x);
  SceneTrailTransforms _prevSceneTrailInteraction : packoffset(c013.x);
  float4 _trailInteractionTextureSizeAndInvSize : packoffset(c026.x);
};

cbuffer __3__35__0__0__ClippingSpaceCaptureConstantBuffer : register(b34, space35) {
  column_major float4x4 _clippingSpaceMatrixRelative : packoffset(c000.x);
  column_major float4x4 _clippingSpaceMatrixRelativePrev : packoffset(c004.x);
  column_major float4x4 _clippingSpaceMatrixRelativeTexScale : packoffset(c008.x);
  column_major float4x4 _clippingSpaceMatrixRelativeTexScalePrev : packoffset(c012.x);
  column_major float4x4 _clippingSpaceMatrixRelativeInvTexScale : packoffset(c016.x);
  column_major float4x4 _clippingSpaceMatrixRelativeInvTexScalePrev : packoffset(c020.x);
  float4 _clippingSpaceMatrixRelativePosition : packoffset(c024.x);
  float4 _clippingSpaceMatrixRelativePositionPrev : packoffset(c025.x);
};

SamplerState __0__95__0__0__g_samplerAnisotropicWrap : register(s8, space95);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  precise noperspective float4 SV_Position : SV_Position;
  linear float4 TEXCOORD : TEXCOORD;
  linear float4 TEXCOORD_1 : TEXCOORD1;
  linear half4 NORMAL : NORMAL;
  nointerpolation uint2 TEXCOORD_2 : TEXCOORD2;
  linear float SV_ClipDistance : SV_ClipDistance;
  nointerpolation uint SV_ShadingRate : SV_ShadingRate;
};

OutputSignature main(
  uint BLENDINDICES : BLENDINDICES,
  uint SV_VertexID : SV_VertexID
) {
  float4 SV_Position;
  float4 TEXCOORD;
  float4 TEXCOORD_1;
  half4 NORMAL;
  uint2 TEXCOORD_2;
  float SV_ClipDistance;
  uint SV_ShadingRate;
  int _33;
  int16_t _36;
  int16_t _38;
  int16_t _40;
  int _42;
  int _46;
  float _51;
  float _52;
  float _53;
  float _55;
  float _56;
  float _57;
  int _59;
  int _61;
  int _62;
  int _63;
  int _64;
  uint _70;
  int16_t _78;
  int16_t _79;
  int16_t _80;
  int16_t _81;
  int _83;
  half _85;
  half _86;
  half _87;
  half _88;
  half _90;
  half _91;
  half _92;
  half _93;
  half _95;
  half _96;
  float _112;
  float _113;
  float _114;
  float _115;
  float _116;
  float _117;
  float _118;
  float _119;
  int _122;
  int _125;
  bool _126;
  int _127;
  int _128;
  int _133;
  float _140;
  float _141;
  float _142;
  float _143;
  float _145;
  float _146;
  float _147;
  float _148;
  float _150;
  float _152;
  float _153;
  float _154;
  float _155;
  int _156;
  int _168;
  float _175;
  float _176;
  float _177;
  float _178;
  float _180;
  float _181;
  float _182;
  float _184;
  float _186;
  float _187;
  float _188;
  float _189;
  bool _193;
  int _200;
  int _201;
  float _275;
  float _339;
  float _340;
  float _341;
  float _422;
  float _606;
  float _607;
  float _608;
  float _609;
  float _657;
  float _658;
  float _659;
  float _660;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
  float _703;
  float _704;
  float _705;
  float _842;
  float _843;
  float _844;
  float _1237;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1652;
  float _1653;
  float _1654;
  float _1667;
  float _1668;
  float _1669;
  float _1670;
  float _1671;
  float _1672;
  float _1673;
  float _1674;
  float _1675;
  int _1686;
  int _1687;
  int _1688;
  int _1840;
  int _1841;
  float _1911;
  int _2042;
  int _2075;
  int _2078;
  float _2196;
  float _2197;
  float _2198;
  int _2243;
  int _2276;
  int _2279;
  float _2397;
  float _2398;
  float _2399;
  float _2407;
  float _2408;
  float _2409;
  float _2410;
  float _2411;
  float _2412;
  int _2507;
  int _2541;
  float _2711;
  float _2712;
  float _2713;
  int _2768;
  int _2802;
  float _2972;
  float _2973;
  float _2974;
  float _2982;
  float _2983;
  float _2984;
  float _2985;
  float _2986;
  float _2987;
  float _3132;
  float _3133;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  float _3276;
  float _3277;
  float _3359;
  float _3408;
  float _3409;
  float _3410;
  float _3411;
  int _195;
  float _218;
  float _222;
  float _223;
  float _224;
  float _250;
  float _251;
  float _264;
  float _276;
  float _277;
  float _278;
  float _290;
  float _291;
  float _292;
  float _297;
  float _300;
  float _303;
  float _305;
  float _307;
  float _309;
  float _311;
  float _313;
  float _315;
  float _317;
  float _346;
  float _347;
  float _348;
  float _364;
  float _368;
  uint2 _370;
  float _388;
  float _418;
  float _428;
  float _434;
  int _437;
  bool _440;
  int _442;
  float _451;
  float _452;
  float _453;
  float _454;
  float _456;
  float _457;
  float _458;
  float _460;
  float _461;
  float _462;
  float _463;
  float _465;
  float _466;
  float _467;
  float _469;
  float _470;
  float _472;
  float _473;
  float _474;
  float _476;
  float _477;
  float _478;
  float _479;
  float _481;
  float _482;
  float _483;
  float _484;
  float _486;
  float _487;
  float _489;
  float _490;
  float _491;
  float _493;
  float _494;
  float _495;
  float _496;
  float _498;
  float _499;
  float _500;
  float _502;
  float _503;
  float _504;
  float _505;
  float _507;
  float _508;
  float _509;
  float _511;
  float _512;
  float _514;
  float _515;
  float _516;
  float _518;
  float _519;
  float _520;
  float _521;
  float _523;
  float _524;
  float _525;
  float _526;
  float _528;
  float _529;
  float _531;
  float _532;
  float _533;
  float _534;
  float _535;
  float _554;
  float _555;
  float _556;
  float _567;
  float _571;
  float _572;
  float _573;
  float4 _588;
  float _593;
  float _599;
  float _622;
  float _623;
  float _624;
  float4 _639;
  float _644;
  float _650;
  float _661;
  float _668;
  float _669;
  float _670;
  float _672;
  float _679;
  float _686;
  float _687;
  float _688;
  float _690;
  float _710;
  float _713;
  float _716;
  float _719;
  float _721;
  float _722;
  float _723;
  float _724;
  float _736;
  float _738;
  float _746;
  float _747;
  float _759;
  float _763;
  float _770;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _781;
  float _782;
  float _783;
  float _784;
  float _786;
  float _787;
  float _788;
  float _789;
  float _790;
  float _795;
  float _798;
  float _801;
  float _804;
  float _807;
  float _808;
  float _809;
  float _810;
  float _811;
  float _814;
  float _815;
  float _817;
  float _818;
  float _819;
  float _825;
  float _826;
  float _856;
  float _857;
  float _858;
  float _861;
  float _862;
  float _863;
  float _877;
  float _878;
  float _879;
  float _896;
  bool _897;
  float _899;
  float _900;
  float _903;
  float _916;
  float _917;
  float _918;
  float _920;
  float _922;
  bool _925;
  float _934;
  float _943;
  float _959;
  float _960;
  float _961;
  float _966;
  float _994;
  float _995;
  float _996;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1003;
  float _1013;
  float _1014;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1038;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1048;
  float _1054;
  float _1057;
  float _1058;
  float _1070;
  float _1082;
  float _1083;
  float _1094;
  float _1111;
  float _1113;
  float _1114;
  float _1115;
  float _1116;
  float _1117;
  float _1132;
  float _1135;
  float _1138;
  float _1141;
  float _1142;
  float _1143;
  float _1144;
  float _1157;
  float _1158;
  float _1159;
  float _1161;
  float _1195;
  float _1196;
  float _1197;
  float _1199;
  float _1218;
  float _1219;
  float _1220;
  float _1223;
  float _1256;
  float _1259;
  float _1262;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  float _1287;
  float _1288;
  float _1300;
  float _1304;
  float _1311;
  float _1316;
  float _1322;
  float _1323;
  float _1337;
  float _1338;
  float _1339;
  float _1356;
  bool _1357;
  float _1359;
  float _1360;
  float _1363;
  float _1375;
  float _1387;
  float _1396;
  float _1412;
  float _1413;
  float _1414;
  float _1419;
  float _1447;
  float _1448;
  float _1449;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1456;
  float _1466;
  float _1467;
  float _1478;
  float _1479;
  float _1480;
  float _1481;
  float _1482;
  float _1491;
  float _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1497;
  float _1498;
  float _1501;
  float _1507;
  float _1510;
  float _1511;
  float _1523;
  float _1535;
  float _1536;
  float _1547;
  float _1564;
  float _1566;
  float _1567;
  float _1568;
  float _1569;
  float _1570;
  float _1585;
  float _1588;
  float _1591;
  float _1594;
  float _1595;
  float _1596;
  float _1597;
  float _1610;
  float _1611;
  float _1612;
  float _1614;
  float _1633;
  float _1634;
  float _1635;
  float _1638;
  float _1677;
  float _1694;
  float _1698;
  float _1703;
  float _1716;
  float _1730;
  float _1731;
  float _1733;
  float _1734;
  float _1736;
  float _1738;
  float _1739;
  float _1740;
  float _1743;
  float _1744;
  float _1745;
  float _1746;
  float _1747;
  float _1748;
  float _1752;
  float _1753;
  float _1757;
  float _1761;
  float _1764;
  float _1765;
  float _1766;
  float _1767;
  float _1768;
  float _1769;
  float _1770;
  float _1777;
  float _1781;
  float _1784;
  float _1785;
  float _1788;
  float _1791;
  float _1794;
  float _1798;
  float _1799;
  float _1800;
  float _1803;
  float _1806;
  float _1809;
  float _1811;
  int _1832;
  int _1835;
  float _1855;
  float _1856;
  float _1859;
  float _1862;
  float _1865;
  float _1868;
  float _1878;
  float _1881;
  float _1884;
  float _1888;
  float _1889;
  float _1890;
  int _1896;
  float _1914;
  float _1916;
  float _1934;
  float _1935;
  float _1936;
  float _1938;
  float _1939;
  float _1940;
  float _1941;
  float _1944;
  float _1947;
  float _1950;
  float _1952;
  float _1953;
  float _1954;
  float _1955;
  float _1962;
  int _1969;
  float _1979;
  float _1980;
  float _1981;
  float _1997;
  float _2001;
  bool _2003;
  float2 _2010;
  float _2088;
  float _2089;
  float _2090;
  float _2106;
  float _2110;
  float4 _2119;
  float _2125;
  float _2126;
  float _2128;
  float _2129;
  float _2130;
  float _2131;
  float _2135;
  float _2140;
  float _2143;
  float _2144;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2152;
  float _2159;
  float _2163;
  float _2164;
  float _2165;
  float _2166;
  float _2167;
  float _2168;
  float _2178;
  float _2179;
  float2 _2211;
  float _2289;
  float _2290;
  float _2291;
  float _2307;
  float _2311;
  float4 _2320;
  float _2326;
  float _2327;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2336;
  float _2341;
  float _2344;
  float _2345;
  float _2347;
  float _2348;
  float _2349;
  float _2350;
  float _2353;
  float _2360;
  float _2364;
  float _2365;
  float _2366;
  float _2367;
  float _2368;
  float _2369;
  float _2379;
  float _2380;
  float _2417;
  float _2418;
  float _2419;
  float _2420;
  float _2432;
  float _2433;
  float _2434;
  float _2450;
  float _2454;
  uint2 _2456;
  bool _2458;
  float2 _2474;
  float _2551;
  float _2552;
  float _2553;
  float _2569;
  float _2573;
  float4 _2582;
  float _2588;
  float _2589;
  float _2591;
  float _2592;
  float _2593;
  float _2594;
  float _2607;
  float _2613;
  float _2618;
  float _2621;
  float _2622;
  float _2624;
  float _2625;
  float _2626;
  float _2627;
  float _2633;
  float _2636;
  float _2640;
  float _2641;
  float _2642;
  float _2643;
  float _2644;
  float _2645;
  float _2655;
  float _2656;
  float _2666;
  float _2669;
  float _2678;
  float _2679;
  float _2680;
  float _2688;
  float _2689;
  float _2693;
  float2 _2735;
  float _2812;
  float _2813;
  float _2814;
  float _2830;
  float _2834;
  float4 _2843;
  float _2849;
  float _2850;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2868;
  float _2874;
  float _2879;
  float _2882;
  float _2883;
  float _2885;
  float _2886;
  float _2887;
  float _2888;
  float _2894;
  float _2897;
  float _2901;
  float _2902;
  float _2903;
  float _2904;
  float _2905;
  float _2906;
  float _2916;
  float _2917;
  float _2927;
  float _2930;
  float _2939;
  float _2940;
  float _2941;
  float _2949;
  float _2950;
  float _2954;
  int _2989;
  int _2992;
  float _3004;
  float _3005;
  float _3013;
  float _3014;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3022;
  float _3029;
  float _3032;
  float _3033;
  float _3035;
  float _3036;
  float _3037;
  float _3038;
  float _3041;
  float _3042;
  float _3043;
  float _3044;
  float _3045;
  float _3049;
  float _3050;
  float _3051;
  float _3052;
  float _3053;
  float _3054;
  float _3064;
  float _3065;
  float _3079;
  float _3082;
  float _3083;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  float _3091;
  float _3092;
  float _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _3101;
  float _3111;
  float _3112;
  float _3211;
  int _3245;
  int _3267;
  float _3278;
  float _3279;
  float _3284;
  float _3285;
  float _3291;
  int4 _3301;
  uint2 _3334;
  float _3340;
  int _3365;
  uint2 _3379;
  float _3385;
  float4 _3403;
  _33 = WaveReadLaneFirst(_drawIndex);
  _36 = __3__37__0__0__g_indirectDrawParametersBuffer[_33]._vertexBufferViewIndex;
  _38 = __3__37__0__0__g_indirectDrawParametersBuffer[_33]._staticMeshDataViewIndex;
  _40 = __3__37__0__0__g_indirectDrawParametersBuffer[_33]._staticMeshDataIndex;
  _42 = __3__37__0__0__g_indirectDrawParametersBuffer[_33]._baseVertexLocation;
  _46 = (int)(min16uint)(_40);
  _51 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMin.x;
  _52 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMin.y;
  _53 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMin.z;
  _55 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMax.x;
  _56 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMax.y;
  _57 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._aabbMax.z;
  _59 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._flag;
  _61 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._treeShapeVariationParams.x;
  _62 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._treeShapeVariationParams.y;
  _63 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._treeShapeVariationParams.z;
  _64 = __0__15__0__0__g_staticMeshDataBindless[((int)((uint)((uint)(select(((uint16_t)_38 < (uint16_t)40000u), ((int)(min16uint)(_38)), 0))) + (uint)(0)))][_46]._treeShapeVariationParams.w;
  _70 = (uint)((uint)(_42)) + (uint)((uint)(SV_VertexID));
  _78 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._position.x;
  _79 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._position.y;
  _80 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._position.z;
  _81 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._position.w;
  _83 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._normal;
  _85 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._diffuseTex.x;
  _86 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._diffuseTex.y;
  _87 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._diffuseTex.z;
  _88 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._diffuseTex.w;
  _90 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windNonBranch.x;
  _91 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windNonBranch.y;
  _92 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windNonBranch.z;
  _93 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windNonBranch.w;
  _95 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windBranch.x;
  _96 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_36 < (uint16_t)50000u), ((int)(min16uint)(_36)), 0))) + (uint)(0)))][_70]._windBranch.y;
  _112 = float(_87);
  _113 = float(_88);
  _114 = float(_90);
  _115 = float(_91);
  _116 = float(_92);
  _117 = float(_93);
  _118 = float(_95);
  _119 = float(_96);
  _122 = WaveReadLaneFirst(_drawIndex);
  _125 = __3__37__0__0__g_indirectDrawParametersBuffer[_122]._windParams;
  _126 = ((_59 & 536870912) == 0);
  _127 = (uint)((uint)(BLENDINDICES)) >> 16;
  _128 = BLENDINDICES & 65535;
  _133 = (int)((int)(uint)((int)(_frameNumber.y != 0))) + (int)(_127);
  _140 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo.x;
  _141 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo.y;
  _142 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo.z;
  _143 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo.w;
  _145 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo1.x;
  _146 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo1.y;
  _147 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo1.z;
  _148 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo1.w;
  _150 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo2.w;
  _152 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo3.x;
  _153 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo3.y;
  _154 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo3.z;
  _155 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_133 < (uint)65000), _133, 0))) + (uint)(0))))][_128].intancingInfo3.w;
  _156 = asint(_150);
  _168 = (int)((int)(uint)((int)(_frameNumber.y == 0))) + (int)(_127);
  _175 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo.x;
  _176 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo.y;
  _177 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo.z;
  _178 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo.w;
  _180 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo1.x;
  _181 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo1.y;
  _182 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo1.z;
  _184 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo2.w;
  _186 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo3.x;
  _187 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo3.y;
  _188 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo3.z;
  _189 = __0__9__0__0__g_instanceDataBuffer[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_168 < (uint)65000), _168, 0))) + (uint)(0))))][_128].intancingInfo3.w;
  _193 = ((_156 & 8) == 0);
  if (_193) {
    _195 = asint(_143);
    _200 = ((int)(_195) >> 16);
    _201 = ((int)((int)((uint)((uint)(_195)) << 16)) >> 16);
  } else {
    _200 = 0;
    _201 = 0;
  }
  _218 = _153 - _viewTileRelativePos.y;
  _222 = (_152 - _viewTileRelativePos.x) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_200)) - (uint)((uint)(_viewTileIndex.x)))))) * 1000.0f))));
  _223 = _218 + 0.0f;
  _224 = (_154 - _viewTileRelativePos.z) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_201)) - (uint)((uint)(_viewTileIndex.y)))))) * 1000.0f))));
  _250 = (((float)((int)(_200))) * 1000.0f) + _152;
  _251 = (((float)((int)(_201))) * 1000.0f) + _154;
  if (!(_scaleInTransition < 0.0f)) {
    _264 = min(max((sqrt(((_222 * _222) + (_223 * _223)) + (_224 * _224)) / _scaleInTransition), 0.0f), 1.1f);
    if (_264 < 1.0f) {
      _275 = (_264 * 1.1f);
    } else {
      if (_264 > 1.0f) {
        _275 = (1.1f - ((_264 + -1.0f) * 1.0000002f));
      } else {
        _275 = _264;
      }
    }
  } else {
    _275 = 1.0f;
  }
  _276 = _275 * ((((_55 - _51) * 1.5259022e-05f) * ((float)((uint16_t)(_78)))) + _51);
  _277 = _275 * ((((_57 - _53) * 1.5259022e-05f) * ((float)((uint16_t)(_79)))) + _53);
  _278 = _275 * ((((_56 - _52) * 1.5259022e-05f) * ((float)((uint16_t)(_80)))) + _52);
  _290 = (((float)((uint)((uint)(_83 & 255)))) * 0.00784312f) + -1.0f;
  _291 = (((float)((uint)((uint)(((uint)((uint)(_83)) >> 16) & 255)))) * 0.00784312f) + -1.0f;
  _292 = (((float)((uint)((uint)(((uint)((uint)(_83)) >> 8) & 255)))) * 0.00784312f) + -1.0f;
  _297 = (_146 * _142) - (_147 * _141);
  _300 = (_147 * _140) - (_145 * _142);
  _303 = (_145 * _141) - (_146 * _140);
  _305 = rsqrt(dot(float3(_297, _300, _303), float3(_297, _300, _303)));  // [sem: invLength]
  _307 = -0.0f - (_297 * _305);
  _309 = -0.0f - (_300 * _305);
  _311 = -0.0f - (_303 * _305);
  _313 = f16tof32(((uint)((uint)((uint)(_125)) >> 16)));
  _315 = max((_313 * _155), 0.01f);
  _317 = saturate(1.0f / _315);  // [sem: expr_sat]
  if ((int)_59 > (int)-1) {
    if ((_64 & 16777216) == 0) {
      _339 = ((mad(_307, _113, mad(_145, _117, (_140 * _112))) * _155) + _250);
      _340 = ((mad(_309, _113, mad(_146, _117, (_141 * _112))) * _155) + _153);
      _341 = ((mad(_311, _113, mad(_147, _117, (_142 * _112))) * _155) + _251);
    } else {
      _339 = _250;
      _340 = _153;
      _341 = _251;
    }
    _346 = _339 - _clippingSpaceMatrixRelativePosition.x;
    _347 = _340 - _clippingSpaceMatrixRelativePosition.y;
    _348 = _341 - _clippingSpaceMatrixRelativePosition.z;
    _364 = mad((_clippingSpaceMatrixRelativeTexScale[0].z), _348, mad((_clippingSpaceMatrixRelativeTexScale[0].y), _347, ((_clippingSpaceMatrixRelativeTexScale[0].x) * _346))) + (_clippingSpaceMatrixRelativeTexScale[0].w);
    _368 = mad((_clippingSpaceMatrixRelativeTexScale[1].z), _348, mad((_clippingSpaceMatrixRelativeTexScale[1].y), _347, ((_clippingSpaceMatrixRelativeTexScale[1].x) * _346))) + (_clippingSpaceMatrixRelativeTexScale[1].w);
    __3__36__0__0__g_topDownClippingSpace.GetDimensions(_370.x, _370.y);
    if (saturate(_364) == _364) {
      if (((saturate(_368) == _368) && (_364 > (1.0f / ((float)((int)((int)(_370.x))))))) && (_368 > (1.0f / ((float)((int)((int)(_370.y))))))) {
        // [sem: _3__36__0__0__g_topDownClippingSpace_sampleLod]
        _388 = __3__36__0__0__g_topDownClippingSpace.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_364, _368), 0.0f);
        if (_388.x > 0.0f) {
          _418 = (max(((_clippingSpaceMatrixRelativePosition.y - _153) + ((mad((_clippingSpaceMatrixRelativeInvTexScale[1].z), _388.x, mad((_clippingSpaceMatrixRelativeInvTexScale[1].y), _368, ((_clippingSpaceMatrixRelativeInvTexScale[1].x) * _364))) + (_clippingSpaceMatrixRelativeInvTexScale[1].w)) / (mad((_clippingSpaceMatrixRelativeInvTexScale[3].z), _388.x, mad((_clippingSpaceMatrixRelativeInvTexScale[3].y), _368, ((_clippingSpaceMatrixRelativeInvTexScale[3].x) * _364))) + (_clippingSpaceMatrixRelativeInvTexScale[3].w)))), 0.0f) - (_278 * _155)) + 0.35f;
          _422 = select((_418 < -5.0f), 1.0f, _418);
        } else {
          _422 = 1.0f;
        }
      } else {
        _422 = 1.0f;
      }
    } else {
      _422 = 1.0f;
    }
  } else {
    _422 = 1.0f;
  }
  _428 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_222, _223, _224));
  _434 = 1.0f - saturate(((_317 * 12.0f) + -15.0f) + (_428 * 0.0625f));
  _437 = asint(_148);
  if (_126 && (_428 < (256.0f - (_317 * 192.0f)))) {
    _440 = ((_437 & 16777216) != 0);
    _442 = ((uint)((uint)(_125)) >> 4) & 4095;
    if ((_442 != 4095) && (_treeParams.x > 0.0f)) {
      _451 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windVector.x;
      _452 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windVector.y;
      _453 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windVector.z;
      _454 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windVector.w;
      _456 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobal.x;
      _457 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobal.z;
      _458 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobal.w;
      _460 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobalData0.x;
      _461 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobalData0.y;
      _462 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobalData0.z;
      _463 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windGlobalData0.w;
      _465 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windBranchAndTwitch.x;
      _466 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windBranchAndTwitch.z;
      _467 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windBranchAndTwitch.w;
      _469 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windBranchData0.x;
      _470 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windBranchData0.y;
      _472 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data0.x;
      _473 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data0.z;
      _474 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data0.w;
      _476 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data1.x;
      _477 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data1.y;
      _478 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data1.z;
      _479 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data1.w;
      _481 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data2.x;
      _482 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data2.y;
      _483 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data2.z;
      _484 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data2.w;
      _486 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data3.x;
      _487 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data3.y;
      _489 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data4.x;
      _490 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data4.y;
      _491 = __3__37__0__0__g_treeWindDataBuffer[_442]._curr._windLeaf1Data4.z;
      _493 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windVector.x;
      _494 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windVector.y;
      _495 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windVector.z;
      _496 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windVector.w;
      _498 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobal.x;
      _499 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobal.z;
      _500 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobal.w;
      _502 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobalData0.x;
      _503 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobalData0.y;
      _504 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobalData0.z;
      _505 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windGlobalData0.w;
      _507 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windBranchAndTwitch.x;
      _508 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windBranchAndTwitch.z;
      _509 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windBranchAndTwitch.w;
      _511 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windBranchData0.x;
      _512 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windBranchData0.y;
      _514 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data0.x;
      _515 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data0.z;
      _516 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data0.w;
      _518 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data1.x;
      _519 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data1.y;
      _520 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data1.z;
      _521 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data1.w;
      _523 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data2.x;
      _524 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data2.y;
      _525 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data2.z;
      _526 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data2.w;
      _528 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data3.x;
      _529 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data3.y;
      _531 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data4.x;
      _532 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data4.y;
      _533 = __3__37__0__0__g_treeWindDataBuffer[_442]._prev._windLeaf1Data4.z;
      _534 = select(_440, 0.02f, _454);
      _535 = select(_440, 0.02f, _496);
      if (_428 < 64.0f) {
        _554 = (floor(_windFluidVolumeParams.z * _viewPos.x) + 0.5f) * _windFluidVolumeParams.y;
        _555 = (floor(_windFluidVolumeParams.z * _viewPos.y) + 0.5f) * _windFluidVolumeParams.y;
        _556 = (floor(_windFluidVolumeParams.z * _viewPos.z) + 0.5f) * _windFluidVolumeParams.y;
        _567 = _windFluidVolumeParams.x * 0.5f;
        _571 = ((((_viewPos.x + _222) - _554) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        _572 = ((((_viewPos.y + _218) - _555) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        _573 = ((((_viewPos.z + _224) - _556) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        if (!(((_571 < 0.0f) || (_572 < 0.0f)) || (_573 < 0.0f))) {
          if (!(((_571 > 1.0f) || (_572 > 1.0f)) || (_573 > 1.0f))) {
            // [sem: _3__36__0__0__g_windFluidInteractionVelocityHistory_sampleLod]
            _588 = __3__36__0__0__g_windFluidInteractionVelocityHistory.SampleLevel(__0__95__0__0__g_samplerAnisotropicWrap, float3(_571, _572, _573), 0.0f);
            _593 = rsqrt(dot(float3(_588.x, _588.y, _588.z), float3(_588.x, _588.y, _588.z)));  // [sem: invLength]
            _599 = sqrt(((_588.x * _588.x) + (_588.y * _588.y)) + (_588.z * _588.z));
            if (!(_599 < 0.001f)) {
              _606 = (_593 * _588.x);
              _607 = (_593 * _588.y);
              _608 = (_593 * _588.z);
              _609 = _599;
            } else {
              _606 = 0.0f;
              _607 = 0.0f;
              _608 = 0.0f;
              _609 = 0.0f;
            }
          } else {
            _606 = 0.0f;
            _607 = 0.0f;
            _608 = 0.0f;
            _609 = 0.0f;
          }
        } else {
          _606 = 0.0f;
          _607 = 0.0f;
          _608 = 0.0f;
          _609 = 0.0f;
        }
        _622 = ((((_viewPos.x + ((_152 - _viewTileRelativePosPrev.x) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_200)) - (uint)((uint)(_viewTileIndexPrev.x)))))) * 1000.0f)))))) - _554) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        _623 = ((((_viewPos.y + (_153 - _viewTileRelativePosPrev.y)) - _555) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        _624 = ((((_viewPos.z + ((_154 - _viewTileRelativePosPrev.z) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_201)) - (uint)((uint)(_viewTileIndexPrev.y)))))) * 1000.0f)))))) - _556) * _windFluidVolumeParams.z) + _567) / _windFluidVolumeParams.x;
        if (!(((_622 < 0.0f) || (_623 < 0.0f)) || (_624 < 0.0f))) {
          if (!(((_622 > 1.0f) || (_623 > 1.0f)) || (_624 > 1.0f))) {
            // [sem: _3__36__0__0__g_windFluidInteractionVelocityHistoryPrev_sampleLod]
            _639 = __3__36__0__0__g_windFluidInteractionVelocityHistoryPrev.SampleLevel(__0__95__0__0__g_samplerAnisotropicWrap, float3(_622, _623, _624), 0.0f);
            _644 = rsqrt(dot(float3(_639.x, _639.y, _639.z), float3(_639.x, _639.y, _639.z)));  // [sem: invLength]
            _650 = sqrt(((_639.x * _639.x) + (_639.y * _639.y)) + (_639.z * _639.z));
            if (!(_650 < 0.001f)) {
              _657 = (_644 * _639.x);
              _658 = (_644 * _639.y);
              _659 = (_644 * _639.z);
              _660 = _650;
            } else {
              _657 = 0.0f;
              _658 = 0.0f;
              _659 = 0.0f;
              _660 = 0.0f;
            }
          } else {
            _657 = 0.0f;
            _658 = 0.0f;
            _659 = 0.0f;
            _660 = 0.0f;
          }
        } else {
          _657 = 0.0f;
          _658 = 0.0f;
          _659 = 0.0f;
          _660 = 0.0f;
        }
        _661 = saturate(_609);  // [sem: _609_sat]
        _668 = (_661 * (_606 - _451)) + _451;
        _669 = (_661 * (_607 - _452)) + _452;
        _670 = (_661 * (_608 - _453)) + _453;
        _672 = rsqrt(dot(float3(_668, _669, _670), float3(_668, _669, _670)));  // [sem: invLength]
        _679 = saturate(_660);  // [sem: _660_sat]
        _686 = (_679 * (_657 - _493)) + _493;
        _687 = (_679 * (_658 - _494)) + _494;
        _688 = (_679 * (_659 - _495)) + _495;
        _690 = rsqrt(dot(float3(_686, _687, _688), float3(_686, _687, _688)));  // [sem: invLength]
        _698 = (_686 * _690);
        _699 = (_687 * _690);
        _700 = (_688 * _690);
        _701 = ((_679 * (1.0f - _535)) + _535);
        _702 = (_668 * _672);
        _703 = (_669 * _672);
        _704 = (_670 * _672);
        _705 = ((_661 * (1.0f - _534)) + _534);
      } else {
        _698 = _493;
        _699 = _494;
        _700 = _495;
        _701 = _496;
        _702 = _451;
        _703 = _452;
        _704 = _453;
        _705 = _454;
      }
      _710 = select((((_156 & 4) != 0) && (_428 < 48.0f)), (((float)((uint)((uint)(((uint)((uint)(_156)) >> 16) & 255)))) * 0.003921569f), 0.0f);
      _713 = mad(_142, _704, mad(_141, _703, (_702 * _140)));
      _716 = mad(_147, _704, mad(_146, _703, (_702 * _145)));
      _719 = mad(_311, _704, mad(_309, _703, (_702 * _307)));
      _721 = rsqrt(dot(float3(_713, _716, _719), float3(_713, _716, _719)));  // [sem: invLength]
      _722 = _721 * _713;
      _723 = _721 * _716;
      _724 = _721 * _719;
      _736 = _250 + 0.5f;
      _738 = _153 + 0.5f;
      _746 = abs((frac(_456 + _736) * 2.0f) + -1.0f);
      _747 = abs((frac((_456 * 0.8f) + _738) * 2.0f) + -1.0f);
      _759 = (((_747 * _747) * (3.0f - (_747 * 2.0f))) + -0.5f) * 2.0f;
      _763 = saturate(_705 + _710);  // [sem: expr_sat]
      _770 = (_763 * (_463 - _462)) + _462;
      _775 = (exp2(log2(saturate((_457 * 100.0f) * max((_278 - (0.0025f / _457)), 0.0f))) * _458) * 0.01f) * ((((_759 * _759) + ((((_746 * _746) * (3.0f - (_746 * 2.0f))) + -0.5f) * 2.0f)) * ((_763 * (_461 - _460)) + _460)) + select((!(_457 == 0.0f)), (_770 / _457), _770));
      _776 = _775 * _722;
      _777 = _775 * _724;
      _778 = _776 + _276;
      _779 = _777 + _277;
      _781 = rsqrt(dot(float3(_276, _278, _277), float3(_276, _278, _277)));  // [sem: invLength]
      _782 = _781 * _276;
      _783 = _781 * _278;
      _784 = _781 * _277;
      _786 = rsqrt(dot(float3(_778, _278, _779), float3(_778, _278, _779)));  // [sem: invLength]
      _787 = _778 * _786;
      _788 = _786 * _278;
      _789 = _779 * _786;
      _790 = dot(float3(_787, _788, _789), float3(_782, _783, _784));
      _795 = ((-0.87266463f - ((_790 * _790) * 0.6981317f)) * _790) + 1.5707964f;
      if (_795 > 0.01f) {
        _798 = _795 * 3.0f;
        _801 = (_788 * _784) - (_789 * _783);
        _804 = (_789 * _782) - (_787 * _784);
        _807 = (_787 * _783) - (_788 * _782);
        _808 = sin(_798);
        _809 = cos(_798);
        _810 = 1.0f - _809;
        _811 = _810 * _801;
        _814 = _811 * _804;
        _815 = _808 * _807;
        _817 = _810 * _807;
        _818 = _817 * _801;
        _819 = _808 * _804;
        _825 = _817 * _804;
        _826 = _808 * _801;
        _842 = mad(_292, (_818 - _819), mad(_291, (_814 + _815), ((_809 + (_811 * _801)) * _290)));
        _843 = mad(_292, (_825 + _826), mad(_291, (_809 + ((_804 * _804) * _810)), ((_814 - _815) * _290)));
        _844 = mad(_292, (_809 + (_817 * _807)), mad(_291, (_825 - _826), ((_818 + _819) * _290)));
      } else {
        _842 = _290;
        _843 = _291;
        _844 = _292;
      }
      _856 = (frac(_119 * 0.0625f) * 2.0f) + -1.0f;
      _857 = (frac(_119) * 2.0f) + -1.0f;
      _858 = (frac(_119 * 16.0f) * 2.0f) + -1.0f;
      _861 = _250 + _119;
      _862 = _465 + _861;
      _863 = _862 * _467;
      _877 = abs((frac(_862 + 0.5f) * 2.0f) + -1.0f);
      _878 = abs((frac(_863 + 0.5f) * 2.0f) + -1.0f);
      _879 = abs((frac((_863 * 0.5f) + 0.5f) * 2.0f) + -1.0f);
      _896 = ((((_878 * _878) * (3.0f - (_878 * 2.0f))) + -0.5f) * 4.0f) * (((_879 * _879) * (3.0f - (_879 * 2.0f))) + -0.5f);
      _897 = (_896 < 0.0f);
      _899 = select(_897, -1.0f, 1.0f);
      _900 = select(_897, (-0.0f - _896), _896);
      _903 = ((_899 - _896) * _900) + _896;
      _916 = rsqrt(dot(float3(_856, _857, _858), float3(_856, _857, _858))) * (_118 * 0.01f);  // [sem: invLength]
      _917 = _916 * _856;
      _918 = ((((1.0f - _705) * _466) * (lerp(_903, _899, _900))) + (((1.0f - _466) * 2.0f) * (((_877 * _877) * (3.0f - (_877 * 2.0f))) + -0.5f))) * max(((_763 * (_470 - _469)) + _469), 1.0f);
      _920 = _916 * _858;
      _922 = _916 * _857;
      _925 = ((_125 & 14) == 2);
      if (_925) {
        _934 = dot(float3(((_250 * 0.01f) + _112), ((_153 * 0.01f) + _117), ((_251 * 0.01f) + _113)), float3(10.0f, 10.0f, 10.0f));
        _943 = abs((frac((_472 + 0.5f) + dot(float3(_276, _278, _277), float3(10.0f, 10.0f, 10.0f))) * 2.0f) + -1.0f);
        _959 = (frac(_116 * 0.0625f) * 2.0f) + -1.0f;
        _960 = (frac(_116) * 2.0f) + -1.0f;
        _961 = (frac(_116 * 16.0f) * 2.0f) + -1.0f;
        _966 = (((((_705 * (_477 - _476)) + _476) * 2.0f) * (((_943 * _943) * (3.0f - (_943 * 2.0f))) + -0.5f)) * rsqrt(dot(float3(_959, _960, _961), float3(_959, _960, _961)))) * (_114 * 0.01f);
        _994 = (frac(_115 * 0.0625f) * 2.0f) + -1.0f;
        _995 = (frac(_115) * 2.0f) + -1.0f;
        _996 = (frac(_115 * 16.0f) * 2.0f) + -1.0f;
        _998 = rsqrt(dot(float3(_994, _995, _996), float3(_994, _995, _996)));  // [sem: invLength]
        _999 = _998 * _994;
        _1000 = _998 * _995;
        _1001 = _996 * _998;
        _1003 = _934 + 0.5f;
        _1013 = abs((frac(_1003 + _473) * 2.0f) + -1.0f);
        _1014 = abs((frac(((_473 * 0.75f) + 0.5f) - _934) * 2.0f) + -1.0f);
        _1025 = (((_1013 * _1013) * (3.0f - (_1013 * 2.0f))) + -0.5f) * 2.0f;
        _1026 = (((_1014 * _1014) * (3.0f - (_1014 * 2.0f))) + -0.5f) * 2.0f;
        _1027 = _276 - _112;
        _1028 = _278 - _117;
        _1029 = _277 - _113;
        _1038 = _114 * 0.5f;
        _1040 = (((_705 * (_482 - _481)) + _481) * _1038) * ((_1026 * _1026) + _1025);
        _1041 = sin(_1040);
        _1042 = cos(_1040);
        _1043 = _1041 * _999;
        _1044 = _1041 * _1001;
        _1045 = _1041 * _1000;
        _1048 = (_1001 * _724) - (_1000 * _723);
        _1054 = (_999 * _723) - (_1001 * _722);
        _1057 = min(max(dot(float3(_722, _723, _724), float3(_999, _1001, _1000)), -1.0f), 1.0f);
        _1058 = _1057 + ((_1000 * _722) - (_999 * _724));
        _1070 = _934 + (_474 * 0.01f);
        _1082 = abs((frac(((_934 * _934) + 0.5f) + _1070) * 2.0f) + -1.0f);
        _1083 = abs((frac((_1070 * 0.87f) + _1003) * 2.0f) + -1.0f);
        _1094 = (((_1083 * _1083) * (3.0f - (_1083 * 2.0f))) + -0.5f) * 2.0f;
        _1111 = ((((((-0.87266463f - ((_1057 * _1057) * 0.6981317f)) * _1057) + 1.5707964f) * ((_705 * (_484 - _483)) + _483)) + ((_1026 - (_1025 * _1025)) * ((_705 * (_479 - _478)) + _478))) + ((((_705 * (_487 - _486)) + _486) * 0.01f) * exp2(((_491 * 0.099999994f) * (1.0f / ((_705 * (_490 - _489)) + _489))) * log2(saturate((((_1094 * _1094) * ((((_1082 * _1082) * (3.0f - (_1082 * 2.0f))) + -0.5f) * 2.0f)) + 1.0f) * 0.5f))))) * _1038;
        _1113 = cos(_1111);
        _1114 = sin(_1111) * rsqrt(dot(float3(_1048, _1058, _1054), float3(_1048, _1058, _1054)));
        _1115 = _1114 * _1048;
        _1116 = _1114 * _1058;
        _1117 = _1114 * _1054;
        _1132 = (((_1113 * _1043) - (_1116 * _1045)) + (_1117 * _1044)) + (_1115 * _1042);
        _1135 = (((_1113 * _1044) - (_1117 * _1043)) + (_1115 * _1045)) + (_1116 * _1042);
        _1138 = (((_1113 * _1045) - (_1115 * _1044)) + (_1116 * _1043)) + (_1117 * _1042);
        _1141 = (_1113 * _1042) - dot(float3(_1043, _1044, _1045), float3(_1115, _1116, _1117));
        _1142 = -0.0f - _1132;
        _1143 = -0.0f - _1135;
        _1144 = -0.0f - _1138;
        _1157 = ((_843 * _1144) - (_844 * _1143)) + (_1141 * _842);
        _1158 = ((_844 * _1142) - (_842 * _1144)) + (_1141 * _843);
        _1159 = ((_842 * _1143) - (_843 * _1142)) + (_1141 * _844);
        _1161 = -0.0f - dot(float3(_842, _843, _844), float3(_1142, _1143, _1144));
        _1195 = ((_1028 * _1144) - (_1029 * _1143)) + (_1141 * _1027);
        _1196 = ((_1029 * _1142) - (_1027 * _1144)) + (_1141 * _1028);
        _1197 = ((_1027 * _1143) - (_1028 * _1142)) + (_1141 * _1029);
        _1199 = -0.0f - dot(float3(_1027, _1028, _1029), float3(_1142, _1143, _1144));
        _1218 = ((_1195 * _1141) + (_1132 * _1199)) + ((_1197 * _1135) - (_1196 * _1138));
        _1219 = ((_1196 * _1141) + (_1135 * _1199)) + ((_1195 * _1138) - (_1197 * _1132));
        _1220 = ((_1197 * _1141) + (_1138 * _1199)) + ((_1196 * _1132) - (_1195 * _1135));
        // [sem: invLength]
        _1223 = rsqrt(dot(float3(_1218, _1219, _1220), float3(_1218, _1219, _1220))) * sqrt(((_1027 * _1027) + (_1028 * _1028)) + (_1029 * _1029));
        _1237 = (((_112 - _276) + (_966 * _959)) + (_1218 * _1223));
        _1238 = (((_117 - _278) + (_966 * _961)) + (_1219 * _1223));
        _1239 = (((_113 - _277) + (_966 * _960)) + (_1220 * _1223));
        _1240 = ((((_1157 * _1141) + (_1132 * _1161)) - (_1158 * _1138)) + (_1159 * _1135));
        _1241 = ((((_1158 * _1141) + (_1135 * _1161)) - (_1159 * _1132)) + (_1157 * _1138));
        _1242 = ((((_1159 * _1141) + (_1138 * _1161)) - (_1157 * _1135)) + (_1158 * _1132));
      } else {
        _1237 = 0.0f;
        _1238 = 0.0f;
        _1239 = 0.0f;
        _1240 = _842;
        _1241 = _843;
        _1242 = _844;
      }
      _1256 = mad(_142, _700, mad(_141, _699, (_698 * _140)));
      _1259 = mad(_147, _700, mad(_146, _699, (_698 * _145)));
      _1262 = mad(_311, _700, mad(_309, _699, (_698 * _307)));
      _1264 = rsqrt(dot(float3(_1256, _1259, _1262), float3(_1256, _1259, _1262)));  // [sem: invLength]
      _1265 = _1264 * _1256;
      _1266 = _1264 * _1259;
      _1267 = _1264 * _1262;
      _1287 = abs((frac(_498 + _736) * 2.0f) + -1.0f);
      _1288 = abs((frac((_498 * 0.8f) + _738) * 2.0f) + -1.0f);
      _1300 = (((_1288 * _1288) * (3.0f - (_1288 * 2.0f))) + -0.5f) * 2.0f;
      _1304 = saturate(_701 + _710);  // [sem: expr_sat]
      _1311 = (_1304 * (_505 - _504)) + _504;
      _1316 = (exp2(log2(saturate((_499 * 100.0f) * max((_278 - (0.0025f / _499)), 0.0f))) * _500) * 0.01f) * ((((_1300 * _1300) + ((((_1287 * _1287) * (3.0f - (_1287 * 2.0f))) + -0.5f) * 2.0f)) * ((_1304 * (_503 - _502)) + _502)) + select((!(_499 == 0.0f)), (_1311 / _499), _1311));
      _1322 = _507 + _861;
      _1323 = _1322 * _509;
      _1337 = abs((frac(_1322 + 0.5f) * 2.0f) + -1.0f);
      _1338 = abs((frac(_1323 + 0.5f) * 2.0f) + -1.0f);
      _1339 = abs((frac((_1323 * 0.5f) + 0.5f) * 2.0f) + -1.0f);
      _1356 = ((((_1338 * _1338) * (3.0f - (_1338 * 2.0f))) + -0.5f) * 4.0f) * (((_1339 * _1339) * (3.0f - (_1339 * 2.0f))) + -0.5f);
      _1357 = (_1356 < 0.0f);
      _1359 = select(_1357, -1.0f, 1.0f);
      _1360 = select(_1357, (-0.0f - _1356), _1356);
      _1363 = ((_1359 - _1356) * _1360) + _1356;
      _1375 = ((((1.0f - _701) * _508) * (lerp(_1363, _1359, _1360))) + (((1.0f - _508) * 2.0f) * (((_1337 * _1337) * (3.0f - (_1337 * 2.0f))) + -0.5f))) * max(((_1304 * (_512 - _511)) + _511), 1.0f);
      if (_925) {
        _1387 = dot(float3(((_250 * 0.01f) + _112), ((_153 * 0.01f) + _117), ((_251 * 0.01f) + _113)), float3(10.0f, 10.0f, 10.0f));
        _1396 = abs((frac((_514 + 0.5f) + dot(float3(_276, _278, _277), float3(10.0f, 10.0f, 10.0f))) * 2.0f) + -1.0f);
        _1412 = (frac(_116 * 0.0625f) * 2.0f) + -1.0f;
        _1413 = (frac(_116) * 2.0f) + -1.0f;
        _1414 = (frac(_116 * 16.0f) * 2.0f) + -1.0f;
        _1419 = (((((_701 * (_519 - _518)) + _518) * 2.0f) * (((_1396 * _1396) * (3.0f - (_1396 * 2.0f))) + -0.5f)) * rsqrt(dot(float3(_1412, _1413, _1414), float3(_1412, _1413, _1414)))) * (_114 * 0.01f);
        _1447 = (frac(_115 * 0.0625f) * 2.0f) + -1.0f;
        _1448 = (frac(_115) * 2.0f) + -1.0f;
        _1449 = (frac(_115 * 16.0f) * 2.0f) + -1.0f;
        _1451 = rsqrt(dot(float3(_1447, _1448, _1449), float3(_1447, _1448, _1449)));  // [sem: invLength]
        _1452 = _1451 * _1447;
        _1453 = _1451 * _1448;
        _1454 = _1449 * _1451;
        _1456 = _1387 + 0.5f;
        _1466 = abs((frac(_1456 + _515) * 2.0f) + -1.0f);
        _1467 = abs((frac(((_515 * 0.75f) + 0.5f) - _1387) * 2.0f) + -1.0f);
        _1478 = (((_1466 * _1466) * (3.0f - (_1466 * 2.0f))) + -0.5f) * 2.0f;
        _1479 = (((_1467 * _1467) * (3.0f - (_1467 * 2.0f))) + -0.5f) * 2.0f;
        _1480 = _276 - _112;
        _1481 = _278 - _117;
        _1482 = _277 - _113;
        _1491 = _114 * 0.5f;
        _1493 = (((_701 * (_524 - _523)) + _523) * _1491) * ((_1479 * _1479) + _1478);
        _1494 = sin(_1493);
        _1495 = cos(_1493);
        _1496 = _1494 * _1452;
        _1497 = _1494 * _1454;
        _1498 = _1494 * _1453;
        _1501 = (_1454 * _1267) - (_1453 * _1266);
        _1507 = (_1452 * _1266) - (_1454 * _1265);
        _1510 = min(max(dot(float3(_1265, _1266, _1267), float3(_1452, _1454, _1453)), -1.0f), 1.0f);
        _1511 = _1510 + ((_1453 * _1265) - (_1452 * _1267));
        _1523 = _1387 + (_516 * 0.01f);
        _1535 = abs((frac(((_1387 * _1387) + 0.5f) + _1523) * 2.0f) + -1.0f);
        _1536 = abs((frac((_1523 * 0.87f) + _1456) * 2.0f) + -1.0f);
        _1547 = (((_1536 * _1536) * (3.0f - (_1536 * 2.0f))) + -0.5f) * 2.0f;
        _1564 = ((((((-0.87266463f - ((_1510 * _1510) * 0.6981317f)) * _1510) + 1.5707964f) * ((_701 * (_526 - _525)) + _525)) + ((_1479 - (_1478 * _1478)) * ((_701 * (_521 - _520)) + _520))) + ((((_701 * (_529 - _528)) + _528) * 0.01f) * exp2(((_533 * 0.099999994f) * (1.0f / ((_701 * (_532 - _531)) + _531))) * log2(saturate((((_1547 * _1547) * ((((_1535 * _1535) * (3.0f - (_1535 * 2.0f))) + -0.5f) * 2.0f)) + 1.0f) * 0.5f))))) * _1491;
        _1566 = cos(_1564);
        _1567 = sin(_1564) * rsqrt(dot(float3(_1501, _1511, _1507), float3(_1501, _1511, _1507)));
        _1568 = _1567 * _1501;
        _1569 = _1567 * _1511;
        _1570 = _1567 * _1507;
        _1585 = (((_1566 * _1496) - (_1569 * _1498)) + (_1570 * _1497)) + (_1568 * _1495);
        _1588 = (((_1566 * _1497) - (_1570 * _1496)) + (_1568 * _1498)) + (_1569 * _1495);
        _1591 = (((_1566 * _1498) - (_1568 * _1497)) + (_1569 * _1496)) + (_1570 * _1495);
        _1594 = (_1566 * _1495) - dot(float3(_1496, _1497, _1498), float3(_1568, _1569, _1570));
        _1595 = -0.0f - _1585;
        _1596 = -0.0f - _1588;
        _1597 = -0.0f - _1591;
        _1610 = ((_1481 * _1597) - (_1482 * _1596)) + (_1594 * _1480);
        _1611 = ((_1482 * _1595) - (_1480 * _1597)) + (_1594 * _1481);
        _1612 = ((_1480 * _1596) - (_1481 * _1595)) + (_1594 * _1482);
        _1614 = -0.0f - dot(float3(_1480, _1481, _1482), float3(_1595, _1596, _1597));
        _1633 = ((_1610 * _1594) + (_1585 * _1614)) + ((_1612 * _1588) - (_1611 * _1591));
        _1634 = ((_1611 * _1594) + (_1588 * _1614)) + ((_1610 * _1591) - (_1612 * _1585));
        _1635 = ((_1612 * _1594) + (_1591 * _1614)) + ((_1611 * _1585) - (_1610 * _1588));
        // [sem: invLength]
        _1638 = rsqrt(dot(float3(_1633, _1634, _1635), float3(_1633, _1634, _1635))) * sqrt(((_1480 * _1480) + (_1481 * _1481)) + (_1482 * _1482));
        _1652 = (((_112 - _276) + (_1419 * _1412)) + (_1633 * _1638));
        _1653 = (((_117 - _278) + (_1419 * _1414)) + (_1634 * _1638));
        _1654 = (((_113 - _277) + (_1419 * _1413)) + (_1635 * _1638));
      } else {
        _1652 = 0.0f;
        _1653 = 0.0f;
        _1654 = 0.0f;
      }
      _1667 = (((((_918 * _917) + _776) + _1237) * _434) + _276);
      _1668 = (((_1238 + (_918 * _920)) * _434) + _278);
      _1669 = (((((_918 * _922) + _777) + _1239) * _434) + _277);
      _1670 = (((((_1375 * _917) + (_1316 * _1265)) + _1652) * _434) + _276);
      _1671 = (((_1653 + (_1375 * _920)) * _434) + _278);
      _1672 = (((((_1375 * _922) + (_1316 * _1267)) + _1654) * _434) + _277);
      _1673 = _1240;
      _1674 = _1241;
      _1675 = _1242;
    } else {
      _1667 = _276;
      _1668 = _278;
      _1669 = _277;
      _1670 = _276;
      _1671 = _278;
      _1672 = _277;
      _1673 = _290;
      _1674 = _291;
      _1675 = _292;
    }
  } else {
    _1667 = _276;
    _1668 = _278;
    _1669 = _277;
    _1670 = _276;
    _1671 = _278;
    _1672 = _277;
    _1673 = _290;
    _1674 = _291;
    _1675 = _292;
  }
  // RenoDX: >>> [Patch: FoliageSpeedTreeWindCoherence] [Version: 1.16.00]
  // Description: Rejects a wind result when current and previous SpeedTree positions diverge by one unit or become non-finite, then restores the native unbent position and normal. A disabled feature performs no work.
  if (FOLIAGE_SPEEDTREE_WIND_COHERENCE == 1.f) {
    const float3 _renodxSpeedTreeBasePosition = float3(_276, _278, _277);
    const float3 _renodxSpeedTreeBaseNormal = float3(_290, _291, _292);
    const float3 _renodxSpeedTreeCurrentPosition = float3(_1667, _1668, _1669);
    const float3 _renodxSpeedTreePreviousPosition = float3(_1670, _1671, _1672);
    const float3 _renodxSpeedTreeWindDelta = _renodxSpeedTreeCurrentPosition - _renodxSpeedTreePreviousPosition;
    const bool _renodxSpeedTreeWindCoherent = dot(_renodxSpeedTreeWindDelta, _renodxSpeedTreeWindDelta) < 1.0f;
    if (!_renodxSpeedTreeWindCoherent) {
      _1667 = _renodxSpeedTreeBasePosition.x;
      _1668 = _renodxSpeedTreeBasePosition.y;
      _1669 = _renodxSpeedTreeBasePosition.z;
      _1670 = _renodxSpeedTreeBasePosition.x;
      _1671 = _renodxSpeedTreeBasePosition.y;
      _1672 = _renodxSpeedTreeBasePosition.z;
      _1673 = _renodxSpeedTreeBaseNormal.x;
      _1674 = _renodxSpeedTreeBaseNormal.y;
      _1675 = _renodxSpeedTreeBaseNormal.z;
    }
  }
  // RenoDX: <<< [Patch: FoliageSpeedTreeWindCoherence]
  _1677 = (float)((uint)((uint)(_437 & 65535)));
  if (!(_debugTreeShapeVariation.w == 0)) {
    _1686 = _debugTreeShapeVariation.x;
    _1687 = _debugTreeShapeVariation.y;
    _1688 = _debugTreeShapeVariation.z;
  } else {
    _1686 = _61;
    _1687 = _62;
    _1688 = _63;
  }
  _1694 = f16tof32(((uint)((uint)((uint)(_1687)) >> 16)));
  _1698 = f16tof32(((uint)((uint)((uint)(_1688)) >> 16)));
  _1703 = frac((_1677 * 9.430594e-06f) + 1.118034f);
  _1716 = max((_1668 - (((_1703 * (f16tof32(((uint)(_1686 & 65535))) + -0.01f)) + 0.01f) * _313)), 0.0f);
  _1730 = (frac((_1677 * 1.1518694e-05f) + 1.2548776f) * 2.0f) + -1.0f;
  _1731 = (frac((_1677 * 8.695205e-06f) + 1.0698402f) * 2.0f) + -1.0f;
  _1733 = rsqrt(dot(float3(_1730, -1.0f, _1731), float3(_1730, -1.0f, _1731)));  // [sem: invLength]
  _1734 = _1733 * _1730;
  _1736 = -0.0f - (_1731 * _1733);
  _1738 = rsqrt(dot(float3(_1736, 0.0f, _1734), float3(_1736, 0.0f, _1734)));  // [sem: invLength]
  _1739 = _1738 * _1736;
  _1740 = _1738 * _1734;
  _1743 = ((_1703 * 3.1415927f) * max(f16tof32(((uint)((uint)((uint)(_1686)) >> 16))), 0.0f)) * sin((((_1703 * (f16tof32(((uint)(_1687 & 65535))) - _1694)) + _1694) * _1716) / (((_1703 * (f16tof32(((uint)(_1688 & 65535))) - _1698)) + _1698) + (_1716 * 0.2f)));
  _1744 = dot(float3(_1739, 0.0f, _1740), float3(_1667, _1668, _1669));
  _1745 = _1739 * _1744;
  _1746 = _1740 * _1744;
  _1747 = _1667 - _1745;
  _1748 = _1669 - _1746;
  _1752 = sin(_1743);
  _1753 = cos(_1743);
  _1757 = _1752 * _1668;
  _1761 = (((_1748 * _1739) - (_1747 * _1740)) * _1752) + (_1753 * _1668);
  _1764 = ((_1757 * _1740) + _1745) + (_1747 * _1753);
  _1765 = ((_1748 * _1753) - (_1757 * _1739)) + _1746;
  _1766 = dot(float3(_1739, 0.0f, _1740), float3(_1670, _1671, _1672));
  _1767 = _1766 * _1739;
  _1768 = _1766 * _1740;
  _1769 = _1670 - _1767;
  _1770 = _1672 - _1768;
  _1777 = _1752 * _1671;
  _1781 = (((_1770 * _1739) - (_1769 * _1740)) * _1752) + (_1753 * _1671);
  _1784 = (_1767 + (_1777 * _1740)) + (_1769 * _1753);
  _1785 = ((_1770 * _1753) - (_1777 * _1739)) + _1768;
  _1788 = mad(_307, _1765, mad(_145, _1761, (_1764 * _140)));
  _1791 = mad(_309, _1765, mad(_146, _1761, (_1764 * _141)));
  _1794 = mad(_311, _1765, mad(_147, _1761, (_1764 * _142)));
  _1798 = (_1788 * _155) + _222;
  _1799 = (_1791 * _155) + _218;
  _1800 = (_1794 * _155) + _224;
  _1803 = (_181 * _177) - (_182 * _176);
  _1806 = (_182 * _175) - (_180 * _177);
  _1809 = (_180 * _176) - (_181 * _175);
  _1811 = rsqrt(dot(float3(_1803, _1806, _1809), float3(_1803, _1806, _1809)));  // [sem: invLength]
  _1832 = ((uint)((uint)(asint(_184))) >> 3) & 1;
  if (_1832 == 0) {
    _1835 = asint(_178);
    _1840 = ((int)(_1835) >> 16);
    _1841 = ((int)((int)((uint)((uint)(_1835)) << 16)) >> 16);
  } else {
    _1840 = 0;
    _1841 = 0;
  }
  _1855 = ((_186 - _viewTileRelativePosPrev.x) + (mad((-0.0f - (_1803 * _1811)), _1785, mad(_180, _1781, (_1784 * _175))) * _189)) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_1840)) - (uint)((uint)(_viewTileIndexPrev.x)))))) * 1000.0f))));
  _1856 = (mad((-0.0f - (_1806 * _1811)), _1785, mad(_181, _1781, (_1784 * _176))) * _189) + (_187 - _viewTileRelativePosPrev.y);
  _1859 = ((_188 - _viewTileRelativePosPrev.z) + (mad((-0.0f - (_1809 * _1811)), _1785, mad(_182, _1781, (_1784 * _177))) * _189)) + ((float)((int)((int)(((float)((int)((int)((uint)((uint)(_1841)) - (uint)((uint)(_viewTileIndexPrev.y)))))) * 1000.0f))));
  _1862 = mad(_307, _1675, mad(_145, _1674, (_1673 * _140)));
  _1865 = mad(_309, _1675, mad(_146, _1674, (_1673 * _141)));
  _1868 = mad(_311, _1675, mad(_147, _1674, (_1673 * _142)));
  if (_126) {
    if ((_428 < 64.0f) && (_treeParams.z > 0.0f)) {
      _1878 = mad(_307, _113, mad(_145, _117, (_140 * _112)));
      _1881 = mad(_309, _113, mad(_146, _117, (_141 * _112)));
      _1884 = mad(_311, _113, mad(_147, _117, (_142 * _112)));
      _1888 = (_1878 * _155) + _222;
      _1889 = (_1881 * _155) + _218;
      _1890 = (_1884 * _155) + _224;
      if (_428 < 48.0f) {
        _1896 = __3__37__0__0__g_indirectDrawParametersBuffer[_drawIndex]._bindlessMaterialParametersViewIndex;
        if (!(((BindlessParameters_MaterialOverrideParametersTree[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1896 < (uint)170000), _1896, 0))) + (uint)(0))))].BindlessParameters_MaterialOverrideParametersTree._materialInfo) & 512) == 0)) {
          _1911 = saturate(_treeParams.y);  // [sem: expr_sat]
        } else {
          _1911 = 1.0f;  // [sem: expr_sat]
        }
        _1914 = select(((_64 & 16711680) == 65536), 2.0f, _1911);
        _1916 = f16tof32(((uint)(_64 & 65535)));
        if ((_156 & 2) == 0) {
          if ((uint)((int)(_125 & 15) + (int)(-1)) < (uint)2) {
            _1934 = (frac(_115 * 0.0625f) * 2.0f) + -1.0f;
            _1935 = (frac(_115) * 2.0f) + -1.0f;
            _1936 = (frac(_115 * 16.0f) * 2.0f) + -1.0f;
            _1938 = rsqrt(dot(float3(_1934, _1935, _1936), float3(_1934, _1935, _1936)));  // [sem: invLength]
            _1939 = _1938 * _1934;
            _1940 = _1938 * _1935;
            _1941 = _1936 * _1938;
            _1944 = mad(_307, _1940, mad(_145, _1941, (_1939 * _140)));
            _1947 = mad(_309, _1940, mad(_146, _1941, (_1939 * _141)));
            _1950 = mad(_311, _1940, mad(_147, _1941, (_1939 * _142)));
            _1952 = rsqrt(dot(float3(_1944, _1947, _1950), float3(_1944, _1947, _1950)));  // [sem: invLength]
            _1953 = _1952 * _1944;
            _1954 = _1952 * _1947;
            _1955 = _1952 * _1950;
            _1962 = _renderingOriginPos.y - _viewPos.y;
            _1969 = (int)(uint)((int)(((_1962 + -2.0f) < _1889) && ((_renderingOriginPos.w == 0.0f) && ((_1962 + 1.0f) > _1889))));
            _1979 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _1888;
            _1980 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _1889;
            _1981 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _1890;
            _1997 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _1981, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _1980, (_1979 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
            _2001 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _1981, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _1980, (_1979 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
            _2003 = (saturate(_1997) == _1997);
            if (_2003) {
              [branch]
              if (saturate(_2001) == _2001) {
                // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                _2010 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1997, _2001), 0.0f);
                if (_2010.x < 1.0f) {
                  _2042 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2010.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2010.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1889)));
                } else {
                  _2042 = 0;
                }
                if ((_2010.y < 1.0f) && (_2010.y > 0.0f)) {
                  _2075 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2010.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2010.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1889))) & _2042);
                } else {
                  _2075 = 0;
                }
                _2078 = ((int)(_2075) | (int)(_1969));
              } else {
                _2078 = _1969;
              }
            } else {
              _2078 = _1969;
            }
            if (!(_2078 == 0)) {
              _2088 = (_viewPos.x + _1888) - _currSceneTrailInteraction._trailUpdatedPosition.x;
              _2089 = (_viewPos.y + _1889) - _currSceneTrailInteraction._trailUpdatedPosition.y;
              _2090 = (_viewPos.z + _1890) - _currSceneTrailInteraction._trailUpdatedPosition.z;
              _2106 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _2090, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _2089, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _2088))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
              _2110 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _2090, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _2089, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _2088))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
              if (saturate(_2106) == _2106) {
                [branch]
                if (saturate(_2110) == _2110) {
                  // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                  _2119 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2106, _2110), 0.0f);
                  _2125 = (_2119.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod_derived]
                  _2126 = (_2119.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod_derived]
                  _2128 = rsqrt(dot(float2(_2125, _2126), float2(_2125, _2126)));  // [sem: invLength]
                  _2129 = _2125 * _2128;
                  _2130 = _2126 * _2128;
                  _2131 = saturate(_2119.w);  // [sem: expr_sat]
                  if (_2131 > 0.0f) {
                    _2135 = sin(_time.x * 7.0f);
                    _2140 = -0.0f - (_1954 * _2130);
                    _2143 = (_2130 * _1953) - (_2129 * _1955);
                    _2144 = _2129 * _1954;
                    _2146 = rsqrt(dot(float3(_2140, _2143, _2144), float3(_2140, _2143, _2144)));  // [sem: invLength]
                    _2147 = _2146 * _2140;
                    _2148 = _2146 * _2143;
                    _2149 = _2146 * _2144;
                    _2152 = ((_1914 * 0.9424779f) * _2131) * (lerp(_2135, 1.0f, _2131));
                    _2159 = dot(float3(_2147, _2148, _2149), float3(((_1788 - _1878) * _155), ((_1791 - _1881) * _155), ((_1794 - _1884) * _155)));
                    _2163 = (_2147 * _2159) + _1888;
                    _2164 = (_2148 * _2159) + _1889;
                    _2165 = (_2149 * _2159) + _1890;
                    _2166 = _1798 - _2163;
                    _2167 = _1799 - _2164;
                    _2168 = _1800 - _2165;
                    _2178 = sin(_2152);
                    _2179 = cos(_2152);
                    _2196 = (((_2163 - _1798) + (_2166 * _2179)) + (((_2167 * _2149) - (_2168 * _2148)) * _2178));
                    _2197 = (((_2164 - _1799) + (_2167 * _2179)) + (((_2168 * _2147) - (_2166 * _2149)) * _2178));
                    _2198 = (((_2165 - _1800) + (_2168 * _2179)) + (((_2166 * _2148) - (_2167 * _2147)) * _2178));
                  } else {
                    _2196 = 0.0f;
                    _2197 = 0.0f;
                    _2198 = 0.0f;
                  }
                } else {
                  _2196 = 0.0f;
                  _2197 = 0.0f;
                  _2198 = 0.0f;
                }
              } else {
                _2196 = 0.0f;
                _2197 = 0.0f;
                _2198 = 0.0f;
              }
            } else {
              _2196 = 0.0f;
              _2197 = 0.0f;
              _2198 = 0.0f;
            }
            if (_2003) {
              [branch]
              if (saturate(_2001) == _2001) {
                // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                _2211 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1997, _2001), 0.0f);
                if (_2211.x < 1.0f) {
                  _2243 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2211.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2211.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1889)));
                } else {
                  _2243 = 0;
                }
                if ((_2211.y < 1.0f) && (_2211.y > 0.0f)) {
                  _2276 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2211.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2211.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2001, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1997))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1889))) & _2243);
                } else {
                  _2276 = 0;
                }
                _2279 = ((int)(_2276) | (int)(_1969));
              } else {
                _2279 = _1969;
              }
            } else {
              _2279 = _1969;
            }
            if (!(_2279 == 0)) {
              _2289 = (_viewPos.x + _1888) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
              _2290 = (_viewPos.y + _1889) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
              _2291 = (_viewPos.z + _1890) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
              _2307 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2291, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2290, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2289))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
              _2311 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2291, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2290, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2289))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
              if (saturate(_2307) == _2307) {
                [branch]
                if (saturate(_2311) == _2311) {
                  // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                  _2320 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2307, _2311), 0.0f);
                  _2326 = (_2320.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod_derived]
                  _2327 = (_2320.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod_derived]
                  _2329 = rsqrt(dot(float2(_2326, _2327), float2(_2326, _2327)));  // [sem: invLength]
                  _2330 = _2326 * _2329;
                  _2331 = _2327 * _2329;
                  _2332 = saturate(_2320.w);  // [sem: expr_sat]
                  if (_2332 > 0.0f) {
                    _2336 = sin(_time.y * 7.0f);
                    _2341 = -0.0f - (_1954 * _2331);
                    _2344 = (_2331 * _1953) - (_2330 * _1955);
                    _2345 = _2330 * _1954;
                    _2347 = rsqrt(dot(float3(_2341, _2344, _2345), float3(_2341, _2344, _2345)));  // [sem: invLength]
                    _2348 = _2347 * _2341;
                    _2349 = _2347 * _2344;
                    _2350 = _2347 * _2345;
                    _2353 = ((_1914 * 0.9424779f) * _2332) * (lerp(_2336, 1.0f, _2332));
                    _2360 = dot(float3(_2348, _2349, _2350), float3(((_1788 - _1878) * _155), ((_1791 - _1881) * _155), ((_1794 - _1884) * _155)));
                    _2364 = (_2348 * _2360) + _1888;
                    _2365 = (_2349 * _2360) + _1889;
                    _2366 = (_2350 * _2360) + _1890;
                    _2367 = _1798 - _2364;
                    _2368 = _1799 - _2365;
                    _2369 = _1800 - _2366;
                    _2379 = sin(_2353);
                    _2380 = cos(_2353);
                    _2397 = (((_2364 - _1798) + (_2367 * _2380)) + (((_2368 * _2350) - (_2369 * _2349)) * _2379));
                    _2398 = (((_2365 - _1799) + (_2368 * _2380)) + (((_2369 * _2348) - (_2367 * _2350)) * _2379));
                    _2399 = (((_2366 - _1800) + (_2369 * _2380)) + (((_2367 * _2349) - (_2368 * _2348)) * _2379));
                  } else {
                    _2397 = 0.0f;
                    _2398 = 0.0f;
                    _2399 = 0.0f;
                  }
                } else {
                  _2397 = 0.0f;
                  _2398 = 0.0f;
                  _2399 = 0.0f;
                }
              } else {
                _2397 = 0.0f;
                _2398 = 0.0f;
                _2399 = 0.0f;
              }
            } else {
              _2397 = 0.0f;
              _2398 = 0.0f;
              _2399 = 0.0f;
            }
            _2407 = ((_2397 * _434) + _1855);
            _2408 = ((_2398 * _434) + _1856);
            _2409 = ((_2399 * _434) + _1859);
            _2410 = ((_2196 * _434) + _1798);
            _2411 = ((_2197 * _434) + _1799);
            _2412 = ((_2198 * _434) + _1800);
          } else {
            _2407 = _1855;
            _2408 = _1856;
            _2409 = _1859;
            _2410 = _1798;
            _2411 = _1799;
            _2412 = _1800;
          }
          if ((_156 & 5) == 0) {
            _2417 = rsqrt(dot(float3(_145, _146, _147), float3(_145, _146, _147)));  // [sem: invLength]
            _2418 = _2417 * _145;
            _2419 = _2417 * _146;
            _2420 = _2417 * _147;
            _2432 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _222;
            _2433 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _218;
            _2434 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _224;
            _2450 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _2434, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _2433, (_2432 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
            _2454 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _2434, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _2433, (_2432 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
            __3__36__0__0__g_textureTrailHeight.GetDimensions(_2456.x, _2456.y);
            _2458 = (saturate(_2450) == _2450);
            if (!(_2458) || ((_2458) && (!(((saturate(_2454) == _2454) && (_2450 > (1.0f / ((float)((int)((int)(_2456.x))))))) && (_2454 > (1.0f / ((float)((int)((int)(_2456.y)))))))))) {
              _2551 = (_viewPos.x + _222) - _currSceneTrailInteraction._trailUpdatedPosition.x;
              _2552 = (_viewPos.y + _218) - _currSceneTrailInteraction._trailUpdatedPosition.y;
              _2553 = (_viewPos.z + _224) - _currSceneTrailInteraction._trailUpdatedPosition.z;
              _2569 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _2553, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _2552, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _2551))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
              _2573 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _2553, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _2552, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _2551))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
              if (saturate(_2569) == _2569) {
                [branch]
                if (saturate(_2573) == _2573) {
                  // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                  _2582 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2569, _2573), 0.0f);
                  _2588 = (_2582.x * 2.0f) + -1.0f;
                  _2589 = (_2582.y * 2.0f) + -1.0f;
                  _2591 = rsqrt(dot(float2(_2588, _2589), float2(_2588, _2589)));  // [sem: invLength]
                  _2592 = _2588 * _2591;
                  _2593 = _2589 * _2591;
                  _2594 = saturate(_2582.w);  // [sem: expr_sat]
                  if (_2594 > 0.0f) {
                    _2607 = _2411 - _218;
                    _2613 = sin(_time.x * 7.0f);
                    _2618 = -0.0f - (_2419 * _2593);
                    _2621 = (_2593 * _2418) - (_2592 * _2420);
                    _2622 = _2592 * _2419;
                    _2624 = rsqrt(dot(float3(_2618, _2621, _2622), float3(_2618, _2621, _2622)));  // [sem: invLength]
                    _2625 = _2624 * _2618;
                    _2626 = _2624 * _2621;
                    _2627 = _2624 * _2622;
                    _2633 = (((((_1916 * 0.9424779f) * _2594) * (1.0f / exp2(log2(max((_315 + -1.5f), 1.0f)) * 1.8f))) * max((_2582.z * 2.0f), 1.0f)) * saturate((abs(_2607) * 0.25f) - (_315 * 0.03f))) * (lerp(_2613, 1.0f, _2594));
                    _2636 = dot(float3(_2625, _2626, _2627), float3((_2410 - _222), _2607, (_2412 - _224)));
                    _2640 = (_2625 * _2636) + _222;
                    _2641 = (_2626 * _2636) + _218;
                    _2642 = (_2627 * _2636) + _224;
                    _2643 = _2410 - _2640;
                    _2644 = _2411 - _2641;
                    _2645 = _2412 - _2642;
                    _2655 = sin(_2633);
                    _2656 = cos(_2633);
                    _2666 = cos(_time.x * 10.0f);
                    _2669 = ((cos(_time.x * 2.0f) - _2666) * _2594) + _2666;
                    _2678 = (frac(_119 * 0.0625f) * 2.0f) + -1.0f;
                    _2679 = (frac(_119) * 2.0f) + -1.0f;
                    _2680 = (frac(_119 * 16.0f) * 2.0f) + -1.0f;
                    _2688 = (_2594 * _118) * (0.6f - (_2594 * 0.40000004f));
                    // [sem: expr_sat]
                    _2689 = saturate(2.0f / _315) * rsqrt(dot(float3(_2678, _2679, _2680), float3(_2678, _2679, _2680)));
                    _2693 = _2669 * _2688;
                    _2711 = ((((_2640 - _2410) + (_2643 * _2656)) + (((_2644 * _2627) - (_2645 * _2626)) * _2655)) + (((_2689 * _2688) * _2678) * _2669));
                    _2712 = ((((_2641 - _2411) + (_2644 * _2656)) + (((_2645 * _2625) - (_2643 * _2627)) * _2655)) + ((_2689 * _2693) * _2680));
                    _2713 = ((((_2642 - _2412) + (_2645 * _2656)) + (((_2643 * _2626) - (_2644 * _2625)) * _2655)) + ((_2689 * _2679) * _2693));
                  } else {
                    _2711 = 0.0f;
                    _2712 = 0.0f;
                    _2713 = 0.0f;
                  }
                } else {
                  _2711 = 0.0f;
                  _2712 = 0.0f;
                  _2713 = 0.0f;
                }
              } else {
                _2711 = 0.0f;
                _2712 = 0.0f;
                _2713 = 0.0f;
              }
            } else {
              // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
              _2474 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2450, _2454), 0.0f);
              if (_2474.x < 1.0f) {
                _2507 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2474.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2474.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < (_218 + 1.0f))));
              } else {
                _2507 = 1;
              }
              if ((_2474.y < 1.0f) && (_2474.y > 0.0f)) {
                _2541 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2474.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2474.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > (_218 + 1.0f)))) & _2507);
              } else {
                _2541 = _2507;
              }
              if (!(_2541 == 0)) {
                _2551 = (_viewPos.x + _222) - _currSceneTrailInteraction._trailUpdatedPosition.x;
                _2552 = (_viewPos.y + _218) - _currSceneTrailInteraction._trailUpdatedPosition.y;
                _2553 = (_viewPos.z + _224) - _currSceneTrailInteraction._trailUpdatedPosition.z;
                _2569 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _2553, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _2552, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _2551))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
                _2573 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _2553, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _2552, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _2551))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
                if (saturate(_2569) == _2569) {
                  [branch]
                  if (saturate(_2573) == _2573) {
                    // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                    _2582 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2569, _2573), 0.0f);
                    _2588 = (_2582.x * 2.0f) + -1.0f;
                    _2589 = (_2582.y * 2.0f) + -1.0f;
                    _2591 = rsqrt(dot(float2(_2588, _2589), float2(_2588, _2589)));  // [sem: invLength]
                    _2592 = _2588 * _2591;
                    _2593 = _2589 * _2591;
                    _2594 = saturate(_2582.w);  // [sem: expr_sat]
                    if (_2594 > 0.0f) {
                      _2607 = _2411 - _218;
                      _2613 = sin(_time.x * 7.0f);
                      _2618 = -0.0f - (_2419 * _2593);
                      _2621 = (_2593 * _2418) - (_2592 * _2420);
                      _2622 = _2592 * _2419;
                      _2624 = rsqrt(dot(float3(_2618, _2621, _2622), float3(_2618, _2621, _2622)));  // [sem: invLength]
                      _2625 = _2624 * _2618;
                      _2626 = _2624 * _2621;
                      _2627 = _2624 * _2622;
                      _2633 = (((((_1916 * 0.9424779f) * _2594) * (1.0f / exp2(log2(max((_315 + -1.5f), 1.0f)) * 1.8f))) * max((_2582.z * 2.0f), 1.0f)) * saturate((abs(_2607) * 0.25f) - (_315 * 0.03f))) * (lerp(_2613, 1.0f, _2594));
                      _2636 = dot(float3(_2625, _2626, _2627), float3((_2410 - _222), _2607, (_2412 - _224)));
                      _2640 = (_2625 * _2636) + _222;
                      _2641 = (_2626 * _2636) + _218;
                      _2642 = (_2627 * _2636) + _224;
                      _2643 = _2410 - _2640;
                      _2644 = _2411 - _2641;
                      _2645 = _2412 - _2642;
                      _2655 = sin(_2633);
                      _2656 = cos(_2633);
                      _2666 = cos(_time.x * 10.0f);
                      _2669 = ((cos(_time.x * 2.0f) - _2666) * _2594) + _2666;
                      _2678 = (frac(_119 * 0.0625f) * 2.0f) + -1.0f;
                      _2679 = (frac(_119) * 2.0f) + -1.0f;
                      _2680 = (frac(_119 * 16.0f) * 2.0f) + -1.0f;
                      _2688 = (_2594 * _118) * (0.6f - (_2594 * 0.40000004f));
                      // [sem: expr_sat]
                      _2689 = saturate(2.0f / _315) * rsqrt(dot(float3(_2678, _2679, _2680), float3(_2678, _2679, _2680)));
                      _2693 = _2669 * _2688;
                      _2711 = ((((_2640 - _2410) + (_2643 * _2656)) + (((_2644 * _2627) - (_2645 * _2626)) * _2655)) + (((_2689 * _2688) * _2678) * _2669));
                      _2712 = ((((_2641 - _2411) + (_2644 * _2656)) + (((_2645 * _2625) - (_2643 * _2627)) * _2655)) + ((_2689 * _2693) * _2680));
                      _2713 = ((((_2642 - _2412) + (_2645 * _2656)) + (((_2643 * _2626) - (_2644 * _2625)) * _2655)) + ((_2689 * _2679) * _2693));
                    } else {
                      _2711 = 0.0f;
                      _2712 = 0.0f;
                      _2713 = 0.0f;
                    }
                  } else {
                    _2711 = 0.0f;
                    _2712 = 0.0f;
                    _2713 = 0.0f;
                  }
                } else {
                  _2711 = 0.0f;
                  _2712 = 0.0f;
                  _2713 = 0.0f;
                }
              } else {
                _2711 = 0.0f;
                _2712 = 0.0f;
                _2713 = 0.0f;
              }
            }
            if (!(_2458) || ((_2458) && (!(((saturate(_2454) == _2454) && (_2450 > (1.0f / ((float)((int)((int)(_2456.x))))))) && (_2454 > (1.0f / ((float)((int)((int)(_2456.y)))))))))) {
              _2812 = (_viewPos.x + _222) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
              _2813 = (_viewPos.y + _218) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
              _2814 = (_viewPos.z + _224) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
              _2830 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2814, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2813, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2812))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
              _2834 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2814, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2813, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2812))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
              if (saturate(_2830) == _2830) {
                [branch]
                if (saturate(_2834) == _2834) {
                  // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                  _2843 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2830, _2834), 0.0f);
                  _2849 = (_2843.x * 2.0f) + -1.0f;
                  _2850 = (_2843.y * 2.0f) + -1.0f;
                  _2852 = rsqrt(dot(float2(_2849, _2850), float2(_2849, _2850)));  // [sem: invLength]
                  _2853 = _2849 * _2852;
                  _2854 = _2850 * _2852;
                  _2855 = saturate(_2843.w);  // [sem: expr_sat]
                  if (_2855 > 0.0f) {
                    _2868 = _2411 - _218;
                    _2874 = sin(_time.y * 7.0f);
                    _2879 = -0.0f - (_2419 * _2854);
                    _2882 = (_2854 * _2418) - (_2853 * _2420);
                    _2883 = _2853 * _2419;
                    _2885 = rsqrt(dot(float3(_2879, _2882, _2883), float3(_2879, _2882, _2883)));  // [sem: invLength]
                    _2886 = _2885 * _2879;
                    _2887 = _2885 * _2882;
                    _2888 = _2885 * _2883;
                    _2894 = (((((_1916 * 0.9424779f) * _2855) * (1.0f / exp2(log2(max((_315 + -1.5f), 1.0f)) * 1.8f))) * max((_2843.z * 2.0f), 1.0f)) * saturate((abs(_2868) * 0.25f) - (_315 * 0.03f))) * (lerp(_2874, 1.0f, _2855));
                    _2897 = dot(float3(_2886, _2887, _2888), float3((_2410 - _222), _2868, (_2412 - _224)));
                    _2901 = (_2886 * _2897) + _222;
                    _2902 = (_2887 * _2897) + _218;
                    _2903 = (_2888 * _2897) + _224;
                    _2904 = _2410 - _2901;
                    _2905 = _2411 - _2902;
                    _2906 = _2412 - _2903;
                    _2916 = sin(_2894);
                    _2917 = cos(_2894);
                    _2927 = cos(_time.y * 10.0f);
                    _2930 = ((cos(_time.y * 2.0f) - _2927) * _2855) + _2927;
                    _2939 = (frac(_119 * 0.0625f) * 2.0f) + -1.0f;
                    _2940 = (frac(_119) * 2.0f) + -1.0f;
                    _2941 = (frac(_119 * 16.0f) * 2.0f) + -1.0f;
                    _2949 = (_2855 * _118) * (0.6f - (_2855 * 0.40000004f));
                    // [sem: expr_sat]
                    _2950 = saturate(2.0f / _315) * rsqrt(dot(float3(_2939, _2940, _2941), float3(_2939, _2940, _2941)));
                    _2954 = _2930 * _2949;
                    _2972 = ((((_2901 - _2410) + (_2904 * _2917)) + (((_2905 * _2888) - (_2906 * _2887)) * _2916)) + (((_2950 * _2949) * _2939) * _2930));
                    _2973 = ((((_2902 - _2411) + (_2905 * _2917)) + (((_2906 * _2886) - (_2904 * _2888)) * _2916)) + ((_2950 * _2954) * _2941));
                    _2974 = ((((_2903 - _2412) + (_2906 * _2917)) + (((_2904 * _2887) - (_2905 * _2886)) * _2916)) + ((_2950 * _2940) * _2954));
                  } else {
                    _2972 = 0.0f;
                    _2973 = 0.0f;
                    _2974 = 0.0f;
                  }
                } else {
                  _2972 = 0.0f;
                  _2973 = 0.0f;
                  _2974 = 0.0f;
                }
              } else {
                _2972 = 0.0f;
                _2973 = 0.0f;
                _2974 = 0.0f;
              }
            } else {
              // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
              _2735 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2450, _2454), 0.0f);
              if (_2735.x < 1.0f) {
                _2768 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2735.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2735.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < (_218 + 1.0f))));
              } else {
                _2768 = 1;
              }
              if ((_2735.y < 1.0f) && (_2735.y > 0.0f)) {
                _2802 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2735.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2735.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2454, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2450))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > (_218 + 1.0f)))) & _2768);
              } else {
                _2802 = _2768;
              }
              if (!(_2802 == 0)) {
                _2812 = (_viewPos.x + _222) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
                _2813 = (_viewPos.y + _218) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
                _2814 = (_viewPos.z + _224) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
                _2830 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2814, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2813, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2812))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
                _2834 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2814, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2813, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2812))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
                if (saturate(_2830) == _2830) {
                  [branch]
                  if (saturate(_2834) == _2834) {
                    // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                    _2843 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2830, _2834), 0.0f);
                    _2849 = (_2843.x * 2.0f) + -1.0f;
                    _2850 = (_2843.y * 2.0f) + -1.0f;
                    _2852 = rsqrt(dot(float2(_2849, _2850), float2(_2849, _2850)));  // [sem: invLength]
                    _2853 = _2849 * _2852;
                    _2854 = _2850 * _2852;
                    _2855 = saturate(_2843.w);  // [sem: expr_sat]
                    if (_2855 > 0.0f) {
                      _2868 = _2411 - _218;
                      _2874 = sin(_time.y * 7.0f);
                      _2879 = -0.0f - (_2419 * _2854);
                      _2882 = (_2854 * _2418) - (_2853 * _2420);
                      _2883 = _2853 * _2419;
                      _2885 = rsqrt(dot(float3(_2879, _2882, _2883), float3(_2879, _2882, _2883)));  // [sem: invLength]
                      _2886 = _2885 * _2879;
                      _2887 = _2885 * _2882;
                      _2888 = _2885 * _2883;
                      _2894 = (((((_1916 * 0.9424779f) * _2855) * (1.0f / exp2(log2(max((_315 + -1.5f), 1.0f)) * 1.8f))) * max((_2843.z * 2.0f), 1.0f)) * saturate((abs(_2868) * 0.25f) - (_315 * 0.03f))) * (lerp(_2874, 1.0f, _2855));
                      _2897 = dot(float3(_2886, _2887, _2888), float3((_2410 - _222), _2868, (_2412 - _224)));
                      _2901 = (_2886 * _2897) + _222;
                      _2902 = (_2887 * _2897) + _218;
                      _2903 = (_2888 * _2897) + _224;
                      _2904 = _2410 - _2901;
                      _2905 = _2411 - _2902;
                      _2906 = _2412 - _2903;
                      _2916 = sin(_2894);
                      _2917 = cos(_2894);
                      _2927 = cos(_time.y * 10.0f);
                      _2930 = ((cos(_time.y * 2.0f) - _2927) * _2855) + _2927;
                      _2939 = (frac(_119 * 0.0625f) * 2.0f) + -1.0f;
                      _2940 = (frac(_119) * 2.0f) + -1.0f;
                      _2941 = (frac(_119 * 16.0f) * 2.0f) + -1.0f;
                      _2949 = (_2855 * _118) * (0.6f - (_2855 * 0.40000004f));
                      // [sem: expr_sat]
                      _2950 = saturate(2.0f / _315) * rsqrt(dot(float3(_2939, _2940, _2941), float3(_2939, _2940, _2941)));
                      _2954 = _2930 * _2949;
                      _2972 = ((((_2901 - _2410) + (_2904 * _2917)) + (((_2905 * _2888) - (_2906 * _2887)) * _2916)) + (((_2950 * _2949) * _2939) * _2930));
                      _2973 = ((((_2902 - _2411) + (_2905 * _2917)) + (((_2906 * _2886) - (_2904 * _2888)) * _2916)) + ((_2950 * _2954) * _2941));
                      _2974 = ((((_2903 - _2412) + (_2906 * _2917)) + (((_2904 * _2887) - (_2905 * _2886)) * _2916)) + ((_2950 * _2940) * _2954));
                    } else {
                      _2972 = 0.0f;
                      _2973 = 0.0f;
                      _2974 = 0.0f;
                    }
                  } else {
                    _2972 = 0.0f;
                    _2973 = 0.0f;
                    _2974 = 0.0f;
                  }
                } else {
                  _2972 = 0.0f;
                  _2973 = 0.0f;
                  _2974 = 0.0f;
                }
              } else {
                _2972 = 0.0f;
                _2973 = 0.0f;
                _2974 = 0.0f;
              }
            }
            _2982 = ((_2711 * _434) + _2410);
            _2983 = ((_2712 * _434) + _2411);
            _2984 = ((_2713 * _434) + _2412);
            _2985 = ((_2972 * _434) + _2407);
            _2986 = ((_2973 * _434) + _2408);
            _2987 = ((_2974 * _434) + _2409);
          } else {
            _2982 = _2410;
            _2983 = _2411;
            _2984 = _2412;
            _2985 = _2407;
            _2986 = _2408;
            _2987 = _2409;
          }
        } else {
          _2982 = _1798;
          _2983 = _1799;
          _2984 = _1800;
          _2985 = _1855;
          _2986 = _1856;
          _2987 = _1859;
        }
      } else {
        _2982 = _1798;
        _2983 = _1799;
        _2984 = _1800;
        _2985 = _1855;
        _2986 = _1856;
        _2987 = _1859;
      }
    } else {
      _2982 = _1798;
      _2983 = _1799;
      _2984 = _1800;
      _2985 = _1855;
      _2986 = _1856;
      _2987 = _1859;
    }
  } else {
    _2982 = _1798;
    _2983 = _1799;
    _2984 = _1800;
    _2985 = _1855;
    _2986 = _1856;
    _2987 = _1859;
  }
  if (!_193) {
    _2989 = asint(_143);
    _2992 = select((_1832 != 0), asint(_178), _2989);
    _3004 = (((float)((uint)((uint)((uint)((uint)(_2989)) >> 24)))) * 0.007843138f) + -1.0f;
    _3005 = (((float)((uint)((uint)(((uint)((uint)(_2989)) >> 16) & 255)))) * 0.007843138f) + -1.0f;
    _3013 = (((float)((uint)((uint)((uint)((uint)(_2992)) >> 24)))) * 0.007843138f) + -1.0f;
    _3014 = (((float)((uint)((uint)(((uint)((uint)(_2992)) >> 16) & 255)))) * 0.007843138f) + -1.0f;
    _3016 = rsqrt(dot(float3(_145, _146, _147), float3(_145, _146, _147)));  // [sem: invLength]
    _3017 = _3016 * _145;
    _3018 = _3016 * _146;
    _3019 = _3016 * _147;
    _3022 = _2983 - _218;
    _3029 = -0.0f - (_3005 * _3018);
    _3032 = (_3017 * _3005) - (_3019 * _3004);
    _3033 = _3018 * _3004;
    _3035 = rsqrt(dot(float3(_3029, _3032, _3033), float3(_3029, _3032, _3033)));  // [sem: invLength]
    _3036 = _3035 * _3029;
    _3037 = _3035 * _3032;
    _3038 = _3035 * _3033;
    _3041 = max(exp2(log2(max(_3022, 0.0f)) * 0.5f), 0.0f) * _windFluidVolumeParams.w;
    _3042 = _3041 * ((((float)((uint)((uint)(_2989 & 65535)))) * 9.5875264e-05f) + -3.1415927f);
    _3043 = _2982 - _222;
    _3044 = _2984 - _224;
    _3045 = dot(float3(_3036, _3037, _3038), float3(_3043, _3022, _3044));
    _3049 = (_3036 * _3045) + _222;
    _3050 = (_3037 * _3045) + _218;
    _3051 = (_3038 * _3045) + _224;
    _3052 = _2982 - _3049;
    _3053 = _2983 - _3050;
    _3054 = _2984 - _3051;
    _3064 = sin(_3042);
    _3065 = cos(_3042);
    _3079 = -0.0f - (_3014 * _3018);
    _3082 = (_3017 * _3014) - (_3019 * _3013);
    _3083 = _3018 * _3013;
    _3085 = rsqrt(dot(float3(_3079, _3082, _3083), float3(_3079, _3082, _3083)));  // [sem: invLength]
    _3086 = _3085 * _3079;
    _3087 = _3085 * _3082;
    _3088 = _3085 * _3083;
    _3091 = _3041 * ((((float)((uint)((uint)(_2992 & 65535)))) * 9.5875264e-05f) + -3.1415927f);
    _3092 = dot(float3(_3086, _3087, _3088), float3(_3043, _3022, _3044));
    _3096 = (_3086 * _3092) + _222;
    _3097 = (_3087 * _3092) + _218;
    _3098 = (_3088 * _3092) + _224;
    _3099 = _2982 - _3096;
    _3100 = _2983 - _3097;
    _3101 = _2984 - _3098;
    _3111 = sin(_3091);
    _3112 = cos(_3091);
    _3132 = (((_3052 * _3065) + _3049) + (((_3053 * _3038) - (_3054 * _3037)) * _3064));
    _3133 = (((_3053 * _3065) + _3050) + (((_3054 * _3036) - (_3052 * _3038)) * _3064));
    _3134 = (((_3054 * _3065) + _3051) + (((_3052 * _3037) - (_3053 * _3036)) * _3064));
    _3135 = ((((_2985 - _2982) + _3096) + (_3099 * _3112)) + (((_3100 * _3088) - (_3101 * _3087)) * _3111));
    _3136 = ((((_2986 - _2983) + _3097) + (_3100 * _3112)) + (((_3101 * _3086) - (_3099 * _3088)) * _3111));
    _3137 = ((((_2987 - _2984) + _3098) + (_3101 * _3112)) + (((_3099 * _3087) - (_3100 * _3086)) * _3111));
  } else {
    _3132 = _2982;
    _3133 = _2983;
    _3134 = _2984;
    _3135 = _2985;
    _3136 = _2986;
    _3137 = _2987;
  }
  _3211 = rsqrt(dot(float3(_1862, _1865, _1868), float3(_1862, _1865, _1868)));  // [sem: invLength]
  if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
    if (sqrt(((_3133 * _3133) + (_3132 * _3132)) + (_3134 * _3134)) < 4.0f) {
      __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _3245);
      if ((uint)_3245 < (uint)1024) {
        TreeSurfacePositionData __struct_store_0;
        __struct_store_0._worldPos = float4((_viewPos.x + _3132), (_viewPos.y + _3133), (_viewPos.z + _3134), 1.0f);
        __struct_store_0._worldPosPrev = float4((_viewPosPrev.x + _3135), (_viewPosPrev.y + _3136), (_viewPosPrev.z + _3137), 1.0f);
        __3__39__0__1__g_treeSurfacePositionsBufferUAV[_3245] = __struct_store_0;
      }
    }
  }
  if ((_156 & 8) == 0) {
    _3267 = asint(_143);
    _3276 = (((float)((int)((int)(_3267) >> 16))) * 1000.0f);
    _3277 = (((float)((int)((int)((int)((uint)((uint)(_3267)) << 16)) >> 16))) * 1000.0f);
  } else {
    _3276 = 0.0f;
    _3277 = 0.0f;
  }
  _3278 = _3276 + _152;
  _3279 = _3277 + _154;
  if (_treeParams.w > 0.5f) {
    _3284 = _3278 * 0.0009765625f;
    _3285 = _3279 * 0.0009765625f;
    _3291 = (0.5f / _regionLayerResolution) + 20.0f;
    _3301 = asint(__3__35__0__0__TerrainLayerTextureConstBuffer_raw_uint[((uint)((uint)((uint)((uint)((int)min((uint)(((int)((uint)(_3291 + floor(_3285))))), (uint)(39)))) << 1) + (uint)((uint)((uint)((int)min((uint)(((int)((uint)(_3291 + floor(_3284))))), (uint)(39)))) * (uint)(80))))]);
    if (_3301.z == 0) {
      __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_globalRegionMapSRVIndex < (uint)65000), _globalRegionMapSRVIndex, 0))) + (uint)(0))))].GetDimensions(_3334.x, _3334.y);
      _3340 = (((float)((int)(_globalRegionMapOnePixelMeter))) * 0.5f) * ((float)((int)((int)((float)((int)((int)(_3334.x)))))));
      _3359 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_globalRegionMapSRVIndex < (uint)65000), _globalRegionMapSRVIndex, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticPointClamp, float2(saturate(((_3278 / _3340) * 0.5f) + 0.5f), saturate(((_3279 / _3340) * 0.5f) + 0.5f)), 0.0f))).x);
    } else {
      _3359 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_3301.z < (uint)65000), _3301.z, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((floor(frac(_3284) * _regionLayerResolution) + 0.5f) / _regionLayerResolution), (1.0f - ((floor(frac(_3285) * _regionLayerResolution) + 0.5f) / _regionLayerResolution))), 0.0f))).x);
    }
    _3365 = __3__37__0__0___terrainHeightFieldRegionInfo[((int)((uint)((_3359 * 255.0f) + 0.5f)))]._applyTerrainRulesOnObjects;
    if (!((_3365 & 2) == 0)) {
      __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_globalColorMapSRVIndex < (uint)65000), _globalColorMapSRVIndex, 0))) + (uint)(0))))].GetDimensions(_3379.x, _3379.y);
      _3385 = (((float)((int)(_globalTextureOnePixelMeter))) * 0.5f) * ((float)((int)((int)((float)((int)((int)(_3379.x)))))));
      _3403 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_globalColorMapSRVIndex < (uint)65000), _globalColorMapSRVIndex, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(saturate(((_3278 / _3385) * 0.5f) + 0.5f), (1.0f - saturate(((_3279 / _3385) * 0.5f) + 0.5f))), 0.0f);
      _3408 = _3403.x;
      _3409 = _3403.y;
      _3410 = _3403.z;
      _3411 = 1.0f;
    } else {
      _3408 = 1.0f;
      _3409 = 1.0f;
      _3410 = 1.0f;
      _3411 = 0.0f;
    }
  } else {
    _3408 = 1.0f;
    _3409 = 1.0f;
    _3410 = 1.0f;
    _3411 = 0.0f;
  }
  SV_Position.x = (mad((_viewProjRelative[0].z), _3134, mad((_viewProjRelative[0].y), _3133, ((_viewProjRelative[0].x) * _3132))) + (_viewProjRelative[0].w));
  SV_Position.y = (mad((_viewProjRelative[1].z), _3134, mad((_viewProjRelative[1].y), _3133, ((_viewProjRelative[1].x) * _3132))) + (_viewProjRelative[1].w));
  SV_Position.z = (mad((_viewProjRelative[2].z), _3134, mad((_viewProjRelative[2].y), _3133, ((_viewProjRelative[2].x) * _3132))) + (_viewProjRelative[2].w));
  SV_Position.w = (mad((_viewProjRelative[3].z), _3134, mad((_viewProjRelative[3].y), _3133, ((_viewProjRelative[3].x) * _3132))) + (_viewProjRelative[3].w));
  TEXCOORD.x = float(_85);
  TEXCOORD.y = float(_86);
  TEXCOORD.z = _278;
  TEXCOORD.w = 0.0f;
  TEXCOORD_1.x = (mad((_viewProjRelativePrev[0].z), _3137, mad((_viewProjRelativePrev[0].y), _3136, ((_viewProjRelativePrev[0].x) * _3135))) + (_viewProjRelativePrev[0].w));
  TEXCOORD_1.y = (mad((_viewProjRelativePrev[1].z), _3137, mad((_viewProjRelativePrev[1].y), _3136, ((_viewProjRelativePrev[1].x) * _3135))) + (_viewProjRelativePrev[1].w));
  TEXCOORD_1.z = (mad((_viewProjRelativePrev[2].z), _3137, mad((_viewProjRelativePrev[2].y), _3136, ((_viewProjRelativePrev[2].x) * _3135))) + (_viewProjRelativePrev[2].w));
  TEXCOORD_1.w = (mad((_viewProjRelativePrev[3].z), _3137, mad((_viewProjRelativePrev[3].y), _3136, ((_viewProjRelativePrev[3].x) * _3135))) + (_viewProjRelativePrev[3].w));
  NORMAL.x = (half)(half(_3211 * _1862));
  NORMAL.y = (half)(half(_3211 * _1865));
  NORMAL.z = (half)(half(_3211 * _1868));
  NORMAL.w = (half)(half((((float)((uint16_t)((int16_t)(_81 & 255)))) * 0.003921569f) * min(2.0f, _155)));
  TEXCOORD_2.x = ((uint)((int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round((float)((uint)((uint)(((uint)((uint)(_156)) >> 8) & 255))))))))))) << 24)) | (int)(_drawIndex & 16777215)));
  TEXCOORD_2.y = ((uint)((int)((int)((int)(((int)((uint)((uint)(saturate(_3409) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(_3408) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(_3410) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(_3411) * 255.0f)) << 24))));
  SV_ClipDistance = _422;
  SV_ShadingRate = (uint)(select((_variableRateShadingParams.x > 0.0f), 5, 0));
  OutputSignature output_signature = { SV_Position, TEXCOORD, TEXCOORD_1, NORMAL, TEXCOORD_2, SV_ClipDistance, SV_ShadingRate };
  return output_signature;
}
