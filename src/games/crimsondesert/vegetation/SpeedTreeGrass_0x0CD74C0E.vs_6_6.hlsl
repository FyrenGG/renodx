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

struct MassPlacementInstanceData {
  row_major float4x4 _transform;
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

struct SceneCaptureTransform {
  column_major float4x4 _captureMatrix;
  column_major float4x4 _captureMatrixInv;
  column_major float4x4 _captureMatrixTexScale;
  column_major float4x4 _captureMatrixInvTexScale;
  column_major float4x4 _captureMatrixRelative;
  column_major float4x4 _captureMatrixRelativePrev;
  column_major float4x4 _captureMatrixRelativeTexScale;
  column_major float4x4 _captureMatrixRelativeInvTexScale;
  float4 _captureMatrixRelativePosition;
  float4 _captureMatrixRelativePositionPrev;
  float4 _captureFrustumPlanes[6];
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


StructuredBuffer<IndirectDrawParameters> __3__37__0__0__g_indirectDrawParametersBuffer : register(t30, space37);

Texture2D<float4> __3__36__0__0__g_textureTrailInteraction : register(t78, space36);

Texture2D<float4> __3__36__0__0__g_textureTrailInteractionPrev : register(t57, space36);

Texture2D<float2> __3__36__0__0__g_textureTrailHeight : register(t56, space36);

Texture3D<float4> __3__36__0__0__g_windFluidInteractionVelocityHistory : register(t136, space36);

Texture3D<float4> __3__36__0__0__g_windFluidInteractionVelocityHistoryPrev : register(t137, space36);

Texture2D<float> __3__36__0__0__g_topDownTerrainDepth : register(t79, space36);

Texture2D<uint4> __3__36__0__0__g_topDownTerrainNormal : register(t80, space36);

Texture2D<float> __3__36__0__0__g_topDownTerrainObjectDepth : register(t81, space36);

Texture2D<uint4> __3__36__0__0__g_topDownTerrainObjectNormal : register(t82, space36);

Texture2D<float> __3__36__0__0__g_topDownClippingSpace : register(t83, space36);

StructuredBuffer<SpeedTreeDataForBuffer> __3__37__0__0__g_treeWindDataBuffer : register(t18, space37);

StructuredBuffer<MassPlacementInstanceData> __3__37__0__0__g_massPlacementInstanceBuffer : register(t0, space37);

StructuredBuffer<StaticMeshData> __3__37__0__0__g_staticMeshData : register(t19, space37);

StructuredBuffer<VertexDataTree> __0__103__0__0__g_bindlessVertexBuffersTree[] : register(t0, space103);

RWByteAddressBuffer __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV : register(u6, space39);

RWStructuredBuffer<TreeSurfacePositionData> __3__39__0__1__g_treeSurfacePositionsBufferUAV : register(u16, space39);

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

cbuffer __3__35__0__0__TopDownCaptureConstantBuffer : register(b25, space35) {
  SceneCaptureTransform _sceneCaptureTopDown[2] : packoffset(c000.x);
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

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
  int _36;
  int16_t _39;
  int16_t _41;
  int _43;
  int _44;
  float _47;
  float _48;
  float _49;
  float _51;
  float _52;
  float _53;
  int _55;
  uint _60;
  int16_t _68;
  int16_t _69;
  int16_t _70;
  int16_t _71;
  int _73;
  half _75;
  half _76;
  half _77;
  half _78;
  half _80;
  half _81;
  half _82;
  half _83;
  half _85;
  half _86;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  int _112;
  int _115;
  float _118;
  float _120;
  float _122;
  float _124;
  float _126;
  float _128;
  float _130;
  float _132;
  float _134;
  float _136;
  float _138;
  float _140;
  int _141;
  int _142;
  float _149;
  float _151;
  float _152;
  float _153;
  float _158;
  float _159;
  float _160;
  float _184;
  float _324;
  float _495;
  float _496;
  float _497;
  float _498;
  float _546;
  float _547;
  float _548;
  float _549;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  float _592;
  float _593;
  float _594;
  float _725;
  float _726;
  float _727;
  float _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1124;
  float _1125;
  float _1534;
  float _1535;
  float _1536;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1553;
  float _1554;
  float _1555;
  float _1556;
  float _1557;
  float _1768;
  float _1769;
  float _1790;
  int _1913;
  int _1946;
  int _1949;
  float _2065;
  float _2066;
  float _2067;
  int _2112;
  int _2145;
  int _2148;
  float _2264;
  float _2265;
  float _2266;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  int _2372;
  int _2406;
  float _2575;
  float _2576;
  float _2577;
  int _2632;
  int _2666;
  float _2835;
  float _2836;
  float _2837;
  float _2845;
  float _2846;
  float _2847;
  float _2848;
  float _2849;
  float _2850;
  float _2972;
  float _2973;
  float _2974;
  float _2975;
  float _2976;
  half _2977;
  half _2978;
  half _2979;
  half _2980;
  int _2981;
  float _2982;
  int _2983;
  float _2984;
  float _2985;
  float _2986;
  float _2987;
  float _173;
  float _185;
  float _186;
  float _187;
  float _199;
  float _200;
  float _201;
  float _206;
  float _209;
  float _212;
  float _214;
  float _216;
  float _218;
  float _220;
  float _224;
  float _226;
  float _248;
  float _249;
  float _250;
  float _266;
  float _270;
  uint2 _272;
  float _290;
  float _320;
  float _330;
  float _336;
  int _340;
  float _349;
  float _350;
  float _351;
  float _352;
  float _354;
  float _355;
  float _356;
  float _358;
  float _359;
  float _360;
  float _361;
  float _363;
  float _364;
  float _365;
  float _367;
  float _368;
  float _370;
  float _371;
  float _372;
  float _374;
  float _375;
  float _376;
  float _377;
  float _379;
  float _380;
  float _381;
  float _382;
  float _384;
  float _385;
  float _387;
  float _388;
  float _389;
  float _391;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _400;
  float _401;
  float _402;
  float _403;
  float _405;
  float _406;
  float _407;
  float _409;
  float _410;
  float _412;
  float _413;
  float _414;
  float _416;
  float _417;
  float _418;
  float _419;
  float _421;
  float _422;
  float _423;
  float _424;
  float _426;
  float _427;
  float _429;
  float _430;
  float _431;
  float _446;
  float _447;
  float _448;
  float _456;
  float _460;
  float _461;
  float _462;
  float4 _477;
  float _482;
  float _488;
  float _511;
  float _512;
  float _513;
  float4 _528;
  float _533;
  float _539;
  float _550;
  float _557;
  float _558;
  float _559;
  float _561;
  float _568;
  float _575;
  float _576;
  float _577;
  float _579;
  float _597;
  float _600;
  float _603;
  float _605;
  float _606;
  float _607;
  float _608;
  float _620;
  float _622;
  float _630;
  float _631;
  float _643;
  float _646;
  float _653;
  float _658;
  float _659;
  float _660;
  float _661;
  float _662;
  float _664;
  float _665;
  float _666;
  float _667;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  float _678;
  float _681;
  float _684;
  float _687;
  float _690;
  float _691;
  float _692;
  float _693;
  float _694;
  float _697;
  float _698;
  float _700;
  float _701;
  float _702;
  float _708;
  float _709;
  float _739;
  float _740;
  float _741;
  float _744;
  float _745;
  float _746;
  float _760;
  float _761;
  float _762;
  float _779;
  bool _780;
  float _782;
  float _783;
  float _786;
  float _799;
  float _800;
  float _801;
  float _803;
  float _805;
  bool _808;
  float _817;
  float _826;
  float _842;
  float _843;
  float _844;
  float _849;
  float _877;
  float _878;
  float _879;
  float _881;
  float _882;
  float _883;
  float _884;
  float _886;
  float _896;
  float _897;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _921;
  float _923;
  float _924;
  float _925;
  float _926;
  float _927;
  float _928;
  float _931;
  float _937;
  float _940;
  float _941;
  float _953;
  float _965;
  float _966;
  float _977;
  float _994;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1015;
  float _1018;
  float _1021;
  float _1024;
  float _1025;
  float _1026;
  float _1027;
  float _1040;
  float _1041;
  float _1042;
  float _1044;
  float _1078;
  float _1079;
  float _1080;
  float _1082;
  float _1101;
  float _1102;
  float _1103;
  float _1106;
  float _1139;
  float _1142;
  float _1145;
  float _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1170;
  float _1171;
  float _1183;
  float _1186;
  float _1193;
  float _1198;
  float _1204;
  float _1205;
  float _1219;
  float _1220;
  float _1221;
  float _1238;
  bool _1239;
  float _1241;
  float _1242;
  float _1245;
  float _1257;
  float _1269;
  float _1278;
  float _1294;
  float _1295;
  float _1296;
  float _1301;
  float _1329;
  float _1330;
  float _1331;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1338;
  float _1348;
  float _1349;
  float _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1364;
  float _1373;
  float _1375;
  float _1376;
  float _1377;
  float _1378;
  float _1379;
  float _1380;
  float _1383;
  float _1389;
  float _1392;
  float _1393;
  float _1405;
  float _1417;
  float _1418;
  float _1429;
  float _1446;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1467;
  float _1470;
  float _1473;
  float _1476;
  float _1477;
  float _1478;
  float _1479;
  float _1492;
  float _1493;
  float _1494;
  float _1496;
  float _1515;
  float _1516;
  float _1517;
  float _1520;
  float _1560;
  float _1563;
  float _1566;
  float _1570;
  float _1571;
  float _1572;
  float _1578;
  float _1585;
  float _1586;
  float _1587;
  float _1590;
  float _1593;
  float _1596;
  float _1605;
  float _1608;
  float _1611;
  float _1615;
  float _1616;
  float _1617;
  bool _1618;
  float _1623;
  float _1626;
  float _1638;
  float _1641;
  uint2 _1645;
  float _1652;
  float _1653;
  float _1690;
  uint2 _1708;
  float _1715;
  float _1716;
  float _1753;
  int _1774;
  float _1805;
  float _1806;
  float _1807;
  float _1809;
  float _1810;
  float _1811;
  float _1812;
  float _1815;
  float _1818;
  float _1821;
  float _1823;
  float _1824;
  float _1825;
  float _1826;
  float _1833;
  int _1840;
  float _1850;
  float _1851;
  float _1852;
  float _1868;
  float _1872;
  bool _1874;
  float2 _1881;
  float _1959;
  float _1960;
  float _1961;
  float _1977;
  float _1981;
  float4 _1990;
  float _1996;
  float _1997;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2006;
  float _2011;
  float _2014;
  float _2015;
  float _2017;
  float _2018;
  float _2019;
  float _2020;
  float _2022;
  float _2028;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2036;
  float _2037;
  float _2047;
  float _2048;
  float2 _2080;
  float _2158;
  float _2159;
  float _2160;
  float _2176;
  float _2180;
  float4 _2189;
  float _2195;
  float _2196;
  float _2198;
  float _2199;
  float _2200;
  float _2201;
  float _2205;
  float _2210;
  float _2213;
  float _2214;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2221;
  float _2227;
  float _2231;
  float _2232;
  float _2233;
  float _2234;
  float _2235;
  float _2236;
  float _2246;
  float _2247;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2297;
  float _2298;
  float _2299;
  float _2315;
  float _2319;
  uint2 _2321;
  bool _2323;
  float2 _2339;
  float _2416;
  float _2417;
  float _2418;
  float _2434;
  float _2438;
  float4 _2447;
  float _2453;
  float _2454;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  float _2472;
  float _2478;
  float _2483;
  float _2486;
  float _2487;
  float _2489;
  float _2490;
  float _2491;
  float _2492;
  float _2497;
  float _2500;
  float _2504;
  float _2505;
  float _2506;
  float _2507;
  float _2508;
  float _2509;
  float _2519;
  float _2520;
  float _2530;
  float _2533;
  float _2542;
  float _2543;
  float _2544;
  float _2552;
  float _2553;
  float _2557;
  float2 _2599;
  float _2676;
  float _2677;
  float _2678;
  float _2694;
  float _2698;
  float4 _2707;
  float _2713;
  float _2714;
  float _2716;
  float _2717;
  float _2718;
  float _2719;
  float _2732;
  float _2738;
  float _2743;
  float _2746;
  float _2747;
  float _2749;
  float _2750;
  float _2751;
  float _2752;
  float _2757;
  float _2760;
  float _2764;
  float _2765;
  float _2766;
  float _2767;
  float _2768;
  float _2769;
  float _2779;
  float _2780;
  float _2790;
  float _2793;
  float _2802;
  float _2803;
  float _2804;
  float _2812;
  float _2813;
  float _2817;
  float _2874;
  float _2878;
  float _2882;
  float _2886;
  float _2910;
  float _2914;
  float _2918;
  float _2922;
  float _2924;
  half _2928;
  half _2929;
  half _2930;
  half _2933;
  int _2934;
  int _2938;
  int _2953;
  _36 = WaveReadLaneFirst(_drawIndex);
  _39 = __3__37__0__0__g_indirectDrawParametersBuffer[_36]._vertexBufferViewIndex;
  _41 = __3__37__0__0__g_indirectDrawParametersBuffer[_36]._staticMeshDataIndex;
  _43 = __3__37__0__0__g_indirectDrawParametersBuffer[_36]._baseVertexLocation;
  _44 = (int)(min16uint)(_41);
  _47 = __3__37__0__0__g_staticMeshData[_44]._aabbMin.x;
  _48 = __3__37__0__0__g_staticMeshData[_44]._aabbMin.y;
  _49 = __3__37__0__0__g_staticMeshData[_44]._aabbMin.z;
  _51 = __3__37__0__0__g_staticMeshData[_44]._aabbMax.x;
  _52 = __3__37__0__0__g_staticMeshData[_44]._aabbMax.y;
  _53 = __3__37__0__0__g_staticMeshData[_44]._aabbMax.z;
  _55 = __3__37__0__0__g_staticMeshData[_44]._flag;
  _60 = (uint)((uint)(_43)) + (uint)((uint)(SV_VertexID));
  _68 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._position.x;
  _69 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._position.y;
  _70 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._position.z;
  _71 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._position.w;
  _73 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._normal;
  _75 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._diffuseTex.x;
  _76 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._diffuseTex.y;
  _77 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._diffuseTex.z;
  _78 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._diffuseTex.w;
  _80 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windNonBranch.x;
  _81 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windNonBranch.y;
  _82 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windNonBranch.z;
  _83 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windNonBranch.w;
  _85 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windBranch.x;
  _86 = __0__103__0__0__g_bindlessVertexBuffersTree[((int)((uint)((uint)(select(((uint16_t)_39 < (uint16_t)50000u), ((int)(min16uint)(_39)), 0))) + (uint)(0)))][_60]._windBranch.y;
  _102 = float(_77);
  _103 = float(_78);
  _104 = float(_80);
  _105 = float(_81);
  _106 = float(_82);
  _107 = float(_83);
  _108 = float(_85);
  _109 = float(_86);
  _112 = WaveReadLaneFirst(_drawIndex);
  _115 = __3__37__0__0__g_indirectDrawParametersBuffer[_112]._windParams;
  _118 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[0].x;
  _120 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[0].y;
  _122 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[0].z;
  _124 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[1].x;
  _126 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[1].y;
  _128 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[1].z;
  _130 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[2].x;
  _132 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[2].z;
  _134 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[3].x;
  _136 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[3].y;
  _138 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[3].z;
  _140 = __3__37__0__0__g_massPlacementInstanceBuffer[BLENDINDICES]._transform[3].w;
  _141 = asint(_132);
  _142 = (uint)((uint)(_141)) >> 30;
  _149 = -0.0f - _viewPos.y;
  _151 = _134 - _viewPos.x;
  _152 = _136 - _viewPos.y;
  _153 = _138 - _viewPos.z;
  _158 = _134 - _viewPosPrev.x;
  _159 = _136 - _viewPosPrev.y;
  _160 = _138 - _viewPosPrev.z;
  if (!(_scaleInTransition < 0.0f)) {
    _173 = min(max((sqrt(((_151 * _151) + (_152 * _152)) + (_153 * _153)) / _scaleInTransition), 0.0f), 1.1f);
    if (_173 < 1.0f) {
      _184 = (_173 * 1.1f);
    } else {
      if (_173 > 1.0f) {
        _184 = (1.1f - ((_173 + -1.0f) * 1.0000002f));
      } else {
        _184 = _173;
      }
    }
  } else {
    _184 = 1.0f;
  }
  _185 = _184 * ((((_51 - _47) * 1.5259022e-05f) * ((float)((uint16_t)(_68)))) + _47);
  _186 = _184 * ((((_53 - _49) * 1.5259022e-05f) * ((float)((uint16_t)(_69)))) + _49);
  _187 = _184 * ((((_52 - _48) * 1.5259022e-05f) * ((float)((uint16_t)(_70)))) + _48);
  _199 = (((float)((uint)((uint)(_73 & 255)))) * 0.00784312f) + -1.0f;
  _200 = (((float)((uint)((uint)(((uint)((uint)(_73)) >> 16) & 255)))) * 0.00784312f) + -1.0f;
  _201 = (((float)((uint)((uint)(((uint)((uint)(_73)) >> 8) & 255)))) * 0.00784312f) + -1.0f;
  _206 = (_126 * _122) - (_128 * _120);
  _209 = (_128 * _118) - (_124 * _122);
  _212 = (_124 * _120) - (_126 * _118);
  _214 = rsqrt(dot(float3(_206, _209, _212), float3(_206, _209, _212)));  // [sem: invLength]
  _216 = -0.0f - (_206 * _214);
  _218 = -0.0f - (_209 * _214);
  _220 = -0.0f - (_212 * _214);
  _224 = max((f16tof32(((uint)((uint)((uint)(_115)) >> 16))) * _140), 0.01f);
  _226 = saturate(1.0f / _224);  // [sem: expr_sat]
  if ((int)_55 > (int)-1) {
    _248 = ((mad(_216, _103, mad(_124, _107, (_118 * _102))) * _140) + _134) - _clippingSpaceMatrixRelativePosition.x;
    _249 = ((mad(_218, _103, mad(_126, _107, (_120 * _102))) * _140) + _136) - _clippingSpaceMatrixRelativePosition.y;
    _250 = ((mad(_220, _103, mad(_128, _107, (_122 * _102))) * _140) + _138) - _clippingSpaceMatrixRelativePosition.z;
    _266 = mad((_clippingSpaceMatrixRelativeTexScale[0].z), _250, mad((_clippingSpaceMatrixRelativeTexScale[0].y), _249, ((_clippingSpaceMatrixRelativeTexScale[0].x) * _248))) + (_clippingSpaceMatrixRelativeTexScale[0].w);
    _270 = mad((_clippingSpaceMatrixRelativeTexScale[1].z), _250, mad((_clippingSpaceMatrixRelativeTexScale[1].y), _249, ((_clippingSpaceMatrixRelativeTexScale[1].x) * _248))) + (_clippingSpaceMatrixRelativeTexScale[1].w);
    __3__36__0__0__g_topDownClippingSpace.GetDimensions(_272.x, _272.y);
    if (saturate(_266) == _266) {
      if (((saturate(_270) == _270) && (_266 > (1.0f / ((float)((int)((int)(_272.x))))))) && (_270 > (1.0f / ((float)((int)((int)(_272.y))))))) {
        // [sem: _3__36__0__0__g_topDownClippingSpace_sampleLod]
        _290 = __3__36__0__0__g_topDownClippingSpace.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_266, _270), 0.0f);
        if (_290.x > 0.0f) {
          _320 = (max(((_clippingSpaceMatrixRelativePosition.y - _136) + ((mad((_clippingSpaceMatrixRelativeInvTexScale[1].z), _290.x, mad((_clippingSpaceMatrixRelativeInvTexScale[1].y), _270, ((_clippingSpaceMatrixRelativeInvTexScale[1].x) * _266))) + (_clippingSpaceMatrixRelativeInvTexScale[1].w)) / (mad((_clippingSpaceMatrixRelativeInvTexScale[3].z), _290.x, mad((_clippingSpaceMatrixRelativeInvTexScale[3].y), _270, ((_clippingSpaceMatrixRelativeInvTexScale[3].x) * _266))) + (_clippingSpaceMatrixRelativeInvTexScale[3].w)))), 0.0f) - (_187 * _140)) + 0.35f;
          _324 = select((_320 < -5.0f), 1.0f, _320);
        } else {
          _324 = 1.0f;
        }
      } else {
        _324 = 1.0f;
      }
    } else {
      _324 = 1.0f;
    }
  } else {
    _324 = 1.0f;
  }
  _330 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_151, _152, _153));
  _336 = 1.0f - saturate(((_226 * 12.0f) + -15.0f) + (_330 * 0.0625f));
  if (_330 < (256.0f - (_226 * 192.0f))) {
    _340 = ((uint)((uint)(_115)) >> 4) & 4095;
    if ((_340 != 4095) && (_treeParams.x > 0.0f)) {
      _349 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windVector.x;
      _350 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windVector.y;
      _351 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windVector.z;
      _352 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windVector.w;
      _354 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobal.x;
      _355 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobal.z;
      _356 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobal.w;
      _358 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobalData0.x;
      _359 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobalData0.y;
      _360 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobalData0.z;
      _361 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windGlobalData0.w;
      _363 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windBranchAndTwitch.x;
      _364 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windBranchAndTwitch.z;
      _365 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windBranchAndTwitch.w;
      _367 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windBranchData0.x;
      _368 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windBranchData0.y;
      _370 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data0.x;
      _371 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data0.z;
      _372 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data0.w;
      _374 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data1.x;
      _375 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data1.y;
      _376 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data1.z;
      _377 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data1.w;
      _379 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data2.x;
      _380 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data2.y;
      _381 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data2.z;
      _382 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data2.w;
      _384 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data3.x;
      _385 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data3.y;
      _387 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data4.x;
      _388 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data4.y;
      _389 = __3__37__0__0__g_treeWindDataBuffer[_340]._curr._windLeaf1Data4.z;
      _391 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windVector.x;
      _392 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windVector.y;
      _393 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windVector.z;
      _394 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windVector.w;
      _396 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobal.x;
      _397 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobal.z;
      _398 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobal.w;
      _400 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobalData0.x;
      _401 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobalData0.y;
      _402 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobalData0.z;
      _403 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windGlobalData0.w;
      _405 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windBranchAndTwitch.x;
      _406 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windBranchAndTwitch.z;
      _407 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windBranchAndTwitch.w;
      _409 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windBranchData0.x;
      _410 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windBranchData0.y;
      _412 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data0.x;
      _413 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data0.z;
      _414 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data0.w;
      _416 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data1.x;
      _417 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data1.y;
      _418 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data1.z;
      _419 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data1.w;
      _421 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data2.x;
      _422 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data2.y;
      _423 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data2.z;
      _424 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data2.w;
      _426 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data3.x;
      _427 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data3.y;
      _429 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data4.x;
      _430 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data4.y;
      _431 = __3__37__0__0__g_treeWindDataBuffer[_340]._prev._windLeaf1Data4.z;
      if (_330 < 64.0f) {
        _446 = (floor(_windFluidVolumeParams.z * _viewPos.x) + 0.5f) * _windFluidVolumeParams.y;
        _447 = (floor(_windFluidVolumeParams.z * _viewPos.y) + 0.5f) * _windFluidVolumeParams.y;
        _448 = (floor(_windFluidVolumeParams.z * _viewPos.z) + 0.5f) * _windFluidVolumeParams.y;
        _456 = _windFluidVolumeParams.x * 0.5f;
        _460 = (((_134 - _446) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        _461 = (((_136 - _447) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        _462 = (((_138 - _448) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        if (!(((_460 < 0.0f) || (_461 < 0.0f)) || (_462 < 0.0f))) {
          if (!(((_460 > 1.0f) || (_461 > 1.0f)) || (_462 > 1.0f))) {
            // [sem: _3__36__0__0__g_windFluidInteractionVelocityHistory_sampleLod]
            _477 = __3__36__0__0__g_windFluidInteractionVelocityHistory.SampleLevel(__0__95__0__0__g_samplerAnisotropicWrap, float3(_460, _461, _462), 0.0f);
            _482 = rsqrt(dot(float3(_477.x, _477.y, _477.z), float3(_477.x, _477.y, _477.z)));  // [sem: invLength]
            _488 = sqrt(((_477.x * _477.x) + (_477.y * _477.y)) + (_477.z * _477.z));
            if (!(_488 < 0.001f)) {
              _495 = (_482 * _477.x);
              _496 = (_482 * _477.y);
              _497 = (_482 * _477.z);
              _498 = _488;
            } else {
              _495 = 0.0f;
              _496 = 0.0f;
              _497 = 0.0f;
              _498 = 0.0f;
            }
          } else {
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          }
        } else {
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        }
        _511 = ((((_158 + _viewPos.x) - _446) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        _512 = ((((_159 + _viewPos.y) - _447) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        _513 = ((((_160 + _viewPos.z) - _448) * _windFluidVolumeParams.z) + _456) / _windFluidVolumeParams.x;
        if (!(((_511 < 0.0f) || (_512 < 0.0f)) || (_513 < 0.0f))) {
          if (!(((_511 > 1.0f) || (_512 > 1.0f)) || (_513 > 1.0f))) {
            // [sem: _3__36__0__0__g_windFluidInteractionVelocityHistoryPrev_sampleLod]
            _528 = __3__36__0__0__g_windFluidInteractionVelocityHistoryPrev.SampleLevel(__0__95__0__0__g_samplerAnisotropicWrap, float3(_511, _512, _513), 0.0f);
            _533 = rsqrt(dot(float3(_528.x, _528.y, _528.z), float3(_528.x, _528.y, _528.z)));  // [sem: invLength]
            _539 = sqrt(((_528.x * _528.x) + (_528.y * _528.y)) + (_528.z * _528.z));
            if (!(_539 < 0.001f)) {
              _546 = (_533 * _528.x);
              _547 = (_533 * _528.y);
              _548 = (_533 * _528.z);
              _549 = _539;
            } else {
              _546 = 0.0f;
              _547 = 0.0f;
              _548 = 0.0f;
              _549 = 0.0f;
            }
          } else {
            _546 = 0.0f;
            _547 = 0.0f;
            _548 = 0.0f;
            _549 = 0.0f;
          }
        } else {
          _546 = 0.0f;
          _547 = 0.0f;
          _548 = 0.0f;
          _549 = 0.0f;
        }
        _550 = saturate(_498);  // [sem: _498_sat]
        _557 = (_550 * (_495 - _349)) + _349;
        _558 = (_550 * (_496 - _350)) + _350;
        _559 = (_550 * (_497 - _351)) + _351;
        _561 = rsqrt(dot(float3(_557, _558, _559), float3(_557, _558, _559)));  // [sem: invLength]
        _568 = saturate(_549);  // [sem: _549_sat]
        _575 = (_568 * (_546 - _391)) + _391;
        _576 = (_568 * (_547 - _392)) + _392;
        _577 = (_568 * (_548 - _393)) + _393;
        _579 = rsqrt(dot(float3(_575, _576, _577), float3(_575, _576, _577)));  // [sem: invLength]
        _587 = (_575 * _579);
        _588 = (_576 * _579);
        _589 = (_577 * _579);
        _590 = ((_568 * (1.0f - _394)) + _394);
        _591 = (_557 * _561);
        _592 = (_558 * _561);
        _593 = (_559 * _561);
        _594 = ((_550 * (1.0f - _352)) + _352);
      } else {
        _587 = _391;
        _588 = _392;
        _589 = _393;
        _590 = _394;
        _591 = _349;
        _592 = _350;
        _593 = _351;
        _594 = _352;
      }
      _597 = mad(_122, _593, mad(_120, _592, (_591 * _118)));
      _600 = mad(_128, _593, mad(_126, _592, (_591 * _124)));
      _603 = mad(_220, _593, mad(_218, _592, (_591 * _216)));
      _605 = rsqrt(dot(float3(_597, _600, _603), float3(_597, _600, _603)));  // [sem: invLength]
      _606 = _605 * _597;
      _607 = _605 * _600;
      _608 = _605 * _603;
      _620 = _134 + 0.5f;
      _622 = _136 + 0.5f;
      _630 = abs((frac(_354 + _620) * 2.0f) + -1.0f);
      _631 = abs((frac((_354 * 0.8f) + _622) * 2.0f) + -1.0f);
      _643 = (((_631 * _631) * (3.0f - (_631 * 2.0f))) + -0.5f) * 2.0f;
      _646 = saturate(_594);  // [sem: _594_sat]
      _653 = (_646 * (_361 - _360)) + _360;
      _658 = (exp2(log2(saturate((_355 * 100.0f) * max((_187 - (0.0025f / _355)), 0.0f))) * _356) * 0.01f) * ((((_643 * _643) + ((((_630 * _630) * (3.0f - (_630 * 2.0f))) + -0.5f) * 2.0f)) * ((_646 * (_359 - _358)) + _358)) + select((!(_355 == 0.0f)), (_653 / _355), _653));
      _659 = _658 * _606;
      _660 = _658 * _608;
      _661 = _659 + _185;
      _662 = _660 + _186;
      _664 = rsqrt(dot(float3(_185, _187, _186), float3(_185, _187, _186)));  // [sem: invLength]
      _665 = _664 * _185;
      _666 = _664 * _187;
      _667 = _664 * _186;
      _669 = rsqrt(dot(float3(_661, _187, _662), float3(_661, _187, _662)));  // [sem: invLength]
      _670 = _661 * _669;
      _671 = _669 * _187;
      _672 = _662 * _669;
      _673 = dot(float3(_670, _671, _672), float3(_665, _666, _667));
      _678 = ((-0.87266463f - ((_673 * _673) * 0.6981317f)) * _673) + 1.5707964f;
      if (_678 > 0.01f) {
        _681 = _678 * 3.0f;
        _684 = (_671 * _667) - (_672 * _666);
        _687 = (_672 * _665) - (_670 * _667);
        _690 = (_670 * _666) - (_671 * _665);
        _691 = sin(_681);
        _692 = cos(_681);
        _693 = 1.0f - _692;
        _694 = _693 * _684;
        _697 = _694 * _687;
        _698 = _691 * _690;
        _700 = _693 * _690;
        _701 = _700 * _684;
        _702 = _691 * _687;
        _708 = _700 * _687;
        _709 = _691 * _684;
        _725 = mad(_201, (_701 - _702), mad(_200, (_697 + _698), ((_692 + (_694 * _684)) * _199)));
        _726 = mad(_201, (_708 + _709), mad(_200, (_692 + ((_687 * _687) * _693)), ((_697 - _698) * _199)));
        _727 = mad(_201, (_692 + (_700 * _690)), mad(_200, (_708 - _709), ((_701 + _702) * _199)));
      } else {
        _725 = _199;
        _726 = _200;
        _727 = _201;
      }
      _739 = (frac(_109 * 0.0625f) * 2.0f) + -1.0f;
      _740 = (frac(_109) * 2.0f) + -1.0f;
      _741 = (frac(_109 * 16.0f) * 2.0f) + -1.0f;
      _744 = _134 + _109;
      _745 = _363 + _744;
      _746 = _745 * _365;
      _760 = abs((frac(_745 + 0.5f) * 2.0f) + -1.0f);
      _761 = abs((frac(_746 + 0.5f) * 2.0f) + -1.0f);
      _762 = abs((frac((_746 * 0.5f) + 0.5f) * 2.0f) + -1.0f);
      _779 = ((((_761 * _761) * (3.0f - (_761 * 2.0f))) + -0.5f) * 4.0f) * (((_762 * _762) * (3.0f - (_762 * 2.0f))) + -0.5f);
      _780 = (_779 < 0.0f);
      _782 = select(_780, -1.0f, 1.0f);
      _783 = select(_780, (-0.0f - _779), _779);
      _786 = ((_782 - _779) * _783) + _779;
      _799 = rsqrt(dot(float3(_739, _740, _741), float3(_739, _740, _741))) * (_108 * 0.01f);  // [sem: invLength]
      _800 = _799 * _739;
      _801 = ((((1.0f - _594) * _364) * (lerp(_786, _782, _783))) + (((1.0f - _364) * 2.0f) * (((_760 * _760) * (3.0f - (_760 * 2.0f))) + -0.5f))) * max(((_646 * (_368 - _367)) + _367), 1.0f);
      _803 = _799 * _741;
      _805 = _799 * _740;
      _808 = ((_115 & 14) == 2);
      if (_808) {
        _817 = dot(float3(((_134 * 0.01f) + _102), ((_136 * 0.01f) + _107), ((_138 * 0.01f) + _103)), float3(10.0f, 10.0f, 10.0f));
        _826 = abs((frac((_370 + 0.5f) + dot(float3(_185, _187, _186), float3(10.0f, 10.0f, 10.0f))) * 2.0f) + -1.0f);
        _842 = (frac(_106 * 0.0625f) * 2.0f) + -1.0f;
        _843 = (frac(_106) * 2.0f) + -1.0f;
        _844 = (frac(_106 * 16.0f) * 2.0f) + -1.0f;
        _849 = (((((_594 * (_375 - _374)) + _374) * 2.0f) * (((_826 * _826) * (3.0f - (_826 * 2.0f))) + -0.5f)) * rsqrt(dot(float3(_842, _843, _844), float3(_842, _843, _844)))) * (_104 * 0.01f);
        _877 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
        _878 = (frac(_105) * 2.0f) + -1.0f;
        _879 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
        _881 = rsqrt(dot(float3(_877, _878, _879), float3(_877, _878, _879)));  // [sem: invLength]
        _882 = _881 * _877;
        _883 = _881 * _878;
        _884 = _879 * _881;
        _886 = _817 + 0.5f;
        _896 = abs((frac(_886 + _371) * 2.0f) + -1.0f);
        _897 = abs((frac(((_371 * 0.75f) + 0.5f) - _817) * 2.0f) + -1.0f);
        _908 = (((_896 * _896) * (3.0f - (_896 * 2.0f))) + -0.5f) * 2.0f;
        _909 = (((_897 * _897) * (3.0f - (_897 * 2.0f))) + -0.5f) * 2.0f;
        _910 = _185 - _102;
        _911 = _187 - _107;
        _912 = _186 - _103;
        _921 = _104 * 0.5f;
        _923 = (((_594 * (_380 - _379)) + _379) * _921) * ((_909 * _909) + _908);
        _924 = sin(_923);
        _925 = cos(_923);
        _926 = _924 * _882;
        _927 = _924 * _884;
        _928 = _924 * _883;
        _931 = (_884 * _608) - (_883 * _607);
        _937 = (_882 * _607) - (_884 * _606);
        _940 = min(max(dot(float3(_606, _607, _608), float3(_882, _884, _883)), -1.0f), 1.0f);
        _941 = _940 + ((_883 * _606) - (_882 * _608));
        _953 = _817 + (_372 * 0.01f);
        _965 = abs((frac(((_817 * _817) + 0.5f) + _953) * 2.0f) + -1.0f);
        _966 = abs((frac((_953 * 0.87f) + _886) * 2.0f) + -1.0f);
        _977 = (((_966 * _966) * (3.0f - (_966 * 2.0f))) + -0.5f) * 2.0f;
        _994 = ((((((-0.87266463f - ((_940 * _940) * 0.6981317f)) * _940) + 1.5707964f) * ((_594 * (_382 - _381)) + _381)) + ((_909 - (_908 * _908)) * ((_594 * (_377 - _376)) + _376))) + ((((_594 * (_385 - _384)) + _384) * 0.01f) * exp2(((_389 * 0.099999994f) * (1.0f / ((_594 * (_388 - _387)) + _387))) * log2(saturate((((_977 * _977) * ((((_965 * _965) * (3.0f - (_965 * 2.0f))) + -0.5f) * 2.0f)) + 1.0f) * 0.5f))))) * _921;
        _996 = cos(_994);
        _997 = sin(_994) * rsqrt(dot(float3(_931, _941, _937), float3(_931, _941, _937)));
        _998 = _997 * _931;
        _999 = _997 * _941;
        _1000 = _997 * _937;
        _1015 = (((_996 * _926) - (_999 * _928)) + (_1000 * _927)) + (_998 * _925);
        _1018 = (((_996 * _927) - (_1000 * _926)) + (_998 * _928)) + (_999 * _925);
        _1021 = (((_996 * _928) - (_998 * _927)) + (_999 * _926)) + (_1000 * _925);
        _1024 = (_996 * _925) - dot(float3(_926, _927, _928), float3(_998, _999, _1000));
        _1025 = -0.0f - _1015;
        _1026 = -0.0f - _1018;
        _1027 = -0.0f - _1021;
        _1040 = ((_726 * _1027) - (_727 * _1026)) + (_1024 * _725);
        _1041 = ((_727 * _1025) - (_725 * _1027)) + (_1024 * _726);
        _1042 = ((_725 * _1026) - (_726 * _1025)) + (_1024 * _727);
        _1044 = -0.0f - dot(float3(_725, _726, _727), float3(_1025, _1026, _1027));
        _1078 = ((_911 * _1027) - (_912 * _1026)) + (_1024 * _910);
        _1079 = ((_912 * _1025) - (_910 * _1027)) + (_1024 * _911);
        _1080 = ((_910 * _1026) - (_911 * _1025)) + (_1024 * _912);
        _1082 = -0.0f - dot(float3(_910, _911, _912), float3(_1025, _1026, _1027));
        _1101 = ((_1078 * _1024) + (_1015 * _1082)) + ((_1080 * _1018) - (_1079 * _1021));
        _1102 = ((_1079 * _1024) + (_1018 * _1082)) + ((_1078 * _1021) - (_1080 * _1015));
        _1103 = ((_1080 * _1024) + (_1021 * _1082)) + ((_1079 * _1015) - (_1078 * _1018));
        // [sem: invLength]
        _1106 = rsqrt(dot(float3(_1101, _1102, _1103), float3(_1101, _1102, _1103))) * sqrt(((_910 * _910) + (_911 * _911)) + (_912 * _912));
        _1120 = (((_102 - _185) + (_849 * _842)) + (_1101 * _1106));
        _1121 = (((_107 - _187) + (_849 * _844)) + (_1102 * _1106));
        _1122 = (((_103 - _186) + (_849 * _843)) + (_1103 * _1106));
        _1123 = ((((_1040 * _1024) + (_1015 * _1044)) - (_1041 * _1021)) + (_1042 * _1018));
        _1124 = ((((_1041 * _1024) + (_1018 * _1044)) - (_1042 * _1015)) + (_1040 * _1021));
        _1125 = ((((_1042 * _1024) + (_1021 * _1044)) - (_1040 * _1018)) + (_1041 * _1015));
      } else {
        _1120 = 0.0f;
        _1121 = 0.0f;
        _1122 = 0.0f;
        _1123 = _725;
        _1124 = _726;
        _1125 = _727;
      }
      _1139 = mad(_122, _589, mad(_120, _588, (_587 * _118)));
      _1142 = mad(_128, _589, mad(_126, _588, (_587 * _124)));
      _1145 = mad(_220, _589, mad(_218, _588, (_587 * _216)));
      _1147 = rsqrt(dot(float3(_1139, _1142, _1145), float3(_1139, _1142, _1145)));  // [sem: invLength]
      _1148 = _1147 * _1139;
      _1149 = _1147 * _1142;
      _1150 = _1147 * _1145;
      _1170 = abs((frac(_396 + _620) * 2.0f) + -1.0f);
      _1171 = abs((frac((_396 * 0.8f) + _622) * 2.0f) + -1.0f);
      _1183 = (((_1171 * _1171) * (3.0f - (_1171 * 2.0f))) + -0.5f) * 2.0f;
      _1186 = saturate(_590);  // [sem: _590_sat]
      _1193 = (_1186 * (_403 - _402)) + _402;
      _1198 = (exp2(log2(saturate((_397 * 100.0f) * max((_187 - (0.0025f / _397)), 0.0f))) * _398) * 0.01f) * ((((_1183 * _1183) + ((((_1170 * _1170) * (3.0f - (_1170 * 2.0f))) + -0.5f) * 2.0f)) * ((_1186 * (_401 - _400)) + _400)) + select((!(_397 == 0.0f)), (_1193 / _397), _1193));
      _1204 = _405 + _744;
      _1205 = _1204 * _407;
      _1219 = abs((frac(_1204 + 0.5f) * 2.0f) + -1.0f);
      _1220 = abs((frac(_1205 + 0.5f) * 2.0f) + -1.0f);
      _1221 = abs((frac((_1205 * 0.5f) + 0.5f) * 2.0f) + -1.0f);
      _1238 = ((((_1220 * _1220) * (3.0f - (_1220 * 2.0f))) + -0.5f) * 4.0f) * (((_1221 * _1221) * (3.0f - (_1221 * 2.0f))) + -0.5f);
      _1239 = (_1238 < 0.0f);
      _1241 = select(_1239, -1.0f, 1.0f);
      _1242 = select(_1239, (-0.0f - _1238), _1238);
      _1245 = ((_1241 - _1238) * _1242) + _1238;
      _1257 = ((((1.0f - _590) * _406) * (lerp(_1245, _1241, _1242))) + (((1.0f - _406) * 2.0f) * (((_1219 * _1219) * (3.0f - (_1219 * 2.0f))) + -0.5f))) * max(((_1186 * (_410 - _409)) + _409), 1.0f);
      if (_808) {
        _1269 = dot(float3(((_134 * 0.01f) + _102), ((_136 * 0.01f) + _107), ((_138 * 0.01f) + _103)), float3(10.0f, 10.0f, 10.0f));
        _1278 = abs((frac((_412 + 0.5f) + dot(float3(_185, _187, _186), float3(10.0f, 10.0f, 10.0f))) * 2.0f) + -1.0f);
        _1294 = (frac(_106 * 0.0625f) * 2.0f) + -1.0f;
        _1295 = (frac(_106) * 2.0f) + -1.0f;
        _1296 = (frac(_106 * 16.0f) * 2.0f) + -1.0f;
        _1301 = (((((_590 * (_417 - _416)) + _416) * 2.0f) * (((_1278 * _1278) * (3.0f - (_1278 * 2.0f))) + -0.5f)) * rsqrt(dot(float3(_1294, _1295, _1296), float3(_1294, _1295, _1296)))) * (_104 * 0.01f);
        _1329 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
        _1330 = (frac(_105) * 2.0f) + -1.0f;
        _1331 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
        _1333 = rsqrt(dot(float3(_1329, _1330, _1331), float3(_1329, _1330, _1331)));  // [sem: invLength]
        _1334 = _1333 * _1329;
        _1335 = _1333 * _1330;
        _1336 = _1331 * _1333;
        _1338 = _1269 + 0.5f;
        _1348 = abs((frac(_1338 + _413) * 2.0f) + -1.0f);
        _1349 = abs((frac(((_413 * 0.75f) + 0.5f) - _1269) * 2.0f) + -1.0f);
        _1360 = (((_1348 * _1348) * (3.0f - (_1348 * 2.0f))) + -0.5f) * 2.0f;
        _1361 = (((_1349 * _1349) * (3.0f - (_1349 * 2.0f))) + -0.5f) * 2.0f;
        _1362 = _185 - _102;
        _1363 = _187 - _107;
        _1364 = _186 - _103;
        _1373 = _104 * 0.5f;
        _1375 = (((_590 * (_422 - _421)) + _421) * _1373) * ((_1361 * _1361) + _1360);
        _1376 = sin(_1375);
        _1377 = cos(_1375);
        _1378 = _1376 * _1334;
        _1379 = _1376 * _1336;
        _1380 = _1376 * _1335;
        _1383 = (_1336 * _1150) - (_1335 * _1149);
        _1389 = (_1334 * _1149) - (_1336 * _1148);
        _1392 = min(max(dot(float3(_1148, _1149, _1150), float3(_1334, _1336, _1335)), -1.0f), 1.0f);
        _1393 = _1392 + ((_1335 * _1148) - (_1334 * _1150));
        _1405 = _1269 + (_414 * 0.01f);
        _1417 = abs((frac(((_1269 * _1269) + 0.5f) + _1405) * 2.0f) + -1.0f);
        _1418 = abs((frac((_1405 * 0.87f) + _1338) * 2.0f) + -1.0f);
        _1429 = (((_1418 * _1418) * (3.0f - (_1418 * 2.0f))) + -0.5f) * 2.0f;
        _1446 = ((((((-0.87266463f - ((_1392 * _1392) * 0.6981317f)) * _1392) + 1.5707964f) * ((_590 * (_424 - _423)) + _423)) + ((_1361 - (_1360 * _1360)) * ((_590 * (_419 - _418)) + _418))) + ((((_590 * (_427 - _426)) + _426) * 0.01f) * exp2(((_431 * 0.099999994f) * (1.0f / ((_590 * (_430 - _429)) + _429))) * log2(saturate((((_1429 * _1429) * ((((_1417 * _1417) * (3.0f - (_1417 * 2.0f))) + -0.5f) * 2.0f)) + 1.0f) * 0.5f))))) * _1373;
        _1448 = cos(_1446);
        _1449 = sin(_1446) * rsqrt(dot(float3(_1383, _1393, _1389), float3(_1383, _1393, _1389)));
        _1450 = _1449 * _1383;
        _1451 = _1449 * _1393;
        _1452 = _1449 * _1389;
        _1467 = (((_1448 * _1378) - (_1451 * _1380)) + (_1452 * _1379)) + (_1450 * _1377);
        _1470 = (((_1448 * _1379) - (_1452 * _1378)) + (_1450 * _1380)) + (_1451 * _1377);
        _1473 = (((_1448 * _1380) - (_1450 * _1379)) + (_1451 * _1378)) + (_1452 * _1377);
        _1476 = (_1448 * _1377) - dot(float3(_1378, _1379, _1380), float3(_1450, _1451, _1452));
        _1477 = -0.0f - _1467;
        _1478 = -0.0f - _1470;
        _1479 = -0.0f - _1473;
        _1492 = ((_1363 * _1479) - (_1364 * _1478)) + (_1476 * _1362);
        _1493 = ((_1364 * _1477) - (_1362 * _1479)) + (_1476 * _1363);
        _1494 = ((_1362 * _1478) - (_1363 * _1477)) + (_1476 * _1364);
        _1496 = -0.0f - dot(float3(_1362, _1363, _1364), float3(_1477, _1478, _1479));
        _1515 = ((_1492 * _1476) + (_1467 * _1496)) + ((_1494 * _1470) - (_1493 * _1473));
        _1516 = ((_1493 * _1476) + (_1470 * _1496)) + ((_1492 * _1473) - (_1494 * _1467));
        _1517 = ((_1494 * _1476) + (_1473 * _1496)) + ((_1493 * _1467) - (_1492 * _1470));
        // [sem: invLength]
        _1520 = rsqrt(dot(float3(_1515, _1516, _1517), float3(_1515, _1516, _1517))) * sqrt(((_1362 * _1362) + (_1363 * _1363)) + (_1364 * _1364));
        _1534 = (((_102 - _185) + (_1301 * _1294)) + (_1515 * _1520));
        _1535 = (((_107 - _187) + (_1301 * _1296)) + (_1516 * _1520));
        _1536 = (((_103 - _186) + (_1301 * _1295)) + (_1517 * _1520));
      } else {
        _1534 = 0.0f;
        _1535 = 0.0f;
        _1536 = 0.0f;
      }
      _1549 = (((((_801 * _800) + _659) + _1120) * _336) + _185);
      _1550 = (((_1121 + (_801 * _803)) * _336) + _187);
      _1551 = (((((_801 * _805) + _660) + _1122) * _336) + _186);
      _1552 = (((((_1257 * _800) + (_1198 * _1148)) + _1534) * _336) + _185);
      _1553 = (((_1535 + (_1257 * _803)) * _336) + _187);
      _1554 = (((((_1257 * _805) + (_1198 * _1150)) + _1536) * _336) + _186);
      _1555 = _1123;
      _1556 = _1124;
      _1557 = _1125;
    } else {
      _1549 = _185;
      _1550 = _187;
      _1551 = _186;
      _1552 = _185;
      _1553 = _187;
      _1554 = _186;
      _1555 = _199;
      _1556 = _200;
      _1557 = _201;
    }
  } else {
    _1549 = _185;
    _1550 = _187;
    _1551 = _186;
    _1552 = _185;
    _1553 = _187;
    _1554 = _186;
    _1555 = _199;
    _1556 = _200;
    _1557 = _201;
  }
  // RenoDX: >>> [Patch: FoliageSpeedTreeWindCoherence] [Version: 1.16.00]
  // Description: Rejects a wind result when current and previous SpeedTree positions diverge by one unit or become non-finite, then restores the native unbent position and normal. A disabled feature performs no work.
  if (FOLIAGE_SPEEDTREE_WIND_COHERENCE == 1.f) {
    const float3 _renodxSpeedTreeBasePosition = float3(_185, _187, _186);
    const float3 _renodxSpeedTreeBaseNormal = float3(_199, _200, _201);
    const float3 _renodxSpeedTreeCurrentPosition = float3(_1549, _1550, _1551);
    const float3 _renodxSpeedTreePreviousPosition = float3(_1552, _1553, _1554);
    const float3 _renodxSpeedTreeWindDelta = _renodxSpeedTreeCurrentPosition - _renodxSpeedTreePreviousPosition;
    const bool _renodxSpeedTreeWindCoherent = dot(_renodxSpeedTreeWindDelta, _renodxSpeedTreeWindDelta) < 1.0f;
    if (!_renodxSpeedTreeWindCoherent) {
      _1549 = _renodxSpeedTreeBasePosition.x;
      _1550 = _renodxSpeedTreeBasePosition.y;
      _1551 = _renodxSpeedTreeBasePosition.z;
      _1552 = _renodxSpeedTreeBasePosition.x;
      _1553 = _renodxSpeedTreeBasePosition.y;
      _1554 = _renodxSpeedTreeBasePosition.z;
      _1555 = _renodxSpeedTreeBaseNormal.x;
      _1556 = _renodxSpeedTreeBaseNormal.y;
      _1557 = _renodxSpeedTreeBaseNormal.z;
    }
  }
  // RenoDX: <<< [Patch: FoliageSpeedTreeWindCoherence]
  _1560 = mad(_216, _1551, mad(_124, _1550, (_1549 * _118)));
  _1563 = mad(_218, _1551, mad(_126, _1550, (_1549 * _120)));
  _1566 = mad(_220, _1551, mad(_128, _1550, (_1549 * _122)));
  _1570 = (_1560 * _140) + _151;
  _1571 = (_1563 * _140) + _152;
  _1572 = (_1566 * _140) + _153;
  _1578 = mad(_218, _1554, mad(_126, _1553, (_1552 * _120)));
  _1585 = (mad(_216, _1554, mad(_124, _1553, (_1552 * _118))) * _140) + _158;
  _1586 = (_1578 * _140) + _159;
  _1587 = (mad(_220, _1554, mad(_128, _1553, (_1552 * _122))) * _140) + _160;
  _1590 = mad(_216, _1557, mad(_124, _1556, (_1555 * _118)));
  _1593 = mad(_218, _1557, mad(_126, _1556, (_1555 * _120)));
  _1596 = mad(_220, _1557, mad(_128, _1556, (_1555 * _122)));
  if ((_330 < 64.0f) && (_treeParams.z > 0.0f)) {
    _1605 = mad(_216, _103, mad(_124, _107, (_118 * _102)));
    _1608 = mad(_218, _103, mad(_126, _107, (_120 * _102)));
    _1611 = mad(_220, _103, mad(_128, _107, (_122 * _102)));
    _1615 = (_1605 * _140) + _151;
    _1616 = (_1608 * _140) + _152;
    _1617 = (_1611 * _140) + _153;
    _1618 = ((_141 & 1) == 0);
    if (!_1618) {
      _1623 = (_viewPos.x - (_sceneCaptureTopDown[0]._captureMatrixRelativePosition.x)) + _1615;
      _1626 = (_viewPos.z - (_sceneCaptureTopDown[0]._captureMatrixRelativePosition.z)) + _1617;
      _1638 = (_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[0].w) + mad((_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[0].z), _1626, (_1623 * (_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[0].x)));
      _1641 = mad((_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[1].z), _1626, (_1623 * (_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[1].x))) + (_sceneCaptureTopDown[0]._captureMatrixRelativeTexScale[1].w);
      if (_142 == 0) {
        __3__36__0__0__g_topDownTerrainNormal.GetDimensions(_1645.x, _1645.y);
        _1652 = (float)((int)((int)((float)((int)((int)(_1645.x))))));
        _1653 = (float)((int)((int)((float)((int)((int)(_1645.y))))));
        if (!(((((uint4)(__3__36__0__0__g_topDownTerrainNormal.Load(int3(((int)(_1652 * _1638)), ((int)(_1653 * _1641)), 0)))).z) & 1023) == 0) || !(saturate(_1638) == _1638) || !(((saturate(_1641) == _1641) && (_1638 > (1.0f / _1652))) && (_1641 > (1.0f / _1653)))) {
          _1690 = mad((_sceneCaptureTopDown[0]._captureMatrixInv[1].z), ((__3__36__0__0__g_topDownTerrainDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1638, _1641), 0.0f)).x), mad((_sceneCaptureTopDown[0]._captureMatrixInv[1].y), _1641, ((_sceneCaptureTopDown[0]._captureMatrixInv[1].x) * _1638))) + (_sceneCaptureTopDown[0]._captureMatrixInv[1].w);
          if (!(abs((_149 - _1616) + _1690) > 1.0f)) {
            _1768 = ((((_1563 - _1608) * _140) - _viewPos.y) + _1690);
            _1769 = ((((_1578 - _1608) * _140) - _viewPosPrev.y) + _1690);
            if (_330 < 48.0f) {
              _1774 = __3__37__0__0__g_indirectDrawParametersBuffer[_drawIndex]._bindlessMaterialParametersViewIndex;
              if (!(((BindlessParameters_MaterialOverrideParametersTree[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1774 < (uint)170000), _1774, 0))) + (uint)(0))))].BindlessParameters_MaterialOverrideParametersTree._materialInfo) & 512) == 0)) {
                _1790 = (saturate(_treeParams.y) * 0.9424779f);
              } else {
                _1790 = 0.9424779f;
              }
              if ((uint)((int)(_115 & 15) + (int)(-1)) < (uint)2) {
                _1805 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
                _1806 = (frac(_105) * 2.0f) + -1.0f;
                _1807 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
                _1809 = rsqrt(dot(float3(_1805, _1806, _1807), float3(_1805, _1806, _1807)));  // [sem: invLength]
                _1810 = _1809 * _1805;
                _1811 = _1809 * _1806;
                _1812 = _1807 * _1809;
                _1815 = mad(_216, _1811, mad(_124, _1812, (_1810 * _118)));
                _1818 = mad(_218, _1811, mad(_126, _1812, (_1810 * _120)));
                _1821 = mad(_220, _1811, mad(_128, _1812, (_1810 * _122)));
                _1823 = rsqrt(dot(float3(_1815, _1818, _1821), float3(_1815, _1818, _1821)));  // [sem: invLength]
                _1824 = _1823 * _1815;
                _1825 = _1823 * _1818;
                _1826 = _1823 * _1821;
                _1833 = _renderingOriginPos.y - _viewPos.y;
                _1840 = (int)(uint)((int)(((_1833 + -2.0f) < _1616) && ((_renderingOriginPos.w == 0.0f) && ((_1833 + 1.0f) > _1616))));
                _1850 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _1615;
                _1851 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _1616;
                _1852 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _1617;
                _1868 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
                _1872 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
                _1874 = (saturate(_1868) == _1868);
                if (_1874) {
                  [branch]
                  if (saturate(_1872) == _1872) {
                    // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                    _1881 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                    if (_1881.x < 1.0f) {
                      _1913 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                    } else {
                      _1913 = 0;
                    }
                    if ((_1881.y < 1.0f) && (_1881.y > 0.0f)) {
                      _1946 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _1913);
                    } else {
                      _1946 = 0;
                    }
                    _1949 = ((int)(_1946) | (int)(_1840));
                  } else {
                    _1949 = _1840;
                  }
                } else {
                  _1949 = _1840;
                }
                if (!(_1949 == 0)) {
                  _1959 = (_viewPos.x + _1615) - _currSceneTrailInteraction._trailUpdatedPosition.x;
                  _1960 = (_viewPos.y + _1616) - _currSceneTrailInteraction._trailUpdatedPosition.y;
                  _1961 = (_viewPos.z + _1617) - _currSceneTrailInteraction._trailUpdatedPosition.z;
                  _1977 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
                  _1981 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
                  if (saturate(_1977) == _1977) {
                    [branch]
                    if (saturate(_1981) == _1981) {
                      // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                      _1990 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1977, _1981), 0.0f);
                      _1996 = (_1990.x * 2.0f) + -1.0f;
                      _1997 = (_1990.y * 2.0f) + -1.0f;
                      _1999 = rsqrt(dot(float2(_1996, _1997), float2(_1996, _1997)));  // [sem: invLength]
                      _2000 = _1996 * _1999;
                      _2001 = _1997 * _1999;
                      _2002 = saturate(_1990.w);  // [sem: expr_sat]
                      if (_2002 > 0.0f) {
                        _2006 = sin(_time.x * 7.0f);
                        _2011 = -0.0f - (_1825 * _2001);
                        _2014 = (_2001 * _1824) - (_2000 * _1826);
                        _2015 = _2000 * _1825;
                        _2017 = rsqrt(dot(float3(_2011, _2014, _2015), float3(_2011, _2014, _2015)));  // [sem: invLength]
                        _2018 = _2017 * _2011;
                        _2019 = _2017 * _2014;
                        _2020 = _2017 * _2015;
                        _2022 = (_2002 * _1790) * (lerp(_2006, 1.0f, _2002));
                        _2028 = dot(float3(_2018, _2019, _2020), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                        _2032 = (_2018 * _2028) + _1615;
                        _2033 = (_2019 * _2028) + _1616;
                        _2034 = (_2020 * _2028) + _1617;
                        _2035 = _1570 - _2032;
                        _2036 = _1768 - _2033;
                        _2037 = _1572 - _2034;
                        _2047 = sin(_2022);
                        _2048 = cos(_2022);
                        _2065 = (((_2032 - _1570) + (_2035 * _2048)) + (((_2036 * _2020) - (_2037 * _2019)) * _2047));
                        _2066 = (((_2033 - _1768) + (_2036 * _2048)) + (((_2037 * _2018) - (_2035 * _2020)) * _2047));
                        _2067 = (((_2034 - _1572) + (_2037 * _2048)) + (((_2035 * _2019) - (_2036 * _2018)) * _2047));
                      } else {
                        _2065 = 0.0f;
                        _2066 = 0.0f;
                        _2067 = 0.0f;
                      }
                    } else {
                      _2065 = 0.0f;
                      _2066 = 0.0f;
                      _2067 = 0.0f;
                    }
                  } else {
                    _2065 = 0.0f;
                    _2066 = 0.0f;
                    _2067 = 0.0f;
                  }
                } else {
                  _2065 = 0.0f;
                  _2066 = 0.0f;
                  _2067 = 0.0f;
                }
                if (_1874) {
                  [branch]
                  if (saturate(_1872) == _1872) {
                    // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                    _2080 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                    if (_2080.x < 1.0f) {
                      _2112 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                    } else {
                      _2112 = 0;
                    }
                    if ((_2080.y < 1.0f) && (_2080.y > 0.0f)) {
                      _2145 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _2112);
                    } else {
                      _2145 = 0;
                    }
                    _2148 = ((int)(_2145) | (int)(_1840));
                  } else {
                    _2148 = _1840;
                  }
                } else {
                  _2148 = _1840;
                }
                if (!(_2148 == 0)) {
                  _2158 = (_viewPos.x + _1615) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
                  _2159 = (_viewPos.y + _1616) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
                  _2160 = (_viewPos.z + _1617) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
                  _2176 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
                  _2180 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
                  if (saturate(_2176) == _2176) {
                    [branch]
                    if (saturate(_2180) == _2180) {
                      // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                      _2189 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2176, _2180), 0.0f);
                      _2195 = (_2189.x * 2.0f) + -1.0f;
                      _2196 = (_2189.y * 2.0f) + -1.0f;
                      _2198 = rsqrt(dot(float2(_2195, _2196), float2(_2195, _2196)));  // [sem: invLength]
                      _2199 = _2195 * _2198;
                      _2200 = _2196 * _2198;
                      _2201 = saturate(_2189.w);  // [sem: expr_sat]
                      if (_2201 > 0.0f) {
                        _2205 = sin(_time.y * 7.0f);
                        _2210 = -0.0f - (_1825 * _2200);
                        _2213 = (_2200 * _1824) - (_2199 * _1826);
                        _2214 = _2199 * _1825;
                        _2216 = rsqrt(dot(float3(_2210, _2213, _2214), float3(_2210, _2213, _2214)));  // [sem: invLength]
                        _2217 = _2216 * _2210;
                        _2218 = _2216 * _2213;
                        _2219 = _2216 * _2214;
                        _2221 = (_2201 * _1790) * (lerp(_2205, 1.0f, _2201));
                        _2227 = dot(float3(_2217, _2218, _2219), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                        _2231 = (_2217 * _2227) + _1615;
                        _2232 = (_2218 * _2227) + _1616;
                        _2233 = (_2219 * _2227) + _1617;
                        _2234 = _1570 - _2231;
                        _2235 = _1768 - _2232;
                        _2236 = _1572 - _2233;
                        _2246 = sin(_2221);
                        _2247 = cos(_2221);
                        _2264 = (((_2231 - _1570) + (_2234 * _2247)) + (((_2235 * _2219) - (_2236 * _2218)) * _2246));
                        _2265 = (((_2232 - _1768) + (_2235 * _2247)) + (((_2236 * _2217) - (_2234 * _2219)) * _2246));
                        _2266 = (((_2233 - _1572) + (_2236 * _2247)) + (((_2234 * _2218) - (_2235 * _2217)) * _2246));
                      } else {
                        _2264 = 0.0f;
                        _2265 = 0.0f;
                        _2266 = 0.0f;
                      }
                    } else {
                      _2264 = 0.0f;
                      _2265 = 0.0f;
                      _2266 = 0.0f;
                    }
                  } else {
                    _2264 = 0.0f;
                    _2265 = 0.0f;
                    _2266 = 0.0f;
                  }
                } else {
                  _2264 = 0.0f;
                  _2265 = 0.0f;
                  _2266 = 0.0f;
                }
                _2274 = ((_2264 * _336) + _1585);
                _2275 = ((_2265 * _336) + _1769);
                _2276 = ((_2266 * _336) + _1587);
                _2277 = ((_2065 * _336) + _1570);
                _2278 = ((_2066 * _336) + _1768);
                _2279 = ((_2067 * _336) + _1572);
              } else {
                _2274 = _1585;
                _2275 = _1769;
                _2276 = _1587;
                _2277 = _1570;
                _2278 = _1768;
                _2279 = _1572;
              }
              _2845 = _2277;
              _2846 = _2278;
              _2847 = _2279;
              _2848 = _2274;
              _2849 = _2275;
              _2850 = _2276;
            } else {
              _2845 = _1570;
              _2846 = _1768;
              _2847 = _1572;
              _2848 = _1585;
              _2849 = _1769;
              _2850 = _1587;
            }
            _2874 = mad((_viewProjRelativePrev[0].z), _2850, mad((_viewProjRelativePrev[0].y), _2849, ((_viewProjRelativePrev[0].x) * _2848))) + (_viewProjRelativePrev[0].w);
            _2878 = mad((_viewProjRelativePrev[1].z), _2850, mad((_viewProjRelativePrev[1].y), _2849, ((_viewProjRelativePrev[1].x) * _2848))) + (_viewProjRelativePrev[1].w);
            _2882 = mad((_viewProjRelativePrev[2].z), _2850, mad((_viewProjRelativePrev[2].y), _2849, ((_viewProjRelativePrev[2].x) * _2848))) + (_viewProjRelativePrev[2].w);
            _2886 = mad((_viewProjRelativePrev[3].z), _2850, mad((_viewProjRelativePrev[3].y), _2849, ((_viewProjRelativePrev[3].x) * _2848))) + (_viewProjRelativePrev[3].w);
            _2910 = mad((_viewProjRelative[0].z), _2847, mad((_viewProjRelative[0].y), _2846, ((_viewProjRelative[0].x) * _2845))) + (_viewProjRelative[0].w);
            _2914 = mad((_viewProjRelative[1].z), _2847, mad((_viewProjRelative[1].y), _2846, ((_viewProjRelative[1].x) * _2845))) + (_viewProjRelative[1].w);
            _2918 = mad((_viewProjRelative[2].z), _2847, mad((_viewProjRelative[2].y), _2846, ((_viewProjRelative[2].x) * _2845))) + (_viewProjRelative[2].w);
            _2922 = mad((_viewProjRelative[3].z), _2847, mad((_viewProjRelative[3].y), _2846, ((_viewProjRelative[3].x) * _2845))) + (_viewProjRelative[3].w);
            _2924 = rsqrt(dot(float3(_1590, _1593, _1596), float3(_1590, _1593, _1596)));  // [sem: invLength]
            _2928 = half(_2924 * _1590);
            _2929 = half(_2924 * _1593);
            _2930 = half(_2924 * _1596);
            _2933 = half((((float)((uint16_t)((int16_t)(_71 & 255)))) * 0.003921569f) * min(2.0f, _140));
            _2934 = (int)(_drawIndex) | (int)(-16777216);
            _2938 = select((_variableRateShadingParams.x > 0.0f), 5, 0);
            if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
              if (sqrt(((_2846 * _2846) + (_2845 * _2845)) + (_2847 * _2847)) < 4.0f) {
                __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _2953);
                if ((uint)_2953 < (uint)1024) {
                  TreeSurfacePositionData __struct_store_0;
                  __struct_store_0._worldPos = float4((_viewPos.x + _2845), (_viewPos.y + _2846), (_viewPos.z + _2847), 1.0f);
                  __struct_store_0._worldPosPrev = float4((_viewPosPrev.x + _2848), (_viewPosPrev.y + _2849), (_viewPosPrev.z + _2850), 1.0f);
                  __3__39__0__1__g_treeSurfacePositionsBufferUAV[_2953] = __struct_store_0;
                  _2972 = _187;
                  _2973 = _2874;
                  _2974 = _2878;
                  _2975 = _2882;
                  _2976 = _2886;
                  _2977 = _2928;
                  _2978 = _2929;
                  _2979 = _2930;
                  _2980 = _2933;
                  _2981 = _2934;
                  _2982 = _324;
                  _2983 = _2938;
                  _2984 = _2910;
                  _2985 = _2914;
                  _2986 = _2918;
                  _2987 = _2922;
                } else {
                  _2972 = _187;
                  _2973 = _2874;
                  _2974 = _2878;
                  _2975 = _2882;
                  _2976 = _2886;
                  _2977 = _2928;
                  _2978 = _2929;
                  _2979 = _2930;
                  _2980 = _2933;
                  _2981 = _2934;
                  _2982 = _324;
                  _2983 = _2938;
                  _2984 = _2910;
                  _2985 = _2914;
                  _2986 = _2918;
                  _2987 = _2922;
                }
              } else {
                _2972 = _187;
                _2973 = _2874;
                _2974 = _2878;
                _2975 = _2882;
                _2976 = _2886;
                _2977 = _2928;
                _2978 = _2929;
                _2979 = _2930;
                _2980 = _2933;
                _2981 = _2934;
                _2982 = _324;
                _2983 = _2938;
                _2984 = _2910;
                _2985 = _2914;
                _2986 = _2918;
                _2987 = _2922;
              }
            } else {
              _2972 = _187;
              _2973 = _2874;
              _2974 = _2878;
              _2975 = _2882;
              _2976 = _2886;
              _2977 = _2928;
              _2978 = _2929;
              _2979 = _2930;
              _2980 = _2933;
              _2981 = _2934;
              _2982 = _324;
              _2983 = _2938;
              _2984 = _2910;
              _2985 = _2914;
              _2986 = _2918;
              _2987 = _2922;
            }
          } else {
            _2972 = 0.0f;
            _2973 = 0.0f;
            _2974 = 0.0f;
            _2975 = 0.0f;
            _2976 = 0.0f;
            _2977 = 0.0h;
            _2978 = 0.0h;
            _2979 = 0.0h;
            _2980 = 0.0h;
            _2981 = 0;
            _2982 = 0.0f;
            _2983 = 0;
            _2984 = +1.#INF;
            _2985 = +1.#INF;
            _2986 = +1.#INF;
            _2987 = +1.#INF;
          }
        } else {
          _2972 = 0.0f;
          _2973 = 0.0f;
          _2974 = 0.0f;
          _2975 = 0.0f;
          _2976 = 0.0f;
          _2977 = 0.0h;
          _2978 = 0.0h;
          _2979 = 0.0h;
          _2980 = 0.0h;
          _2981 = 0;
          _2982 = 0.0f;
          _2983 = 0;
          _2984 = +1.#INF;
          _2985 = +1.#INF;
          _2986 = +1.#INF;
          _2987 = +1.#INF;
        }
      } else {
        if (_142 == 1) {
          __3__36__0__0__g_topDownTerrainObjectNormal.GetDimensions(_1708.x, _1708.y);
          _1715 = (float)((int)((int)((float)((int)((int)(_1708.x))))));
          _1716 = (float)((int)((int)((float)((int)((int)(_1708.y))))));
          if (!(((((uint4)(__3__36__0__0__g_topDownTerrainObjectNormal.Load(int3(((int)(_1715 * _1638)), ((int)(_1716 * _1641)), 0)))).z) & 1023) == 0) || !(saturate(_1638) == _1638) || !(((saturate(_1641) == _1641) && (_1638 > (1.0f / _1715))) && (_1641 > (1.0f / _1716)))) {
            _1753 = mad((_sceneCaptureTopDown[0]._captureMatrixInv[1].z), ((__3__36__0__0__g_topDownTerrainObjectDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1638, _1641), 0.0f)).x), mad((_sceneCaptureTopDown[0]._captureMatrixInv[1].y), _1641, ((_sceneCaptureTopDown[0]._captureMatrixInv[1].x) * _1638))) + (_sceneCaptureTopDown[0]._captureMatrixInv[1].w);
            if (!(abs((_149 - _1616) + _1753) > 1.0f)) {
              _1768 = ((((_1563 - _1608) * _140) - _viewPos.y) + _1753);
              _1769 = ((((_1578 - _1608) * _140) - _viewPosPrev.y) + _1753);
              if (_330 < 48.0f) {
                _1774 = __3__37__0__0__g_indirectDrawParametersBuffer[_drawIndex]._bindlessMaterialParametersViewIndex;
                if (!(((BindlessParameters_MaterialOverrideParametersTree[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1774 < (uint)170000), _1774, 0))) + (uint)(0))))].BindlessParameters_MaterialOverrideParametersTree._materialInfo) & 512) == 0)) {
                  _1790 = (saturate(_treeParams.y) * 0.9424779f);
                } else {
                  _1790 = 0.9424779f;
                }
                if ((uint)((int)(_115 & 15) + (int)(-1)) < (uint)2) {
                  _1805 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
                  _1806 = (frac(_105) * 2.0f) + -1.0f;
                  _1807 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
                  _1809 = rsqrt(dot(float3(_1805, _1806, _1807), float3(_1805, _1806, _1807)));  // [sem: invLength]
                  _1810 = _1809 * _1805;
                  _1811 = _1809 * _1806;
                  _1812 = _1807 * _1809;
                  _1815 = mad(_216, _1811, mad(_124, _1812, (_1810 * _118)));
                  _1818 = mad(_218, _1811, mad(_126, _1812, (_1810 * _120)));
                  _1821 = mad(_220, _1811, mad(_128, _1812, (_1810 * _122)));
                  _1823 = rsqrt(dot(float3(_1815, _1818, _1821), float3(_1815, _1818, _1821)));  // [sem: invLength]
                  _1824 = _1823 * _1815;
                  _1825 = _1823 * _1818;
                  _1826 = _1823 * _1821;
                  _1833 = _renderingOriginPos.y - _viewPos.y;
                  _1840 = (int)(uint)((int)(((_1833 + -2.0f) < _1616) && ((_renderingOriginPos.w == 0.0f) && ((_1833 + 1.0f) > _1616))));
                  _1850 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _1615;
                  _1851 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _1616;
                  _1852 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _1617;
                  _1868 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
                  _1872 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
                  _1874 = (saturate(_1868) == _1868);
                  if (_1874) {
                    [branch]
                    if (saturate(_1872) == _1872) {
                      // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                      _1881 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                      if (_1881.x < 1.0f) {
                        _1913 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                      } else {
                        _1913 = 0;
                      }
                      if ((_1881.y < 1.0f) && (_1881.y > 0.0f)) {
                        _1946 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _1913);
                      } else {
                        _1946 = 0;
                      }
                      _1949 = ((int)(_1946) | (int)(_1840));
                    } else {
                      _1949 = _1840;
                    }
                  } else {
                    _1949 = _1840;
                  }
                  if (!(_1949 == 0)) {
                    _1959 = (_viewPos.x + _1615) - _currSceneTrailInteraction._trailUpdatedPosition.x;
                    _1960 = (_viewPos.y + _1616) - _currSceneTrailInteraction._trailUpdatedPosition.y;
                    _1961 = (_viewPos.z + _1617) - _currSceneTrailInteraction._trailUpdatedPosition.z;
                    _1977 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
                    _1981 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
                    if (saturate(_1977) == _1977) {
                      [branch]
                      if (saturate(_1981) == _1981) {
                        // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                        _1990 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1977, _1981), 0.0f);
                        _1996 = (_1990.x * 2.0f) + -1.0f;
                        _1997 = (_1990.y * 2.0f) + -1.0f;
                        _1999 = rsqrt(dot(float2(_1996, _1997), float2(_1996, _1997)));  // [sem: invLength]
                        _2000 = _1996 * _1999;
                        _2001 = _1997 * _1999;
                        _2002 = saturate(_1990.w);  // [sem: expr_sat]
                        if (_2002 > 0.0f) {
                          _2006 = sin(_time.x * 7.0f);
                          _2011 = -0.0f - (_1825 * _2001);
                          _2014 = (_2001 * _1824) - (_2000 * _1826);
                          _2015 = _2000 * _1825;
                          _2017 = rsqrt(dot(float3(_2011, _2014, _2015), float3(_2011, _2014, _2015)));  // [sem: invLength]
                          _2018 = _2017 * _2011;
                          _2019 = _2017 * _2014;
                          _2020 = _2017 * _2015;
                          _2022 = (_2002 * _1790) * (lerp(_2006, 1.0f, _2002));
                          _2028 = dot(float3(_2018, _2019, _2020), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                          _2032 = (_2018 * _2028) + _1615;
                          _2033 = (_2019 * _2028) + _1616;
                          _2034 = (_2020 * _2028) + _1617;
                          _2035 = _1570 - _2032;
                          _2036 = _1768 - _2033;
                          _2037 = _1572 - _2034;
                          _2047 = sin(_2022);
                          _2048 = cos(_2022);
                          _2065 = (((_2032 - _1570) + (_2035 * _2048)) + (((_2036 * _2020) - (_2037 * _2019)) * _2047));
                          _2066 = (((_2033 - _1768) + (_2036 * _2048)) + (((_2037 * _2018) - (_2035 * _2020)) * _2047));
                          _2067 = (((_2034 - _1572) + (_2037 * _2048)) + (((_2035 * _2019) - (_2036 * _2018)) * _2047));
                        } else {
                          _2065 = 0.0f;
                          _2066 = 0.0f;
                          _2067 = 0.0f;
                        }
                      } else {
                        _2065 = 0.0f;
                        _2066 = 0.0f;
                        _2067 = 0.0f;
                      }
                    } else {
                      _2065 = 0.0f;
                      _2066 = 0.0f;
                      _2067 = 0.0f;
                    }
                  } else {
                    _2065 = 0.0f;
                    _2066 = 0.0f;
                    _2067 = 0.0f;
                  }
                  if (_1874) {
                    [branch]
                    if (saturate(_1872) == _1872) {
                      // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                      _2080 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                      if (_2080.x < 1.0f) {
                        _2112 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                      } else {
                        _2112 = 0;
                      }
                      if ((_2080.y < 1.0f) && (_2080.y > 0.0f)) {
                        _2145 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _2112);
                      } else {
                        _2145 = 0;
                      }
                      _2148 = ((int)(_2145) | (int)(_1840));
                    } else {
                      _2148 = _1840;
                    }
                  } else {
                    _2148 = _1840;
                  }
                  if (!(_2148 == 0)) {
                    _2158 = (_viewPos.x + _1615) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
                    _2159 = (_viewPos.y + _1616) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
                    _2160 = (_viewPos.z + _1617) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
                    _2176 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
                    _2180 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
                    if (saturate(_2176) == _2176) {
                      [branch]
                      if (saturate(_2180) == _2180) {
                        // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                        _2189 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2176, _2180), 0.0f);
                        _2195 = (_2189.x * 2.0f) + -1.0f;
                        _2196 = (_2189.y * 2.0f) + -1.0f;
                        _2198 = rsqrt(dot(float2(_2195, _2196), float2(_2195, _2196)));  // [sem: invLength]
                        _2199 = _2195 * _2198;
                        _2200 = _2196 * _2198;
                        _2201 = saturate(_2189.w);  // [sem: expr_sat]
                        if (_2201 > 0.0f) {
                          _2205 = sin(_time.y * 7.0f);
                          _2210 = -0.0f - (_1825 * _2200);
                          _2213 = (_2200 * _1824) - (_2199 * _1826);
                          _2214 = _2199 * _1825;
                          _2216 = rsqrt(dot(float3(_2210, _2213, _2214), float3(_2210, _2213, _2214)));  // [sem: invLength]
                          _2217 = _2216 * _2210;
                          _2218 = _2216 * _2213;
                          _2219 = _2216 * _2214;
                          _2221 = (_2201 * _1790) * (lerp(_2205, 1.0f, _2201));
                          _2227 = dot(float3(_2217, _2218, _2219), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                          _2231 = (_2217 * _2227) + _1615;
                          _2232 = (_2218 * _2227) + _1616;
                          _2233 = (_2219 * _2227) + _1617;
                          _2234 = _1570 - _2231;
                          _2235 = _1768 - _2232;
                          _2236 = _1572 - _2233;
                          _2246 = sin(_2221);
                          _2247 = cos(_2221);
                          _2264 = (((_2231 - _1570) + (_2234 * _2247)) + (((_2235 * _2219) - (_2236 * _2218)) * _2246));
                          _2265 = (((_2232 - _1768) + (_2235 * _2247)) + (((_2236 * _2217) - (_2234 * _2219)) * _2246));
                          _2266 = (((_2233 - _1572) + (_2236 * _2247)) + (((_2234 * _2218) - (_2235 * _2217)) * _2246));
                        } else {
                          _2264 = 0.0f;
                          _2265 = 0.0f;
                          _2266 = 0.0f;
                        }
                      } else {
                        _2264 = 0.0f;
                        _2265 = 0.0f;
                        _2266 = 0.0f;
                      }
                    } else {
                      _2264 = 0.0f;
                      _2265 = 0.0f;
                      _2266 = 0.0f;
                    }
                  } else {
                    _2264 = 0.0f;
                    _2265 = 0.0f;
                    _2266 = 0.0f;
                  }
                  _2274 = ((_2264 * _336) + _1585);
                  _2275 = ((_2265 * _336) + _1769);
                  _2276 = ((_2266 * _336) + _1587);
                  _2277 = ((_2065 * _336) + _1570);
                  _2278 = ((_2066 * _336) + _1768);
                  _2279 = ((_2067 * _336) + _1572);
                } else {
                  _2274 = _1585;
                  _2275 = _1769;
                  _2276 = _1587;
                  _2277 = _1570;
                  _2278 = _1768;
                  _2279 = _1572;
                }
                _2845 = _2277;
                _2846 = _2278;
                _2847 = _2279;
                _2848 = _2274;
                _2849 = _2275;
                _2850 = _2276;
              } else {
                _2845 = _1570;
                _2846 = _1768;
                _2847 = _1572;
                _2848 = _1585;
                _2849 = _1769;
                _2850 = _1587;
              }
              _2874 = mad((_viewProjRelativePrev[0].z), _2850, mad((_viewProjRelativePrev[0].y), _2849, ((_viewProjRelativePrev[0].x) * _2848))) + (_viewProjRelativePrev[0].w);
              _2878 = mad((_viewProjRelativePrev[1].z), _2850, mad((_viewProjRelativePrev[1].y), _2849, ((_viewProjRelativePrev[1].x) * _2848))) + (_viewProjRelativePrev[1].w);
              _2882 = mad((_viewProjRelativePrev[2].z), _2850, mad((_viewProjRelativePrev[2].y), _2849, ((_viewProjRelativePrev[2].x) * _2848))) + (_viewProjRelativePrev[2].w);
              _2886 = mad((_viewProjRelativePrev[3].z), _2850, mad((_viewProjRelativePrev[3].y), _2849, ((_viewProjRelativePrev[3].x) * _2848))) + (_viewProjRelativePrev[3].w);
              _2910 = mad((_viewProjRelative[0].z), _2847, mad((_viewProjRelative[0].y), _2846, ((_viewProjRelative[0].x) * _2845))) + (_viewProjRelative[0].w);
              _2914 = mad((_viewProjRelative[1].z), _2847, mad((_viewProjRelative[1].y), _2846, ((_viewProjRelative[1].x) * _2845))) + (_viewProjRelative[1].w);
              _2918 = mad((_viewProjRelative[2].z), _2847, mad((_viewProjRelative[2].y), _2846, ((_viewProjRelative[2].x) * _2845))) + (_viewProjRelative[2].w);
              _2922 = mad((_viewProjRelative[3].z), _2847, mad((_viewProjRelative[3].y), _2846, ((_viewProjRelative[3].x) * _2845))) + (_viewProjRelative[3].w);
              _2924 = rsqrt(dot(float3(_1590, _1593, _1596), float3(_1590, _1593, _1596)));  // [sem: invLength]
              _2928 = half(_2924 * _1590);
              _2929 = half(_2924 * _1593);
              _2930 = half(_2924 * _1596);
              _2933 = half((((float)((uint16_t)((int16_t)(_71 & 255)))) * 0.003921569f) * min(2.0f, _140));
              _2934 = (int)(_drawIndex) | (int)(-16777216);
              _2938 = select((_variableRateShadingParams.x > 0.0f), 5, 0);
              if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
                if (sqrt(((_2846 * _2846) + (_2845 * _2845)) + (_2847 * _2847)) < 4.0f) {
                  __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _2953);
                  if ((uint)_2953 < (uint)1024) {
                    TreeSurfacePositionData __struct_store_1;
                    __struct_store_1._worldPos = float4((_viewPos.x + _2845), (_viewPos.y + _2846), (_viewPos.z + _2847), 1.0f);
                    __struct_store_1._worldPosPrev = float4((_viewPosPrev.x + _2848), (_viewPosPrev.y + _2849), (_viewPosPrev.z + _2850), 1.0f);
                    __3__39__0__1__g_treeSurfacePositionsBufferUAV[_2953] = __struct_store_1;
                    _2972 = _187;
                    _2973 = _2874;
                    _2974 = _2878;
                    _2975 = _2882;
                    _2976 = _2886;
                    _2977 = _2928;
                    _2978 = _2929;
                    _2979 = _2930;
                    _2980 = _2933;
                    _2981 = _2934;
                    _2982 = _324;
                    _2983 = _2938;
                    _2984 = _2910;
                    _2985 = _2914;
                    _2986 = _2918;
                    _2987 = _2922;
                  } else {
                    _2972 = _187;
                    _2973 = _2874;
                    _2974 = _2878;
                    _2975 = _2882;
                    _2976 = _2886;
                    _2977 = _2928;
                    _2978 = _2929;
                    _2979 = _2930;
                    _2980 = _2933;
                    _2981 = _2934;
                    _2982 = _324;
                    _2983 = _2938;
                    _2984 = _2910;
                    _2985 = _2914;
                    _2986 = _2918;
                    _2987 = _2922;
                  }
                } else {
                  _2972 = _187;
                  _2973 = _2874;
                  _2974 = _2878;
                  _2975 = _2882;
                  _2976 = _2886;
                  _2977 = _2928;
                  _2978 = _2929;
                  _2979 = _2930;
                  _2980 = _2933;
                  _2981 = _2934;
                  _2982 = _324;
                  _2983 = _2938;
                  _2984 = _2910;
                  _2985 = _2914;
                  _2986 = _2918;
                  _2987 = _2922;
                }
              } else {
                _2972 = _187;
                _2973 = _2874;
                _2974 = _2878;
                _2975 = _2882;
                _2976 = _2886;
                _2977 = _2928;
                _2978 = _2929;
                _2979 = _2930;
                _2980 = _2933;
                _2981 = _2934;
                _2982 = _324;
                _2983 = _2938;
                _2984 = _2910;
                _2985 = _2914;
                _2986 = _2918;
                _2987 = _2922;
              }
            } else {
              _2972 = 0.0f;
              _2973 = 0.0f;
              _2974 = 0.0f;
              _2975 = 0.0f;
              _2976 = 0.0f;
              _2977 = 0.0h;
              _2978 = 0.0h;
              _2979 = 0.0h;
              _2980 = 0.0h;
              _2981 = 0;
              _2982 = 0.0f;
              _2983 = 0;
              _2984 = +1.#INF;
              _2985 = +1.#INF;
              _2986 = +1.#INF;
              _2987 = +1.#INF;
            }
          } else {
            _2972 = 0.0f;
            _2973 = 0.0f;
            _2974 = 0.0f;
            _2975 = 0.0f;
            _2976 = 0.0f;
            _2977 = 0.0h;
            _2978 = 0.0h;
            _2979 = 0.0h;
            _2980 = 0.0h;
            _2981 = 0;
            _2982 = 0.0f;
            _2983 = 0;
            _2984 = +1.#INF;
            _2985 = +1.#INF;
            _2986 = +1.#INF;
            _2987 = +1.#INF;
          }
        } else {
          _1768 = _1571;
          _1769 = _1586;
          if (_330 < 48.0f) {
            _1774 = __3__37__0__0__g_indirectDrawParametersBuffer[_drawIndex]._bindlessMaterialParametersViewIndex;
            if (!(((BindlessParameters_MaterialOverrideParametersTree[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1774 < (uint)170000), _1774, 0))) + (uint)(0))))].BindlessParameters_MaterialOverrideParametersTree._materialInfo) & 512) == 0)) {
              _1790 = (saturate(_treeParams.y) * 0.9424779f);
            } else {
              _1790 = 0.9424779f;
            }
            if ((uint)((int)(_115 & 15) + (int)(-1)) < (uint)2) {
              _1805 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
              _1806 = (frac(_105) * 2.0f) + -1.0f;
              _1807 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
              _1809 = rsqrt(dot(float3(_1805, _1806, _1807), float3(_1805, _1806, _1807)));  // [sem: invLength]
              _1810 = _1809 * _1805;
              _1811 = _1809 * _1806;
              _1812 = _1807 * _1809;
              _1815 = mad(_216, _1811, mad(_124, _1812, (_1810 * _118)));
              _1818 = mad(_218, _1811, mad(_126, _1812, (_1810 * _120)));
              _1821 = mad(_220, _1811, mad(_128, _1812, (_1810 * _122)));
              _1823 = rsqrt(dot(float3(_1815, _1818, _1821), float3(_1815, _1818, _1821)));  // [sem: invLength]
              _1824 = _1823 * _1815;
              _1825 = _1823 * _1818;
              _1826 = _1823 * _1821;
              _1833 = _renderingOriginPos.y - _viewPos.y;
              _1840 = (int)(uint)((int)(((_1833 + -2.0f) < _1616) && ((_renderingOriginPos.w == 0.0f) && ((_1833 + 1.0f) > _1616))));
              _1850 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _1615;
              _1851 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _1616;
              _1852 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _1617;
              _1868 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
              _1872 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
              _1874 = (saturate(_1868) == _1868);
              if (_1874) {
                [branch]
                if (saturate(_1872) == _1872) {
                  // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                  _1881 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                  if (_1881.x < 1.0f) {
                    _1913 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                  } else {
                    _1913 = 0;
                  }
                  if ((_1881.y < 1.0f) && (_1881.y > 0.0f)) {
                    _1946 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _1913);
                  } else {
                    _1946 = 0;
                  }
                  _1949 = ((int)(_1946) | (int)(_1840));
                } else {
                  _1949 = _1840;
                }
              } else {
                _1949 = _1840;
              }
              if (!(_1949 == 0)) {
                _1959 = (_viewPos.x + _1615) - _currSceneTrailInteraction._trailUpdatedPosition.x;
                _1960 = (_viewPos.y + _1616) - _currSceneTrailInteraction._trailUpdatedPosition.y;
                _1961 = (_viewPos.z + _1617) - _currSceneTrailInteraction._trailUpdatedPosition.z;
                _1977 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
                _1981 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
                if (saturate(_1977) == _1977) {
                  [branch]
                  if (saturate(_1981) == _1981) {
                    // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                    _1990 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1977, _1981), 0.0f);
                    _1996 = (_1990.x * 2.0f) + -1.0f;
                    _1997 = (_1990.y * 2.0f) + -1.0f;
                    _1999 = rsqrt(dot(float2(_1996, _1997), float2(_1996, _1997)));  // [sem: invLength]
                    _2000 = _1996 * _1999;
                    _2001 = _1997 * _1999;
                    _2002 = saturate(_1990.w);  // [sem: expr_sat]
                    if (_2002 > 0.0f) {
                      _2006 = sin(_time.x * 7.0f);
                      _2011 = -0.0f - (_1825 * _2001);
                      _2014 = (_2001 * _1824) - (_2000 * _1826);
                      _2015 = _2000 * _1825;
                      _2017 = rsqrt(dot(float3(_2011, _2014, _2015), float3(_2011, _2014, _2015)));  // [sem: invLength]
                      _2018 = _2017 * _2011;
                      _2019 = _2017 * _2014;
                      _2020 = _2017 * _2015;
                      _2022 = (_2002 * _1790) * (lerp(_2006, 1.0f, _2002));
                      _2028 = dot(float3(_2018, _2019, _2020), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                      _2032 = (_2018 * _2028) + _1615;
                      _2033 = (_2019 * _2028) + _1616;
                      _2034 = (_2020 * _2028) + _1617;
                      _2035 = _1570 - _2032;
                      _2036 = _1768 - _2033;
                      _2037 = _1572 - _2034;
                      _2047 = sin(_2022);
                      _2048 = cos(_2022);
                      _2065 = (((_2032 - _1570) + (_2035 * _2048)) + (((_2036 * _2020) - (_2037 * _2019)) * _2047));
                      _2066 = (((_2033 - _1768) + (_2036 * _2048)) + (((_2037 * _2018) - (_2035 * _2020)) * _2047));
                      _2067 = (((_2034 - _1572) + (_2037 * _2048)) + (((_2035 * _2019) - (_2036 * _2018)) * _2047));
                    } else {
                      _2065 = 0.0f;
                      _2066 = 0.0f;
                      _2067 = 0.0f;
                    }
                  } else {
                    _2065 = 0.0f;
                    _2066 = 0.0f;
                    _2067 = 0.0f;
                  }
                } else {
                  _2065 = 0.0f;
                  _2066 = 0.0f;
                  _2067 = 0.0f;
                }
              } else {
                _2065 = 0.0f;
                _2066 = 0.0f;
                _2067 = 0.0f;
              }
              if (_1874) {
                [branch]
                if (saturate(_1872) == _1872) {
                  // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
                  _2080 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
                  if (_2080.x < 1.0f) {
                    _2112 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
                  } else {
                    _2112 = 0;
                  }
                  if ((_2080.y < 1.0f) && (_2080.y > 0.0f)) {
                    _2145 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _2112);
                  } else {
                    _2145 = 0;
                  }
                  _2148 = ((int)(_2145) | (int)(_1840));
                } else {
                  _2148 = _1840;
                }
              } else {
                _2148 = _1840;
              }
              if (!(_2148 == 0)) {
                _2158 = (_viewPos.x + _1615) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
                _2159 = (_viewPos.y + _1616) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
                _2160 = (_viewPos.z + _1617) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
                _2176 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
                _2180 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
                if (saturate(_2176) == _2176) {
                  [branch]
                  if (saturate(_2180) == _2180) {
                    // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                    _2189 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2176, _2180), 0.0f);
                    _2195 = (_2189.x * 2.0f) + -1.0f;
                    _2196 = (_2189.y * 2.0f) + -1.0f;
                    _2198 = rsqrt(dot(float2(_2195, _2196), float2(_2195, _2196)));  // [sem: invLength]
                    _2199 = _2195 * _2198;
                    _2200 = _2196 * _2198;
                    _2201 = saturate(_2189.w);  // [sem: expr_sat]
                    if (_2201 > 0.0f) {
                      _2205 = sin(_time.y * 7.0f);
                      _2210 = -0.0f - (_1825 * _2200);
                      _2213 = (_2200 * _1824) - (_2199 * _1826);
                      _2214 = _2199 * _1825;
                      _2216 = rsqrt(dot(float3(_2210, _2213, _2214), float3(_2210, _2213, _2214)));  // [sem: invLength]
                      _2217 = _2216 * _2210;
                      _2218 = _2216 * _2213;
                      _2219 = _2216 * _2214;
                      _2221 = (_2201 * _1790) * (lerp(_2205, 1.0f, _2201));
                      _2227 = dot(float3(_2217, _2218, _2219), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                      _2231 = (_2217 * _2227) + _1615;
                      _2232 = (_2218 * _2227) + _1616;
                      _2233 = (_2219 * _2227) + _1617;
                      _2234 = _1570 - _2231;
                      _2235 = _1768 - _2232;
                      _2236 = _1572 - _2233;
                      _2246 = sin(_2221);
                      _2247 = cos(_2221);
                      _2264 = (((_2231 - _1570) + (_2234 * _2247)) + (((_2235 * _2219) - (_2236 * _2218)) * _2246));
                      _2265 = (((_2232 - _1768) + (_2235 * _2247)) + (((_2236 * _2217) - (_2234 * _2219)) * _2246));
                      _2266 = (((_2233 - _1572) + (_2236 * _2247)) + (((_2234 * _2218) - (_2235 * _2217)) * _2246));
                    } else {
                      _2264 = 0.0f;
                      _2265 = 0.0f;
                      _2266 = 0.0f;
                    }
                  } else {
                    _2264 = 0.0f;
                    _2265 = 0.0f;
                    _2266 = 0.0f;
                  }
                } else {
                  _2264 = 0.0f;
                  _2265 = 0.0f;
                  _2266 = 0.0f;
                }
              } else {
                _2264 = 0.0f;
                _2265 = 0.0f;
                _2266 = 0.0f;
              }
              _2274 = ((_2264 * _336) + _1585);
              _2275 = ((_2265 * _336) + _1769);
              _2276 = ((_2266 * _336) + _1587);
              _2277 = ((_2065 * _336) + _1570);
              _2278 = ((_2066 * _336) + _1768);
              _2279 = ((_2067 * _336) + _1572);
            } else {
              _2274 = _1585;
              _2275 = _1769;
              _2276 = _1587;
              _2277 = _1570;
              _2278 = _1768;
              _2279 = _1572;
            }
            _2845 = _2277;
            _2846 = _2278;
            _2847 = _2279;
            _2848 = _2274;
            _2849 = _2275;
            _2850 = _2276;
          } else {
            _2845 = _1570;
            _2846 = _1768;
            _2847 = _1572;
            _2848 = _1585;
            _2849 = _1769;
            _2850 = _1587;
          }
          _2874 = mad((_viewProjRelativePrev[0].z), _2850, mad((_viewProjRelativePrev[0].y), _2849, ((_viewProjRelativePrev[0].x) * _2848))) + (_viewProjRelativePrev[0].w);
          _2878 = mad((_viewProjRelativePrev[1].z), _2850, mad((_viewProjRelativePrev[1].y), _2849, ((_viewProjRelativePrev[1].x) * _2848))) + (_viewProjRelativePrev[1].w);
          _2882 = mad((_viewProjRelativePrev[2].z), _2850, mad((_viewProjRelativePrev[2].y), _2849, ((_viewProjRelativePrev[2].x) * _2848))) + (_viewProjRelativePrev[2].w);
          _2886 = mad((_viewProjRelativePrev[3].z), _2850, mad((_viewProjRelativePrev[3].y), _2849, ((_viewProjRelativePrev[3].x) * _2848))) + (_viewProjRelativePrev[3].w);
          _2910 = mad((_viewProjRelative[0].z), _2847, mad((_viewProjRelative[0].y), _2846, ((_viewProjRelative[0].x) * _2845))) + (_viewProjRelative[0].w);
          _2914 = mad((_viewProjRelative[1].z), _2847, mad((_viewProjRelative[1].y), _2846, ((_viewProjRelative[1].x) * _2845))) + (_viewProjRelative[1].w);
          _2918 = mad((_viewProjRelative[2].z), _2847, mad((_viewProjRelative[2].y), _2846, ((_viewProjRelative[2].x) * _2845))) + (_viewProjRelative[2].w);
          _2922 = mad((_viewProjRelative[3].z), _2847, mad((_viewProjRelative[3].y), _2846, ((_viewProjRelative[3].x) * _2845))) + (_viewProjRelative[3].w);
          _2924 = rsqrt(dot(float3(_1590, _1593, _1596), float3(_1590, _1593, _1596)));  // [sem: invLength]
          _2928 = half(_2924 * _1590);
          _2929 = half(_2924 * _1593);
          _2930 = half(_2924 * _1596);
          _2933 = half((((float)((uint16_t)((int16_t)(_71 & 255)))) * 0.003921569f) * min(2.0f, _140));
          _2934 = (int)(_drawIndex) | (int)(-16777216);
          _2938 = select((_variableRateShadingParams.x > 0.0f), 5, 0);
          if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
            if (sqrt(((_2846 * _2846) + (_2845 * _2845)) + (_2847 * _2847)) < 4.0f) {
              __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _2953);
              if ((uint)_2953 < (uint)1024) {
                TreeSurfacePositionData __struct_store_2;
                __struct_store_2._worldPos = float4((_viewPos.x + _2845), (_viewPos.y + _2846), (_viewPos.z + _2847), 1.0f);
                __struct_store_2._worldPosPrev = float4((_viewPosPrev.x + _2848), (_viewPosPrev.y + _2849), (_viewPosPrev.z + _2850), 1.0f);
                __3__39__0__1__g_treeSurfacePositionsBufferUAV[_2953] = __struct_store_2;
                _2972 = _187;
                _2973 = _2874;
                _2974 = _2878;
                _2975 = _2882;
                _2976 = _2886;
                _2977 = _2928;
                _2978 = _2929;
                _2979 = _2930;
                _2980 = _2933;
                _2981 = _2934;
                _2982 = _324;
                _2983 = _2938;
                _2984 = _2910;
                _2985 = _2914;
                _2986 = _2918;
                _2987 = _2922;
              } else {
                _2972 = _187;
                _2973 = _2874;
                _2974 = _2878;
                _2975 = _2882;
                _2976 = _2886;
                _2977 = _2928;
                _2978 = _2929;
                _2979 = _2930;
                _2980 = _2933;
                _2981 = _2934;
                _2982 = _324;
                _2983 = _2938;
                _2984 = _2910;
                _2985 = _2914;
                _2986 = _2918;
                _2987 = _2922;
              }
            } else {
              _2972 = _187;
              _2973 = _2874;
              _2974 = _2878;
              _2975 = _2882;
              _2976 = _2886;
              _2977 = _2928;
              _2978 = _2929;
              _2979 = _2930;
              _2980 = _2933;
              _2981 = _2934;
              _2982 = _324;
              _2983 = _2938;
              _2984 = _2910;
              _2985 = _2914;
              _2986 = _2918;
              _2987 = _2922;
            }
          } else {
            _2972 = _187;
            _2973 = _2874;
            _2974 = _2878;
            _2975 = _2882;
            _2976 = _2886;
            _2977 = _2928;
            _2978 = _2929;
            _2979 = _2930;
            _2980 = _2933;
            _2981 = _2934;
            _2982 = _324;
            _2983 = _2938;
            _2984 = _2910;
            _2985 = _2914;
            _2986 = _2918;
            _2987 = _2922;
          }
        }
      }
    } else {
      _1768 = _1571;
      _1769 = _1586;
      if (_330 < 48.0f) {
        _1774 = __3__37__0__0__g_indirectDrawParametersBuffer[_drawIndex]._bindlessMaterialParametersViewIndex;
        if (!(((BindlessParameters_MaterialOverrideParametersTree[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_1774 < (uint)170000), _1774, 0))) + (uint)(0))))].BindlessParameters_MaterialOverrideParametersTree._materialInfo) & 512) == 0)) {
          _1790 = (saturate(_treeParams.y) * 0.9424779f);
        } else {
          _1790 = 0.9424779f;
        }
        if ((uint)((int)(_115 & 15) + (int)(-1)) < (uint)2) {
          _1805 = (frac(_105 * 0.0625f) * 2.0f) + -1.0f;
          _1806 = (frac(_105) * 2.0f) + -1.0f;
          _1807 = (frac(_105 * 16.0f) * 2.0f) + -1.0f;
          _1809 = rsqrt(dot(float3(_1805, _1806, _1807), float3(_1805, _1806, _1807)));  // [sem: invLength]
          _1810 = _1809 * _1805;
          _1811 = _1809 * _1806;
          _1812 = _1807 * _1809;
          _1815 = mad(_216, _1811, mad(_124, _1812, (_1810 * _118)));
          _1818 = mad(_218, _1811, mad(_126, _1812, (_1810 * _120)));
          _1821 = mad(_220, _1811, mad(_128, _1812, (_1810 * _122)));
          _1823 = rsqrt(dot(float3(_1815, _1818, _1821), float3(_1815, _1818, _1821)));  // [sem: invLength]
          _1824 = _1823 * _1815;
          _1825 = _1823 * _1818;
          _1826 = _1823 * _1821;
          _1833 = _renderingOriginPos.y - _viewPos.y;
          _1840 = (int)(uint)((int)(((_1833 + -2.0f) < _1616) && ((_renderingOriginPos.w == 0.0f) && ((_1833 + 1.0f) > _1616))));
          _1850 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _1615;
          _1851 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _1616;
          _1852 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _1617;
          _1868 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
          _1872 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _1852, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _1851, (_1850 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
          _1874 = (saturate(_1868) == _1868);
          if (_1874) {
            [branch]
            if (saturate(_1872) == _1872) {
              // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
              _1881 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
              if (_1881.x < 1.0f) {
                _1913 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
              } else {
                _1913 = 0;
              }
              if ((_1881.y < 1.0f) && (_1881.y > 0.0f)) {
                _1946 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _1881.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _1913);
              } else {
                _1946 = 0;
              }
              _1949 = ((int)(_1946) | (int)(_1840));
            } else {
              _1949 = _1840;
            }
          } else {
            _1949 = _1840;
          }
          if (!(_1949 == 0)) {
            _1959 = (_viewPos.x + _1615) - _currSceneTrailInteraction._trailUpdatedPosition.x;
            _1960 = (_viewPos.y + _1616) - _currSceneTrailInteraction._trailUpdatedPosition.y;
            _1961 = (_viewPos.z + _1617) - _currSceneTrailInteraction._trailUpdatedPosition.z;
            _1977 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
            _1981 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _1961, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _1960, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _1959))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
            if (saturate(_1977) == _1977) {
              [branch]
              if (saturate(_1981) == _1981) {
                // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                _1990 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1977, _1981), 0.0f);
                _1996 = (_1990.x * 2.0f) + -1.0f;
                _1997 = (_1990.y * 2.0f) + -1.0f;
                _1999 = rsqrt(dot(float2(_1996, _1997), float2(_1996, _1997)));  // [sem: invLength]
                _2000 = _1996 * _1999;
                _2001 = _1997 * _1999;
                _2002 = saturate(_1990.w);  // [sem: expr_sat]
                if (_2002 > 0.0f) {
                  _2006 = sin(_time.x * 7.0f);
                  _2011 = -0.0f - (_1825 * _2001);
                  _2014 = (_2001 * _1824) - (_2000 * _1826);
                  _2015 = _2000 * _1825;
                  _2017 = rsqrt(dot(float3(_2011, _2014, _2015), float3(_2011, _2014, _2015)));  // [sem: invLength]
                  _2018 = _2017 * _2011;
                  _2019 = _2017 * _2014;
                  _2020 = _2017 * _2015;
                  _2022 = (_2002 * _1790) * (lerp(_2006, 1.0f, _2002));
                  _2028 = dot(float3(_2018, _2019, _2020), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                  _2032 = (_2018 * _2028) + _1615;
                  _2033 = (_2019 * _2028) + _1616;
                  _2034 = (_2020 * _2028) + _1617;
                  _2035 = _1570 - _2032;
                  _2036 = _1768 - _2033;
                  _2037 = _1572 - _2034;
                  _2047 = sin(_2022);
                  _2048 = cos(_2022);
                  _2065 = (((_2032 - _1570) + (_2035 * _2048)) + (((_2036 * _2020) - (_2037 * _2019)) * _2047));
                  _2066 = (((_2033 - _1768) + (_2036 * _2048)) + (((_2037 * _2018) - (_2035 * _2020)) * _2047));
                  _2067 = (((_2034 - _1572) + (_2037 * _2048)) + (((_2035 * _2019) - (_2036 * _2018)) * _2047));
                } else {
                  _2065 = 0.0f;
                  _2066 = 0.0f;
                  _2067 = 0.0f;
                }
              } else {
                _2065 = 0.0f;
                _2066 = 0.0f;
                _2067 = 0.0f;
              }
            } else {
              _2065 = 0.0f;
              _2066 = 0.0f;
              _2067 = 0.0f;
            }
          } else {
            _2065 = 0.0f;
            _2066 = 0.0f;
            _2067 = 0.0f;
          }
          if (_1874) {
            [branch]
            if (saturate(_1872) == _1872) {
              // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
              _2080 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_1868, _1872), 0.0f);
              if (_2080.x < 1.0f) {
                _2112 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < _1616)));
              } else {
                _2112 = 0;
              }
              if ((_2080.y < 1.0f) && (_2080.y > 0.0f)) {
                _2145 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2080.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _1872, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _1868))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > _1616))) & _2112);
              } else {
                _2145 = 0;
              }
              _2148 = ((int)(_2145) | (int)(_1840));
            } else {
              _2148 = _1840;
            }
          } else {
            _2148 = _1840;
          }
          if (!(_2148 == 0)) {
            _2158 = (_viewPos.x + _1615) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
            _2159 = (_viewPos.y + _1616) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
            _2160 = (_viewPos.z + _1617) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
            _2176 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
            _2180 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2160, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2159, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2158))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
            if (saturate(_2176) == _2176) {
              [branch]
              if (saturate(_2180) == _2180) {
                // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                _2189 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2176, _2180), 0.0f);
                _2195 = (_2189.x * 2.0f) + -1.0f;
                _2196 = (_2189.y * 2.0f) + -1.0f;
                _2198 = rsqrt(dot(float2(_2195, _2196), float2(_2195, _2196)));  // [sem: invLength]
                _2199 = _2195 * _2198;
                _2200 = _2196 * _2198;
                _2201 = saturate(_2189.w);  // [sem: expr_sat]
                if (_2201 > 0.0f) {
                  _2205 = sin(_time.y * 7.0f);
                  _2210 = -0.0f - (_1825 * _2200);
                  _2213 = (_2200 * _1824) - (_2199 * _1826);
                  _2214 = _2199 * _1825;
                  _2216 = rsqrt(dot(float3(_2210, _2213, _2214), float3(_2210, _2213, _2214)));  // [sem: invLength]
                  _2217 = _2216 * _2210;
                  _2218 = _2216 * _2213;
                  _2219 = _2216 * _2214;
                  _2221 = (_2201 * _1790) * (lerp(_2205, 1.0f, _2201));
                  _2227 = dot(float3(_2217, _2218, _2219), float3(((_1560 - _1605) * _140), (_1768 - _1616), ((_1566 - _1611) * _140)));
                  _2231 = (_2217 * _2227) + _1615;
                  _2232 = (_2218 * _2227) + _1616;
                  _2233 = (_2219 * _2227) + _1617;
                  _2234 = _1570 - _2231;
                  _2235 = _1768 - _2232;
                  _2236 = _1572 - _2233;
                  _2246 = sin(_2221);
                  _2247 = cos(_2221);
                  _2264 = (((_2231 - _1570) + (_2234 * _2247)) + (((_2235 * _2219) - (_2236 * _2218)) * _2246));
                  _2265 = (((_2232 - _1768) + (_2235 * _2247)) + (((_2236 * _2217) - (_2234 * _2219)) * _2246));
                  _2266 = (((_2233 - _1572) + (_2236 * _2247)) + (((_2234 * _2218) - (_2235 * _2217)) * _2246));
                } else {
                  _2264 = 0.0f;
                  _2265 = 0.0f;
                  _2266 = 0.0f;
                }
              } else {
                _2264 = 0.0f;
                _2265 = 0.0f;
                _2266 = 0.0f;
              }
            } else {
              _2264 = 0.0f;
              _2265 = 0.0f;
              _2266 = 0.0f;
            }
          } else {
            _2264 = 0.0f;
            _2265 = 0.0f;
            _2266 = 0.0f;
          }
          _2274 = ((_2264 * _336) + _1585);
          _2275 = ((_2265 * _336) + _1769);
          _2276 = ((_2266 * _336) + _1587);
          _2277 = ((_2065 * _336) + _1570);
          _2278 = ((_2066 * _336) + _1768);
          _2279 = ((_2067 * _336) + _1572);
        } else {
          _2274 = _1585;
          _2275 = _1769;
          _2276 = _1587;
          _2277 = _1570;
          _2278 = _1768;
          _2279 = _1572;
        }
        _2282 = rsqrt(dot(float3(_124, _126, _128), float3(_124, _126, _128)));  // [sem: invLength]
        _2283 = _2282 * _124;
        _2284 = _2282 * _126;
        _2285 = _2282 * _128;
        _2297 = (_viewPos.x - _currSceneTrailHeight._trailUpdatedPosition.x) + _151;
        _2298 = (_viewPos.y - _currSceneTrailHeight._trailUpdatedPosition.y) + _152;
        _2299 = (_viewPos.z - _currSceneTrailHeight._trailUpdatedPosition.z) + _153;
        _2315 = mad((_currSceneTrailHeight._trailViewProjTexScale[0].z), _2299, mad((_currSceneTrailHeight._trailViewProjTexScale[0].y), _2298, (_2297 * (_currSceneTrailHeight._trailViewProjTexScale[0].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[0].w);
        _2319 = mad((_currSceneTrailHeight._trailViewProjTexScale[1].z), _2299, mad((_currSceneTrailHeight._trailViewProjTexScale[1].y), _2298, (_2297 * (_currSceneTrailHeight._trailViewProjTexScale[1].x)))) + (_currSceneTrailHeight._trailViewProjTexScale[1].w);
        __3__36__0__0__g_textureTrailHeight.GetDimensions(_2321.x, _2321.y);
        _2323 = (saturate(_2315) == _2315);
        if (!(_2323) || ((_2323) && (!(((saturate(_2319) == _2319) && (_2315 > (1.0f / ((float)((int)((int)(_2321.x))))))) && (_2319 > (1.0f / ((float)((int)((int)(_2321.y)))))))))) {
          _2416 = (_viewPos.x + _151) - _currSceneTrailInteraction._trailUpdatedPosition.x;
          _2417 = (_viewPos.y + _152) - _currSceneTrailInteraction._trailUpdatedPosition.y;
          _2418 = (_viewPos.z + _153) - _currSceneTrailInteraction._trailUpdatedPosition.z;
          _2434 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _2418, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _2417, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _2416))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
          _2438 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _2418, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _2417, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _2416))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
          if (saturate(_2434) == _2434) {
            [branch]
            if (saturate(_2438) == _2438) {
              // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
              _2447 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2434, _2438), 0.0f);
              _2453 = (_2447.x * 2.0f) + -1.0f;
              _2454 = (_2447.y * 2.0f) + -1.0f;
              _2456 = rsqrt(dot(float2(_2453, _2454), float2(_2453, _2454)));  // [sem: invLength]
              _2457 = _2453 * _2456;
              _2458 = _2454 * _2456;
              _2459 = saturate(_2447.w);  // [sem: expr_sat]
              if (_2459 > 0.0f) {
                _2472 = _2278 - _152;
                _2478 = sin(_time.x * 7.0f);
                _2483 = -0.0f - (_2284 * _2458);
                _2486 = (_2458 * _2283) - (_2457 * _2285);
                _2487 = _2457 * _2284;
                _2489 = rsqrt(dot(float3(_2483, _2486, _2487), float3(_2483, _2486, _2487)));  // [sem: invLength]
                _2490 = _2489 * _2483;
                _2491 = _2489 * _2486;
                _2492 = _2489 * _2487;
                _2497 = ((((_2459 * 0.9424779f) * (1.0f / exp2(log2(max((_224 + -1.5f), 1.0f)) * 1.8f))) * max((_2447.z * 2.0f), 1.0f)) * saturate((abs(_2472) * 0.25f) - (_224 * 0.03f))) * (lerp(_2478, 1.0f, _2459));
                _2500 = dot(float3(_2490, _2491, _2492), float3((_2277 - _151), _2472, (_2279 - _153)));
                _2504 = (_2490 * _2500) + _151;
                _2505 = (_2491 * _2500) + _152;
                _2506 = (_2492 * _2500) + _153;
                _2507 = _2277 - _2504;
                _2508 = _2278 - _2505;
                _2509 = _2279 - _2506;
                _2519 = sin(_2497);
                _2520 = cos(_2497);
                _2530 = cos(_time.x * 10.0f);
                _2533 = ((cos(_time.x * 2.0f) - _2530) * _2459) + _2530;
                _2542 = (frac(_109 * 0.0625f) * 2.0f) + -1.0f;
                _2543 = (frac(_109) * 2.0f) + -1.0f;
                _2544 = (frac(_109 * 16.0f) * 2.0f) + -1.0f;
                _2552 = (_2459 * _108) * (0.6f - (_2459 * 0.40000004f));
                _2553 = saturate(2.0f / _224) * rsqrt(dot(float3(_2542, _2543, _2544), float3(_2542, _2543, _2544)));  // [sem: expr_sat]
                _2557 = _2533 * _2552;
                _2575 = ((((_2504 - _2277) + (_2507 * _2520)) + (((_2508 * _2492) - (_2509 * _2491)) * _2519)) + (((_2553 * _2552) * _2542) * _2533));
                _2576 = ((((_2505 - _2278) + (_2508 * _2520)) + (((_2509 * _2490) - (_2507 * _2492)) * _2519)) + ((_2553 * _2557) * _2544));
                _2577 = ((((_2506 - _2279) + (_2509 * _2520)) + (((_2507 * _2491) - (_2508 * _2490)) * _2519)) + ((_2553 * _2543) * _2557));
              } else {
                _2575 = 0.0f;
                _2576 = 0.0f;
                _2577 = 0.0f;
              }
            } else {
              _2575 = 0.0f;
              _2576 = 0.0f;
              _2577 = 0.0f;
            }
          } else {
            _2575 = 0.0f;
            _2576 = 0.0f;
            _2577 = 0.0f;
          }
        } else {
          // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
          _2339 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2315, _2319), 0.0f);
          if (_2339.x < 1.0f) {
            _2372 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2339.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2339.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < (_152 + 1.0f))));
          } else {
            _2372 = 1;
          }
          if ((_2339.y < 1.0f) && (_2339.y > 0.0f)) {
            _2406 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2339.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2339.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > (_152 + 1.0f)))) & _2372);
          } else {
            _2406 = _2372;
          }
          if (!(_2406 == 0)) {
            _2416 = (_viewPos.x + _151) - _currSceneTrailInteraction._trailUpdatedPosition.x;
            _2417 = (_viewPos.y + _152) - _currSceneTrailInteraction._trailUpdatedPosition.y;
            _2418 = (_viewPos.z + _153) - _currSceneTrailInteraction._trailUpdatedPosition.z;
            _2434 = mad((_currSceneTrailInteraction._trailViewProjTexScale[0].z), _2418, mad((_currSceneTrailInteraction._trailViewProjTexScale[0].y), _2417, ((_currSceneTrailInteraction._trailViewProjTexScale[0].x) * _2416))) + (_currSceneTrailInteraction._trailViewProjTexScale[0].w);
            _2438 = mad((_currSceneTrailInteraction._trailViewProjTexScale[1].z), _2418, mad((_currSceneTrailInteraction._trailViewProjTexScale[1].y), _2417, ((_currSceneTrailInteraction._trailViewProjTexScale[1].x) * _2416))) + (_currSceneTrailInteraction._trailViewProjTexScale[1].w);
            if (saturate(_2434) == _2434) {
              [branch]
              if (saturate(_2438) == _2438) {
                // [sem: _3__36__0__0__g_textureTrailInteraction_sampleLod]
                _2447 = __3__36__0__0__g_textureTrailInteraction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2434, _2438), 0.0f);
                _2453 = (_2447.x * 2.0f) + -1.0f;
                _2454 = (_2447.y * 2.0f) + -1.0f;
                _2456 = rsqrt(dot(float2(_2453, _2454), float2(_2453, _2454)));  // [sem: invLength]
                _2457 = _2453 * _2456;
                _2458 = _2454 * _2456;
                _2459 = saturate(_2447.w);  // [sem: expr_sat]
                if (_2459 > 0.0f) {
                  _2472 = _2278 - _152;
                  _2478 = sin(_time.x * 7.0f);
                  _2483 = -0.0f - (_2284 * _2458);
                  _2486 = (_2458 * _2283) - (_2457 * _2285);
                  _2487 = _2457 * _2284;
                  _2489 = rsqrt(dot(float3(_2483, _2486, _2487), float3(_2483, _2486, _2487)));  // [sem: invLength]
                  _2490 = _2489 * _2483;
                  _2491 = _2489 * _2486;
                  _2492 = _2489 * _2487;
                  _2497 = ((((_2459 * 0.9424779f) * (1.0f / exp2(log2(max((_224 + -1.5f), 1.0f)) * 1.8f))) * max((_2447.z * 2.0f), 1.0f)) * saturate((abs(_2472) * 0.25f) - (_224 * 0.03f))) * (lerp(_2478, 1.0f, _2459));
                  _2500 = dot(float3(_2490, _2491, _2492), float3((_2277 - _151), _2472, (_2279 - _153)));
                  _2504 = (_2490 * _2500) + _151;
                  _2505 = (_2491 * _2500) + _152;
                  _2506 = (_2492 * _2500) + _153;
                  _2507 = _2277 - _2504;
                  _2508 = _2278 - _2505;
                  _2509 = _2279 - _2506;
                  _2519 = sin(_2497);
                  _2520 = cos(_2497);
                  _2530 = cos(_time.x * 10.0f);
                  _2533 = ((cos(_time.x * 2.0f) - _2530) * _2459) + _2530;
                  _2542 = (frac(_109 * 0.0625f) * 2.0f) + -1.0f;
                  _2543 = (frac(_109) * 2.0f) + -1.0f;
                  _2544 = (frac(_109 * 16.0f) * 2.0f) + -1.0f;
                  _2552 = (_2459 * _108) * (0.6f - (_2459 * 0.40000004f));
                  _2553 = saturate(2.0f / _224) * rsqrt(dot(float3(_2542, _2543, _2544), float3(_2542, _2543, _2544)));  // [sem: expr_sat]
                  _2557 = _2533 * _2552;
                  _2575 = ((((_2504 - _2277) + (_2507 * _2520)) + (((_2508 * _2492) - (_2509 * _2491)) * _2519)) + (((_2553 * _2552) * _2542) * _2533));
                  _2576 = ((((_2505 - _2278) + (_2508 * _2520)) + (((_2509 * _2490) - (_2507 * _2492)) * _2519)) + ((_2553 * _2557) * _2544));
                  _2577 = ((((_2506 - _2279) + (_2509 * _2520)) + (((_2507 * _2491) - (_2508 * _2490)) * _2519)) + ((_2553 * _2543) * _2557));
                } else {
                  _2575 = 0.0f;
                  _2576 = 0.0f;
                  _2577 = 0.0f;
                }
              } else {
                _2575 = 0.0f;
                _2576 = 0.0f;
                _2577 = 0.0f;
              }
            } else {
              _2575 = 0.0f;
              _2576 = 0.0f;
              _2577 = 0.0f;
            }
          } else {
            _2575 = 0.0f;
            _2576 = 0.0f;
            _2577 = 0.0f;
          }
        }
        if (!(_2323) || ((_2323) && (!(((saturate(_2319) == _2319) && (_2315 > (1.0f / ((float)((int)((int)(_2321.x))))))) && (_2319 > (1.0f / ((float)((int)((int)(_2321.y)))))))))) {
          _2676 = (_viewPos.x + _151) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
          _2677 = (_viewPos.y + _152) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
          _2678 = (_viewPos.z + _153) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
          _2694 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2678, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2677, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2676))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
          _2698 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2678, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2677, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2676))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
          if (saturate(_2694) == _2694) {
            [branch]
            if (saturate(_2698) == _2698) {
              // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
              _2707 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2694, _2698), 0.0f);
              _2713 = (_2707.x * 2.0f) + -1.0f;
              _2714 = (_2707.y * 2.0f) + -1.0f;
              _2716 = rsqrt(dot(float2(_2713, _2714), float2(_2713, _2714)));  // [sem: invLength]
              _2717 = _2713 * _2716;
              _2718 = _2714 * _2716;
              _2719 = saturate(_2707.w);  // [sem: expr_sat]
              if (_2719 > 0.0f) {
                _2732 = _2278 - _152;
                _2738 = sin(_time.y * 7.0f);
                _2743 = -0.0f - (_2284 * _2718);
                _2746 = (_2718 * _2283) - (_2717 * _2285);
                _2747 = _2717 * _2284;
                _2749 = rsqrt(dot(float3(_2743, _2746, _2747), float3(_2743, _2746, _2747)));  // [sem: invLength]
                _2750 = _2749 * _2743;
                _2751 = _2749 * _2746;
                _2752 = _2749 * _2747;
                _2757 = ((((_2719 * 0.9424779f) * (1.0f / exp2(log2(max((_224 + -1.5f), 1.0f)) * 1.8f))) * max((_2707.z * 2.0f), 1.0f)) * saturate((abs(_2732) * 0.25f) - (_224 * 0.03f))) * (lerp(_2738, 1.0f, _2719));
                _2760 = dot(float3(_2750, _2751, _2752), float3((_2277 - _151), _2732, (_2279 - _153)));
                _2764 = (_2750 * _2760) + _151;
                _2765 = (_2751 * _2760) + _152;
                _2766 = (_2752 * _2760) + _153;
                _2767 = _2277 - _2764;
                _2768 = _2278 - _2765;
                _2769 = _2279 - _2766;
                _2779 = sin(_2757);
                _2780 = cos(_2757);
                _2790 = cos(_time.y * 10.0f);
                _2793 = ((cos(_time.y * 2.0f) - _2790) * _2719) + _2790;
                _2802 = (frac(_109 * 0.0625f) * 2.0f) + -1.0f;
                _2803 = (frac(_109) * 2.0f) + -1.0f;
                _2804 = (frac(_109 * 16.0f) * 2.0f) + -1.0f;
                _2812 = (_2719 * _108) * (0.6f - (_2719 * 0.40000004f));
                _2813 = saturate(2.0f / _224) * rsqrt(dot(float3(_2802, _2803, _2804), float3(_2802, _2803, _2804)));  // [sem: expr_sat]
                _2817 = _2793 * _2812;
                _2835 = ((((_2764 - _2277) + (_2767 * _2780)) + (((_2768 * _2752) - (_2769 * _2751)) * _2779)) + (((_2813 * _2812) * _2802) * _2793));
                _2836 = ((((_2765 - _2278) + (_2768 * _2780)) + (((_2769 * _2750) - (_2767 * _2752)) * _2779)) + ((_2813 * _2817) * _2804));
                _2837 = ((((_2766 - _2279) + (_2769 * _2780)) + (((_2767 * _2751) - (_2768 * _2750)) * _2779)) + ((_2813 * _2803) * _2817));
              } else {
                _2835 = 0.0f;
                _2836 = 0.0f;
                _2837 = 0.0f;
              }
            } else {
              _2835 = 0.0f;
              _2836 = 0.0f;
              _2837 = 0.0f;
            }
          } else {
            _2835 = 0.0f;
            _2836 = 0.0f;
            _2837 = 0.0f;
          }
        } else {
          // [sem: _3__36__0__0__g_textureTrailHeight_sampleLod]
          _2599 = __3__36__0__0__g_textureTrailHeight.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2315, _2319), 0.0f);
          if (_2599.x < 1.0f) {
            _2632 = ((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + -1.0f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2599.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2599.x, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) < (_152 + 1.0f))));
          } else {
            _2632 = 1;
          }
          if ((_2599.y < 1.0f) && (_2599.y > 0.0f)) {
            _2666 = (((int)(uint)((int)((((_currSceneTrailHeight._trailUpdatedPosition.y + 0.2f) - _viewPos.y) + ((mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].z), _2599.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[1].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[1].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[1].w)) / (mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].z), _2599.y, mad((_currSceneTrailHeight._trailInvViewProjTexScale[3].y), _2319, ((_currSceneTrailHeight._trailInvViewProjTexScale[3].x) * _2315))) + (_currSceneTrailHeight._trailInvViewProjTexScale[3].w)))) > (_152 + 1.0f)))) & _2632);
          } else {
            _2666 = _2632;
          }
          if (!(_2666 == 0)) {
            _2676 = (_viewPos.x + _151) - _prevSceneTrailInteraction._trailUpdatedPosition.x;
            _2677 = (_viewPos.y + _152) - _prevSceneTrailInteraction._trailUpdatedPosition.y;
            _2678 = (_viewPos.z + _153) - _prevSceneTrailInteraction._trailUpdatedPosition.z;
            _2694 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].z), _2678, mad((_prevSceneTrailInteraction._trailViewProjTexScale[0].y), _2677, ((_prevSceneTrailInteraction._trailViewProjTexScale[0].x) * _2676))) + (_prevSceneTrailInteraction._trailViewProjTexScale[0].w);
            _2698 = mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].z), _2678, mad((_prevSceneTrailInteraction._trailViewProjTexScale[1].y), _2677, ((_prevSceneTrailInteraction._trailViewProjTexScale[1].x) * _2676))) + (_prevSceneTrailInteraction._trailViewProjTexScale[1].w);
            if (saturate(_2694) == _2694) {
              [branch]
              if (saturate(_2698) == _2698) {
                // [sem: _3__36__0__0__g_textureTrailInteractionPrev_sampleLod]
                _2707 = __3__36__0__0__g_textureTrailInteractionPrev.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2694, _2698), 0.0f);
                _2713 = (_2707.x * 2.0f) + -1.0f;
                _2714 = (_2707.y * 2.0f) + -1.0f;
                _2716 = rsqrt(dot(float2(_2713, _2714), float2(_2713, _2714)));  // [sem: invLength]
                _2717 = _2713 * _2716;
                _2718 = _2714 * _2716;
                _2719 = saturate(_2707.w);  // [sem: expr_sat]
                if (_2719 > 0.0f) {
                  _2732 = _2278 - _152;
                  _2738 = sin(_time.y * 7.0f);
                  _2743 = -0.0f - (_2284 * _2718);
                  _2746 = (_2718 * _2283) - (_2717 * _2285);
                  _2747 = _2717 * _2284;
                  _2749 = rsqrt(dot(float3(_2743, _2746, _2747), float3(_2743, _2746, _2747)));  // [sem: invLength]
                  _2750 = _2749 * _2743;
                  _2751 = _2749 * _2746;
                  _2752 = _2749 * _2747;
                  _2757 = ((((_2719 * 0.9424779f) * (1.0f / exp2(log2(max((_224 + -1.5f), 1.0f)) * 1.8f))) * max((_2707.z * 2.0f), 1.0f)) * saturate((abs(_2732) * 0.25f) - (_224 * 0.03f))) * (lerp(_2738, 1.0f, _2719));
                  _2760 = dot(float3(_2750, _2751, _2752), float3((_2277 - _151), _2732, (_2279 - _153)));
                  _2764 = (_2750 * _2760) + _151;
                  _2765 = (_2751 * _2760) + _152;
                  _2766 = (_2752 * _2760) + _153;
                  _2767 = _2277 - _2764;
                  _2768 = _2278 - _2765;
                  _2769 = _2279 - _2766;
                  _2779 = sin(_2757);
                  _2780 = cos(_2757);
                  _2790 = cos(_time.y * 10.0f);
                  _2793 = ((cos(_time.y * 2.0f) - _2790) * _2719) + _2790;
                  _2802 = (frac(_109 * 0.0625f) * 2.0f) + -1.0f;
                  _2803 = (frac(_109) * 2.0f) + -1.0f;
                  _2804 = (frac(_109 * 16.0f) * 2.0f) + -1.0f;
                  _2812 = (_2719 * _108) * (0.6f - (_2719 * 0.40000004f));
                  _2813 = saturate(2.0f / _224) * rsqrt(dot(float3(_2802, _2803, _2804), float3(_2802, _2803, _2804)));  // [sem: expr_sat]
                  _2817 = _2793 * _2812;
                  _2835 = ((((_2764 - _2277) + (_2767 * _2780)) + (((_2768 * _2752) - (_2769 * _2751)) * _2779)) + (((_2813 * _2812) * _2802) * _2793));
                  _2836 = ((((_2765 - _2278) + (_2768 * _2780)) + (((_2769 * _2750) - (_2767 * _2752)) * _2779)) + ((_2813 * _2817) * _2804));
                  _2837 = ((((_2766 - _2279) + (_2769 * _2780)) + (((_2767 * _2751) - (_2768 * _2750)) * _2779)) + ((_2813 * _2803) * _2817));
                } else {
                  _2835 = 0.0f;
                  _2836 = 0.0f;
                  _2837 = 0.0f;
                }
              } else {
                _2835 = 0.0f;
                _2836 = 0.0f;
                _2837 = 0.0f;
              }
            } else {
              _2835 = 0.0f;
              _2836 = 0.0f;
              _2837 = 0.0f;
            }
          } else {
            _2835 = 0.0f;
            _2836 = 0.0f;
            _2837 = 0.0f;
          }
        }
        _2845 = ((_2575 * _336) + _2277);
        _2846 = ((_2576 * _336) + _2278);
        _2847 = ((_2577 * _336) + _2279);
        _2848 = ((_2835 * _336) + _2274);
        _2849 = ((_2836 * _336) + _2275);
        _2850 = ((_2837 * _336) + _2276);
      } else {
        _2845 = _1570;
        _2846 = _1768;
        _2847 = _1572;
        _2848 = _1585;
        _2849 = _1769;
        _2850 = _1587;
      }
      _2874 = mad((_viewProjRelativePrev[0].z), _2850, mad((_viewProjRelativePrev[0].y), _2849, ((_viewProjRelativePrev[0].x) * _2848))) + (_viewProjRelativePrev[0].w);
      _2878 = mad((_viewProjRelativePrev[1].z), _2850, mad((_viewProjRelativePrev[1].y), _2849, ((_viewProjRelativePrev[1].x) * _2848))) + (_viewProjRelativePrev[1].w);
      _2882 = mad((_viewProjRelativePrev[2].z), _2850, mad((_viewProjRelativePrev[2].y), _2849, ((_viewProjRelativePrev[2].x) * _2848))) + (_viewProjRelativePrev[2].w);
      _2886 = mad((_viewProjRelativePrev[3].z), _2850, mad((_viewProjRelativePrev[3].y), _2849, ((_viewProjRelativePrev[3].x) * _2848))) + (_viewProjRelativePrev[3].w);
      _2910 = mad((_viewProjRelative[0].z), _2847, mad((_viewProjRelative[0].y), _2846, ((_viewProjRelative[0].x) * _2845))) + (_viewProjRelative[0].w);
      _2914 = mad((_viewProjRelative[1].z), _2847, mad((_viewProjRelative[1].y), _2846, ((_viewProjRelative[1].x) * _2845))) + (_viewProjRelative[1].w);
      _2918 = mad((_viewProjRelative[2].z), _2847, mad((_viewProjRelative[2].y), _2846, ((_viewProjRelative[2].x) * _2845))) + (_viewProjRelative[2].w);
      _2922 = mad((_viewProjRelative[3].z), _2847, mad((_viewProjRelative[3].y), _2846, ((_viewProjRelative[3].x) * _2845))) + (_viewProjRelative[3].w);
      _2924 = rsqrt(dot(float3(_1590, _1593, _1596), float3(_1590, _1593, _1596)));  // [sem: invLength]
      _2928 = half(_2924 * _1590);
      _2929 = half(_2924 * _1593);
      _2930 = half(_2924 * _1596);
      _2933 = half((((float)((uint16_t)((int16_t)(_71 & 255)))) * 0.003921569f) * min(2.0f, _140));
      _2934 = (int)(_drawIndex) | (int)(-16777216);
      _2938 = select((_variableRateShadingParams.x > 0.0f), 5, 0);
      if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
        if (sqrt(((_2846 * _2846) + (_2845 * _2845)) + (_2847 * _2847)) < 4.0f) {
          __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _2953);
          if ((uint)_2953 < (uint)1024) {
            TreeSurfacePositionData __struct_store_3;
            __struct_store_3._worldPos = float4((_viewPos.x + _2845), (_viewPos.y + _2846), (_viewPos.z + _2847), 1.0f);
            __struct_store_3._worldPosPrev = float4((_viewPosPrev.x + _2848), (_viewPosPrev.y + _2849), (_viewPosPrev.z + _2850), 1.0f);
            __3__39__0__1__g_treeSurfacePositionsBufferUAV[_2953] = __struct_store_3;
            _2972 = _187;
            _2973 = _2874;
            _2974 = _2878;
            _2975 = _2882;
            _2976 = _2886;
            _2977 = _2928;
            _2978 = _2929;
            _2979 = _2930;
            _2980 = _2933;
            _2981 = _2934;
            _2982 = _324;
            _2983 = _2938;
            _2984 = _2910;
            _2985 = _2914;
            _2986 = _2918;
            _2987 = _2922;
          } else {
            _2972 = _187;
            _2973 = _2874;
            _2974 = _2878;
            _2975 = _2882;
            _2976 = _2886;
            _2977 = _2928;
            _2978 = _2929;
            _2979 = _2930;
            _2980 = _2933;
            _2981 = _2934;
            _2982 = _324;
            _2983 = _2938;
            _2984 = _2910;
            _2985 = _2914;
            _2986 = _2918;
            _2987 = _2922;
          }
        } else {
          _2972 = _187;
          _2973 = _2874;
          _2974 = _2878;
          _2975 = _2882;
          _2976 = _2886;
          _2977 = _2928;
          _2978 = _2929;
          _2979 = _2930;
          _2980 = _2933;
          _2981 = _2934;
          _2982 = _324;
          _2983 = _2938;
          _2984 = _2910;
          _2985 = _2914;
          _2986 = _2918;
          _2987 = _2922;
        }
      } else {
        _2972 = _187;
        _2973 = _2874;
        _2974 = _2878;
        _2975 = _2882;
        _2976 = _2886;
        _2977 = _2928;
        _2978 = _2929;
        _2979 = _2930;
        _2980 = _2933;
        _2981 = _2934;
        _2982 = _324;
        _2983 = _2938;
        _2984 = _2910;
        _2985 = _2914;
        _2986 = _2918;
        _2987 = _2922;
      }
    }
  } else {
    _2845 = _1570;
    _2846 = _1571;
    _2847 = _1572;
    _2848 = _1585;
    _2849 = _1586;
    _2850 = _1587;
    _2874 = mad((_viewProjRelativePrev[0].z), _2850, mad((_viewProjRelativePrev[0].y), _2849, ((_viewProjRelativePrev[0].x) * _2848))) + (_viewProjRelativePrev[0].w);
    _2878 = mad((_viewProjRelativePrev[1].z), _2850, mad((_viewProjRelativePrev[1].y), _2849, ((_viewProjRelativePrev[1].x) * _2848))) + (_viewProjRelativePrev[1].w);
    _2882 = mad((_viewProjRelativePrev[2].z), _2850, mad((_viewProjRelativePrev[2].y), _2849, ((_viewProjRelativePrev[2].x) * _2848))) + (_viewProjRelativePrev[2].w);
    _2886 = mad((_viewProjRelativePrev[3].z), _2850, mad((_viewProjRelativePrev[3].y), _2849, ((_viewProjRelativePrev[3].x) * _2848))) + (_viewProjRelativePrev[3].w);
    _2910 = mad((_viewProjRelative[0].z), _2847, mad((_viewProjRelative[0].y), _2846, ((_viewProjRelative[0].x) * _2845))) + (_viewProjRelative[0].w);
    _2914 = mad((_viewProjRelative[1].z), _2847, mad((_viewProjRelative[1].y), _2846, ((_viewProjRelative[1].x) * _2845))) + (_viewProjRelative[1].w);
    _2918 = mad((_viewProjRelative[2].z), _2847, mad((_viewProjRelative[2].y), _2846, ((_viewProjRelative[2].x) * _2845))) + (_viewProjRelative[2].w);
    _2922 = mad((_viewProjRelative[3].z), _2847, mad((_viewProjRelative[3].y), _2846, ((_viewProjRelative[3].x) * _2845))) + (_viewProjRelative[3].w);
    _2924 = rsqrt(dot(float3(_1590, _1593, _1596), float3(_1590, _1593, _1596)));  // [sem: invLength]
    _2928 = half(_2924 * _1590);
    _2929 = half(_2924 * _1593);
    _2930 = half(_2924 * _1596);
    _2933 = half((((float)((uint16_t)((int16_t)(_71 & 255)))) * 0.003921569f) * min(2.0f, _140));
    _2934 = (int)(_drawIndex) | (int)(-16777216);
    _2938 = select((_variableRateShadingParams.x > 0.0f), 5, 0);
    if ((SV_VertexID != 0) && (((int)((uint)((uint)(SV_VertexID)) % (uint)(40))) == 0)) {
      if (sqrt(((_2846 * _2846) + (_2845 * _2845)) + (_2847 * _2847)) < 4.0f) {
        __3__39__0__1__g_treeSurfacePositionsCounterBufferUAV.InterlockedAdd(0, 1, _2953);
        if ((uint)_2953 < (uint)1024) {
          TreeSurfacePositionData __struct_store_4;
          __struct_store_4._worldPos = float4((_viewPos.x + _2845), (_viewPos.y + _2846), (_viewPos.z + _2847), 1.0f);
          __struct_store_4._worldPosPrev = float4((_viewPosPrev.x + _2848), (_viewPosPrev.y + _2849), (_viewPosPrev.z + _2850), 1.0f);
          __3__39__0__1__g_treeSurfacePositionsBufferUAV[_2953] = __struct_store_4;
          _2972 = _187;
          _2973 = _2874;
          _2974 = _2878;
          _2975 = _2882;
          _2976 = _2886;
          _2977 = _2928;
          _2978 = _2929;
          _2979 = _2930;
          _2980 = _2933;
          _2981 = _2934;
          _2982 = _324;
          _2983 = _2938;
          _2984 = _2910;
          _2985 = _2914;
          _2986 = _2918;
          _2987 = _2922;
        } else {
          _2972 = _187;
          _2973 = _2874;
          _2974 = _2878;
          _2975 = _2882;
          _2976 = _2886;
          _2977 = _2928;
          _2978 = _2929;
          _2979 = _2930;
          _2980 = _2933;
          _2981 = _2934;
          _2982 = _324;
          _2983 = _2938;
          _2984 = _2910;
          _2985 = _2914;
          _2986 = _2918;
          _2987 = _2922;
        }
      } else {
        _2972 = _187;
        _2973 = _2874;
        _2974 = _2878;
        _2975 = _2882;
        _2976 = _2886;
        _2977 = _2928;
        _2978 = _2929;
        _2979 = _2930;
        _2980 = _2933;
        _2981 = _2934;
        _2982 = _324;
        _2983 = _2938;
        _2984 = _2910;
        _2985 = _2914;
        _2986 = _2918;
        _2987 = _2922;
      }
    } else {
      _2972 = _187;
      _2973 = _2874;
      _2974 = _2878;
      _2975 = _2882;
      _2976 = _2886;
      _2977 = _2928;
      _2978 = _2929;
      _2979 = _2930;
      _2980 = _2933;
      _2981 = _2934;
      _2982 = _324;
      _2983 = _2938;
      _2984 = _2910;
      _2985 = _2914;
      _2986 = _2918;
      _2987 = _2922;
    }
  }
  SV_Position.x = _2984;
  SV_Position.y = _2985;
  SV_Position.z = _2986;
  SV_Position.w = _2987;
  TEXCOORD.x = float(_75);
  TEXCOORD.y = float(_76);
  TEXCOORD.z = _2972;
  TEXCOORD.w = 0.0f;
  TEXCOORD_1.x = _2973;
  TEXCOORD_1.y = _2974;
  TEXCOORD_1.z = _2975;
  TEXCOORD_1.w = _2976;
  NORMAL.x = _2977;
  NORMAL.y = _2978;
  NORMAL.z = _2979;
  NORMAL.w = _2980;
  TEXCOORD_2.x = (uint)(_2981);
  TEXCOORD_2.y = (uint)(asint(_130));
  SV_ClipDistance = _2982;
  SV_ShadingRate = (uint)(_2983);
  OutputSignature output_signature = { SV_Position, TEXCOORD, TEXCOORD_1, NORMAL, TEXCOORD_2, SV_ClipDistance, SV_ShadingRate };
  return output_signature;
}
