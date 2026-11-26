struct PostProcessUnderwaterStruct {
  uint _causticsTexture;
  uint _heatHazeLookupTexture;
  float _lightThreshHold;
  float _shaftStretchLength;
  float _shaftIntensity;
  float _shaftDecay;
  float _blurStrength;
  float _blurDecay;
  float _surfaceEdgeWidth;
  float _wobbleScale;
  float _wobbleSpeed;
  float _wobbleStrength;
  float _hazeStrength;
  float _hazeScale;
  float _hazeSpeed;
  float _chromaticAberrationStrength;
  float _chromaticAberrationFalloff;
  float _underWaterSaturation;
  float _causticsSplit;
  float _causticsStrength;
  uint _causticsTint;
  float _causticsSpeed;
  float _causticsLuminanceMaskStrength;
  float _causticsWorldScale;
  float _causticsSmallWorldScale;
  float _causticsSmallStrength;
};


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t96, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t39, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t52, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t97, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t60, space36);

Texture2D<float> __3__36__0__0__g_waterReadbackHeight : register(t104, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
  float4 _time : packoffset(c000.x);
  float4 _timeNoScale : packoffset(c001.x);
  uint4 _frameNumber : packoffset(c002.x);
  float4 _screenSizeAndInvSize : packoffset(c003.x);
  float4 _bufferSizeAndInvSize : packoffset(c004.x);
  float4 _hiZUVScaleAndInvScale : packoffset(c005.x);
  float4 _resolutionScale : packoffset(c006.x);
  float4 _temporalReprojectionParams : packoffset(c007.x);
  float4 _viewPos : packoffset(c008.x);
  float4 _viewDir : packoffset(c009.x);
  column_major float4x4 _viewProj : packoffset(c010.x);
  column_major float4x4 _viewProjNoJitter : packoffset(c014.x);
  column_major float4x4 _viewProjRelative : packoffset(c018.x);
  column_major float4x4 _viewProjRelativeNoJitter : packoffset(c022.x);
  column_major float4x4 _invViewProj : packoffset(c026.x);
  column_major float4x4 _invViewProjRelative : packoffset(c030.x);
  column_major float4x4 _invViewProjRelativeNoJitter : packoffset(c034.x);
  column_major float4x4 _viewProjRelativeOrtho : packoffset(c038.x);
  float4 _sunDirection : packoffset(c042.x);
  float4 _moonDirection : packoffset(c043.x);
  float4 _moonRight : packoffset(c044.x);
  float4 _moonUp : packoffset(c045.x);
  float4 _ssaoRandomDirection[16] : packoffset(c046.x);
  column_major float4x4 _view : packoffset(c062.x);
  column_major float4x4 _viewRelative : packoffset(c066.x);
  column_major float4x4 _viewRelativePrev : packoffset(c070.x);
  column_major float4x4 _proj : packoffset(c074.x);
  column_major float4x4 _projNoJitter : packoffset(c078.x);
  float4 _viewPosPrev : packoffset(c082.x);
  column_major float4x4 _viewProjNoJitterPrev : packoffset(c083.x);
  column_major float4x4 _viewProjRelativePrev : packoffset(c087.x);
  column_major float4x4 _viewProjRelativeNoJitterPrev : packoffset(c091.x);
  column_major float4x4 _invViewProjPrev : packoffset(c095.x);
  column_major float4x4 _invViewProjRelativePrev : packoffset(c099.x);
  column_major float4x4 _projToPrevProj : packoffset(c103.x);
  column_major float4x4 _projToPrevProjNoTranslation : packoffset(c107.x);
  column_major float4x4 _viewProjectionTexScale : packoffset(c111.x);
  float4 _temporalAAJitter : packoffset(c115.x);
  float4 _temporalAAJitterParams : packoffset(c116.x);
  float4 _frustumPlanes[6] : packoffset(c117.x);
  float4 _frustumPlanesPrev[6] : packoffset(c123.x);
  float4 _frustumCornerDirs[4] : packoffset(c129.x);
  float4 _screenPercentage : packoffset(c133.x);
  float4 _nearFarProj : packoffset(c134.x);
  float4 _renderingOriginPos : packoffset(c135.x);
  float4 _renderingOriginPosPrev : packoffset(c136.x);
  float4 _lodMaskRenderRate : packoffset(c137.x);
  float4 _terrainNormalParams : packoffset(c138.x);
  int4 _hiZMapInfo : packoffset(c139.x);
  int4 _hiZMapInfoCurrent : packoffset(c140.x);
  float4 _treeParams : packoffset(c141.x);
  uint4 _clusterSize : packoffset(c142.x);
  uint4 _globalLightParams : packoffset(c143.x);
  float4 _bevelParams : packoffset(c144.x);
  float4 _variableRateShadingParams : packoffset(c145.x);
  float4 _cavityParams : packoffset(c146.x);
  float4 _customRenderPassSizeInvSize : packoffset(c147.x);
  uint4 _impostorParams : packoffset(c148.x);
  float4 _clusterDecalSizeAndInvSize : packoffset(c149.x);
  uint4 _globalWindParams : packoffset(c150.x);
  float4 _windFluidVolumeParams : packoffset(c151.x);
  float4 _windFluidTextureParams : packoffset(c152.x);
  float4 _raytracingAccelerationStructureOrigin : packoffset(c153.x);
  float4 _debugBaseColor : packoffset(c154.x);
  float4 _debugNormal : packoffset(c155.x);
  float4 _debugMaterial : packoffset(c156.x);
  float4 _debugMultiplier : packoffset(c157.x);
  uint2 _debugBaseColor16 : packoffset(c158.x);
  uint2 _debugNormal16 : packoffset(c158.z);
  uint2 _debugMaterial16 : packoffset(c159.x);
  uint2 _debugMultiplier16 : packoffset(c159.z);
  float4 _debugCursorWorldPos : packoffset(c160.x);
  uint4 _debugRenderToggle01 : packoffset(c161.x);
  uint4 _debugTreeShapeVariation : packoffset(c162.x);
  float4 _positionBasedDynamicsParameter : packoffset(c163.x);
  float _effectiveMetallicForVelvet : packoffset(c164.x);
  float _debugCharacterSnowRate : packoffset(c164.y);
  uint _systemRandomSeed : packoffset(c164.z);
  uint _skinnedMeshDebugFlag : packoffset(c164.w);
  float4 _viewPosShifted : packoffset(c165.x);
  float4 _viewPosShiftedPrev : packoffset(c166.x);
  float4 _viewTileRelativePos : packoffset(c167.x);
  float4 _viewTileRelativePosPrev : packoffset(c168.x);
  int2 _viewTileIndex : packoffset(c169.x);
  int2 _viewTileIndexPrev : packoffset(c169.z);
  float4 _worldVolume : packoffset(c170.x);
  float3 _diffViewPosAccurate : packoffset(c171.x);
  uint _isPhotosensitiveMode_isAllolwBlood : packoffset(c171.w);
  float _earthRadius : packoffset(c172.x);
  float _scaleInTransition : packoffset(c172.y);
  uint _sceneVisibilityLayerMask : packoffset(c172.z);
  float _sceneConstantDummy : packoffset(c172.w);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__WaterConstantBuffer : register(b2, space35) {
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

cbuffer __3__35__0__0__SeaConstantBuffer : register(b0, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeAmplitude1 : packoffset(c001.x);
  float _cascadeAmplitude2 : packoffset(c001.y);
  float _cascadeAmplitude3 : packoffset(c001.z);
  float _cascadeAmplitude4 : packoffset(c001.w);
  float _choppyScale : packoffset(c002.x);
  float _seaExtinctionCoefficient : packoffset(c002.y);
  float _underWaterMossRate : packoffset(c002.z);
  float _underWaterMossScale : packoffset(c002.w);
  uint _scatteringAlbedo : packoffset(c003.x);
  float _waterRatio : packoffset(c003.y);
  float _mossHeightDepth : packoffset(c003.z);
  float _mossFadeRange : packoffset(c003.w);
  float _dirDependency : packoffset(c004.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c004.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c004.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c004.w);
  float4 _underWaterTintParams0 : packoffset(c005.x);
  float4 _underWaterTintParams1 : packoffset(c006.x);
  float2 _seaWaveDetailScroll0 : packoffset(c007.x);
  float2 _seaWaveDetailScroll1 : packoffset(c007.z);
  uint _underWaterTintColor : packoffset(c008.x);
  uint3 _seaShaderConstantReserved : packoffset(c008.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _postProcessParams : packoffset(c000.x);
  float4 _postProcessParams1 : packoffset(c001.x);
  float4 _toneMapParams0 : packoffset(c002.x);
  float4 _toneMapParams1 : packoffset(c003.x);
  float4 _colorGradingParams : packoffset(c004.x);
  float4 _colorCorrectionParams : packoffset(c005.x);
  float4 _localToneMappingParams : packoffset(c006.x);
  float4 _etcParams : packoffset(c007.x);
  float4 _userImageAdjust : packoffset(c008.x);
  float4 _slopeParams : packoffset(c009.x);
  float4 _offsetParams : packoffset(c010.x);
  float4 _powerParams : packoffset(c011.x);
  int _nightToneParm : packoffset(c012.x);
  int3 _padding : packoffset(c012.y);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct BindlessParameters_PostProcessUnderwater {
  PostProcessUnderwaterStruct BindlessParameters_PostProcessUnderwater;
};

typedef BindlessParameters_PostProcessUnderwater BindlessParameters_PostProcessUnderwater_t;
ConstantBuffer<BindlessParameters_PostProcessUnderwater_t> BindlessParameters_PostProcessUnderwater[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _36;
  int _38;
  float _422;
  float _465;
  float _466;
  bool _500;
  float _501;
  float _511;
  float _542;
  float _543;
  float _544;
  float _637;
  float _649;
  float _650;
  float _651;
  float _1514;
  float _1515;
  float _1516;
  float _1564;
  float _1565;
  float _1566;
  float _1567;
  int _1568;
  float _1619;
  float _1620;
  float _1621;
  float _1622;
  float _1636;
  float _1841;
  float _1842;
  float _1843;
  float _1936;
  float _1937;
  float _1938;
  float _1992;
  float _1993;
  float _1994;
  float _2013;
  float _2014;
  float _2015;
  float _2045;
  float _2046;
  float _2047;
  float _2061;
  float _2062;
  float _2063;
  float _42;
  float _43;
  float _61;
  float _63;
  float _64;
  float _66;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _84;
  float _100;
  float _102;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  float _113;
  float _114;
  float _116;
  float _117;
  float _118;
  float _120;
  float _121;
  float _122;
  float _124;
  float _125;
  float _126;
  float _138;
  int _152;
  float _159;
  float _160;
  float4 _171;
  int _175;
  float _182;
  float _183;
  float _184;
  float _186;
  float _187;
  float _192;
  int _199;
  float _202;
  float _205;
  float _207;
  float _235;
  float _246;
  float4 _249;
  float _256;
  float4 _258;
  float4 _263;
  float _267;
  float4 _269;
  float4 _274;
  float _283;
  float _289;
  float _295;
  float _306;
  float _308;
  float _309;
  float _311;
  float _312;
  float _313;
  float _314;
  float _316;
  float _317;
  float _318;
  float _319;
  float _321;
  float _322;
  float _323;
  float _324;
  float _326;
  float _327;
  float _328;
  float _329;
  float _345;
  float _347;
  float _349;
  float _351;
  float _352;
  float _353;
  float _354;
  float _356;
  float _358;
  float _360;
  float _362;
  float _363;
  float _365;
  float _376;
  float _377;
  float _379;
  float _380;
  float _381;
  float _390;
  float _392;
  float _395;
  float _396;
  float _402;
  float _403;
  float _404;
  float _406;
  float _408;
  float _409;
  float _428;
  float _430;
  int _432;
  float _436;
  float _437;
  float _440;
  float _441;
  float _444;
  float _447;
  float _450;
  float _451;
  float _452;
  float _453;
  float _456;
  float _479;
  float _492;
  float _505;
  float _513;
  float _517;
  float _529;
  bool _530;
  float _533;
  float _536;
  float _537;
  float _539;
  float _540;
  float _546;
  float _548;
  float _552;
  float _556;
  float4 _559;
  float _574;
  float _576;
  float _577;
  float _579;
  float _580;
  float _581;
  float _582;
  float _584;
  float _585;
  float _586;
  float _587;
  float _589;
  float _590;
  float _591;
  float _592;
  float _594;
  float _595;
  float _596;
  float _597;
  float _613;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _623;
  float _625;
  float _632;
  float _640;
  float _643;
  float _644;
  float _646;
  float _647;
  float _652;
  float _653;
  float _654;
  float _656;
  float _657;
  float _658;
  float _660;
  float _661;
  float _662;
  float _664;
  float _665;
  float _666;
  float _668;
  float _669;
  float _670;
  float _682;
  float _687;
  float _688;
  bool _689;
  float _694;
  float _695;
  float _697;
  float _698;
  float _699;
  int _703;
  float _710;
  float _711;
  float _712;
  int _717;
  float _724;
  float _725;
  float4 _728;
  float _735;
  int _739;
  float _746;
  float _747;
  float _748;
  int _753;
  float _760;
  float _761;
  float _764;
  float4 _767;
  float _775;
  int _783;
  float _790;
  float _791;
  float _792;
  int _797;
  float _804;
  float _805;
  float _808;
  float4 _811;
  float _819;
  int _827;
  float _834;
  float _835;
  float _836;
  int _841;
  float _848;
  float _849;
  float _852;
  float4 _855;
  float _863;
  int _871;
  float _878;
  float _879;
  float _880;
  int _885;
  float _892;
  float _893;
  float _896;
  float4 _899;
  float _907;
  int _915;
  float _922;
  float _923;
  float _924;
  int _929;
  float _936;
  float _937;
  float _940;
  float4 _943;
  float _951;
  int _959;
  float _966;
  float _967;
  float _968;
  int _973;
  float _980;
  float _981;
  float _984;
  float4 _987;
  float _995;
  int _1003;
  float _1010;
  float _1011;
  float _1012;
  int _1017;
  float _1024;
  float _1025;
  float _1028;
  float4 _1031;
  float _1039;
  int _1047;
  float _1054;
  float _1055;
  float _1056;
  int _1061;
  float _1068;
  float _1069;
  float _1072;
  float4 _1075;
  float _1083;
  int _1091;
  float _1098;
  float _1099;
  float _1100;
  int _1105;
  float _1112;
  float _1113;
  float _1116;
  float4 _1119;
  float _1127;
  int _1135;
  float _1142;
  float _1143;
  float _1144;
  int _1149;
  float _1156;
  float _1157;
  float _1160;
  float4 _1163;
  float _1171;
  int _1179;
  float _1186;
  float _1187;
  float _1188;
  int _1193;
  float _1200;
  float _1201;
  float _1204;
  float4 _1207;
  float _1215;
  int _1223;
  float _1230;
  float _1231;
  float _1232;
  int _1237;
  float _1244;
  float _1245;
  float _1248;
  float4 _1251;
  float _1259;
  int _1267;
  float _1274;
  float _1275;
  float _1276;
  int _1281;
  float _1288;
  float _1289;
  float _1292;
  float4 _1295;
  float _1303;
  int _1311;
  float _1318;
  float _1319;
  float _1320;
  int _1325;
  float _1332;
  float _1333;
  float _1336;
  float4 _1339;
  float _1347;
  int _1355;
  float _1362;
  float _1363;
  int _1368;
  float _1375;
  float _1376;
  float _1379;
  float4 _1382;
  float _1390;
  float _1398;
  float _1399;
  float _1400;
  float _1401;
  float _1405;
  float _1409;
  int _1425;
  float _1432;
  float _1433;
  float _1438;
  float _1446;
  float4 _1449;
  float _1456;
  float4 _1458;
  float4 _1463;
  float _1467;
  float4 _1469;
  float4 _1474;
  float _1501;
  float _1505;
  float _1508;
  float _1509;
  float _1511;
  float _1512;
  float _1517;
  float _1518;
  float _1519;
  float _1521;
  float _1522;
  float _1523;
  float _1525;
  float _1526;
  float _1527;
  float _1529;
  float _1530;
  float _1531;
  float _1533;
  float _1534;
  float _1535;
  float _1547;
  float _1552;
  float _1553;
  bool _1554;
  float _1559;
  float _1560;
  float _1569;
  int _1570;
  float _1577;
  float _1578;
  float _1581;
  int _1586;
  float _1593;
  float _1594;
  float _1597;
  float4 _1600;
  float _1607;
  float _1608;
  float _1609;
  float _1610;
  int _1611;
  float _1614;
  uint _1623;
  float _1625;
  float _1638;
  bool _1639;
  float _1642;
  float _1644;
  float _1645;
  float _1668;
  float _1669;
  float _1670;
  float _1672;
  float _1673;
  float _1674;
  float _1676;
  float _1677;
  float _1678;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  float _1705;
  float _1706;
  float _1707;
  float _1726;
  float _1727;
  float _1728;
  float _1729;
  float _1730;
  float _1731;
  float _1732;
  float _1733;
  float _1734;
  float _1780;
  float _1781;
  float _1782;
  float _1783;
  float _1784;
  float _1785;
  float _1786;
  float _1788;
  int _1790;
  float _1794;
  float _1803;
  float _1804;
  float _1805;
  float _1806;
  float _1812;
  float _1815;
  float _1822;
  float _1823;
  float _1824;
  float _1853;
  float _1878;
  float _1879;
  float _1880;
  float _1899;
  float _1900;
  float _1901;
  float _1902;
  float _1905;
  float _1907;
  float _1911;
  float _1912;
  float _1913;
  float _1914;
  float _1916;
  float _1919;
  float _1939;
  float _1940;
  float _1944;
  float _1948;
  float _1949;
  float _1950;
  float _1951;
  float _1953;
  float _1954;
  float _1955;
  float _1957;
  float _1958;
  float _1959;
  float _1961;
  float _1962;
  float _1963;
  float _1976;
  float _1981;
  float _2003;
  float _2004;
  float _2008;
  float _2016;
  float _2051;
  float _2052;
  float _2056;
  int __loop_jump_target = -1;
  _36 = _materialIndex;
  _38 = _passIndex;
  if (_38 == 0) {
    _42 = _bufferSizeAndInvSize.x;
    _43 = _bufferSizeAndInvSize.y;
    if (((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_42 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_43 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) == 29) {
      _61 = (TEXCOORD.x * 2.0f) + -1.0f;
      _63 = 1.0f - (TEXCOORD.y * 2.0f);
      _64 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _66 = _invViewProj[0].x;
      _67 = _invViewProj[1].x;
      _68 = _invViewProj[2].x;
      _69 = _invViewProj[3].x;
      _71 = _invViewProj[0].y;
      _72 = _invViewProj[1].y;
      _73 = _invViewProj[2].y;
      _74 = _invViewProj[3].y;
      _76 = _invViewProj[0].z;
      _77 = _invViewProj[1].z;
      _78 = _invViewProj[2].z;
      _79 = _invViewProj[3].z;
      _81 = _invViewProj[0].w;
      _82 = _invViewProj[1].w;
      _83 = _invViewProj[2].w;
      _84 = _invViewProj[3].w;
      _100 = mad(_79, _64, mad(_74, _63, (_69 * _61))) + _84;
      _102 = (mad(_77, _64, mad(_72, _63, (_67 * _61))) + _82) / _100;
      _105 = _viewPos.x;
      _106 = _viewPos.y;
      _107 = _viewPos.z;
      _108 = ((mad(_76, _64, mad(_71, _63, (_66 * _61))) + _81) / _100) - _105;
      _109 = _102 - _106;
      _110 = ((mad(_78, _64, mad(_73, _63, (_68 * _61))) + _83) / _100) - _107;
      _112 = _waterReadbackViewProjRelative[0].x;
      _113 = _waterReadbackViewProjRelative[1].x;
      _114 = _waterReadbackViewProjRelative[3].x;
      _116 = _waterReadbackViewProjRelative[0].y;
      _117 = _waterReadbackViewProjRelative[1].y;
      _118 = _waterReadbackViewProjRelative[3].y;
      _120 = _waterReadbackViewProjRelative[0].z;
      _121 = _waterReadbackViewProjRelative[1].z;
      _122 = _waterReadbackViewProjRelative[3].z;
      _124 = _waterReadbackViewProjRelative[0].w;
      _125 = _waterReadbackViewProjRelative[1].w;
      _126 = _waterReadbackViewProjRelative[3].w;
      _138 = mad(_122, _110, mad(_118, _109, (_114 * _108))) + _126;
      if (abs(_102 - ((__3__36__0__0__g_waterReadbackHeight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((mad(_120, _110, mad(_116, _109, (_112 * _108))) + _124) / _138) * 0.5f) + 0.5f), (0.5f - (((mad(_121, _110, mad(_117, _109, (_113 * _108))) + _125) / _138) * 0.5f))), 0.0f)).x)) < 2.0f) {
        _152 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _159 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_152 < (uint)170000), _152, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._surfaceEdgeWidth;
        _160 = WaveReadLaneFirst(_159);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _171 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _175 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _182 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_175 < (uint)170000), _175, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._lightThreshHold;
        _183 = WaveReadLaneFirst(_182);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _184 = dot(float3(_171.x, _171.y, _171.z), float3(0.2126f, 0.7152f, 0.0722f));
        _186 = (_183 * 0.75f) + 1e-05f;
        _187 = _184 - _183;
        _192 = saturate((_187 + _186) / ((_183 * 1.5f) + 2e-05f));  // [sem: expr_sat]
        _199 = _scatteringAlbedo;
        _202 = (float)((uint)((uint)(((uint)((uint)(_199)) >> 16) & 255)));
        _205 = (float)((uint)((uint)(((uint)((uint)(_199)) >> 8) & 255)));
        _207 = (float)((uint)((uint)(_199 & 255)));
        _235 = (max(_187, ((_192 * _192) * _186)) / max(_184, 1e-05f)) * saturate(min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) / max(_160, 0.001f));
        _1619 = ((_235 * _171.x) * select(((_202 * 0.003921569f) < 0.04045f), (_202 * 0.000303527f), exp2(log2((_202 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1620 = ((_235 * _171.y) * select(((_205 * 0.003921569f) < 0.04045f), (_205 * 0.000303527f), exp2(log2((_205 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1621 = ((_235 * _171.z) * select(((_207 * 0.003921569f) < 0.04045f), (_207 * 0.000303527f), exp2(log2((_207 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _1622 = 1.0f;  // [sem: expr_sat]
      } else {
        _1619 = 0.0f;
        _1620 = 0.0f;
        _1621 = 0.0f;
        _1622 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1619 = 0.0f;
      _1620 = 0.0f;
      _1621 = 0.0f;
      _1622 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    if (_38 == 1) {
      _246 = _srcTargetSizeAndInv.z;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _249 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
      _256 = _246 * 1.3846154f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _258 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_256 + TEXCOORD.x), TEXCOORD.y));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _263 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _256), TEXCOORD.y));
      _267 = _246 * 3.2307692f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _269 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_267 + TEXCOORD.x), TEXCOORD.y));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _274 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _267), TEXCOORD.y));
      _283 = (((_263.x + _258.x) * 0.31621623f) + (_249.x * 0.22702703f)) + ((_274.x + _269.x) * 0.07027027f);
      _289 = (((_263.y + _258.y) * 0.31621623f) + (_249.y * 0.22702703f)) + ((_274.y + _269.y) * 0.07027027f);
      _295 = (((_263.z + _258.z) * 0.31621623f) + (_249.z * 0.22702703f)) + ((_274.z + _269.z) * 0.07027027f);
      if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
        _306 = (TEXCOORD.x * 2.0f) + -1.0f;
        _308 = 1.0f - (TEXCOORD.y * 2.0f);
        _309 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _311 = _invViewProj[0].x;
        _312 = _invViewProj[1].x;
        _313 = _invViewProj[2].x;
        _314 = _invViewProj[3].x;
        _316 = _invViewProj[0].y;
        _317 = _invViewProj[1].y;
        _318 = _invViewProj[2].y;
        _319 = _invViewProj[3].y;
        _321 = _invViewProj[0].z;
        _322 = _invViewProj[1].z;
        _323 = _invViewProj[2].z;
        _324 = _invViewProj[3].z;
        _326 = _invViewProj[0].w;
        _327 = _invViewProj[1].w;
        _328 = _invViewProj[2].w;
        _329 = _invViewProj[3].w;
        _345 = mad(_324, _309, mad(_319, _308, (_314 * _306))) + _329;
        _347 = (mad(_322, _309, mad(_317, _308, (_312 * _306))) + _327) / _345;
        _349 = _347 + 0.1f;
        _351 = _viewPos.x;
        _352 = _viewPos.y;
        _353 = _viewPos.z;
        _354 = ((mad(_321, _309, mad(_316, _308, (_311 * _306))) + _326) / _345) - _351;
        _356 = ((mad(_323, _309, mad(_318, _308, (_313 * _306))) + _328) / _345) - _353;
        _358 = _waterDepthFieldSize.x;
        _360 = (_358 + -1.0f) * 0.5f;
        _362 = _waterDepthMinMax.z;
        _363 = abs(_354);
        _365 = abs(_356);
        if (and(and(((_363 - _360) < 0.0f), (((1.0f - _362) + abs(_349 - _352)) < 0.0f)), ((_365 - _360) < 0.0f))) {
          _376 = _waterDepthFieldSize.z;
          _377 = _waterDepthFieldSize.w;
          _379 = _377 * _356;
          _380 = (_376 * _354) + 0.5f;
          _381 = _379 + 0.5f;
          if (!or((_381 >= 1.0f), or((_381 <= 0.0f), or((_380 <= 0.0f), (_380 >= 1.0f))))) {
            _390 = 0.5f - _379;
            // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
            _392 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_380, _390), 0.0f);
            _395 = _waterDepthDetailFieldSize.x;
            _396 = _waterDepthDetailFieldSize.y;
            _402 = _waterDepthMinMax.y;
            _403 = _waterDepthMinMax.x;
            _404 = _402 - _403;
            _406 = (_352 + _362) - _403;
            if (and((_363 < (_395 * 0.5f)), (_365 < (_396 * 0.5f)))) {
              _408 = _waterDepthDetailFieldSize.z;
              _409 = _waterDepthDetailFieldSize.w;
              _422 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_408 * _354) + 0.5f), (0.5f - (_409 * _356))), 0.0f)).x);
            } else {
              _422 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_380, _390), 0.0f)).x);
            }
            _428 = select((_422 < 1.0f), (_406 - (_422 * _404)), -10000.0f);
            _430 = select((_392.x < 1.0f), (_406 - (_404 * _392.x)), -10000.0f);
            _432 = _isAirPocketRendered;
            if (!(_432 == 0)) {
              _436 = _airPocketDepthFieldSize.z;
              _437 = _airPocketDepthFieldSize.w;
              _440 = (_436 * _354) + 0.5f;
              _441 = 0.5f - (_437 * _356);
              // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
              _444 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_440, _441), 0.0f);
              // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
              _447 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_440, _441), 0.0f);
              _450 = _airPocketDepthMinMax.z;
              _451 = _airPocketDepthMinMax.y;
              _452 = _airPocketDepthMinMax.x;
              _453 = _451 - _452;
              _456 = (_450 + _352) - _452;
              _465 = select((_444.x < 1.0f), (_456 - (_453 * _444.x)), -10000.0f);
              _466 = select((_447.x < 1.0f), (_456 - (_453 * _447.x)), -10000.0f);
            } else {
              _465 = -10000.0f;
              _466 = -10000.0f;
            }
            if (and(and((_349 >= _430), (_349 < _428)), or((_349 > _465), (_349 < _466)))) {
              _479 = select((_466 < _430), 0.0f, 1.0f) * select((_428 < _465), 0.0f, 1.0f);
              _492 = (_479 * ((_466 - _428) + (select((_349 < _465), 0.0f, 1.0f) * (_428 - _466)))) + _428;
              _500 = true;
              _501 = ((_349 - _492) - (((select((_428 < _466), 0.0f, 1.0f) * select((_465 < _428), 0.0f, 1.0f)) * (1.0f - _479)) * (_466 - _492)));
            } else {
              _500 = false;
              _501 = 0.0f;
            }
          } else {
            _500 = false;
            _501 = 0.0f;
          }
        } else {
          _500 = false;
          _501 = 0.0f;
        }
        if (_500) {
          _505 = saturate(abs(_501) * 1.3333334f);  // [sem: expr_sat]
          _511 = ((_505 * _505) * (3.0f - (_505 * 2.0f)));
        } else {
          _511 = 0.0f;
        }
        _513 = _seaBaseline;
        _517 = saturate(abs(_347 - _513) * 0.6666667f);  // [sem: expr_sat]
        _1619 = _283;
        _1620 = _289;
        _1621 = _295;
        _1622 = saturate(max(_511, (1.0f - ((_517 * _517) * (3.0f - (_517 * 2.0f))))));  // [sem: expr_sat]
      } else {
        _1619 = _283;
        _1620 = _289;
        _1621 = _295;
        _1622 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      if (_38 == 2) {
        _529 = _sunDirection.y;
        _530 = (_529 > 0.0f);
        bool __branch_chain_527;
        if (_530) {
          __branch_chain_527 = true;
        } else {
          _533 = _moonDirection.y;
          if (_529 > _533) {
            __branch_chain_527 = true;
          } else {
            __branch_chain_527 = false;
          }
        }
        if (__branch_chain_527) {
          _536 = _sunDirection.x;
          _537 = _sunDirection.z;
          _542 = _536;
          _543 = _529;
          _544 = _537;
        } else {
          _539 = _moonDirection.x;
          _540 = _moonDirection.z;
          _542 = _539;
          _543 = _533;
          _544 = _540;
        }
        _546 = rsqrt(dot(float3(_542, _543, _544), float3(_542, _543, _544)));  // [sem: invLength]
        _548 = _546 * _543;
        _552 = saturate((_548 + -0.08f) * 3.7037039f);  // [sem: expr_sat]
        _556 = (_552 * _552) * (3.0f - (_552 * 2.0f));
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _559 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));
        if (!(_559.w <= 0.0f)) {
          if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
            _574 = (TEXCOORD.x * 2.0f) + -1.0f;
            _576 = 1.0f - (TEXCOORD.y * 2.0f);
            _577 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
            _579 = _invViewProj[0].x;
            _580 = _invViewProj[1].x;
            _581 = _invViewProj[2].x;
            _582 = _invViewProj[3].x;
            _584 = _invViewProj[0].y;
            _585 = _invViewProj[1].y;
            _586 = _invViewProj[2].y;
            _587 = _invViewProj[3].y;
            _589 = _invViewProj[0].z;
            _590 = _invViewProj[1].z;
            _591 = _invViewProj[2].z;
            _592 = _invViewProj[3].z;
            _594 = _invViewProj[0].w;
            _595 = _invViewProj[1].w;
            _596 = _invViewProj[2].w;
            _597 = _invViewProj[3].w;
            _613 = mad(_592, _577, mad(_587, _576, (_582 * _574))) + _597;
            _618 = _viewPos.x;
            _619 = _viewPos.y;
            _620 = _viewPos.z;
            _621 = ((mad(_589, _577, mad(_584, _576, (_579 * _574))) + _594) / _613) - _618;
            _622 = ((mad(_590, _577, mad(_585, _576, (_580 * _574))) + _595) / _613) - _619;
            _623 = ((mad(_591, _577, mad(_586, _576, (_581 * _574))) + _596) / _613) - _620;
            _625 = rsqrt(dot(float3(_621, _622, _623), float3(_621, _622, _623)));  // [sem: invLength]
            // [sem: expr_sat]
            _632 = saturate((dot(float3((_621 * _625), (_622 * _625), (_623 * _625)), float3((_546 * _542), _548, (_546 * _544))) * 0.5f) + 0.5f);
            _637 = (((_632 * _632) * 0.75f) + 0.5f);
          } else {
            _637 = 0.0f;
          }
          bool __branch_chain_636;
          if (_530) {
            __branch_chain_636 = true;
          } else {
            _640 = _moonDirection.y;
            if (_529 > _640) {
              __branch_chain_636 = true;
            } else {
              __branch_chain_636 = false;
            }
          }
          if (__branch_chain_636) {
            _643 = _sunDirection.x;
            _644 = _sunDirection.z;
            _649 = _643;
            _650 = _529;
            _651 = _644;
          } else {
            _646 = _moonDirection.x;
            _647 = _moonDirection.z;
            _649 = _646;
            _650 = _640;
            _651 = _647;
          }
          _652 = _649 * 10000.0f;
          _653 = _650 * 10000.0f;
          _654 = _651 * 10000.0f;
          _656 = _viewProjRelative[0].x;
          _657 = _viewProjRelative[1].x;
          _658 = _viewProjRelative[3].x;
          _660 = _viewProjRelative[0].y;
          _661 = _viewProjRelative[1].y;
          _662 = _viewProjRelative[3].y;
          _664 = _viewProjRelative[0].z;
          _665 = _viewProjRelative[1].z;
          _666 = _viewProjRelative[3].z;
          _668 = _viewProjRelative[0].w;
          _669 = _viewProjRelative[1].w;
          _670 = _viewProjRelative[3].w;
          _682 = mad(_666, _654, mad(_662, _653, (_658 * _652))) + _670;
          _687 = (((mad(_664, _654, mad(_660, _653, (_656 * _652))) + _668) / _682) * 0.5f) + 0.5f;
          _688 = 0.5f - (((mad(_665, _654, mad(_661, _653, (_657 * _652))) + _669) / _682) * 0.5f);
          _689 = (_682 <= 0.0f);
          _694 = TEXCOORD.x - select(_689, (-0.0f - _687), _687);
          _695 = TEXCOORD.y - select(_689, (-0.0f - _688), _688);
          _697 = rsqrt(dot(float2(_694, _695), float2(_694, _695)));  // [sem: invLength]
          _698 = _694 * _697;
          _699 = _695 * _697;
          _703 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _710 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_703 < (uint)170000), _703, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _711 = WaveReadLaneFirst(_710);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _712 = _711 * (pow(0.0f, 1.1f));
          _717 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _724 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_717 < (uint)170000), _717, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _725 = WaveReadLaneFirst(_724);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _728 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_712 * _698)), (TEXCOORD.y - (_712 * _699))));
          _735 = ((_728.w - _559.w) * 0.35f) + _559.w;
          _739 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _746 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_739 < (uint)170000), _739, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _747 = WaveReadLaneFirst(_746);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _748 = _747 * 0.05085101f;
          _753 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _760 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_753 < (uint)170000), _753, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _761 = WaveReadLaneFirst(_760);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _764 = (pow(_761, 0.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _767 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_748 * _698)), (TEXCOORD.y - (_748 * _699))));
          _775 = (lerp(_559.w, _767.w, 0.35f)) * _764;  // [sem: blended]
          _783 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _790 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_783 < (uint)170000), _783, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _791 = WaveReadLaneFirst(_790);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _792 = _791 * 0.10900152f;
          _797 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _804 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_797 < (uint)170000), _797, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _805 = WaveReadLaneFirst(_804);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _808 = (pow(_805, 1.8f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _811 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_792 * _698)), (TEXCOORD.y - (_792 * _699))));
          _819 = (lerp(_559.w, _811.w, 0.35f)) * _808;  // [sem: blended]
          _827 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _834 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_827 < (uint)170000), _827, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _835 = WaveReadLaneFirst(_834);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _836 = _835 * 0.170268f;
          _841 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _848 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_841 < (uint)170000), _841, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _849 = WaveReadLaneFirst(_848);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _852 = (pow(_849, 2.6999998f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _855 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_836 * _698)), (TEXCOORD.y - (_836 * _699))));
          _863 = (lerp(_559.w, _855.w, 0.35f)) * _852;  // [sem: blended]
          _871 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _878 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_871 < (uint)170000), _871, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _879 = WaveReadLaneFirst(_878);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _880 = _879 * 0.2336499f;
          _885 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _892 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_885 < (uint)170000), _885, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _893 = WaveReadLaneFirst(_892);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _896 = (pow(_893, 3.6f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _899 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_880 * _698)), (TEXCOORD.y - (_880 * _699))));
          _907 = (lerp(_559.w, _899.w, 0.35f)) * _896;  // [sem: blended]
          _915 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _922 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_915 < (uint)170000), _915, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _923 = WaveReadLaneFirst(_922);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _924 = _923 * 0.29865283f;
          _929 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _936 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_929 < (uint)170000), _929, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _937 = WaveReadLaneFirst(_936);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _940 = (pow(_937, 4.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _943 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_924 * _698)), (TEXCOORD.y - (_924 * _699))));
          _951 = (lerp(_559.w, _943.w, 0.35f)) * _940;  // [sem: blended]
          _959 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _966 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_959 < (uint)170000), _959, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _967 = WaveReadLaneFirst(_966);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _968 = _967 * 0.36497742f;
          _973 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _980 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_973 < (uint)170000), _973, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _981 = WaveReadLaneFirst(_980);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _984 = (pow(_981, 5.3999996f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _987 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_968 * _698)), (TEXCOORD.y - (_968 * _699))));
          _995 = (lerp(_559.w, _987.w, 0.35f)) * _984;  // [sem: blended]
          _1003 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1010 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1003 < (uint)170000), _1003, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1011 = WaveReadLaneFirst(_1010);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1012 = _1011 * 0.43242165f;
          _1017 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1024 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1017 < (uint)170000), _1017, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1025 = WaveReadLaneFirst(_1024);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1028 = (pow(_1025, 6.2999997f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1031 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1012 * _698)), (TEXCOORD.y - (_1012 * _699))));
          _1039 = (lerp(_559.w, _1031.w, 0.35f)) * _1028;  // [sem: blended]
          _1047 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1054 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1047 < (uint)170000), _1047, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1055 = WaveReadLaneFirst(_1054);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1056 = _1055 * 0.50083953f;
          _1061 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1068 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1061 < (uint)170000), _1061, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1069 = WaveReadLaneFirst(_1068);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1072 = (pow(_1069, 7.2f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1075 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1056 * _698)), (TEXCOORD.y - (_1056 * _699))));
          _1083 = (lerp(_559.w, _1075.w, 0.35f)) * _1072;  // [sem: blended]
          _1091 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1098 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1091 < (uint)170000), _1091, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1099 = WaveReadLaneFirst(_1098);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1100 = _1099 * 0.57012016f;
          _1105 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1112 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1105 < (uint)170000), _1105, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1113 = WaveReadLaneFirst(_1112);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1116 = (pow(_1113, 8.099999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1119 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1100 * _698)), (TEXCOORD.y - (_1100 * _699))));
          _1127 = (lerp(_559.w, _1119.w, 0.35f)) * _1116;  // [sem: blended]
          _1135 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1142 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1135 < (uint)170000), _1135, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1143 = WaveReadLaneFirst(_1142);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1144 = _1143 * 0.64017636f;
          _1149 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1156 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1149 < (uint)170000), _1149, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1157 = WaveReadLaneFirst(_1156);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1160 = (pow(_1157, 9.0f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1163 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1144 * _698)), (TEXCOORD.y - (_1144 * _699))));
          _1171 = (lerp(_559.w, _1163.w, 0.35f)) * _1160;  // [sem: blended]
          _1179 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1186 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1179 < (uint)170000), _1179, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1187 = WaveReadLaneFirst(_1186);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1188 = _1187 * 0.71093774f;
          _1193 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1200 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1193 < (uint)170000), _1193, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1201 = WaveReadLaneFirst(_1200);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1204 = (pow(_1201, 9.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1207 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1188 * _698)), (TEXCOORD.y - (_1188 * _699))));
          _1215 = (lerp(_559.w, _1207.w, 0.35f)) * _1204;  // [sem: blended]
          _1223 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1230 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1223 < (uint)170000), _1223, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1231 = WaveReadLaneFirst(_1230);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1232 = _1231 * 0.7823462f;
          _1237 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1244 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1237 < (uint)170000), _1237, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1245 = WaveReadLaneFirst(_1244);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1248 = (pow(_1245, 10.799999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1251 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1232 * _698)), (TEXCOORD.y - (_1232 * _699))));
          _1259 = (lerp(_559.w, _1251.w, 0.35f)) * _1248;  // [sem: blended]
          _1267 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1274 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1267 < (uint)170000), _1267, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1275 = WaveReadLaneFirst(_1274);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1276 = _1275 * 0.8543529f;
          _1281 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1288 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1281 < (uint)170000), _1281, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1289 = WaveReadLaneFirst(_1288);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1292 = (pow(_1289, 11.7f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1295 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1276 * _698)), (TEXCOORD.y - (_1276 * _699))));
          _1303 = (lerp(_559.w, _1295.w, 0.35f)) * _1292;  // [sem: blended]
          _1311 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1318 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1311 < (uint)170000), _1311, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1319 = WaveReadLaneFirst(_1318);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1320 = _1319 * 0.9269162f;
          _1325 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1332 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1325 < (uint)170000), _1325, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1333 = WaveReadLaneFirst(_1332);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1336 = (pow(_1333, 12.599999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1339 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1320 * _698)), (TEXCOORD.y - (_1320 * _699))));
          _1347 = (lerp(_559.w, _1339.w, 0.35f)) * _1336;  // [sem: blended]
          _1355 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1362 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1355 < (uint)170000), _1355, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1363 = WaveReadLaneFirst(_1362);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1368 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1375 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1368 < (uint)170000), _1368, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1376 = WaveReadLaneFirst(_1375);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1379 = (pow(_1376, 13.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1382 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1363 * _698)), (TEXCOORD.y - (_1363 * _699))));
          _1390 = (lerp(_559.w, _1382.w, 0.35f)) * _1379;  // [sem: blended]
          _1398 = max((((((((((((((((_764 + 1.0f) + _808) + _852) + _896) + _940) + _984) + _1028) + _1072) + _1116) + _1160) + _1204) + _1248) + _1292) + _1336) + _1379), 0.0001f);
          _1399 = ((((((((((((((((_775 * _767.x) + (_735 * _728.x)) + (_819 * _811.x)) + (_863 * _855.x)) + (_907 * _899.x)) + (_951 * _943.x)) + (_995 * _987.x)) + (_1039 * _1031.x)) + (_1083 * _1075.x)) + (_1127 * _1119.x)) + (_1171 * _1163.x)) + (_1215 * _1207.x)) + (_1259 * _1251.x)) + (_1303 * _1295.x)) + (_1347 * _1339.x)) + (_1390 * _1382.x)) / _1398;
          _1400 = ((((((((((((((((_775 * _767.y) + (_735 * _728.y)) + (_819 * _811.y)) + (_863 * _855.y)) + (_907 * _899.y)) + (_951 * _943.y)) + (_995 * _987.y)) + (_1039 * _1031.y)) + (_1083 * _1075.y)) + (_1127 * _1119.y)) + (_1171 * _1163.y)) + (_1215 * _1207.y)) + (_1259 * _1251.y)) + (_1303 * _1295.y)) + (_1347 * _1339.y)) + (_1390 * _1382.y)) / _1398;
          _1401 = ((((((((((((((((_775 * _767.z) + (_735 * _728.z)) + (_819 * _811.z)) + (_863 * _855.z)) + (_907 * _899.z)) + (_951 * _943.z)) + (_995 * _987.z)) + (_1039 * _1031.z)) + (_1083 * _1075.z)) + (_1127 * _1119.z)) + (_1171 * _1163.z)) + (_1215 * _1207.z)) + (_1259 * _1251.z)) + (_1303 * _1295.z)) + (_1347 * _1339.z)) + (_1390 * _1382.z)) / _1398;
          _1405 = saturate((dot(float3(_1399, _1400, _1401), float3(0.2126f, 0.7152f, 0.0722f)) + -0.02f) * 10.000001f);  // [sem: expr_sat]
          _1409 = (_1405 * _1405) * (3.0f - (_1405 * 2.0f));
          _1425 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1432 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1425 < (uint)170000), _1425, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftIntensity;
          _1433 = WaveReadLaneFirst(_1432);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1438 = ((((_556 * _556) * 1.25f) * _559.w) * _637) * _1433;
          _1619 = (_1438 * exp2(log2(max((_1409 * _1399), 0.0f)) * 1.05f));
          _1620 = (_1438 * exp2(log2(max((_1409 * _1400), 0.0f)) * 1.05f));
          _1621 = (_1438 * exp2(log2(max((_1409 * _1401), 0.0f)) * 1.05f));
          _1622 = 1.0f;  // [sem: expr_sat]
        } else {
          _1619 = 0.0f;
          _1620 = 0.0f;
          _1621 = 0.0f;
          _1622 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        if (_38 == 3) {
          _1446 = _srcTargetSizeAndInv.z;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1449 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
          _1456 = _1446 * 1.0384616f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1458 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1456 + TEXCOORD.x), TEXCOORD.y));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1463 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1456), TEXCOORD.y));
          _1467 = _1446 * 2.4230769f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1469 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1467 + TEXCOORD.x), TEXCOORD.y));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1474 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1467), TEXCOORD.y));
          _1619 = ((((_1463.x + _1458.x) * 0.31621623f) + (_1449.x * 0.22702703f)) + ((_1474.x + _1469.x) * 0.07027027f));
          _1620 = ((((_1463.y + _1458.y) * 0.31621623f) + (_1449.y * 0.22702703f)) + ((_1474.y + _1469.y) * 0.07027027f));
          _1621 = ((((_1463.z + _1458.z) * 0.31621623f) + (_1449.z * 0.22702703f)) + ((_1474.z + _1469.z) * 0.07027027f));
          _1622 = 1.0f;  // [sem: expr_sat]
        } else {
          if ((_38 & -2) == 4) {
            _1501 = _sunDirection.y;
            bool __branch_chain_1499;
            if (_1501 > 0.0f) {
              __branch_chain_1499 = true;
            } else {
              _1505 = _moonDirection.y;
              if (_1501 > _1505) {
                __branch_chain_1499 = true;
              } else {
                __branch_chain_1499 = false;
              }
            }
            if (__branch_chain_1499) {
              _1508 = _sunDirection.x;
              _1509 = _sunDirection.z;
              _1514 = _1508;
              _1515 = _1501;
              _1516 = _1509;
            } else {
              _1511 = _moonDirection.x;
              _1512 = _moonDirection.z;
              _1514 = _1511;
              _1515 = _1505;
              _1516 = _1512;
            }
            _1517 = _1514 * 10000.0f;
            _1518 = _1515 * 10000.0f;
            _1519 = _1516 * 10000.0f;
            _1521 = _viewProjRelative[0].x;
            _1522 = _viewProjRelative[1].x;
            _1523 = _viewProjRelative[3].x;
            _1525 = _viewProjRelative[0].y;
            _1526 = _viewProjRelative[1].y;
            _1527 = _viewProjRelative[3].y;
            _1529 = _viewProjRelative[0].z;
            _1530 = _viewProjRelative[1].z;
            _1531 = _viewProjRelative[3].z;
            _1533 = _viewProjRelative[0].w;
            _1534 = _viewProjRelative[1].w;
            _1535 = _viewProjRelative[3].w;
            _1547 = mad(_1531, _1519, mad(_1527, _1518, (_1523 * _1517))) + _1535;
            _1552 = (((mad(_1529, _1519, mad(_1525, _1518, (_1521 * _1517))) + _1533) / _1547) * 0.5f) + 0.5f;
            _1553 = 0.5f - (((mad(_1530, _1519, mad(_1526, _1518, (_1522 * _1517))) + _1534) / _1547) * 0.5f);
            _1554 = (_1547 <= 0.0f);
            _1559 = TEXCOORD.x - select(_1554, (-0.0f - _1552), _1552);
            _1560 = TEXCOORD.y - select(_1554, (-0.0f - _1553), _1553);
            _1564 = 0.0f;
            _1565 = 0.0f;
            _1566 = 0.0f;
            _1567 = 0.0f;
            _1568 = 0;
            [loop]
            do {
              _1569 = (float)((int)(_1568));
              _1570 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _1577 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1570 < (uint)170000), _1570, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurStrength;
              _1578 = WaveReadLaneFirst(_1577);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _1581 = _1578 * ((rsqrt(dot(float2(_1559, _1560), float2(_1559, _1560))) * 0.06666667f) * _1569);
              _1586 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _1593 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1586 < (uint)170000), _1586, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurDecay;
              _1594 = WaveReadLaneFirst(_1593);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _1597 = (pow(_1594, _1569));
              // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
              _1600 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1581 * _1559)), (TEXCOORD.y - (_1581 * _1560))));
              _1607 = (_1600.x * _1597) + _1564;
              _1608 = (_1600.y * _1597) + _1565;
              _1609 = (_1600.z * _1597) + _1566;
              _1610 = _1597 + _1567;
              _1611 = (int)(_1568) + (int)(1);
              if (!(_1611 == 16)) {
                _1564 = _1607;
                _1565 = _1608;
                _1566 = _1609;
                _1567 = _1610;
                _1568 = _1611;
                continue;
              }
              break;
              break;
            } while (true);
            _1614 = max(_1610, 0.0001f);
            _1619 = (_1607 / _1614);
            _1620 = (_1608 / _1614);
            _1621 = (_1609 / _1614);
            _1622 = 1.0f;  // [sem: expr_sat]
          } else {
            _1619 = 0.0f;
            _1620 = 0.0f;
            _1621 = 0.0f;
            _1622 = 1.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _1623 = (uint)(SV_Position.y);
  _1625 = _etcParams.y;
  if (_1625 == 1.0f) {
    _1636 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1623, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1636 = _1622;
  }
  _1638 = _localToneMappingParams.w;
  _1639 = (_1638 > 0.0f);
  if (_1639) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1619, _1620, _1621));
    _1899 = _rndx_tonemapped_color.x;
    _1900 = _rndx_tonemapped_color.y;
    _1901 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1902 = _etcParams.z;
    if (_1902 == 0.0f) {
      _1905 = _etcParams.w;
      _1907 = 1.0f - abs(_1905);
      _1911 = saturate(_1905);  // [sem: _1905_sat]
      _1912 = (_1907 * _1899) + _1911;
      _1913 = (_1907 * _1900) + _1911;
      _1914 = (_1907 * _1901) + _1911;
      _1916 = _colorGradingParams.w;
      if (_1916 > 0.0f) {
        _1919 = saturate(_1916);  // [sem: _1916_sat]
        _1936 = (((max(0.0f, (1.0f - _1912)) - _1912) * _1919) + _1912);
        _1937 = (((max(0.0f, (1.0f - _1913)) - _1913) * _1919) + _1913);
        _1938 = (((max(0.0f, (1.0f - _1914)) - _1914) * _1919) + _1914);
      } else {
        _1936 = _1912;
        _1937 = _1913;
        _1938 = _1914;
      }
      _1939 = _userImageAdjust.x;
      _1940 = _userImageAdjust.y;
      _1944 = _1940 + 1.0f;
      _1948 = _1939 + 0.5f;
      _1949 = ((_1936 + -0.5f) * _1944) + _1948;
      _1950 = ((_1937 + -0.5f) * _1944) + _1948;
      _1951 = ((_1938 + -0.5f) * _1944) + _1948;
      _1953 = _colorBlind0.x;
      _1954 = _colorBlind0.y;
      _1955 = _colorBlind0.z;
      _1957 = _colorBlind1.x;
      _1958 = _colorBlind1.y;
      _1959 = _colorBlind1.z;
      _1961 = _colorBlind2.x;
      _1962 = _colorBlind2.y;
      _1963 = _colorBlind2.z;
      _1976 = _userImageAdjust.w;
      _1981 = 2.2f / ((min(max(_1976, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1992 = exp2(log2(saturate(mad(_1955, _1951, mad(_1954, _1950, (_1953 * _1949))))) * _1981);
      _1993 = exp2(log2(saturate(mad(_1959, _1951, mad(_1958, _1950, (_1957 * _1949))))) * _1981);
      _1994 = exp2(log2(saturate(mad(_1963, _1951, mad(_1962, _1950, (_1961 * _1949))))) * _1981);
    } else {
      _1992 = _1899;
      _1993 = _1900;
      _1994 = _1901;
    }
  } else {
    _1992 = _1619;
    _1993 = _1620;
    _1994 = _1621;
  }
  if (_1625 > 1.0f) {
    _2003 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2004 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1625 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2008 = saturate(1.0f - (dot(float2(_2003, _2004), float2(_2003, _2004)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2013 = (_2008 * _1992);
    _2014 = (_2008 * _1993);
    _2015 = (_2008 * _1994);
  } else {
    _2013 = _1992;
    _2014 = _1993;
    _2015 = _1994;
  }
  _2016 = _etcParams.z;
  if (and(_1639, (_2016 > 0.0f))) {
    _2045 = select((_2013 <= 0.0031308f), (_2013 * 12.92f), (((pow(_2013, 0.41666666f)) * 1.055f) + -0.055f));
    _2046 = select((_2014 <= 0.0031308f), (_2014 * 12.92f), (((pow(_2014, 0.41666666f)) * 1.055f) + -0.055f));
    _2047 = select((_2015 <= 0.0031308f), (_2015 * 12.92f), (((pow(_2015, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2045 = _2013;
    _2046 = _2014;
    _2047 = _2015;
  }
  if (!(!(_1625 >= 1.0f))) {
    _2051 = _viewDir.w;
    _2052 = (float)((uint)((uint)(_1623)));
    if (!(_2052 < _2051)) {
      _2056 = _screenSizeAndInvSize.y;
      if (!(_2052 >= (_2056 - _2051))) {
        _2061 = _2045;
        _2062 = _2046;
        _2063 = _2047;
      } else {
        _2061 = 0.0f;
        _2062 = 0.0f;
        _2063 = 0.0f;
      }
    } else {
      _2061 = 0.0f;
      _2062 = 0.0f;
      _2063 = 0.0f;
    }
  } else {
    _2061 = _2045;
    _2062 = _2046;
    _2063 = _2047;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2061, _2062, _2063), _sunDirection.y, _moonDirection.y);
    _2061 = _rndx_final_color.x;
    _2062 = _rndx_final_color.y;
    _2063 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2061;
  SV_Target.y = _2062;
  SV_Target.z = _2063;
  SV_Target.w = _1636;
  return SV_Target;
}
