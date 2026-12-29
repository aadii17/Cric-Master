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
var T_tD: texture_2d<f32>;
@group(1) @binding(1)
var S_tD: sampler;
@group(1) @binding(2)
var T_tM: texture_2d<f32>;
@group(1) @binding(3)
var S_tM: sampler;
var<private> v_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e15 = x_1;
    return (sign(_e10) * log((abs(_e12) + sqrt(((_e14 * _e15) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e10 = p_1;
    let _e13 = p_1;
    return vec2<f32>(_e10.x, (1f - _e13.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e11 = x_3;
    (*i) = trunc(_e11);
    let _e13 = x_3;
    let _e14 = (*i);
    return (_e13 - _e14);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e15 = c_1;
    let _e28 = c_1;
    let _e31 = mix((_e10.xyz / vec3(12.92f)), pow(((_e15.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e28.xyz));
    let _e32 = c_1;
    return vec4<f32>(_e31.x, _e31.y, _e31.z, _e32.w);
}

fn h1_(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e13 = p_3;
    return fract((sin(dot(_e13, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    i_1 = floor(_e13);
    let _e16 = p_5;
    f = fract(_e16);
    let _e19 = f;
    let _e20 = f;
    let _e24 = f;
    f = ((_e19 * _e20) * (vec2(3f) - (2f * _e24)));
    let _e29 = i_1;
    let _e30 = h1_(_e29);
    let _e31 = i_1;
    let _e36 = h1_((_e31 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i_1;
    let _e45 = h1_((_e40 + vec2<f32>(0f, 1f)));
    let _e46 = i_1;
    let _e50 = h1_((_e46 + vec2(1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e30, _e36, _e37.x), mix(_e45, _e50, _e51.x), _e54.y);
}

fn tu(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e13 = p_7;
    let _e23 = p_7;
    return vec2<f32>(((((_e13.x + 1f) / 102.08f) + 0.5f) / 18f), ((((_e23.y - 809.75f) / 9.5f) + 0.5f) / 8f));
}

fn main_1() {
    var u: vec2<f32>;
    var c_2: vec3<f32>;
    var m: f32;

    let _e11 = v_1;
    let _e12 = tu(_e11);
    u = _e12;
    let _e14 = u;
    let _e15 = textureSample(T_tM, S_tM, _e14);
    let _e16 = S2L(_e15);
    let _e18 = u;
    let _e19 = textureSample(T_tD, S_tD, _e18);
    let _e20 = S2L(_e19);
    let _e24 = v_1;
    c_2 = mix(_e16.xyz, _e20.xyz, vec3((smoothstep(806f, 836f, _e24.y) * 0.85f)));
    let _e32 = v_1;
    let _e37 = vn((_e32 * vec2<f32>(0.02f, 0.5f)));
    let _e40 = v_1;
    let _e45 = vn((_e40 * vec2<f32>(0.07f, 0.9f)));
    m = ((_e37 * 0.5f) + (_e45 * 0.5f));
    let _e50 = c_2;
    let _e53 = m;
    c_2 = (_e50 * (0.9f + (0.2f * _e53)));
    let _e57 = c_2;
    let _e62 = v_1;
    let _e66 = (_e57 * mix(1f, 0.6f, smoothstep(838f, 862f, _e62.y)));
    pc_fragColor = vec4<f32>(_e66.x, _e66.y, _e66.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e12 = gl_FragCoord_1;
    dist = vec4(_e12.w);
    return;
}

@fragment
fn main(@location(0) v: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    v_1 = v;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e25 = pc_fragColor;
    let _e27 = dist;
    return FragmentOutput(_e25, _e27);
}
