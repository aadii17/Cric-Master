struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) c: vec3<f32>,
    @location(1) u: vec2<f32>,
    @location(2) a: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> position_1: vec3<f32>;
var<private> iA_1: vec4<f32>;
var<private> iB_1: vec2<f32>;
var<private> iC_1: vec3<f32>;
var<private> c: vec3<f32>;
var<private> u: vec2<f32>;
var<private> a: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e13 = x_1;
    return (sign(_e8) * log((abs(_e10) + sqrt(((_e12 * _e13) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e8 = p_1;
    let _e11 = p_1;
    return vec2<f32>(_e8.x, (1f - _e11.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    (*i) = trunc(_e9);
    let _e11 = x_3;
    let _e12 = (*i);
    return (_e11 - _e12);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e15 = p_3;
    let _e19 = p_3;
    let _e23 = p_3;
    let _e26 = p_3;
    let _e31 = p_3;
    return (vec3<f32>(((_e15.x - 892.5f) * _e19.z), ((440.5f - _e23.y) * _e26.z), (-1155f * _e31.z)) / vec3(1155f));
}

fn main_1() {
    let _e13 = iC_1;
    c = _e13;
    let _e14 = position_1;
    u = (_e14.xy * 2f);
    let _e18 = iB_1;
    let _e21 = uA;
    let _e24 = uT;
    let _e27 = iB_1;
    a = (_e18.x * (1f + ((_e21 * 0.5f) * sin(((_e24 * 1.4f) + _e27.y)))));
    let _e35 = projectionMatrix;
    let _e36 = modelViewMatrix;
    let _e38 = iA_1;
    let _e40 = uA;
    let _e41 = uT;
    let _e44 = iB_1;
    let _e50 = uT;
    let _e53 = iB_1;
    let _e62 = position_1;
    let _e64 = iA_1;
    let _e69 = ((_e38.xy + (_e40 * vec2<f32>((sin(((_e41 * 0.23f) + _e44.y)) * 9f), (cos(((_e50 * 0.31f) + _e53.y)) * 7f)))) + ((_e62.xy * _e64.w) * 1.5f));
    let _e70 = iA_1;
    let _e75 = put(vec3<f32>(_e69.x, _e69.y, _e70.z));
    gl_Position = ((_e35 * _e36) * vec4<f32>(_e75.x, _e75.y, _e75.z, 1f));
    return;
}

fn main_2() {
    let _e16 = global.u[0];
    let _e19 = global.u[1];
    let _e22 = global.u[2];
    let _e25 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e16.x, _e16.y, _e16.z, _e16.w), vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w));
    let _e49 = global.u[4];
    let _e52 = global.u[5];
    let _e55 = global.u[6];
    let _e58 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w));
    let _e82 = global.u[8];
    uT = _e82.x;
    let _e86 = global.u[8];
    uA = _e86.y;
    main_1();
    let _e89 = gl_Position;
    let _e91 = gl_Position;
    gl_Position.z = ((_e89.z + _e91.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>, @location(2) iB: vec2<f32>, @location(3) iC: vec3<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    iB_1 = iB;
    iC_1 = iC;
    main_2();
    let _e33 = c;
    let _e35 = u;
    let _e37 = a;
    let _e39 = gl_Position;
    return VertexOutput(_e33, _e35, _e37, _e39);
}
