struct UBO {
    u: array<vec4<f32>, 8>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
    @location(1) dist: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> u_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn main_1() {
    var q: vec2<f32>;
    var a: f32;
    var c: vec3<f32>;

    let _e7 = u_1;
    let _e11 = u_1;
    let _e16 = u_1;
    let _e20 = u_1;
    q = vec2<f32>(((_e7.x * 0.9f) + (_e11.y * 0.42f)), ((_e16.y * 0.9f) - (_e20.x * 0.42f)));
    let _e27 = q;
    let _e29 = q;
    let _e34 = q;
    let _e36 = q;
    a = exp(-((((_e27.x * _e29.x) * 0.0035f) + ((_e34.y * _e36.y) * 0.0052f))));
    let _e55 = a;
    c = mix(vec3<f32>(1f, 0.3231f, 0.0976f), vec3<f32>(1f, 0.9216f, 0.6867f), vec3(smoothstep(0.25f, 0.75f, _e55)));
    let _e60 = c;
    let _e61 = a;
    let _e62 = (_e60 * _e61);
    let _e63 = a;
    pc_fragColor = vec4<f32>(_e62.x, _e62.y, _e62.z, (_e63 * 0.9f));
    return;
}

fn main_2() {
    main_1();
    let _e8 = gl_FragCoord_1;
    dist = vec4(_e8.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e17 = pc_fragColor;
    let _e19 = dist;
    return FragmentOutput(_e17, _e19);
}
