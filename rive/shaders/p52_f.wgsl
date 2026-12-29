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
@group(1) @binding(0)
var T_b: texture_2d<f32>;
@group(1) @binding(1)
var S_b: sampler;
var<private> c_3: vec3<f32>;
var<private> u_1: vec2<f32>;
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

fn S2L(c_1: vec4<f32>) -> vec4<f32> {
    var c_2: vec4<f32>;

    c_2 = c_1;
    let _e8 = c_2;
    let _e13 = c_2;
    let _e26 = c_2;
    let _e29 = mix((_e8.xyz / vec3(12.92f)), pow(((_e13.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e26.xyz));
    let _e30 = c_2;
    return vec4<f32>(_e29.x, _e29.y, _e29.z, _e30.w);
}

fn main_1() {
    var q: vec3<f32>;

    let _e10 = c_3;
    q = _e10;
    let _e12 = u_1;
    if (_e12.x >= 0f) {
        let _e16 = q;
        let _e17 = u_1;
        let _e18 = textureSampleLevel(T_b, S_b, _e17, lod_());
        let _e19 = S2L(_e18);
        q = (_e16 * _e19.xyz);
    }
    let _e22 = q;
    pc_fragColor = vec4<f32>(_e22.x, _e22.y, _e22.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e11 = gl_FragCoord_1;
    dist = vec4(_e11.w);
    return;
}

@fragment
fn main(@location(0) c: vec3<f32>, @location(1) u: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    c_3 = c;
    u_1 = u;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e25 = pc_fragColor;
    let _e27 = dist;
    return FragmentOutput(_e25, _e27);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
