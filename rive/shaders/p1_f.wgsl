struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

var<private> vq_1: vec3<f32>;
var<private> vc_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e2 = x_1;
    let _e4 = x_1;
    let _e6 = x_1;
    let _e7 = x_1;
    return (sign(_e2) * log((abs(_e4) + sqrt(((_e6 * _e7) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e2 = p_1;
    let _e5 = p_1;
    return vec2<f32>(_e2.x, (1f - _e5.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e3 = x_3;
    (*i) = trunc(_e3);
    let _e5 = x_3;
    let _e6 = (*i);
    return (_e5 - _e6);
}

fn h(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e5 = p_3;
    return fract((sin(dot(_e5, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e5 = p_5;
    i_1 = floor(_e5);
    let _e8 = p_5;
    f = fract(_e8);
    let _e11 = f;
    let _e12 = f;
    let _e16 = f;
    f = ((_e11 * _e12) * (vec2(3f) - (2f * _e16)));
    let _e21 = i_1;
    let _e22 = h(_e21);
    let _e23 = i_1;
    let _e28 = h((_e23 + vec2<f32>(1f, 0f)));
    let _e29 = f;
    let _e32 = i_1;
    let _e37 = h((_e32 + vec2<f32>(0f, 1f)));
    let _e38 = i_1;
    let _e42 = h((_e38 + vec2(1f)));
    let _e43 = f;
    let _e46 = f;
    return mix(mix(_e22, _e28, _e29.x), mix(_e37, _e42, _e43.x), _e46.y);
}

fn main_1() {
    var q: vec2<f32>;
    var d: f32;
    var l: f32;
    var li: f32;
    var local: f32;

    let _e3 = vq_1;
    q = _e3.xy;
    let _e6 = q;
    let _e7 = q;
    let _e10 = vc_1;
    let _e14 = vn(((_e7 * 2.6f) + vec2(_e10.y)));
    let _e15 = q;
    let _e18 = vc_1;
    let _e22 = vn(((_e15 * 2.6f) - vec2(_e18.y)));
    let _e29 = q;
    let _e32 = vc_1;
    let _e36 = vn(((_e29 * 7f) + vec2(_e32.y)));
    let _e37 = q;
    let _e40 = vc_1;
    let _e44 = vn(((_e37 * 7f) - vec2(_e40.y)));
    q = (_e6 + (((vec2<f32>(_e14, _e22) - vec2(0.5f)) * 0.42f) + ((vec2<f32>(_e36, _e44) - vec2(0.5f)) * 0.16f)));
    let _e53 = q;
    d = length(_e53);
    let _e56 = d;
    if (_e56 > 1f) {
        discard;
    }
    let _e59 = q;
    let _e62 = d;
    let _e63 = d;
    l = dot(vec3<f32>(_e59.x, _e59.y, sqrt(max(0f, (1f - (_e62 * _e63))))), vec3<f32>(-0.6187637f, 0.6986041f, 0.35928214f));
    let _e83 = vc_1;
    let _e85 = l;
    let _e89 = vc_1;
    let _e96 = q;
    let _e99 = vc_1;
    let _e103 = vn(((_e96 * 3f) + vec2(_e99.y)));
    li = clamp(((((_e83.x + (_e85 * 0.3f)) + (_e89.z * 0.34f)) - 0.2f) + ((_e103 - 0.5f) * 0.16f)), 0f, 1f);
    let _e114 = li;
    let _e117 = li;
    let _e126 = d;
    let _e131 = vq_1;
    let _e133 = vq_1;
    let _e137 = vc_1;
    let _e141 = vn(((_e133.xy * 3f) + vec2(_e137.y)));
    let _e149 = vq_1;
    if (_e149.z < 0.25f) {
        local = 0.8f;
    } else {
        local = 1f;
    }
    let _e156 = local;
    pc_fragColor = vec4<f32>(1f, _e114, smoothstep(0.5f, 0.2f, (abs((_e117 - 0.42f)) * 2f)), ((smoothstep(1f, 0.93f, _e126) * smoothstep(-0.06f, 0.2f, (_e131.z + ((_e141 - 0.5f) * 0.24f)))) * _e156));
    return;
}

fn main_2() {
    main_1();
    return;
}

@fragment
fn main(@location(0) vq: vec3<f32>, @location(1) vc: vec3<f32>) -> FragmentOutput {
    vq_1 = vq;
    vc_1 = vc;
    main_2();
    let _e11 = pc_fragColor;
    return FragmentOutput(_e11);
}
