Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlend : register(t7, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlendQuarter : register(t8, space36);

RWByteAddressBuffer __3__39__0__1__gpuEffectIndirectCommandCountersUAV : register(u0, space39);

RWTexture2D<uint> __3__38__0__1__g_effectTileDataUAV : register(u1, space38);

RWTexture2D<uint> __3__38__0__1__g_effectTileCoordsUAV : register(u2, space38);

cbuffer __3__1__0__0__EffectOffScreenParticleConstants : register(b0, space1) {
  int2 _effectTileDataSize : packoffset(c000.x);
  float2 _effectTileDataSizeInv : packoffset(c000.z);
  int2 _renderTargetSize : packoffset(c001.x);
  float2 _renderTargetSizeInv : packoffset(c001.z);
  int2 _inputTextureSizeForTileData : packoffset(c002.x);
  int _isRenderedOffscreenParticlesHalf : packoffset(c002.z);
  int _isRenderedOffscreenParticlesQuarter : packoffset(c002.w);
  float _compositeAlphaRangeMax : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _12;
  int _70;
  int _86;
  int _15;
  uint _24;
  uint _25;
  int _27;
  int _29;
  float4 _47;
  float4 _49;
  int _54;
  int _71;
  int _88;
  int _92;
  int _94;
  _12 = _inputTextureSizeForTileData.x;
  if ((uint)_12 > (uint)(int)(SV_DispatchThreadID.x)) {
    _15 = _inputTextureSizeForTileData.y;
    if ((uint)_15 > (uint)(int)(SV_DispatchThreadID.y)) {
      _24 = (uint)(((float)((uint)((uint)(SV_DispatchThreadID.x) << 2))) * 0.0625f);
      _25 = (uint)(((float)((uint)((uint)(SV_DispatchThreadID.y) << 2))) * 0.0625f);
      _27 = _effectTileDataSize.x;
      _29 = _effectTileDataSize.y;
      if (and(((uint)_27 > (uint)_24), ((uint)_29 > (uint)_25))) {
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
        _47 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((float)((uint)((uint)((int)((int)((uint)(SV_DispatchThreadID.x) << 1)) | (int)(1))))) / ((float)((int)((int)((uint)((uint)(_12)) << 1))))), (((float)((uint)((uint)((int)((int)((uint)(SV_DispatchThreadID.y) << 1)) | (int)(1))))) / ((float)((int)((int)((uint)((uint)(_15)) << 1)))))), 0.0f);
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlendQuarter_load]
        _49 = __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));
        _54 = _isRenderedOffscreenParticlesHalf;
        if (!(_54 == 0)) {
          _70 = select(or((!(_47.w == 1.0f)), or((!(_47.z == 0.0f)), or((!(_47.x == 0.0f)), (!(_47.y == 0.0f))))), 2, 0);
        } else {
          _70 = 0;
        }
        _71 = _isRenderedOffscreenParticlesQuarter;
        bool __defer_69_85 = false;
        bool __defer_69_83 = false;
        if ((_71 == 0) || ((!(_71 == 0)) && (!(or((!(_49.w == 1.0f)), or((!(_49.z == 0.0f)), or((!(_49.x == 0.0f)), (!(_49.y == 0.0f))))))))) {
          __defer_69_83 = true;
        } else {
          _86 = ((int)(_70) | (int)(1));
          __defer_69_85 = true;
        }
        if (__defer_69_83) {
          if (!(_70 == 0)) {
            _86 = _70;
            __defer_69_85 = true;
          }
        }
        if (__defer_69_85) {
          InterlockedOr(__3__38__0__1__g_effectTileDataUAV[int2(_24, _25)], _86, _88);
          if (_88 == 0) {
            __3__39__0__1__gpuEffectIndirectCommandCountersUAV.InterlockedAdd(4, 1, _92);
            _94 = _effectTileDataSize.x;
            __3__38__0__1__g_effectTileCoordsUAV[int2(((int)((uint)((uint)(_92)) % (uint)((uint)(_94)))), ((int)((uint)((uint)(_92)) / (uint)((uint)(_94)))))] = ((int)(_25 & 65535) | (int)((int)((uint)((uint)(_24)) << 16)));
          }
        }
      }
    }
  }
}
