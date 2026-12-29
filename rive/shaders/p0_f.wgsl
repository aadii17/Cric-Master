struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

var<private> u_1: vec2<f32>;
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
    let _e4 = p_3;
    return fract((sin(dot(_e4, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e4 = p_5;
    i_1 = floor(_e4);
    let _e7 = p_5;
    f = fract(_e7);
    let _e10 = f;
    let _e11 = f;
    let _e15 = f;
    f = ((_e10 * _e11) * (vec2(3f) - (2f * _e15)));
    let _e20 = i_1;
    let _e21 = h(_e20);
    let _e22 = i_1;
    let _e27 = h((_e22 + vec2<f32>(1f, 0f)));
    let _e28 = f;
    let _e31 = i_1;
    let _e36 = h((_e31 + vec2<f32>(0f, 1f)));
    let _e37 = i_1;
    let _e41 = h((_e37 + vec2(1f)));
    let _e42 = f;
    let _e45 = f;
    return mix(mix(_e21, _e27, _e28.x), mix(_e36, _e41, _e42.x), _e45.y);
}

fn fb(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e4 = p_7;
    let _e5 = vn(_e4);
    let _e8 = p_7;
    let _e14 = vn(((_e8 * 2.1f) + vec2(3f)));
    let _e18 = p_7;
    let _e24 = vn(((_e18 * 4.3f) + vec2(7f)));
    let _e28 = p_7;
    let _e34 = vn(((_e28 * 8.7f) + vec2(1f)));
    return ((((_e5 * 0.5f) + (_e14 * 0.27f)) + (_e24 * 0.15f)) + (_e34 * 0.08f));
}

fn main_1() {
    var az: f32;
    var el: f32;
    var p_8: vec2<f32>;
    var ci: f32;

    let _e2 = u_1;
    az = ((_e2.x - 0.5f) * 6.28318f);
    let _e9 = u_1;
    el = ((_e9.y * 1f) - 0.05f);
    let _e16 = az;
    let _e19 = el;
    let _e23 = el;
    let _e26 = az;
    p_8 = vec2<f32>(((_e16 * 2.2f) - (_e19 * 3f)), ((_e23 * 15f) + (_e26 * 2.6f)));
    let _e32 = p_8;
    let _e33 = p_8;
    let _e38 = fb((_e33 * vec2<f32>(0.7f, 1.4f)));
    let _e43 = fb((_e32 + vec2((_e38 * 1.8f))));
    ci = _e43;
    let _e47 = ci;
    let _e51 = el;
    pc_fragColor = vec4<f32>(((smoothstep(0.55f, 0.82f, _e47) * smoothstep(0.1f, 0.24f, _e51)) * 0.3f), 0.9f, 0f, 1f);
    return;
}

fn main_2() {
    main_1();
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>) -> FragmentOutput {
    u_1 = u;
    main_2();
    let _e7 = pc_fragColor;
    return FragmentOutput(_e7);
}
