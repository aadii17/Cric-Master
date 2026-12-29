struct UBO {
    u: array<vec4<f32>, 14>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> vq_1: vec2<f32>;
var<private> va_1: vec4<f32>;
var<private> v0_1: vec3<f32>;
var<private> v1_1: vec3<f32>;
var<private> dp_1: f32;
var<private> pc_fragColor: vec4<f32>;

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

fn main_1() {
    var so: f32;
    var e: f32;
    var al: f32;
    var u: f32;
    var w: f32;
    var L: f32;
    var c: vec3<f32>;

    let _e14 = va_1;
    let _e18 = dp_1;
    so = clamp(max(_e14.w, (smoothstep(3.4f, 1.8f, _e18) * 0.6f)), 0.08f, 0.95f);
    let _e27 = vq_1;
    e = abs(_e27.y);
    let _e33 = so;
    let _e35 = e;
    let _e39 = vq_1;
    al = (smoothstep(1f, (1f - _e33), _e35) * smoothstep(0f, 0.12f, _e39.x));
    let _e44 = vq_1;
    let _e46 = vq_1;
    u = (_e44.x + (_e46.y * 0.05f));
    let _e53 = so;
    w = (0.018f + (_e53 * 0.07f));
    let _e58 = va_1;
    let _e60 = w;
    let _e62 = va_1;
    let _e64 = w;
    let _e66 = u;
    let _e68 = va_1;
    let _e70 = w;
    let _e72 = va_1;
    let _e74 = w;
    let _e76 = u;
    let _e79 = va_1;
    let _e83 = so;
    let _e87 = va_1;
    let _e91 = so;
    let _e95 = vq_1;
    L = ((smoothstep((_e58.x - _e60), (_e62.x + _e64), _e66) * smoothstep((_e68.y + _e70), (_e72.y - _e74), _e76)) * smoothstep(((_e79.z - 0.16f) - (_e83 * 0.3f)), ((_e87.z + 0.16f) + (_e91 * 0.3f)), _e95.y));
    let _e100 = v0_1;
    let _e105 = vq_1;
    let _e110 = v1_1;
    let _e111 = L;
    c = mix((_e100 * mix(0.62f, 1.12f, smoothstep(0f, 0.6f, _e105.x))), _e110, vec3(_e111));
    let _e115 = c;
    let _e118 = vq_1;
    let _e122 = L;
    let _e130 = so;
    let _e135 = e;
    c = (_e115 * ((1f + ((0.16f * _e118.y) * (1f - (_e122 * 0.6f)))) + (0.12f * smoothstep((0.16f + (_e130 * 0.2f)), 0f, _e135))));
    let _e140 = c;
    let _e147 = uDusk;
    let _e150 = (_e140 * mix(vec3<f32>(0.42f, 0.5f, 0.88f), vec3(1f), vec3(_e147)));
    let _e151 = al;
    pc_fragColor = vec4<f32>(_e150.x, _e150.y, _e150.z, _e151);
    return;
}

fn main_2() {
    let _e16 = global.u[13];
    uDusk = _e16.x;
    main_1();
    return;
}

@fragment
fn main(@location(0) vq: vec2<f32>, @location(1) va: vec4<f32>, @location(2) v0_: vec3<f32>, @location(3) v1_: vec3<f32>, @location(4) dp: f32) -> FragmentOutput {
    vq_1 = vq;
    va_1 = va;
    v0_1 = v0_;
    v1_1 = v1_;
    dp_1 = dp;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
