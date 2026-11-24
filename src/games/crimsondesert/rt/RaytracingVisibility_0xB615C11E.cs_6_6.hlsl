#include "../shared.h"

// RaytracingVisibilityCS (cs_6_6), unchanged in the game since 1.12.0.
//
// What the game's shader does, for every record of the ray tracing instance list the engine has already filled:
//   - if _rayOrigin.w > 0: translation -= _rayOrigin.xyz (the list becomes relative to the ray origin);
//   - if the instance's pivot is more than 150 units from the ray origin: instance mask = 0, so no ray can hit it.
//     The record stays in the list. Nothing else is tested: no bounds, no cone, no level of detail.
// That 150 is the reach of everything ray traced on static geometry (sun shadows, ambient occlusion, sky
// visibility, reflections): buildings, trees and terrain further out are in the scene but hidden from rays.
//
// Hand-corrected from the structural decompile and checked against the game's DXIL listing: same loads, same branch
// pair on _rayOrigin.w, same compare, same stores (the game writes each record twice; one write is kept).

struct RAYTRACING_INSTANCE_DESC {
  float Transform[3][4];           // rows of a 3x4 matrix, translation in column 3
  uint InstanceIdAndMask;          // id in bits 0..23, instance mask in bits 24..31
  uint HitGroupOffsetAndFlags;
  uint64_t AccelerationStructure;  // address of the bottom level structure
};

RWStructuredBuffer<RAYTRACING_INSTANCE_DESC> __3__39__0__1__g_raytracingInstatnceDescUAV : register(u1, space39);

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _rayOrigin : packoffset(c000.x);
  uint _visibilityCount : packoffset(c001.x);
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
    if (range > 0.0f && length(from_origin) > range) {
      desc.InstanceIdAndMask &= 0x00FFFFFFu;
    }
    // RenoDX: <<< [Patch: RayTracedShadowDistance]

    desc.Transform[0][3] = position.x;
    desc.Transform[1][3] = position.y;
    desc.Transform[2][3] = position.z;
    __3__39__0__1__g_raytracingInstatnceDescUAV[index] = desc;
  }
}
