struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) c: vec3<f32>,
    @location(1) v: vec3<f32>,
    @location(2) s: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> position_1: vec3<f32>;
var<private> q_1: vec3<f32>;
var<private> col_1: vec3<f32>;
var<private> c: vec3<f32>;
var<private> v: vec3<f32>;
var<private> s: f32;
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
    let _e14 = p_3;
    let _e18 = p_3;
    let _e22 = p_3;
    let _e25 = p_3;
    let _e30 = p_3;
    return (vec3<f32>(((_e14.x - 892.5f) * _e18.z), ((440.5f - _e22.y) * _e25.z), (-1155f * _e30.z)) / vec3(1155f));
}

fn main_1() {
    var a: f32;

    let _e12 = q_1;
    v = _e12;
    let _e13 = col_1;
    c = _e13;
    let _e14 = q_1;
    let _e18 = uT;
    a = ((_e14.x * 5.5f) - (_e18 * 4.6f));
    let _e23 = a;
    let _e25 = q_1;
    let _e28 = uA;
    s = ((cos(_e23) * _e25.x) * _e28);
    let _e31 = projectionMatrix;
    let _e32 = modelViewMatrix;
    let _e34 = position_1;
    let _e35 = a;
    let _e39 = q_1;
    let _e44 = a;
    let _e48 = uT;
    let _e55 = q_1;
    let _e60 = uA;
    let _e63 = put((_e34 + (vec3<f32>(((cos((_e35 * 0.7f)) * _e39.x) * 1.6f), (((sin(_e44) * 2.6f) + (sin((_e48 * 1.1f)) * 2f)) * _e55.x), 0f) * _e60)));
    gl_Position = ((_e31 * _e32) * vec4<f32>(_e63.x, _e63.y, _e63.z, 1f));
    return;
}

fn main_2() {
    let _e15 = global.u[0];
    let _e18 = global.u[1];
    let _e21 = global.u[2];
    let _e24 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w));
    let _e48 = global.u[4];
    let _e51 = global.u[5];
    let _e54 = global.u[6];
    let _e57 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w));
    let _e81 = global.u[8];
    uT = _e81.x;
    let _e85 = global.u[8];
    uA = _e85.y;
    main_1();
    let _e88 = gl_Position;
    let _e90 = gl_Position;
    gl_Position.z = ((_e88.z + _e90.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec3<f32>, @location(2) col: vec3<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    col_1 = col;
    main_2();
    let _e29 = c;
    let _e31 = v;
    let _e33 = s;
    let _e35 = gl_Position;
    return VertexOutput(_e29, _e31, _e33, _e35);
}
