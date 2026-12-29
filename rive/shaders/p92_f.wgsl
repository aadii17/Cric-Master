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
var<private> uK: vec3<f32>;
var<private> v_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e7 = x_1;
    let _e9 = x_1;
    let _e11 = x_1;
    let _e12 = x_1;
    return (sign(_e7) * log((abs(_e9) + sqrt(((_e11 * _e12) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e7 = p_1;
    let _e10 = p_1;
    return vec2<f32>(_e7.x, (1f - _e10.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e8 = x_3;
    (*i) = trunc(_e8);
    let _e10 = x_3;
    let _e11 = (*i);
    return (_e10 - _e11);
}

fn h1_(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e10 = p_3;
    return fract((sin(dot(_e10, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    i_1 = floor(_e10);
    let _e13 = p_5;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i_1;
    let _e27 = h1_(_e26);
    let _e28 = i_1;
    let _e33 = h1_((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i_1;
    let _e42 = h1_((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i_1;
    let _e47 = h1_((_e43 + vec2(1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e47, _e48.x), _e51.y);
}

fn main_1() {
    var s: f32;
    var w: f32;
    var e: f32;
    var f_1: f32;
    var a: f32;
    var b: f32;
    var k: f32;
    var c: vec3<f32>;

    let _e8 = v_1;
    s = _e8.x;
    let _e11 = v_1;
    w = _e11.y;
    let _e14 = w;
    let _e15 = v_1;
    e = (_e14 * _e15.z);
    let _e20 = w;
    let _e22 = v_1;
    f_1 = ((1f - _e20) * _e22.z);
    let _e26 = s;
    let _e29 = w;
    let _e33 = w;
    let _e37 = vn(vec2<f32>(((_e26 * 0.012f) + (_e29 * 2f)), (_e33 * 13f)));
    a = _e37;
    let _e39 = s;
    let _e42 = w;
    let _e45 = s;
    let _e50 = vn(vec2<f32>((_e39 * 0.03f), ((_e42 * 34f) + (_e45 * 0.02f))));
    b = _e50;
    let _e52 = s;
    let _e55 = w;
    let _e59 = vn(vec2<f32>((_e52 * 0.05f), (_e55 * 3f)));
    k = _e59;
    let _e71 = w;
    let _e78 = a;
    let _e83 = w;
    let _e87 = uK;
    c = mix(vec3<f32>(0.0097f, 0.0037f, 0.003f), vec3<f32>(0.0513f, 0.0152f, 0.0103f), vec3((((smoothstep(0.95f, 0.1f, _e71) * 0.45f) + ((0.55f * smoothstep(0.34f, 0.74f, _e78)) * smoothstep(1f, 0.3f, _e83))) * _e87.x)));
    let _e93 = c;
    let _e96 = b;
    c = (_e93 * (0.86f + (0.26f * _e96)));
    let _e100 = c;
    let _e101 = c;
    let _e106 = b;
    let _e110 = a;
    c = mix(_e100, (_e101 * 0.6f), vec3(((smoothstep(0.62f, 0.84f, _e106) * smoothstep(0.45f, 0.7f, _e110)) * 0.6f)));
    let _e117 = c;
    let _e124 = e;
    let _e128 = uK;
    c = mix(_e117, vec3<f32>(0.2016f, 0.0452f, 0.0144f), vec3(((smoothstep(11f, 1f, _e124) * 0.7f) * _e128.y)));
    let _e133 = c;
    let _e140 = e;
    let _e141 = k;
    let _e146 = uK;
    c = mix(_e133, vec3<f32>(0.9047f, 0.3613f, 0.0723f), vec3((smoothstep(3.6f, 1.4f, (_e140 + (_e141 * 1.6f))) * _e146.y)));
    let _e151 = c;
    let _e158 = f_1;
    let _e159 = k;
    let _e164 = uK;
    c = mix(_e151, vec3<f32>(0.5776f, 0.1746f, 0.0423f), vec3((smoothstep(2.6f, 0.8f, (_e158 + (_e159 * 2.4f))) * _e164.z)));
    let _e169 = c;
    let _e172 = e;
    let _e173 = f_1;
    pc_fragColor = vec4<f32>(_e169.x, _e169.y, _e169.z, smoothstep(0f, 1.1f, min(_e172, _e173)));
    return;
}

fn main_2() {
    let _e10 = global.u[8];
    uK = _e10.xyz;
    main_1();
    let _e13 = gl_FragCoord_1;
    dist = vec4(_e13.w);
    return;
}

@fragment
fn main(@location(0) v: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    v_1 = v;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e19 = pc_fragColor;
    let _e21 = dist;
    return FragmentOutput(_e19, _e21);
}
