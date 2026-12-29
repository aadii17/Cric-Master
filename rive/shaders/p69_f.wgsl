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
var<private> k: f32;
var<private> a_1: f32;
var<private> pc_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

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
    var r: f32;

    let _e10 = pc_1;
    let _e13 = pc_1;
    r = length((vec2<f32>(_e10.x, (1f - _e13.y)) - vec2(0.5f)));
    let _e22 = r;
    if (_e22 > 0.5f) {
        discard;
    }
    let _e28 = a_1;
    let _e29 = k;
    let _e33 = r;
    pc_fragColor = vec4<f32>(1f, 0.93f, 0.7f, ((_e28 * _e29) * smoothstep(0.5f, 0.15f, _e33)));
    return;
}

fn main_2() {
    let _e12 = global.u[9];
    k = _e12.w;
    main_1();
    return;
}

@fragment
fn main(@location(0) a: f32, @location(1) pc: vec2<f32>) -> FragmentOutput {
    a_1 = a;
    pc_1 = pc;
    main_2();
    let _e23 = pc_fragColor;
    return FragmentOutput(_e23);
}
