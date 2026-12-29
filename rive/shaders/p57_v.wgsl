struct UBO {
    u: array<vec4<f32>, 15>,
}

struct VertexOutput {
    @location(0) d: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> c: vec3<f32>;
var<private> hi: vec3<f32>;
var<private> lo: vec3<f32>;
var<private> sd: vec3<f32>;
var<private> n: f32;
var<private> wm: f32;
var<private> gl: f32;
var<private> du: f32;
@group(1) @binding(0)
var T_p: texture_2d<f32>;
@group(1) @binding(1)
var S_p: sampler;
var<private> position_1: vec3<f32>;
var<private> d: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e22 = x_1;
    let _e23 = x_1;
    return (sign(_e18) * log((abs(_e20) + sqrt(((_e22 * _e23) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e18 = p_1;
    let _e21 = p_1;
    return vec2<f32>(_e18.x, (1f - _e21.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e19 = x_3;
    (*i) = trunc(_e19);
    let _e21 = x_3;
    let _e22 = (*i);
    return (_e21 - _e22);
}

fn main_1() {
    let _e18 = position_1;
    d = _e18;
    let _e20 = projectionMatrix;
    let _e21 = modelViewMatrix;
    let _e23 = position_1;
    gl_Position = ((_e20 * _e21) * vec4<f32>(_e23.x, _e23.y, _e23.z, 1f));
    return;
}

fn main_2() {
    let _e21 = global.u[0];
    let _e24 = global.u[1];
    let _e27 = global.u[2];
    let _e30 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w), vec4<f32>(_e30.x, _e30.y, _e30.z, _e30.w));
    let _e54 = global.u[4];
    let _e57 = global.u[5];
    let _e60 = global.u[6];
    let _e63 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w), vec4<f32>(_e63.x, _e63.y, _e63.z, _e63.w));
    main_1();
    let _e86 = gl_Position;
    let _e88 = gl_Position;
    gl_Position.z = ((_e86.z + _e88.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e37 = d;
    let _e39 = gl_Position;
    return VertexOutput(_e37, _e39);
}
