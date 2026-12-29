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
var<private> u_1: vec2<f32>;
var<private> c_1: vec3<f32>;
var<private> s_1: vec3<f32>;
var<private> k_1: vec2<f32>;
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
    var h: vec2<f32>;
    var d: f32;
    var b: f32;
    var arm: f32;
    var local: vec3<f32>;
    var local_1: vec3<f32>;
    var q: vec3<f32>;

    let _e12 = u_1;
    h = ((_e12 - vec2<f32>(0f, -0.42f)) * vec2<f32>(1f, 1.68f));
    let _e23 = h;
    d = length(_e23);
    let _e26 = u_1;
    let _e33 = u_1;
    let _e41 = u_1;
    b = max((((abs(_e26.x) * 1.5f) - 0.86f) + (max(-(_e33.y), 0f) * 0.7f)), (-(_e41.y) - 0.14f));
    let _e48 = u_1;
    let _e56 = u_1;
    arm = max((abs((abs(_e48.x) - 0.72f)) - 0.12f), (abs((_e56.y + 0.35f)) - 0.5f));
    let _e65 = d;
    let _e68 = b;
    let _e72 = k_1;
    let _e76 = arm;
    if (((_e65 > 0.42f) && (_e68 > 0f)) && ((_e72.x < 0.5f) || (_e76 > 0f))) {
        discard;
    }
    let _e81 = d;
    if (_e81 < 0.42f) {
        let _e84 = u_1;
        if (_e84.y < -0.5f) {
            let _e89 = s_1;
            local = (_e89 * 0.35f);
        } else {
            let _e92 = s_1;
            local = _e92;
        }
        let _e94 = local;
        local_1 = _e94;
    } else {
        let _e95 = c_1;
        let _e99 = u_1;
        local_1 = (_e95 * (1f - (0.25f * step(0.25f, _e99.x))));
    }
    let _e106 = local_1;
    q = _e106;
    let _e108 = d;
    let _e111 = b;
    if ((_e108 > 0.42f) && (_e111 > 0f)) {
        let _e115 = s_1;
        q = _e115;
    }
    let _e116 = q;
    pc_fragColor = vec4<f32>(_e116.x, _e116.y, _e116.z, 0f);
    return;
}

fn main_2() {
    main_1();
    let _e13 = gl_FragCoord_1;
    dist = vec4(_e13.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) c: vec3<f32>, @location(2) s: vec3<f32>, @location(3) k: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    c_1 = c;
    s_1 = s;
    k_1 = k;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e33 = pc_fragColor;
    let _e35 = dist;
    return FragmentOutput(_e33, _e35);
}
