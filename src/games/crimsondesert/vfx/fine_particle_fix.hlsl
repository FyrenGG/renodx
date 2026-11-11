#ifndef RENODX_CRIMSONDESERT_FINE_PARTICLE_FIX_HLSL
#define RENODX_CRIMSONDESERT_FINE_PARTICLE_FIX_HLSL

// Fine Particle Fix, shared by the GPU particle vertex shader and the pixel shaders it is drawn with.
//
// A sprite narrower than two render pixels lands on a pixel centre on some frames and misses on others, so
// it blinks at random. The plain upscaler passes that through as a fine point. Ray Reconstruction reads it as
// noise and spreads its light into a glow, which for sparks thousands of times brighter than the scene is a
// white blob. Such a sprite is drawn as a glint instead: the vertex shader enlarges its quad and hands the
// pixel shader what it needs, and the pixel shader draws a small round shape that is there on every frame.
//
// Only the sprites that cause the blob are touched: self-lit ones (their emitter takes the game's exposure
// boost, which is where the extreme brightness comes from) that are under two render pixels on both sides.
// Anything else, such as a streak longer than two pixels or dust no brighter than the scene, is left exactly
// as the game draws it.
//
// The hand-over uses vertex outputs these pixel shaders do not otherwise read:
//   TEXCOORD25.xy  position in render pixels from the sprite's centre (the game writes a constant)
//   TEXCOORD25.z   minus the sprite's true size in render pixels, the side of a square of its area (the game
//                  writes 0 or 1, never a negative, so a negative marks a glint and nothing else is taken
//                  for one)
//   TEXCOORD14.y   glow, the sparkle's share of full brightness right now
// Nothing here reads a setting: the add-on swaps these shaders in only while the fix is acting (see the
// RenderGPUParticles gate in addon.cpp) and otherwise leaves the game's own shaders in place. That keeps the
// replacements' resource layout exactly the game's.
//
// A pixel shader that is drawn with the vertex shader needs the one FineParticleShade call, or a sprite the
// vertex shader enlarged comes out as a plain square. The add-on therefore swaps the vertex shader in only
// for draws whose pixel shader is on its list of fixed ones; to cover another pixel shader, give it the call,
// scale its blend factor output by the returned value, and add its hash to that list.

static const float FINE_PARTICLE_MAX_WIDTH = 2.0f;  // sprites smaller than this on both sides, in render pixels, become glints
static const float FINE_PARTICLE_QUAD = 6.0f;       // width of the quad a glint is drawn in, in render pixels
static const float FINE_PARTICLE_CORE = 0.75f;      // radius of a glint's core, in render pixels
static const float FINE_PARTICLE_AREA = 2.3f;       // area under a glint's shape (core and skirt), in square render pixels
static const float FINE_PARTICLE_CEILING = 16.0f;   // brightest a glint's core gets, in scene colour units

struct FineParticleGlint {
  float2 position;
  float width;  // the side of a square of the sprite's area; 0 when the sprite is not a glint
  float glow;
};

// Vertex shader. `size` is the sprite's on-screen width and height in render pixels, `boost` the share of the
// game's exposure boost its emitter takes (0 when it is not self-lit) and `corner` this vertex's place on the
// sprite, -0.5 to 0.5. Returns the factors to scale the sprite's two sides by, 1 when it is left alone.
float2 FineParticleEnlarge(float2 size, float boost, float2 corner, uint particle_id, float age, inout FineParticleGlint glint) {
  if (boost <= 0.0f || max(size.x, size.y) >= FINE_PARTICLE_MAX_WIDTH) return 1.0f;
  glint.width = sqrt(size.x * size.y);
  glint.position = corner * FINE_PARTICLE_QUAD;
  // Each sparkle has a brightness of its own (most faint, a few bright) and a slow fade in and out.
  float id = (float)(particle_id & 4095u);
  float own = frac(id * 0.6180339f);
  float wave = 0.5f + 0.5f * sin(age * (2.4f + 3.2f * frac(id * 0.3247f)) + id * 2.399f);
  glint.glow = lerp(0.1f, 1.0f, own * own * own) * lerp(0.08f, 1.0f, wave * wave);
  return FINE_PARTICLE_QUAD / max(size, 1e-4f);
}

// Pixel shader. `handover` is TEXCOORD25.xyz, `glow` TEXCOORD14.y and `colour` the colour output. Returns
// how much of the sprite's cover is left at this pixel: 0 where the glint does not reach, and 1, with
// `colour` untouched, for any sprite the vertex shader did not mark as a glint.
//
// The sprite keeps its own colour and total light, spread over a small round shape: a core with a clean edge
// inside a thin fading skirt. Only light above the ceiling is held back, and the sprite's opacity falls with
// it, so a held-back glint still only adds light and cannot darken what is behind it. Where light is held
// back the colour warms and stays saturated: the middle channel rises toward the strongest in the core
// (orange turns gold) and falls away from it in the skirt and when faint (gold turns deep amber). The weakest
// channel is left alone, which keeps the core's hot centre.
float FineParticleShade(float3 handover, float glow, inout float4 colour) {
  if (handover.z >= 0.0f) return 1.0f;
  float radius = length(handover.xy);
  float core = 1.0f - smoothstep(FINE_PARTICLE_CORE - 0.3f, FINE_PARTICLE_CORE + 0.3f, radius);
  float skirt = 0.3f * exp(-max(radius - FINE_PARTICLE_CORE, 0.0f) / 0.55f) * saturate(1.0f - radius / (FINE_PARTICLE_QUAD * 0.5f));
  float shape = max(core, skirt);  // FINE_PARTICLE_AREA is the area under this
  // the sprite's true area over the glint's
  float share = handover.z * handover.z / FINE_PARTICLE_AREA;
  float peak = max(colour.x, max(colour.y, colour.z));
  float3 hue = colour.xyz / max(peak, 1e-6f);
  float light = peak * share;
  float held = light / (FINE_PARTICLE_CEILING * glow + light);  // 0 for a dim sprite, near 1 for a very bright one
  float low = min(hue.x, min(hue.y, hue.z));
  float3 warm = low + (1.0f - low) * pow(saturate((hue - low) / max(1.0f - low, 1e-4f)), lerp(1.2f, 0.4f, shape * sqrt(glow)));
  colour.xyz = light * (1.0f - held) * shape * lerp(hue, warm, held);
  float cover = saturate(share) * shape;
  colour.w *= cover * (1.0f - held);
  return cover;
}

#endif  // RENODX_CRIMSONDESERT_FINE_PARTICLE_FIX_HLSL
