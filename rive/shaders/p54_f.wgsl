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
var<private> c_1: vec3<f32>;
var<private> v_1: vec3<f32>;
var<private> s_1: f32;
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

fn main_1() {
    var q: vec3<f32>;

    let _e11 = c_1;
    let _e13 = s_1;
    q = (_e11 * (1f + (_e13 * 0.22f)));
    let _e19 = v_1;
    if (_e19.z > 0.5f) {
        let _e23 = q;
        let _e30 = v_1;
        q = mix(_e23, vec3<f32>(0.9387f, 0.3515f, 0.0296f), vec3(smoothstep(0.2f, 0.13f, length(((_e30.xy - vec2<f32>(0.5f, 0.5f)) * vec2<f32>(1f, 0.8f))))));
    }
    let _e44 = q;
    pc_fragColor = vec4<f32>(_e44.x, _e44.y, _e44.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e12 = gl_FragCoord_1;
    dist = vec4(_e12.w);
    return;
}

@fragment
fn main(@location(0) c: vec3<f32>, @location(1) v: vec3<f32>, @location(2) s: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    c_1 = c;
    v_1 = v;
    s_1 = s;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e29 = pc_fragColor;
    let _e31 = dist;
    return FragmentOutput(_e29, _e31);
}
