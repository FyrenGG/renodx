Texture2D<float3> __3__36__0__0__g_ghostHalo : register(t77, space36);

Texture2D<float3> __3__36__0__0__g_blade : register(t83, space36);

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _textureSizeAndInvSize : packoffset(c000.x);
  float4 _ghostsParams : packoffset(c001.x);
  float4 _ghostsMultiplyColor : packoffset(c002.x);
  float4 _haloParams : packoffset(c003.x);
  float4 _glareBladeParams : packoffset(c004.x);
  uint2 _tileXY : packoffset(c005.x);
  float2 _bufferRatio : packoffset(c005.z);
  float _lensFlareColorScale : packoffset(c006.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float3 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float3 SV_Target;
  float _11;
  float3 _21;
  float _26;
  float _30;
  float _31;
  float _32;
  float _33;
  float _34;
  float _35;
  float3 _37;
  float _41;
  float3 _42;
  float _49;
  float3 _50;
  float3 _57;
  float _65;
  float _69;
  _11 = _exposure0.y;
  // [sem: _3__36__0__0__g_ghostHalo_sampleLod]
  _21 = __3__36__0__0__g_ghostHalo.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
  _26 = _lensFlareColorScale;
  _30 = _textureSizeAndInvSize.z;
  _31 = _textureSizeAndInvSize.w;
  _32 = _30 * 0.5f;
  _33 = _31 * 0.5f;
  _34 = TEXCOORD.x - _32;
  _35 = TEXCOORD.y - _33;
  _37 = __3__36__0__0__g_blade.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_34, _35), 0.0f);  // [sem: _3__36__0__0__g_blade_sampleLod]
  _41 = _32 + TEXCOORD.x;
  _42 = __3__36__0__0__g_blade.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_41, _35), 0.0f);  // [sem: _3__36__0__0__g_blade_sampleLod]
  _49 = _33 + TEXCOORD.y;
  _50 = __3__36__0__0__g_blade.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_34, _49), 0.0f);  // [sem: _3__36__0__0__g_blade_sampleLod]
  _57 = __3__36__0__0__g_blade.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_41, _49), 0.0f);  // [sem: _3__36__0__0__g_blade_sampleLod]
  _65 = (_26 * 8.0f) * select((_26 < 1.0001f), 1.0f, ((1.0f / min(max(0.5f, _11), 10.0f)) + (max(0.01f, min(1.0f, _11)) * 3.0f)));
  _69 = _26 * 0.5f;
  SV_Target.x = exp2(log2((_69 * (((_42.x + _37.x) + _50.x) + _57.x)) + (_65 * _21.x)));
  SV_Target.y = exp2(log2((_69 * (((_42.y + _37.y) + _50.y) + _57.y)) + (_65 * _21.y)));
  SV_Target.z = exp2(log2((_69 * (((_42.z + _37.z) + _50.z) + _57.z)) + (_65 * _21.z)));
  return SV_Target;
}
