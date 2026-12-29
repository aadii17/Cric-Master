struct UBO {
    u: array<vec4<f32>, 13>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> u_1: vec2<f32>;
var<private> b_1: vec2<f32>;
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
    var d: f32;

    let _e12 = u_1;
    d = max(0f, (1f - length(_e12)));
    let _e21 = d;
    let _e22 = d;
    let _e26 = d;
    let _e33 = b_1;
    let _e38 = uDusk;
    let _e40 = (((vec3<f32>(0.799f, 0.2574f, 0.0547f) * (((_e21 * _e22) * 0.8f) + (pow(_e26, 5f) * 1.2f))) * _e33.x) * mix(1.35f, 1f, _e38));
    pc_fragColor = vec4<f32>(_e40.x, _e40.y, _e40.z, 1f);
    return;
}

fn main_2() {
    let _e12 = global.u[12];
    uDusk = _e12.z;
    main_1();
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) b: vec2<f32>) -> FragmentOutput {
    u_1 = u;
    b_1 = b;
    main_2();
    let _e23 = pc_fragColor;
    return FragmentOutput(_e23);
}
