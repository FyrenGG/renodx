struct RAYTRACING_INSTANCE_DESC {
  float Transform[3][4];
  uint RAYTRACING_INSTANCE_DESC_048;
  uint RAYTRACING_INSTANCE_DESC_052;
  uint64_t AccelerationStructure;
};


RWStructuredBuffer<RAYTRACING_INSTANCE_DESC> __3__39__0__1__g_raytracingInstatnceDescUAV : register(u1, space39);

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _rayOrigin : packoffset(c000.x);
  uint4 _raytracingVisibilityParams : packoffset(c001.x);
  uint _visibilityCount : packoffset(c002.x);
};

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(256, 1, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _6;
  float _51;
  float _52;
  float _53;
  float _63;
  float _64;
  float _65;
  float _11;
  float _13;
  float _15;
  float _17;
  float _19;
  float _21;
  float _23;
  float _25;
  float _27;
  float _29;
  float _31;
  float _33;
  int _35;
  int _37;
  int64_t _39;
  float _41;
  bool _42;
  float _44;
  float _45;
  float _46;
  bool _54;
  float _56;
  float _57;
  float _58;
  int _75;
  int _78;
  int _82;
  _6 = _visibilityCount;
  if ((uint)(int)(SV_DispatchThreadID.x) < (uint)_6) {
    _11 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0][0];
    _13 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0][1];
    _15 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0][2];
    _17 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0][3];
    _19 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1][0];
    _21 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1][1];
    _23 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1][2];
    _25 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1][3];
    _27 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2][0];
    _29 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2][1];
    _31 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2][2];
    _33 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2][3];
    _35 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].RAYTRACING_INSTANCE_DESC_048;
    _37 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].RAYTRACING_INSTANCE_DESC_052;
    _39 = __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].AccelerationStructure;
    _41 = _rayOrigin.w;
    _42 = (_41 > 0.0f);
    if (_42) {
      _44 = _rayOrigin.x;
      _45 = _rayOrigin.y;
      _46 = _rayOrigin.z;
      _51 = (_17 - _44);
      _52 = (_25 - _45);
      _53 = (_33 - _46);
    } else {
      _51 = _17;
      _52 = _25;
      _53 = _33;
    }
    _54 = ((int)_35 < (int)0);
    if (!_42) {
      _56 = _rayOrigin.x;
      _57 = _rayOrigin.y;
      _58 = _rayOrigin.z;
      _63 = (_51 - _56);
      _64 = (_52 - _57);
      _65 = (_53 - _58);
    } else {
      _63 = _51;
      _64 = _52;
      _65 = _53;
    }
    _75 = _raytracingVisibilityParams.x;
    _78 = select((sqrt(((_64 * _64) + (_63 * _63)) + (_65 * _65)) > 150.0f), 0, (_35 & -16777216));
    _82 = (int)(select((_75 == 0), select(_54, -2147483648, _78), select(_54, _78, -2147483648))) | (int)(_35 & 16777215);
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0] = _11;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1] = _13;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2] = _15;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[3] = _51;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[4] = _19;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[5] = _21;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[6] = _23;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[7] = _52;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[8] = _27;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[9] = _29;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[10] = _31;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[11] = _53;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].RAYTRACING_INSTANCE_DESC_048 = _82;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].RAYTRACING_INSTANCE_DESC_052 = _37;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].AccelerationStructure = _39;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[0] = _11;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[1] = _13;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[2] = _15;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[3] = _51;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[4] = _19;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[5] = _21;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[6] = _23;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[7] = _52;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[8] = _27;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[9] = _29;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[10] = _31;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)].Transform[11] = _53;
    RAYTRACING_INSTANCE_DESC __struct_store_0;
    __struct_store_0.RAYTRACING_INSTANCE_DESC_048 = _82;
    __struct_store_0.RAYTRACING_INSTANCE_DESC_052 = _37;
    __struct_store_0.AccelerationStructure = _39;
    __3__39__0__1__g_raytracingInstatnceDescUAV[(int)(SV_DispatchThreadID.x)] = __struct_store_0;
  }
}
