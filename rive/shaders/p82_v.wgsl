struct UBO {
    u: array<vec4<f32>, 8>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) s: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> position_1: vec3<f32>;
var<private> iA_1: vec4<f32>;
var<private> u: vec2<f32>;
var<private> s: f32;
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
    let _e10 = p_3;
    let _e14 = p_3;
    let _e18 = p_3;
    let _e21 = p_3;
    let _e26 = p_3;
    return (vec3<f32>(((_e10.x - 892.5f) * _e14.z), ((440.5f - _e18.y) * _e21.z), (-1155f * _e26.z)) / vec3(1155f));
}

fn main_1() {
    let _e8 = position_1;
    let _e10 = iA_1;
    u = (_e8.xy * _e10.w);
    let _e13 = iA_1;
    s = _e13.w;
    let _e16 = projectionMatrix;
    let _e17 = modelViewMatrix;
    let _e19 = iA_1;
    let _e21 = u;
    let _e22 = (_e19.xy + _e21);
    let _e23 = iA_1;
    let _e28 = put(vec3<f32>(_e22.x, _e22.y, _e23.z));
    gl_Position = ((_e16 * _e17) * vec4<f32>(_e28.x, _e28.y, _e28.z, 1f));
    return;
}

fn main_2() {
    let _e11 = global.u[0];
    let _e14 = global.u[1];
    let _e17 = global.u[2];
    let _e20 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e11.x, _e11.y, _e11.z, _e11.w), vec4<f32>(_e14.x, _e14.y, _e14.z, _e14.w), vec4<f32>(_e17.x, _e17.y, _e17.z, _e17.w), vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w));
    let _e44 = global.u[4];
    let _e47 = global.u[5];
    let _e50 = global.u[6];
    let _e53 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w));
    main_1();
    let _e76 = gl_Position;
    let _e78 = gl_Position;
    gl_Position.z = ((_e76.z + _e78.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    main_2();
    let _e19 = u;
    let _e21 = s;
    let _e23 = gl_Position;
    return VertexOutput(_e19, _e21, _e23);
}
