struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) c: vec3<f32>,
    @location(1) v: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> uS: f32;
var<private> position_1: vec3<f32>;
var<private> q_1: vec3<f32>;
var<private> col_1: vec3<f32>;
var<private> w_1: vec2<f32>;
var<private> c: vec3<f32>;
var<private> v: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e14 = x_1;
    return (sign(_e9) * log((abs(_e11) + sqrt(((_e13 * _e14) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e9 = p_1;
    let _e12 = p_1;
    return vec2<f32>(_e9.x, (1f - _e12.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e10 = x_3;
    (*i) = trunc(_e10);
    let _e12 = x_3;
    let _e13 = (*i);
    return (_e12 - _e13);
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
    var k: f32;

    let _e14 = q_1;
    k = (1f - _e14.y);
    let _e18 = k;
    let _e19 = k;
    k = (_e18 * _e19);
    let _e21 = col_1;
    c = _e21;
    let _e22 = q_1;
    v = _e22.xy;
    let _e25 = projectionMatrix;
    let _e26 = modelViewMatrix;
    let _e28 = position_1;
    let _e29 = uA;
    let _e30 = uT;
    let _e33 = w_1;
    let _e39 = uT;
    let _e42 = w_1;
    let _e55 = k;
    let _e57 = w_1;
    let _e61 = put((_e28 + (((_e29 * vec3<f32>(((sin(((_e30 * 1.15f) + _e33.y)) * 7f) + (sin(((_e39 * 2.3f) + (_e42.y * 1.7f))) * 2f)), 0f, 0f)) * _e55) * _e57.x)));
    gl_Position = ((_e25 * _e26) * vec4<f32>(_e61.x, _e61.y, _e61.z, 1f));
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
fn main(@location(0) position: vec3<f32>, @location(1) q: vec3<f32>, @location(2) col: vec3<f32>, @location(3) w: vec2<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    col_1 = col;
    w_1 = w;
    main_2();
    let _e33 = c;
    let _e35 = v;
    let _e37 = gl_Position;
    return VertexOutput(_e33, _e35, _e37);
}
