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
var<private> c_1: vec3<f32>;
var<private> u_1: vec2<f32>;
var<private> a_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e13 = x_1;
    return (sign(_e8) * log((abs(_e10) + sqrt(((_e12 * _e13) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e8 = p_1;
    let _e11 = p_1;
    return vec2<f32>(_e8.x, (1f - _e11.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    (*i) = trunc(_e9);
    let _e11 = x_3;
    let _e12 = (*i);
    return (_e11 - _e12);
}

fn main_1() {
    var k: f32;

    let _e13 = u_1;
    let _e16 = a_1;
    k = (smoothstep(1f, 0.1f, length(_e13)) * _e16);
    let _e19 = c_1;
    let _e20 = k;
    pc_fragColor = vec4<f32>(_e19.x, _e19.y, _e19.z, _e20);
    return;
}

fn main_2() {
    main_1();
    let _e12 = gl_FragCoord_1;
    dist = vec4(_e12.w);
    return;
}

@fragment
fn main(@location(0) c: vec3<f32>, @location(1) u: vec2<f32>, @location(2) a: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    c_1 = c;
    u_1 = u;
    a_1 = a;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e29 = pc_fragColor;
    let _e31 = dist;
    return FragmentOutput(_e29, _e31);
}
