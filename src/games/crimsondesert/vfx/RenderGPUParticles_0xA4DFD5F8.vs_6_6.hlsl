// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.08]
// Description: Imports the Fine Particle Fix helpers; this declaration changes no native output by itself.
#include "fine_particle_fix.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct EffectUberStandardStruct {
  uint _materialFlags;
  uint _materialFlags2;
  uint _textureBase;
  uint _textureEmissive;
  float _emissiveIntensityExponent;
  float _alphaTest;
  uint _alphaTestSpline;
  float _fresnelAlpha;
  uint _fresnelAlphaSpline;
  float _depthBiasAlpha;
  float _transmission;
  float _clampToBorder;
  uint _textureMask;
  float2 _textureMaskOffset;
  uint _textureMaskOffsetSpline;
  float2 _textureMaskScale;
  uint _textureDissolveMask;
  float2 _textureDissolveMaskScale;
  float _roughnessScale;
  float _metallicScale;
  uint _textureTemperature;
  uint _temperatureColor;
  uint _temperatureColorSpline;
  float _temperatureBrightness;
  uint _textureDistortion;
  float _sceneDistortionIntensity;
  uint _sceneDistortionIntensitySpline;
  float _selfDistortionIntensity;
  uint _textureOpticalFlow;
  float _opticalFlowStrength;
  uint _opticalFlowStrengthSpline;
  float _offsetDirScale;
  uint _offsetDirScaleSpline;
  float _rayMarchDistance;
  float _particleDensity;
  float _depthBiasReverseAlpha;
  float _depthOffset;
  uint _useDepthOffsetTexture;
  uint _depthOffsetTexture;
  float _depthOffsetCurvature;
  float _fadeRatioScale;
  uint _fadeRatioScaleSpline;
  float _targetColorLerpRatio;
  uint _targetBaseColor;
  uint _targetEmissiveColor;
};

struct GPUEmitterConstants {
  uint _constantFlags;
  uint _systemEffectId;
  uint _spawnType;
  uint _geometryType;
  uint _transformUseType;
  uint _alignMode;
  uint _sequenceInfo;
  uint _textureSplineAllocIndex;
  uint _curveBeginOffset;
  uint _trackingScale;
  float _trackingPositionSpeed;
  float _trackingRotationSpeed;
  float _emissiveAdaptationRatio;
  uint _maxLodIndex;
  float _enableCameraDistanceMin;
  float _enableCameraDistanceMax;
  float3 _pivotOffset;
  float _emissiveLightPreset;
  float _profileHorizontal;
  float _profileVertical;
  half3 _particleLightRotation;
  half _reserved;
  float3 _emissiveColor;
  uint _particleLightProfile;
  float4 _baseColor;
  uint _splineIndex[8];
};

struct GPUEmitterRenderConstants {
  float _baseColorOpacityScale;
  float _cameraDistanceMin;
  half _fixedParticleScaleRatio;
  half _meshLODScale;
  uint16_t _particleSegmentCount;
  uint16_t _shadingRate;
  int _overrideRenderInstanceCount;
  uint _particleRenderingFlags;
  uint _decalRenderingFlags;
  uint _textureDefaultSelfDistortionAllocIndex;
  float4 _uvTilingAndOffset;
  float4 _distortionUVTilingAndOffset;
  uint16_t _meshLodCount;
  uint16_t _meshLodBias;
  uint _meshRenderInfoBegin;
  uint _meshRenderInfoCount;
  uint _meshLODInfoBegin;
};

struct GPUEmitterRenderVariables {
  uint _renderCBVIndex;
  uint _vertexBindlessSRVIndex;
  float _cameraDistanceAlpha;
  float _externalDistance;
  float _effectOpacity;
  uint _particleRenderCategory;
  float _ribbonFixedUVScale;
  uint _skeletonVolumeIndex;
  float4 _scatteringExtinctionScale_reserved;
};

struct GPUEmitterVariables {
  column_major float4x4 _prevEmitterWorldTransform;
  column_major float4x4 _spawnVolumeTransformAndData;
  uint _flags;
  uint _devFlags;
  float _deltaTime;
  uint _maxParticleCount;
  uint _externalPositionInfo;
  uint _moveTrackTransformIndex_reserved16bit;
  float _elapsedTime;
  float _elapsedTimeRatio;
  float4 _externalTargetPosition;
  float3 _particleBoundBoxMin;
  float _emitterPlayTimeRatio;
  float3 _particleBoundBoxMax;
  uint _sequenceMetaIndex;
  float _lifeTimeMin;
  float _lifeTimeMax;
  uint _effectRandomSeed;
  uint _emitterBoundBoxIndex;
};

struct GPUParticleRootSignatures {
  uint _emitterBufferIndex;
  uint _particleBlockIndex;
  uint _baseVertexLocation;
  uint _vertexBufferViewIndex;
};

struct GPUParticleUpdateBuffer {
  half4 _emitterRightWithScale;
  half4 _emitterUpWithScale;
  half4 _emitterFrontWithScale;
  half4 _particleFrontWithScale;
  half4 _particleRightWithScale;
  half4 _particleUpWithScale;
  float3 _particleLocalPosition;
  uint _spawnIndexInSpawnGroup_spawnCountInSpawnGroup;
  float3 _emitterWorldPosition;
  uint _initialForceInfoRandomSeed;
  half4 _initialScale_initialLifeTime;
  uint _nextLocalParticleIndex;
  uint _sequenceCoordinate;
  float _elapsedTime;
  uint _capturedSceneColor;
  uint _particleState_sequenceBlendFactor;
  uint _particleID;
  half3 _initialRotation;
  half _elapsedDistance;
  half3 _particleVelocity;
  half _delayTimeToDeath;
  uint _streamOutInfoLocalOffset;
  uint _streamOutInfoGlobalOffsetBegin;
  uint16_t _lastTranformHolderIndex;
  uint16_t _spawnEventID;
  uint16_t _customParamForRender;
  uint16_t _customParamForUpdate;
};

struct PrivateEmitterTransformHolder {
  column_major float4x4 _transformSplitScale;
  float3 _deltaPosition;
  uint _holderState_holderFlags;
  uint2 _tintColor;
};

struct PrivateEmitterUpdater {
  uint _transformHolderIndex;
  uint _emitterBufferIndex;
  uint _particleBlockIndex;
  uint _privateEmitterState;
  float _elapsedTime;
  float _elapsedDistance;
  uint _emitterAlignMode;
  float _lifeTimeLimit;
};

struct VertexData {
  uint16_t4 _position;
  half2 _texcoord;
  uint _normal;
  uint _color;
};

struct WorldPositionBuffer {
  column_major float4x4 _transform_spawnRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

StructuredBuffer<GPUEmitterVariables> __3__37__0__0__gpuEmitterVariablesBuffer : register(t21, space37);

StructuredBuffer<GPUEmitterConstants> __3__37__0__0__gpuEmitterConstantsBuffer : register(t22, space37);

StructuredBuffer<GPUParticleUpdateBuffer> __3__37__0__0__particleBuffer : register(t23, space37);

ByteAddressBuffer __3__37__0__0__particleBlockBuffer : register(t38, space37);

StructuredBuffer<uint> __3__37__0__0__particleSortedLocalIndexBuffer : register(t24, space37);

StructuredBuffer<WorldPositionBuffer> __3__37__0__0__worldPositionSpawnBuffer : register(t25, space37);

StructuredBuffer<GPUParticleRootSignatures> __3__37__0__0__g_particleRootSignatures : register(t27, space37);

StructuredBuffer<PrivateEmitterUpdater> __3__37__0__0__gpuPrivateEmitterUpdater : register(t28, space37);

StructuredBuffer<PrivateEmitterTransformHolder> __3__37__0__0__privateEmitterTransformHolder : register(t29, space37);

StructuredBuffer<uint> __3__37__0__0__sequenceMetaDataBuffer : register(t31, space37);

StructuredBuffer<VertexData> __0__103__0__0__g_bindlessVertexBuffers[] : register(t0, space103);

StructuredBuffer<float4> __3__37__0__0__externalPositionBuffer : register(t32, space37);

StructuredBuffer<GPUEmitterRenderVariables> __3__37__0__0__gpuEmitterRenderVariablesBuffer : register(t19, space37);

StructuredBuffer<GPUEmitterRenderConstants> __3__37__0__0__gpuEmitterRenderConstantsBuffer : register(t20, space37);

cbuffer __3__1__0__0__IndirectCommandConstants : register(b1, space1) {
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
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__35__0__0__PresetSplineTextureConstBuffer : register(b23, space35) {
  uint _splinePresetTextureIndex : packoffset(c000.x);
  uint _splinePresetReserved1 : packoffset(c000.y);
  uint _splinePresetReserved2 : packoffset(c000.z);
  uint _splinePresetReserved3 : packoffset(c000.w);
};

cbuffer __3__34__0__0__GPUParticleCommonConstantBuffer : register(b0, space34) {
  float3 _gpuParticleFroxelSize : packoffset(c000.x);
  int _gpuParticleRenderCommonFlags : packoffset(c000.w);
  float4 _invRenderTargetAndViewportSize : packoffset(c001.x);
  float _offScreenParticleViewportRatio : packoffset(c002.x);
  uint _offscreenParticleType : packoffset(c002.y);
  float _emissiveAdaptationRatio : packoffset(c002.z);
  float _globalParticleLightScale : packoffset(c002.w);
  float2 _screenResolutionScale : packoffset(c003.x);
  float _applyScatteringForce : packoffset(c003.z);
  float _minTransmission : packoffset(c003.w);
  uint _useOverdrawCounter : packoffset(c004.x);
  uint _globalShadingRatio : packoffset(c004.y);
  float _pixelRate : packoffset(c004.z);
  float _inverseFadeoutDistance : packoffset(c004.w);
  float _noiseScale : packoffset(c005.x);
  float _noiseScaleFire : packoffset(c005.y);
  float _noiseScaleSmoke : packoffset(c005.z);
  float _fadeoutDistance : packoffset(c005.w);
  float2 _globalNoiseOffset : packoffset(c006.x);
  float _noiseScaleSmokeEdge : packoffset(c006.z);
  float _emissiveScatteringExponent : packoffset(c006.w);
  float2 _reserved : packoffset(c007.x);
  uint _boneCollidableCount : packoffset(c007.z);
  uint _blueNoiseSRVIndex : packoffset(c007.w);
  column_major float4x4 _dummy192 : packoffset(c008.x);
  column_major float4x4 _dummy256 : packoffset(c012.x);
};

struct BindlessParameters_EffectUberStandard {
  EffectUberStandardStruct BindlessParameters_EffectUberStandard;
};

typedef BindlessParameters_EffectUberStandard BindlessParameters_EffectUberStandard_t;
ConstantBuffer<BindlessParameters_EffectUberStandard_t> BindlessParameters_EffectUberStandard[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  precise noperspective float4 SV_Position : SV_Position;
  linear float4 TEXCOORD_1 : TEXCOORD1;
  linear float4 TEXCOORD_2 : TEXCOORD2;
  linear float4 TEXCOORD_3 : TEXCOORD3;
  linear float4 TEXCOORD_4 : TEXCOORD4;
  linear half4 TEXCOORD_5 : TEXCOORD5;
  linear float4 TEXCOORD_6 : TEXCOORD6;
  linear half4 TEXCOORD_9 : TEXCOORD9;
  linear half4 TEXCOORD_10 : TEXCOORD10;
  linear half4 TEXCOORD_11 : TEXCOORD11;
  linear half4 TEXCOORD_12 : TEXCOORD12;
  nointerpolation uint4 TEXCOORD_13 : TEXCOORD13;
  nointerpolation float4 TEXCOORD_14 : TEXCOORD14;
  nointerpolation float4 TEXCOORD_15 : TEXCOORD15;
  nointerpolation uint4 TEXCOORD_23 : TEXCOORD23;
  linear float4 TEXCOORD_25 : TEXCOORD25;
  nointerpolation uint SV_ShadingRate : SV_ShadingRate;
};

OutputSignature main(
  uint SV_InstanceID : SV_InstanceID,
  uint SV_VertexID : SV_VertexID
) {
  // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
  // Description: Hand-over for a sprite the fix draws as a glint; left unset, the sprite is drawn as the game draws it.
  FineParticleGlint _renodxGlint = (FineParticleGlint)0;
  // RenoDX: <<< [Patch: FineParticleFix]
  float4 SV_Position;
  float4 TEXCOORD_1;
  float4 TEXCOORD_2;
  float4 TEXCOORD_3;
  float4 TEXCOORD_4;
  half4 TEXCOORD_5;
  float4 TEXCOORD_6;
  half4 TEXCOORD_9;
  half4 TEXCOORD_10;
  half4 TEXCOORD_11;
  half4 TEXCOORD_12;
  uint4 TEXCOORD_13;
  float4 TEXCOORD_14;
  float4 TEXCOORD_15;
  uint4 TEXCOORD_23;
  float4 TEXCOORD_25;
  uint SV_ShadingRate;
  int _26;
  int _27;
  int _30;
  int _32;
  int _34;
  int _36;
  uint _37;
  int16_t _44;
  int16_t _45;
  int16_t _46;
  int16_t _47;
  half _49;
  half _50;
  int _52;
  int _54;
  float _57;
  float _58;
  float _59;
  float _61;
  float _62;
  float _63;
  float _76;
  float _77;
  float _83;
  float _88;
  float _94;
  float _97;
  float _103;
  float _109;
  float _115;
  float _118;
  float _121;
  float _125;
  float _126;
  float _137;
  float _138;
  float _139;
  int _143;
  uint _145;
  int _149;
  int _152;
  int _155;
  int _158;
  int _161;
  float _163;
  float _164;
  int _167;
  int _174;
  bool _207;
  float _225;
  float _230;
  int _244;
  int _245;
  int _254;
  bool _271;
  int _291;
  int _303;
  bool _318;
  int _321;
  int _437;
  int _452;
  float _486;
  float _487;
  float _488;
  float _489;
  float _490;
  float _491;
  bool _500;
  float _513;
  float _514;
  float _515;
  float _573;
  float _574;
  float _575;
  float _617;
  float _618;
  float _619;
  float _650;
  float _651;
  float _652;
  float _653;
  float _654;
  float _655;
  float _656;
  float _657;
  float _658;
  float _687;
  float _688;
  float _689;
  float _690;
  float _691;
  float _692;
  float _693;
  float _694;
  float _695;
  bool _735;
  bool _739;
  bool _740;
  int _859;
  float _860;
  float _861;
  float _862;
  float _921;
  float _922;
  float _923;
  float _1013;
  float _1014;
  float _1015;
  float _1039;
  float _1040;
  float _1041;
  float _1082;
  float _1083;
  float _1084;
  float _1158;
  float _1159;
  float _1160;
  int _1202;
  int _1203;
  float _1257;
  float _1258;
  float _1348;
  float _1349;
  float _1350;
  float _1414;
  float _1415;
  float _1416;
  float _1417;
  float _1418;
  float _1419;
  float _1596;
  float _1597;
  float _1598;
  float _1673;
  float _1674;
  float _1675;
  float _1676;
  float _1677;
  float _1678;
  float _1697;
  float _1698;
  float _1699;
  float _1723;
  float _1724;
  float _1725;
  float _1782;
  float _1783;
  float _1784;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float _1796;
  float _1797;
  int _1840;
  int _1841;
  float _1915;
  float _1916;
  float _2017;
  float _2018;
  float _2019;
  float _2035;
  float _2036;
  float _2037;
  float _2038;
  float _2039;
  float _2040;
  float _2041;
  float _2042;
  float _2043;
  float _2076;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  float _2153;
  float _2154;
  float _2155;
  float _2156;
  float _2157;
  float _2158;
  float _2159;
  float _2160;
  float _2161;
  float _2162;
  float _2163;
  float _2215;
  float _2284;
  float _2329;
  int _2340;
  float _2369;
  float _2370;
  float _2371;
  float _2372;
  int _2393;
  float _2421;
  float _2422;
  float _2423;
  float _2448;
  int _2457;
  float _2486;
  float _2487;
  float _2488;
  float _2489;
  float _2502;
  int _2512;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2566;
  float _2567;
  float _2568;
  int _2607;
  float _2633;
  int _2649;
  float _2675;
  int _2691;
  float _2717;
  float _2881;
  float _2882;
  float _2883;
  float _2884;
  float _2885;
  float _2886;
  int _2937;
  float _2963;
  float _2975;
  float _2981;
  float _2982;
  float _2983;
  float _2984;
  float _2985;
  float _3018;
  float _3019;
  float _3020;
  int _3045;
  float _3071;
  float _3080;
  float _3081;
  float _3082;
  float _3101;
  float _3196;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3243;
  float _3244;
  float _3245;
  float _3246;
  float _3247;
  float _3248;
  float _3249;
  float _3250;
  float _3251;
  float _3252;
  float _3253;
  float _3254;
  float _3255;
  float _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3261;
  float _3262;
  half _3263;
  half _3264;
  half _3265;
  half _3266;
  float _3267;
  float _3268;
  float _3269;
  float _3270;
  half _3271;
  half _3272;
  half _3273;
  half _3274;
  half _3275;
  half _3276;
  half _3277;
  half _3278;
  half _3279;
  half _3280;
  half _3281;
  half _3282;
  half _3283;
  half _3284;
  int _3285;
  int _3286;
  int _3287;
  int _3288;
  float _3289;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  int _3297;
  int _3298;
  int _3299;
  int _3300;
  float _3301;
  float _3302;
  int _3303;
  int _172;
  int _176;
  int _178;
  uint _179;
  int _182;
  int _185;
  bool _187;
  bool _189;
  bool _191;
  bool _193;
  int16_t _195;
  int _196;
  uint _198;
  int _203;
  int _214;
  uint _231;
  float _233;
  float _234;
  uint _237;
  int _252;
  uint _256;
  int _259;
  int _261;
  int _262;
  int _263;
  int _268;
  int _295;
  int _297;
  int _305;
  int _306;
  bool _308;
  float _325;
  float _326;
  float _327;
  float _329;
  float _330;
  float _331;
  half _336;
  half _337;
  half _338;
  half _339;
  half _341;
  half _342;
  half _343;
  half _344;
  half _346;
  half _347;
  half _348;
  half _349;
  float _350;
  float _351;
  float _352;
  float _354;
  float _355;
  float _356;
  float _358;
  float _359;
  float _360;
  float _363;
  float _364;
  float _365;
  float _366;
  float _367;
  float _368;
  float _371;
  float _374;
  float _377;
  float _378;
  float _379;
  float _380;
  half _382;
  half _383;
  half _384;
  half _385;
  half _387;
  half _388;
  half _389;
  half _390;
  half _392;
  half _393;
  half _394;
  half _395;
  float _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _404;
  float _405;
  float _406;
  int _410;
  int _413;
  int _415;
  int _424;
  uint _428;
  uint _430;
  int _435;
  int _450;
  float _465;
  float _466;
  float _469;
  float _470;
  float _471;
  float _472;
  float _473;
  float _474;
  float _506;
  float _519;
  float _522;
  float _525;
  float _528;
  float _531;
  float _534;
  float _537;
  float _540;
  float _543;
  float _547;
  float _548;
  float _549;
  float _551;
  float _552;
  float _553;
  float _555;
  float _556;
  float _557;
  float _566;
  float _576;
  float _577;
  float _578;
  float _581;
  float _584;
  float _587;
  float _589;
  float _590;
  float _591;
  float _592;
  float _610;
  float _620;
  float _621;
  float _622;
  float _625;
  float _628;
  float _631;
  float _633;
  float _637;
  float _638;
  float _639;
  float _697;
  half _699;
  float _701;
  float _707;
  float _710;
  float _711;
  bool _713;
  float _715;
  uint _721;
  uint _724;
  int _726;
  int _727;
  int _728;
  bool _731;
  half _742;
  half _743;
  half _744;
  half _745;
  half _747;
  half _748;
  half _749;
  half _750;
  half _752;
  half _753;
  half _754;
  half _755;
  float _757;
  float _758;
  float _759;
  float _761;
  float _762;
  float _763;
  float _775;
  float _776;
  float _777;
  float _779;
  float _780;
  float _781;
  float _791;
  float _792;
  float _793;
  uint _797;
  half _799;
  half _800;
  half _801;
  half _802;
  half _804;
  half _805;
  half _806;
  half _807;
  half _809;
  half _810;
  half _811;
  half _812;
  float _814;
  float _815;
  float _816;
  float _818;
  float _819;
  float _820;
  float _836;
  float _837;
  float _838;
  uint _865;
  half _868;
  half _869;
  half _870;
  half _871;
  half _873;
  half _874;
  half _875;
  half _876;
  half _878;
  half _879;
  half _880;
  half _881;
  float _883;
  float _884;
  float _885;
  float _887;
  float _888;
  float _889;
  float _905;
  float _906;
  float _907;
  half _926;
  half _927;
  half _928;
  half _933;
  half _934;
  half _935;
  half _940;
  half _941;
  half _942;
  float _946;
  float _947;
  float _952;
  float _955;
  float _956;
  float _960;
  float _987;
  float _988;
  float _989;
  float _1042;
  float _1043;
  float _1048;
  float _1051;
  float _1052;
  float _1056;
  half _1086;
  half _1087;
  half _1088;
  half _1089;
  float _1090;
  float _1091;
  float _1092;
  float _1093;
  half _1095;
  half _1096;
  half _1097;
  half _1098;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  bool _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1125;
  float _1126;
  float _1127;
  float _1128;
  float _1137;
  float _1138;
  float _1139;
  float _1142;
  float _1143;
  float _1144;
  float _1145;
  float _1151;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1171;
  half _1173;
  float _1178;
  float _1180;
  float _1183;
  float _1185;
  int _1192;
  int _1193;
  int _1196;
  float _1214;
  float _1215;
  float _1216;
  float _1218;
  float _1220;
  float _1222;
  float _1230;
  float _1235;
  float _1239;
  float _1242;
  int _1250;
  float _1264;
  float _1267;
  float _1270;
  float _1273;
  float _1275;
  float _1276;
  float _1277;
  float _1278;
  float _1281;
  float _1284;
  float _1287;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1299;
  float _1306;
  float _1307;
  float _1308;
  float _1309;
  float _1312;
  float _1315;
  float _1318;
  float _1320;
  float _1329;
  float _1330;
  float _1331;
  float _1332;
  float _1335;
  float _1338;
  float _1341;
  float _1343;
  float _1353;
  float _1356;
  float _1359;
  float _1361;
  float _1367;
  float _1368;
  float _1369;
  float _1372;
  float _1375;
  float _1378;
  float _1380;
  float _1387;
  float _1390;
  float _1393;
  float _1395;
  float _1396;
  float _1397;
  float _1398;
  float _1401;
  float _1404;
  float _1407;
  float _1409;
  half _1421;
  float _1427;
  bool _1437;
  float _1444;
  half _1446;
  half _1447;
  half _1448;
  half _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  bool _1454;
  float _1455;
  float _1456;
  float _1457;
  float _1458;
  float _1467;
  float _1468;
  float _1469;
  float _1470;
  float _1472;
  float _1473;
  float _1474;
  float _1475;
  half _1477;
  half _1478;
  half _1479;
  half _1480;
  half _1482;
  half _1483;
  half _1484;
  half _1485;
  half _1487;
  half _1488;
  half _1489;
  half _1490;
  float _1492;
  float _1493;
  float _1494;
  float _1496;
  float _1497;
  float _1498;
  float _1514;
  float _1515;
  float _1516;
  float _1526;
  float _1527;
  float _1528;
  uint _1541;
  half _1543;
  half _1544;
  half _1545;
  half _1546;
  half _1548;
  half _1549;
  half _1550;
  half _1551;
  half _1553;
  half _1554;
  half _1555;
  half _1556;
  float _1558;
  float _1559;
  float _1560;
  float _1562;
  float _1563;
  float _1564;
  float _1580;
  float _1581;
  float _1582;
  int _1599;
  float _1602;
  float _1603;
  float _1604;
  uint _1612;
  half _1614;
  half _1615;
  half _1616;
  half _1617;
  half _1619;
  half _1620;
  half _1621;
  half _1622;
  half _1624;
  half _1625;
  half _1626;
  half _1627;
  float _1629;
  float _1630;
  float _1631;
  float _1633;
  float _1634;
  float _1635;
  float _1651;
  float _1652;
  float _1653;
  float _1663;
  float _1664;
  float _1665;
  float _1682;
  float _1683;
  float _1684;
  float _1690;
  float _1727;
  float _1728;
  float _1733;
  float _1736;
  float _1737;
  float _1741;
  float _1767;
  float _1768;
  float _1769;
  float _1775;
  float _1803;
  float _1804;
  float _1805;
  float _1806;
  float _1808;
  half _1810;
  float _1817;
  float _1820;
  float _1822;
  int _1826;
  int _1830;
  int _1831;
  int _1834;
  float _1852;
  float _1853;
  float _1854;
  half _1856;
  half _1857;
  half _1858;
  half _1859;
  half _1861;
  half _1862;
  half _1863;
  half _1864;
  half _1866;
  half _1867;
  half _1868;
  half _1869;
  float _1871;
  float _1872;
  float _1873;
  float _1875;
  float _1876;
  float _1877;
  float _1890;
  float _1891;
  float _1892;
  float _1903;
  float _1905;
  float _1907;
  float _1923;
  float _1926;
  float _1929;
  float _1931;
  float _1932;
  float _1933;
  float _1934;
  float _1937;
  float _1940;
  float _1943;
  float _1945;
  float _1953;
  float _1955;
  float _1956;
  float _1957;
  float _1959;
  float _1960;
  float _1961;
  float _1963;
  float _1966;
  float _1967;
  float _1969;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1981;
  float _1984;
  float _1987;
  float _1989;
  float _1998;
  float _1999;
  float _2000;
  float _2001;
  float _2004;
  float _2007;
  float _2010;
  float _2012;
  float _2022;
  float _2025;
  float _2028;
  float _2030;
  half _2045;
  float _2051;
  float _2060;
  float _2064;
  float _2084;
  float _2088;
  float _2089;
  float _2090;
  half _2095;
  float _2099;
  float _2101;
  float _2103;
  float _2105;
  float _2115;
  float _2116;
  float _2117;
  int _2121;
  float _2126;
  float _2138;
  float _2164;
  half _2174;
  half _2175;
  half _2176;
  half _2186;
  half _2187;
  half _2188;
  float _2218;
  float _2219;
  float _2220;
  int _2222;
  float _2225;
  float _2228;
  float _2230;
  int _2261;
  float _2263;
  float _2264;
  float _2265;
  float _2266;
  float _2268;
  float _2269;
  float _2270;
  float _2272;
  int _2274;
  float _2277;
  float _2288;
  float _2289;
  float _2290;
  float _2291;
  float _2293;
  float _2294;
  float _2295;
  float _2296;
  int _2298;
  uint _2300;
  uint _2304;
  uint _2307;
  uint _2310;
  uint _2319;
  int _2331;
  int _2333;
  int _2334;
  int _2338;
  int _2341;
  uint2 _2354;
  float4 _2363;
  int _2383;
  int _2385;
  int _2386;
  int _2387;
  int _2391;
  int _2394;
  uint2 _2407;
  float4 _2416;
  float _2427;
  float _2429;
  float _2431;
  float _2433;
  float _2434;
  float _2435;
  float _2436;
  bool _2439;
  int _2442;
  float _2446;
  int _2450;
  int _2451;
  int _2455;
  int _2458;
  uint2 _2471;
  float4 _2480;
  int _2496;
  float _2500;
  int _2504;
  int _2505;
  int _2506;
  int _2510;
  int _2513;
  uint2 _2526;
  float4 _2535;
  int _2551;
  float _2556;
  float _2557;
  float _2558;
  float _2562;
  float _2563;
  float _2564;
  float _2571;
  int _2573;
  int _2574;
  int _2581;
  int _2582;
  int _2583;
  int _2590;
  int _2591;
  int _2592;
  int _2599;
  int _2600;
  int _2601;
  int _2605;
  int _2608;
  uint2 _2621;
  int _2634;
  int _2641;
  int _2642;
  int _2643;
  int _2647;
  int _2650;
  uint2 _2663;
  int _2676;
  int _2683;
  int _2684;
  int _2685;
  int _2689;
  int _2692;
  uint2 _2705;
  int _2718;
  float _2725;
  float _2726;
  float _2727;
  int _2728;
  float _2735;
  float _2736;
  int _2738;
  float _2745;
  float _2746;
  float _2747;
  int _2748;
  float _2755;
  float _2756;
  float _2758;
  float _2759;
  float _2760;
  int _2764;
  float _2771;
  float _2772;
  int _2773;
  int _2780;
  int _2781;
  float _2790;
  int _2794;
  int _2801;
  int _2802;
  float _2835;
  float _2836;
  float _2837;
  float _2844;
  float _2845;
  float _2846;
  float _2892;
  float _2894;
  float _2896;
  float _2898;
  int _2902;
  float _2909;
  float _2910;
  int _2913;
  float _2920;
  float _2921;
  int _2922;
  int _2929;
  int _2930;
  int _2931;
  int _2935;
  int _2938;
  uint2 _2951;
  float _2965;
  float _2966;
  bool _2991;
  float _3000;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3005;
  float _3011;
  int _3021;
  float _3028;
  float _3029;
  int _3030;
  int _3037;
  int _3038;
  int _3039;
  int _3043;
  int _3046;
  uint2 _3059;
  float _3072;
  int _3083;
  float _3090;
  float _3091;
  float _3107;
  float _3108;
  float _3109;
  float _3110;
  float _3112;
  float _3113;
  float _3114;
  float _3115;
  float _3117;
  float _3118;
  float _3119;
  float _3120;
  float _3122;
  float _3123;
  float _3124;
  float _3125;
  float _3144;
  float _3149;
  int _3151;
  int _3155;
  int _3158;
  int _3161;
  int _3164;
  float _3167;
  float _3168;
  float _3184;
  float _3185;
  float _3212;
  float _3213;
  int _3221;
  int _3226;
  int _3228;
  int _3232;
  _26 = _drawIndex;
  _27 = WaveReadLaneFirst(_26);
  _30 = __3__37__0__0__g_particleRootSignatures[_27]._emitterBufferIndex;
  _32 = __3__37__0__0__g_particleRootSignatures[_27]._particleBlockIndex;
  _34 = __3__37__0__0__g_particleRootSignatures[_27]._baseVertexLocation;
  _36 = __3__37__0__0__g_particleRootSignatures[_27]._vertexBufferViewIndex;
  _37 = (uint)((uint)(_34)) + (uint)((uint)(SV_VertexID));
  _44 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._position.x;
  _45 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._position.y;
  _46 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._position.z;
  _47 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._position.w;
  _49 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._texcoord.x;
  _50 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._texcoord.y;
  _52 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._normal;
  _54 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_36 < (uint)50000), _36, 0))) + (uint)(0)))][_37]._color;
  _57 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMin.x;
  _58 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMin.y;
  _59 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMin.z;
  _61 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMax.x;
  _62 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMax.y;
  _63 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._particleBoundBoxMax.z;
  _76 = ((((float)((uint16_t)(_44))) * 1.5259022e-05f) * (_61 - _57)) + _57;
  _77 = ((((float)((uint16_t)(_45))) * 1.5259022e-05f) * (_62 - _58)) + _58;
  _83 = min(1.0f, ((((float)((uint16_t)((int16_t)(_47 & 1023)))) * 0.0019569471f) + -1.0f));
  _88 = min(1.0f, ((((float)((uint)((uint)(_52 & 1023)))) * 0.0019569471f) + -1.0f));
  _94 = sqrt(max(0.0f, ((1.0f - (_83 * _83)) - (_88 * _88))));
  _97 = select(((int16_t)_47 > (int16_t)-1), (-0.0f - _94), _94);
  _103 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_52)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
  _109 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_52)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
  _115 = sqrt(max(0.0f, ((1.0f - (_103 * _103)) - (_109 * _109))));
  _118 = ((float)((uint)((uint)((uint)((uint)(_52)) >> 30)))) * 0.33333334f;
  _121 = select((_118 < 0.5f), (-0.0f - _115), _115);
  _125 = float(_49);
  _126 = float(_50);
  _137 = ((float)((uint)((uint)(((uint)((uint)(_54)) >> 16) & 255)))) * 0.003921569f;
  _138 = ((float)((uint)((uint)(((uint)((uint)(_54)) >> 8) & 255)))) * 0.003921569f;
  _139 = ((float)((uint)((uint)(_54 & 255)))) * 0.003921569f;
  _143 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._constantFlags;
  _145 = (uint)((uint)(_32)) * (uint)(88);
  _149 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(8)))));
  _152 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(12)))));
  _155 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(16)))));
  _158 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(72)))));
  _161 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(84)))));
  _163 = (float)((uint)((uint)(_161 & 65535)));
  _164 = _163 * 1.525902e-05f;
  _167 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_145)) + (uint)(44)))));
  if (!(_167 == -1)) {
    _172 = __3__37__0__0__gpuPrivateEmitterUpdater[_167]._transformHolderIndex;
    _174 = _172;
  } else {
    _174 = -1;
  }
  _176 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._flags;
  _178 = select(((_143 & 4) != 0), 0, _155);
  _179 = (uint)((uint)(_178)) + (uint)((uint)(_149));
  _182 = select(((uint)_152 <= (uint)_155), 0, ((int)((uint)((uint)(_152)) - (uint)((uint)(_178)))));
  _185 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._particleRenderingFlags;
  _187 = ((_185 & 128) != 0);
  _189 = ((_143 & 2) != 0);
  _191 = ((_185 & 64) != 0);
  _193 = ((_185 & 192) != 0);
  _195 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._particleSegmentCount;
  _196 = (int)(min16uint)(_195);
  _198 = (uint)((uint)(select(_191, 1, _196))) * (uint)((uint)(_182));
  if (!((_185 & 33554432) == 0)) {
    _203 = _gpuParticleRenderCommonFlags;
    _207 = ((_203 & 4) != 0);
  } else {
    _207 = false;
  }
  _214 = select((((_185 & 16) != 0) && (!_207)), ((int)((uint)((uint)(_198)) + (uint)((uint)(SV_InstanceID ^ -1)))), SV_InstanceID);
  if ((uint)_198 > (uint)_214) {
    bool __defer_216_224 = false;
    if ((uint16_t)_195 < (uint16_t)2) {
      if (!(_195 == 1)) {
        _225 = 1.0f;
        __defer_216_224 = true;
      } else {
        _230 = 1.0f;
      }
    } else {
      _225 = (1.0f / ((float)((uint)((uint)((int)(_196) + (int)(-1))))));
      __defer_216_224 = true;
    }
    if (__defer_216_224) {
      _230 = (_225 * ((float)((uint)((uint)((uint)(SV_VertexID)) % (uint)((uint)(_196))))));
    }
    _231 = (uint)((uint)(_182)) + (uint)(-1);
    _233 = ((float)((uint)((uint)(_231)))) * _230;
    _234 = frac(_233);
    if (_191) {
      _237 = (uint)(floor(_233));
      _244 = _237;
      _245 = _237;
    } else {
      _244 = ((int)((uint)((float)((uint)((uint)((uint)(_214)) / (uint)((uint)(_196)))))));
      _245 = ((int)((uint)((uint)(_214)) % (uint)((uint)(_196))));
    }
    if (_207 && ((uint)_244 < (uint)_182)) {
      _252 = __3__37__0__0__particleSortedLocalIndexBuffer[((int)((uint)((uint)(_244)) + (uint)((uint)(_179))))];
      _254 = _252;
    } else {
      _254 = _244;
    }
    _256 = (uint)((uint)((int)min((uint)(_254), (uint)(_231)))) + (uint)((uint)(_179));
    _259 = __3__37__0__0__particleBuffer[_256]._particleID;
    _261 = __3__37__0__0__particleBuffer[_256]._spawnIndexInSpawnGroup_spawnCountInSpawnGroup;
    _262 = (uint)((uint)(_261)) >> 16;
    _263 = _261 & 65535;
    if (!((_185 & 2097152) == 0)) {
      _268 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._sequenceMetaIndex;
      _271 = ((uint)_268 < (uint)262144);
    } else {
      _271 = false;
    }
    if (!(((_185 & 2048) != 0) && ((_244 & 1) != 0))) {
      if (_187) {
        _291 = ((int)(uint)((int)((uint)((int)(_263) + (int)(-((int)(!_189)))) <= (uint)_262)));
      } else {
        if (_191) {
          _291 = ((int)(uint)((int)((uint)_231 <= (uint)_244)));
        } else {
          _291 = ((int)(uint)((int)((uint)_198 <= (uint)_244)));
        }
      }
      if (_291 == 0) {
        _295 = __3__37__0__0__particleBuffer[_256]._particleState_sequenceBlendFactor;
        _297 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._alignMode;
        if (_193) {
          _303 = ((int)((uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(1)))), (uint)(_231)))) + (uint)((uint)(_179))));
        } else {
          _303 = _256;
        }
        _305 = __3__37__0__0__particleBuffer[_303]._particleState_sequenceBlendFactor;
        _306 = (uint)((uint)(_305)) >> 16;
        _308 = ((_295 & -2120548352) == -2146959360);
        if (_193) {
          if (_308 && ((_306 & 32776) == 32776)) {
            _318 = ((_306 & 403) == 0);
          } else {
            _318 = false;
          }
          _321 = ((int)(uint)(_318));
        } else {
          _321 = ((int)(uint)(_308));
        }
        if (!(_321 == 0)) {
          _325 = __3__37__0__0__particleBuffer[_256]._emitterWorldPosition.x;
          _326 = __3__37__0__0__particleBuffer[_256]._emitterWorldPosition.y;
          _327 = __3__37__0__0__particleBuffer[_256]._emitterWorldPosition.z;
          _329 = _viewPos.x;
          _330 = _viewPos.y;
          _331 = _viewPos.z;
          _336 = __3__37__0__0__particleBuffer[_256]._emitterFrontWithScale.x;
          _337 = __3__37__0__0__particleBuffer[_256]._emitterFrontWithScale.y;
          _338 = __3__37__0__0__particleBuffer[_256]._emitterFrontWithScale.z;
          _339 = __3__37__0__0__particleBuffer[_256]._emitterFrontWithScale.w;
          _341 = __3__37__0__0__particleBuffer[_256]._emitterUpWithScale.x;
          _342 = __3__37__0__0__particleBuffer[_256]._emitterUpWithScale.y;
          _343 = __3__37__0__0__particleBuffer[_256]._emitterUpWithScale.z;
          _344 = __3__37__0__0__particleBuffer[_256]._emitterUpWithScale.w;
          _346 = __3__37__0__0__particleBuffer[_256]._emitterRightWithScale.x;
          _347 = __3__37__0__0__particleBuffer[_256]._emitterRightWithScale.y;
          _348 = __3__37__0__0__particleBuffer[_256]._emitterRightWithScale.z;
          _349 = __3__37__0__0__particleBuffer[_256]._emitterRightWithScale.w;
          _350 = float(_346);
          _351 = float(_347);
          _352 = float(_348);
          _354 = float(_341);
          _355 = float(_342);
          _356 = float(_343);
          _358 = float(_336);
          _359 = float(_337);
          _360 = float(_338);
          _363 = __3__37__0__0__particleBuffer[_256]._particleLocalPosition.x;
          _364 = __3__37__0__0__particleBuffer[_256]._particleLocalPosition.y;
          _365 = __3__37__0__0__particleBuffer[_256]._particleLocalPosition.z;
          _366 = float(_349) * _363;
          _367 = float(_344) * _364;
          _368 = float(_339) * _365;
          _371 = mad(_358, _368, mad(_354, _367, (_350 * _366)));
          _374 = mad(_359, _368, mad(_355, _367, (_351 * _366)));
          _377 = mad(_360, _368, mad(_356, _367, (_352 * _366)));
          _378 = (_325 - _329) + _371;
          _379 = (_326 - _330) + _374;
          _380 = (_327 - _331) + _377;
          _382 = __3__37__0__0__particleBuffer[_256]._particleFrontWithScale.x;
          _383 = __3__37__0__0__particleBuffer[_256]._particleFrontWithScale.y;
          _384 = __3__37__0__0__particleBuffer[_256]._particleFrontWithScale.z;
          _385 = __3__37__0__0__particleBuffer[_256]._particleFrontWithScale.w;
          _387 = __3__37__0__0__particleBuffer[_256]._particleUpWithScale.x;
          _388 = __3__37__0__0__particleBuffer[_256]._particleUpWithScale.y;
          _389 = __3__37__0__0__particleBuffer[_256]._particleUpWithScale.z;
          _390 = __3__37__0__0__particleBuffer[_256]._particleUpWithScale.w;
          _392 = __3__37__0__0__particleBuffer[_256]._particleRightWithScale.x;
          _393 = __3__37__0__0__particleBuffer[_256]._particleRightWithScale.y;
          _394 = __3__37__0__0__particleBuffer[_256]._particleRightWithScale.z;
          _395 = __3__37__0__0__particleBuffer[_256]._particleRightWithScale.w;
          _396 = float(_392);
          _397 = float(_393);
          _398 = float(_394);
          _399 = float(_395);
          _400 = float(_387);
          _401 = float(_388);
          _402 = float(_389);
          _403 = float(_390);
          _404 = float(_382);
          _405 = float(_383);
          _406 = float(_384);
          if (_271) {
            _410 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._sequenceInfo;
            _413 = (int)max((uint)(1), (uint)((((uint)((uint)(_410)) >> 16) & 255)));
            _415 = __3__37__0__0__particleBuffer[_256]._sequenceCoordinate;
            _424 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._sequenceMetaIndex;
            _428 = (uint)((uint)((uint)((uint)(_415 & 63)) * (uint)((uint)(_413))) + (uint)((uint)(_424))) + (uint)((uint)(((uint)((uint)(_415)) >> 6) & 63));
            _430 = (uint)((uint)((uint)(((uint)((uint)(_415)) >> 18) & 63)) + (uint)((uint)(_424))) + (uint)((uint)((uint)(((uint)((uint)(_415)) >> 12) & 63)) * (uint)((uint)(_413)));
            if ((uint)_430 < (uint)262144) {
              _435 = __3__37__0__0__sequenceMetaDataBuffer[_430];
              _437 = _435;
            } else {
              _437 = 65535;
            }
            if ((uint)_428 < (uint)262144) {
              _450 = __3__37__0__0__sequenceMetaDataBuffer[_428];
              _452 = _450;
            } else {
              _452 = 65535;
            }
            _465 = (float)((uint)((uint)((int)min((uint)(((uint)((uint)(_437)) >> 24)), (uint)(((uint)((uint)(_452)) >> 24))))));
            _466 = (float)((uint)((uint)((int)min((uint)(select(_193, 0, (((uint)((uint)(_437)) >> 16) & 255))), (uint)(select(_193, 0, (((uint)((uint)(_452)) >> 16) & 255)))))));
            _469 = _465 * 0.003921569f;
            _470 = _466 * 0.003921569f;
            _471 = ((float)((uint)((uint)((int)max((uint)((((uint)((uint)(_437)) >> 8) & 255)), (uint)((((uint)((uint)(_452)) >> 8) & 255))))))) - _465;
            _472 = _471 * 0.003921569f;
            _473 = ((float)((uint)((uint)((int)max((uint)(select(_193, 255, (_437 & 255))), (uint)(select(_193, 255, (_452 & 255)))))))) - _466;
            _474 = _473 * 0.003921569f;
            _486 = _469;
            _487 = _470;
            _488 = _472;
            _489 = _474;
            _490 = (((_469 + -0.5f) + (_471 * 0.0019607844f)) + (_472 * _76));
            _491 = (((0.5f - _470) - (_473 * 0.0019607844f)) + (_474 * _77));
          } else {
            _486 = 0.0f;
            _487 = 0.0f;
            _488 = 1.0f;
            _489 = 1.0f;
            _490 = _76;
            _491 = _77;
          }
          if (!_193) {
            bool __branch_chain_492;
            if ((uint)((int)((uint)((uint)(_297)) + (uint)(-1))) < (uint)2) {
              _500 = true;
              __branch_chain_492 = true;
            } else {
              if ((uint)((int)((uint)((uint)(_297)) + (uint)(-3))) < (uint)2) {
                _500 = (_297 == 3);
                __branch_chain_492 = true;
              } else {
                _687 = _396;
                _688 = _397;
                _689 = _398;
                _690 = _400;
                _691 = _401;
                _692 = _402;
                _693 = _404;
                _694 = _405;
                _695 = _406;
                __branch_chain_492 = false;
              }
            }
            if (__branch_chain_492) {
              _506 = sqrt(((_378 * _378) + (_379 * _379)) + (_380 * _380));
              if (!(_506 == 0.0f)) {
                _513 = (_378 / _506);
                _514 = (_379 / _506);
                _515 = (_380 / _506);
              } else {
                _513 = _378;
                _514 = _379;
                _515 = _380;
              }
              if (_500) {
                _519 = mad(_398, _352, mad(_397, _351, (_350 * _396)));
                _522 = mad(_398, _356, mad(_397, _355, (_354 * _396)));
                _525 = mad(_398, _360, mad(_397, _359, (_358 * _396)));
                _528 = mad(_402, _352, mad(_401, _351, (_350 * _400)));
                _531 = mad(_402, _356, mad(_401, _355, (_354 * _400)));
                _534 = mad(_402, _360, mad(_401, _359, (_358 * _400)));
                _537 = mad(_406, _352, mad(_405, _351, (_350 * _404)));
                _540 = mad(_406, _356, mad(_405, _355, (_354 * _404)));
                _543 = mad(_406, _360, mad(_405, _359, (_358 * _404)));
                if (_297 == 1) {
                  _547 = _viewRelative[0].x;
                  _548 = _viewRelative[1].x;
                  _549 = _viewRelative[2].x;
                  _551 = _viewRelative[0].y;
                  _552 = _viewRelative[1].y;
                  _553 = _viewRelative[2].y;
                  _555 = _viewRelative[0].z;
                  _556 = _viewRelative[1].z;
                  _557 = _viewRelative[2].z;
                  _650 = _547;
                  _651 = _551;
                  _652 = _555;
                  _653 = _548;
                  _654 = _552;
                  _655 = _556;
                  _656 = _549;
                  _657 = _553;
                  _658 = _557;
                } else {
                  if (_297 == 2) {
                    _566 = sqrt(((_519 * _519) + (_522 * _522)) + (_525 * _525));
                    if (!(_566 == 0.0f)) {
                      _573 = (_519 / _566);
                      _574 = (_522 / _566);
                      _575 = (_525 / _566);
                    } else {
                      _573 = _519;
                      _574 = _522;
                      _575 = _525;
                    }
                    _576 = -0.0f - _513;
                    _577 = -0.0f - _514;
                    _578 = -0.0f - _515;
                    _581 = (_574 * _578) - (_575 * _577);
                    _584 = (_575 * _576) - (_573 * _578);
                    _587 = (_573 * _577) - (_574 * _576);
                    _589 = rsqrt(dot(float3(_581, _584, _587), float3(_581, _584, _587)));  // [sem: invLength]
                    _590 = _581 * _589;
                    _591 = _584 * _589;
                    _592 = _587 * _589;
                    _650 = _573;
                    _651 = _574;
                    _652 = _575;
                    _653 = _590;
                    _654 = _591;
                    _655 = _592;
                    _656 = ((_575 * _591) - (_574 * _592));
                    _657 = ((_573 * _592) - (_575 * _590));
                    _658 = ((_574 * _590) - (_573 * _591));
                  } else {
                    if (_297 == 3) {
                      _610 = sqrt(((_528 * _528) + (_531 * _531)) + (_534 * _534));
                      if (!(_610 == 0.0f)) {
                        _617 = (_528 / _610);
                        _618 = (_531 / _610);
                        _619 = (_534 / _610);
                      } else {
                        _617 = _528;
                        _618 = _531;
                        _619 = _534;
                      }
                      _620 = -0.0f - _513;
                      _621 = -0.0f - _514;
                      _622 = -0.0f - _515;
                      _625 = (_618 * _622) - (_619 * _621);
                      _628 = (_619 * _620) - (_617 * _622);
                      _631 = (_617 * _621) - (_618 * _620);
                      _633 = rsqrt(dot(float3(_625, _628, _631), float3(_625, _628, _631)));  // [sem: invLength]
                      _637 = -0.0f - (_625 * _633);
                      _638 = -0.0f - (_628 * _633);
                      _639 = -0.0f - (_631 * _633);
                      _650 = _637;
                      _651 = _638;
                      _652 = _639;
                      _653 = _617;
                      _654 = _618;
                      _655 = _619;
                      _656 = ((_619 * _638) - (_618 * _639));
                      _657 = ((_617 * _639) - (_619 * _637));
                      _658 = ((_618 * _637) - (_617 * _638));
                    } else {
                      _650 = _350;
                      _651 = _351;
                      _652 = _352;
                      _653 = _354;
                      _654 = _355;
                      _655 = _356;
                      _656 = _358;
                      _657 = _359;
                      _658 = _360;
                    }
                  }
                }
                _687 = mad(_656, _525, mad(_653, _522, (_519 * _650)));
                _688 = mad(_657, _525, mad(_654, _522, (_519 * _651)));
                _689 = mad(_658, _525, mad(_655, _522, (_519 * _652)));
                _690 = mad(_656, _534, mad(_653, _531, (_528 * _650)));
                _691 = mad(_657, _534, mad(_654, _531, (_528 * _651)));
                _692 = mad(_658, _534, mad(_655, _531, (_528 * _652)));
                _693 = mad(_656, _543, mad(_653, _540, (_537 * _650)));
                _694 = mad(_657, _543, mad(_654, _540, (_537 * _651)));
                _695 = mad(_658, _543, mad(_655, _540, (_537 * _652)));
              } else {
                _687 = _396;
                _688 = _397;
                _689 = _398;
                _690 = _400;
                _691 = _401;
                _692 = _402;
                _693 = _404;
                _694 = _405;
                _695 = _406;
              }
            }
          } else {
            _687 = _396;
            _688 = _397;
            _689 = _398;
            _690 = _400;
            _691 = _401;
            _692 = _402;
            _693 = _404;
            _694 = _405;
            _695 = _406;
          }
          _697 = __3__37__0__0__particleBuffer[_256]._elapsedTime;
          _699 = __3__37__0__0__particleBuffer[_256]._initialScale_initialLifeTime.w;
          _701 = _697 / float(_699);
          _707 = sqrt(((_378 * _378) + (_379 * _379)) + (_380 * _380));
          _710 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_30]._cameraDistanceAlpha;
          _711 = _710 * _710;
          bool __defer_686_2145 = false;
          if (_193) {
            _713 = (_244 == 0);
            [branch]
            if (_191) {
              _715 = saturate(_234);  // [sem: _234_sat]
              _721 = (uint)((uint)((int)min((uint)(_244), (uint)(_231)))) + (uint)((uint)(_179));
              _724 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(1)))), (uint)(_231)))) + (uint)((uint)(_179));
              _726 = __3__37__0__0__particleBuffer[_721]._spawnIndexInSpawnGroup_spawnCountInSpawnGroup;
              _727 = (uint)((uint)(_726)) >> 16;
              _728 = _726 & 65535;
              if (!_187) {
                _735 = _713;
                _739 = _735;
                _740 = ((uint)_244 < (uint)((int)(_182) + (int)(-2)));
              } else {
                _731 = _713 || (_727 == 0);
                if (!((uint)_727 < (uint)((int)(_728) + (int)(-2)))) {
                  _735 = _731;
                  _739 = _735;
                  _740 = ((uint)_244 < (uint)((int)(_182) + (int)(-2)));
                } else {
                  _739 = _731;
                  _740 = true;
                }
              }
              _742 = __3__37__0__0__particleBuffer[_724]._emitterRightWithScale.x;
              _743 = __3__37__0__0__particleBuffer[_724]._emitterRightWithScale.y;
              _744 = __3__37__0__0__particleBuffer[_724]._emitterRightWithScale.z;
              _745 = __3__37__0__0__particleBuffer[_724]._emitterRightWithScale.w;
              _747 = __3__37__0__0__particleBuffer[_724]._emitterUpWithScale.x;
              _748 = __3__37__0__0__particleBuffer[_724]._emitterUpWithScale.y;
              _749 = __3__37__0__0__particleBuffer[_724]._emitterUpWithScale.z;
              _750 = __3__37__0__0__particleBuffer[_724]._emitterUpWithScale.w;
              _752 = __3__37__0__0__particleBuffer[_724]._emitterFrontWithScale.x;
              _753 = __3__37__0__0__particleBuffer[_724]._emitterFrontWithScale.y;
              _754 = __3__37__0__0__particleBuffer[_724]._emitterFrontWithScale.z;
              _755 = __3__37__0__0__particleBuffer[_724]._emitterFrontWithScale.w;
              _757 = __3__37__0__0__particleBuffer[_724]._particleLocalPosition.x;
              _758 = __3__37__0__0__particleBuffer[_724]._particleLocalPosition.y;
              _759 = __3__37__0__0__particleBuffer[_724]._particleLocalPosition.z;
              _761 = __3__37__0__0__particleBuffer[_724]._emitterWorldPosition.x;
              _762 = __3__37__0__0__particleBuffer[_724]._emitterWorldPosition.y;
              _763 = __3__37__0__0__particleBuffer[_724]._emitterWorldPosition.z;
              _775 = float(_752);
              _776 = float(_753);
              _777 = float(_754);
              _779 = _757 * float(_745);
              _780 = _758 * float(_750);
              _781 = _759 * float(_755);
              _791 = mad(_775, _781, mad(float(_747), _780, (_779 * float(_742)))) + (_761 - _329);
              _792 = mad(_776, _781, mad(float(_748), _780, (_779 * float(_743)))) + (_762 - _330);
              _793 = mad(_777, _781, mad(float(_749), _780, (_779 * float(_744)))) + (_763 - _331);
              if (_739) {
                _859 = _721;
                _860 = ((_378 * 2.0f) - _791);
                _861 = ((_379 * 2.0f) - _792);
                _862 = ((_380 * 2.0f) - _793);
              } else {
                _797 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(-1)))), (uint)(_231)))) + (uint)((uint)(_179));
                _799 = __3__37__0__0__particleBuffer[_797]._emitterRightWithScale.x;
                _800 = __3__37__0__0__particleBuffer[_797]._emitterRightWithScale.y;
                _801 = __3__37__0__0__particleBuffer[_797]._emitterRightWithScale.z;
                _802 = __3__37__0__0__particleBuffer[_797]._emitterRightWithScale.w;
                _804 = __3__37__0__0__particleBuffer[_797]._emitterUpWithScale.x;
                _805 = __3__37__0__0__particleBuffer[_797]._emitterUpWithScale.y;
                _806 = __3__37__0__0__particleBuffer[_797]._emitterUpWithScale.z;
                _807 = __3__37__0__0__particleBuffer[_797]._emitterUpWithScale.w;
                _809 = __3__37__0__0__particleBuffer[_797]._emitterFrontWithScale.x;
                _810 = __3__37__0__0__particleBuffer[_797]._emitterFrontWithScale.y;
                _811 = __3__37__0__0__particleBuffer[_797]._emitterFrontWithScale.z;
                _812 = __3__37__0__0__particleBuffer[_797]._emitterFrontWithScale.w;
                _814 = __3__37__0__0__particleBuffer[_797]._particleLocalPosition.x;
                _815 = __3__37__0__0__particleBuffer[_797]._particleLocalPosition.y;
                _816 = __3__37__0__0__particleBuffer[_797]._particleLocalPosition.z;
                _818 = __3__37__0__0__particleBuffer[_797]._emitterWorldPosition.x;
                _819 = __3__37__0__0__particleBuffer[_797]._emitterWorldPosition.y;
                _820 = __3__37__0__0__particleBuffer[_797]._emitterWorldPosition.z;
                _836 = _814 * float(_802);
                _837 = _815 * float(_807);
                _838 = _816 * float(_812);
                _859 = _797;
                _860 = ((_818 - _329) + mad(float(_809), _838, mad(float(_804), _837, (_836 * float(_799)))));
                _861 = ((_819 - _330) + mad(float(_810), _838, mad(float(_805), _837, (_836 * float(_800)))));
                _862 = ((_820 - _331) + mad(float(_811), _838, mad(float(_806), _837, (_836 * float(_801)))));
              }
              _865 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(2)))), (uint)(_231)))) + (uint)((uint)(_179));
              if (_740) {
                _868 = __3__37__0__0__particleBuffer[_865]._emitterRightWithScale.x;
                _869 = __3__37__0__0__particleBuffer[_865]._emitterRightWithScale.y;
                _870 = __3__37__0__0__particleBuffer[_865]._emitterRightWithScale.z;
                _871 = __3__37__0__0__particleBuffer[_865]._emitterRightWithScale.w;
                _873 = __3__37__0__0__particleBuffer[_865]._emitterUpWithScale.x;
                _874 = __3__37__0__0__particleBuffer[_865]._emitterUpWithScale.y;
                _875 = __3__37__0__0__particleBuffer[_865]._emitterUpWithScale.z;
                _876 = __3__37__0__0__particleBuffer[_865]._emitterUpWithScale.w;
                _878 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.x;
                _879 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.y;
                _880 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.z;
                _881 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.w;
                _883 = __3__37__0__0__particleBuffer[_865]._particleLocalPosition.x;
                _884 = __3__37__0__0__particleBuffer[_865]._particleLocalPosition.y;
                _885 = __3__37__0__0__particleBuffer[_865]._particleLocalPosition.z;
                _887 = __3__37__0__0__particleBuffer[_865]._emitterWorldPosition.x;
                _888 = __3__37__0__0__particleBuffer[_865]._emitterWorldPosition.y;
                _889 = __3__37__0__0__particleBuffer[_865]._emitterWorldPosition.z;
                _905 = _883 * float(_871);
                _906 = _884 * float(_876);
                _907 = _885 * float(_881);
                _921 = ((_887 - _329) + mad(float(_878), _907, mad(float(_873), _906, (_905 * float(_868)))));
                _922 = ((_888 - _330) + mad(float(_879), _907, mad(float(_874), _906, (_905 * float(_869)))));
                _923 = ((_889 - _331) + mad(float(_880), _907, mad(float(_875), _906, (_905 * float(_870)))));
              } else {
                _921 = _791;
                _922 = _792;
                _923 = _793;
              }
              if ((_185 & 8388608) == 0) {
                if (_740) {
                  _987 = _860 - _791;
                  _988 = _861 - _792;
                  _989 = _862 - _793;
                  _1013 = ((((_378 - _987) - _921) * _234) + _987);
                  _1014 = ((((_379 - _988) - _922) * _234) + _988);
                  _1015 = ((((_380 - _989) - _923) * _234) + _989);
                } else {
                  if (_721 == _724) {
                    _1013 = (_860 - _378);
                    _1014 = (_861 - _379);
                    _1015 = (_862 - _380);
                  } else {
                    _1013 = (_378 - _791);
                    _1014 = (_379 - _792);
                    _1015 = (_380 - _793);
                  }
                }
              } else {
                _926 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.x;
                _927 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.y;
                _928 = __3__37__0__0__particleBuffer[_865]._emitterFrontWithScale.z;
                _933 = __3__37__0__0__particleBuffer[_721]._emitterFrontWithScale.x;
                _934 = __3__37__0__0__particleBuffer[_721]._emitterFrontWithScale.y;
                _935 = __3__37__0__0__particleBuffer[_721]._emitterFrontWithScale.z;
                _940 = __3__37__0__0__particleBuffer[_859]._emitterFrontWithScale.x;
                _941 = __3__37__0__0__particleBuffer[_859]._emitterFrontWithScale.y;
                _942 = __3__37__0__0__particleBuffer[_859]._emitterFrontWithScale.z;
                _946 = _234 * _234;
                _947 = _946 * _234;
                _952 = ((1.0f - (_234 * 3.0f)) + (_946 * 3.0f)) - _947;
                _955 = _947 * 3.0f;
                _956 = (4.0f - (_946 * 6.0f)) + _955;
                _960 = (1.0f - _955) + ((_946 + _234) * 3.0f);
                _1013 = (((((float(_926) * _947) + (_775 * _960)) + (float(_933) * _956)) + (float(_940) * _952)) * 0.16666666f);
                _1014 = (((((float(_927) * _947) + (_776 * _960)) + (float(_934) * _956)) + (float(_941) * _952)) * 0.16666666f);
                _1015 = (((((float(_928) * _947) + (_777 * _960)) + (float(_935) * _956)) + (float(_942) * _952)) * 0.16666666f);
              }
              if (((uint)_182 < (uint)3) || (_187 && ((uint)_728 < (uint)3))) {
                _1082 = (lerp(_378, _791, _234));  // [sem: blended]
                _1083 = (lerp(_379, _792, _234));  // [sem: blended]
                _1084 = (lerp(_380, _793, _234));  // [sem: blended]
              } else {
                if (!_740) {
                  _1039 = ((_791 - _378) + _921);
                  _1040 = ((_792 - _379) + _922);
                  _1041 = ((_793 - _380) + _923);
                } else {
                  _1039 = _921;
                  _1040 = _922;
                  _1041 = _923;
                }
                _1042 = _234 * _234;
                _1043 = _1042 * _234;
                _1048 = ((1.0f - (_234 * 3.0f)) + (_1042 * 3.0f)) - _1043;
                _1051 = _1043 * 3.0f;
                _1052 = (4.0f - (_1042 * 6.0f)) + _1051;
                _1056 = (1.0f - _1051) + ((_1042 + _234) * 3.0f);
                _1082 = (((((_791 * _1056) + (_378 * _1052)) + (_860 * _1048)) + (_1039 * _1043)) * 0.16666666f);  // [sem: blended]
                _1083 = (((((_792 * _1056) + (_379 * _1052)) + (_861 * _1048)) + (_1040 * _1043)) * 0.16666666f);  // [sem: blended]
                _1084 = (((((_793 * _1056) + (_380 * _1052)) + (_862 * _1048)) + (_1041 * _1043)) * 0.16666666f);  // [sem: blended]
              }
              _1086 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.x;
              _1087 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.y;
              _1088 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.z;
              _1089 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.w;
              _1090 = float(_1086);
              _1091 = float(_1087);
              _1092 = float(_1088);
              _1093 = float(_1089);
              _1095 = __3__37__0__0__particleBuffer[_303]._particleUpWithScale.x;
              _1096 = __3__37__0__0__particleBuffer[_303]._particleUpWithScale.y;
              _1097 = __3__37__0__0__particleBuffer[_303]._particleUpWithScale.z;
              _1098 = __3__37__0__0__particleBuffer[_303]._particleUpWithScale.w;
              _1099 = float(_1095);
              _1100 = float(_1096);
              _1101 = float(_1097);
              _1102 = float(_1098);
              _1103 = (_259 == 0);
              _1104 = select(_1103, _1090, _687);
              _1105 = select(_1103, _1091, _688);
              _1106 = select(_1103, _1092, _689);
              _1107 = select(_1103, _1093, _399);
              _1108 = select(_1103, _1099, _690);
              _1109 = select(_1103, _1100, _691);
              _1110 = select(_1103, _1101, _692);
              _1111 = select(_1103, _1102, _403);
              _1120 = ((_1090 - _1104) * _715) + _1104;
              _1121 = ((_1091 - _1105) * _715) + _1105;
              _1122 = ((_1092 - _1106) * _715) + _1106;
              _1123 = ((_1093 - _1107) * _715) + _1107;
              _1125 = rsqrt(dot(float3(_1120, _1121, _1122), float3(_1120, _1121, _1122)));  // [sem: invLength]
              _1126 = _1120 * _1125;
              _1127 = _1121 * _1125;
              _1128 = _1122 * _1125;
              _1137 = ((_1099 - _1108) * _715) + _1108;
              _1138 = ((_1100 - _1109) * _715) + _1109;
              _1139 = ((_1101 - _1110) * _715) + _1110;
              _1142 = rsqrt(dot(float3(_1137, _1138, _1139), float3(_1137, _1138, _1139)));  // [sem: invLength]
              _1143 = _1137 * _1142;
              _1144 = _1138 * _1142;
              _1145 = _1139 * _1142;
              _1151 = sqrt(((_1014 * _1014) + (_1013 * _1013)) + (_1015 * _1015));
              if (!(_1151 == 0.0f)) {
                _1158 = (_1013 / _1151);
                _1159 = (_1014 / _1151);
                _1160 = (_1015 / _1151);
              } else {
                _1158 = _1013;
                _1159 = _1014;
                _1160 = _1015;
              }
              _1166 = sqrt(((_1083 * _1083) + (_1082 * _1082)) + (_1084 * _1084));
              _1167 = _1082 / _1166;
              _1168 = _1083 / _1166;
              _1169 = _1084 / _1166;
              _1171 = __3__37__0__0__particleBuffer[_303]._elapsedTime;
              _1173 = __3__37__0__0__particleBuffer[_303]._initialScale_initialLifeTime.w;
              _1178 = _701 + (_715 * ((_1171 / float(_1173)) - _701));
              if (_187) {
                _1180 = (float)((uint)((uint)(_262)));
                _1183 = (float)((uint)((uint)((int)(_263) + (int)(-1))));
                _1185 = saturate((_715 + _1180) / _1183);  // [sem: expr_sat]
                if (!((_185 & 32) == 0)) {
                  _1192 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._externalPositionInfo;
                  _1193 = (uint)((uint)(_1192)) >> 16;
                  _1196 = select((_1192 == -1), 2, (_1192 & 65535));
                  if (!((_143 & 131072) == 0)) {
                    _1202 = ((int)((uint)((uint)((int)max((uint)(_1196), (uint)(2)))) + (uint)(-2)));
                    _1203 = ((int)(_1193) + (int)(1));
                  } else {
                    _1202 = _1196;
                    _1203 = _1193;
                  }
                  _1214 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1180 / _1183) * ((float)((uint)((uint)((uint)(_1202)) + (uint)(-1)))))))) + (uint)((uint)(_1203))))].x;
                  _1215 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1180 / _1183) * ((float)((uint)((uint)((uint)(_1202)) + (uint)(-1)))))))) + (uint)((uint)(_1203))))].y;
                  _1216 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1180 / _1183) * ((float)((uint)((uint)((uint)(_1202)) + (uint)(-1)))))))) + (uint)((uint)(_1203))))].z;
                  _1218 = (_325 - _1214) + _371;
                  _1220 = (_326 - _1215) + _374;
                  _1222 = (_327 - _1216) + _377;
                  _1257 = sqrt(((_1220 * _1220) + (_1218 * _1218)) + (_1222 * _1222));
                  _1258 = _1185;
                } else {
                  _1257 = _1185;
                  _1258 = _1185;
                }
              } else {
                _1230 = saturate(_230);  // [sem: _230_sat]
                if (!((_185 & 32) == 0)) {
                  _1235 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_30]._ribbonFixedUVScale;
                  if (_1235 > 0.0f) {
                    _1239 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._elapsedTime;
                    _1242 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._lifeTimeMin;
                    _1257 = ((1.0f - _1178) + frac((_1239 * _1235) / max(0.01f, _1242)));
                    _1258 = _1230;
                  } else {
                    _1250 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._maxParticleCount;
                    _1257 = ((_715 + ((float)((uint)((uint)(_259))))) / ((float)((uint)((uint)((uint)(_1250)) + (uint)(-1)))));
                    _1258 = _1230;
                  }
                } else {
                  _1257 = _1230;
                  _1258 = _1230;
                }
              }
              if ((_297 != 0) && (_297 != 6)) {
                _1264 = abs(dot(float3(_1158, _1159, _1160), float3(_1167, _1168, _1169)));
                _1267 = (_1169 * _1159) - (_1168 * _1160);
                _1270 = (_1167 * _1160) - (_1169 * _1158);
                _1273 = (_1168 * _1158) - (_1167 * _1159);
                _1275 = rsqrt(dot(float3(_1267, _1270, _1273), float3(_1267, _1270, _1273)));  // [sem: invLength]
                _1276 = _1275 * _1267;
                _1277 = _1275 * _1270;
                _1278 = _1275 * _1273;
                _1281 = (_1277 * _1160) - (_1278 * _1159);
                _1284 = (_1278 * _1158) - (_1276 * _1160);
                _1287 = (_1276 * _1159) - (_1277 * _1158);
                _1289 = rsqrt(dot(float3(_1281, _1284, _1287), float3(_1281, _1284, _1287)));  // [sem: invLength]
                _1290 = _1281 * _1289;
                _1291 = _1284 * _1289;
                _1292 = _1287 * _1289;
                if (((_185 & 16777216) == 0) && (_1264 > 0.98f)) {
                  _1299 = (1.0f - _1264) * 50.0f;
                  _1414 = (_1276 * _1299);
                  _1415 = (_1277 * _1299);
                  _1416 = (_1278 * _1299);
                  _1417 = _1290;
                  _1418 = _1291;
                  _1419 = _1292;
                } else {
                  _1414 = _1276;
                  _1415 = _1277;
                  _1416 = _1278;
                  _1417 = _1290;
                  _1418 = _1291;
                  _1419 = _1292;
                }
              } else {
                if (_187) {
                  _1306 = rsqrt(dot(float3(_1126, _1127, _1128), float3(_1126, _1127, _1128)));  // [sem: invLength]
                  _1307 = _1306 * _1126;
                  _1308 = _1306 * _1127;
                  _1309 = _1306 * _1128;
                  _1312 = (_1308 * _1160) - (_1309 * _1159);
                  _1315 = (_1309 * _1158) - (_1307 * _1160);
                  _1318 = (_1307 * _1159) - (_1308 * _1158);
                  _1320 = rsqrt(dot(float3(_1312, _1315, _1318), float3(_1312, _1315, _1318)));  // [sem: invLength]
                  if (!(!(abs(dot(float3(_1307, _1308, _1309), float3(_1158, _1159, _1160))) >= 0.999f))) {
                    _1329 = rsqrt(dot(float3(_1143, _1144, _1145), float3(_1143, _1144, _1145)));  // [sem: invLength]
                    _1330 = _1329 * _1143;
                    _1331 = _1329 * _1144;
                    _1332 = _1329 * _1145;
                    _1335 = (_1332 * _1159) - (_1331 * _1160);
                    _1338 = (_1330 * _1160) - (_1332 * _1158);
                    _1341 = (_1331 * _1158) - (_1330 * _1159);
                    _1343 = rsqrt(dot(float3(_1335, _1338, _1341), float3(_1335, _1338, _1341)));  // [sem: invLength]
                    _1348 = (_1335 * _1343);
                    _1349 = (_1338 * _1343);
                    _1350 = (_1341 * _1343);
                  } else {
                    _1348 = (_1312 * _1320);
                    _1349 = (_1315 * _1320);
                    _1350 = (_1318 * _1320);
                  }
                  _1353 = (_1350 * _1159) - (_1349 * _1160);
                  _1356 = (_1348 * _1160) - (_1350 * _1158);
                  _1359 = (_1349 * _1158) - (_1348 * _1159);
                  _1361 = rsqrt(dot(float3(_1353, _1356, _1359), float3(_1353, _1356, _1359)));  // [sem: invLength]
                  _1414 = (_1353 * _1361);
                  _1415 = (_1356 * _1361);
                  _1416 = (_1361 * _1359);
                  _1417 = _1348;
                  _1418 = _1349;
                  _1419 = _1350;
                } else {
                  if ((_185 & 4194304) == 0) {
                    _1387 = (_1160 * _1127) - (_1159 * _1128);
                    _1390 = (_1158 * _1128) - (_1160 * _1126);
                    _1393 = (_1159 * _1126) - (_1158 * _1127);
                    _1395 = rsqrt(dot(float3(_1387, _1390, _1393), float3(_1387, _1390, _1393)));  // [sem: invLength]
                    _1396 = _1395 * _1387;
                    _1397 = _1395 * _1390;
                    _1398 = _1395 * _1393;
                    _1401 = (_1398 * _1159) - (_1397 * _1160);
                    _1404 = (_1396 * _1160) - (_1398 * _1158);
                    _1407 = (_1397 * _1158) - (_1396 * _1159);
                    _1409 = rsqrt(dot(float3(_1401, _1404, _1407), float3(_1401, _1404, _1407)));  // [sem: invLength]
                    _1414 = (_1401 * _1409);
                    _1415 = (_1404 * _1409);
                    _1416 = (_1407 * _1409);
                    _1417 = _1396;
                    _1418 = _1397;
                    _1419 = _1398;
                  } else {
                    _1367 = -0.0f - _1143;
                    _1368 = -0.0f - _1144;
                    _1369 = -0.0f - _1145;
                    _1372 = (_1159 * _1369) - (_1160 * _1368);
                    _1375 = (_1160 * _1367) - (_1158 * _1369);
                    _1378 = (_1158 * _1368) - (_1159 * _1367);
                    _1380 = rsqrt(dot(float3(_1372, _1375, _1378), float3(_1372, _1375, _1378)));  // [sem: invLength]
                    _1414 = (_1380 * _1372);
                    _1415 = (_1380 * _1375);
                    _1416 = (_1380 * _1378);
                    _1417 = _1367;
                    _1418 = _1368;
                    _1419 = _1369;
                  }
                }
              }
              _1421 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._fixedParticleScaleRatio;
              _1427 = (_1123 * _490) * ((float(_1421) * (_1166 + -1.0f)) + 1.0f);
              _2146 = _1178;
              _2147 = _1414;
              _2148 = _1415;
              _2149 = _1416;
              _2150 = _1123;
              _2151 = _1158;
              _2152 = _1159;
              _2153 = _1160;
              _2154 = (lerp(_1111, _1102, _715));  // [sem: blended]
              _2155 = _1417;
              _2156 = _1418;
              _2157 = _1419;
              _2158 = _1257;
              _2159 = _1258;
              _2160 = ((_1427 * _1414) + _1082);
              _2161 = ((_1427 * _1415) + _1083);
              _2162 = ((_1427 * _1416) + _1084);
              _2163 = _711;
            } else {
              _1437 = ((uint)SV_VertexID < (uint)2) || (SV_VertexID == 4);
              // [sem: expr_sat]
              _1444 = saturate(((float)((uint)((uint)((uint)(_245)) + (uint)((uint)(((int)(uint)(_1437)) ^ 1))))) / ((float)((uint16_t)(_195))));
              _1446 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.x;
              _1447 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.y;
              _1448 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.z;
              _1449 = __3__37__0__0__particleBuffer[_303]._particleRightWithScale.w;
              _1450 = float(_1446);
              _1451 = float(_1447);
              _1452 = float(_1448);
              _1453 = float(_1449);
              _1454 = (_259 == 0);
              _1455 = select(_1454, _1450, _687);
              _1456 = select(_1454, _1451, _688);
              _1457 = select(_1454, _1452, _689);
              _1458 = select(_1454, _1453, _399);
              _1467 = ((_1450 - _1455) * _1444) + _1455;
              _1468 = ((_1451 - _1456) * _1444) + _1456;
              _1469 = ((_1452 - _1457) * _1444) + _1457;
              _1470 = ((_1453 - _1458) * _1444) + _1458;
              _1472 = rsqrt(dot(float3(_1467, _1468, _1469), float3(_1467, _1468, _1469)));  // [sem: invLength]
              _1473 = _1467 * _1472;
              _1474 = _1468 * _1472;
              _1475 = _1469 * _1472;
              _1477 = __3__37__0__0__particleBuffer[_303]._emitterRightWithScale.x;
              _1478 = __3__37__0__0__particleBuffer[_303]._emitterRightWithScale.y;
              _1479 = __3__37__0__0__particleBuffer[_303]._emitterRightWithScale.z;
              _1480 = __3__37__0__0__particleBuffer[_303]._emitterRightWithScale.w;
              _1482 = __3__37__0__0__particleBuffer[_303]._emitterUpWithScale.x;
              _1483 = __3__37__0__0__particleBuffer[_303]._emitterUpWithScale.y;
              _1484 = __3__37__0__0__particleBuffer[_303]._emitterUpWithScale.z;
              _1485 = __3__37__0__0__particleBuffer[_303]._emitterUpWithScale.w;
              _1487 = __3__37__0__0__particleBuffer[_303]._emitterFrontWithScale.x;
              _1488 = __3__37__0__0__particleBuffer[_303]._emitterFrontWithScale.y;
              _1489 = __3__37__0__0__particleBuffer[_303]._emitterFrontWithScale.z;
              _1490 = __3__37__0__0__particleBuffer[_303]._emitterFrontWithScale.w;
              _1492 = __3__37__0__0__particleBuffer[_303]._particleLocalPosition.x;
              _1493 = __3__37__0__0__particleBuffer[_303]._particleLocalPosition.y;
              _1494 = __3__37__0__0__particleBuffer[_303]._particleLocalPosition.z;
              _1496 = __3__37__0__0__particleBuffer[_303]._emitterWorldPosition.x;
              _1497 = __3__37__0__0__particleBuffer[_303]._emitterWorldPosition.y;
              _1498 = __3__37__0__0__particleBuffer[_303]._emitterWorldPosition.z;
              _1514 = _1492 * float(_1480);
              _1515 = _1493 * float(_1485);
              _1516 = _1494 * float(_1490);
              _1526 = mad(float(_1487), _1516, mad(float(_1482), _1515, (_1514 * float(_1477)))) + (_1496 - _329);
              _1527 = mad(float(_1488), _1516, mad(float(_1483), _1515, (_1514 * float(_1478)))) + (_1497 - _330);
              _1528 = mad(float(_1489), _1516, mad(float(_1484), _1515, (_1514 * float(_1479)))) + (_1498 - _331);
              if (_187 && (_262 == 0)) {
                _1596 = ((_378 * 2.0f) - _1526);
                _1597 = ((_379 * 2.0f) - _1527);
                _1598 = ((_380 * 2.0f) - _1528);
              } else {
                _1541 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(-1)))), (uint)(_231)))) + (uint)((uint)(_179));
                _1543 = __3__37__0__0__particleBuffer[_1541]._emitterRightWithScale.x;
                _1544 = __3__37__0__0__particleBuffer[_1541]._emitterRightWithScale.y;
                _1545 = __3__37__0__0__particleBuffer[_1541]._emitterRightWithScale.z;
                _1546 = __3__37__0__0__particleBuffer[_1541]._emitterRightWithScale.w;
                _1548 = __3__37__0__0__particleBuffer[_1541]._emitterUpWithScale.x;
                _1549 = __3__37__0__0__particleBuffer[_1541]._emitterUpWithScale.y;
                _1550 = __3__37__0__0__particleBuffer[_1541]._emitterUpWithScale.z;
                _1551 = __3__37__0__0__particleBuffer[_1541]._emitterUpWithScale.w;
                _1553 = __3__37__0__0__particleBuffer[_1541]._emitterFrontWithScale.x;
                _1554 = __3__37__0__0__particleBuffer[_1541]._emitterFrontWithScale.y;
                _1555 = __3__37__0__0__particleBuffer[_1541]._emitterFrontWithScale.z;
                _1556 = __3__37__0__0__particleBuffer[_1541]._emitterFrontWithScale.w;
                _1558 = __3__37__0__0__particleBuffer[_1541]._particleLocalPosition.x;
                _1559 = __3__37__0__0__particleBuffer[_1541]._particleLocalPosition.y;
                _1560 = __3__37__0__0__particleBuffer[_1541]._particleLocalPosition.z;
                _1562 = __3__37__0__0__particleBuffer[_1541]._emitterWorldPosition.x;
                _1563 = __3__37__0__0__particleBuffer[_1541]._emitterWorldPosition.y;
                _1564 = __3__37__0__0__particleBuffer[_1541]._emitterWorldPosition.z;
                _1580 = _1558 * float(_1546);
                _1581 = _1559 * float(_1551);
                _1582 = _1560 * float(_1556);
                _1596 = ((_1562 - _329) + mad(float(_1553), _1582, mad(float(_1548), _1581, (_1580 * float(_1543)))));
                _1597 = ((_1563 - _330) + mad(float(_1554), _1582, mad(float(_1549), _1581, (_1580 * float(_1544)))));
                _1598 = ((_1564 - _331) + mad(float(_1555), _1582, mad(float(_1550), _1581, (_1580 * float(_1545)))));
              }
              _1599 = (int)(_263) + (int)(-2);
              _1602 = _1598 - _1528;
              _1603 = _1597 - _1527;
              _1604 = _1596 - _1526;
              if (_187 && ((uint)_262 < (uint)_1599)) {
                _1612 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_244)) + (uint)(2)))), (uint)(_231)))) + (uint)((uint)(_179));
                _1614 = __3__37__0__0__particleBuffer[_1612]._emitterRightWithScale.x;
                _1615 = __3__37__0__0__particleBuffer[_1612]._emitterRightWithScale.y;
                _1616 = __3__37__0__0__particleBuffer[_1612]._emitterRightWithScale.z;
                _1617 = __3__37__0__0__particleBuffer[_1612]._emitterRightWithScale.w;
                _1619 = __3__37__0__0__particleBuffer[_1612]._emitterUpWithScale.x;
                _1620 = __3__37__0__0__particleBuffer[_1612]._emitterUpWithScale.y;
                _1621 = __3__37__0__0__particleBuffer[_1612]._emitterUpWithScale.z;
                _1622 = __3__37__0__0__particleBuffer[_1612]._emitterUpWithScale.w;
                _1624 = __3__37__0__0__particleBuffer[_1612]._emitterFrontWithScale.x;
                _1625 = __3__37__0__0__particleBuffer[_1612]._emitterFrontWithScale.y;
                _1626 = __3__37__0__0__particleBuffer[_1612]._emitterFrontWithScale.z;
                _1627 = __3__37__0__0__particleBuffer[_1612]._emitterFrontWithScale.w;
                _1629 = __3__37__0__0__particleBuffer[_1612]._particleLocalPosition.x;
                _1630 = __3__37__0__0__particleBuffer[_1612]._particleLocalPosition.y;
                _1631 = __3__37__0__0__particleBuffer[_1612]._particleLocalPosition.z;
                _1633 = __3__37__0__0__particleBuffer[_1612]._emitterWorldPosition.x;
                _1634 = __3__37__0__0__particleBuffer[_1612]._emitterWorldPosition.y;
                _1635 = __3__37__0__0__particleBuffer[_1612]._emitterWorldPosition.z;
                _1651 = _1629 * float(_1617);
                _1652 = _1630 * float(_1622);
                _1653 = _1631 * float(_1627);
                _1663 = mad(float(_1624), _1653, mad(float(_1619), _1652, (_1651 * float(_1614)))) + (_1633 - _329);
                _1664 = mad(float(_1625), _1653, mad(float(_1620), _1652, (_1651 * float(_1615)))) + (_1634 - _330);
                _1665 = mad(float(_1626), _1653, mad(float(_1621), _1652, (_1651 * float(_1616)))) + (_1635 - _331);
                _1673 = _1663;
                _1674 = _1664;
                _1675 = _1665;
                _1676 = ((_378 - _1604) - _1663);
                _1677 = ((_379 - _1603) - _1664);
                _1678 = ((_380 - _1602) - _1665);
              } else {
                _1673 = _1526;
                _1674 = _1527;
                _1675 = _1528;
                _1676 = (_378 - _1596);
                _1677 = (_379 - _1597);
                _1678 = (_380 - _1598);
              }
              _1682 = (_1678 * _1444) + _1602;
              _1683 = (_1677 * _1444) + _1603;
              _1684 = (_1676 * _1444) + _1604;
              _1690 = sqrt(((_1683 * _1683) + (_1684 * _1684)) + (_1682 * _1682));
              if (!(_1690 == 0.0f)) {
                _1697 = (_1684 / _1690);
                _1698 = (_1683 / _1690);
                _1699 = (_1682 / _1690);
              } else {
                _1697 = _1684;
                _1698 = _1683;
                _1699 = _1682;
              }
              if (_187 && ((uint)_263 < (uint)3)) {
                _1792 = _1697;
                _1793 = _1698;
                _1794 = _1699;
                _1795 = (lerp(_378, _1526, _1444));  // [sem: blended]
                _1796 = (lerp(_379, _1527, _1444));  // [sem: blended]
                _1797 = (lerp(_380, _1528, _1444));  // [sem: blended]
              } else {
                if (_187 && ((uint)_1599 <= (uint)_262)) {
                  _1723 = ((_1526 - _378) + _1673);
                  _1724 = ((_1527 - _379) + _1674);
                  _1725 = ((_1528 - _380) + _1675);
                } else {
                  _1723 = _1673;
                  _1724 = _1674;
                  _1725 = _1675;
                }
                if (_189) {
                  _1767 = _1526 - _378;
                  _1768 = _1527 - _379;
                  _1769 = _1528 - _380;
                  _1775 = sqrt(((_1768 * _1768) + (_1767 * _1767)) + (_1769 * _1769));
                  if (!(_1775 == 0.0f)) {
                    _1782 = (_1767 / _1775);
                    _1783 = (_1768 / _1775);
                    _1784 = (_1769 / _1775);
                  } else {
                    _1782 = _1767;
                    _1783 = _1768;
                    _1784 = _1769;
                  }
                  _1792 = _1782;
                  _1793 = _1783;
                  _1794 = _1784;
                  _1795 = ((_1767 * _1444) + _378);  // [sem: blended]
                  _1796 = ((_1768 * _1444) + _379);  // [sem: blended]
                  _1797 = ((_1769 * _1444) + _380);  // [sem: blended]
                } else {
                  _1727 = _1444 * _1444;
                  _1728 = _1727 * _1444;
                  _1733 = ((1.0f - (_1444 * 3.0f)) + (_1727 * 3.0f)) - _1728;
                  _1736 = _1728 * 3.0f;
                  _1737 = (4.0f - (_1727 * 6.0f)) + _1736;
                  _1741 = (1.0f - _1736) + ((_1727 + _1444) * 3.0f);
                  _1792 = _1697;
                  _1793 = _1698;
                  _1794 = _1699;
                  _1795 = (((((_1526 * _1741) + (_1737 * _378)) + (_1596 * _1733)) + (_1723 * _1728)) * 0.16666666f);  // [sem: blended]
                  _1796 = (((((_1527 * _1741) + (_1737 * _379)) + (_1597 * _1733)) + (_1724 * _1728)) * 0.16666666f);  // [sem: blended]
                  _1797 = (((((_1528 * _1741) + (_1737 * _380)) + (_1598 * _1733)) + (_1725 * _1728)) * 0.16666666f);  // [sem: blended]
                }
              }
              _1803 = sqrt(((_1796 * _1796) + (_1795 * _1795)) + (_1797 * _1797));
              _1804 = _1795 / _1803;
              _1805 = _1796 / _1803;
              _1806 = _1797 / _1803;
              _1808 = __3__37__0__0__particleBuffer[_303]._elapsedTime;
              _1810 = __3__37__0__0__particleBuffer[_303]._initialScale_initialLifeTime.w;
              if (_187) {
                _1817 = (float)((uint)((uint)(_262)));
                _1820 = (float)((uint)((uint)((int)(_263) + (int)(-1))));
                _1822 = saturate((_1444 + _1817) / _1820);  // [sem: expr_sat]
                if (!((_185 & 32) == 0)) {
                  _1826 = select(_1437, _256, _303);
                  _1830 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._externalPositionInfo;
                  _1831 = (uint)((uint)(_1830)) >> 16;
                  _1834 = select((_1830 == -1), 2, (_1830 & 65535));
                  if (!((_143 & 131072) == 0)) {
                    _1840 = ((int)((uint)((uint)((int)max((uint)(_1834), (uint)(2)))) + (uint)(-2)));
                    _1841 = ((int)(_1831) + (int)(1));
                  } else {
                    _1840 = _1834;
                    _1841 = _1831;
                  }
                  _1852 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1817 / _1820) * ((float)((uint)((uint)((uint)(_1840)) + (uint)(-1)))))))) + (uint)((uint)(_1841))))].x;
                  _1853 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1817 / _1820) * ((float)((uint)((uint)((uint)(_1840)) + (uint)(-1)))))))) + (uint)((uint)(_1841))))].y;
                  _1854 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1817 / _1820) * ((float)((uint)((uint)((uint)(_1840)) + (uint)(-1)))))))) + (uint)((uint)(_1841))))].z;
                  _1856 = __3__37__0__0__particleBuffer[_1826]._emitterRightWithScale.x;
                  _1857 = __3__37__0__0__particleBuffer[_1826]._emitterRightWithScale.y;
                  _1858 = __3__37__0__0__particleBuffer[_1826]._emitterRightWithScale.z;
                  _1859 = __3__37__0__0__particleBuffer[_1826]._emitterRightWithScale.w;
                  _1861 = __3__37__0__0__particleBuffer[_1826]._emitterUpWithScale.x;
                  _1862 = __3__37__0__0__particleBuffer[_1826]._emitterUpWithScale.y;
                  _1863 = __3__37__0__0__particleBuffer[_1826]._emitterUpWithScale.z;
                  _1864 = __3__37__0__0__particleBuffer[_1826]._emitterUpWithScale.w;
                  _1866 = __3__37__0__0__particleBuffer[_1826]._emitterFrontWithScale.x;
                  _1867 = __3__37__0__0__particleBuffer[_1826]._emitterFrontWithScale.y;
                  _1868 = __3__37__0__0__particleBuffer[_1826]._emitterFrontWithScale.z;
                  _1869 = __3__37__0__0__particleBuffer[_1826]._emitterFrontWithScale.w;
                  _1871 = __3__37__0__0__particleBuffer[_1826]._particleLocalPosition.x;
                  _1872 = __3__37__0__0__particleBuffer[_1826]._particleLocalPosition.y;
                  _1873 = __3__37__0__0__particleBuffer[_1826]._particleLocalPosition.z;
                  _1875 = __3__37__0__0__particleBuffer[_1826]._emitterWorldPosition.x;
                  _1876 = __3__37__0__0__particleBuffer[_1826]._emitterWorldPosition.y;
                  _1877 = __3__37__0__0__particleBuffer[_1826]._emitterWorldPosition.z;
                  _1890 = _1871 * float(_1859);
                  _1891 = _1872 * float(_1864);
                  _1892 = _1873 * float(_1869);
                  _1903 = (_1875 - _1852) + mad(float(_1866), _1892, mad(float(_1861), _1891, (_1890 * float(_1856))));
                  _1905 = mad(float(_1867), _1892, mad(float(_1862), _1891, (_1890 * float(_1857)))) + (_1876 - _1853);
                  _1907 = mad(float(_1868), _1892, mad(float(_1863), _1891, (_1890 * float(_1858)))) + (_1877 - _1854);
                  _1915 = sqrt(((_1905 * _1905) + (_1903 * _1903)) + (_1907 * _1907));
                  _1916 = _1822;
                } else {
                  _1915 = _1822;
                  _1916 = _1822;
                }
              } else {
                _1915 = _126;
                _1916 = _126;
              }
              if ((_297 != 0) && (_297 != 6)) {
                _1923 = (_1806 * _1793) - (_1805 * _1794);
                _1926 = (_1804 * _1794) - (_1806 * _1792);
                _1929 = (_1805 * _1792) - (_1804 * _1793);
                _1931 = rsqrt(dot(float3(_1923, _1926, _1929), float3(_1923, _1926, _1929)));  // [sem: invLength]
                _1932 = _1931 * _1923;
                _1933 = _1931 * _1926;
                _1934 = _1931 * _1929;
                _1937 = (_1933 * _1794) - (_1934 * _1793);
                _1940 = (_1934 * _1792) - (_1932 * _1794);
                _1943 = (_1932 * _1793) - (_1933 * _1792);
                _1945 = rsqrt(dot(float3(_1937, _1940, _1943), float3(_1937, _1940, _1943)));  // [sem: invLength]
                _2035 = _1932;
                _2036 = _1933;
                _2037 = _1934;
                _2038 = _1792;
                _2039 = _1793;
                _2040 = _1794;
                _2041 = (_1937 * _1945);
                _2042 = (_1940 * _1945);
                _2043 = (_1943 * _1945);
              } else {
                if (_187) {
                  if (_297 == 6) {
                    _1953 = -0.0f - _1794;
                    _1955 = rsqrt(dot(float3(_1953, 0.0f, _1792), float3(_1953, 0.0f, _1792)));  // [sem: invLength]
                    _1956 = _1955 * _1953;
                    _1957 = _1955 * _1792;
                    _1959 = rsqrt(dot(float3(_1956, 0.0f, _1957), float3(_1956, 0.0f, _1957)));  // [sem: invLength]
                    _1960 = _1959 * _1956;
                    _1961 = _1959 * _1957;
                    _1963 = -0.0f - (_1793 * _1961);
                    _1966 = (_1961 * _1792) - (_1960 * _1794);
                    _1967 = _1960 * _1793;
                    _1969 = rsqrt(dot(float3(_1963, _1966, _1967), float3(_1963, _1966, _1967)));  // [sem: invLength]
                    _2035 = _1956;
                    _2036 = 0.0f;
                    _2037 = _1957;
                    _2038 = _1792;
                    _2039 = _1793;
                    _2040 = _1794;
                    _2041 = (_1969 * _1963);
                    _2042 = (_1966 * _1969);
                    _2043 = (_1967 * _1969);
                  } else {
                    _1975 = rsqrt(dot(float3(_1473, _1474, _1475), float3(_1473, _1474, _1475)));  // [sem: invLength]
                    _1976 = _1975 * _1473;
                    _1977 = _1975 * _1474;
                    _1978 = _1975 * _1475;
                    _1981 = (_1977 * _1794) - (_1978 * _1793);
                    _1984 = (_1978 * _1792) - (_1976 * _1794);
                    _1987 = (_1976 * _1793) - (_1977 * _1792);
                    _1989 = rsqrt(dot(float3(_1981, _1984, _1987), float3(_1981, _1984, _1987)));  // [sem: invLength]
                    if (!(!(abs(dot(float3(_1976, _1977, _1978), float3(_1792, _1793, _1794))) >= 0.999f))) {
                      _1998 = rsqrt(dot(float3(_690, _691, _692), float3(_690, _691, _692)));  // [sem: invLength]
                      _1999 = _1998 * _690;
                      _2000 = _1998 * _691;
                      _2001 = _1998 * _692;
                      _2004 = (_2001 * _1793) - (_2000 * _1794);
                      _2007 = (_1999 * _1794) - (_2001 * _1792);
                      _2010 = (_2000 * _1792) - (_1999 * _1793);
                      _2012 = rsqrt(dot(float3(_2004, _2007, _2010), float3(_2004, _2007, _2010)));  // [sem: invLength]
                      _2017 = (_2004 * _2012);
                      _2018 = (_2007 * _2012);
                      _2019 = (_2010 * _2012);
                    } else {
                      _2017 = (_1981 * _1989);
                      _2018 = (_1984 * _1989);
                      _2019 = (_1987 * _1989);
                    }
                    _2022 = (_2019 * _1793) - (_2018 * _1794);
                    _2025 = (_2017 * _1794) - (_2019 * _1792);
                    _2028 = (_2018 * _1792) - (_2017 * _1793);
                    _2030 = rsqrt(dot(float3(_2022, _2025, _2028), float3(_2022, _2025, _2028)));  // [sem: invLength]
                    _2035 = (_2022 * _2030);
                    _2036 = (_2025 * _2030);
                    _2037 = (_2030 * _2028);
                    _2038 = _1792;
                    _2039 = _1793;
                    _2040 = _1794;
                    _2041 = _2017;
                    _2042 = _2018;
                    _2043 = _2019;
                  }
                } else {
                  _2035 = _1473;
                  _2036 = _1474;
                  _2037 = _1475;
                  _2038 = _690;
                  _2039 = _691;
                  _2040 = _692;
                  _2041 = _693;
                  _2042 = _694;
                  _2043 = _695;
                }
              }
              _2045 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._fixedParticleScaleRatio;
              _2051 = (_1470 * _490) * ((float(_2045) * (_1803 + -1.0f)) + 1.0f);
              _2146 = (_701 + (_1444 * ((_1808 / float(_1810)) - _701)));
              _2147 = _2035;
              _2148 = _2036;
              _2149 = _2037;
              _2150 = _1470;
              _2151 = _2038;
              _2152 = _2039;
              _2153 = _2040;
              _2154 = _403;  // [sem: blended]
              _2155 = _2041;
              _2156 = _2042;
              _2157 = _2043;
              _2158 = _1915;
              _2159 = _1916;
              _2160 = ((_2051 * _2035) + _1795);
              _2161 = ((_2051 * _2036) + _1796);
              _2162 = ((_2051 * _2037) + _1797);
              _2163 = _711;
            }
            __defer_686_2145 = true;
          } else {
            _2060 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._cameraDistanceMin;
            if (!(_2060 <= 0.0f)) {
              _2064 = _fadeoutDistance;
              if (!(((_185 & 16384) != 0) || (_2064 < 0.01f))) {
                _2076 = saturate((_707 - _2060) / max(0.001f, (_2060 * 2.0f)));  // [sem: expr_sat]
              } else {
                _2076 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _2076 = 1.0f;  // [sem: expr_sat]
            }
            _2084 = max(0.25f, exp2(log2(((_2076 * _2076) * 0.9f) + 0.1f) * 1.2f)) * _711;
            if (!(_707 <= _2060)) {
              _2088 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._pivotOffset.x;
              _2089 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._pivotOffset.y;
              _2090 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._pivotOffset.z;
              _2095 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._fixedParticleScaleRatio;
              _2099 = (float(_2095) * (_707 + -1.0f)) + 1.0f;
              // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
              // Description: Works out the sprite's on-screen width and height in render pixels from its size, its distance and the render height, and scales its two corner terms by what the fix returns (1 when the sprite is left alone). The pivot is not scaled, so a glint stays centred where the game centres the sprite. The boost is the value the game hands the pixel shader in TEXCOORD14.x. An emitter that feeds the volumetric fog (rendering flag 65536) is passed as not self-lit, which leaves it alone: its pixel shader adds to the fog for every pixel drawn.
              float _renodxDepth = dot(float3(_viewProjRelativeNoJitter[3].x, _viewProjRelativeNoJitter[3].y, _viewProjRelativeNoJitter[3].z), float3(_378, _379, _380)) + _viewProjRelativeNoJitter[3].w;
              float _renodxPixelsPerUnit = length(float3(_viewProjRelativeNoJitter[1].x, _viewProjRelativeNoJitter[1].y, _viewProjRelativeNoJitter[1].z)) * _bufferSizeAndInvSize.y * 0.5f / max(_renodxDepth, 1e-4f);
              float2 _renodxSize = float2(abs(_399) * length(float3(_687, _688, _689)), abs(_403) * length(float3(_690, _691, _692))) * abs(_2099) * _renodxPixelsPerUnit;
              float _renodxBoost = ((_185 & 65536) != 0) ? 0.0f : max(select((__3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveLightPreset < 0.0f), 1.0f, 0.0f), __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveAdaptationRatio);
              float2 _renodxScale = FineParticleEnlarge(_renodxSize, _renodxBoost, float2(_490, _491), __3__37__0__0__particleBuffer[_256]._particleID, __3__37__0__0__particleBuffer[_256]._elapsedTime, _renodxGlint);
              _2101 = ((_2088 + (_490 * _renodxScale.x)) * _399) * _2099;
              _2103 = ((_2089 + (_491 * _renodxScale.y)) * _403) * _2099;
              // RenoDX: <<< [Patch: FineParticleFix]
              _2105 = (((((((float)((uint16_t)(_46))) * 1.5259022e-05f) * (_63 - _59)) + _59) + _2090) * float(_385)) * _2099;
              _2115 = mad(_693, _2105, mad(_690, _2103, (_2101 * _687))) + _378;
              _2116 = mad(_694, _2105, mad(_691, _2103, (_2101 * _688))) + _379;
              _2117 = mad(_695, _2105, mad(_692, _2103, (_2101 * _689))) + _380;
              if (!((_185 & 4) == 0)) {
                _2121 = SV_VertexID & -2;
                if (_2121 == 2) {
                  _2126 = max(0.0f, (_403 - _399)) * 0.5f;
                  _2146 = _701;
                  _2147 = _687;
                  _2148 = _688;
                  _2149 = _689;
                  _2150 = _399;
                  _2151 = _690;
                  _2152 = _691;
                  _2153 = _692;
                  _2154 = _403;  // [sem: blended]
                  _2155 = _693;
                  _2156 = _694;
                  _2157 = _695;
                  _2158 = _126;
                  _2159 = _126;
                  _2160 = ((_2126 * _690) + _2115);
                  _2161 = ((_2126 * _691) + _2116);
                  _2162 = ((_2126 * _692) + _2117);
                  _2163 = _2084;
                } else {
                  if (_2121 == 4) {
                    _2138 = max(0.0f, (_403 - _399)) * 0.5f;
                    _2146 = _701;
                    _2147 = _687;
                    _2148 = _688;
                    _2149 = _689;
                    _2150 = _399;
                    _2151 = _690;
                    _2152 = _691;
                    _2153 = _692;
                    _2154 = _403;  // [sem: blended]
                    _2155 = _693;
                    _2156 = _694;
                    _2157 = _695;
                    _2158 = _126;
                    _2159 = _126;
                    _2160 = (_2115 - (_2138 * _690));
                    _2161 = (_2116 - (_2138 * _691));
                    _2162 = (_2117 - (_2138 * _692));
                    _2163 = _2084;
                  } else {
                    _2146 = _701;
                    _2147 = _687;
                    _2148 = _688;
                    _2149 = _689;
                    _2150 = _399;
                    _2151 = _690;
                    _2152 = _691;
                    _2153 = _692;
                    _2154 = _403;  // [sem: blended]
                    _2155 = _693;
                    _2156 = _694;
                    _2157 = _695;
                    _2158 = _126;
                    _2159 = _126;
                    _2160 = _2115;
                    _2161 = _2116;
                    _2162 = _2117;
                    _2163 = _2084;
                  }
                }
              } else {
                _2146 = _701;
                _2147 = _687;
                _2148 = _688;
                _2149 = _689;
                _2150 = _399;
                _2151 = _690;
                _2152 = _691;
                _2153 = _692;
                _2154 = _403;  // [sem: blended]
                _2155 = _693;
                _2156 = _694;
                _2157 = _695;
                _2158 = _126;
                _2159 = _126;
                _2160 = _2115;
                _2161 = _2116;
                _2162 = _2117;
                _2163 = _2084;
              }
              __defer_686_2145 = true;
            } else {
              _3243 = 0.0f;
              _3244 = 0.0f;
              _3245 = 0.0f;
              _3246 = 0.0f;
              _3247 = 0.0f;
              _3248 = 0.0f;
              _3249 = 0.0f;
              _3250 = 0.0f;
              _3251 = asfloat(0x7FC00000u);
              _3252 = asfloat(0x7FC00000u);
              _3253 = asfloat(0x7FC00000u);
              _3254 = asfloat(0x7FC00000u);
              _3255 = 0.0f;
              _3256 = 0.0f;
              _3257 = 0.0f;
              _3258 = 0.0f;
              _3259 = 0.0f;
              _3260 = 0.0f;
              _3261 = 0.0f;
              _3262 = 0.0f;
              _3263 = 0.0h;
              _3264 = 0.0h;
              _3265 = 0.0h;
              _3266 = 0.0h;
              _3267 = 0.0f;
              _3268 = 0.0f;
              _3269 = 0.0f;
              _3270 = 0.0f;
              _3271 = 0.0h;
              _3272 = 0.0h;
              _3273 = 0.0h;
              _3274 = 0.0h;
              _3275 = 0.0h;
              _3276 = 0.0h;
              _3277 = 0.0h;
              _3278 = 0.0h;
              _3279 = 0.0h;
              _3280 = 0.0h;
              _3281 = 0.0h;
              _3282 = 0.0h;
              _3283 = 0.0h;
              _3284 = 0.0h;
              _3285 = 0;
              _3286 = 0;
              _3287 = 0;
              _3288 = 0;
              _3289 = 0.0f;
              _3290 = 0.0f;
              _3291 = 0.0f;
              _3292 = 0.0f;
              _3293 = 0.0f;
              _3294 = 0.0f;
              _3295 = 0.0f;
              _3296 = 0.0f;
              _3297 = 0;
              _3298 = 0;
              _3299 = 0;
              _3300 = 0;
              _3301 = 0.0f;
              _3302 = 0.0f;
              _3303 = 0;
            }
          }
          if (__defer_686_2145) {
            _2164 = select((abs(_118 + -0.5f) < 0.25f), 1.0f, -1.0f);
            _2174 = half(mad(_2155, _97, mad(_2151, _88, (_2147 * _83))));
            _2175 = half(mad(_2156, _97, mad(_2152, _88, (_2148 * _83))));
            _2176 = half(mad(_2157, _97, mad(_2153, _88, (_2149 * _83))));
            _2186 = half(mad(_2155, _121, mad(_2151, _109, (_2147 * _103))));
            _2187 = half(mad(_2156, _121, mad(_2152, _109, (_2148 * _103))));
            _2188 = half(mad(_2157, _121, mad(_2153, _109, (_2149 * _103))));
            if (((_143 & 1) != 0) && ((_176 & 262144) != 0)) {
              _2215 = frac(_2146);
            } else {
              _2215 = _2146;
            }
            _2218 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_30]._effectOpacity;
            _2219 = saturate(_2218);  // [sem: _2218_sat]
            _2220 = ((((float)((uint)((uint)((uint)((uint)(_54)) >> 24)))) * 0.003921569f) * _2163) * _2219;
            _2222 = __3__37__0__0__particleBuffer[_256]._capturedSceneColor;
            _2225 = (float)((uint)((uint)(((uint)((uint)(_2222)) >> 16) & 255)));
            _2228 = (float)((uint)((uint)(((uint)((uint)(_2222)) >> 8) & 255)));
            _2230 = (float)((uint)((uint)(_2222 & 255)));
            _2261 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._textureSplineAllocIndex;
            _2263 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._baseColor.x;
            _2264 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._baseColor.y;
            _2265 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._baseColor.z;
            _2266 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._baseColor.w;
            _2268 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveColor.x;
            _2269 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveColor.y;
            _2270 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveColor.z;
            _2272 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveLightPreset;
            _2274 = _isPhotosensitiveMode_isAllolwBlood;
            _2277 = abs(_2272);
            if (!((_2274 & 2) == 0)) {
              _2284 = ((saturate(_2277 * 0.01f) * 49.0f) + 1.0f);
            } else {
              _2284 = _2277;
            }
            _2288 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._uvTilingAndOffset.x;
            _2289 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._uvTilingAndOffset.y;
            _2290 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._uvTilingAndOffset.z;
            _2291 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._uvTilingAndOffset.w;
            _2293 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._distortionUVTilingAndOffset.x;
            _2294 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._distortionUVTilingAndOffset.y;
            _2295 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._distortionUVTilingAndOffset.z;
            _2296 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._distortionUVTilingAndOffset.w;
            _2298 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._effectRandomSeed;
            _2300 = (uint)((uint)(_2298 ^ _158)) + (uint)(374761393);
            _2304 = (uint)((uint)((int)((int)((uint)((uint)(_2300)) << 17)) | (int)((uint)((uint)(_2300)) >> 15))) * (uint)(668265263);
            _2307 = (uint)((uint)(((uint)((uint)(_2304)) >> 15) ^ _2304)) * (uint)(-2048144777);
            _2310 = (uint)((uint)(((uint)((uint)(_2307)) >> 13) ^ _2307)) * (uint)(-1028477379);
            if (!((_143 & 524288) == 0)) {
              _2319 = (uint)((uint)((uint)((uint)(((uint)((uint)(_2310)) >> 16) ^ _2310)) + (uint)((uint)((uint)(_259)) * (uint)(-1640531535))) * (uint)(214013)) + (uint)(2531011);
              _2329 = (((float)((uint)((uint)((uint)((int)(((int)((uint)((uint)((uint)(_2319)) * (uint)(214013)) + (uint)(2531011))) & -65536) | (int)((uint)((uint)(_2319)) >> 16))) % (uint)(32767)))) * 3.051944e-05f);
            } else {
              _2329 = _2215;
            }
            _2331 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            _2333 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._splineIndex[0];
            _2334 = _2333 & 128;
            if (!(_2334 == 0)) {
              _2338 = _splinePresetTextureIndex;
              _2340 = _2338;
            } else {
              _2340 = _2261;
            }
            _2341 = _2333 & 127;
            if ((_2341 != 127) && (_2340 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2340 < (uint)65000), _2340, 0))) + (uint)(0))))].GetDimensions(_2354.x, _2354.y);
              _2363 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2340 < (uint)65000), _2340, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2329 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2341)) + (uint)((uint)(select((_2334 != 0), 0, _2331)))))) + 0.5f) / ((float)((uint)(_2354.y))))), 0.0f);
              _2369 = _2363.x;
              _2370 = _2363.y;
              _2371 = _2363.z;
              _2372 = _2363.w;
            } else {
              _2369 = 1.0f;
              _2370 = 1.0f;
              _2371 = 1.0f;
              _2372 = 1.0f;
            }
            _2383 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            _2385 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._splineIndex[2];
            _2386 = (uint)((uint)(_2385)) >> 8;
            _2387 = _2386 & 128;
            if (!(_2387 == 0)) {
              _2391 = _splinePresetTextureIndex;
              _2393 = _2391;
            } else {
              _2393 = _2261;
            }
            _2394 = _2386 & 127;
            if ((_2394 != 127) && (_2393 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2393 < (uint)65000), _2393, 0))) + (uint)(0))))].GetDimensions(_2407.x, _2407.y);
              _2416 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2393 < (uint)65000), _2393, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2329 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2394)) + (uint)((uint)(select((_2387 != 0), 0, _2383)))))) + 0.5f) / ((float)((uint)(_2407.y))))), 0.0f);
              _2421 = _2416.x;
              _2422 = _2416.y;
              _2423 = _2416.z;
            } else {
              _2421 = 1.0f;
              _2422 = 1.0f;
              _2423 = 1.0f;
            }
            _2427 = _2284 * _2219;
            _2429 = (_2427 * _2268) * max(0.0f, _2421);
            _2431 = (_2427 * _2269) * max(0.0f, _2422);
            _2433 = (_2427 * _2270) * max(0.0f, _2423);
            _2434 = max(0.0f, (max(0.0f, _2369) * _2263));
            _2435 = max(0.0f, (max(0.0f, _2370) * _2264));
            _2436 = max(0.0f, (max(0.0f, _2371) * _2265));
            _2439 = ((_143 & 4096) != 0);
            _2442 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            if (_2439) {
              _2446 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._emitterPlayTimeRatio;
              _2448 = _2446;
            } else {
              _2448 = _2215;
            }
            _2450 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._splineIndex[1];
            _2451 = _2450 & 128;
            if (!(_2451 == 0)) {
              _2455 = _splinePresetTextureIndex;
              _2457 = _2455;
            } else {
              _2457 = _2261;
            }
            _2458 = _2450 & 127;
            if ((_2458 != 127) && (_2457 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2457 < (uint)65000), _2457, 0))) + (uint)(0))))].GetDimensions(_2471.x, _2471.y);
              _2480 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2457 < (uint)65000), _2457, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2448 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2458)) + (uint)((uint)(select((_2451 != 0), 0, _2442)))))) + 0.5f) / ((float)((uint)(_2471.y))))), 0.0f);
              _2486 = _2480.x;
              _2487 = _2480.y;
              _2488 = _2480.z;
              _2489 = _2480.w;
            } else {
              _2486 = 1.0f;
              _2487 = 1.0f;
              _2488 = 1.0f;
              _2489 = 1.0f;
            }
            _2496 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            if (_2439) {
              _2500 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._emitterPlayTimeRatio;
              _2502 = _2500;
            } else {
              _2502 = _2215;
            }
            _2504 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._splineIndex[1];
            _2505 = (uint)((uint)(_2504)) >> 8;
            _2506 = _2505 & 128;
            if (!(_2506 == 0)) {
              _2510 = _splinePresetTextureIndex;
              _2512 = _2510;
            } else {
              _2512 = _2261;
            }
            _2513 = _2505 & 127;
            if ((_2513 != 127) && (_2512 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2512 < (uint)65000), _2512, 0))) + (uint)(0))))].GetDimensions(_2526.x, _2526.y);
              _2535 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2512 < (uint)65000), _2512, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2502 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2513)) + (uint)((uint)(select((_2506 != 0), 0, _2496)))))) + 0.5f) / ((float)((uint)(_2526.y))))), 0.0f);
              _2541 = _2535.x;
              _2542 = _2535.y;
              _2543 = _2535.z;
              _2544 = _2535.w;
            } else {
              _2541 = 1.0f;
              _2542 = 1.0f;
              _2543 = 1.0f;
              _2544 = 1.0f;
            }
            _2551 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_30]._renderCBVIndex;
            if (_174 == -1) {
              _2562 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_32]._transform_spawnRatio)[0].w;
              _2563 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_32]._transform_spawnRatio)[1].w;
              _2564 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_32]._transform_spawnRatio)[2].w;
              _2566 = _2562;
              _2567 = _2563;
              _2568 = _2564;
            } else {
              _2556 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_174]._transformSplitScale)[0].w;
              _2557 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_174]._transformSplitScale)[1].w;
              _2558 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_174]._transformSplitScale)[2].w;
              _2566 = _2556;
              _2567 = _2557;
              _2568 = _2558;
            }
            _2571 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveLightPreset;
            _2573 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            _2574 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2581 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2574 < (uint)170000), _2574, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
            _2582 = WaveReadLaneFirst(_2581);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2583 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2590 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2583 < (uint)170000), _2583, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags2;
            _2591 = WaveReadLaneFirst(_2590);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2592 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2599 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2592 < (uint)170000), _2592, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fresnelAlphaSpline;
            _2600 = WaveReadLaneFirst(_2599);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2601 = _2600 & 128;
            if (!(_2601 == 0)) {
              _2605 = _splinePresetTextureIndex;
              _2607 = _2605;
            } else {
              _2607 = _2261;
            }
            _2608 = _2600 & 127;
            if ((_2608 != 127) && (_2607 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2607 < (uint)65000), _2607, 0))) + (uint)(0))))].GetDimensions(_2621.x, _2621.y);
              _2633 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2607 < (uint)65000), _2607, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2215 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2608)) + (uint)((uint)(select((_2601 != 0), 0, _2573)))))) + 0.5f) / ((float)((uint)(_2621.y))))), 0.0f))).x);
            } else {
              _2633 = 1.0f;
            }
            _2634 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2641 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2634 < (uint)170000), _2634, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._alphaTestSpline;
            _2642 = WaveReadLaneFirst(_2641);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2643 = _2642 & 128;
            if (!(_2643 == 0)) {
              _2647 = _splinePresetTextureIndex;
              _2649 = _2647;
            } else {
              _2649 = _2261;
            }
            _2650 = _2642 & 127;
            if ((_2650 != 127) && (_2649 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2649 < (uint)65000), _2649, 0))) + (uint)(0))))].GetDimensions(_2663.x, _2663.y);
              _2675 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2649 < (uint)65000), _2649, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2215 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2650)) + (uint)((uint)(select((_2643 != 0), 0, _2573)))))) + 0.5f) / ((float)((uint)(_2663.y))))), 0.0f))).x);
            } else {
              _2675 = 1.0f;
            }
            _2676 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2683 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2676 < (uint)170000), _2676, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._sceneDistortionIntensitySpline;
            _2684 = WaveReadLaneFirst(_2683);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2685 = _2684 & 128;
            if (!(_2685 == 0)) {
              _2689 = _splinePresetTextureIndex;
              _2691 = _2689;
            } else {
              _2691 = _2261;
            }
            _2692 = _2684 & 127;
            if ((_2692 != 127) && (_2691 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0))))].GetDimensions(_2705.x, _2705.y);
              _2717 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2215 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2692)) + (uint)((uint)(select((_2685 != 0), 0, _2573)))))) + 0.5f) / ((float)((uint)(_2705.y))))), 0.0f))).x);
            } else {
              _2717 = 1.0f;
            }
            _2718 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2725 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2718 < (uint)170000), _2718, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._sceneDistortionIntensity;
            _2726 = WaveReadLaneFirst(_2725);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2727 = _2726 * _2717;
            _2728 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2735 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2728 < (uint)170000), _2728, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._selfDistortionIntensity;
            _2736 = WaveReadLaneFirst(_2735);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2738 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2745 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2738 < (uint)170000), _2738, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._alphaTest;
            _2746 = WaveReadLaneFirst(_2745);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2747 = _2746 * _2675;
            _2748 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2755 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2748 < (uint)170000), _2748, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fresnelAlpha;
            _2756 = WaveReadLaneFirst(_2755);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2758 = select(((_2225 * 0.003921569f) < 0.04045f), (_2225 * 0.000303527f), exp2(log2((_2225 * 0.003717127f) + 0.052132703f) * 2.4f)) * _137;
            _2759 = select(((_2228 * 0.003921569f) < 0.04045f), (_2228 * 0.000303527f), exp2(log2((_2228 * 0.003717127f) + 0.052132703f) * 2.4f)) * _138;
            _2760 = select(((_2230 * 0.003921569f) < 0.04045f), (_2230 * 0.000303527f), exp2(log2((_2230 * 0.003717127f) + 0.052132703f) * 2.4f)) * _139;
            if (!((_2591 & 2) == 0)) {
              _2764 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2771 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2764 < (uint)170000), _2764, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetColorLerpRatio;
              _2772 = WaveReadLaneFirst(_2771);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2773 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2780 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2773 < (uint)170000), _2773, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetEmissiveColor;
              _2781 = WaveReadLaneFirst(_2780);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2790 = _2571 * 0.003921569f;
              _2794 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2801 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2794 < (uint)170000), _2794, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetBaseColor;
              _2802 = WaveReadLaneFirst(_2801);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2835 = select((_2434 <= 0.0031308f), (_2434 * 12.92f), (((pow(_2434, 0.41666666f)) * 1.055f) + -0.055f));
              _2836 = select((_2435 <= 0.0031308f), (_2435 * 12.92f), (((pow(_2435, 0.41666666f)) * 1.055f) + -0.055f));
              _2837 = select((_2436 <= 0.0031308f), (_2436 * 12.92f), (((pow(_2436, 0.41666666f)) * 1.055f) + -0.055f));
              _2844 = (((((float)((uint)((uint)(((uint)((uint)(_2802)) >> 16) & 255)))) * 0.003921569f) - _2835) * _2772) + _2835;
              _2845 = (((((float)((uint)((uint)(((uint)((uint)(_2802)) >> 8) & 255)))) * 0.003921569f) - _2836) * _2772) + _2836;
              _2846 = (((((float)((uint)((uint)(_2802 & 255)))) * 0.003921569f) - _2837) * _2772) + _2837;
              _2881 = select((_2844 < 0.04045f), (_2844 * 0.07739938f), exp2(log2((_2844 + 0.055f) * 0.94786733f) * 2.4f));
              _2882 = select((_2845 < 0.04045f), (_2845 * 0.07739938f), exp2(log2((_2845 + 0.055f) * 0.94786733f) * 2.4f));
              _2883 = select((_2846 < 0.04045f), (_2846 * 0.07739938f), exp2(log2((_2846 + 0.055f) * 0.94786733f) * 2.4f));
              _2884 = ((((((float)((uint)((uint)(((uint)((uint)(_2781)) >> 16) & 255)))) * _2790) - _2429) * _2772) + _2429);
              _2885 = ((((((float)((uint)((uint)(((uint)((uint)(_2781)) >> 8) & 255)))) * _2790) - _2431) * _2772) + _2431);
              _2886 = ((((((float)((uint)((uint)(_2781 & 255)))) * _2790) - _2433) * _2772) + _2433);
            } else {
              _2881 = _2434;
              _2882 = _2435;
              _2883 = _2436;
              _2884 = _2429;
              _2885 = _2431;
              _2886 = _2433;
            }
            _2892 = ((_2220 * 0.003921569f) * ((float)((uint)((uint)((uint)((uint)(_2222)) >> 24))))) * max(0.0f, (max(0.0f, _2372) * _2266));
            _2894 = (_2758 * _2220) * _2884;
            _2896 = (_2759 * _2220) * _2885;
            _2898 = (_2760 * _2220) * _2886;
            if (!((_2591 & 1) == 0)) {
              _2902 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2909 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2902 < (uint)170000), _2902, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._emissiveIntensityExponent;
              _2910 = WaveReadLaneFirst(_2909);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2913 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2920 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2913 < (uint)170000), _2913, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fadeRatioScale;
              _2921 = WaveReadLaneFirst(_2920);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2922 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2929 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2922 < (uint)170000), _2922, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fadeRatioScaleSpline;
              _2930 = WaveReadLaneFirst(_2929);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2931 = _2930 & 128;
              if (!(_2931 == 0)) {
                _2935 = _splinePresetTextureIndex;
                _2937 = _2935;
              } else {
                _2937 = _2261;
              }
              _2938 = _2930 & 127;
              if ((_2938 != 127) && (_2937 != -1)) {
                __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2937 < (uint)65000), _2937, 0))) + (uint)(0))))].GetDimensions(_2951.x, _2951.y);
                _2963 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2937 < (uint)65000), _2937, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_163 * 1.5139809e-05f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2938)) + (uint)((uint)(select((_2931 != 0), 0, _2573)))))) + 0.5f) / ((float)((uint)(_2951.y))))), 0.0f))).x);
              } else {
                _2963 = 1.0f;
              }
              _2965 = saturate(_2963 * _2921);  // [sem: expr_sat]
              _2966 = 1.0f - _2965;
              if (_2965 < 0.99f) {
                _2975 = exp2(log2(_2966) * select(((_2582 & 262144) != 0), _2910, 1.0f));
              } else {
                _2975 = 0.0f;
              }
              _2981 = (_2966 * _2727);
              _2982 = (_2966 * _2892);
              _2983 = (_2975 * _2894);
              _2984 = (_2975 * _2896);
              _2985 = (_2975 * _2898);
            } else {
              _2981 = _2727;
              _2982 = _2892;
              _2983 = _2894;
              _2984 = _2896;
              _2985 = _2898;
            }
            _2991 = ((_2582 & 4) != 0);
            if (!((_2582 & 8388608) == 0)) {
              _3000 = _viewPos.x;
              _3001 = _viewPos.y;
              _3002 = _viewPos.z;
              _3003 = _3000 - _2566;
              _3004 = _3001 - _2567;
              _3005 = _3002 - _2568;
              _3011 = sqrt(((_3003 * _3003) + (_3004 * _3004)) + (_3005 * _3005));
              if (!(_3011 == 0.0f)) {
                _3018 = (_3003 / _3011);
                _3019 = (_3004 / _3011);
                _3020 = (_3005 / _3011);
              } else {
                _3018 = _3003;
                _3019 = _3004;
                _3020 = _3005;
              }
              _3021 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _3028 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_3021 < (uint)170000), _3021, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._offsetDirScale;
              _3029 = WaveReadLaneFirst(_3028);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _3030 = WaveReadLaneFirst(_2551);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _3037 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_3030 < (uint)170000), _3030, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._offsetDirScaleSpline;
              _3038 = WaveReadLaneFirst(_3037);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _3039 = _3038 & 128;
              if (!(_3039 == 0)) {
                _3043 = _splinePresetTextureIndex;
                _3045 = _3043;
              } else {
                _3045 = _2261;
              }
              _3046 = _3038 & 127;
              if ((_3046 != 127) && (_3045 != -1)) {
                __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_3045 < (uint)65000), _3045, 0))) + (uint)(0))))].GetDimensions(_3059.x, _3059.y);
                _3071 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_3045 < (uint)65000), _3045, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2215 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_3046)) + (uint)((uint)(select((_3039 != 0), 0, _2573)))))) + 0.5f) / ((float)((uint)(_3059.y))))), 0.0f))).x);
              } else {
                _3071 = 1.0f;
              }
              _3072 = _3071 * _3029;
              _3080 = ((_3072 * _3018) + _2160);
              _3081 = ((_3072 * _3019) + _2161);
              _3082 = ((_3072 * _3020) + _2162);
            } else {
              _3080 = _2160;
              _3081 = _2161;
              _3082 = _2162;
            }
            _3083 = WaveReadLaneFirst(_2551);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _3090 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_3083 < (uint)170000), _3083, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffset;
            _3091 = WaveReadLaneFirst(_3090);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            if (_3091 > 0.0f) {
              _3101 = min(1.5f, max(0.001f, sqrt((_2154 * _2154) + (_2150 * _2150))));
            } else {
              _3101 = 0.0f;
            }
            _3107 = _viewProjRelativeNoJitter[0].x;
            _3108 = _viewProjRelativeNoJitter[1].x;
            _3109 = _viewProjRelativeNoJitter[2].x;
            _3110 = _viewProjRelativeNoJitter[3].x;
            _3112 = _viewProjRelativeNoJitter[0].y;
            _3113 = _viewProjRelativeNoJitter[1].y;
            _3114 = _viewProjRelativeNoJitter[2].y;
            _3115 = _viewProjRelativeNoJitter[3].y;
            _3117 = _viewProjRelativeNoJitter[0].z;
            _3118 = _viewProjRelativeNoJitter[1].z;
            _3119 = _viewProjRelativeNoJitter[2].z;
            _3120 = _viewProjRelativeNoJitter[3].z;
            _3122 = _viewProjRelativeNoJitter[0].w;
            _3123 = _viewProjRelativeNoJitter[1].w;
            _3124 = _viewProjRelativeNoJitter[2].w;
            _3125 = _viewProjRelativeNoJitter[3].w;
            _3144 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._emissiveAdaptationRatio;
            _3149 = __3__37__0__0__gpuEmitterVariablesBuffer[_30]._elapsedTime;
            _3151 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._curveBeginOffset;
            _3155 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._sequenceInfo;
            _3158 = (int)max((uint)(1), (uint)((((uint)((uint)(_3155)) >> 16) & 255)));
            _3161 = (int)max((uint)(1), (uint)((((uint)((uint)(_3155)) >> 8) & 255)));
            _3164 = __3__37__0__0__particleBuffer[_256]._sequenceCoordinate;
            _3167 = 1.0f / ((float)((uint)((uint)(_3158))));
            _3168 = 1.0f / ((float)((uint)((uint)(_3161))));
            _3184 = (_2486 * _2288) * _3167;
            _3185 = (_2487 * _2289) * _3168;
            if (_271) {
              _3196 = (_3167 * _486);
              _3197 = (_3168 * _487);
              _3198 = (_3184 * _488);
              _3199 = (_3185 * _489);
              _3200 = ((_488 * _125) + _486);
              _3201 = ((_2159 * _489) + _487);
            } else {
              _3196 = 0.0f;
              _3197 = 0.0f;
              _3198 = _3184;
              _3199 = _3185;
              _3200 = _125;
              _3201 = _2159;
            }
            _3212 = (_3198 * ((_2488 * _2290) + _125)) + _3196;
            _3213 = (_3199 * ((_2489 * _2291) + _2158)) + _3197;
            _3221 = __3__37__0__0__particleBuffer[_256]._particleState_sequenceBlendFactor;
            _3226 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_30]._textureDefaultSelfDistortionAllocIndex;
            _3228 = __3__37__0__0__gpuEmitterConstantsBuffer[_30]._geometryType;
            _3232 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_30]._particleRenderCategory;
            _3243 = _3200;
            _3244 = _3201;
            _3245 = f16tof32(((uint)(_3221 & 65535)));
            _3246 = select(((_2591 & 32) != 0), (_2747 + _164), _2747);
            _3247 = (_3212 + (((float)((uint)((uint)(((uint)((uint)(_3164)) >> 18) & 63)))) * _3167));
            _3248 = (_3213 + (((float)((uint)((uint)(((uint)((uint)(_3164)) >> 12) & 63)))) * _3168));
            _3249 = (_3212 + (((float)((uint)((uint)(((uint)((uint)(_3164)) >> 6) & 63)))) * _3167));
            _3250 = (_3213 + (((float)((uint)((uint)(_3164 & 63)))) * _3168));
            _3251 = (mad(_3117, _3082, mad(_3112, _3081, (_3107 * _3080))) + _3122);
            _3252 = (mad(_3118, _3082, mad(_3113, _3081, (_3108 * _3080))) + _3123);
            _3253 = (mad(_3119, _3082, mad(_3114, _3081, (_3109 * _3080))) + _3124);
            _3254 = (mad(_3120, _3082, mad(_3115, _3081, (_3110 * _3080))) + _3125);
            _3255 = select(_2991, (_2881 * _2758), 0.0f);
            _3256 = select(_2991, (_2882 * _2759), 0.0f);
            _3257 = select(_2991, (_2883 * _2760), 0.0f);
            _3258 = select(_2991, _2982, 0.0f);
            _3259 = _3080;
            _3260 = _3081;
            _3261 = _3082;
            _3262 = (_2756 * _2633);
            _3263 = (half)(half((_2541 * _2293) * ((_2543 * _2295) + _125)));
            _3264 = (half)(half((_2542 * _2294) * ((_2544 * _2296) + _2158)));
            _3265 = (half)(half(_2981));
            _3266 = (half)(half(_2736 * _2717));
            _3267 = _2983;
            _3268 = _2984;
            _3269 = _2985;
            _3270 = max(_2983, max(_2984, _2985));
            _3271 = _2174;
            _3272 = _2175;
            _3273 = _2176;
            _3274 = 1.0h;
            _3275 = _2186;
            _3276 = _2187;
            _3277 = _2188;
            _3278 = (half)(half(float(((half)(_2188 * _2175)) - ((half)(_2187 * _2176))) * _2164));
            _3279 = (half)(half(float(((half)(_2186 * _2176)) - ((half)(_2188 * _2174))) * _2164));
            _3280 = (half)(half(float(((half)(_2187 * _2174)) - ((half)(_2186 * _2175))) * _2164));
            _3281 = (half)(half(_137));
            _3282 = (half)(half(_138));
            _3283 = (half)(half(_139));
            _3284 = (half)(half(_2220));
            _3285 = _2551;
            _3286 = _185;
            _3287 = _3158;
            _3288 = _3161;
            _3289 = max(select((_2272 < 0.0f), 1.0f, 0.0f), _3144);
            _3290 = ((float)((uint)((uint)(_158))));
            _3291 = _3149;
            _3292 = ((float)((uint)((uint)(_3151))));
            _3293 = select((_297 == 1), 1.0f, 0.0f);
            _3294 = _164;
            _3295 = _2215;
            _3296 = ((float)((uint)((uint)(_2261))));
            _3297 = _3226;
            _3298 = ((int)(_3232 & 65535) | (int)((int)((uint)((uint)(_3228)) << 16)));
            _3299 = _259;
            _3300 = _30;
            _3301 = 1.0f;
            _3302 = _3101;
            _3303 = select(((_185 & 1024) != 0), 5, 0);
          }
        } else {
          _3243 = 0.0f;
          _3244 = 0.0f;
          _3245 = 0.0f;
          _3246 = 0.0f;
          _3247 = 0.0f;
          _3248 = 0.0f;
          _3249 = 0.0f;
          _3250 = 0.0f;
          _3251 = asfloat(0x7FC00000u);
          _3252 = asfloat(0x7FC00000u);
          _3253 = asfloat(0x7FC00000u);
          _3254 = asfloat(0x7FC00000u);
          _3255 = 0.0f;
          _3256 = 0.0f;
          _3257 = 0.0f;
          _3258 = 0.0f;
          _3259 = 0.0f;
          _3260 = 0.0f;
          _3261 = 0.0f;
          _3262 = 0.0f;
          _3263 = 0.0h;
          _3264 = 0.0h;
          _3265 = 0.0h;
          _3266 = 0.0h;
          _3267 = 0.0f;
          _3268 = 0.0f;
          _3269 = 0.0f;
          _3270 = 0.0f;
          _3271 = 0.0h;
          _3272 = 0.0h;
          _3273 = 0.0h;
          _3274 = 0.0h;
          _3275 = 0.0h;
          _3276 = 0.0h;
          _3277 = 0.0h;
          _3278 = 0.0h;
          _3279 = 0.0h;
          _3280 = 0.0h;
          _3281 = 0.0h;
          _3282 = 0.0h;
          _3283 = 0.0h;
          _3284 = 0.0h;
          _3285 = 0;
          _3286 = 0;
          _3287 = 0;
          _3288 = 0;
          _3289 = 0.0f;
          _3290 = 0.0f;
          _3291 = 0.0f;
          _3292 = 0.0f;
          _3293 = 0.0f;
          _3294 = 0.0f;
          _3295 = 0.0f;
          _3296 = 0.0f;
          _3297 = 0;
          _3298 = 0;
          _3299 = 0;
          _3300 = 0;
          _3301 = 0.0f;
          _3302 = 0.0f;
          _3303 = 0;
        }
      } else {
        _3243 = 0.0f;
        _3244 = 0.0f;
        _3245 = 0.0f;
        _3246 = 0.0f;
        _3247 = 0.0f;
        _3248 = 0.0f;
        _3249 = 0.0f;
        _3250 = 0.0f;
        _3251 = asfloat(0x7FC00000u);
        _3252 = asfloat(0x7FC00000u);
        _3253 = asfloat(0x7FC00000u);
        _3254 = asfloat(0x7FC00000u);
        _3255 = 0.0f;
        _3256 = 0.0f;
        _3257 = 0.0f;
        _3258 = 0.0f;
        _3259 = 0.0f;
        _3260 = 0.0f;
        _3261 = 0.0f;
        _3262 = 0.0f;
        _3263 = 0.0h;
        _3264 = 0.0h;
        _3265 = 0.0h;
        _3266 = 0.0h;
        _3267 = 0.0f;
        _3268 = 0.0f;
        _3269 = 0.0f;
        _3270 = 0.0f;
        _3271 = 0.0h;
        _3272 = 0.0h;
        _3273 = 0.0h;
        _3274 = 0.0h;
        _3275 = 0.0h;
        _3276 = 0.0h;
        _3277 = 0.0h;
        _3278 = 0.0h;
        _3279 = 0.0h;
        _3280 = 0.0h;
        _3281 = 0.0h;
        _3282 = 0.0h;
        _3283 = 0.0h;
        _3284 = 0.0h;
        _3285 = 0;
        _3286 = 0;
        _3287 = 0;
        _3288 = 0;
        _3289 = 0.0f;
        _3290 = 0.0f;
        _3291 = 0.0f;
        _3292 = 0.0f;
        _3293 = 0.0f;
        _3294 = 0.0f;
        _3295 = 0.0f;
        _3296 = 0.0f;
        _3297 = 0;
        _3298 = 0;
        _3299 = 0;
        _3300 = 0;
        _3301 = 0.0f;
        _3302 = 0.0f;
        _3303 = 0;
      }
    } else {
      _3243 = 0.0f;
      _3244 = 0.0f;
      _3245 = 0.0f;
      _3246 = 0.0f;
      _3247 = 0.0f;
      _3248 = 0.0f;
      _3249 = 0.0f;
      _3250 = 0.0f;
      _3251 = asfloat(0x7FC00000u);
      _3252 = asfloat(0x7FC00000u);
      _3253 = asfloat(0x7FC00000u);
      _3254 = asfloat(0x7FC00000u);
      _3255 = 0.0f;
      _3256 = 0.0f;
      _3257 = 0.0f;
      _3258 = 0.0f;
      _3259 = 0.0f;
      _3260 = 0.0f;
      _3261 = 0.0f;
      _3262 = 0.0f;
      _3263 = 0.0h;
      _3264 = 0.0h;
      _3265 = 0.0h;
      _3266 = 0.0h;
      _3267 = 0.0f;
      _3268 = 0.0f;
      _3269 = 0.0f;
      _3270 = 0.0f;
      _3271 = 0.0h;
      _3272 = 0.0h;
      _3273 = 0.0h;
      _3274 = 0.0h;
      _3275 = 0.0h;
      _3276 = 0.0h;
      _3277 = 0.0h;
      _3278 = 0.0h;
      _3279 = 0.0h;
      _3280 = 0.0h;
      _3281 = 0.0h;
      _3282 = 0.0h;
      _3283 = 0.0h;
      _3284 = 0.0h;
      _3285 = 0;
      _3286 = 0;
      _3287 = 0;
      _3288 = 0;
      _3289 = 0.0f;
      _3290 = 0.0f;
      _3291 = 0.0f;
      _3292 = 0.0f;
      _3293 = 0.0f;
      _3294 = 0.0f;
      _3295 = 0.0f;
      _3296 = 0.0f;
      _3297 = 0;
      _3298 = 0;
      _3299 = 0;
      _3300 = 0;
      _3301 = 0.0f;
      _3302 = 0.0f;
      _3303 = 0;
    }
  } else {
    _3243 = 0.0f;
    _3244 = 0.0f;
    _3245 = 0.0f;
    _3246 = 0.0f;
    _3247 = 0.0f;
    _3248 = 0.0f;
    _3249 = 0.0f;
    _3250 = 0.0f;
    _3251 = asfloat(0x7FC00000u);
    _3252 = asfloat(0x7FC00000u);
    _3253 = asfloat(0x7FC00000u);
    _3254 = asfloat(0x7FC00000u);
    _3255 = 0.0f;
    _3256 = 0.0f;
    _3257 = 0.0f;
    _3258 = 0.0f;
    _3259 = 0.0f;
    _3260 = 0.0f;
    _3261 = 0.0f;
    _3262 = 0.0f;
    _3263 = 0.0h;
    _3264 = 0.0h;
    _3265 = 0.0h;
    _3266 = 0.0h;
    _3267 = 0.0f;
    _3268 = 0.0f;
    _3269 = 0.0f;
    _3270 = 0.0f;
    _3271 = 0.0h;
    _3272 = 0.0h;
    _3273 = 0.0h;
    _3274 = 0.0h;
    _3275 = 0.0h;
    _3276 = 0.0h;
    _3277 = 0.0h;
    _3278 = 0.0h;
    _3279 = 0.0h;
    _3280 = 0.0h;
    _3281 = 0.0h;
    _3282 = 0.0h;
    _3283 = 0.0h;
    _3284 = 0.0h;
    _3285 = 0;
    _3286 = 0;
    _3287 = 0;
    _3288 = 0;
    _3289 = 0.0f;
    _3290 = 0.0f;
    _3291 = 0.0f;
    _3292 = 0.0f;
    _3293 = 0.0f;
    _3294 = 0.0f;
    _3295 = 0.0f;
    _3296 = 0.0f;
    _3297 = 0;
    _3298 = 0;
    _3299 = 0;
    _3300 = 0;
    _3301 = 0.0f;
    _3302 = 0.0f;
    _3303 = 0;
  }
  SV_Position.x = _3251;
  SV_Position.y = _3252;
  SV_Position.z = _3253;
  SV_Position.w = _3254;
  TEXCOORD_1.x = _3247;
  TEXCOORD_1.y = _3248;
  TEXCOORD_1.z = _3249;
  TEXCOORD_1.w = _3250;
  TEXCOORD_2.x = _3243;
  TEXCOORD_2.y = _3244;
  TEXCOORD_2.z = _3245;
  TEXCOORD_2.w = _3246;
  TEXCOORD_3.x = _3255;
  TEXCOORD_3.y = _3256;
  TEXCOORD_3.z = _3257;
  TEXCOORD_3.w = _3258;
  TEXCOORD_4.x = _3259;
  TEXCOORD_4.y = _3260;
  TEXCOORD_4.z = _3261;
  TEXCOORD_4.w = _3262;
  TEXCOORD_5.x = _3263;
  TEXCOORD_5.y = _3264;
  TEXCOORD_5.z = _3265;
  TEXCOORD_5.w = _3266;
  TEXCOORD_6.x = _3267;
  TEXCOORD_6.y = _3268;
  TEXCOORD_6.z = _3269;
  TEXCOORD_6.w = _3270;
  TEXCOORD_9.x = _3271;
  TEXCOORD_9.y = _3272;
  TEXCOORD_9.z = _3273;
  TEXCOORD_9.w = _3274;
  TEXCOORD_10.x = _3275;
  TEXCOORD_10.y = _3276;
  TEXCOORD_10.z = _3277;
  TEXCOORD_10.w = _3274;
  TEXCOORD_11.x = _3278;
  TEXCOORD_11.y = _3279;
  TEXCOORD_11.z = _3280;
  TEXCOORD_11.w = _3274;
  TEXCOORD_12.x = _3281;
  TEXCOORD_12.y = _3282;
  TEXCOORD_12.z = _3283;
  TEXCOORD_12.w = _3284;
  TEXCOORD_13.x = (uint)(_3285);
  TEXCOORD_13.y = (uint)(_3286);
  TEXCOORD_13.z = (uint)(_3287);
  TEXCOORD_13.w = (uint)(_3288);
  TEXCOORD_14.x = _3289;
  TEXCOORD_14.y = _3290;
  TEXCOORD_14.z = _3291;
  TEXCOORD_14.w = _3292;
  TEXCOORD_15.x = _3293;
  TEXCOORD_15.y = _3294;
  TEXCOORD_15.z = _3295;
  TEXCOORD_15.w = _3296;
  TEXCOORD_23.x = (uint)(_3297);
  TEXCOORD_23.y = (uint)(_3298);
  TEXCOORD_23.z = (uint)(_3299);
  TEXCOORD_23.w = (uint)(_3300);
  TEXCOORD_25.x = _3301;
  TEXCOORD_25.y = _3301;
  TEXCOORD_25.z = _3301;
  TEXCOORD_25.w = _3302;
  SV_ShadingRate = (uint)(_3303);
  // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
  // Description: Hands a glint to the pixel shader in outputs it does not otherwise read (see fine_particle_fix.hlsl).
  if (_renodxGlint.width > 0.0f) {
    TEXCOORD_25.x = _renodxGlint.position.x;
    TEXCOORD_25.y = _renodxGlint.position.y;
    TEXCOORD_25.z = -_renodxGlint.width;
    TEXCOORD_14.y = _renodxGlint.glow;
  }
  // RenoDX: <<< [Patch: FineParticleFix]
  OutputSignature output_signature = { SV_Position, TEXCOORD_1, TEXCOORD_2, TEXCOORD_3, TEXCOORD_4, TEXCOORD_5, TEXCOORD_6, TEXCOORD_9, TEXCOORD_10, TEXCOORD_11, TEXCOORD_12, TEXCOORD_13, TEXCOORD_14, TEXCOORD_15, TEXCOORD_23, TEXCOORD_25, SV_ShadingRate };
  return output_signature;
}
