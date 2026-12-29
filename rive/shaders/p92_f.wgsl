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
var<private> uS: f32;
var<private> c_1: vec3<f32>;
var<private> v_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn main_1() {
    var x_4: f32;
    var a: f32;

    let _e11 = v_1;
    let _e13 = v_1;
    x_4 = (_e11.x * _e13.x);
    let _e19 = uS;
    let _e21 = v_1;
    let _e28 = uS;
    let _e31 = v_1;
    a = (smoothstep(1f, (1f - _e19), abs(_e21.x)) * smoothstep(0f, (0.05f + (0.12f * _e28)), _e31.y));
    let _e36 = c_1;
    let _e39 = v_1;
    let _e44 = x_4;
    let _e46 = uS;
    let _e54 = x_4;
    let _e56 = uS;
    let _e60 = v_1;
    let _e64 = ((_e36 * ((1f + (0.1f * _e39.x)) + ((0.7f * _e44) * _e46))) + (((vec3<f32>(0.12f, 0.085f, 0f) * _e54) * _e56) * smoothstep(1f, 0.3f, _e60.y)));
    let _e65 = a;
    pc_fragColor = vec4<f32>(_e64.x, _e64.y, _e64.z, _e65);
    return;
}

fn main_2() {
    let _e13 = global.u[8];
    uS = _e13.z;
    main_1();
    let _e16 = gl_FragCoord_1;
    dist = vec4(_e16.w);
    return;
}

@fragment
fn main(@location(0) c: vec3<f32>, @location(1) v: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    c_1 = c;
    v_1 = v;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e27 = pc_fragColor;
    let _e29 = dist;
    return FragmentOutput(_e27, _e29);
}
