struct UBO {
    u: array<vec4<f32>, 16>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> g: vec3<f32>;
var<private> w_1: vec3<f32>;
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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e13 = value_1;
    return _e13;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e13 = value_3;
    let _e31 = (_e13.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e32 = value_3;
    let _e38 = LinearTransferOETF(vec4<f32>(_e31.x, _e31.y, _e31.z, _e32.w));
    return _e38;
}

fn main_1() {
    var d: f32;
    var s: f32;
    var l: f32;
    var c: vec3<f32>;

    let _e11 = w_1;
    d = clamp(((-(_e11.x) - 76f) / 110f), 0f, 1f);
    let _e22 = w_1;
    let _e26 = t;
    let _e30 = w_1;
    let _e34 = t;
    let _e41 = w_1;
    let _e44 = d;
    let _e49 = t;
    let _e53 = w_1;
    s = (sin((((_e22.z * 0.4f) + (_e26 * 0.8f)) + (sin(((_e30.x * 0.5f) + _e34)) * 1.6f))) * sin((((_e41.x * (1.2f - (_e44 * 0.7f))) + (_e49 * 1.3f)) + (sin((_e53.z * 0.16f)) * 2f))));
    let _e66 = s;
    let _e69 = d;
    l = (smoothstep(0.62f, 0.7f, _e66) * (1f - (_e69 * 0.65f)));
    let _e75 = a;
    let _e76 = b;
    let _e77 = d;
    c = mix(_e75, _e76, vec3(_e77));
    let _e81 = c;
    let _e82 = g;
    let _e83 = l;
    let _e87 = mix(_e81, _e82, vec3((_e83 * 0.6f)));
    pc_fragColor = vec4<f32>(_e87.x, _e87.y, _e87.z, 1f);
    let _e93 = pc_fragColor;
    let _e94 = linearToOutputTexel(_e93);
    pc_fragColor = _e94;
    return;
}

fn main_2() {
    let _e13 = global.u[12];
    t = _e13.x;
    let _e17 = global.u[13];
    a = _e17.xyz;
    let _e21 = global.u[14];
    b = _e21.xyz;
    let _e25 = global.u[15];
    g = _e25.xyz;
    main_1();
    let _e29 = gl_FragCoord_1;
    pc_fragColor.w = _e29.w;
    return;
}

@fragment
fn main(@location(0) w: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    w_1 = w;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e25 = pc_fragColor;
    return FragmentOutput(_e25);
}
