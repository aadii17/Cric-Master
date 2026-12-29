struct UBO {
    u: array<vec4<f32>, 25>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> uT: f32;
var<private> sOn: f32;
var<private> uDusk: f32;
var<private> lc: vec2<f32>;
var<private> ar: vec4<f32>;
var<private> sM: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uShadeP: vec4<f32>;
var<private> uLaneV: vec2<f32>;
var<private> uTurf: array<vec3<f32>, 6>;
var<private> lo: vec2<f32>;
@group(1) @binding(0)
var T_gm: texture_2d<f32>;
@group(1) @binding(1)
var S_gm: sampler;
@group(1) @binding(2)
var T_sm: texture_2d<f32>;
@group(1) @binding(3)
var S_sm: sampler;
@group(1) @binding(4)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(5)
var S_uShadeMap: sampler;
@group(1) @binding(6)
var T_uTree: texture_2d<f32>;
@group(1) @binding(7)
var S_uTree: sampler;
@group(2) @binding(0)
var T_uGlade: texture_2d<f32>;
@group(2) @binding(1)
var S_uGlade: sampler;
var<private> vc_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e28 = x_1;
    let _e30 = x_1;
    let _e32 = x_1;
    let _e33 = x_1;
    return (sign(_e28) * log((abs(_e30) + sqrt(((_e32 * _e33) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e28 = p_1;
    let _e31 = p_1;
    return vec2<f32>(_e28.x, (1f - _e31.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e29 = x_3;
    (*i) = trunc(_e29);
    let _e31 = x_3;
    let _e32 = (*i);
    return (_e31 - _e32);
}

fn main_1() {
    let _e28 = vc_1;
    pc_fragColor = vec4<f32>(_e28.x, _e28.y, _e28.z, 1f);
    return;
}

fn main_2() {
    main_1();
    let _e30 = gl_FragCoord_1;
    pc_fragColor.w = _e30.w;
    return;
}

@fragment
fn main(@location(0) vc: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vc_1 = vc;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e59 = pc_fragColor;
    return FragmentOutput(_e59);
}
