struct UBO {
    u: array<vec4<f32>, 16>,
}

struct VertexOutput {
    @location(0) w: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> g: vec3<f32>;
var<private> position_1: vec3<f32>;
var<private> w: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e16 = x_1;
    return (sign(_e11) * log((abs(_e13) + sqrt(((_e15 * _e16) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e11 = p_1;
    let _e14 = p_1;
    return vec2<f32>(_e11.x, (1f - _e14.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e12 = x_3;
    (*i) = trunc(_e12);
    let _e14 = x_3;
    let _e15 = (*i);
    return (_e14 - _e15);
}

fn main_1() {
    let _e11 = modelMatrix;
    let _e12 = position_1;
    w = (_e11 * vec4<f32>(_e12.x, _e12.y, _e12.z, 1f)).xyz;
    let _e21 = projectionMatrix;
    let _e22 = viewMatrix;
    let _e24 = w;
    gl_Position = ((_e21 * _e22) * vec4<f32>(_e24.x, _e24.y, _e24.z, 1f));
    return;
}

fn main_2() {
    let _e14 = global.u[0];
    let _e17 = global.u[1];
    let _e20 = global.u[2];
    let _e23 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e14.x, _e14.y, _e14.z, _e14.w), vec4<f32>(_e17.x, _e17.y, _e17.z, _e17.w), vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w), vec4<f32>(_e23.x, _e23.y, _e23.z, _e23.w));
    let _e47 = global.u[4];
    let _e50 = global.u[5];
    let _e53 = global.u[6];
    let _e56 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w));
    let _e80 = global.u[8];
    let _e83 = global.u[9];
    let _e86 = global.u[10];
    let _e89 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e80.x, _e80.y, _e80.z, _e80.w), vec4<f32>(_e83.x, _e83.y, _e83.z, _e83.w), vec4<f32>(_e86.x, _e86.y, _e86.z, _e86.w), vec4<f32>(_e89.x, _e89.y, _e89.z, _e89.w));
    main_1();
    let _e112 = gl_Position;
    let _e114 = gl_Position;
    gl_Position.z = ((_e112.z + _e114.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e23 = w;
    let _e25 = gl_Position;
    return VertexOutput(_e23, _e25);
}
