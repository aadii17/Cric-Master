struct UBO {
    u: array<vec4<f32>, 14>,
}

struct VertexOutput {
    @location(0) vq: vec2<f32>,
    @location(1) va: vec4<f32>,
    @location(2) v0_: vec3<f32>,
    @location(3) v1_: vec3<f32>,
    @location(4) dp: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> position_1: vec3<f32>;
var<private> q_1: vec2<f32>;
var<private> a_1: vec4<f32>;
var<private> c0_1: vec3<f32>;
var<private> c1_1: vec3<f32>;
var<private> vq: vec2<f32>;
var<private> va: vec4<f32>;
var<private> v0_: vec3<f32>;
var<private> v1_: vec3<f32>;
var<private> dp: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e15 = x_1;
    return (sign(_e10) * log((abs(_e12) + sqrt(((_e14 * _e15) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e10 = p_1;
    let _e13 = p_1;
    return vec2<f32>(_e10.x, (1f - _e13.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e11 = x_3;
    (*i) = trunc(_e11);
    let _e13 = x_3;
    let _e14 = (*i);
    return (_e13 - _e14);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e20 = x_5;
    let _e21 = uBend;
    u = ((_e20 - _e21.x) - 4f);
    let _e27 = uBend;
    let _e31 = u;
    let _e32 = u;
    let _e33 = u;
    return ((_e27.y * 0.0535f) * (_e31 + sqrt(((_e32 * _e33) + 16f))));
}

fn main_1() {
    var w: vec4<f32>;
    var v: vec4<f32>;

    let _e18 = q_1;
    vq = _e18;
    let _e19 = a_1;
    va = _e19;
    let _e20 = c0_1;
    v0_ = _e20;
    let _e21 = c1_1;
    v1_ = _e21;
    let _e22 = modelMatrix;
    let _e23 = position_1;
    w = (_e22 * vec4<f32>(_e23.x, _e23.y, _e23.z, 1f));
    let _e31 = w;
    let _e33 = w;
    let _e35 = uT;
    let _e38 = w;
    let _e44 = uT;
    let _e47 = w;
    let _e56 = q_1;
    let _e59 = q_1;
    let _e62 = (_e33.xz + (((vec2<f32>(sin(((_e35 * 1.1f) + (_e38.x * 2f))), cos(((_e44 * 0.9f) + (_e47.z * 3f)))) * 0.012f) * _e56.x) * _e59.x));
    w.x = _e62.x;
    w.z = _e62.y;
    let _e68 = w;
    let _e70 = w;
    let _e72 = bendAt(_e70.x);
    w.z = (_e68.z - _e72);
    let _e74 = viewMatrix;
    let _e75 = w;
    v = (_e74 * _e75);
    let _e78 = v;
    dp = -(_e78.z);
    let _e82 = projectionMatrix;
    let _e83 = v;
    gl_Position = (_e82 * _e83);
    return;
}

fn main_2() {
    let _e21 = global.u[0];
    let _e24 = global.u[1];
    let _e27 = global.u[2];
    let _e30 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w), vec4<f32>(_e30.x, _e30.y, _e30.z, _e30.w));
    let _e54 = global.u[4];
    let _e57 = global.u[5];
    let _e60 = global.u[6];
    let _e63 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w), vec4<f32>(_e63.x, _e63.y, _e63.z, _e63.w));
    let _e87 = global.u[8];
    let _e90 = global.u[9];
    let _e93 = global.u[10];
    let _e96 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w), vec4<f32>(_e93.x, _e93.y, _e93.z, _e93.w), vec4<f32>(_e96.x, _e96.y, _e96.z, _e96.w));
    let _e120 = global.u[12];
    uT = _e120.x;
    let _e124 = global.u[12];
    uBend = _e124.zw;
    main_1();
    let _e127 = gl_Position;
    let _e129 = gl_Position;
    gl_Position.z = ((_e127.z + _e129.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec2<f32>, @location(2) a: vec4<f32>, @location(3) c0_: vec3<f32>, @location(4) c1_: vec3<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    a_1 = a;
    c0_1 = c0_;
    c1_1 = c1_;
    main_2();
    let _e45 = vq;
    let _e47 = va;
    let _e49 = v0_;
    let _e51 = v1_;
    let _e53 = dp;
    let _e55 = gl_Position;
    return VertexOutput(_e45, _e47, _e49, _e51, _e53, _e55);
}
