struct UBO {
    u: array<vec4<f32>, 14>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
var<private> H: f32;
var<private> lc: vec2<f32>;
var<private> uBend: vec2<f32>;
var<private> uLaneV: vec2<f32>;
var<private> n: f32;
var<private> fa: vec3<f32>;
var<private> fb: vec3<f32>;
var<private> q_1: vec2<f32>;
var<private> o_1: vec4<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e20 = x_1;
    return (sign(_e15) * log((abs(_e17) + sqrt(((_e19 * _e20) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e15 = p_1;
    let _e18 = p_1;
    return vec2<f32>(_e15.x, (1f - _e18.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e16 = x_3;
    (*i) = trunc(_e16);
    let _e18 = x_3;
    let _e19 = (*i);
    return (_e18 - _e19);
}

fn main_1() {
    var c: vec3<f32>;
    var e: f32;
    var hw: f32;

    let _e18 = q_1;
    e = (1f - pow(abs(((_e18.x * 0.5f) + 0.5f)), 1.7f));
    let _e30 = q_1;
    hw = sin((3.14159f * pow(clamp(((_e30.x * 0.5f) + 0.5f), 0f, 1f), 0.72f)));
    let _e44 = hw;
    hw = (pow(_e44, 1.5f) * 0.86f);
    let _e49 = q_1;
    let _e52 = hw;
    if (abs(_e49.y) > (_e52 * 0.96f)) {
        discard;
    }
    let _e56 = fa;
    let _e57 = fb;
    let _e61 = q_1;
    let _e63 = q_1;
    let _e72 = o_1;
    c = mix(_e56, _e57, vec3(((smoothstep(-0.7f, 0.6f, (_e61.y + (_e63.x * 0.5f))) * 0.75f) + (0.25f * fract((_e72.w * 5.3f))))));
    let _e81 = c;
    let _e86 = q_1;
    c = (_e81 * (1f - (0.22f * smoothstep(0.12f, 0f, abs((_e86.y + 0.1f))))));
    let _e95 = c;
    let _e102 = n;
    let _e105 = (_e95 * mix(vec3(1f), vec3<f32>(0.4f, 0.45f, 0.75f), vec3(_e102)));
    pc_fragColor = vec4<f32>(_e105.x, _e105.y, _e105.z, 1f);
    return;
}

fn main_2() {
    let _e18 = global.u[11];
    n = _e18.x;
    let _e22 = global.u[12];
    fa = _e22.xyz;
    let _e26 = global.u[13];
    fb = _e26.xyz;
    main_1();
    let _e30 = gl_FragCoord_1;
    pc_fragColor.w = _e30.w;
    return;
}

@fragment
fn main(@location(0) q: vec2<f32>, @location(1) o: vec4<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    q_1 = q;
    o_1 = o;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
