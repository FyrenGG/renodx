#ifndef SRC_GAMES_CRIMSONDESERT_SHADOWS_CHARACTER_SHADOW_FLASH_HLSLI_
#define SRC_GAMES_CRIMSONDESERT_SHADOWS_CHARACTER_SHADOW_FLASH_HLSLI_

// Character Shadow Flash Fix.
//
// The fault: on the frame a character's detail level switches, the game's ray traced sun shadow comes back dark over
// most of the body, for one frame, although nothing stands between the character and the sun. Measured
// and 14 on 2.05.00 (soldiers 9 to 20 m from the camera): the ray traced value is dark over tunic, skirt and a boot
// in one frame and normal in the frames before and after. It is not uniform: parts of the body, such as a quilted
// vest, come back as a patchwork of dark and lit pixels.
//
// One frame cannot tell that fault from a character standing in real shade, so this needs memory. The add-on gives the
// shader one 32-bit word per pixel (a buffer bound by address at u0, space50, see addon.cpp, namespace
// character_shadow_flash). Each frame a character pixel records what was shown. The fault has a signature no real
// shadow has: many of the lit pixels all over a body turn dark in the same frame.
// - A real shadow arrives as an edge that crosses the body: per frame it darkens only the thin band it crossed.
// - Ray traced shadow flickers pixel by pixel on fur, hair and moving folds, but only a few of the pixels looked at
//   change in any one frame.
// So a pixel that was shown lit and is dark now looks at the character pixels around it. When at least
// SHADOW_FLASH_MIN_FLIPPED of those that were shown lit a frame ago are dark now, and they are at least
// SHADOW_FLASH_MIN_SHARE percent of the ones that were lit, the pixel stays lit, for at most SHADOW_FLASH_MAX_AGE
// frames; a shadow that really fell on a whole standing body in one frame is therefore shown that many frames late.
// The share is set low on purpose: a majority vote (the first version) let the patchwork areas through.
//
// The memory follows the camera: a pixel's past is read where the game's own matrix (_projToPrevProj) puts its
// surface in last frame's picture, so a character keeps its memory while the camera turns or travels. People move
// little in one frame, so their own movement is left out.
//
// Records carry the frame number they were written in, so a surface the shader did not visit last frame (sky, the
// far shadow path, off screen) has no memory and is never held.
//
// Measured on real flashes, in a frozen photo mode scene at Pailune where moving the photo camera 5 m
// forward and back makes a soldier's detail level switch:
// - Without the guard the flash reached the final picture 14 times in 60 camera moves (seen in every other presented
//   frame). With the guard no flash was seen, and of the pixels that flashed 0.2 to 0.8% got through (19 flashes).
//   The first version's majority vote let 5 to 6% through and at times missed a flash entirely.
// - One-frame speckle on the soldier while the camera moves is the same with and without the guard, and a still
//   camera shows none.
//
// Cost: one word read per pixel of the near shadow path; a character pixel reads one more and writes one; the look
// around a pixel (28 taps) runs only where a character pixel that was lit turns dark. The first version, which looked
// around at more pixels, showed no change in frame rate (78.0 against 78.0 frames per second at 4K output).
//
// Compiled in only in the variant built with RENODX_SHADOW_FLASH_GUARD=1 (shared.h). The plain variant does not
// declare the buffer and is unchanged.

RWStructuredBuffer<uint> RndxShadowFlashHistory : register(u0, space50);

// Words in the buffer (addon.cpp allocates the same): enough for a 5120 x 2160 picture. Rows are packed at the
// picture's own width, so any shape fits; pixels beyond the last word are left as the game has them.
static const uint SHADOW_FLASH_RECORDS = 5120u * 2160u;

// A word holds two 16-bit records: frames with an even number write the low one, odd frames the high one. Last
// frame's record of every pixel therefore stays readable while this frame's is being written.
// A record: bit 0 the shadow was shown dark, bit 1 a character's pixel, bits 2-3 frames the shown value has been
// held, bits 8-15 the frame number it was written in.
static const uint SHADOW_FLASH_DARK = 1u;
static const uint SHADOW_FLASH_BODY = 2u;
static const uint SHADOW_FLASH_AGE_SHIFT = 2u;
static const uint SHADOW_FLASH_STAMP_SHIFT = 8u;
static const uint SHADOW_FLASH_STAMP_MASK = 255u;
// Longest hold, in frames.
static const uint SHADOW_FLASH_MAX_AGE = 2u;
// The vote. Fewest character pixels with memory around the pixel, fewest of them that were lit and turned dark, and
// the least share of the lit ones that must have turned dark, in percent. Measured on real flashes: 30% lets 0.4 to
// 0.8% of a flash through, 50% lets 5 to 6% through.
static const uint SHADOW_FLASH_MIN_AROUND = 8u;
static const uint SHADOW_FLASH_MIN_FLIPPED = 5u;
static const uint SHADOW_FLASH_MIN_SHARE = 30u;

// Four rings around the pixel, in metres on the character: a hand, a forearm, a torso, a body. Measured on the body
// and not on the screen, so that close to the camera fine shadows, which also flip in bulk within a few pixels, are not
// taken for the fault. The widest ring lets the rest of a body speak for a limb or an outline.
static const uint SHADOW_FLASH_RING_COUNT = 4u;
static const float SHADOW_FLASH_RINGS[4] = {0.06f, 0.14f, 0.30f, 0.60f};
static const float2 SHADOW_FLASH_DIRECTIONS[8] = {
    float2(1.0f, 0.0f), float2(-1.0f, 0.0f), float2(0.0f, 1.0f), float2(0.0f, -1.0f),
    float2(0.7071f, 0.7071f), float2(-0.7071f, 0.7071f), float2(0.7071f, -0.7071f), float2(-0.7071f, -0.7071f)};

// Skin, armour, gear and cloth of people and animals (52 to 67, 33, 54). 66 is hair; leaves share it.
bool ShadowFlashCharacterClass(uint id) {
  return (id >= 52u && id <= 67u) || id == 33u || id == 54u;
}

// Where the surface at this pixel was in last frame's picture, by the camera's movement.
int2 ShadowFlashPastPixel(int2 pixel, float deviceDepth) {
  float2 position = float2(((float)pixel.x + 0.5f) * _bufferSizeAndInvSize.z * 2.0f - 1.0f,
                           1.0f - ((float)pixel.y + 0.5f) * _bufferSizeAndInvSize.w * 2.0f);
  float4 past = mul(_projToPrevProj, float4(position, deviceDepth, 1.0f));
  if (past.w <= 0.0f) {
    return int2(-1, -1);
  }
  float2 pastPosition = past.xy / past.w;
  return int2(floor(float2(pastPosition.x * 0.5f + 0.5f, 0.5f - pastPosition.y * 0.5f) * _bufferSizeAndInvSize.xy));
}

// Last frame's record at a pixel of last frame's picture; 0 when there is none.
uint ShadowFlashPast(int2 at, int2 limit, uint width, uint frame) {
  if (any(at < 0) || any(at > limit)) {
    return 0u;
  }
  uint index = (uint)at.y * width + (uint)at.x;
  if (index >= SHADOW_FLASH_RECORDS) {
    return 0u;
  }
  uint record = (RndxShadowFlashHistory[index] >> (16u - (frame & 1u) * 16u)) & 0xFFFFu;
  bool fresh = ((record >> SHADOW_FLASH_STAMP_SHIFT) & SHADOW_FLASH_STAMP_MASK) == ((frame - 1u) & SHADOW_FLASH_STAMP_MASK);
  return fresh ? record : 0u;
}

// rayTraced: the game's ray traced sun shadow at this pixel; deviceDepth: the pixel's depth as the game stores it.
// Returns the value to use.
float GuardCharacterShadowFlash(float rayTraced, int2 pixel, uint classId, float deviceDepth) {
  uint width = (uint)_bufferSizeAndInvSize.x;
  uint index = (uint)pixel.y * width + (uint)pixel.x;
  if (index >= SHADOW_FLASH_RECORDS) {
    return rayTraced;
  }
  uint frame = _frameNumber.x;
  uint own = RndxShadowFlashHistory[index];
  // A pixel that is no character keeps an empty record: cleared once, then not written again.
  uint record = 0u;
  float result = rayTraced;
  [branch]
  if (ShadowFlashCharacterClass(classId)) {
    int2 limit = int2(_bufferSizeAndInvSize.xy) - 1;
    int2 pastPixel = ShadowFlashPastPixel(pixel, deviceDepth);
    uint past = ShadowFlashPast(pastPixel, limit, width, frame);
    bool dark = rayTraced < 0.5f;
    uint age = 0u;
    bool wasCharacter = (past & SHADOW_FLASH_BODY) != 0u;
    bool wasDark = (past & SHADOW_FLASH_DARK) != 0u;
    uint pastAge = (past >> SHADOW_FLASH_AGE_SHIFT) & 3u;
    // Only a pixel that was shown lit and is dark now can be part of the fault.
    [branch]
    if (wasCharacter && !wasDark && dark && pastAge < SHADOW_FLASH_MAX_AGE) {
      // Pixels per metre at this pixel's depth.
      float viewDepth = _nearFarProj.x / max(deviceDepth, 1e-07f);
      float pixelsPerMetre = _bufferSizeAndInvSize.x * abs(_proj[0].x) * 0.5f / max(viewDepth, 0.05f);
      // The pixels around moved across the picture as this one did.
      int2 moved = pastPixel - pixel;
      // Character pixels around with memory; those of them that were shown lit; those of the lit that are dark now.
      uint around = 0u;
      uint lit = 0u;
      uint flipped = 0u;
      [loop]
      for (uint ring = 0u; ring < SHADOW_FLASH_RING_COUNT; ring++) {
        float radius = clamp(SHADOW_FLASH_RINGS[ring] * pixelsPerMetre, 2.0f + 3.0f * (float)ring, 240.0f);
        // The innermost ring uses the four straight directions only.
        uint directions = (ring == 0u) ? 4u : 8u;
        [loop]
        for (uint i = 0u; i < directions; i++) {
          int2 at = pixel + int2(round(SHADOW_FLASH_DIRECTIONS[i] * radius));
          if (any(at < 0) || any(at > limit)) continue;
          uint tapPast = ShadowFlashPast(at + moved, limit, width, frame);
          if ((tapPast & SHADOW_FLASH_BODY) == 0u) continue;
          uint tapClass = (__3__36__0__0__g_depthStencil.Load(int3(at, 0)).x >> 24) & 127u;
          if (!ShadowFlashCharacterClass(tapClass)) continue;
          around++;
          if ((tapPast & SHADOW_FLASH_DARK) != 0u) continue;
          lit++;
          if (RNDX_SHADOW_FLASH_RAY_TRACED(at) < 0.5f) {
            flipped++;
          }
        }
      }
      if (around >= SHADOW_FLASH_MIN_AROUND && flipped >= SHADOW_FLASH_MIN_FLIPPED
          && flipped * 100u >= lit * SHADOW_FLASH_MIN_SHARE) {
        age = pastAge + 1u;
        dark = false;
        result = 1.0f;
      }
    }
    record = ((frame & SHADOW_FLASH_STAMP_MASK) << SHADOW_FLASH_STAMP_SHIFT) | SHADOW_FLASH_BODY
             | (dark ? SHADOW_FLASH_DARK : 0u) | (age << SHADOW_FLASH_AGE_SHIFT);
  }
  // This frame's half of the word is replaced, last frame's half stays for the pixels that read it.
  uint half = (frame & 1u) * 16u;
  uint word = (own & (0xFFFFu << (16u - half))) | (record << half);
  if (word != own) {
    RndxShadowFlashHistory[index] = word;
  }
  return result;
}

#endif  // SRC_GAMES_CRIMSONDESERT_SHADOWS_CHARACTER_SHADOW_FLASH_HLSLI_
