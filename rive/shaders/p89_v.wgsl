struct UBO {
    u: array<vec4<f32>, 8>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> position_1: vec3<f32>;
var<private> u: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e6 = x_1;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e11 = x_1;
    return (sign(_e6) * log((abs(_e8) + sqrt(((_e10 * _e11) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e6 = p_1;
    let _e9 = p_1;
    return vec2<f32>(_e6.x, (1f - _e9.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e7 = x_3;
    (*i) = trunc(_e7);
    let _e9 = x_3;
    let _e10 = (*i);
    return (_e9 - _e10);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e8 = p_3;
    let _e12 = p_3;
    let _e16 = p_3;
    let _e19 = p_3;
    let _e24 = p_3;
    return (vec3<f32>(((_e8.x - 892.5f) * _e12.z), ((440.5f - _e16.y) * _e19.z), (-1155f * _e24.z)) / vec3(1155f));
}

fn main_1() {
    let _e6 = position_1;
    u = (_e6.xy * 170f);
    let _e11 = projectionMatrix;
    let _e12 = modelViewMatrix;
    let _e15 = u;
    let _e19 = u;
    let _e24 = put(vec3<f32>((936.7f + _e15.x), (71.2f + _e19.y), 3.42f));
    gl_Position = ((_e11 * _e12) * vec4<f32>(_e24.x, _e24.y, _e24.z, 1f));
    return;
}

fn main_2() {
    let _e9 = global.u[0];
    let _e12 = global.u[1];
    let _e15 = global.u[2];
    let _e18 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e9.x, _e9.y, _e9.z, _e9.w), vec4<f32>(_e12.x, _e12.y, _e12.z, _e12.w), vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w));
    let _e42 = global.u[4];
    let _e45 = global.u[5];
    let _e48 = global.u[6];
    let _e51 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w));
    main_1();
    let _e74 = gl_Position;
    let _e76 = gl_Position;
    gl_Position.z = ((_e74.z + _e76.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e13 = u;
    let _e15 = gl_Position;
    return VertexOutput(_e13, _e15);
}
