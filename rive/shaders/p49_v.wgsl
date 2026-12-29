struct UBO {
    u: array<vec4<f32>, 8>,
}

struct VertexOutput {
    @location(0) v: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
@group(1) @binding(0)
var T_tD: texture_2d<f32>;
@group(1) @binding(1)
var S_tD: sampler;
@group(1) @binding(2)
var T_tM: texture_2d<f32>;
@group(1) @binding(3)
var S_tM: sampler;
var<private> position_1: vec3<f32>;
var<private> v: vec2<f32>;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e15 = c_1;
    let _e28 = c_1;
    let _e31 = mix((_e10.xyz / vec3(12.92f)), pow(((_e15.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e28.xyz));
    let _e32 = c_1;
    return vec4<f32>(_e31.x, _e31.y, _e31.z, _e32.w);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e12 = p_3;
    let _e16 = p_3;
    let _e20 = p_3;
    let _e23 = p_3;
    let _e28 = p_3;
    return (vec3<f32>(((_e12.x - 892.5f) * _e16.z), ((440.5f - _e20.y) * _e23.z), (-1155f * _e28.z)) / vec3(1155f));
}

fn main_1() {
    let _e10 = position_1;
    v = _e10.xy;
    let _e13 = projectionMatrix;
    let _e14 = modelViewMatrix;
    let _e16 = position_1;
    let _e17 = put(_e16);
    gl_Position = ((_e13 * _e14) * vec4<f32>(_e17.x, _e17.y, _e17.z, 1f));
    return;
}

fn main_2() {
    let _e13 = global.u[0];
    let _e16 = global.u[1];
    let _e19 = global.u[2];
    let _e22 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e13.x, _e13.y, _e13.z, _e13.w), vec4<f32>(_e16.x, _e16.y, _e16.z, _e16.w), vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w));
    let _e46 = global.u[4];
    let _e49 = global.u[5];
    let _e52 = global.u[6];
    let _e55 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w), vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w));
    main_1();
    let _e78 = gl_Position;
    let _e80 = gl_Position;
    gl_Position.z = ((_e78.z + _e80.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e21 = v;
    let _e23 = gl_Position;
    return VertexOutput(_e21, _e23);
}
