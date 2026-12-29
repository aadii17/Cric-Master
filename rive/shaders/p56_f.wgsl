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
@group(1) @binding(0)
var T_s: texture_2d<f32>;
@group(1) @binding(1)
var S_s: sampler;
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

fn main_1() {
    var q: vec2<f32>;
    var c_2: vec3<f32>;

    let _e11 = v_1;
    let _e12 = uA;
    let _e14 = uT;
    let _e20 = v_1;
    let _e24 = uT;
    let _e32 = v_1;
    let _e36 = uT;
    q = (_e11 + (_e12 * vec2<f32>(((14f * sin((_e14 * 0.035f))) + (3f * sin(((_e20.y * 0.011f) + (_e24 * 0.21f))))), (2f * sin(((_e32.x * 0.009f) + (_e36 * 0.17f)))))));
    let _e46 = q;
    if (_e46.y < 0f) {
        let _e51 = q;
        let _e53 = q;
        q.x = (_e51.x + (_e53.y * 2.7f));
    }
    let _e58 = q;
    let _e63 = q;
    let _e69 = textureSample(T_s, S_s, vec2<f32>((_e58.x / 1785f), (1f - (_e63.y / 810f))));
    let _e70 = S2L(_e69);
    c_2 = _e70.xyz;
    let _e73 = c_2;
    let _e82 = v_1;
    c_2 = mix(_e73, vec3<f32>(0.0116f, 0.0284f, 0.2705f), vec3((smoothstep(-20f, -620f, _e82.y) * 0.85f)));
    let _e89 = c_2;
    pc_fragColor = vec4<f32>(_e89.x, _e89.y, _e89.z, 0f);
    return;
}

fn main_2() {
    let _e13 = global.u[8];
    uT = _e13.x;
    let _e17 = global.u[8];
    uA = _e17.y;
    main_1();
    let _e20 = gl_FragCoord_1;
    dist = vec4(_e20.w);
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
