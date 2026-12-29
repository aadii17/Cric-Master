struct UBO {
    u: array<vec4<f32>, 8>,
}

struct VertexOutput {
    @location(0) c: vec3<f32>,
    @location(1) u: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
@group(1) @binding(0)
var T_b: texture_2d<f32>;
@group(1) @binding(1)
var S_b: sampler;
var<private> position_1: vec3<f32>;
var<private> col_q_1: vec4<f32>;
var<private> tu_1: vec2<f32>;
var<private> c_2: vec3<f32>;
var<private> u: vec2<f32>;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e13 = c_1;
    let _e26 = c_1;
    let _e29 = mix((_e8.xyz / vec3(12.92f)), pow(((_e13.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e26.xyz));
    let _e30 = c_1;
    return vec4<f32>(_e29.x, _e29.y, _e29.z, _e30.w);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e13 = p_3;
    let _e17 = p_3;
    let _e21 = p_3;
    let _e24 = p_3;
    let _e29 = p_3;
    return (vec3<f32>(((_e13.x - 892.5f) * _e17.z), ((440.5f - _e21.y) * _e24.z), (-1155f * _e29.z)) / vec3(1155f));
}

fn main_1() {
    let _e11 = col_q_1;
    let _e13 = col_q_1;
    c_2 = ((_e11.xyz * _e13.xyz) * 1.7f);
    let _e18 = tu_1;
    u = _e18;
    let _e20 = projectionMatrix;
    let _e21 = modelViewMatrix;
    let _e23 = position_1;
    let _e24 = put(_e23);
    gl_Position = ((_e20 * _e21) * vec4<f32>(_e24.x, _e24.y, _e24.z, 1f));
    return;
}

fn main_2() {
    let _e14 = global.u[0];
    let _e17 = global.u[1];
    let _e20 = global.u[2];
    let _e23 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e14.x, _e14.y, _e14.z, _e14.w), vec4<f32>(_e17.x, _e17.y, _e17.z, _e17.w), vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w), vec4<f32>(_e23.x, _e23.y, _e23.z, _e23.w));
    let _e47 = global.u[4];
    let _e50 = global.u[5];
    let _e53 = global.u[6];
    let _e56 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w));
    main_1();
    let _e79 = gl_Position;
    let _e81 = gl_Position;
    gl_Position.z = ((_e79.z + _e81.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) col_q: vec4<f32>, @location(2) tu: vec2<f32>) -> VertexOutput {
    position_1 = position;
    col_q_1 = col_q;
    tu_1 = tu;
    main_2();
    let _e27 = c_2;
    let _e29 = u;
    let _e31 = gl_Position;
    return VertexOutput(_e27, _e29, _e31);
}
