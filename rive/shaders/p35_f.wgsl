struct UBO {
    u: array<vec4<f32>, 11>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> lit: vec3<f32>;
var<private> dim: vec3<f32>;
var<private> far: vec3<f32>;
var<private> side: f32;
var<private> vt_1: vec2<f32>;
var<private> va_1: f32;
var<private> vn_1: vec3<f32>;
var<private> w_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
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

fn h(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e15 = p_3;
    return fract((sin(dot(_e15, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vno(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    i_1 = floor(_e15);
    let _e18 = p_5;
    f = fract(_e18);
    let _e21 = f;
    let _e22 = f;
    let _e26 = f;
    f = ((_e21 * _e22) * (vec2(3f) - (2f * _e26)));
    let _e31 = i_1;
    let _e32 = h(_e31);
    let _e33 = i_1;
    let _e38 = h((_e33 + vec2<f32>(1f, 0f)));
    let _e39 = f;
    let _e42 = i_1;
    let _e47 = h((_e42 + vec2<f32>(0f, 1f)));
    let _e48 = i_1;
    let _e52 = h((_e48 + vec2(1f)));
    let _e53 = f;
    let _e56 = f;
    return mix(mix(_e32, _e38, _e39.x), mix(_e47, _e52, _e53.x), _e56.y);
}

fn fb(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e15 = p_7;
    let _e16 = vno(_e15);
    let _e19 = p_7;
    let _e25 = vno(((_e19 * 2.1f) + vec2(3f)));
    let _e29 = p_7;
    let _e35 = vno(((_e29 * 4.3f) + vec2(7f)));
    let _e39 = p_7;
    let _e45 = vno(((_e39 * 8.7f) + vec2(1f)));
    return ((((_e16 * 0.5f) + (_e25 * 0.27f)) + (_e35 * 0.15f)) + (_e45 * 0.08f));
}

fn main_1() {
    var q: vec2<f32>;
    var spur: f32;
    var fine: f32;
    var wood: f32;
    var n: vec3<f32>;
    var l: f32;
    var c: vec3<f32>;

    let _e13 = va_1;
    let _e16 = w_1;
    q = vec2<f32>((_e13 * 210f), _e16.y);
    let _e21 = q;
    let _e26 = w_1;
    let _e33 = vno(((_e21 * vec2<f32>(0.22f, 0.05f)) + vec2<f32>((_e26.y * 0.09f), 0f)));
    spur = (1f - abs(((_e33 * 2f) - 1f)));
    let _e41 = q;
    let _e46 = w_1;
    let _e53 = fb(((_e41 * vec2<f32>(0.5f, 0.34f)) + vec2<f32>((_e46.y * 0.16f), 3f)));
    fine = _e53;
    let _e55 = q;
    let _e60 = fb((_e55 * vec2<f32>(1.9f, 1.5f)));
    wood = _e60;
    let _e62 = vn_1;
    n = normalize(_e62);
    let _e65 = n;
    let _e66 = w_1;
    if (dot(_e65, -(_e66)) < 0f) {
        let _e71 = n;
        n = -(_e71);
    }
    let _e73 = n;
    let _e76 = side;
    let _e80 = side;
    let _e89 = spur;
    let _e95 = fine;
    let _e101 = wood;
    l = (((((dot(_e73, normalize(vec3<f32>((-0.35f * _e76), 0.62f, (0.7f * _e80)))) * 0.5f) + 0.35f) + ((_e89 - 0.5f) * 0.42f)) + ((_e95 - 0.5f) * 0.7f)) + ((_e101 - 0.5f) * 0.22f));
    let _e108 = dim;
    let _e109 = lit;
    let _e112 = l;
    let _e118 = l;
    c = mix(_e108, _e109, vec3(((smoothstep(0.56f, 0.8f, _e112) * 0.6f) + (smoothstep(0.8f, 1.05f, _e118) * 0.4f))));
    let _e126 = c;
    let _e131 = l;
    c = (_e126 * mix(0.82f, 1f, smoothstep(0.2f, 0.52f, _e131)));
    let _e135 = c;
    let _e136 = far;
    let _e137 = vt_1;
    let _e142 = vt_1;
    let _e147 = vt_1;
    c = mix(_e135, _e136, vec3(((_e137.y * 0.55f) + (((1f - _e142.y) * smoothstep(0.62f, 0f, _e147.x)) * 0.62f))));
    let _e156 = c;
    pc_fragColor = vec4<f32>(_e156.x, _e156.y, _e156.z, 1f);
    return;
}

fn main_2() {
    let _e15 = global.u[8];
    lit = _e15.xyz;
    let _e19 = global.u[9];
    dim = _e19.xyz;
    let _e23 = global.u[10];
    far = _e23.xyz;
    let _e27 = global.u[10];
    side = _e27.w;
    main_1();
    let _e31 = gl_FragCoord_1;
    pc_fragColor.w = _e31.w;
    return;
}

@fragment
fn main(@location(0) vt: vec2<f32>, @location(1) va: f32, @location(2) vn: vec3<f32>, @location(3) w: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vt_1 = vt;
    va_1 = va;
    vn_1 = vn;
    w_1 = w;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e35 = pc_fragColor;
    return FragmentOutput(_e35);
}
