// Contact Micro Shadows: shared helper for the SceneShadowTiled replacements.
//
// A short screen-space march from each lit pixel toward the sun or moon over the depth buffer. It draws the small shadows the
// game's shadow maps, ray traced shadows and own contact march leave out: displaced stone and ground relief, props, grass
// bases, straps and folds. The game's own contact march is left exactly as the game runs it; this result is combined with it
// by min().
//
// How it differs from the game's march and from the earlier 32-step helper:
//
//   - One sample per pixel along the ray. The ray is stepped in screen space, so every texel it crosses is read exactly once
//     and the same texels are read every frame. Samples are never wasted on sub-pixel steps far away and never skip texels
//     close up; a pixel whose reach is 9 pixels long costs 9 reads, not the tier's maximum.
//
//   - Depth is compared in the receiver's own surface plane. Device depth is affine in screen space on a plane, so the plane
//     through the pixel is known from its neighbours. A sample that lies on that plane is moved along it to the ray's exact
//     position before the test, which removes the half-texel error that makes sloped ground shadow itself. No distance-based
//     self-reject is needed, so shadows start at the first pixel.
//
//   - Soft test instead of a thin shell. Occlusion ramps with how far the ray is behind the surface, over about one pixel of
//     depth at contact and wider with distance along the ray (contact hardening), and occluders are taken as solid down to a
//     thickness set by scale and by their own width along the ray, not by step size. The earlier helper only saw a surface
//     inside a 5 mm to 4 cm shell and took the minimum of hard hits, so whether a shadow was found depended on where a
//     sample happened to land.
//
//   - Evidence adds up. Each occluding sample removes a share of the remaining light, so an occluder several pixels deep
//     along the ray shadows fully and a one-pixel sliver (a grass blade, a depth edge that the upscaler's jitter moves on and
//     off a texel) shadows in part. That is what keeps the result steady from frame to frame without scaling the whole
//     effect down.
//
//   - Work is skipped where it cannot show: pixels already in shadow, and the rest of the ray once it is fully shadowed.
//
// Quality (MICRO_SHADOW_QUALITY, the "Contact Shadow Reach" setting) sets how far a shadow can reach on screen and the most
// the march can cost a pixel. It does not set darkness:
//   Short     reach up to 1.4% of the render height, at most 12 samples
//   Medium    up to 2.8%, at most 24 samples
//   Long      up to 7.5%, at most 64 samples
// At a render height of 852 (2560x1440 output at the Balanced upscale) that is 12, 24 and 64 pixels with one sample per
// pixel. At a higher render resolution the reach keeps its share of the screen, so the shadows look the same, and the
// sample count stays capped: the samples spread out (a stride above one pixel) and each one counts for the pixels it
// stands for. The world reach is the same in every tier (0.15 units at the camera to 1 unit at 100), so the tiers differ
// close to the camera, where that reach covers many pixels, and agree far away, where it covers few.
// Strength (MICRO_SHADOW_STRENGTH, the "Contact Shadow Darkness" setting) is separate: Light scales the result, Dark treats occluders as thicker and lets
// single samples of solid surfaces count for more.
// One tap per step in every tier: three taps across the ray per step were measured as well. They cost about three times as
// much and did not lower flicker once evidence adds up.
//
// Off returns the incoming contact value untouched, so the game's shader result is preserved.
//
// Material ids. Receivers and occluders of these classes are left alone:
//   2, 10    sky and background geometry
//   3        the game zeroes contact shadow for this class
//   6, 7     waterfalls, translucent effects (a march over them hits what is behind)
//   21, 22   special effect materials (the game zeroes cross-class contact for these)
//   33, 53   cloth and velvet (the game reduces these to 1%)
// The game's people range is 51 to 67 (66 hair and leaves, 53 cloth and velvet). Its own cross-class cloth test is the
// reference: ((a == 33) && (b == 33)) || ((a == 53) && (b == 53)). The game renumbers this table in some updates: check
// these lists against that expression after every game update; a stale id excludes the wrong class without any error.

#ifndef CRIMSONDESERT_MICRO_DETAIL_SHADOWS_HLSLI
#define CRIMSONDESERT_MICRO_DETAIL_SHADOWS_HLSLI

// One pixel of depth over which a contact edge ramps, and the part of a pixel a surface may sit behind the ray for free.
static const float MICRO_SHADOW_EDGE_PIXELS = 0.75f;
static const float MICRO_SHADOW_BIAS_PIXELS = 0.20f;
// Extra softness per unit of distance along the ray: far ends of a shadow are softer than the contact.
static const float MICRO_SHADOW_PENUMBRA = 0.06f;
// Occluders are taken as solid this far behind their visible surface (world units), or this many pixels if that is more,
// but never deeper than their own width along the ray times MICRO_SHADOW_THICKNESS_PER_PIXEL: a straw stalk one pixel
// wide is not 9 cm thick, and treating it so shadows the surface behind it in a wide patch that flickers with the stalk.
static const float MICRO_SHADOW_THICKNESS = 0.09f;
static const float MICRO_SHADOW_THICKNESS_STRONG = 0.14f;
static const float MICRO_SHADOW_THICKNESS_PIXELS = 3.0f;
static const float MICRO_SHADOW_THICKNESS_PER_PIXEL = 2.0f;
// Grass and leaves stand in clumps: a blade one pixel wide has more blades behind it, so these classes keep a deeper limit.
// Measured: 2 leaves grass at under half the old darkness, 8 matches the old Full but lets straw on a roof flicker a third
// more than the old code; 4 sits between (about 85% of the old Balanced in grass). Strong takes the deeper one.
static const float MICRO_SHADOW_THICKNESS_PER_PIXEL_FOLIAGE = 4.0f;
static const float MICRO_SHADOW_THICKNESS_PER_PIXEL_FOLIAGE_STRONG = 8.0f;
// Share of the remaining light one fully occluding sample removes. Strong raises it for solid surfaces only: on grass and
// leaves the higher share was measured to add about three times the flicker of the deeper plant limit for a seventh of
// the darkening, because a single blade moving on and off a texel then swings the result by nearly the whole range.
static const float MICRO_SHADOW_SAMPLE_WEIGHT = 0.70f;
static const float MICRO_SHADOW_SAMPLE_WEIGHT_STRONG = 0.90f;
// World reach at the camera and at 100 units; the pixel budget of the tier caps it.
static const float MICRO_SHADOW_REACH_NEAR = 0.15f;
static const float MICRO_SHADOW_REACH_FAR = 1.00f;
// Distant caster shadows (DISTANT_CASTER_SHADOWS). The game draws moving casters only into its per-frame cascades,
// which end 128 units from the camera, and its ray traced term is empty past the same distance (measured: on a far
// castle the cached cascades shadow 1% of the frame, the ray traced term nothing). Beyond that only the cached
// cascades remain, and they hold neither people, animals and carts nor small overhangs. The same march fills that
// gap: where the micro shadow fades out (80 to 120 units) it carries on, and ends between 350 and 500 units, where a
// figure is a few pixels tall. Figures cast over a reach sized for a standing body; everything else keeps the micro
// shadow's own reach (with the long one a ray that passes just above a roof edge reads as behind it, and the wall
// under an overhang went dark a metre further down than in the game's close-up shadows). Plants do not cast in that
// range (far grass is noise at pixel size and trees are in the cached cascades); cloth does, being most of a figure.
static const float MICRO_SHADOW_CASTER_REACH = 3.00f;
// In that range a figure counts as solid this far behind its surface: about a body. With the close-up 9 cm the ray
// passes behind a figure whose shadow falls away from the camera, and the figure casts nothing. Everything else keeps
// the close-up depth with a lower pixel floor: with a body's depth a roof overhang shadows a metre of the wall under
// it, more than the game's own shadows show on the same wall close up.
static const float MICRO_SHADOW_CASTER_THICKNESS = 0.50f;
static const float MICRO_SHADOW_CASTER_THICKNESS_PIXELS = 1.5f;
static const float MICRO_SHADOW_CASTER_END = 500.0f;
static const float MICRO_SHADOW_CASTER_END_RANGE = 150.0f;
// Grass as a medium (MICRO_SHADOW_LAB_MEDIUM). A blade is too thin to be an occluder of its own: as one, a single
// blade moving on and off a texel swings the result by most of its range, which is the grass flicker. Here the plant
// samples of a ray are counted instead: the share of the micro reach the ray spends behind plants is its cover, and
// the light left is exp(-density * cover). One blade then changes the result by one sample's share, and a tuft's base,
// where the whole ray runs behind blades, gets its depth back. Blades count this far behind the first visible one.
static const float MICRO_SHADOW_MEDIUM_DEPTH = 0.25f;
// Density 12 was measured to match the previous code's Balanced depth in grass (fine contrast +10 to +12% over off;
// the hard-blade model gives +5 to +8%); 8 sits halfway.
static const float MICRO_SHADOW_MEDIUM_DENSITY = 12.0f;
static const float MICRO_SHADOW_MEDIUM_DENSITY_STRONG = 16.0f;
// Leaf light (MICRO_SHADOW_LAB_TINT). A leaf passes some light, and more of the green than of the red and blue, so the
// inside of a tuft is a deep green and not grey. Each channel gets its own share of the density.
static const float3 MICRO_SHADOW_MEDIUM_TINT = float3(1.35f, 0.70f, 1.55f);
// Surface crossing (MICRO_SHADOW_LAB_CROSSING). The depth buffer has no back faces, so a ray behind a surface is only
// taken as blocked within an assumed thickness. That guess is not needed when the ray is seen to pass through the
// visible surface itself: between two samples it goes from behind the surface to in front of it (it leaves the
// object through its lit side) or from in front to behind (it enters through the side turned from the light). The
// scene normal gives the surface plane at the sample, and the ray has crossed it within the last step when its height
// over that plane is less than the height it gains in one step. Such a hit is certain whatever the object's depth,
// which is the case the thickness guess handles worst: an object lit from the camera side with its shadow behind it.
static const float MICRO_SHADOW_CROSSING_TOLERANCE = 1.25f;

bool MicroShadowExcludedClass(uint id) {
  return id == 2u || id == 3u || id == 6u || id == 7u || id == 10u || id == 21u || id == 22u || id == 33u || id == 53u;
}

// Cloth and velvet: left alone close up, but counted as casters in the distant range.
bool MicroShadowClothClass(uint id) {
  return id == 33u || id == 53u;
}

// People and animals with what they wear and carry (the game's 51 to 66). Found by painting
// class ranges in a town scene: figures fall in this range as a whole; buildings, ground, carts and plants are all in 0 to 19.
bool MicroShadowBodyClass(uint id) {
  return id >= 51u && id <= 66u;
}

// Grass, leaves and other plant classes (the game's 11 to 19, 66 and 107).
bool MicroShadowFoliageClass(uint id) {
  return (id >= 11u && id <= 19u) || id == 66u || id == 107u;
}

float MicroShadowDeviceDepth(uint raw) {
  return float(raw & 0xFFFFFFu) * 5.960465188081798e-08f;
}

// One depth texel against the ray point. Returns how firmly the ray is behind the surface there, 0 to 1, before any
// thickness limit, and gives back how far behind it is, the size of a pixel at that depth and whether the texel is a plant.
// casterShare is the share of the distant caster range at the receiver (0 close up): it scales what a texel of cloth counts for.
//   texel     the texel read
//   rayPixel  the ray's position in pixels (texel centres at .5)
//   rayDepth  the ray's linear depth there
//   origin, originDevice, planeGradient  the receiver pixel, its device depth and its plane (device depth per pixel)
float MicroShadowTap(int2 texel, float2 rayPixel, float rayDepth, int2 origin, float originDevice, float2 planeGradient,
                     float pixelAngle, float bias, float softnessAlongRay, float casterShare, out float behind, out float footprint, out bool foliage, out bool body) {
  behind = -1.0f;
  footprint = 0.0f;
  uint raw = __3__36__0__0__g_depthStencil.Load(int3(texel, 0)).x;
  uint id = (raw >> 24) & 127u;
  foliage = MicroShadowFoliageClass(id);
  body = !foliage && MicroShadowBodyClass(id);
  float classShare = 1.0f;
  if (MicroShadowExcludedClass(id)) {
    if (casterShare <= 0.0f || !MicroShadowClothClass(id)) return 0.0f;
    classShare = casterShare;
  }
  float device = MicroShadowDeviceDepth(raw);
  if (device < 1e-7f || device >= 1.0f) return 0.0f;

  // A texel on the receiver's own plane is moved along that plane from its centre to the ray point. A texel clearly off
  // the plane is taken as stored: its own slope is unknown, and it is an occluder or a background either way.
  float2 toCentre = (float2(texel) + 0.5f) - rayPixel;
  float correction = dot(planeGradient, toCentre);
  float relief = device - (originDevice + dot(planeGradient, float2(texel - origin)));
  float onPlane = 1.0f - saturate(abs(relief) / max(abs(correction), 1e-12f) - 1.0f);
  device -= correction * onPlane;

  float sceneDepth = _nearFarProj.x / max(device, 1e-7f);
  behind = rayDepth - sceneDepth;  // positive: the ray is behind the surface
  footprint = sceneDepth * pixelAngle;
  return classShare * saturate((behind - (MICRO_SHADOW_BIAS_PIXELS * footprint + bias)) / (MICRO_SHADOW_EDGE_PIXELS * footprint + softnessAlongRay));
}

// contactShadow  the game's contact shadow value for this pixel (1 = lit)
// lit            the shadow-map and ray-traced visibility the caller combines the result with by min()
// pixel          integer pixel coordinates as floats
// linearDepth    view depth of the pixel
// stencil        the pixel's material id (depth-stencil top byte & 127)
// Returns the value per colour channel in rgb and the plain value in a; they differ only with leaf light on.
float4 ApplyContactMicroDetailShadowColor(float contactShadow, float lit, float2 pixel, float linearDepth, int stencil) {
  if (MICRO_SHADOW_QUALITY <= MICRO_SHADOW_QUALITY_OFF || lit <= 0.02f || MicroShadowExcludedClass((uint)stencil)) {
    return contactShadow;
  }

  // The ranges below go by the distance from the camera, as the game's own hand-over does. The view depth is never
  // more than that distance, so a pixel past the last range by view depth is past it by distance too.
  [branch]
  if (linearDepth >= ((DISTANT_CASTER_SHADOWS != 0.f) ? MICRO_SHADOW_CASTER_END : 120.0f)) {
    return contactShadow;
  }

  int2 size = int2(_bufferSizeAndInvSize.xy);
  int2 origin = int2(pixel);
  float originDevice = MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(origin, 0)).x);
  if (originDevice < 1e-7f || originDevice >= 1.0f) {
    return contactShadow;
  }

  // Receiver plane. Per axis the smaller of the two one-sided differences is used, so a depth edge on one side does not
  // tilt the plane; a pixel with edges on both sides gets a flat plane.
  float dLeft = originDevice - MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(max(origin.x - 1, 0), origin.y, 0)).x);
  float dRight = MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(min(origin.x + 1, size.x - 1), origin.y, 0)).x) - originDevice;
  float dUp = originDevice - MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(origin.x, max(origin.y - 1, 0), 0)).x);
  float dDown = MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(origin.x, min(origin.y + 1, size.y - 1), 0)).x) - originDevice;
  float2 planeGradient = float2((abs(dLeft) < abs(dRight)) ? dLeft : dRight, (abs(dUp) < abs(dDown)) ? dUp : dDown);
  float gradientLimit = originDevice * 0.2f;
  if (abs(planeGradient.x) > gradientLimit) planeGradient.x = 0.0f;
  if (abs(planeGradient.y) > gradientLimit) planeGradient.y = 0.0f;

  // The dominant light, chosen as the game's shaders choose it, without the per-frame cone rotation of the game's march.
  float3 lightDirection = ((_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y)) ? _sunDirection.xyz : _moonDirection.xyz;

  // The pixel centre in the world and the ray in clip space.
  float4 ndc = float4(mad((pixel.x + 0.5f) * _bufferSizeAndInvSize.z, 2.0f, -1.0f),
                      mad((pixel.y + 0.5f) * _bufferSizeAndInvSize.w, -2.0f, 1.0f), originDevice, 1.0f);
  float4 world = float4(float3(dot(_invViewProjRelative[0], ndc), dot(_invViewProjRelative[1], ndc), dot(_invViewProjRelative[2], ndc))
                            / dot(_invViewProjRelative[3], ndc),
                        1.0f);
  float4 clipOrigin = float4(dot(_viewProjRelative[0], world), dot(_viewProjRelative[1], world),
                             dot(_viewProjRelative[2], world), dot(_viewProjRelative[3], world));
  float4 clipLight = float4(dot(_viewProjRelative[0].xyz, lightDirection), dot(_viewProjRelative[1].xyz, lightDirection),
                            dot(_viewProjRelative[2].xyz, lightDirection), dot(_viewProjRelative[3].xyz, lightDirection));
  if (clipOrigin.w <= 0.0f) {
    return contactShadow;
  }

  // Full strength to 80 units from the camera, none past 120. By view depth the same shadow would fade 40% further
  // out at the corners of the picture than in its middle, and change as the camera turns.
  float cameraDistance = length(world.xyz);
  float distanceFade = saturate(mad(-0.025f, cameraDistance, 3.0f));
  // The distant caster range takes over across the same 40 units, so the two always add up to one in between.
  float casterFade = (DISTANT_CASTER_SHADOWS != 0.f)
                         ? (1.0f - distanceFade) * saturate((MICRO_SHADOW_CASTER_END - cameraDistance) / MICRO_SHADOW_CASTER_END_RANGE)
                         : 0.0f;
  float rangeFade = distanceFade + casterFade;
  [branch]
  if (rangeFade <= 0.01f) {
    return contactShadow;
  }
  float casterShare = casterFade / rangeFade;

  // Where the long reach of the distant range begins. As first built it fades in with that range from 80 units, on
  // top of the game's per-frame shadow maps and ray traced term, which hold every figure out to 128 units from the
  // camera: two shadows of one figure with different shapes. With the hand-over switch it begins where those end.
  float figureShare = casterShare;
  if (MICRO_SHADOW_LAB_HANDOVER != 0.f) {
    figureShare *= smoothstep(120.0f, 128.0f, cameraDistance);
  }

  // Screen speed of the ray at the receiver, in pixels per world unit. The march advances one pixel along the faster axis.
  float2 screenSpeed = float2(clipLight.x * clipOrigin.w - clipOrigin.x * clipLight.w,
                              -(clipLight.y * clipOrigin.w - clipOrigin.y * clipLight.w))
                       * (0.5f * _bufferSizeAndInvSize.xy) / (clipOrigin.w * clipOrigin.w);
  float fastest = max(abs(screenSpeed.x), abs(screenSpeed.y));

  bool full = MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL;
  bool balanced = MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED;
  float maxSamples = full ? 64.0f : (balanced ? 24.0f : 12.0f);
  // The tier's reach as a share of the render height: 12, 24 and 64 pixels at a height of 852.
  float maxPixels = (full ? (64.0f / 852.0f) : (balanced ? (24.0f / 852.0f) : (12.0f / 852.0f))) * _bufferSizeAndInvSize.y;
  float microReach = lerp(MICRO_SHADOW_REACH_NEAR, MICRO_SHADOW_REACH_FAR, saturate(cameraDistance * 0.01f));
  float reachWorld = lerp(microReach, MICRO_SHADOW_CASTER_REACH, figureShare);
  float reachPixels = min(reachWorld * fastest, maxPixels);
  // What is not a figure counts only within the micro reach.
  float microReachPixels = min(microReach * fastest, maxPixels);
  [branch]
  if (reachPixels < 1.0f) {
    // The light points along the view: the ray does not move on screen and nothing can be learned from the depth buffer.
    return contactShadow;
  }
  // One sample per pixel while the tier's samples last; beyond that the samples spread over the reach. The last sample
  // counts by the part of a step the reach covers, so the result does not jump as the reach grows.
  float sampleCount = min(ceil(reachPixels), maxSamples);
  float stride = max(reachPixels / sampleCount, 1.0f);
  int steps = (int)sampleCount;
  float worldPerPixel = 1.0f / fastest;
  // With a stride above one pixel each pixel starts at its own fixed place inside the first step, so the texels that are
  // stepped over differ from pixel to pixel and thin occluders are not missed in stripes. Nothing here changes per frame.
  float startPixel = 1.0f + (stride - 1.0f) * frac(52.9829189f * frac(dot(pixel, float2(0.06711056f, 0.00583715f))));

  bool strong = MICRO_SHADOW_STRENGTH == MICRO_SHADOW_STRENGTH_STRONG;
  float pixelAngle = 2.0f / (_bufferSizeAndInvSize.x * abs(_proj[0].x));
  float thickness = max(strong ? MICRO_SHADOW_THICKNESS_STRONG : MICRO_SHADOW_THICKNESS, MICRO_SHADOW_THICKNESS_PIXELS * linearDepth * pixelAngle);
  float nearThickness = strong ? MICRO_SHADOW_THICKNESS_STRONG : MICRO_SHADOW_THICKNESS;
  float bodyThickness = lerp(thickness, max(thickness, MICRO_SHADOW_CASTER_THICKNESS), figureShare);
  thickness = lerp(thickness, max(nearThickness, MICRO_SHADOW_CASTER_THICKNESS_PIXELS * linearDepth * pixelAngle), casterShare);
  // A sample that stands for several pixels removes what that many one-pixel samples would.
  float sampleWeight = 1.0f - pow(1.0f - (strong ? MICRO_SHADOW_SAMPLE_WEIGHT_STRONG : MICRO_SHADOW_SAMPLE_WEIGHT), stride);
  float foliageWeight = (1.0f - pow(1.0f - MICRO_SHADOW_SAMPLE_WEIGHT, stride)) * (1.0f - casterShare);
  // Two 24-bit depth codes at this distance, in linear depth; the plane extrapolation error grows by about this per pixel.
  float depthCode = 2.0f * linearDepth * linearDepth / (_nearFarProj.x * 16777216.0f);
  float foliagePerPixel = strong ? MICRO_SHADOW_THICKNESS_PER_PIXEL_FOLIAGE_STRONG : MICRO_SHADOW_THICKNESS_PER_PIXEL_FOLIAGE;
  float light = 1.0f;
  float run = 0.0f;  // pixels of unbroken occluder the ray has been behind
  bool medium = MICRO_SHADOW_LAB_MEDIUM != 0.f;
  // Crossing hits count in full with the close-range switch, and by the share of the distant range with the distant one.
  bool crossingFar = MICRO_SHADOW_LAB_DISTANT_CROSSING != 0.f;
  float crossingShare = (MICRO_SHADOW_LAB_CROSSING != 0.f) ? 1.0f : (crossingFar ? figureShare : 0.0f);
  bool crossing = crossingShare > 0.0f;
  float cover = 0.0f;       // samples of the micro reach spent behind plants
  float coverTotal = 0.0f;  // samples of the micro reach
  float clump = max(MICRO_SHADOW_MEDIUM_DEPTH, thickness);
  float stepWorld = worldPerPixel * stride;
  float previousBehind = 0.0f;
  float previousRamp = 0.0f;
  bool previousValid = false;

  [loop]
  for (int i = 1; i <= steps; i++) {
    float pixels = mad((float)(i - 1), stride, startPixel);
    float distance = worldPerPixel * pixels;
    float4 clip = mad(clipLight, distance, clipOrigin);
    if (clip.w <= 0.0f || clip.z <= 0.0f) break;
    float invW = rcp(clip.w);
    float2 rayPixel = float2(mad(clip.x * invW, 0.5f, 0.5f), mad(clip.y * invW, -0.5f, 0.5f)) * _bufferSizeAndInvSize.xy;
    if (any(rayPixel < 0.0f) || any(rayPixel >= _bufferSizeAndInvSize.xy)) break;
    int2 texel = int2(rayPixel);
    float rayDepth = _nearFarProj.x * clip.w / clip.z;
    float bias = pixels * depthCode;
    float softness = MICRO_SHADOW_PENUMBRA * distance;

    float behind;
    float footprint;
    bool foliage;
    bool body;
    float occlusion = MicroShadowTap(texel, rayPixel, rayDepth, origin, originDevice, planeGradient, pixelAngle, bias, softness, figureShare, behind, footprint, foliage, body);
    bool valid = footprint > 0.0f;
    float ramp = occlusion;
    float microFade = saturate(microReachPixels / stride - (float)(i - 1));
    float reachFade = body ? saturate(reachPixels / stride - (float)(i - 1)) : microFade;
    run = (behind > 0.0f) ? (run + stride) : 0.0f;
    float solid = min(body ? bodyThickness : thickness, max(run * (foliage ? foliagePerPixel : MICRO_SHADOW_THICKNESS_PER_PIXEL), 1.0f) * footprint);
    occlusion *= saturate(2.0f - behind / max(solid, 1e-6f)) * reachFade;
    coverTotal += microFade;
    if (medium && foliage) {
      cover += ramp * saturate(2.0f - behind / clump) * microFade;
      occlusion = 0.0f;
    }
    if (crossing && valid && previousValid && !foliage && i >= 2 && occlusion < 0.99f) {
      bool emerged = previousRamp > 0.0f && behind < 0.0f;
      bool entered = previousBehind < 0.0f && ramp > 0.0f;
      if (emerged || entered) {
        uint packed = __3__36__0__0__g_sceneNormal.Load(int3(texel, 0)).x;
        float3 normal = normalize(float3((float)(packed & 1023u), (float)((packed >> 10) & 1023u), (float)((packed >> 20) & 1023u)) * 0.0019569471f - 1.0f);
        float3 rayWorld = world.xyz + lightDirection * distance;
        float rayLength = max(length(rayWorld), 1e-6f);
        float facing = -dot(normal, rayWorld) / rayLength;  // above zero: the surface is turned to the camera
        float toLight = dot(normal, lightDirection);
        float along = abs(behind) * rayLength / max(rayDepth, 1e-6f);  // from the ray point to the surface along the view ray
        float height = along * facing;                                 // the ray point's distance from the surface plane
        float gained = abs(toLight) * stepWorld;                       // what one step changes that distance by
        float sideways = along * sqrt(saturate(1.0f - facing * facing));
        bool rightSide = emerged ? (toLight > 0.05f) : (toLight < -0.05f);
        if (rightSide && facing > 0.1f && height < gained * MICRO_SHADOW_CROSSING_TOLERANCE && sideways * facing <= (stride + 1.0f) * footprint) {
          float crossingFade = (crossingFar || body) ? saturate(reachPixels / stride - (float)(i - 1)) : microFade;
          occlusion = max(occlusion, crossingFade * crossingShare);
        }
      }
    }
    previousBehind = behind;
    previousRamp = ramp;
    previousValid = valid;
    light *= 1.0f - occlusion * (foliage ? foliageWeight : sampleWeight);
    if (light <= 0.02f) {
      light = 0.0f;
      break;
    }
  }

  float4 lightColor = light;
  if (medium && coverTotal > 0.0f) {
    float opticalDepth = (strong ? MICRO_SHADOW_MEDIUM_DENSITY_STRONG : MICRO_SHADOW_MEDIUM_DENSITY) * (1.0f - casterShare) * cover / coverTotal;
    float3 share = (MICRO_SHADOW_LAB_TINT != 0.f) ? MICRO_SHADOW_MEDIUM_TINT : 1.0f;
    lightColor *= float4(exp(-opticalDepth * share), exp(-opticalDepth));
  }
  float strength = (MICRO_SHADOW_STRENGTH == MICRO_SHADOW_STRENGTH_SUBTLE) ? 0.6f : 1.0f;
  return min(contactShadow, 1.0f - (1.0f - lightColor) * rangeFade * strength);
}

float ApplyContactMicroDetailShadow(float contactShadow, float lit, float2 pixel, float linearDepth, int stencil) {
  return ApplyContactMicroDetailShadowColor(contactShadow, lit, pixel, linearDepth, stencil).a;
}

// Test: cast shadows of people where the game gives them none. With ray traced sun shadows on, the game ray traces
// people only close to the camera (about 24 m, measured in a town street) and its near shadow maps are empty, so
// further out a person has a contact shadow and nothing else. Here a ray is marched from the receiver toward the sun
// in even world steps and only pixels of people (body and cloth classes) count as casters, so walls and ground can
// never cast through it. Receivers are everything except people themselves.
static const float FIGURE_SHADOW_START = 16.0f;
static const float FIGURE_SHADOW_START_RANGE = 6.0f;
// The last eighth of the range fades out.
static const float FIGURE_SHADOW_END_SHARE = 0.125f;
static const float FIGURE_SHADOW_HEIGHT = 1.9f;
static const float FIGURE_SHADOW_REACH_MAX = 8.0f;
static const float FIGURE_SHADOW_THICKNESS = 0.3f;
static const float FIGURE_SHADOW_STEP = 0.14f;

// Classes only people and what they wear use: skin, armour and gear (51 to 65, 67) and cloth (33, 53): the game's people
// range 51 to 67 without 66.
bool FigureCasterClass(uint id) {
  return (id >= 51u && id <= 65u) || id == 67u || id == 33u || id == 53u;
}

// Class 66 is hair, and also leaves. A pixel of it counts as part of a person when a pixel a quarter of a metre to
// either side, above or below belongs to one: seen from above a head is mostly hair, and without it the far half of a
// person's shadow is missing.
bool FigureHairPixel(int2 at, float footprint) {
  int reach = (int)clamp(0.25f / max(footprint, 1e-4f), 2.0f, 24.0f);
  int2 limit = int2(_bufferSizeAndInvSize.xy) - 1;
  uint below = (__3__36__0__0__g_depthStencil.Load(int3(clamp(at + int2(0, reach), 0, limit), 0)).x >> 24) & 127u;
  uint left = (__3__36__0__0__g_depthStencil.Load(int3(clamp(at - int2(reach, 0), 0, limit), 0)).x >> 24) & 127u;
  uint right = (__3__36__0__0__g_depthStencil.Load(int3(clamp(at + int2(reach, 0), 0, limit), 0)).x >> 24) & 127u;
  uint above = (__3__36__0__0__g_depthStencil.Load(int3(clamp(at - int2(0, reach), 0, limit), 0)).x >> 24) & 127u;
  return FigureCasterClass(below) || FigureCasterClass(left) || FigureCasterClass(right) || FigureCasterClass(above);
}

float ApplyFigureCastShadow(float value, float lit, float2 pixel, int stencil) {
  uint rangeStep = (uint)MICRO_SHADOW_LAB_PEOPLE_RANGE;
  if (rangeStep == 0u || lit <= 0.02f) {
    return value;
  }
  // People do not receive it (it would darken them with their own pixels), nor does hair or leaf.
  uint receiver = (uint)stencil;
  if (FigureCasterClass(receiver) || receiver == 66u) {
    return value;
  }
  int2 origin = int2(pixel);
  float originDevice = MicroShadowDeviceDepth(__3__36__0__0__g_depthStencil.Load(int3(origin, 0)).x);
  if (originDevice < 1e-7f || originDevice >= 1.0f) {
    return value;
  }
  float3 lightDirection = ((_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y)) ? _sunDirection.xyz : _moonDirection.xyz;
  float4 ndc = float4(mad((pixel.x + 0.5f) * _bufferSizeAndInvSize.z, 2.0f, -1.0f),
                      mad((pixel.y + 0.5f) * _bufferSizeAndInvSize.w, -2.0f, 1.0f), originDevice, 1.0f);
  float4 world = float4(float3(dot(_invViewProjRelative[0], ndc), dot(_invViewProjRelative[1], ndc), dot(_invViewProjRelative[2], ndc))
                            / dot(_invViewProjRelative[3], ndc),
                        1.0f);
  float4 clipOrigin = float4(dot(_viewProjRelative[0], world), dot(_viewProjRelative[1], world),
                             dot(_viewProjRelative[2], world), dot(_viewProjRelative[3], world));
  float4 clipLight = float4(dot(_viewProjRelative[0].xyz, lightDirection), dot(_viewProjRelative[1].xyz, lightDirection),
                            dot(_viewProjRelative[2].xyz, lightDirection), dot(_viewProjRelative[3].xyz, lightDirection));
  if (clipOrigin.w <= 0.0f) {
    return value;
  }
  // Where the pass ends, by step of the range row.
  static const float rangeEnds[8] = {0.0f, 48.0f, 64.0f, 96.0f, 128.0f, 192.0f, 256.0f, 512.0f};
  float rangeEnd = rangeEnds[rangeStep];
  float cameraDistance = length(world.xyz);
  float fade = saturate((rangeEnd - cameraDistance) / (rangeEnd * FIGURE_SHADOW_END_SHARE));
  if (MICRO_SHADOW_LAB_PEOPLE_NEAR == 0.f) {
    fade *= saturate((cameraDistance - FIGURE_SHADOW_START) / FIGURE_SHADOW_START_RANGE);
  }
  [branch]
  if (fade <= 0.01f) {
    return value;
  }
  // How much of a standing person a view ray can pass through: little when looking level, more from above.
  float viewUp = abs(world.y) / max(cameraDistance, 1e-3f);
  float bodyDepth = clamp(min(FIGURE_SHADOW_HEIGHT / max(viewUp, 1e-3f), FIGURE_SHADOW_THICKNESS / max(sqrt(saturate(1.0f - viewUp * viewUp)), 1e-3f)),
                          FIGURE_SHADOW_THICKNESS, 2.0f);
  // How solid the shadow is, by step of the darkness row: the soft edge narrows and the result is scaled up.
  static const float darkGains[4] = {1.0f, 1.5f, 2.5f, 4.0f};
  float gain = darkGains[(uint)MICRO_SHADOW_LAB_PEOPLE_DARK];
  float pixelAngle = 2.0f / (_bufferSizeAndInvSize.x * abs(_proj[0].x));
  // The ray is as long as a person's shadow on level ground; steps are never finer than a pixel at the receiver.
  float reach = min(FIGURE_SHADOW_HEIGHT / max(lightDirection.y, 0.2f), FIGURE_SHADOW_REACH_MAX);
  float stepLength = max(FIGURE_SHADOW_STEP, cameraDistance * pixelAngle);
  float count = clamp(ceil(reach / stepLength), 12.0f, (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL) ? 64.0f : 40.0f);
  float stepWorld = reach / count;
  float jitter = frac(52.9829189f * frac(dot(pixel, float2(0.06711056f, 0.00583715f))));
  float light = 1.0f;
  int steps = (int)count;
  [loop]
  for (int i = 0; i < steps; i++) {
    float distance = stepWorld * ((float)i + 0.25f + jitter);
    float4 clip = mad(clipLight, distance, clipOrigin);
    if (clip.w <= 0.0f || clip.z <= 0.0f) break;
    float invW = rcp(clip.w);
    float2 rayPixel = float2(mad(clip.x * invW, 0.5f, 0.5f), mad(clip.y * invW, -0.5f, 0.5f)) * _bufferSizeAndInvSize.xy;
    if (any(rayPixel < 0.0f) || any(rayPixel >= _bufferSizeAndInvSize.xy)) break;
    uint raw = __3__36__0__0__g_depthStencil.Load(int3(int2(rayPixel), 0)).x;
    uint id = (raw >> 24) & 127u;
    bool person = FigureCasterClass(id);
    if (!person && id != 66u) continue;
    float device = MicroShadowDeviceDepth(raw);
    if (device < 1e-7f || device >= 1.0f) continue;
    float sceneDepth = _nearFarProj.x / device;
    float footprint = sceneDepth * pixelAngle;
    [branch]
    if (!person) {
      person = FigureHairPixel(int2(rayPixel), footprint);
    }
    if (!person) continue;
    float rayDepth = _nearFarProj.x * clip.w / clip.z;
    float behind = rayDepth - sceneDepth;  // positive: the ray is behind the person's visible surface
    float occlusion = saturate((behind + footprint) / (2.0f * footprint + MICRO_SHADOW_PENUMBRA * distance / gain))
                      * saturate((bodyDepth - behind) / (0.5f * bodyDepth));
    light *= 1.0f - occlusion;
    if (light <= 0.02f) {
      light = 0.0f;
      break;
    }
  }
  return min(value, 1.0f - saturate((1.0f - light) * gain) * fade);
}

#endif
