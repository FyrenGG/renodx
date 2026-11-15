#ifndef RENODX_CRIMSONDESERT_SMOKE_FIX_HLSL
#define RENODX_CRIMSONDESERT_SMOKE_FIX_HLSL

// A low-res smoke texel counts as a depth match for a pixel when their depths differ by at most this
// share of the farther one. At 8% the blend weight exp2(-100 * mismatch) has fallen to 1/256.
#define SMOKE_FIX_DEPTH_MATCH 0.08f

// How many quarter-size texels out the first upsample pass looks for a depth match when the game's
// own 3x3 has none. Dense needles leave few texels drawn against the sky in any one frame: at a reach
// of 4, a gap of sky in the middle of a pine found none in part of the frames and flashed. At 12
// (48 pixels) it found one in every frame on the scenes measured, by night and by day.
#define SMOKE_FIX_SEARCH_REACH 12

// How many 16x16 screen tiles around a tile with smoke the tile list shader adds, so that the passes
// also run on the pixels that take their smoke from that far away. One tile is four quarter-size
// texels, so this is the search reach in tiles.
#define SMOKE_FIX_TILE_REACH ((SMOKE_FIX_SEARCH_REACH + 3) / 4)

// The second upsample pass looks further out only for a pixel on another surface than all four texels
// around it: its depth differs from the closest of them by more than this share of the farther one
// (0.5 is twice as far, or half as near). Smaller gaps are slopes, such as far ground near the horizon,
// where the game's own pick is right.
#define SMOKE_FIX_COMPOSITE_TRIGGER 0.5f

// How many half-size texels out that search goes.
#define SMOKE_FIX_COMPOSITE_REACH 4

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
