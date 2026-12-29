struct UBO {
    u: array<vec4<f32>, 12>,
}

struct VertexOutput {
    @location(0) v: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uM: mat3x3<f32>;
var<private> uB: f32;
var<private> position_1: vec3<f32>;
var<private> q_1: vec3<f32>;
var<private> v: vec3<f32>;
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
    let _e11 = p_3;
    let _e15 = p_3;
    let _e19 = p_3;
    let _e22 = p_3;
    let _e27 = p_3;
    return (vec3<f32>(((_e11.x - 892.5f) * _e15.z), ((440.5f - _e19.y) * _e22.z), (-1155f * _e27.z)) / vec3(1155f));
}

fn main_1() {
    let _e9 = q_1;
    v = _e9;
    let _e11 = projectionMatrix;
    let _e12 = modelViewMatrix;
    let _e14 = uM;
    let _e15 = position_1;
    let _e17 = position_1;
    let _e19 = q_1;
    let _e21 = q_1;
    let _e24 = uB;
    let _e30 = (_e14 * vec3<f32>(_e15.x, (_e17.y + ((_e19.x * _e21.y) * _e24)), 1f)).xy;
    let _e31 = position_1;
    let _e36 = put(vec3<f32>(_e30.x, _e30.y, _e31.z));
    gl_Position = ((_e11 * _e12) * vec4<f32>(_e36.x, _e36.y, _e36.z, 1f));
    return;
}

fn main_2() {
    let _e12 = global.u[0];
    let _e15 = global.u[1];
    let _e18 = global.u[2];
    let _e21 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e12.x, _e12.y, _e12.z, _e12.w), vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w));
    let _e45 = global.u[4];
    let _e48 = global.u[5];
    let _e51 = global.u[6];
    let _e54 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w));
    let _e78 = global.u[8];
    let _e79 = _e78.xyz;
    let _e82 = global.u[9];
    let _e83 = _e82.xyz;
    let _e86 = global.u[10];
    let _e87 = _e86.xyz;
    uM = mat3x3<f32>(vec3<f32>(_e79.x, _e79.y, _e79.z), vec3<f32>(_e83.x, _e83.y, _e83.z), vec3<f32>(_e87.x, _e87.y, _e87.z));
    let _e103 = global.u[11];
    uB = _e103.x;
    main_1();
    let _e106 = gl_Position;
    let _e108 = gl_Position;
    gl_Position.z = ((_e106.z + _e108.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec3<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    main_2();
    let _e21 = v;
    let _e23 = gl_Position;
    return VertexOutput(_e21, _e23);
}
