struct UBO {
    u: array<vec4<f32>, 9>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> h: f32;
var<private> n: f32;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> u_1: vec2<f32>;
var<private> l_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e16 = x_1;
    return (sign(_e11) * log((abs(_e13) + sqrt(((_e15 * _e16) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e11 = p_1;
    let _e14 = p_1;
    return vec2<f32>(_e11.x, (1f - _e14.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e12 = x_3;
    (*i) = trunc(_e12);
    let _e14 = x_3;
    let _e15 = (*i);
    return (_e14 - _e15);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e16 = c_1;
    let _e29 = c_1;
    let _e32 = mix((_e11.xyz / vec3(12.92f)), pow(((_e16.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e29.xyz));
    let _e33 = c_1;
    return vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w);
}

fn main_1() {
    var c_2: vec4<f32>;
    var a: f32;

    let _e12 = u_1;
    let _e13 = textureSample(T_m, S_m, _e12);
    let _e14 = S2L(_e13);
    c_2 = _e14;
    let _e16 = c_2;
    let _e20 = c_2;
    let _e22 = fwidth(_e20.w);
    a = clamp((((_e16.w - 0.45f) / max(_e22, 0.001f)) + 0.5f), 0f, 1f);
    let _e32 = a;
    if (_e32 <= 0.01f) {
        discard;
    }
    let _e35 = c_2;
    let _e37 = c_2;
    let _e51 = l_1;
    let _e61 = n;
    let _e64 = (((_e35.xyz / vec3(max(_e37.w, 0.3f))) * mix(vec3<f32>(0.2f, 0.21f, 0.42f), vec3<f32>(1.1f, 1.04f, 0.95f), vec3(_e51))) * mix(vec3(1f), vec3<f32>(0.3f, 0.34f, 0.62f), vec3(_e61)));
    let _e65 = a;
    pc_fragColor = vec4<f32>(_e64.x, _e64.y, _e64.z, _e65);
    return;
}

fn main_2() {
    let _e14 = global.u[8];
    n = _e14.z;
    main_1();
    let _e16 = pc_fragColor;
    if (_e16.w < 0.5f) {
        discard;
    }
    let _e22 = gl_FragCoord_1;
    pc_fragColor.w = _e22.w;
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) l: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    l_1 = l;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e29 = pc_fragColor;
    return FragmentOutput(_e29);
}
