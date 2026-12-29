struct UBO {
    u: array<vec4<f32>, 9>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
    @location(1) dist: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> u_1: vec2<f32>;
var<private> c_1: vec3<f32>;
var<private> k_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn main_1() {
    var a: vec4<f32>;

    let _e13 = u_1;
    let _e14 = textureSample(T_m, S_m, _e13);
    a = _e14;
    let _e16 = a;
    if (_e16.w < 0.45f) {
        discard;
    }
    let _e20 = c_1;
    let _e23 = a;
    let _e29 = k_1;
    let _e33 = ((_e20 * (0.5f + (0.8f * _e23.x))) * (1f - (_e29 * 0.35f)));
    pc_fragColor = vec4<f32>(_e33.x, _e33.y, _e33.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e14 = gl_FragCoord_1;
    dist = vec4(_e14.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) c: vec3<f32>, @location(2) k: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    c_1 = c;
    k_1 = k;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e33 = pc_fragColor;
    let _e35 = dist;
    return FragmentOutput(_e33, _e35);
}
