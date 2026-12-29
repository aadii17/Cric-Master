struct UBO {
    u: array<vec4<f32>, 15>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> c: vec3<f32>;
var<private> hi: vec3<f32>;
var<private> lo: vec3<f32>;
var<private> sd: vec3<f32>;
var<private> n: f32;
var<private> wm: f32;
var<private> gl: f32;
var<private> du: f32;
@group(1) @binding(0)
var T_p: texture_2d<f32>;
@group(1) @binding(1)
var S_p: sampler;
var<private> d_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e22 = x_1;
    let _e23 = x_1;
    return (sign(_e18) * log((abs(_e20) + sqrt(((_e22 * _e23) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e18 = p_1;
    let _e21 = p_1;
    return vec2<f32>(_e18.x, (1f - _e21.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e19 = x_3;
    (*i) = trunc(_e19);
    let _e21 = x_3;
    let _e22 = (*i);
    return (_e21 - _e22);
}

fn h(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e20 = p_3;
    return fract((sin(dot(_e20, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn main_1() {
    var v: vec3<f32>;
    var y: f32;
    var az: f32;
    var da: f32;
    var o: vec3<f32>;
    var k: vec3<f32>;
    var li: f32;
    var cl: vec3<f32>;
    var s: f32;
    var g0_: vec3<f32> = vec3<f32>(-0.91550416f, 0.19570088f, 0.35150158f);
    var gs: f32;
    var r1_: vec2<f32>;
    var an: f32;
    var di: f32;
    var ray: f32;
    var s2_: vec2<f32>;

    let _e18 = d_1;
    v = normalize(_e18);
    let _e21 = v;
    y = max(_e21.y, 0f);
    let _e26 = v;
    let _e28 = v;
    az = atan2(_e26.x, -(_e28.z));
    let _e33 = az;
    da = (_e33 + 1.5708f);
    let _e37 = da;
    let _e39 = da;
    da = atan2(sin(_e37), cos(_e39));
    let _e43 = da;
    let _e45 = da;
    let _e52 = v;
    let _e63 = fl(vec2<f32>((0.5f + ((_e43 + (0.6f * sin(_e45))) / 6.28318f)), clamp(((asin(_e52.y) + 0.05f) / 1f), 0f, 1f)));
    let _e65 = textureSampleLevel(T_p, S_p, _e63, 0f);
    o = _e65.xyz;
    let _e68 = a;
    let _e69 = b;
    let _e72 = y;
    k = mix(_e68, _e69, vec3(smoothstep(0f, 0.15f, _e72)));
    let _e77 = k;
    let _e78 = c;
    let _e81 = y;
    k = mix(_e77, _e78, vec3(smoothstep(0.13f, 0.25f, _e81)));
    let _e85 = k;
    let _e90 = du;
    let _e93 = y;
    k = mix(_e85, vec3<f32>(1.0202f, 0.2441f, 0.3157f), vec3(((_e90 * smoothstep(0.09f, 0.036f, _e93)) * 0.92f)));
    let _e100 = k;
    let _e105 = du;
    let _e108 = y;
    k = mix(_e100, vec3<f32>(1.0469f, 0.5439f, 0.3343f), vec3((_e105 * smoothstep(0.03f, 0.012f, _e108))));
    let _e115 = o;
    li = smoothstep(0.22f, 0.9f, _e115.y);
    let _e119 = lo;
    let _e120 = hi;
    let _e121 = li;
    cl = mix(_e119, _e120, vec3(_e121));
    let _e125 = cl;
    let _e130 = lo;
    let _e131 = n;
    let _e136 = o;
    let _e142 = y;
    let _e145 = wm;
    let _e146 = n;
    cl = mix(_e125, mix(vec3<f32>(1f, 0.66f, 0.36f), _e130, vec3((_e131 * 0.9f))), vec3((((_e136.z * 0.6f) * smoothstep(0.5f, 0.03f, _e142)) * max(_e145, (_e146 * 0.62f)))));
    let _e153 = k;
    let _e154 = cl;
    let _e155 = o;
    let _e160 = v;
    let _e170 = y;
    k = mix(_e153, _e154, vec3(((_e155.x * (1f - smoothstep(0f, 0.05f, -(_e160.y)))) * mix(0.86f, 1f, smoothstep(0.02f, 0.12f, _e170)))));
    let _e176 = v;
    let _e177 = sd;
    s = max(dot(_e176, _e177), 0f);
    {
        let _e193 = v;
        let _e194 = g0_;
        gs = max(dot(_e193, _e194), 0f);
        let _e199 = v;
        let _e203 = v;
        r1_ = vec2<f32>((_e199.y - 0.2103f), dot(_e203, vec3<f32>(-0.345f, 0f, -0.9386f)));
        let _e213 = r1_;
        let _e215 = r1_;
        an = atan2(_e213.x, _e215.y);
        let _e219 = r1_;
        di = length(_e219);
        let _e224 = an;
        let _e233 = an;
        let _e243 = an;
        ray = (((smoothstep(0.05f, 0f, abs((_e224 + 0.252f))) * 0.26f) + (smoothstep(0.05f, 0f, abs((_e233 + 0.62f))) * 0.16f)) + (smoothstep(0.03f, 0f, abs((_e243 + 0.95f))) * 0.14f));
        let _e252 = k;
        let _e257 = gs;
        let _e262 = gs;
        let _e268 = ray;
        let _e271 = di;
        let _e276 = di;
        let _e280 = gl;
        k = mix(_e252, vec3<f32>(1.3f, 1.1f, 1.05f), vec3(clamp(((((pow(_e257, 240f) * 0.5f) + (pow(_e262, 1500f) * 0.6f)) + ((_e268 * smoothstep(0.03f, 0.09f, _e271)) * smoothstep(0.36f, 0.12f, _e276))) * _e280), 0f, 1f)));
    }
    let _e287 = az;
    let _e288 = v;
    s2_ = (vec2<f32>(_e287, _e288.y) * 70f);
    let _e294 = k;
    let _e296 = s2_;
    let _e298 = h(floor(_e296));
    let _e302 = s2_;
    let _e310 = n;
    let _e313 = o;
    let _e318 = du;
    k = (_e294 + vec3(((((step(0.985f, _e298) * smoothstep(0.16f, 0.05f, length((fract(_e302) - vec2(0.5f))))) * _e310) * (1f - _e313.x)) * (1f - _e318))));
    let _e323 = k;
    pc_fragColor = vec4<f32>(_e323.x, _e323.y, _e323.z, 1f);
    return;
}

fn main_2() {
    let _e20 = global.u[8];
    a = _e20.xyz;
    let _e24 = global.u[9];
    b = _e24.xyz;
    let _e28 = global.u[10];
    c = _e28.xyz;
    let _e32 = global.u[11];
    hi = _e32.xyz;
    let _e36 = global.u[12];
    lo = _e36.xyz;
    let _e40 = global.u[13];
    sd = _e40.xyz;
    let _e44 = global.u[13];
    n = _e44.w;
    let _e48 = global.u[14];
    wm = _e48.x;
    let _e52 = global.u[14];
    gl = _e52.y;
    let _e56 = global.u[14];
    du = _e56.z;
    main_1();
    pc_fragColor.w = 0f;
    return;
}

@fragment
fn main(@location(0) d: vec3<f32>) -> FragmentOutput {
    d_1 = d;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
