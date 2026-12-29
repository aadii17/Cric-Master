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
var<private> a_1: vec3<f32>;
var<private> b_1: vec3<f32>;
var<private> s_1: f32;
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
    var t: vec4<f32>;
    var k: f32;

    let _e14 = u_1;
    let _e15 = s_1;
    let _e16 = textureSampleBias(T_m, S_m, _e14, _e15);
    t = _e16;
    let _e20 = t;
    k = smoothstep(0.12f, 0.88f, _e20.w);
    let _e24 = k;
    if (_e24 < 0.01f) {
        discard;
    }
    let _e27 = a_1;
    let _e28 = b_1;
    let _e31 = t;
    let _e35 = mix(_e27, _e28, vec3(smoothstep(0.38f, 0.98f, _e31.x)));
    let _e36 = k;
    pc_fragColor = vec4<f32>(_e35.x, _e35.y, _e35.z, _e36);
    return;
}

fn main_2() {
    main_1();
    let _e15 = gl_FragCoord_1;
    dist = vec4(_e15.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) a: vec3<f32>, @location(2) b: vec3<f32>, @location(3) s: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    a_1 = a;
    b_1 = b;
    s_1 = s;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e37 = pc_fragColor;
    let _e39 = dist;
    return FragmentOutput(_e37, _e39);
}
