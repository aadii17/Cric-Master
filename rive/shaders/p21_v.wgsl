struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) l: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> h: f32;
var<private> n: f32;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> im0_1: vec4<f32>;
var<private> im1_1: vec4<f32>;
var<private> im2_1: vec4<f32>;
var<private> im3_1: vec4<f32>;
var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> sd_1: vec4<f32>;
var<private> u: vec2<f32>;
var<private> l: f32;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e16 = c_1;
    let _e29 = c_1;
    let _e32 = mix((_e11.xyz / vec3(12.92f)), pow(((_e16.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e29.xyz));
    let _e33 = c_1;
    return vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w);
}

fn main_1() {
    var ch: f32;
    var p_2: vec3<f32>;
    var jp: f32;

    let _e19 = h;
    let _e23 = sd_1;
    ch = step((1f - (_e19 * 1.05f)), fract((_e23.y * 7.31f)));
    let _e30 = sd_1;
    let _e32 = uv_1;
    let _e37 = uv_1;
    let _e41 = sd_1;
    let _e46 = ch;
    u = vec2<f32>(((_e30.x + _e32.x) / 12f), ((((_e37.y + 3f) - (_e41.z * 2f)) - _e46) / 4f));
    let _e51 = position_1;
    p_2 = _e51;
    let _e54 = t;
    let _e56 = h;
    let _e61 = sd_1;
    jp = max(0f, sin(((_e54 * (2f + (_e56 * 7f))) + (_e61.y * 40f))));
    let _e70 = p_2;
    let _e72 = jp;
    let _e74 = h;
    p_2.y = (_e70.y + (_e72 * (0.015f + (_e74 * 0.32f))));
    let _e81 = p_2;
    let _e83 = t;
    let _e86 = sd_1;
    let _e94 = uv_1;
    p_2.x = (_e81.x + ((sin(((_e83 * 1.4f) + (_e86.y * 30f))) * 0.02f) * _e94.y));
    let _e98 = sd_1;
    let _e102 = uv_1;
    l = (_e98.w * mix(0.74f, 1.05f, _e102.y));
    let _e107 = projectionMatrix;
    let _e108 = modelViewMatrix;
    let _e110 = im0_1;
    let _e111 = im1_1;
    let _e112 = im2_1;
    let _e113 = im3_1;
    let _e136 = p_2;
    gl_Position = (((_e107 * _e108) * mat4x4<f32>(vec4<f32>(_e110.x, _e110.y, _e110.z, _e110.w), vec4<f32>(_e111.x, _e111.y, _e111.z, _e111.w), vec4<f32>(_e112.x, _e112.y, _e112.z, _e112.w), vec4<f32>(_e113.x, _e113.y, _e113.z, _e113.w))) * vec4<f32>(_e136.x, _e136.y, _e136.z, 1f));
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
    let _e87 = global.u[8];
    t = _e87.x;
    let _e91 = global.u[8];
    h = _e91.y;
    main_1();
    let _e94 = gl_Position;
    let _e96 = gl_Position;
    gl_Position.z = ((_e94.z + _e96.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) im0_: vec4<f32>, @location(1) im1_: vec4<f32>, @location(2) im2_: vec4<f32>, @location(3) im3_: vec4<f32>, @location(4) position: vec3<f32>, @location(5) uv: vec2<f32>, @location(6) sd: vec4<f32>) -> VertexOutput {
    im0_1 = im0_;
    im1_1 = im1_;
    im2_1 = im2_;
    im3_1 = im3_;
    position_1 = position;
    uv_1 = uv;
    sd_1 = sd;
    main_2();
    let _e49 = u;
    let _e51 = l;
    let _e53 = gl_Position;
    return VertexOutput(_e49, _e51, _e53);
}
