#include "../shared.h"

struct RAYTRACING_INSTANCE_DESC {
  float Transform[3][4];           // rows of a 3x4 matrix, translation in column 3
  uint InstanceIdAndMask;          // id in bits 0..23, instance mask in bits 24..31
  uint HitGroupOffsetAndFlags;
  uint64_t AccelerationStructure;  // address of the bottom level structure
};

RWStructuredBuffer<RAYTRACING_INSTANCE_DESC> __3__39__0__1__g_raytracingInstatnceDescUAV : register(u1, space39);

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _rayOrigin : packoffset(c000.x);
  uint4 _raytracingVisibilityParams : packoffset(c001.x);
  uint _visibilityCount : packoffset(c002.x);
};

[numthreads(256, 1, 1)]
void main(uint3 SV_DispatchThreadID : SV_DispatchThreadID) {
  uint index = SV_DispatchThreadID.x;
  if (index < _visibilityCount) {
    RAYTRACING_INSTANCE_DESC desc = __3__39__0__1__g_raytracingInstatnceDescUAV[index];

    float3 position = float3(desc.Transform[0][3], desc.Transform[1][3], desc.Transform[2][3]);
    bool rebase = (_rayOrigin.w > 0.0f);
    if (rebase) {
      position -= _rayOrigin.xyz;
    }
    float3 from_origin = position;
    if (!rebase) {
      from_origin -= _rayOrigin.xyz;
    }

    // RenoDX: >>> [Patch: RayTracedShadowDistance]
    // Description: the row Building Shadow Distance picks the range. Step 0 is the game's 150.
    float range = RT_VISIBILITY_RANGE;
    uint mask = desc.InstanceIdAndMask & 0xFF000000u;
    bool hasSpecialMask = (mask & 0x80000000u) != 0u;
    bool forceSpecialMask = (_raytracingVisibilityParams.x == 0u) == hasSpecialMask;
    uint distanceMask = (range > 0.f && length(from_origin) > range) ? 0u : mask;
    desc.InstanceIdAndMask = (desc.InstanceIdAndMask & 0x00FFFFFFu) | (forceSpecialMask ? 0x80000000u : distanceMask);
    // RenoDX: <<< [Patch: RayTracedShadowDistance]

    desc.Transform[0][3] = position.x;
    desc.Transform[1][3] = position.y;
    desc.Transform[2][3] = position.z;
    __3__39__0__1__g_raytracingInstatnceDescUAV[index] = desc;
  }
}
