struct UBO {
    u: array<vec4<f32>, 10>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> c: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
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
    let _e7 = c;
    pc_fragColor = vec4<f32>(_e7.x, _e7.y, _e7.z, 1f);
    return;
}

fn main_2() {
    let _e9 = global.u[9];
    c = _e9.xyz;
    main_1();
    let _e13 = gl_FragCoord_1;
    pc_fragColor.w = _e13.w;
    return;
}

@fragment
fn main(@builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e15 = pc_fragColor;
    return FragmentOutput(_e15);
}
