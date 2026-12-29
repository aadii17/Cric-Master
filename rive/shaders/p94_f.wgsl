struct UBO {
    u: array<vec4<f32>, 14>,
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
var<private> uM: mat3x3<f32>;
var<private> uH: f32;
var<private> uL: vec3<f32>;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> u_1: vec2<f32>;
var<private> n_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e18 = x_1;
    return (sign(_e13) * log((abs(_e15) + sqrt(((_e17 * _e18) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e13 = p_1;
    let _e16 = p_1;
    return vec2<f32>(_e13.x, (1f - _e16.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e14 = x_3;
    (*i) = trunc(_e14);
    let _e16 = x_3;
    let _e17 = (*i);
    return (_e16 - _e17);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e13 = c_1;
    let _e18 = c_1;
    let _e31 = c_1;
    let _e34 = mix((_e13.xyz / vec3(12.92f)), pow(((_e18.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e31.xyz));
    let _e35 = c_1;
    return vec4<f32>(_e34.x, _e34.y, _e34.z, _e35.w);
}

fn main_1() {
    var a: vec4<f32>;
    var s: vec3<f32>;
    var c_2: vec3<f32>;

    let _e15 = u_1;
    let _e16 = textureSample(T_m, S_m, _e15);
    let _e17 = S2L(_e16);
    a = _e17;
    let _e19 = a;
    if (_e19.w < 0.02f) {
        discard;
    }
    let _e23 = u_1;
    let _e25 = textureSampleLevel(T_m, S_m, _e23, 2.1f);
    let _e26 = S2L(_e25);
    s = _e26.xyz;
    let _e29 = a;
    let _e31 = s;
    let _e34 = a;
    let _e36 = s;
    c_2 = mix(_e29.xyz, _e31, vec3((smoothstep(0.1f, 0.02f, length((_e34.xyz - _e36))) * 0.9f)));
    let _e45 = c_2;
    let _e47 = n_1;
    let _e49 = uL;
    c_2 = (_e45 * (1f + (dot(_e47.xy, _e49.xy) * 0.16f)));
    let _e56 = c_2;
    let _e57 = a;
    pc_fragColor = vec4<f32>(_e56.x, _e56.y, _e56.z, _e57.w);
    return;
}

fn main_2() {
    let _e17 = global.u[13];
    uL = _e17.xyz;
    main_1();
    let _e20 = gl_FragCoord_1;
    dist = vec4(_e20.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) n: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    n_1 = n;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e35 = pc_fragColor;
    let _e37 = dist;
    return FragmentOutput(_e35, _e37);
}
