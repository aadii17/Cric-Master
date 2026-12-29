struct UBO {
    u: array<vec4<f32>, 17>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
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
    let _e14 = x_1;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e19 = x_1;
    return (sign(_e14) * log((abs(_e16) + sqrt(((_e18 * _e19) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e14 = p_1;
    let _e17 = p_1;
    return vec2<f32>(_e14.x, (1f - _e17.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    (*i) = trunc(_e15);
    let _e17 = x_3;
    let _e18 = (*i);
    return (_e17 - _e18);
}

fn main_1() {
    var c: vec3<f32>;
    var e: f32;
    var hw: f32;

    let _e17 = q_1;
    e = (1f - pow(abs(((_e17.x * 0.5f) + 0.5f)), 1.7f));
    let _e29 = q_1;
    hw = sin((3.14159f * pow(clamp(((_e29.x * 0.5f) + 0.5f), 0f, 1f), 0.72f)));
    let _e43 = hw;
    hw = (pow(_e43, 1.5f) * 0.86f);
    let _e48 = q_1;
    let _e51 = hw;
    if (abs(_e48.y) > (_e51 * 0.96f)) {
        discard;
    }
    let _e55 = fa;
    let _e56 = fb;
    let _e60 = q_1;
    let _e62 = q_1;
    let _e71 = o_1;
    c = mix(_e55, _e56, vec3(((smoothstep(-0.7f, 0.6f, (_e60.y + (_e62.x * 0.5f))) * 0.75f) + (0.25f * fract((_e71.w * 5.3f))))));
    let _e80 = c;
    let _e85 = q_1;
    c = (_e80 * (1f - (0.22f * smoothstep(0.12f, 0f, abs((_e85.y + 0.1f))))));
    let _e94 = c;
    let _e101 = n;
    let _e104 = (_e94 * mix(vec3(1f), vec3<f32>(0.4f, 0.45f, 0.75f), vec3(_e101)));
    pc_fragColor = vec4<f32>(_e104.x, _e104.y, _e104.z, 1f);
    return;
}

fn main_2() {
    let _e17 = global.u[14];
    n = _e17.x;
    let _e21 = global.u[15];
    fa = _e21.xyz;
    let _e25 = global.u[16];
    fb = _e25.xyz;
    main_1();
    let _e29 = gl_FragCoord_1;
    pc_fragColor.w = _e29.w;
    return;
}

@fragment
fn main(@location(0) q: vec2<f32>, @location(1) o: vec4<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    q_1 = q;
    o_1 = o;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e35 = pc_fragColor;
    return FragmentOutput(_e35);
}
