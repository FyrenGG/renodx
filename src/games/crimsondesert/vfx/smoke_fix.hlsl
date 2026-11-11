#ifndef RENODX_CRIMSONDESERT_SMOKE_FIX_HLSL
#define RENODX_CRIMSONDESERT_SMOKE_FIX_HLSL

// Smoke Fix level 3 (2-Pass + Sharp): a sharper replacement for the bilinear sample that the two
// offscreen-particle upsample passes take. Catmull-Rom over the 4x4 texels around the position, then
// clamped per channel to the range of the 2x2 texels a bilinear sample would use. The clamp removes
// the overshoot a sharp filter adds (bright or dark halos, transmittance outside 0..1) and keeps the
// steeper edge. Colour is premultiplied and W is transmittance, so one set of weights serves all four
// channels. `position` is in texel-centre units of `tex` (uv * size - 0.5); `size` is its size in texels.
// This reads one texel further out than the game's own bilinear sample does.
float4 SmokeFixSharpSample(Texture2D<float4> tex, float2 position, int2 size) {
  float2 base_f = floor(position);
  float2 f = position - base_f;
  int2 base = int2(base_f);
  float2 w[4];
  w[0] = f * (-0.5f + f * (1.0f - 0.5f * f));
  w[1] = 1.0f + f * f * (-2.5f + 1.5f * f);
  w[2] = f * (0.5f + f * (2.0f - 1.5f * f));
  w[3] = f * f * (-0.5f + 0.5f * f);
  float4 sum = 0.0f;
  float4 lo = 1e30f;
  float4 hi = -1e30f;
  [unroll]
  for (int j = 0; j < 4; ++j) {
    [unroll]
    for (int i = 0; i < 4; ++i) {
      float4 value = tex.Load(int3(clamp(base + int2(i - 1, j - 1), int2(0, 0), size - 1), 0));
      sum += w[i].x * w[j].y * value;
      if ((i == 1 || i == 2) && (j == 1 || j == 2)) {
        lo = min(lo, value);
        hi = max(hi, value);
      }
    }
  }
  return clamp(sum, lo, hi);
}

#endif
