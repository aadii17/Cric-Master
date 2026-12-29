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
    var d: f32;
    var o: f32;
    var k: f32;
    var c: vec3<f32>;
    var a: f32;

    let _e7 = u_1;
    d = length(_e7);
    let _e10 = d;
    o = max((_e10 - 36.5f), 0f);
    let _e16 = u_1;
    let _e17 = d;
    k = dot((_e16 / vec2(max(_e17, 1f))), vec2<f32>(-0.35f, 0.94f));
    let _e32 = o;
    let _e44 = o;
    let _e52 = k;
    let _e58 = d;
    c = (((vec3<f32>(1f, 0.2232f, 0.0802f) * exp((-(_e32) / 2.4f))) * 0.85f) + (((vec3<f32>(0.4342f, 0.0976f, 0.5271f) * exp((-(_e44) / 9f))) * (0.3f + (0.22f * _e52))) * smoothstep(80f, 52f, _e58)));
    let _e63 = o;
    let _e70 = o;
    a = ((exp((-(_e63) / 2.4f)) * 0.7f) + (exp((-(_e70) / 9f)) * 0.2f));
    let _e79 = c;
    let _e80 = a;
    let _e83 = d;
    pc_fragColor = vec4<f32>(_e79.x, _e79.y, _e79.z, (_e80 * smoothstep(80f, 52f, _e83)));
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
