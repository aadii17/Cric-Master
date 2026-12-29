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
var T_tD: texture_2d<f32>;
@group(1) @binding(1)
var S_tD: sampler;
@group(1) @binding(2)
var T_tM: texture_2d<f32>;
@group(1) @binding(3)
var S_tM: sampler;
@group(1) @binding(4)
var T_tL: texture_2d<f32>;
@group(1) @binding(5)
var S_tL: sampler;
var<private> a_1: vec3<f32>;
var<private> b_1: vec3<f32>;
var<private> v_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e19 = x_1;
    return (sign(_e14) * log((abs(_e16) + sqrt(((_e18 * _e19) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e14 = p_1;
    let _e17 = p_1;
    return vec2<f32>(_e14.x, (1f - _e17.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    (*i) = trunc(_e15);
    let _e17 = x_3;
    let _e18 = (*i);
    return (_e17 - _e18);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e19 = c_1;
    let _e32 = c_1;
    let _e35 = mix((_e14.xyz / vec3(12.92f)), pow(((_e19.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e32.xyz));
    let _e36 = c_1;
    return vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w);
}

fn main_1() {
    var c_2: vec3<f32>;

    let _e17 = a_1;
    let _e18 = b_1;
    let _e21 = v_1;
    c_2 = mix(_e17, _e18, vec3(smoothstep(0.06f, 0.92f, _e21.y)));
    let _e27 = c_2;
    let _e30 = v_1;
    c_2 = (_e27 * (0.95f + (0.13f * _e30.x)));
    let _e35 = c_2;
    pc_fragColor = vec4<f32>(_e35.x, _e35.y, _e35.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e18 = gl_FragCoord_1;
    dist = vec4(_e18.w);
    return;
}

@fragment
fn main(@location(0) a: vec3<f32>, @location(1) b: vec3<f32>, @location(2) v: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    a_1 = a;
    b_1 = b;
    v_1 = v;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e41 = pc_fragColor;
    let _e43 = dist;
    return FragmentOutput(_e41, _e43);
}
