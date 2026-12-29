struct UBO {
    u: array<vec4<f32>, 12>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
    @location(1) dist: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uM: mat3x3<f32>;
var<private> uB: f32;
var<private> v_1: vec3<f32>;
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
    var c: vec3<f32>;

    let _e9 = uB;
    if (_e9 < 0.02f) {
        discard;
    }
    let _e20 = v_1;
    c = mix(vec3<f32>(0.9301f, 0.3712f, 0.2159f), vec3<f32>(0.9823f, 0.4564f, 0.2705f), vec3(_e20.y));
    let _e25 = c;
    let _e32 = v_1;
    let _e34 = uB;
    let _e42 = v_1;
    let _e44 = uB;
    let _e50 = v_1;
    c = mix(_e25, vec3<f32>(0.007f, 0.003f, 0.006f), vec3(smoothstep((1f - (2.6f / max((_e32.x * _e34), 3f))), (1f - (1.2f / max((_e42.x * _e44), 3f))), _e50.y)));
    let _e55 = c;
    pc_fragColor = vec4<f32>(_e55.x, _e55.y, _e55.z, 1f);
    return;
}

fn main_2() {
    let _e11 = global.u[11];
    uB = _e11.x;
    main_1();
    let _e14 = gl_FragCoord_1;
    dist = vec4(_e14.w);
    return;
}

@fragment
fn main(@location(0) v: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    v_1 = v;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e21 = pc_fragColor;
    let _e23 = dist;
    return FragmentOutput(_e21, _e23);
}
