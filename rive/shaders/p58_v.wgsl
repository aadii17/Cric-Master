struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) n: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> sp: vec2<f32>;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> position_1: vec3<f32>;
var<private> n: vec3<f32>;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e14 = c_1;
    let _e27 = c_1;
    let _e30 = mix((_e9.xyz / vec3(12.92f)), pow(((_e14.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e27.xyz));
    let _e31 = c_1;
    return vec4<f32>(_e30.x, _e30.y, _e30.z, _e31.w);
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
    let _e9 = position_1;
    n = _e9;
    let _e11 = projectionMatrix;
    let _e12 = modelViewMatrix;
    let _e15 = position_1;
    let _e21 = position_1;
    let _e27 = position_1;
    let _e33 = put(vec3<f32>((936.7f + (_e15.x * 37.4f)), (71.2f - (_e21.y * 36.6f)), (3.3f - (_e27.z * 0.1f))));
    gl_Position = ((_e11 * _e12) * vec4<f32>(_e33.x, _e33.y, _e33.z, 1f));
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
    main_1();
    let _e77 = gl_Position;
    let _e79 = gl_Position;
    gl_Position.z = ((_e77.z + _e79.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e19 = n;
    let _e21 = gl_Position;
    return VertexOutput(_e19, _e21);
}
