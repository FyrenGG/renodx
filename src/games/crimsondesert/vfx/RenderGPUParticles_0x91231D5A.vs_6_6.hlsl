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

StructuredBuffer<GPUEmitterVariables> __3__37__0__0__gpuEmitterVariablesBuffer : register(t19, space37);

StructuredBuffer<GPUEmitterConstants> __3__37__0__0__gpuEmitterConstantsBuffer : register(t20, space37);

StructuredBuffer<GPUParticleUpdateBuffer> __3__37__0__0__particleBuffer : register(t21, space37);

ByteAddressBuffer __3__37__0__0__particleBlockBuffer : register(t37, space37);

StructuredBuffer<WorldPositionBuffer> __3__37__0__0__worldPositionSpawnBuffer : register(t22, space37);

StructuredBuffer<GPUParticleRootSignatures> __3__37__0__0__g_particleRootSignatures : register(t24, space37);

StructuredBuffer<PrivateEmitterUpdater> __3__37__0__0__gpuPrivateEmitterUpdater : register(t25, space37);

StructuredBuffer<PrivateEmitterTransformHolder> __3__37__0__0__privateEmitterTransformHolder : register(t26, space37);

StructuredBuffer<uint> __3__37__0__0__sequenceMetaDataBuffer : register(t28, space37);

StructuredBuffer<VertexData> __0__103__0__0__g_bindlessVertexBuffers[] : register(t0, space103);

StructuredBuffer<float4> __3__37__0__0__externalPositionBuffer : register(t29, space37);

StructuredBuffer<GPUEmitterRenderVariables> __3__37__0__0__gpuEmitterRenderVariablesBuffer : register(t17, space37);

StructuredBuffer<GPUEmitterRenderConstants> __3__37__0__0__gpuEmitterRenderConstantsBuffer : register(t18, space37);

cbuffer __3__1__0__0__IndirectCommandConstants : register(b1, space1) {
  uint _drawIndex : packoffset(c000.x);
};

cbuffer __3__35__0__0__SceneConstantBuffer : register(b14, space35) {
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

cbuffer __3__35__0__0__PresetSplineTextureConstBuffer : register(b15, space35) {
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
  int _25;
  int _26;
  int _29;
  int _31;
  int _33;
  int _35;
  uint _36;
  int16_t _43;
  int16_t _44;
  int16_t _45;
  int16_t _46;
  half _48;
  half _49;
  int _51;
  int _53;
  float _56;
  float _57;
  float _58;
  float _60;
  float _61;
  float _62;
  float _75;
  float _76;
  float _82;
  float _87;
  float _93;
  float _96;
  float _102;
  float _108;
  float _114;
  float _117;
  float _120;
  float _124;
  float _125;
  float _136;
  float _137;
  float _138;
  int _142;
  uint _146;
  int _150;
  int _153;
  int _156;
  int _159;
  int _162;
  float _164;
  float _165;
  int _168;
  int _175;
  float _215;
  float _220;
  int _234;
  int _235;
  bool _252;
  int _272;
  int _284;
  bool _299;
  int _302;
  int _418;
  int _433;
  float _467;
  float _468;
  float _469;
  float _470;
  float _471;
  float _472;
  bool _481;
  float _494;
  float _495;
  float _496;
  float _554;
  float _555;
  float _556;
  float _598;
  float _599;
  float _600;
  float _631;
  float _632;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  bool _710;
  bool _714;
  bool _715;
  int _834;
  float _835;
  float _836;
  float _837;
  float _896;
  float _897;
  float _898;
  float _981;
  float _982;
  float _983;
  float _1007;
  float _1008;
  float _1009;
  float _1050;
  float _1051;
  float _1052;
  float _1126;
  float _1127;
  float _1128;
  int _1170;
  int _1171;
  float _1225;
  float _1226;
  float _1316;
  float _1317;
  float _1318;
  float _1382;
  float _1383;
  float _1384;
  float _1385;
  float _1386;
  float _1387;
  float _1564;
  float _1565;
  float _1566;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1665;
  float _1666;
  float _1667;
  float _1691;
  float _1692;
  float _1693;
  float _1750;
  float _1751;
  float _1752;
  float _1760;
  float _1761;
  float _1762;
  float _1763;
  float _1764;
  float _1765;
  int _1808;
  int _1809;
  float _1883;
  float _1884;
  float _1985;
  float _1986;
  float _1987;
  float _2003;
  float _2004;
  float _2005;
  float _2006;
  float _2007;
  float _2008;
  float _2009;
  float _2010;
  float _2011;
  float _2044;
  float _2114;
  float _2115;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2121;
  float _2122;
  float _2123;
  float _2124;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2130;
  float _2131;
  float _2183;
  float _2252;
  float _2297;
  int _2308;
  float _2337;
  float _2338;
  float _2339;
  float _2340;
  int _2361;
  float _2389;
  float _2390;
  float _2391;
  float _2416;
  int _2425;
  float _2454;
  float _2455;
  float _2456;
  float _2457;
  float _2470;
  int _2480;
  float _2509;
  float _2510;
  float _2511;
  float _2512;
  float _2534;
  float _2535;
  float _2536;
  int _2575;
  float _2601;
  int _2617;
  float _2643;
  int _2659;
  float _2685;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  int _2905;
  float _2931;
  float _2943;
  float _2949;
  float _2950;
  float _2951;
  float _2952;
  float _2953;
  float _2986;
  float _2987;
  float _2988;
  int _3013;
  float _3039;
  float _3048;
  float _3049;
  float _3050;
  float _3069;
  float _3164;
  float _3165;
  float _3166;
  float _3167;
  float _3168;
  float _3169;
  float _3211;
  float _3212;
  float _3213;
  float _3214;
  float _3215;
  float _3216;
  float _3217;
  float _3218;
  float _3219;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3229;
  float _3230;
  half _3231;
  half _3232;
  half _3233;
  half _3234;
  float _3235;
  float _3236;
  float _3237;
  float _3238;
  half _3239;
  half _3240;
  half _3241;
  half _3242;
  half _3243;
  half _3244;
  half _3245;
  half _3246;
  half _3247;
  half _3248;
  half _3249;
  half _3250;
  half _3251;
  half _3252;
  int _3253;
  int _3254;
  int _3255;
  int _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3261;
  float _3262;
  float _3263;
  float _3264;
  int _3265;
  int _3266;
  int _3267;
  int _3268;
  float _3269;
  float _3270;
  int _3271;
  int _173;
  int _177;
  int _179;
  uint _180;
  int _183;
  int _186;
  bool _188;
  bool _190;
  bool _192;
  bool _194;
  int16_t _196;
  int _197;
  uint _199;
  int _204;
  uint _221;
  float _223;
  float _224;
  uint _227;
  uint _237;
  int _240;
  int _242;
  int _243;
  int _244;
  int _249;
  int _276;
  int _278;
  int _286;
  int _287;
  bool _289;
  float _306;
  float _307;
  float _308;
  float _310;
  float _311;
  float _312;
  half _317;
  half _318;
  half _319;
  half _320;
  half _322;
  half _323;
  half _324;
  half _325;
  half _327;
  half _328;
  half _329;
  half _330;
  float _331;
  float _332;
  float _333;
  float _335;
  float _336;
  float _337;
  float _339;
  float _340;
  float _341;
  float _344;
  float _345;
  float _346;
  float _347;
  float _348;
  float _349;
  float _352;
  float _355;
  float _358;
  float _359;
  float _360;
  float _361;
  half _363;
  half _364;
  half _365;
  half _366;
  half _368;
  half _369;
  half _370;
  half _371;
  half _373;
  half _374;
  half _375;
  half _376;
  float _377;
  float _378;
  float _379;
  float _380;
  float _381;
  float _382;
  float _383;
  float _384;
  float _385;
  float _386;
  float _387;
  int _391;
  int _394;
  int _396;
  int _405;
  uint _409;
  uint _411;
  int _416;
  int _431;
  float _446;
  float _447;
  float _450;
  float _451;
  float _452;
  float _453;
  float _454;
  float _455;
  float _487;
  float _500;
  float _503;
  float _506;
  float _509;
  float _512;
  float _515;
  float _518;
  float _521;
  float _524;
  float _528;
  float _529;
  float _530;
  float _532;
  float _533;
  float _534;
  float _536;
  float _537;
  float _538;
  float _547;
  float _557;
  float _558;
  float _559;
  float _562;
  float _565;
  float _568;
  float _570;
  float _571;
  float _572;
  float _573;
  float _591;
  float _601;
  float _602;
  float _603;
  float _606;
  float _609;
  float _612;
  float _614;
  float _618;
  float _619;
  float _620;
  float _678;
  half _680;
  float _682;
  float _688;
  float _691;
  float _692;
  bool _694;
  float _696;
  uint _703;
  bool _706;
  half _717;
  half _718;
  half _719;
  half _720;
  half _722;
  half _723;
  half _724;
  half _725;
  half _727;
  half _728;
  half _729;
  half _730;
  float _732;
  float _733;
  float _734;
  float _736;
  float _737;
  float _738;
  float _750;
  float _751;
  float _752;
  float _754;
  float _755;
  float _756;
  float _766;
  float _767;
  float _768;
  uint _772;
  half _774;
  half _775;
  half _776;
  half _777;
  half _779;
  half _780;
  half _781;
  half _782;
  half _784;
  half _785;
  half _786;
  half _787;
  float _789;
  float _790;
  float _791;
  float _793;
  float _794;
  float _795;
  float _811;
  float _812;
  float _813;
  uint _840;
  half _843;
  half _844;
  half _845;
  half _846;
  half _848;
  half _849;
  half _850;
  half _851;
  half _853;
  half _854;
  half _855;
  half _856;
  float _858;
  float _859;
  float _860;
  float _862;
  float _863;
  float _864;
  float _880;
  float _881;
  float _882;
  half _901;
  half _902;
  half _903;
  half _908;
  half _909;
  half _910;
  float _914;
  float _915;
  float _920;
  float _923;
  float _924;
  float _928;
  float _955;
  float _956;
  float _957;
  float _1010;
  float _1011;
  float _1016;
  float _1019;
  float _1020;
  float _1024;
  half _1054;
  half _1055;
  half _1056;
  half _1057;
  float _1058;
  float _1059;
  float _1060;
  float _1061;
  half _1063;
  half _1064;
  half _1065;
  half _1066;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  bool _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1088;
  float _1089;
  float _1090;
  float _1091;
  float _1093;
  float _1094;
  float _1095;
  float _1096;
  float _1105;
  float _1106;
  float _1107;
  float _1110;
  float _1111;
  float _1112;
  float _1113;
  float _1119;
  float _1134;
  float _1135;
  float _1136;
  float _1137;
  float _1139;
  half _1141;
  float _1146;
  float _1148;
  float _1151;
  float _1153;
  int _1160;
  int _1161;
  int _1164;
  float _1182;
  float _1183;
  float _1184;
  float _1186;
  float _1188;
  float _1190;
  float _1198;
  float _1203;
  float _1207;
  float _1210;
  int _1218;
  float _1232;
  float _1235;
  float _1238;
  float _1241;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1249;
  float _1252;
  float _1255;
  float _1257;
  float _1258;
  float _1259;
  float _1260;
  float _1267;
  float _1274;
  float _1275;
  float _1276;
  float _1277;
  float _1280;
  float _1283;
  float _1286;
  float _1288;
  float _1297;
  float _1298;
  float _1299;
  float _1300;
  float _1303;
  float _1306;
  float _1309;
  float _1311;
  float _1321;
  float _1324;
  float _1327;
  float _1329;
  float _1335;
  float _1336;
  float _1337;
  float _1340;
  float _1343;
  float _1346;
  float _1348;
  float _1355;
  float _1358;
  float _1361;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1369;
  float _1372;
  float _1375;
  float _1377;
  half _1389;
  float _1395;
  bool _1405;
  float _1412;
  half _1414;
  half _1415;
  half _1416;
  half _1417;
  float _1418;
  float _1419;
  float _1420;
  float _1421;
  bool _1422;
  float _1423;
  float _1424;
  float _1425;
  float _1426;
  float _1435;
  float _1436;
  float _1437;
  float _1438;
  float _1440;
  float _1441;
  float _1442;
  float _1443;
  half _1445;
  half _1446;
  half _1447;
  half _1448;
  half _1450;
  half _1451;
  half _1452;
  half _1453;
  half _1455;
  half _1456;
  half _1457;
  half _1458;
  float _1460;
  float _1461;
  float _1462;
  float _1464;
  float _1465;
  float _1466;
  float _1482;
  float _1483;
  float _1484;
  float _1494;
  float _1495;
  float _1496;
  uint _1509;
  half _1511;
  half _1512;
  half _1513;
  half _1514;
  half _1516;
  half _1517;
  half _1518;
  half _1519;
  half _1521;
  half _1522;
  half _1523;
  half _1524;
  float _1526;
  float _1527;
  float _1528;
  float _1530;
  float _1531;
  float _1532;
  float _1548;
  float _1549;
  float _1550;
  int _1567;
  float _1570;
  float _1571;
  float _1572;
  uint _1580;
  half _1582;
  half _1583;
  half _1584;
  half _1585;
  half _1587;
  half _1588;
  half _1589;
  half _1590;
  half _1592;
  half _1593;
  half _1594;
  half _1595;
  float _1597;
  float _1598;
  float _1599;
  float _1601;
  float _1602;
  float _1603;
  float _1619;
  float _1620;
  float _1621;
  float _1631;
  float _1632;
  float _1633;
  float _1650;
  float _1651;
  float _1652;
  float _1658;
  float _1695;
  float _1696;
  float _1701;
  float _1704;
  float _1705;
  float _1709;
  float _1735;
  float _1736;
  float _1737;
  float _1743;
  float _1771;
  float _1772;
  float _1773;
  float _1774;
  float _1776;
  half _1778;
  float _1785;
  float _1788;
  float _1790;
  int _1794;
  int _1798;
  int _1799;
  int _1802;
  float _1820;
  float _1821;
  float _1822;
  half _1824;
  half _1825;
  half _1826;
  half _1827;
  half _1829;
  half _1830;
  half _1831;
  half _1832;
  half _1834;
  half _1835;
  half _1836;
  half _1837;
  float _1839;
  float _1840;
  float _1841;
  float _1843;
  float _1844;
  float _1845;
  float _1858;
  float _1859;
  float _1860;
  float _1871;
  float _1873;
  float _1875;
  float _1891;
  float _1894;
  float _1897;
  float _1899;
  float _1900;
  float _1901;
  float _1902;
  float _1905;
  float _1908;
  float _1911;
  float _1913;
  float _1921;
  float _1923;
  float _1924;
  float _1925;
  float _1927;
  float _1928;
  float _1929;
  float _1931;
  float _1934;
  float _1935;
  float _1937;
  float _1943;
  float _1944;
  float _1945;
  float _1946;
  float _1949;
  float _1952;
  float _1955;
  float _1957;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1972;
  float _1975;
  float _1978;
  float _1980;
  float _1990;
  float _1993;
  float _1996;
  float _1998;
  half _2013;
  float _2019;
  float _2028;
  float _2032;
  float _2052;
  float _2056;
  float _2057;
  float _2058;
  half _2063;
  float _2067;
  float _2069;
  float _2071;
  float _2073;
  float _2083;
  float _2084;
  float _2085;
  int _2089;
  float _2094;
  float _2106;
  float _2132;
  half _2142;
  half _2143;
  half _2144;
  half _2154;
  half _2155;
  half _2156;
  float _2186;
  float _2187;
  float _2188;
  int _2190;
  float _2193;
  float _2196;
  float _2198;
  int _2229;
  float _2231;
  float _2232;
  float _2233;
  float _2234;
  float _2236;
  float _2237;
  float _2238;
  float _2240;
  int _2242;
  float _2245;
  float _2256;
  float _2257;
  float _2258;
  float _2259;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  int _2266;
  uint _2268;
  uint _2272;
  uint _2275;
  uint _2278;
  uint _2287;
  int _2299;
  int _2301;
  int _2302;
  int _2306;
  int _2309;
  uint2 _2322;
  float4 _2331;
  int _2351;
  int _2353;
  int _2354;
  int _2355;
  int _2359;
  int _2362;
  uint2 _2375;
  float4 _2384;
  float _2395;
  float _2397;
  float _2399;
  float _2401;
  float _2402;
  float _2403;
  float _2404;
  bool _2407;
  int _2410;
  float _2414;
  int _2418;
  int _2419;
  int _2423;
  int _2426;
  uint2 _2439;
  float4 _2448;
  int _2464;
  float _2468;
  int _2472;
  int _2473;
  int _2474;
  int _2478;
  int _2481;
  uint2 _2494;
  float4 _2503;
  int _2519;
  float _2524;
  float _2525;
  float _2526;
  float _2530;
  float _2531;
  float _2532;
  float _2539;
  int _2541;
  int _2542;
  int _2549;
  int _2550;
  int _2551;
  int _2558;
  int _2559;
  int _2560;
  int _2567;
  int _2568;
  int _2569;
  int _2573;
  int _2576;
  uint2 _2589;
  int _2602;
  int _2609;
  int _2610;
  int _2611;
  int _2615;
  int _2618;
  uint2 _2631;
  int _2644;
  int _2651;
  int _2652;
  int _2653;
  int _2657;
  int _2660;
  uint2 _2673;
  int _2686;
  float _2693;
  float _2694;
  float _2695;
  int _2696;
  float _2703;
  float _2704;
  int _2706;
  float _2713;
  float _2714;
  float _2715;
  int _2716;
  float _2723;
  float _2724;
  float _2726;
  float _2727;
  float _2728;
  int _2732;
  float _2739;
  float _2740;
  int _2741;
  int _2748;
  int _2749;
  float _2758;
  int _2762;
  int _2769;
  int _2770;
  float _2803;
  float _2804;
  float _2805;
  float _2812;
  float _2813;
  float _2814;
  float _2860;
  float _2862;
  float _2864;
  float _2866;
  int _2870;
  float _2877;
  float _2878;
  int _2881;
  float _2888;
  float _2889;
  int _2890;
  int _2897;
  int _2898;
  int _2899;
  int _2903;
  int _2906;
  uint2 _2919;
  float _2933;
  float _2934;
  bool _2959;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2979;
  int _2989;
  float _2996;
  float _2997;
  int _2998;
  int _3005;
  int _3006;
  int _3007;
  int _3011;
  int _3014;
  uint2 _3027;
  float _3040;
  int _3051;
  float _3058;
  float _3059;
  float _3075;
  float _3076;
  float _3077;
  float _3078;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  float _3090;
  float _3091;
  float _3092;
  float _3093;
  float _3112;
  float _3117;
  int _3119;
  int _3123;
  int _3126;
  int _3129;
  int _3132;
  float _3135;
  float _3136;
  float _3152;
  float _3153;
  float _3180;
  float _3181;
  int _3189;
  int _3194;
  int _3196;
  int _3200;
  _25 = _drawIndex;
  _26 = WaveReadLaneFirst(_25);
  _29 = __3__37__0__0__g_particleRootSignatures[_26]._emitterBufferIndex;
  _31 = __3__37__0__0__g_particleRootSignatures[_26]._particleBlockIndex;
  _33 = __3__37__0__0__g_particleRootSignatures[_26]._baseVertexLocation;
  _35 = __3__37__0__0__g_particleRootSignatures[_26]._vertexBufferViewIndex;
  _36 = (uint)((uint)(_33)) + (uint)((uint)(SV_VertexID));
  _43 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._position.x;
  _44 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._position.y;
  _45 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._position.z;
  _46 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._position.w;
  _48 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._texcoord.x;
  _49 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._texcoord.y;
  _51 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._normal;
  _53 = __0__103__0__0__g_bindlessVertexBuffers[((int)((uint)((uint)(select(((uint)_35 < (uint)50000), _35, 0))) + (uint)(0)))][_36]._color;
  _56 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMin.x;
  _57 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMin.y;
  _58 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMin.z;
  _60 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMax.x;
  _61 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMax.y;
  _62 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._particleBoundBoxMax.z;
  _75 = ((((float)((uint16_t)(_43))) * 1.5259022e-05f) * (_60 - _56)) + _56;
  _76 = ((((float)((uint16_t)(_44))) * 1.5259022e-05f) * (_61 - _57)) + _57;
  _82 = min(1.0f, ((((float)((uint16_t)((int16_t)(_46 & 1023)))) * 0.0019569471f) + -1.0f));
  _87 = min(1.0f, ((((float)((uint)((uint)(_51 & 1023)))) * 0.0019569471f) + -1.0f));
  _93 = sqrt(max(0.0f, ((1.0f - (_82 * _82)) - (_87 * _87))));
  _96 = select(((int16_t)_46 > (int16_t)-1), (-0.0f - _93), _93);
  _102 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_51)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
  _108 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_51)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
  _114 = sqrt(max(0.0f, ((1.0f - (_102 * _102)) - (_108 * _108))));
  _117 = ((float)((uint)((uint)((uint)((uint)(_51)) >> 30)))) * 0.33333334f;
  _120 = select((_117 < 0.5f), (-0.0f - _114), _114);
  _124 = float(_48);
  _125 = float(_49);
  _136 = ((float)((uint)((uint)(((uint)((uint)(_53)) >> 16) & 255)))) * 0.003921569f;
  _137 = ((float)((uint)((uint)(((uint)((uint)(_53)) >> 8) & 255)))) * 0.003921569f;
  _138 = ((float)((uint)((uint)(_53 & 255)))) * 0.003921569f;
  _142 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._constantFlags;
  _146 = (uint)((uint)(_31)) * (uint)(88);
  _150 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(8)))));
  _153 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(12)))));
  _156 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(16)))));
  _159 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(72)))));
  _162 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(84)))));
  _164 = (float)((uint)((uint)(_162 & 65535)));
  _165 = _164 * 1.525902e-05f;
  _168 = asint(__3__37__0__0__particleBlockBuffer.Load(((int)((uint)((uint)(_146)) + (uint)(44)))));
  if (!(_168 == -1)) {
    _173 = __3__37__0__0__gpuPrivateEmitterUpdater[_168]._transformHolderIndex;
    _175 = _173;
  } else {
    _175 = -1;
  }
  _177 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._flags;
  _179 = _156 & ((int)(0) - (int)((((uint)((uint)(_142)) >> 2) & 1) ^ 1));
  _180 = (uint)((uint)(_179)) + (uint)((uint)(_150));
  _183 = select(((uint)_153 <= (uint)_156), 0, ((int)((uint)((uint)(_153)) - (uint)((uint)(_179)))));
  _186 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._particleRenderingFlags;
  _188 = ((_186 & 128) != 0);
  _190 = ((_142 & 2) != 0);
  _192 = ((_186 & 64) != 0);
  _194 = ((_186 & 192) != 0);
  _196 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._particleSegmentCount;
  _197 = (int)(min16uint)(_196);
  _199 = (uint)((uint)(select(_192, 1, _197))) * (uint)((uint)(_183));
  _204 = select(((_186 & 16) != 0), ((int)((uint)((uint)(_199)) + (uint)((uint)(SV_InstanceID ^ -1)))), SV_InstanceID);
  if ((uint)_199 > (uint)_204) {
    bool __defer_206_214 = false;
    if ((uint16_t)_196 < (uint16_t)2) {
      if (!(_196 == 1)) {
        _215 = 1.0f;
        __defer_206_214 = true;
      } else {
        _220 = 1.0f;
      }
    } else {
      _215 = (1.0f / ((float)((uint)((uint)((int)(_197) + (int)(-1))))));
      __defer_206_214 = true;
    }
    if (__defer_206_214) {
      _220 = (_215 * ((float)((uint)((uint)((uint)(SV_VertexID)) % (uint)((uint)(_197))))));
    }
    _221 = (uint)((uint)(_183)) + (uint)(-1);
    _223 = ((float)((uint)((uint)(_221)))) * _220;
    _224 = frac(_223);
    if (_192) {
      _227 = (uint)(floor(_223));
      _234 = _227;
      _235 = _227;
    } else {
      _234 = ((int)((uint)((float)((uint)((uint)((uint)(_204)) / (uint)((uint)(_197)))))));
      _235 = ((int)((uint)((uint)(_204)) % (uint)((uint)(_197))));
    }
    _237 = (uint)((uint)((int)min((uint)(_234), (uint)(_221)))) + (uint)((uint)(_180));
    _240 = __3__37__0__0__particleBuffer[_237]._particleID;
    _242 = __3__37__0__0__particleBuffer[_237]._spawnIndexInSpawnGroup_spawnCountInSpawnGroup;
    _243 = (uint)((uint)(_242)) >> 16;
    _244 = _242 & 65535;
    if (!((_186 & 2097152) == 0)) {
      _249 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._sequenceMetaIndex;
      _252 = ((uint)_249 < (uint)262144);
    } else {
      _252 = false;
    }
    if (!(((_186 & 2048) != 0) && ((_234 & 1) != 0))) {
      if (_188) {
        _272 = ((int)(uint)((int)((uint)((int)(_244) + (int)(-((int)(!_190)))) <= (uint)_243)));
      } else {
        if (_192) {
          _272 = ((int)(uint)((int)((uint)_221 <= (uint)_234)));
        } else {
          _272 = ((int)(uint)((int)((uint)_199 <= (uint)_234)));
        }
      }
      if (_272 == 0) {
        _276 = __3__37__0__0__particleBuffer[_237]._particleState_sequenceBlendFactor;
        _278 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._alignMode;
        if (_194) {
          _284 = ((int)((uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(1)))), (uint)(_221)))) + (uint)((uint)(_180))));
        } else {
          _284 = _237;
        }
        _286 = __3__37__0__0__particleBuffer[_284]._particleState_sequenceBlendFactor;
        _287 = (uint)((uint)(_286)) >> 16;
        _289 = ((_276 & -2120548352) == -2146959360);
        if (_194) {
          if (_289 && ((_287 & 32776) == 32776)) {
            _299 = ((_287 & 403) == 0);
          } else {
            _299 = false;
          }
          _302 = ((int)(uint)(_299));
        } else {
          _302 = ((int)(uint)(_289));
        }
        if (!(_302 == 0)) {
          _306 = __3__37__0__0__particleBuffer[_237]._emitterWorldPosition.x;
          _307 = __3__37__0__0__particleBuffer[_237]._emitterWorldPosition.y;
          _308 = __3__37__0__0__particleBuffer[_237]._emitterWorldPosition.z;
          _310 = _viewPos.x;
          _311 = _viewPos.y;
          _312 = _viewPos.z;
          _317 = __3__37__0__0__particleBuffer[_237]._emitterFrontWithScale.x;
          _318 = __3__37__0__0__particleBuffer[_237]._emitterFrontWithScale.y;
          _319 = __3__37__0__0__particleBuffer[_237]._emitterFrontWithScale.z;
          _320 = __3__37__0__0__particleBuffer[_237]._emitterFrontWithScale.w;
          _322 = __3__37__0__0__particleBuffer[_237]._emitterUpWithScale.x;
          _323 = __3__37__0__0__particleBuffer[_237]._emitterUpWithScale.y;
          _324 = __3__37__0__0__particleBuffer[_237]._emitterUpWithScale.z;
          _325 = __3__37__0__0__particleBuffer[_237]._emitterUpWithScale.w;
          _327 = __3__37__0__0__particleBuffer[_237]._emitterRightWithScale.x;
          _328 = __3__37__0__0__particleBuffer[_237]._emitterRightWithScale.y;
          _329 = __3__37__0__0__particleBuffer[_237]._emitterRightWithScale.z;
          _330 = __3__37__0__0__particleBuffer[_237]._emitterRightWithScale.w;
          _331 = float(_327);
          _332 = float(_328);
          _333 = float(_329);
          _335 = float(_322);
          _336 = float(_323);
          _337 = float(_324);
          _339 = float(_317);
          _340 = float(_318);
          _341 = float(_319);
          _344 = __3__37__0__0__particleBuffer[_237]._particleLocalPosition.x;
          _345 = __3__37__0__0__particleBuffer[_237]._particleLocalPosition.y;
          _346 = __3__37__0__0__particleBuffer[_237]._particleLocalPosition.z;
          _347 = float(_330) * _344;
          _348 = float(_325) * _345;
          _349 = float(_320) * _346;
          _352 = mad(_339, _349, mad(_335, _348, (_331 * _347)));
          _355 = mad(_340, _349, mad(_336, _348, (_332 * _347)));
          _358 = mad(_341, _349, mad(_337, _348, (_333 * _347)));
          _359 = (_306 - _310) + _352;
          _360 = (_307 - _311) + _355;
          _361 = (_308 - _312) + _358;
          _363 = __3__37__0__0__particleBuffer[_237]._particleFrontWithScale.x;
          _364 = __3__37__0__0__particleBuffer[_237]._particleFrontWithScale.y;
          _365 = __3__37__0__0__particleBuffer[_237]._particleFrontWithScale.z;
          _366 = __3__37__0__0__particleBuffer[_237]._particleFrontWithScale.w;
          _368 = __3__37__0__0__particleBuffer[_237]._particleUpWithScale.x;
          _369 = __3__37__0__0__particleBuffer[_237]._particleUpWithScale.y;
          _370 = __3__37__0__0__particleBuffer[_237]._particleUpWithScale.z;
          _371 = __3__37__0__0__particleBuffer[_237]._particleUpWithScale.w;
          _373 = __3__37__0__0__particleBuffer[_237]._particleRightWithScale.x;
          _374 = __3__37__0__0__particleBuffer[_237]._particleRightWithScale.y;
          _375 = __3__37__0__0__particleBuffer[_237]._particleRightWithScale.z;
          _376 = __3__37__0__0__particleBuffer[_237]._particleRightWithScale.w;
          _377 = float(_373);
          _378 = float(_374);
          _379 = float(_375);
          _380 = float(_376);
          _381 = float(_368);
          _382 = float(_369);
          _383 = float(_370);
          _384 = float(_371);
          _385 = float(_363);
          _386 = float(_364);
          _387 = float(_365);
          if (_252) {
            _391 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._sequenceInfo;
            _394 = (int)max((uint)(1), (uint)((((uint)((uint)(_391)) >> 16) & 255)));
            _396 = __3__37__0__0__particleBuffer[_237]._sequenceCoordinate;
            _405 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._sequenceMetaIndex;
            _409 = (uint)((uint)((uint)((uint)(_396 & 63)) * (uint)((uint)(_394))) + (uint)((uint)(_405))) + (uint)((uint)(((uint)((uint)(_396)) >> 6) & 63));
            _411 = (uint)((uint)((uint)(((uint)((uint)(_396)) >> 18) & 63)) + (uint)((uint)(_405))) + (uint)((uint)((uint)(((uint)((uint)(_396)) >> 12) & 63)) * (uint)((uint)(_394)));
            if ((uint)_411 < (uint)262144) {
              _416 = __3__37__0__0__sequenceMetaDataBuffer[_411];
              _418 = _416;
            } else {
              _418 = 65535;
            }
            if ((uint)_409 < (uint)262144) {
              _431 = __3__37__0__0__sequenceMetaDataBuffer[_409];
              _433 = _431;
            } else {
              _433 = 65535;
            }
            _446 = (float)((uint)((uint)((int)min((uint)(((uint)((uint)(_418)) >> 24)), (uint)(((uint)((uint)(_433)) >> 24))))));
            _447 = (float)((uint)((uint)((int)min((uint)(select(_194, 0, (((uint)((uint)(_418)) >> 16) & 255))), (uint)(select(_194, 0, (((uint)((uint)(_433)) >> 16) & 255)))))));
            _450 = _446 * 0.003921569f;
            _451 = _447 * 0.003921569f;
            _452 = ((float)((uint)((uint)((int)max((uint)((((uint)((uint)(_418)) >> 8) & 255)), (uint)((((uint)((uint)(_433)) >> 8) & 255))))))) - _446;
            _453 = _452 * 0.003921569f;
            _454 = ((float)((uint)((uint)((int)max((uint)(select(_194, 255, (_418 & 255))), (uint)(select(_194, 255, (_433 & 255)))))))) - _447;
            _455 = _454 * 0.003921569f;
            _467 = _450;
            _468 = _451;
            _469 = _453;
            _470 = _455;
            _471 = (((_450 + -0.5f) + (_452 * 0.0019607844f)) + (_453 * _75));
            _472 = (((0.5f - _451) - (_454 * 0.0019607844f)) + (_455 * _76));
          } else {
            _467 = 0.0f;
            _468 = 0.0f;
            _469 = 1.0f;
            _470 = 1.0f;
            _471 = _75;
            _472 = _76;
          }
          if (!_194) {
            bool __branch_chain_473;
            if ((uint)((int)((uint)((uint)(_278)) + (uint)(-1))) < (uint)2) {
              _481 = true;
              __branch_chain_473 = true;
            } else {
              if ((uint)((int)((uint)((uint)(_278)) + (uint)(-3))) < (uint)2) {
                _481 = (_278 == 3);
                __branch_chain_473 = true;
              } else {
                _668 = _377;
                _669 = _378;
                _670 = _379;
                _671 = _381;
                _672 = _382;
                _673 = _383;
                _674 = _385;
                _675 = _386;
                _676 = _387;
                __branch_chain_473 = false;
              }
            }
            if (__branch_chain_473) {
              _487 = sqrt(((_359 * _359) + (_360 * _360)) + (_361 * _361));
              if (!(_487 == 0.0f)) {
                _494 = (_359 / _487);
                _495 = (_360 / _487);
                _496 = (_361 / _487);
              } else {
                _494 = _359;
                _495 = _360;
                _496 = _361;
              }
              if (_481) {
                _500 = mad(_379, _333, mad(_378, _332, (_331 * _377)));
                _503 = mad(_379, _337, mad(_378, _336, (_335 * _377)));
                _506 = mad(_379, _341, mad(_378, _340, (_339 * _377)));
                _509 = mad(_383, _333, mad(_382, _332, (_331 * _381)));
                _512 = mad(_383, _337, mad(_382, _336, (_335 * _381)));
                _515 = mad(_383, _341, mad(_382, _340, (_339 * _381)));
                _518 = mad(_387, _333, mad(_386, _332, (_331 * _385)));
                _521 = mad(_387, _337, mad(_386, _336, (_335 * _385)));
                _524 = mad(_387, _341, mad(_386, _340, (_339 * _385)));
                if (_278 == 1) {
                  _528 = _viewRelative[0].x;
                  _529 = _viewRelative[1].x;
                  _530 = _viewRelative[2].x;
                  _532 = _viewRelative[0].y;
                  _533 = _viewRelative[1].y;
                  _534 = _viewRelative[2].y;
                  _536 = _viewRelative[0].z;
                  _537 = _viewRelative[1].z;
                  _538 = _viewRelative[2].z;
                  _631 = _528;
                  _632 = _532;
                  _633 = _536;
                  _634 = _529;
                  _635 = _533;
                  _636 = _537;
                  _637 = _530;
                  _638 = _534;
                  _639 = _538;
                } else {
                  if (_278 == 2) {
                    _547 = sqrt(((_500 * _500) + (_503 * _503)) + (_506 * _506));
                    if (!(_547 == 0.0f)) {
                      _554 = (_500 / _547);
                      _555 = (_503 / _547);
                      _556 = (_506 / _547);
                    } else {
                      _554 = _500;
                      _555 = _503;
                      _556 = _506;
                    }
                    _557 = -0.0f - _494;
                    _558 = -0.0f - _495;
                    _559 = -0.0f - _496;
                    _562 = (_555 * _559) - (_556 * _558);
                    _565 = (_556 * _557) - (_554 * _559);
                    _568 = (_554 * _558) - (_555 * _557);
                    _570 = rsqrt(dot(float3(_562, _565, _568), float3(_562, _565, _568)));  // [sem: invLength]
                    _571 = _562 * _570;
                    _572 = _565 * _570;
                    _573 = _568 * _570;
                    _631 = _554;
                    _632 = _555;
                    _633 = _556;
                    _634 = _571;
                    _635 = _572;
                    _636 = _573;
                    _637 = ((_556 * _572) - (_555 * _573));
                    _638 = ((_554 * _573) - (_556 * _571));
                    _639 = ((_555 * _571) - (_554 * _572));
                  } else {
                    if (_278 == 3) {
                      _591 = sqrt(((_509 * _509) + (_512 * _512)) + (_515 * _515));
                      if (!(_591 == 0.0f)) {
                        _598 = (_509 / _591);
                        _599 = (_512 / _591);
                        _600 = (_515 / _591);
                      } else {
                        _598 = _509;
                        _599 = _512;
                        _600 = _515;
                      }
                      _601 = -0.0f - _494;
                      _602 = -0.0f - _495;
                      _603 = -0.0f - _496;
                      _606 = (_599 * _603) - (_600 * _602);
                      _609 = (_600 * _601) - (_598 * _603);
                      _612 = (_598 * _602) - (_599 * _601);
                      _614 = rsqrt(dot(float3(_606, _609, _612), float3(_606, _609, _612)));  // [sem: invLength]
                      _618 = -0.0f - (_606 * _614);
                      _619 = -0.0f - (_609 * _614);
                      _620 = -0.0f - (_612 * _614);
                      _631 = _618;
                      _632 = _619;
                      _633 = _620;
                      _634 = _598;
                      _635 = _599;
                      _636 = _600;
                      _637 = ((_600 * _619) - (_599 * _620));
                      _638 = ((_598 * _620) - (_600 * _618));
                      _639 = ((_599 * _618) - (_598 * _619));
                    } else {
                      _631 = _331;
                      _632 = _332;
                      _633 = _333;
                      _634 = _335;
                      _635 = _336;
                      _636 = _337;
                      _637 = _339;
                      _638 = _340;
                      _639 = _341;
                    }
                  }
                }
                _668 = mad(_637, _506, mad(_634, _503, (_500 * _631)));
                _669 = mad(_638, _506, mad(_635, _503, (_500 * _632)));
                _670 = mad(_639, _506, mad(_636, _503, (_500 * _633)));
                _671 = mad(_637, _515, mad(_634, _512, (_509 * _631)));
                _672 = mad(_638, _515, mad(_635, _512, (_509 * _632)));
                _673 = mad(_639, _515, mad(_636, _512, (_509 * _633)));
                _674 = mad(_637, _524, mad(_634, _521, (_518 * _631)));
                _675 = mad(_638, _524, mad(_635, _521, (_518 * _632)));
                _676 = mad(_639, _524, mad(_636, _521, (_518 * _633)));
              } else {
                _668 = _377;
                _669 = _378;
                _670 = _379;
                _671 = _381;
                _672 = _382;
                _673 = _383;
                _674 = _385;
                _675 = _386;
                _676 = _387;
              }
            }
          } else {
            _668 = _377;
            _669 = _378;
            _670 = _379;
            _671 = _381;
            _672 = _382;
            _673 = _383;
            _674 = _385;
            _675 = _386;
            _676 = _387;
          }
          _678 = __3__37__0__0__particleBuffer[_237]._elapsedTime;
          _680 = __3__37__0__0__particleBuffer[_237]._initialScale_initialLifeTime.w;
          _682 = _678 / float(_680);
          _688 = sqrt(((_359 * _359) + (_360 * _360)) + (_361 * _361));
          _691 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_29]._cameraDistanceAlpha;
          _692 = _691 * _691;
          bool __defer_667_2113 = false;
          if (_194) {
            _694 = (_234 == 0);
            [branch]
            if (_192) {
              _696 = saturate(_224);  // [sem: _224_sat]
              _703 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(1)))), (uint)(_221)))) + (uint)((uint)(_180));
              if (!_188) {
                _710 = _694;
                _714 = _710;
                _715 = ((uint)_234 < (uint)((int)(_183) + (int)(-2)));
              } else {
                _706 = _694 || (_243 == 0);
                if (!((uint)_243 < (uint)((int)(_244) + (int)(-2)))) {
                  _710 = _706;
                  _714 = _710;
                  _715 = ((uint)_234 < (uint)((int)(_183) + (int)(-2)));
                } else {
                  _714 = _706;
                  _715 = true;
                }
              }
              _717 = __3__37__0__0__particleBuffer[_703]._emitterRightWithScale.x;
              _718 = __3__37__0__0__particleBuffer[_703]._emitterRightWithScale.y;
              _719 = __3__37__0__0__particleBuffer[_703]._emitterRightWithScale.z;
              _720 = __3__37__0__0__particleBuffer[_703]._emitterRightWithScale.w;
              _722 = __3__37__0__0__particleBuffer[_703]._emitterUpWithScale.x;
              _723 = __3__37__0__0__particleBuffer[_703]._emitterUpWithScale.y;
              _724 = __3__37__0__0__particleBuffer[_703]._emitterUpWithScale.z;
              _725 = __3__37__0__0__particleBuffer[_703]._emitterUpWithScale.w;
              _727 = __3__37__0__0__particleBuffer[_703]._emitterFrontWithScale.x;
              _728 = __3__37__0__0__particleBuffer[_703]._emitterFrontWithScale.y;
              _729 = __3__37__0__0__particleBuffer[_703]._emitterFrontWithScale.z;
              _730 = __3__37__0__0__particleBuffer[_703]._emitterFrontWithScale.w;
              _732 = __3__37__0__0__particleBuffer[_703]._particleLocalPosition.x;
              _733 = __3__37__0__0__particleBuffer[_703]._particleLocalPosition.y;
              _734 = __3__37__0__0__particleBuffer[_703]._particleLocalPosition.z;
              _736 = __3__37__0__0__particleBuffer[_703]._emitterWorldPosition.x;
              _737 = __3__37__0__0__particleBuffer[_703]._emitterWorldPosition.y;
              _738 = __3__37__0__0__particleBuffer[_703]._emitterWorldPosition.z;
              _750 = float(_727);
              _751 = float(_728);
              _752 = float(_729);
              _754 = _732 * float(_720);
              _755 = _733 * float(_725);
              _756 = _734 * float(_730);
              _766 = mad(_750, _756, mad(float(_722), _755, (_754 * float(_717)))) + (_736 - _310);
              _767 = mad(_751, _756, mad(float(_723), _755, (_754 * float(_718)))) + (_737 - _311);
              _768 = mad(_752, _756, mad(float(_724), _755, (_754 * float(_719)))) + (_738 - _312);
              if (_714) {
                _834 = _237;
                _835 = ((_359 * 2.0f) - _766);
                _836 = ((_360 * 2.0f) - _767);
                _837 = ((_361 * 2.0f) - _768);
              } else {
                _772 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(-1)))), (uint)(_221)))) + (uint)((uint)(_180));
                _774 = __3__37__0__0__particleBuffer[_772]._emitterRightWithScale.x;
                _775 = __3__37__0__0__particleBuffer[_772]._emitterRightWithScale.y;
                _776 = __3__37__0__0__particleBuffer[_772]._emitterRightWithScale.z;
                _777 = __3__37__0__0__particleBuffer[_772]._emitterRightWithScale.w;
                _779 = __3__37__0__0__particleBuffer[_772]._emitterUpWithScale.x;
                _780 = __3__37__0__0__particleBuffer[_772]._emitterUpWithScale.y;
                _781 = __3__37__0__0__particleBuffer[_772]._emitterUpWithScale.z;
                _782 = __3__37__0__0__particleBuffer[_772]._emitterUpWithScale.w;
                _784 = __3__37__0__0__particleBuffer[_772]._emitterFrontWithScale.x;
                _785 = __3__37__0__0__particleBuffer[_772]._emitterFrontWithScale.y;
                _786 = __3__37__0__0__particleBuffer[_772]._emitterFrontWithScale.z;
                _787 = __3__37__0__0__particleBuffer[_772]._emitterFrontWithScale.w;
                _789 = __3__37__0__0__particleBuffer[_772]._particleLocalPosition.x;
                _790 = __3__37__0__0__particleBuffer[_772]._particleLocalPosition.y;
                _791 = __3__37__0__0__particleBuffer[_772]._particleLocalPosition.z;
                _793 = __3__37__0__0__particleBuffer[_772]._emitterWorldPosition.x;
                _794 = __3__37__0__0__particleBuffer[_772]._emitterWorldPosition.y;
                _795 = __3__37__0__0__particleBuffer[_772]._emitterWorldPosition.z;
                _811 = _789 * float(_777);
                _812 = _790 * float(_782);
                _813 = _791 * float(_787);
                _834 = _772;
                _835 = ((_793 - _310) + mad(float(_784), _813, mad(float(_779), _812, (_811 * float(_774)))));
                _836 = ((_794 - _311) + mad(float(_785), _813, mad(float(_780), _812, (_811 * float(_775)))));
                _837 = ((_795 - _312) + mad(float(_786), _813, mad(float(_781), _812, (_811 * float(_776)))));
              }
              _840 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(2)))), (uint)(_221)))) + (uint)((uint)(_180));
              if (_715) {
                _843 = __3__37__0__0__particleBuffer[_840]._emitterRightWithScale.x;
                _844 = __3__37__0__0__particleBuffer[_840]._emitterRightWithScale.y;
                _845 = __3__37__0__0__particleBuffer[_840]._emitterRightWithScale.z;
                _846 = __3__37__0__0__particleBuffer[_840]._emitterRightWithScale.w;
                _848 = __3__37__0__0__particleBuffer[_840]._emitterUpWithScale.x;
                _849 = __3__37__0__0__particleBuffer[_840]._emitterUpWithScale.y;
                _850 = __3__37__0__0__particleBuffer[_840]._emitterUpWithScale.z;
                _851 = __3__37__0__0__particleBuffer[_840]._emitterUpWithScale.w;
                _853 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.x;
                _854 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.y;
                _855 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.z;
                _856 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.w;
                _858 = __3__37__0__0__particleBuffer[_840]._particleLocalPosition.x;
                _859 = __3__37__0__0__particleBuffer[_840]._particleLocalPosition.y;
                _860 = __3__37__0__0__particleBuffer[_840]._particleLocalPosition.z;
                _862 = __3__37__0__0__particleBuffer[_840]._emitterWorldPosition.x;
                _863 = __3__37__0__0__particleBuffer[_840]._emitterWorldPosition.y;
                _864 = __3__37__0__0__particleBuffer[_840]._emitterWorldPosition.z;
                _880 = _858 * float(_846);
                _881 = _859 * float(_851);
                _882 = _860 * float(_856);
                _896 = ((_862 - _310) + mad(float(_853), _882, mad(float(_848), _881, (_880 * float(_843)))));
                _897 = ((_863 - _311) + mad(float(_854), _882, mad(float(_849), _881, (_880 * float(_844)))));
                _898 = ((_864 - _312) + mad(float(_855), _882, mad(float(_850), _881, (_880 * float(_845)))));
              } else {
                _896 = _766;
                _897 = _767;
                _898 = _768;
              }
              if ((_186 & 8388608) == 0) {
                if (_715) {
                  _955 = _835 - _766;
                  _956 = _836 - _767;
                  _957 = _837 - _768;
                  _981 = ((((_359 - _955) - _896) * _224) + _955);
                  _982 = ((((_360 - _956) - _897) * _224) + _956);
                  _983 = ((((_361 - _957) - _898) * _224) + _957);
                } else {
                  if (_237 == _703) {
                    _981 = (_835 - _359);
                    _982 = (_836 - _360);
                    _983 = (_837 - _361);
                  } else {
                    _981 = (_359 - _766);
                    _982 = (_360 - _767);
                    _983 = (_361 - _768);
                  }
                }
              } else {
                _901 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.x;
                _902 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.y;
                _903 = __3__37__0__0__particleBuffer[_840]._emitterFrontWithScale.z;
                _908 = __3__37__0__0__particleBuffer[_834]._emitterFrontWithScale.x;
                _909 = __3__37__0__0__particleBuffer[_834]._emitterFrontWithScale.y;
                _910 = __3__37__0__0__particleBuffer[_834]._emitterFrontWithScale.z;
                _914 = _224 * _224;
                _915 = _914 * _224;
                _920 = ((1.0f - (_224 * 3.0f)) + (_914 * 3.0f)) - _915;
                _923 = _915 * 3.0f;
                _924 = (4.0f - (_914 * 6.0f)) + _923;
                _928 = (1.0f - _923) + ((_914 + _224) * 3.0f);
                _981 = (((((_750 * _928) + (_339 * _924)) + (float(_901) * _915)) + (float(_908) * _920)) * 0.16666666f);
                _982 = (((((_751 * _928) + (_340 * _924)) + (float(_902) * _915)) + (float(_909) * _920)) * 0.16666666f);
                _983 = (((((_752 * _928) + (_341 * _924)) + (float(_903) * _915)) + (float(_910) * _920)) * 0.16666666f);
              }
              if (((uint)_183 < (uint)3) || (_188 && ((uint)_244 < (uint)3))) {
                _1050 = (lerp(_359, _766, _224));  // [sem: blended]
                _1051 = (lerp(_360, _767, _224));  // [sem: blended]
                _1052 = (lerp(_361, _768, _224));  // [sem: blended]
              } else {
                if (!_715) {
                  _1007 = ((_766 - _359) + _896);
                  _1008 = ((_767 - _360) + _897);
                  _1009 = ((_768 - _361) + _898);
                } else {
                  _1007 = _896;
                  _1008 = _897;
                  _1009 = _898;
                }
                _1010 = _224 * _224;
                _1011 = _1010 * _224;
                _1016 = ((1.0f - (_224 * 3.0f)) + (_1010 * 3.0f)) - _1011;
                _1019 = _1011 * 3.0f;
                _1020 = (4.0f - (_1010 * 6.0f)) + _1019;
                _1024 = (1.0f - _1019) + ((_1010 + _224) * 3.0f);
                _1050 = (((((_766 * _1024) + (_359 * _1020)) + (_835 * _1016)) + (_1007 * _1011)) * 0.16666666f);  // [sem: blended]
                _1051 = (((((_767 * _1024) + (_360 * _1020)) + (_836 * _1016)) + (_1008 * _1011)) * 0.16666666f);  // [sem: blended]
                _1052 = (((((_768 * _1024) + (_361 * _1020)) + (_837 * _1016)) + (_1009 * _1011)) * 0.16666666f);  // [sem: blended]
              }
              _1054 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.x;
              _1055 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.y;
              _1056 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.z;
              _1057 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.w;
              _1058 = float(_1054);
              _1059 = float(_1055);
              _1060 = float(_1056);
              _1061 = float(_1057);
              _1063 = __3__37__0__0__particleBuffer[_284]._particleUpWithScale.x;
              _1064 = __3__37__0__0__particleBuffer[_284]._particleUpWithScale.y;
              _1065 = __3__37__0__0__particleBuffer[_284]._particleUpWithScale.z;
              _1066 = __3__37__0__0__particleBuffer[_284]._particleUpWithScale.w;
              _1067 = float(_1063);
              _1068 = float(_1064);
              _1069 = float(_1065);
              _1070 = float(_1066);
              _1071 = (_240 == 0);
              _1072 = select(_1071, _1058, _668);
              _1073 = select(_1071, _1059, _669);
              _1074 = select(_1071, _1060, _670);
              _1075 = select(_1071, _1061, _380);
              _1076 = select(_1071, _1067, _671);
              _1077 = select(_1071, _1068, _672);
              _1078 = select(_1071, _1069, _673);
              _1079 = select(_1071, _1070, _384);
              _1088 = ((_1058 - _1072) * _696) + _1072;
              _1089 = ((_1059 - _1073) * _696) + _1073;
              _1090 = ((_1060 - _1074) * _696) + _1074;
              _1091 = ((_1061 - _1075) * _696) + _1075;
              _1093 = rsqrt(dot(float3(_1088, _1089, _1090), float3(_1088, _1089, _1090)));  // [sem: invLength]
              _1094 = _1088 * _1093;
              _1095 = _1089 * _1093;
              _1096 = _1090 * _1093;
              _1105 = ((_1067 - _1076) * _696) + _1076;
              _1106 = ((_1068 - _1077) * _696) + _1077;
              _1107 = ((_1069 - _1078) * _696) + _1078;
              _1110 = rsqrt(dot(float3(_1105, _1106, _1107), float3(_1105, _1106, _1107)));  // [sem: invLength]
              _1111 = _1105 * _1110;
              _1112 = _1106 * _1110;
              _1113 = _1107 * _1110;
              _1119 = sqrt(((_982 * _982) + (_981 * _981)) + (_983 * _983));
              if (!(_1119 == 0.0f)) {
                _1126 = (_981 / _1119);
                _1127 = (_982 / _1119);
                _1128 = (_983 / _1119);
              } else {
                _1126 = _981;
                _1127 = _982;
                _1128 = _983;
              }
              _1134 = sqrt(((_1051 * _1051) + (_1050 * _1050)) + (_1052 * _1052));
              _1135 = _1050 / _1134;
              _1136 = _1051 / _1134;
              _1137 = _1052 / _1134;
              _1139 = __3__37__0__0__particleBuffer[_284]._elapsedTime;
              _1141 = __3__37__0__0__particleBuffer[_284]._initialScale_initialLifeTime.w;
              _1146 = _682 + (_696 * ((_1139 / float(_1141)) - _682));
              if (_188) {
                _1148 = (float)((uint)((uint)(_243)));
                _1151 = (float)((uint)((uint)((int)(_244) + (int)(-1))));
                _1153 = saturate((_696 + _1148) / _1151);  // [sem: expr_sat]
                if (!((_186 & 32) == 0)) {
                  _1160 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._externalPositionInfo;
                  _1161 = (uint)((uint)(_1160)) >> 16;
                  _1164 = select((_1160 == -1), 2, (_1160 & 65535));
                  if (!((_142 & 131072) == 0)) {
                    _1170 = ((int)((uint)((uint)((int)max((uint)(_1164), (uint)(2)))) + (uint)(-2)));
                    _1171 = ((int)(_1161) + (int)(1));
                  } else {
                    _1170 = _1164;
                    _1171 = _1161;
                  }
                  _1182 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1148 / _1151) * ((float)((uint)((uint)((uint)(_1170)) + (uint)(-1)))))))) + (uint)((uint)(_1171))))].x;
                  _1183 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1148 / _1151) * ((float)((uint)((uint)((uint)(_1170)) + (uint)(-1)))))))) + (uint)((uint)(_1171))))].y;
                  _1184 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1148 / _1151) * ((float)((uint)((uint)((uint)(_1170)) + (uint)(-1)))))))) + (uint)((uint)(_1171))))].z;
                  _1186 = (_306 - _1182) + _352;
                  _1188 = (_307 - _1183) + _355;
                  _1190 = (_308 - _1184) + _358;
                  _1225 = sqrt(((_1188 * _1188) + (_1186 * _1186)) + (_1190 * _1190));
                  _1226 = _1153;
                } else {
                  _1225 = _1153;
                  _1226 = _1153;
                }
              } else {
                _1198 = saturate(_220);  // [sem: _220_sat]
                if (!((_186 & 32) == 0)) {
                  _1203 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_29]._ribbonFixedUVScale;
                  if (_1203 > 0.0f) {
                    _1207 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._elapsedTime;
                    _1210 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._lifeTimeMin;
                    _1225 = ((1.0f - _1146) + frac((_1207 * _1203) / max(0.01f, _1210)));
                    _1226 = _1198;
                  } else {
                    _1218 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._maxParticleCount;
                    _1225 = ((_696 + ((float)((uint)((uint)(_240))))) / ((float)((uint)((uint)((uint)(_1218)) + (uint)(-1)))));
                    _1226 = _1198;
                  }
                } else {
                  _1225 = _1198;
                  _1226 = _1198;
                }
              }
              if ((_278 != 0) && (_278 != 6)) {
                _1232 = abs(dot(float3(_1126, _1127, _1128), float3(_1135, _1136, _1137)));
                _1235 = (_1137 * _1127) - (_1136 * _1128);
                _1238 = (_1135 * _1128) - (_1137 * _1126);
                _1241 = (_1136 * _1126) - (_1135 * _1127);
                _1243 = rsqrt(dot(float3(_1235, _1238, _1241), float3(_1235, _1238, _1241)));  // [sem: invLength]
                _1244 = _1243 * _1235;
                _1245 = _1243 * _1238;
                _1246 = _1243 * _1241;
                _1249 = (_1245 * _1128) - (_1246 * _1127);
                _1252 = (_1246 * _1126) - (_1244 * _1128);
                _1255 = (_1244 * _1127) - (_1245 * _1126);
                _1257 = rsqrt(dot(float3(_1249, _1252, _1255), float3(_1249, _1252, _1255)));  // [sem: invLength]
                _1258 = _1249 * _1257;
                _1259 = _1252 * _1257;
                _1260 = _1255 * _1257;
                if (((_186 & 16777216) == 0) && (_1232 > 0.98f)) {
                  _1267 = (1.0f - _1232) * 50.0f;
                  _1382 = (_1244 * _1267);
                  _1383 = (_1245 * _1267);
                  _1384 = (_1246 * _1267);
                  _1385 = _1258;
                  _1386 = _1259;
                  _1387 = _1260;
                } else {
                  _1382 = _1244;
                  _1383 = _1245;
                  _1384 = _1246;
                  _1385 = _1258;
                  _1386 = _1259;
                  _1387 = _1260;
                }
              } else {
                if (_188) {
                  _1274 = rsqrt(dot(float3(_1094, _1095, _1096), float3(_1094, _1095, _1096)));  // [sem: invLength]
                  _1275 = _1274 * _1094;
                  _1276 = _1274 * _1095;
                  _1277 = _1274 * _1096;
                  _1280 = (_1276 * _1128) - (_1277 * _1127);
                  _1283 = (_1277 * _1126) - (_1275 * _1128);
                  _1286 = (_1275 * _1127) - (_1276 * _1126);
                  _1288 = rsqrt(dot(float3(_1280, _1283, _1286), float3(_1280, _1283, _1286)));  // [sem: invLength]
                  if (!(!(abs(dot(float3(_1275, _1276, _1277), float3(_1126, _1127, _1128))) >= 0.999f))) {
                    _1297 = rsqrt(dot(float3(_1111, _1112, _1113), float3(_1111, _1112, _1113)));  // [sem: invLength]
                    _1298 = _1297 * _1111;
                    _1299 = _1297 * _1112;
                    _1300 = _1297 * _1113;
                    _1303 = (_1300 * _1127) - (_1299 * _1128);
                    _1306 = (_1298 * _1128) - (_1300 * _1126);
                    _1309 = (_1299 * _1126) - (_1298 * _1127);
                    _1311 = rsqrt(dot(float3(_1303, _1306, _1309), float3(_1303, _1306, _1309)));  // [sem: invLength]
                    _1316 = (_1303 * _1311);
                    _1317 = (_1306 * _1311);
                    _1318 = (_1309 * _1311);
                  } else {
                    _1316 = (_1280 * _1288);
                    _1317 = (_1283 * _1288);
                    _1318 = (_1286 * _1288);
                  }
                  _1321 = (_1318 * _1127) - (_1317 * _1128);
                  _1324 = (_1316 * _1128) - (_1318 * _1126);
                  _1327 = (_1317 * _1126) - (_1316 * _1127);
                  _1329 = rsqrt(dot(float3(_1321, _1324, _1327), float3(_1321, _1324, _1327)));  // [sem: invLength]
                  _1382 = (_1321 * _1329);
                  _1383 = (_1324 * _1329);
                  _1384 = (_1329 * _1327);
                  _1385 = _1316;
                  _1386 = _1317;
                  _1387 = _1318;
                } else {
                  if ((_186 & 4194304) == 0) {
                    _1355 = (_1128 * _1095) - (_1127 * _1096);
                    _1358 = (_1126 * _1096) - (_1128 * _1094);
                    _1361 = (_1127 * _1094) - (_1126 * _1095);
                    _1363 = rsqrt(dot(float3(_1355, _1358, _1361), float3(_1355, _1358, _1361)));  // [sem: invLength]
                    _1364 = _1363 * _1355;
                    _1365 = _1363 * _1358;
                    _1366 = _1363 * _1361;
                    _1369 = (_1366 * _1127) - (_1365 * _1128);
                    _1372 = (_1364 * _1128) - (_1366 * _1126);
                    _1375 = (_1365 * _1126) - (_1364 * _1127);
                    _1377 = rsqrt(dot(float3(_1369, _1372, _1375), float3(_1369, _1372, _1375)));  // [sem: invLength]
                    _1382 = (_1369 * _1377);
                    _1383 = (_1372 * _1377);
                    _1384 = (_1375 * _1377);
                    _1385 = _1364;
                    _1386 = _1365;
                    _1387 = _1366;
                  } else {
                    _1335 = -0.0f - _1111;
                    _1336 = -0.0f - _1112;
                    _1337 = -0.0f - _1113;
                    _1340 = (_1127 * _1337) - (_1128 * _1336);
                    _1343 = (_1128 * _1335) - (_1126 * _1337);
                    _1346 = (_1126 * _1336) - (_1127 * _1335);
                    _1348 = rsqrt(dot(float3(_1340, _1343, _1346), float3(_1340, _1343, _1346)));  // [sem: invLength]
                    _1382 = (_1348 * _1340);
                    _1383 = (_1348 * _1343);
                    _1384 = (_1348 * _1346);
                    _1385 = _1335;
                    _1386 = _1336;
                    _1387 = _1337;
                  }
                }
              }
              _1389 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._fixedParticleScaleRatio;
              _1395 = (_1091 * _471) * ((float(_1389) * (_1134 + -1.0f)) + 1.0f);
              _2114 = _1146;
              _2115 = _1382;
              _2116 = _1383;
              _2117 = _1384;
              _2118 = _1091;
              _2119 = _1126;
              _2120 = _1127;
              _2121 = _1128;
              _2122 = (lerp(_1079, _1070, _696));  // [sem: blended]
              _2123 = _1385;
              _2124 = _1386;
              _2125 = _1387;
              _2126 = _1225;
              _2127 = _1226;
              _2128 = ((_1395 * _1382) + _1050);
              _2129 = ((_1395 * _1383) + _1051);
              _2130 = ((_1395 * _1384) + _1052);
              _2131 = _692;
            } else {
              _1405 = ((uint)SV_VertexID < (uint)2) || (SV_VertexID == 4);
              // [sem: expr_sat]
              _1412 = saturate(((float)((uint)((uint)((uint)(_235)) + (uint)((uint)(((int)(uint)(_1405)) ^ 1))))) / ((float)((uint16_t)(_196))));
              _1414 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.x;
              _1415 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.y;
              _1416 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.z;
              _1417 = __3__37__0__0__particleBuffer[_284]._particleRightWithScale.w;
              _1418 = float(_1414);
              _1419 = float(_1415);
              _1420 = float(_1416);
              _1421 = float(_1417);
              _1422 = (_240 == 0);
              _1423 = select(_1422, _1418, _668);
              _1424 = select(_1422, _1419, _669);
              _1425 = select(_1422, _1420, _670);
              _1426 = select(_1422, _1421, _380);
              _1435 = ((_1418 - _1423) * _1412) + _1423;
              _1436 = ((_1419 - _1424) * _1412) + _1424;
              _1437 = ((_1420 - _1425) * _1412) + _1425;
              _1438 = ((_1421 - _1426) * _1412) + _1426;
              _1440 = rsqrt(dot(float3(_1435, _1436, _1437), float3(_1435, _1436, _1437)));  // [sem: invLength]
              _1441 = _1435 * _1440;
              _1442 = _1436 * _1440;
              _1443 = _1437 * _1440;
              _1445 = __3__37__0__0__particleBuffer[_284]._emitterRightWithScale.x;
              _1446 = __3__37__0__0__particleBuffer[_284]._emitterRightWithScale.y;
              _1447 = __3__37__0__0__particleBuffer[_284]._emitterRightWithScale.z;
              _1448 = __3__37__0__0__particleBuffer[_284]._emitterRightWithScale.w;
              _1450 = __3__37__0__0__particleBuffer[_284]._emitterUpWithScale.x;
              _1451 = __3__37__0__0__particleBuffer[_284]._emitterUpWithScale.y;
              _1452 = __3__37__0__0__particleBuffer[_284]._emitterUpWithScale.z;
              _1453 = __3__37__0__0__particleBuffer[_284]._emitterUpWithScale.w;
              _1455 = __3__37__0__0__particleBuffer[_284]._emitterFrontWithScale.x;
              _1456 = __3__37__0__0__particleBuffer[_284]._emitterFrontWithScale.y;
              _1457 = __3__37__0__0__particleBuffer[_284]._emitterFrontWithScale.z;
              _1458 = __3__37__0__0__particleBuffer[_284]._emitterFrontWithScale.w;
              _1460 = __3__37__0__0__particleBuffer[_284]._particleLocalPosition.x;
              _1461 = __3__37__0__0__particleBuffer[_284]._particleLocalPosition.y;
              _1462 = __3__37__0__0__particleBuffer[_284]._particleLocalPosition.z;
              _1464 = __3__37__0__0__particleBuffer[_284]._emitterWorldPosition.x;
              _1465 = __3__37__0__0__particleBuffer[_284]._emitterWorldPosition.y;
              _1466 = __3__37__0__0__particleBuffer[_284]._emitterWorldPosition.z;
              _1482 = _1460 * float(_1448);
              _1483 = _1461 * float(_1453);
              _1484 = _1462 * float(_1458);
              _1494 = mad(float(_1455), _1484, mad(float(_1450), _1483, (_1482 * float(_1445)))) + (_1464 - _310);
              _1495 = mad(float(_1456), _1484, mad(float(_1451), _1483, (_1482 * float(_1446)))) + (_1465 - _311);
              _1496 = mad(float(_1457), _1484, mad(float(_1452), _1483, (_1482 * float(_1447)))) + (_1466 - _312);
              if (_188 && (_243 == 0)) {
                _1564 = ((_359 * 2.0f) - _1494);
                _1565 = ((_360 * 2.0f) - _1495);
                _1566 = ((_361 * 2.0f) - _1496);
              } else {
                _1509 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(-1)))), (uint)(_221)))) + (uint)((uint)(_180));
                _1511 = __3__37__0__0__particleBuffer[_1509]._emitterRightWithScale.x;
                _1512 = __3__37__0__0__particleBuffer[_1509]._emitterRightWithScale.y;
                _1513 = __3__37__0__0__particleBuffer[_1509]._emitterRightWithScale.z;
                _1514 = __3__37__0__0__particleBuffer[_1509]._emitterRightWithScale.w;
                _1516 = __3__37__0__0__particleBuffer[_1509]._emitterUpWithScale.x;
                _1517 = __3__37__0__0__particleBuffer[_1509]._emitterUpWithScale.y;
                _1518 = __3__37__0__0__particleBuffer[_1509]._emitterUpWithScale.z;
                _1519 = __3__37__0__0__particleBuffer[_1509]._emitterUpWithScale.w;
                _1521 = __3__37__0__0__particleBuffer[_1509]._emitterFrontWithScale.x;
                _1522 = __3__37__0__0__particleBuffer[_1509]._emitterFrontWithScale.y;
                _1523 = __3__37__0__0__particleBuffer[_1509]._emitterFrontWithScale.z;
                _1524 = __3__37__0__0__particleBuffer[_1509]._emitterFrontWithScale.w;
                _1526 = __3__37__0__0__particleBuffer[_1509]._particleLocalPosition.x;
                _1527 = __3__37__0__0__particleBuffer[_1509]._particleLocalPosition.y;
                _1528 = __3__37__0__0__particleBuffer[_1509]._particleLocalPosition.z;
                _1530 = __3__37__0__0__particleBuffer[_1509]._emitterWorldPosition.x;
                _1531 = __3__37__0__0__particleBuffer[_1509]._emitterWorldPosition.y;
                _1532 = __3__37__0__0__particleBuffer[_1509]._emitterWorldPosition.z;
                _1548 = _1526 * float(_1514);
                _1549 = _1527 * float(_1519);
                _1550 = _1528 * float(_1524);
                _1564 = ((_1530 - _310) + mad(float(_1521), _1550, mad(float(_1516), _1549, (_1548 * float(_1511)))));
                _1565 = ((_1531 - _311) + mad(float(_1522), _1550, mad(float(_1517), _1549, (_1548 * float(_1512)))));
                _1566 = ((_1532 - _312) + mad(float(_1523), _1550, mad(float(_1518), _1549, (_1548 * float(_1513)))));
              }
              _1567 = (int)(_244) + (int)(-2);
              _1570 = _1566 - _1496;
              _1571 = _1565 - _1495;
              _1572 = _1564 - _1494;
              if (_188 && ((uint)_243 < (uint)_1567)) {
                _1580 = (uint)((uint)((int)min((uint)(((int)((uint)((uint)(_234)) + (uint)(2)))), (uint)(_221)))) + (uint)((uint)(_180));
                _1582 = __3__37__0__0__particleBuffer[_1580]._emitterRightWithScale.x;
                _1583 = __3__37__0__0__particleBuffer[_1580]._emitterRightWithScale.y;
                _1584 = __3__37__0__0__particleBuffer[_1580]._emitterRightWithScale.z;
                _1585 = __3__37__0__0__particleBuffer[_1580]._emitterRightWithScale.w;
                _1587 = __3__37__0__0__particleBuffer[_1580]._emitterUpWithScale.x;
                _1588 = __3__37__0__0__particleBuffer[_1580]._emitterUpWithScale.y;
                _1589 = __3__37__0__0__particleBuffer[_1580]._emitterUpWithScale.z;
                _1590 = __3__37__0__0__particleBuffer[_1580]._emitterUpWithScale.w;
                _1592 = __3__37__0__0__particleBuffer[_1580]._emitterFrontWithScale.x;
                _1593 = __3__37__0__0__particleBuffer[_1580]._emitterFrontWithScale.y;
                _1594 = __3__37__0__0__particleBuffer[_1580]._emitterFrontWithScale.z;
                _1595 = __3__37__0__0__particleBuffer[_1580]._emitterFrontWithScale.w;
                _1597 = __3__37__0__0__particleBuffer[_1580]._particleLocalPosition.x;
                _1598 = __3__37__0__0__particleBuffer[_1580]._particleLocalPosition.y;
                _1599 = __3__37__0__0__particleBuffer[_1580]._particleLocalPosition.z;
                _1601 = __3__37__0__0__particleBuffer[_1580]._emitterWorldPosition.x;
                _1602 = __3__37__0__0__particleBuffer[_1580]._emitterWorldPosition.y;
                _1603 = __3__37__0__0__particleBuffer[_1580]._emitterWorldPosition.z;
                _1619 = _1597 * float(_1585);
                _1620 = _1598 * float(_1590);
                _1621 = _1599 * float(_1595);
                _1631 = mad(float(_1592), _1621, mad(float(_1587), _1620, (_1619 * float(_1582)))) + (_1601 - _310);
                _1632 = mad(float(_1593), _1621, mad(float(_1588), _1620, (_1619 * float(_1583)))) + (_1602 - _311);
                _1633 = mad(float(_1594), _1621, mad(float(_1589), _1620, (_1619 * float(_1584)))) + (_1603 - _312);
                _1641 = _1631;
                _1642 = _1632;
                _1643 = _1633;
                _1644 = ((_359 - _1572) - _1631);
                _1645 = ((_360 - _1571) - _1632);
                _1646 = ((_361 - _1570) - _1633);
              } else {
                _1641 = _1494;
                _1642 = _1495;
                _1643 = _1496;
                _1644 = (_359 - _1564);
                _1645 = (_360 - _1565);
                _1646 = (_361 - _1566);
              }
              _1650 = (_1646 * _1412) + _1570;
              _1651 = (_1645 * _1412) + _1571;
              _1652 = (_1644 * _1412) + _1572;
              _1658 = sqrt(((_1651 * _1651) + (_1652 * _1652)) + (_1650 * _1650));
              if (!(_1658 == 0.0f)) {
                _1665 = (_1652 / _1658);
                _1666 = (_1651 / _1658);
                _1667 = (_1650 / _1658);
              } else {
                _1665 = _1652;
                _1666 = _1651;
                _1667 = _1650;
              }
              if (_188 && ((uint)_244 < (uint)3)) {
                _1760 = _1665;
                _1761 = _1666;
                _1762 = _1667;
                _1763 = (lerp(_359, _1494, _1412));  // [sem: blended]
                _1764 = (lerp(_360, _1495, _1412));  // [sem: blended]
                _1765 = (lerp(_361, _1496, _1412));  // [sem: blended]
              } else {
                if (_188 && ((uint)_1567 <= (uint)_243)) {
                  _1691 = ((_1494 - _359) + _1641);
                  _1692 = ((_1495 - _360) + _1642);
                  _1693 = ((_1496 - _361) + _1643);
                } else {
                  _1691 = _1641;
                  _1692 = _1642;
                  _1693 = _1643;
                }
                if (_190) {
                  _1735 = _1494 - _359;
                  _1736 = _1495 - _360;
                  _1737 = _1496 - _361;
                  _1743 = sqrt(((_1736 * _1736) + (_1735 * _1735)) + (_1737 * _1737));
                  if (!(_1743 == 0.0f)) {
                    _1750 = (_1735 / _1743);
                    _1751 = (_1736 / _1743);
                    _1752 = (_1737 / _1743);
                  } else {
                    _1750 = _1735;
                    _1751 = _1736;
                    _1752 = _1737;
                  }
                  _1760 = _1750;
                  _1761 = _1751;
                  _1762 = _1752;
                  _1763 = ((_1735 * _1412) + _359);  // [sem: blended]
                  _1764 = ((_1736 * _1412) + _360);  // [sem: blended]
                  _1765 = ((_1737 * _1412) + _361);  // [sem: blended]
                } else {
                  _1695 = _1412 * _1412;
                  _1696 = _1695 * _1412;
                  _1701 = ((1.0f - (_1412 * 3.0f)) + (_1695 * 3.0f)) - _1696;
                  _1704 = _1696 * 3.0f;
                  _1705 = (4.0f - (_1695 * 6.0f)) + _1704;
                  _1709 = (1.0f - _1704) + ((_1695 + _1412) * 3.0f);
                  _1760 = _1665;
                  _1761 = _1666;
                  _1762 = _1667;
                  _1763 = (((((_1494 * _1709) + (_1705 * _359)) + (_1564 * _1701)) + (_1691 * _1696)) * 0.16666666f);  // [sem: blended]
                  _1764 = (((((_1495 * _1709) + (_1705 * _360)) + (_1565 * _1701)) + (_1692 * _1696)) * 0.16666666f);  // [sem: blended]
                  _1765 = (((((_1496 * _1709) + (_1705 * _361)) + (_1566 * _1701)) + (_1693 * _1696)) * 0.16666666f);  // [sem: blended]
                }
              }
              _1771 = sqrt(((_1764 * _1764) + (_1763 * _1763)) + (_1765 * _1765));
              _1772 = _1763 / _1771;
              _1773 = _1764 / _1771;
              _1774 = _1765 / _1771;
              _1776 = __3__37__0__0__particleBuffer[_284]._elapsedTime;
              _1778 = __3__37__0__0__particleBuffer[_284]._initialScale_initialLifeTime.w;
              if (_188) {
                _1785 = (float)((uint)((uint)(_243)));
                _1788 = (float)((uint)((uint)((int)(_244) + (int)(-1))));
                _1790 = saturate((_1412 + _1785) / _1788);  // [sem: expr_sat]
                if (!((_186 & 32) == 0)) {
                  _1794 = select(_1405, _237, _284);
                  _1798 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._externalPositionInfo;
                  _1799 = (uint)((uint)(_1798)) >> 16;
                  _1802 = select((_1798 == -1), 2, (_1798 & 65535));
                  if (!((_142 & 131072) == 0)) {
                    _1808 = ((int)((uint)((uint)((int)max((uint)(_1802), (uint)(2)))) + (uint)(-2)));
                    _1809 = ((int)(_1799) + (int)(1));
                  } else {
                    _1808 = _1802;
                    _1809 = _1799;
                  }
                  _1820 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1785 / _1788) * ((float)((uint)((uint)((uint)(_1808)) + (uint)(-1)))))))) + (uint)((uint)(_1809))))].x;
                  _1821 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1785 / _1788) * ((float)((uint)((uint)((uint)(_1808)) + (uint)(-1)))))))) + (uint)((uint)(_1809))))].y;
                  _1822 = __3__37__0__0__externalPositionBuffer[((int)((uint)((uint)((int)(trunc(saturate(_1785 / _1788) * ((float)((uint)((uint)((uint)(_1808)) + (uint)(-1)))))))) + (uint)((uint)(_1809))))].z;
                  _1824 = __3__37__0__0__particleBuffer[_1794]._emitterRightWithScale.x;
                  _1825 = __3__37__0__0__particleBuffer[_1794]._emitterRightWithScale.y;
                  _1826 = __3__37__0__0__particleBuffer[_1794]._emitterRightWithScale.z;
                  _1827 = __3__37__0__0__particleBuffer[_1794]._emitterRightWithScale.w;
                  _1829 = __3__37__0__0__particleBuffer[_1794]._emitterUpWithScale.x;
                  _1830 = __3__37__0__0__particleBuffer[_1794]._emitterUpWithScale.y;
                  _1831 = __3__37__0__0__particleBuffer[_1794]._emitterUpWithScale.z;
                  _1832 = __3__37__0__0__particleBuffer[_1794]._emitterUpWithScale.w;
                  _1834 = __3__37__0__0__particleBuffer[_1794]._emitterFrontWithScale.x;
                  _1835 = __3__37__0__0__particleBuffer[_1794]._emitterFrontWithScale.y;
                  _1836 = __3__37__0__0__particleBuffer[_1794]._emitterFrontWithScale.z;
                  _1837 = __3__37__0__0__particleBuffer[_1794]._emitterFrontWithScale.w;
                  _1839 = __3__37__0__0__particleBuffer[_1794]._particleLocalPosition.x;
                  _1840 = __3__37__0__0__particleBuffer[_1794]._particleLocalPosition.y;
                  _1841 = __3__37__0__0__particleBuffer[_1794]._particleLocalPosition.z;
                  _1843 = __3__37__0__0__particleBuffer[_1794]._emitterWorldPosition.x;
                  _1844 = __3__37__0__0__particleBuffer[_1794]._emitterWorldPosition.y;
                  _1845 = __3__37__0__0__particleBuffer[_1794]._emitterWorldPosition.z;
                  _1858 = _1839 * float(_1827);
                  _1859 = _1840 * float(_1832);
                  _1860 = _1841 * float(_1837);
                  _1871 = (_1843 - _1820) + mad(float(_1834), _1860, mad(float(_1829), _1859, (_1858 * float(_1824))));
                  _1873 = mad(float(_1835), _1860, mad(float(_1830), _1859, (_1858 * float(_1825)))) + (_1844 - _1821);
                  _1875 = mad(float(_1836), _1860, mad(float(_1831), _1859, (_1858 * float(_1826)))) + (_1845 - _1822);
                  _1883 = sqrt(((_1873 * _1873) + (_1871 * _1871)) + (_1875 * _1875));
                  _1884 = _1790;
                } else {
                  _1883 = _1790;
                  _1884 = _1790;
                }
              } else {
                _1883 = _125;
                _1884 = _125;
              }
              if ((_278 != 0) && (_278 != 6)) {
                _1891 = (_1774 * _1761) - (_1773 * _1762);
                _1894 = (_1772 * _1762) - (_1774 * _1760);
                _1897 = (_1773 * _1760) - (_1772 * _1761);
                _1899 = rsqrt(dot(float3(_1891, _1894, _1897), float3(_1891, _1894, _1897)));  // [sem: invLength]
                _1900 = _1899 * _1891;
                _1901 = _1899 * _1894;
                _1902 = _1899 * _1897;
                _1905 = (_1901 * _1762) - (_1902 * _1761);
                _1908 = (_1902 * _1760) - (_1900 * _1762);
                _1911 = (_1900 * _1761) - (_1901 * _1760);
                _1913 = rsqrt(dot(float3(_1905, _1908, _1911), float3(_1905, _1908, _1911)));  // [sem: invLength]
                _2003 = _1900;
                _2004 = _1901;
                _2005 = _1902;
                _2006 = _1760;
                _2007 = _1761;
                _2008 = _1762;
                _2009 = (_1905 * _1913);
                _2010 = (_1908 * _1913);
                _2011 = (_1911 * _1913);
              } else {
                if (_188) {
                  if (_278 == 6) {
                    _1921 = -0.0f - _1762;
                    _1923 = rsqrt(dot(float3(_1921, 0.0f, _1760), float3(_1921, 0.0f, _1760)));  // [sem: invLength]
                    _1924 = _1923 * _1921;
                    _1925 = _1923 * _1760;
                    _1927 = rsqrt(dot(float3(_1924, 0.0f, _1925), float3(_1924, 0.0f, _1925)));  // [sem: invLength]
                    _1928 = _1927 * _1924;
                    _1929 = _1927 * _1925;
                    _1931 = -0.0f - (_1761 * _1929);
                    _1934 = (_1929 * _1760) - (_1928 * _1762);
                    _1935 = _1928 * _1761;
                    _1937 = rsqrt(dot(float3(_1931, _1934, _1935), float3(_1931, _1934, _1935)));  // [sem: invLength]
                    _2003 = _1924;
                    _2004 = 0.0f;
                    _2005 = _1925;
                    _2006 = _1760;
                    _2007 = _1761;
                    _2008 = _1762;
                    _2009 = (_1937 * _1931);
                    _2010 = (_1934 * _1937);
                    _2011 = (_1935 * _1937);
                  } else {
                    _1943 = rsqrt(dot(float3(_1441, _1442, _1443), float3(_1441, _1442, _1443)));  // [sem: invLength]
                    _1944 = _1943 * _1441;
                    _1945 = _1943 * _1442;
                    _1946 = _1943 * _1443;
                    _1949 = (_1945 * _1762) - (_1946 * _1761);
                    _1952 = (_1946 * _1760) - (_1944 * _1762);
                    _1955 = (_1944 * _1761) - (_1945 * _1760);
                    _1957 = rsqrt(dot(float3(_1949, _1952, _1955), float3(_1949, _1952, _1955)));  // [sem: invLength]
                    if (!(!(abs(dot(float3(_1944, _1945, _1946), float3(_1760, _1761, _1762))) >= 0.999f))) {
                      _1966 = rsqrt(dot(float3(_671, _672, _673), float3(_671, _672, _673)));  // [sem: invLength]
                      _1967 = _1966 * _671;
                      _1968 = _1966 * _672;
                      _1969 = _1966 * _673;
                      _1972 = (_1969 * _1761) - (_1968 * _1762);
                      _1975 = (_1967 * _1762) - (_1969 * _1760);
                      _1978 = (_1968 * _1760) - (_1967 * _1761);
                      _1980 = rsqrt(dot(float3(_1972, _1975, _1978), float3(_1972, _1975, _1978)));  // [sem: invLength]
                      _1985 = (_1972 * _1980);
                      _1986 = (_1975 * _1980);
                      _1987 = (_1978 * _1980);
                    } else {
                      _1985 = (_1949 * _1957);
                      _1986 = (_1952 * _1957);
                      _1987 = (_1955 * _1957);
                    }
                    _1990 = (_1987 * _1761) - (_1986 * _1762);
                    _1993 = (_1985 * _1762) - (_1987 * _1760);
                    _1996 = (_1986 * _1760) - (_1985 * _1761);
                    _1998 = rsqrt(dot(float3(_1990, _1993, _1996), float3(_1990, _1993, _1996)));  // [sem: invLength]
                    _2003 = (_1990 * _1998);
                    _2004 = (_1993 * _1998);
                    _2005 = (_1998 * _1996);
                    _2006 = _1760;
                    _2007 = _1761;
                    _2008 = _1762;
                    _2009 = _1985;
                    _2010 = _1986;
                    _2011 = _1987;
                  }
                } else {
                  _2003 = _1441;
                  _2004 = _1442;
                  _2005 = _1443;
                  _2006 = _671;
                  _2007 = _672;
                  _2008 = _673;
                  _2009 = _674;
                  _2010 = _675;
                  _2011 = _676;
                }
              }
              _2013 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._fixedParticleScaleRatio;
              _2019 = (_1438 * _471) * ((float(_2013) * (_1771 + -1.0f)) + 1.0f);
              _2114 = (_682 + (_1412 * ((_1776 / float(_1778)) - _682)));
              _2115 = _2003;
              _2116 = _2004;
              _2117 = _2005;
              _2118 = _1438;
              _2119 = _2006;
              _2120 = _2007;
              _2121 = _2008;
              _2122 = _384;  // [sem: blended]
              _2123 = _2009;
              _2124 = _2010;
              _2125 = _2011;
              _2126 = _1883;
              _2127 = _1884;
              _2128 = ((_2019 * _2003) + _1763);
              _2129 = ((_2019 * _2004) + _1764);
              _2130 = ((_2019 * _2005) + _1765);
              _2131 = _692;
            }
            __defer_667_2113 = true;
          } else {
            _2028 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._cameraDistanceMin;
            if (!(_2028 <= 0.0f)) {
              _2032 = _fadeoutDistance;
              if (!(((_186 & 16384) != 0) || (_2032 < 0.01f))) {
                _2044 = saturate((_688 - _2028) / max(0.001f, (_2028 * 2.0f)));  // [sem: expr_sat]
              } else {
                _2044 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _2044 = 1.0f;  // [sem: expr_sat]
            }
            _2052 = max(0.25f, exp2(log2(((_2044 * _2044) * 0.9f) + 0.1f) * 1.2f)) * _692;
            if (!(_688 <= _2028)) {
              _2056 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._pivotOffset.x;
              _2057 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._pivotOffset.y;
              _2058 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._pivotOffset.z;
              _2063 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._fixedParticleScaleRatio;
              _2067 = (float(_2063) * (_688 + -1.0f)) + 1.0f;
              // RenoDX: >>> [Patch: FineParticleFix] [Version: 2.04.08]
              // Description: Works out the sprite's on-screen width and height in render pixels from its size, its distance and the render height, and scales its two corner terms by what the fix returns (1 when the sprite is left alone). The pivot is not scaled, so a glint stays centred where the game centres the sprite. The boost is the value the game hands the pixel shader in TEXCOORD14.x. An emitter that feeds the volumetric fog (rendering flag 65536) is passed as not self-lit, which leaves it alone: its pixel shader adds to the fog for every pixel drawn.
              float _renodxDepth = dot(float3(_viewProjRelativeNoJitter[3].x, _viewProjRelativeNoJitter[3].y, _viewProjRelativeNoJitter[3].z), float3(_359, _360, _361)) + _viewProjRelativeNoJitter[3].w;
              float _renodxPixelsPerUnit = length(float3(_viewProjRelativeNoJitter[1].x, _viewProjRelativeNoJitter[1].y, _viewProjRelativeNoJitter[1].z)) * _bufferSizeAndInvSize.y * 0.5f / max(_renodxDepth, 1e-4f);
              float2 _renodxSize = float2(abs(_380) * length(float3(_668, _669, _670)), abs(_384) * length(float3(_671, _672, _673))) * abs(_2067) * _renodxPixelsPerUnit;
              float _renodxBoost = ((_186 & 65536) != 0) ? 0.0f : max(select((__3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveLightPreset < 0.0f), 1.0f, 0.0f), __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveAdaptationRatio);
              float2 _renodxScale = FineParticleEnlarge(_renodxSize, _renodxBoost, float2(_471, _472), __3__37__0__0__particleBuffer[_237]._particleID, __3__37__0__0__particleBuffer[_237]._elapsedTime, _renodxGlint);
              _2069 = ((_2056 + (_471 * _renodxScale.x)) * _380) * _2067;
              _2071 = ((_2057 + (_472 * _renodxScale.y)) * _384) * _2067;
              // RenoDX: <<< [Patch: FineParticleFix]
              _2073 = (((((((float)((uint16_t)(_45))) * 1.5259022e-05f) * (_62 - _58)) + _58) + _2058) * float(_366)) * _2067;
              _2083 = mad(_674, _2073, mad(_671, _2071, (_2069 * _668))) + _359;
              _2084 = mad(_675, _2073, mad(_672, _2071, (_2069 * _669))) + _360;
              _2085 = mad(_676, _2073, mad(_673, _2071, (_2069 * _670))) + _361;
              if (!((_186 & 4) == 0)) {
                _2089 = SV_VertexID & -2;
                if (_2089 == 2) {
                  _2094 = max(0.0f, (_384 - _380)) * 0.5f;
                  _2114 = _682;
                  _2115 = _668;
                  _2116 = _669;
                  _2117 = _670;
                  _2118 = _380;
                  _2119 = _671;
                  _2120 = _672;
                  _2121 = _673;
                  _2122 = _384;  // [sem: blended]
                  _2123 = _674;
                  _2124 = _675;
                  _2125 = _676;
                  _2126 = _125;
                  _2127 = _125;
                  _2128 = ((_2094 * _671) + _2083);
                  _2129 = ((_2094 * _672) + _2084);
                  _2130 = ((_2094 * _673) + _2085);
                  _2131 = _2052;
                } else {
                  if (_2089 == 4) {
                    _2106 = max(0.0f, (_384 - _380)) * 0.5f;
                    _2114 = _682;
                    _2115 = _668;
                    _2116 = _669;
                    _2117 = _670;
                    _2118 = _380;
                    _2119 = _671;
                    _2120 = _672;
                    _2121 = _673;
                    _2122 = _384;  // [sem: blended]
                    _2123 = _674;
                    _2124 = _675;
                    _2125 = _676;
                    _2126 = _125;
                    _2127 = _125;
                    _2128 = (_2083 - (_2106 * _671));
                    _2129 = (_2084 - (_2106 * _672));
                    _2130 = (_2085 - (_2106 * _673));
                    _2131 = _2052;
                  } else {
                    _2114 = _682;
                    _2115 = _668;
                    _2116 = _669;
                    _2117 = _670;
                    _2118 = _380;
                    _2119 = _671;
                    _2120 = _672;
                    _2121 = _673;
                    _2122 = _384;  // [sem: blended]
                    _2123 = _674;
                    _2124 = _675;
                    _2125 = _676;
                    _2126 = _125;
                    _2127 = _125;
                    _2128 = _2083;
                    _2129 = _2084;
                    _2130 = _2085;
                    _2131 = _2052;
                  }
                }
              } else {
                _2114 = _682;
                _2115 = _668;
                _2116 = _669;
                _2117 = _670;
                _2118 = _380;
                _2119 = _671;
                _2120 = _672;
                _2121 = _673;
                _2122 = _384;  // [sem: blended]
                _2123 = _674;
                _2124 = _675;
                _2125 = _676;
                _2126 = _125;
                _2127 = _125;
                _2128 = _2083;
                _2129 = _2084;
                _2130 = _2085;
                _2131 = _2052;
              }
              __defer_667_2113 = true;
            } else {
              _3211 = 0.0f;
              _3212 = 0.0f;
              _3213 = 0.0f;
              _3214 = 0.0f;
              _3215 = asfloat(0x7FC00000u);
              _3216 = asfloat(0x7FC00000u);
              _3217 = asfloat(0x7FC00000u);
              _3218 = asfloat(0x7FC00000u);
              _3219 = 0.0f;
              _3220 = 0.0f;
              _3221 = 0.0f;
              _3222 = 0.0f;
              _3223 = 0.0f;
              _3224 = 0.0f;
              _3225 = 0.0f;
              _3226 = 0.0f;
              _3227 = 0.0f;
              _3228 = 0.0f;
              _3229 = 0.0f;
              _3230 = 0.0f;
              _3231 = 0.0h;
              _3232 = 0.0h;
              _3233 = 0.0h;
              _3234 = 0.0h;
              _3235 = 0.0f;
              _3236 = 0.0f;
              _3237 = 0.0f;
              _3238 = 0.0f;
              _3239 = 0.0h;
              _3240 = 0.0h;
              _3241 = 0.0h;
              _3242 = 0.0h;
              _3243 = 0.0h;
              _3244 = 0.0h;
              _3245 = 0.0h;
              _3246 = 0.0h;
              _3247 = 0.0h;
              _3248 = 0.0h;
              _3249 = 0.0h;
              _3250 = 0.0h;
              _3251 = 0.0h;
              _3252 = 0.0h;
              _3253 = 0;
              _3254 = 0;
              _3255 = 0;
              _3256 = 0;
              _3257 = 0.0f;
              _3258 = 0.0f;
              _3259 = 0.0f;
              _3260 = 0.0f;
              _3261 = 0.0f;
              _3262 = 0.0f;
              _3263 = 0.0f;
              _3264 = 0.0f;
              _3265 = 0;
              _3266 = 0;
              _3267 = 0;
              _3268 = 0;
              _3269 = 0.0f;
              _3270 = 0.0f;
              _3271 = 0;
            }
          }
          if (__defer_667_2113) {
            _2132 = select((abs(_117 + -0.5f) < 0.25f), 1.0f, -1.0f);
            _2142 = half(mad(_2123, _96, mad(_2119, _87, (_2115 * _82))));
            _2143 = half(mad(_2124, _96, mad(_2120, _87, (_2116 * _82))));
            _2144 = half(mad(_2125, _96, mad(_2121, _87, (_2117 * _82))));
            _2154 = half(mad(_2123, _120, mad(_2119, _108, (_2115 * _102))));
            _2155 = half(mad(_2124, _120, mad(_2120, _108, (_2116 * _102))));
            _2156 = half(mad(_2125, _120, mad(_2121, _108, (_2117 * _102))));
            if (((_142 & 1) != 0) && ((_177 & 262144) != 0)) {
              _2183 = frac(_2114);
            } else {
              _2183 = _2114;
            }
            _2186 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_29]._effectOpacity;
            _2187 = saturate(_2186);  // [sem: _2186_sat]
            _2188 = ((((float)((uint)((uint)((uint)((uint)(_53)) >> 24)))) * 0.003921569f) * _2131) * _2187;
            _2190 = __3__37__0__0__particleBuffer[_237]._capturedSceneColor;
            _2193 = (float)((uint)((uint)(((uint)((uint)(_2190)) >> 16) & 255)));
            _2196 = (float)((uint)((uint)(((uint)((uint)(_2190)) >> 8) & 255)));
            _2198 = (float)((uint)((uint)(_2190 & 255)));
            _2229 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._textureSplineAllocIndex;
            _2231 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._baseColor.x;
            _2232 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._baseColor.y;
            _2233 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._baseColor.z;
            _2234 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._baseColor.w;
            _2236 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveColor.x;
            _2237 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveColor.y;
            _2238 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveColor.z;
            _2240 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveLightPreset;
            _2242 = _isPhotosensitiveMode_isAllolwBlood;
            _2245 = abs(_2240);
            if (!((_2242 & 2) == 0)) {
              _2252 = ((saturate(_2245 * 0.01f) * 49.0f) + 1.0f);
            } else {
              _2252 = _2245;
            }
            _2256 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._uvTilingAndOffset.x;
            _2257 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._uvTilingAndOffset.y;
            _2258 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._uvTilingAndOffset.z;
            _2259 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._uvTilingAndOffset.w;
            _2261 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._distortionUVTilingAndOffset.x;
            _2262 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._distortionUVTilingAndOffset.y;
            _2263 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._distortionUVTilingAndOffset.z;
            _2264 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._distortionUVTilingAndOffset.w;
            _2266 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._effectRandomSeed;
            _2268 = (uint)((uint)(_2266 ^ _159)) + (uint)(374761393);
            _2272 = (uint)((uint)((int)((int)((uint)((uint)(_2268)) << 17)) | (int)((uint)((uint)(_2268)) >> 15))) * (uint)(668265263);
            _2275 = (uint)((uint)(((uint)((uint)(_2272)) >> 15) ^ _2272)) * (uint)(-2048144777);
            _2278 = (uint)((uint)(((uint)((uint)(_2275)) >> 13) ^ _2275)) * (uint)(-1028477379);
            if (!((_142 & 524288) == 0)) {
              _2287 = (uint)((uint)((uint)((uint)(((uint)((uint)(_2278)) >> 16) ^ _2278)) + (uint)((uint)((uint)(_240)) * (uint)(-1640531535))) * (uint)(214013)) + (uint)(2531011);
              _2297 = (((float)((uint)((uint)((uint)((int)(((int)((uint)((uint)((uint)(_2287)) * (uint)(214013)) + (uint)(2531011))) & -65536) | (int)((uint)((uint)(_2287)) >> 16))) % (uint)(32767)))) * 3.051944e-05f);
            } else {
              _2297 = _2183;
            }
            _2299 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            _2301 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._splineIndex[0];
            _2302 = _2301 & 128;
            if (!(_2302 == 0)) {
              _2306 = _splinePresetTextureIndex;
              _2308 = _2306;
            } else {
              _2308 = _2229;
            }
            _2309 = _2301 & 127;
            if ((_2309 != 127) && (_2308 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2308 < (uint)65000), _2308, 0))) + (uint)(0))))].GetDimensions(_2322.x, _2322.y);
              _2331 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2308 < (uint)65000), _2308, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2297 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2309)) + (uint)((uint)(select((_2302 != 0), 0, _2299)))))) + 0.5f) / ((float)((uint)(_2322.y))))), 0.0f);
              _2337 = _2331.x;
              _2338 = _2331.y;
              _2339 = _2331.z;
              _2340 = _2331.w;
            } else {
              _2337 = 1.0f;
              _2338 = 1.0f;
              _2339 = 1.0f;
              _2340 = 1.0f;
            }
            _2351 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            _2353 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._splineIndex[2];
            _2354 = (uint)((uint)(_2353)) >> 8;
            _2355 = _2354 & 128;
            if (!(_2355 == 0)) {
              _2359 = _splinePresetTextureIndex;
              _2361 = _2359;
            } else {
              _2361 = _2229;
            }
            _2362 = _2354 & 127;
            if ((_2362 != 127) && (_2361 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2361 < (uint)65000), _2361, 0))) + (uint)(0))))].GetDimensions(_2375.x, _2375.y);
              _2384 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2361 < (uint)65000), _2361, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2297 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2362)) + (uint)((uint)(select((_2355 != 0), 0, _2351)))))) + 0.5f) / ((float)((uint)(_2375.y))))), 0.0f);
              _2389 = _2384.x;
              _2390 = _2384.y;
              _2391 = _2384.z;
            } else {
              _2389 = 1.0f;
              _2390 = 1.0f;
              _2391 = 1.0f;
            }
            _2395 = _2252 * _2187;
            _2397 = (_2395 * _2236) * max(0.0f, _2389);
            _2399 = (_2395 * _2237) * max(0.0f, _2390);
            _2401 = (_2395 * _2238) * max(0.0f, _2391);
            _2402 = max(0.0f, (max(0.0f, _2337) * _2231));
            _2403 = max(0.0f, (max(0.0f, _2338) * _2232));
            _2404 = max(0.0f, (max(0.0f, _2339) * _2233));
            _2407 = ((_142 & 4096) != 0);
            _2410 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            if (_2407) {
              _2414 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._emitterPlayTimeRatio;
              _2416 = _2414;
            } else {
              _2416 = _2183;
            }
            _2418 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._splineIndex[1];
            _2419 = _2418 & 128;
            if (!(_2419 == 0)) {
              _2423 = _splinePresetTextureIndex;
              _2425 = _2423;
            } else {
              _2425 = _2229;
            }
            _2426 = _2418 & 127;
            if ((_2426 != 127) && (_2425 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2425 < (uint)65000), _2425, 0))) + (uint)(0))))].GetDimensions(_2439.x, _2439.y);
              _2448 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2425 < (uint)65000), _2425, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2416 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2426)) + (uint)((uint)(select((_2419 != 0), 0, _2410)))))) + 0.5f) / ((float)((uint)(_2439.y))))), 0.0f);
              _2454 = _2448.x;
              _2455 = _2448.y;
              _2456 = _2448.z;
              _2457 = _2448.w;
            } else {
              _2454 = 1.0f;
              _2455 = 1.0f;
              _2456 = 1.0f;
              _2457 = 1.0f;
            }
            _2464 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            if (_2407) {
              _2468 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._emitterPlayTimeRatio;
              _2470 = _2468;
            } else {
              _2470 = _2183;
            }
            _2472 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._splineIndex[1];
            _2473 = (uint)((uint)(_2472)) >> 8;
            _2474 = _2473 & 128;
            if (!(_2474 == 0)) {
              _2478 = _splinePresetTextureIndex;
              _2480 = _2478;
            } else {
              _2480 = _2229;
            }
            _2481 = _2473 & 127;
            if ((_2481 != 127) && (_2480 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2480 < (uint)65000), _2480, 0))) + (uint)(0))))].GetDimensions(_2494.x, _2494.y);
              _2503 = __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2480 < (uint)65000), _2480, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2470 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2481)) + (uint)((uint)(select((_2474 != 0), 0, _2464)))))) + 0.5f) / ((float)((uint)(_2494.y))))), 0.0f);
              _2509 = _2503.x;
              _2510 = _2503.y;
              _2511 = _2503.z;
              _2512 = _2503.w;
            } else {
              _2509 = 1.0f;
              _2510 = 1.0f;
              _2511 = 1.0f;
              _2512 = 1.0f;
            }
            _2519 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_29]._renderCBVIndex;
            if (_175 == -1) {
              _2530 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_31]._transform_spawnRatio)[0].w;
              _2531 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_31]._transform_spawnRatio)[1].w;
              _2532 = float4x4(__3__37__0__0__worldPositionSpawnBuffer[_31]._transform_spawnRatio)[2].w;
              _2534 = _2530;
              _2535 = _2531;
              _2536 = _2532;
            } else {
              _2524 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_175]._transformSplitScale)[0].w;
              _2525 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_175]._transformSplitScale)[1].w;
              _2526 = float4x4(__3__37__0__0__privateEmitterTransformHolder[_175]._transformSplitScale)[2].w;
              _2534 = _2524;
              _2535 = _2525;
              _2536 = _2526;
            }
            _2539 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveLightPreset;
            _2541 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            _2542 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2549 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2542 < (uint)170000), _2542, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags;
            _2550 = WaveReadLaneFirst(_2549);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2551 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2558 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2551 < (uint)170000), _2551, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._materialFlags2;
            _2559 = WaveReadLaneFirst(_2558);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2560 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2567 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2560 < (uint)170000), _2560, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fresnelAlphaSpline;
            _2568 = WaveReadLaneFirst(_2567);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2569 = _2568 & 128;
            if (!(_2569 == 0)) {
              _2573 = _splinePresetTextureIndex;
              _2575 = _2573;
            } else {
              _2575 = _2229;
            }
            _2576 = _2568 & 127;
            if ((_2576 != 127) && (_2575 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2575 < (uint)65000), _2575, 0))) + (uint)(0))))].GetDimensions(_2589.x, _2589.y);
              _2601 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2575 < (uint)65000), _2575, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2183 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2576)) + (uint)((uint)(select((_2569 != 0), 0, _2541)))))) + 0.5f) / ((float)((uint)(_2589.y))))), 0.0f))).x);
            } else {
              _2601 = 1.0f;
            }
            _2602 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2609 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2602 < (uint)170000), _2602, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._alphaTestSpline;
            _2610 = WaveReadLaneFirst(_2609);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2611 = _2610 & 128;
            if (!(_2611 == 0)) {
              _2615 = _splinePresetTextureIndex;
              _2617 = _2615;
            } else {
              _2617 = _2229;
            }
            _2618 = _2610 & 127;
            if ((_2618 != 127) && (_2617 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2617 < (uint)65000), _2617, 0))) + (uint)(0))))].GetDimensions(_2631.x, _2631.y);
              _2643 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2617 < (uint)65000), _2617, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2183 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2618)) + (uint)((uint)(select((_2611 != 0), 0, _2541)))))) + 0.5f) / ((float)((uint)(_2631.y))))), 0.0f))).x);
            } else {
              _2643 = 1.0f;
            }
            _2644 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2651 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2644 < (uint)170000), _2644, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._sceneDistortionIntensitySpline;
            _2652 = WaveReadLaneFirst(_2651);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2653 = _2652 & 128;
            if (!(_2653 == 0)) {
              _2657 = _splinePresetTextureIndex;
              _2659 = _2657;
            } else {
              _2659 = _2229;
            }
            _2660 = _2652 & 127;
            if ((_2660 != 127) && (_2659 != -1)) {
              __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2659 < (uint)65000), _2659, 0))) + (uint)(0))))].GetDimensions(_2673.x, _2673.y);
              _2685 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2659 < (uint)65000), _2659, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2183 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2660)) + (uint)((uint)(select((_2653 != 0), 0, _2541)))))) + 0.5f) / ((float)((uint)(_2673.y))))), 0.0f))).x);
            } else {
              _2685 = 1.0f;
            }
            _2686 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2693 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2686 < (uint)170000), _2686, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._sceneDistortionIntensity;
            _2694 = WaveReadLaneFirst(_2693);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2695 = _2694 * _2685;
            _2696 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2703 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2696 < (uint)170000), _2696, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._selfDistortionIntensity;
            _2704 = WaveReadLaneFirst(_2703);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2706 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2713 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2706 < (uint)170000), _2706, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._alphaTest;
            _2714 = WaveReadLaneFirst(_2713);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2715 = _2714 * _2643;
            _2716 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _2723 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2716 < (uint)170000), _2716, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fresnelAlpha;
            _2724 = WaveReadLaneFirst(_2723);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            _2726 = select(((_2193 * 0.003921569f) < 0.04045f), (_2193 * 0.000303527f), exp2(log2((_2193 * 0.003717127f) + 0.052132703f) * 2.4f)) * _136;
            _2727 = select(((_2196 * 0.003921569f) < 0.04045f), (_2196 * 0.000303527f), exp2(log2((_2196 * 0.003717127f) + 0.052132703f) * 2.4f)) * _137;
            _2728 = select(((_2198 * 0.003921569f) < 0.04045f), (_2198 * 0.000303527f), exp2(log2((_2198 * 0.003717127f) + 0.052132703f) * 2.4f)) * _138;
            if (!((_2559 & 2) == 0)) {
              _2732 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2739 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2732 < (uint)170000), _2732, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetColorLerpRatio;
              _2740 = WaveReadLaneFirst(_2739);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2741 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2748 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2741 < (uint)170000), _2741, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetEmissiveColor;
              _2749 = WaveReadLaneFirst(_2748);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2758 = _2539 * 0.003921569f;
              _2762 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2769 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2762 < (uint)170000), _2762, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._targetBaseColor;
              _2770 = WaveReadLaneFirst(_2769);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2803 = select((_2402 <= 0.0031308f), (_2402 * 12.92f), (((pow(_2402, 0.41666666f)) * 1.055f) + -0.055f));
              _2804 = select((_2403 <= 0.0031308f), (_2403 * 12.92f), (((pow(_2403, 0.41666666f)) * 1.055f) + -0.055f));
              _2805 = select((_2404 <= 0.0031308f), (_2404 * 12.92f), (((pow(_2404, 0.41666666f)) * 1.055f) + -0.055f));
              _2812 = (((((float)((uint)((uint)(((uint)((uint)(_2770)) >> 16) & 255)))) * 0.003921569f) - _2803) * _2740) + _2803;
              _2813 = (((((float)((uint)((uint)(((uint)((uint)(_2770)) >> 8) & 255)))) * 0.003921569f) - _2804) * _2740) + _2804;
              _2814 = (((((float)((uint)((uint)(_2770 & 255)))) * 0.003921569f) - _2805) * _2740) + _2805;
              _2849 = select((_2812 < 0.04045f), (_2812 * 0.07739938f), exp2(log2((_2812 + 0.055f) * 0.94786733f) * 2.4f));
              _2850 = select((_2813 < 0.04045f), (_2813 * 0.07739938f), exp2(log2((_2813 + 0.055f) * 0.94786733f) * 2.4f));
              _2851 = select((_2814 < 0.04045f), (_2814 * 0.07739938f), exp2(log2((_2814 + 0.055f) * 0.94786733f) * 2.4f));
              _2852 = ((((((float)((uint)((uint)(((uint)((uint)(_2749)) >> 16) & 255)))) * _2758) - _2397) * _2740) + _2397);
              _2853 = ((((((float)((uint)((uint)(((uint)((uint)(_2749)) >> 8) & 255)))) * _2758) - _2399) * _2740) + _2399);
              _2854 = ((((((float)((uint)((uint)(_2749 & 255)))) * _2758) - _2401) * _2740) + _2401);
            } else {
              _2849 = _2402;
              _2850 = _2403;
              _2851 = _2404;
              _2852 = _2397;
              _2853 = _2399;
              _2854 = _2401;
            }
            _2860 = ((_2188 * 0.003921569f) * ((float)((uint)((uint)((uint)((uint)(_2190)) >> 24))))) * max(0.0f, (max(0.0f, _2340) * _2234));
            _2862 = (_2726 * _2188) * _2852;
            _2864 = (_2727 * _2188) * _2853;
            _2866 = (_2728 * _2188) * _2854;
            if (!((_2559 & 1) == 0)) {
              _2870 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2877 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2870 < (uint)170000), _2870, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._emissiveIntensityExponent;
              _2878 = WaveReadLaneFirst(_2877);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2881 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2888 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2881 < (uint)170000), _2881, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fadeRatioScale;
              _2889 = WaveReadLaneFirst(_2888);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2890 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2897 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2890 < (uint)170000), _2890, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._fadeRatioScaleSpline;
              _2898 = WaveReadLaneFirst(_2897);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2899 = _2898 & 128;
              if (!(_2899 == 0)) {
                _2903 = _splinePresetTextureIndex;
                _2905 = _2903;
              } else {
                _2905 = _2229;
              }
              _2906 = _2898 & 127;
              if ((_2906 != 127) && (_2905 != -1)) {
                __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2905 < (uint)65000), _2905, 0))) + (uint)(0))))].GetDimensions(_2919.x, _2919.y);
                _2931 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_2905 < (uint)65000), _2905, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_164 * 1.5139809e-05f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_2906)) + (uint)((uint)(select((_2899 != 0), 0, _2541)))))) + 0.5f) / ((float)((uint)(_2919.y))))), 0.0f))).x);
              } else {
                _2931 = 1.0f;
              }
              _2933 = saturate(_2931 * _2889);  // [sem: expr_sat]
              _2934 = 1.0f - _2933;
              if (_2933 < 0.99f) {
                _2943 = exp2(log2(_2934) * select(((_2550 & 262144) != 0), _2878, 1.0f));
              } else {
                _2943 = 0.0f;
              }
              _2949 = (_2934 * _2695);
              _2950 = (_2934 * _2860);
              _2951 = (_2943 * _2862);
              _2952 = (_2943 * _2864);
              _2953 = (_2943 * _2866);
            } else {
              _2949 = _2695;
              _2950 = _2860;
              _2951 = _2862;
              _2952 = _2864;
              _2953 = _2866;
            }
            _2959 = ((_2550 & 4) != 0);
            if (!((_2550 & 8388608) == 0)) {
              _2968 = _viewPos.x;
              _2969 = _viewPos.y;
              _2970 = _viewPos.z;
              _2971 = _2968 - _2534;
              _2972 = _2969 - _2535;
              _2973 = _2970 - _2536;
              _2979 = sqrt(((_2971 * _2971) + (_2972 * _2972)) + (_2973 * _2973));
              if (!(_2979 == 0.0f)) {
                _2986 = (_2971 / _2979);
                _2987 = (_2972 / _2979);
                _2988 = (_2973 / _2979);
              } else {
                _2986 = _2971;
                _2987 = _2972;
                _2988 = _2973;
              }
              _2989 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _2996 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2989 < (uint)170000), _2989, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._offsetDirScale;
              _2997 = WaveReadLaneFirst(_2996);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _2998 = WaveReadLaneFirst(_2519);
              // [sem: bindlessParameters_EffectUberStandard_load]
              _3005 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_2998 < (uint)170000), _2998, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._offsetDirScaleSpline;
              _3006 = WaveReadLaneFirst(_3005);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
              _3007 = _3006 & 128;
              if (!(_3007 == 0)) {
                _3011 = _splinePresetTextureIndex;
                _3013 = _3011;
              } else {
                _3013 = _2229;
              }
              _3014 = _3006 & 127;
              if ((_3014 != 127) && (_3013 != -1)) {
                __0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_3013 < (uint)65000), _3013, 0))) + (uint)(0))))].GetDimensions(_3027.x, _3027.y);
                _3039 = (((float4)(__0__7__0__0__g_bindlessTextures[NonUniformResourceIndex(((int)((uint)((uint)(select(((uint)_3013 < (uint)65000), _3013, 0))) + (uint)(0))))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2183 * 0.9921875f) + 0.00390625f), ((((float)((uint)((uint)((uint)(_3014)) + (uint)((uint)(select((_3007 != 0), 0, _2541)))))) + 0.5f) / ((float)((uint)(_3027.y))))), 0.0f))).x);
              } else {
                _3039 = 1.0f;
              }
              _3040 = _3039 * _2997;
              _3048 = ((_3040 * _2986) + _2128);
              _3049 = ((_3040 * _2987) + _2129);
              _3050 = ((_3040 * _2988) + _2130);
            } else {
              _3048 = _2128;
              _3049 = _2129;
              _3050 = _2130;
            }
            _3051 = WaveReadLaneFirst(_2519);
            // [sem: bindlessParameters_EffectUberStandard_load]
            _3058 = BindlessParameters_EffectUberStandard[((int)((uint)((uint)(select(((uint)_3051 < (uint)170000), _3051, 0))) + (uint)(0)))].BindlessParameters_EffectUberStandard._depthOffset;
            _3059 = WaveReadLaneFirst(_3058);  // [sem: bindlessParameters_EffectUberStandard_load_derived]
            if (_3059 > 0.0f) {
              _3069 = min(1.5f, max(0.001f, sqrt((_2122 * _2122) + (_2118 * _2118))));
            } else {
              _3069 = 0.0f;
            }
            _3075 = _viewProjRelativeNoJitter[0].x;
            _3076 = _viewProjRelativeNoJitter[1].x;
            _3077 = _viewProjRelativeNoJitter[2].x;
            _3078 = _viewProjRelativeNoJitter[3].x;
            _3080 = _viewProjRelativeNoJitter[0].y;
            _3081 = _viewProjRelativeNoJitter[1].y;
            _3082 = _viewProjRelativeNoJitter[2].y;
            _3083 = _viewProjRelativeNoJitter[3].y;
            _3085 = _viewProjRelativeNoJitter[0].z;
            _3086 = _viewProjRelativeNoJitter[1].z;
            _3087 = _viewProjRelativeNoJitter[2].z;
            _3088 = _viewProjRelativeNoJitter[3].z;
            _3090 = _viewProjRelativeNoJitter[0].w;
            _3091 = _viewProjRelativeNoJitter[1].w;
            _3092 = _viewProjRelativeNoJitter[2].w;
            _3093 = _viewProjRelativeNoJitter[3].w;
            _3112 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._emissiveAdaptationRatio;
            _3117 = __3__37__0__0__gpuEmitterVariablesBuffer[_29]._elapsedTime;
            _3119 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._curveBeginOffset;
            _3123 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._sequenceInfo;
            _3126 = (int)max((uint)(1), (uint)((((uint)((uint)(_3123)) >> 16) & 255)));
            _3129 = (int)max((uint)(1), (uint)((((uint)((uint)(_3123)) >> 8) & 255)));
            _3132 = __3__37__0__0__particleBuffer[_237]._sequenceCoordinate;
            _3135 = 1.0f / ((float)((uint)((uint)(_3126))));
            _3136 = 1.0f / ((float)((uint)((uint)(_3129))));
            _3152 = (_2454 * _2256) * _3135;
            _3153 = (_2455 * _2257) * _3136;
            if (_252) {
              _3164 = (_3135 * _467);
              _3165 = (_3136 * _468);
              _3166 = (_3152 * _469);
              _3167 = (_3153 * _470);
              _3168 = ((_469 * _124) + _467);
              _3169 = ((_2127 * _470) + _468);
            } else {
              _3164 = 0.0f;
              _3165 = 0.0f;
              _3166 = _3152;
              _3167 = _3153;
              _3168 = _124;
              _3169 = _2127;
            }
            _3180 = (_3166 * ((_2456 * _2258) + _124)) + _3164;
            _3181 = (_3167 * ((_2457 * _2259) + _2126)) + _3165;
            _3189 = __3__37__0__0__particleBuffer[_237]._particleState_sequenceBlendFactor;
            _3194 = __3__37__0__0__gpuEmitterRenderConstantsBuffer[_29]._textureDefaultSelfDistortionAllocIndex;
            _3196 = __3__37__0__0__gpuEmitterConstantsBuffer[_29]._geometryType;
            _3200 = __3__37__0__0__gpuEmitterRenderVariablesBuffer[_29]._particleRenderCategory;
            _3211 = (_3180 + (((float)((uint)((uint)(((uint)((uint)(_3132)) >> 18) & 63)))) * _3135));
            _3212 = (_3181 + (((float)((uint)((uint)(((uint)((uint)(_3132)) >> 12) & 63)))) * _3136));
            _3213 = (_3180 + (((float)((uint)((uint)(((uint)((uint)(_3132)) >> 6) & 63)))) * _3135));
            _3214 = (_3181 + (((float)((uint)((uint)(_3132 & 63)))) * _3136));
            _3215 = (mad(_3085, _3050, mad(_3080, _3049, (_3075 * _3048))) + _3090);
            _3216 = (mad(_3086, _3050, mad(_3081, _3049, (_3076 * _3048))) + _3091);
            _3217 = (mad(_3087, _3050, mad(_3082, _3049, (_3077 * _3048))) + _3092);
            _3218 = (mad(_3088, _3050, mad(_3083, _3049, (_3078 * _3048))) + _3093);
            _3219 = _3168;
            _3220 = _3169;
            _3221 = f16tof32(((uint)(_3189 & 65535)));
            _3222 = select(((_2559 & 32) != 0), (_2715 + _165), _2715);
            _3223 = select(_2959, (_2849 * _2726), 0.0f);
            _3224 = select(_2959, (_2850 * _2727), 0.0f);
            _3225 = select(_2959, (_2851 * _2728), 0.0f);
            _3226 = select(_2959, _2950, 0.0f);
            _3227 = _3048;
            _3228 = _3049;
            _3229 = _3050;
            _3230 = (_2724 * _2601);
            _3231 = (half)(half((_2509 * _2261) * ((_2511 * _2263) + _124)));
            _3232 = (half)(half((_2510 * _2262) * ((_2512 * _2264) + _2126)));
            _3233 = (half)(half(_2949));
            _3234 = (half)(half(_2704 * _2685));
            _3235 = _2951;
            _3236 = _2952;
            _3237 = _2953;
            _3238 = max(_2951, max(_2952, _2953));
            _3239 = _2142;
            _3240 = _2143;
            _3241 = _2144;
            _3242 = 1.0h;
            _3243 = _2154;
            _3244 = _2155;
            _3245 = _2156;
            _3246 = (half)(half(float(((half)(_2156 * _2143)) - ((half)(_2155 * _2144))) * _2132));
            _3247 = (half)(half(float(((half)(_2154 * _2144)) - ((half)(_2156 * _2142))) * _2132));
            _3248 = (half)(half(float(((half)(_2155 * _2142)) - ((half)(_2154 * _2143))) * _2132));
            _3249 = (half)(half(_136));
            _3250 = (half)(half(_137));
            _3251 = (half)(half(_138));
            _3252 = (half)(half(_2188));
            _3253 = _2519;
            _3254 = _186;
            _3255 = _3126;
            _3256 = _3129;
            _3257 = max(select((_2240 < 0.0f), 1.0f, 0.0f), _3112);
            _3258 = ((float)((uint)((uint)(_159))));
            _3259 = _3117;
            _3260 = ((float)((uint)((uint)(_3119))));
            _3261 = select((_278 == 1), 1.0f, 0.0f);
            _3262 = _165;
            _3263 = _2183;
            _3264 = ((float)((uint)((uint)(_2229))));
            _3265 = _3194;
            _3266 = ((int)(_3200 & 65535) | (int)((int)((uint)((uint)(_3196)) << 16)));
            _3267 = _240;
            _3268 = _29;
            _3269 = 1.0f;
            _3270 = _3069;
            _3271 = select(((_186 & 1024) != 0), 5, 0);
          }
        } else {
          _3211 = 0.0f;
          _3212 = 0.0f;
          _3213 = 0.0f;
          _3214 = 0.0f;
          _3215 = asfloat(0x7FC00000u);
          _3216 = asfloat(0x7FC00000u);
          _3217 = asfloat(0x7FC00000u);
          _3218 = asfloat(0x7FC00000u);
          _3219 = 0.0f;
          _3220 = 0.0f;
          _3221 = 0.0f;
          _3222 = 0.0f;
          _3223 = 0.0f;
          _3224 = 0.0f;
          _3225 = 0.0f;
          _3226 = 0.0f;
          _3227 = 0.0f;
          _3228 = 0.0f;
          _3229 = 0.0f;
          _3230 = 0.0f;
          _3231 = 0.0h;
          _3232 = 0.0h;
          _3233 = 0.0h;
          _3234 = 0.0h;
          _3235 = 0.0f;
          _3236 = 0.0f;
          _3237 = 0.0f;
          _3238 = 0.0f;
          _3239 = 0.0h;
          _3240 = 0.0h;
          _3241 = 0.0h;
          _3242 = 0.0h;
          _3243 = 0.0h;
          _3244 = 0.0h;
          _3245 = 0.0h;
          _3246 = 0.0h;
          _3247 = 0.0h;
          _3248 = 0.0h;
          _3249 = 0.0h;
          _3250 = 0.0h;
          _3251 = 0.0h;
          _3252 = 0.0h;
          _3253 = 0;
          _3254 = 0;
          _3255 = 0;
          _3256 = 0;
          _3257 = 0.0f;
          _3258 = 0.0f;
          _3259 = 0.0f;
          _3260 = 0.0f;
          _3261 = 0.0f;
          _3262 = 0.0f;
          _3263 = 0.0f;
          _3264 = 0.0f;
          _3265 = 0;
          _3266 = 0;
          _3267 = 0;
          _3268 = 0;
          _3269 = 0.0f;
          _3270 = 0.0f;
          _3271 = 0;
        }
      } else {
        _3211 = 0.0f;
        _3212 = 0.0f;
        _3213 = 0.0f;
        _3214 = 0.0f;
        _3215 = asfloat(0x7FC00000u);
        _3216 = asfloat(0x7FC00000u);
        _3217 = asfloat(0x7FC00000u);
        _3218 = asfloat(0x7FC00000u);
        _3219 = 0.0f;
        _3220 = 0.0f;
        _3221 = 0.0f;
        _3222 = 0.0f;
        _3223 = 0.0f;
        _3224 = 0.0f;
        _3225 = 0.0f;
        _3226 = 0.0f;
        _3227 = 0.0f;
        _3228 = 0.0f;
        _3229 = 0.0f;
        _3230 = 0.0f;
        _3231 = 0.0h;
        _3232 = 0.0h;
        _3233 = 0.0h;
        _3234 = 0.0h;
        _3235 = 0.0f;
        _3236 = 0.0f;
        _3237 = 0.0f;
        _3238 = 0.0f;
        _3239 = 0.0h;
        _3240 = 0.0h;
        _3241 = 0.0h;
        _3242 = 0.0h;
        _3243 = 0.0h;
        _3244 = 0.0h;
        _3245 = 0.0h;
        _3246 = 0.0h;
        _3247 = 0.0h;
        _3248 = 0.0h;
        _3249 = 0.0h;
        _3250 = 0.0h;
        _3251 = 0.0h;
        _3252 = 0.0h;
        _3253 = 0;
        _3254 = 0;
        _3255 = 0;
        _3256 = 0;
        _3257 = 0.0f;
        _3258 = 0.0f;
        _3259 = 0.0f;
        _3260 = 0.0f;
        _3261 = 0.0f;
        _3262 = 0.0f;
        _3263 = 0.0f;
        _3264 = 0.0f;
        _3265 = 0;
        _3266 = 0;
        _3267 = 0;
        _3268 = 0;
        _3269 = 0.0f;
        _3270 = 0.0f;
        _3271 = 0;
      }
    } else {
      _3211 = 0.0f;
      _3212 = 0.0f;
      _3213 = 0.0f;
      _3214 = 0.0f;
      _3215 = asfloat(0x7FC00000u);
      _3216 = asfloat(0x7FC00000u);
      _3217 = asfloat(0x7FC00000u);
      _3218 = asfloat(0x7FC00000u);
      _3219 = 0.0f;
      _3220 = 0.0f;
      _3221 = 0.0f;
      _3222 = 0.0f;
      _3223 = 0.0f;
      _3224 = 0.0f;
      _3225 = 0.0f;
      _3226 = 0.0f;
      _3227 = 0.0f;
      _3228 = 0.0f;
      _3229 = 0.0f;
      _3230 = 0.0f;
      _3231 = 0.0h;
      _3232 = 0.0h;
      _3233 = 0.0h;
      _3234 = 0.0h;
      _3235 = 0.0f;
      _3236 = 0.0f;
      _3237 = 0.0f;
      _3238 = 0.0f;
      _3239 = 0.0h;
      _3240 = 0.0h;
      _3241 = 0.0h;
      _3242 = 0.0h;
      _3243 = 0.0h;
      _3244 = 0.0h;
      _3245 = 0.0h;
      _3246 = 0.0h;
      _3247 = 0.0h;
      _3248 = 0.0h;
      _3249 = 0.0h;
      _3250 = 0.0h;
      _3251 = 0.0h;
      _3252 = 0.0h;
      _3253 = 0;
      _3254 = 0;
      _3255 = 0;
      _3256 = 0;
      _3257 = 0.0f;
      _3258 = 0.0f;
      _3259 = 0.0f;
      _3260 = 0.0f;
      _3261 = 0.0f;
      _3262 = 0.0f;
      _3263 = 0.0f;
      _3264 = 0.0f;
      _3265 = 0;
      _3266 = 0;
      _3267 = 0;
      _3268 = 0;
      _3269 = 0.0f;
      _3270 = 0.0f;
      _3271 = 0;
    }
  } else {
    _3211 = 0.0f;
    _3212 = 0.0f;
    _3213 = 0.0f;
    _3214 = 0.0f;
    _3215 = asfloat(0x7FC00000u);
    _3216 = asfloat(0x7FC00000u);
    _3217 = asfloat(0x7FC00000u);
    _3218 = asfloat(0x7FC00000u);
    _3219 = 0.0f;
    _3220 = 0.0f;
    _3221 = 0.0f;
    _3222 = 0.0f;
    _3223 = 0.0f;
    _3224 = 0.0f;
    _3225 = 0.0f;
    _3226 = 0.0f;
    _3227 = 0.0f;
    _3228 = 0.0f;
    _3229 = 0.0f;
    _3230 = 0.0f;
    _3231 = 0.0h;
    _3232 = 0.0h;
    _3233 = 0.0h;
    _3234 = 0.0h;
    _3235 = 0.0f;
    _3236 = 0.0f;
    _3237 = 0.0f;
    _3238 = 0.0f;
    _3239 = 0.0h;
    _3240 = 0.0h;
    _3241 = 0.0h;
    _3242 = 0.0h;
    _3243 = 0.0h;
    _3244 = 0.0h;
    _3245 = 0.0h;
    _3246 = 0.0h;
    _3247 = 0.0h;
    _3248 = 0.0h;
    _3249 = 0.0h;
    _3250 = 0.0h;
    _3251 = 0.0h;
    _3252 = 0.0h;
    _3253 = 0;
    _3254 = 0;
    _3255 = 0;
    _3256 = 0;
    _3257 = 0.0f;
    _3258 = 0.0f;
    _3259 = 0.0f;
    _3260 = 0.0f;
    _3261 = 0.0f;
    _3262 = 0.0f;
    _3263 = 0.0f;
    _3264 = 0.0f;
    _3265 = 0;
    _3266 = 0;
    _3267 = 0;
    _3268 = 0;
    _3269 = 0.0f;
    _3270 = 0.0f;
    _3271 = 0;
  }
  SV_Position.x = _3215;
  SV_Position.y = _3216;
  SV_Position.z = _3217;
  SV_Position.w = _3218;
  TEXCOORD_1.x = _3211;
  TEXCOORD_1.y = _3212;
  TEXCOORD_1.z = _3213;
  TEXCOORD_1.w = _3214;
  TEXCOORD_2.x = _3219;
  TEXCOORD_2.y = _3220;
  TEXCOORD_2.z = _3221;
  TEXCOORD_2.w = _3222;
  TEXCOORD_3.x = _3223;
  TEXCOORD_3.y = _3224;
  TEXCOORD_3.z = _3225;
  TEXCOORD_3.w = _3226;
  TEXCOORD_4.x = _3227;
  TEXCOORD_4.y = _3228;
  TEXCOORD_4.z = _3229;
  TEXCOORD_4.w = _3230;
  TEXCOORD_5.x = _3231;
  TEXCOORD_5.y = _3232;
  TEXCOORD_5.z = _3233;
  TEXCOORD_5.w = _3234;
  TEXCOORD_6.x = _3235;
  TEXCOORD_6.y = _3236;
  TEXCOORD_6.z = _3237;
  TEXCOORD_6.w = _3238;
  TEXCOORD_9.x = _3239;
  TEXCOORD_9.y = _3240;
  TEXCOORD_9.z = _3241;
  TEXCOORD_9.w = _3242;
  TEXCOORD_10.x = _3243;
  TEXCOORD_10.y = _3244;
  TEXCOORD_10.z = _3245;
  TEXCOORD_10.w = _3242;
  TEXCOORD_11.x = _3246;
  TEXCOORD_11.y = _3247;
  TEXCOORD_11.z = _3248;
  TEXCOORD_11.w = _3242;
  TEXCOORD_12.x = _3249;
  TEXCOORD_12.y = _3250;
  TEXCOORD_12.z = _3251;
  TEXCOORD_12.w = _3252;
  TEXCOORD_13.x = (uint)(_3253);
  TEXCOORD_13.y = (uint)(_3254);
  TEXCOORD_13.z = (uint)(_3255);
  TEXCOORD_13.w = (uint)(_3256);
  TEXCOORD_14.x = _3257;
  TEXCOORD_14.y = _3258;
  TEXCOORD_14.z = _3259;
  TEXCOORD_14.w = _3260;
  TEXCOORD_15.x = _3261;
  TEXCOORD_15.y = _3262;
  TEXCOORD_15.z = _3263;
  TEXCOORD_15.w = _3264;
  TEXCOORD_23.x = (uint)(_3265);
  TEXCOORD_23.y = (uint)(_3266);
  TEXCOORD_23.z = (uint)(_3267);
  TEXCOORD_23.w = (uint)(_3268);
  TEXCOORD_25.x = _3269;
  TEXCOORD_25.y = _3269;
  TEXCOORD_25.z = _3269;
  TEXCOORD_25.w = _3270;
  SV_ShadingRate = (uint)(_3271);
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
