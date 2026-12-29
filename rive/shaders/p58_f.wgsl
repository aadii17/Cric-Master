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
var<private> sp: vec2<f32>;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> n_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e14 = x_1;
    return (sign(_e9) * log((abs(_e11) + sqrt(((_e13 * _e14) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e9 = p_1;
    let _e12 = p_1;
    return vec2<f32>(_e9.x, (1f - _e12.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e10 = x_3;
    (*i) = trunc(_e10);
    let _e12 = x_3;
    let _e13 = (*i);
    return (_e12 - _e13);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e14 = c_1;
    let _e27 = c_1;
    let _e30 = mix((_e9.xyz / vec3(12.92f)), pow(((_e14.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e27.xyz));
    let _e31 = c_1;
    return vec4<f32>(_e30.x, _e30.y, _e30.z, _e31.w);
}

fn el(q: vec2<f32>, c_2: vec2<f32>, r: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var c_3: vec2<f32>;
    var r_1: vec2<f32>;

    q_1 = q;
    c_3 = c_2;
    r_1 = r;
    let _e16 = q_1;
    let _e17 = c_3;
    let _e19 = r_1;
    return length(((_e16 - _e17) / _e19));
}

fn main_1() {
    var q_2: vec2<f32>;
    var r_2: f32;
    var b: vec3<f32>;
    var s: vec3<f32>;
    var a: f32;
    var o: f32;
    var i_1: f32;
    var c_4: vec3<f32>;
    var e: vec4<f32>;
    var w: f32;

    let _e10 = n_1;
    q_2 = normalize(_e10).xy;
    let _e14 = q_2;
    r_2 = length(_e14);
    let _e17 = q_2;
    let _e20 = r_2;
    let _e21 = r_2;
    b = vec3<f32>(_e17.x, _e17.y, sqrt(max(0f, (1f - (_e20 * _e21)))));
    let _e30 = b;
    s = _e30;
    {
        let _e32 = sp;
        a = _e32.x;
        let _e35 = a;
        o = cos(_e35);
        let _e38 = a;
        i_1 = sin(_e38);
        let _e41 = s;
        let _e43 = o;
        let _e44 = i_1;
        let _e45 = i_1;
        let _e47 = o;
        let _e51 = s;
        let _e53 = (mat2x2<f32>(vec2<f32>(_e43, _e44), vec2<f32>(-(_e45), _e47)) * _e51.xz);
        s.x = _e53.x;
        s.z = _e53.y;
        let _e58 = sp;
        a = _e58.y;
        let _e60 = a;
        o = cos(_e60);
        let _e62 = a;
        i_1 = sin(_e62);
        let _e64 = s;
        let _e66 = o;
        let _e67 = i_1;
        let _e68 = i_1;
        let _e70 = o;
        let _e74 = s;
        let _e76 = (mat2x2<f32>(vec2<f32>(_e66, _e67), vec2<f32>(-(_e68), _e70)) * _e74.yz);
        s.y = _e76.x;
        s.z = _e76.y;
    }
    let _e89 = q_2;
    let _e97 = el(_e89, vec2<f32>(0.12f, -0.26f), vec2<f32>(0.42f, 0.3f));
    c_4 = mix(vec3<f32>(0.3712f, 0.003f, 0.0015f), vec3<f32>(0.1878f, 0f, 0f), vec3(exp(-(pow(_e97, 2f)))));
    let _e105 = c_4;
    let _e112 = q_2;
    let _e119 = el(_e112, vec2<f32>(0.2f, 0.36f), vec2<f32>(0.64f, 0.36f));
    c_4 = mix(_e105, vec3<f32>(0.8714f, 0.0091f, 0.0103f), vec3(smoothstep(1.1f, 0.74f, _e119)));
    let _e123 = c_4;
    let _e130 = q_2;
    let _e133 = q_2;
    c_4 = mix(_e123, vec3<f32>(0.5647f, 0.003f, 0.0252f), vec3((smoothstep(0.5f, 0.62f, (_e130.y + (0.12f * abs((_e133.x - 0.1f))))) * 0.9f)));
    let _e145 = c_4;
    let _e152 = r_2;
    let _e159 = q_2;
    c_4 = mix(_e145, vec3<f32>(0.8228f, 0.0116f, 0.0723f), vec3(((smoothstep(0.1f, 0f, abs((_e152 - 0.86f))) * smoothstep(0.1f, 0.5f, _e159.y)) * 0.8f)));
    let _e167 = c_4;
    let _e174 = q_2;
    let _e181 = el(_e174, vec2<f32>(0.18f, 0.42f), vec2<f32>(0.42f, 0.17f));
    c_4 = mix(_e167, vec3<f32>(1f, 0.0685f, 0.0648f), vec3((smoothstep(1f, 0.3f, _e181) * 0.7f)));
    let _e187 = c_4;
    let _e194 = q_2;
    let _e201 = el(_e194, vec2<f32>(0.21f, 0.43f), vec2<f32>(0.2f, 0.1f));
    c_4 = mix(_e187, vec3<f32>(1f, 0.3712f, 0.402f), vec3(smoothstep(1f, 0.25f, _e201)));
    let _e205 = c_4;
    let _e212 = q_2;
    let _e219 = el(_e212, vec2<f32>(0.72f, 0.3f), vec2<f32>(0.1f, 0.24f));
    c_4 = mix(_e205, vec3<f32>(0.0723f, 0.0024f, 0.0144f), vec3((smoothstep(1f, 0.2f, _e219) * 0.7f)));
    let _e225 = c_4;
    let _e232 = r_2;
    let _e236 = q_2;
    let _e243 = q_2;
    c_4 = mix(_e225, vec3<f32>(0.7913f, 0.0232f, 0.0423f), vec3(((smoothstep(0.79f, 0.87f, _e232) * smoothstep(0.2f, 0.55f, _e236.x)) * smoothstep(-0.4f, 0.05f, _e243.y))));
    let _e249 = c_4;
    let _e258 = q_2;
    let _e265 = q_2;
    c_4 = mix(_e249, vec3<f32>(0.807f, 0.006f, 0.0052f), vec3(((smoothstep(-0.34f, -0.52f, _e258.x) * smoothstep(-0.8f, -0.1f, _e265.y)) * 0.85f)));
    let _e273 = c_4;
    let _e280 = r_2;
    let _e286 = q_2;
    let _e293 = q_2;
    c_4 = mix(_e273, vec3<f32>(1f, 0.0685f, 0.006f), vec3((smoothstep(0.68f, 0.88f, _e280) * max(smoothstep(-0.05f, -0.45f, _e286.y), smoothstep(-0.3f, -0.62f, _e293.x)))));
    let _e300 = c_4;
    let _e307 = r_2;
    let _e313 = q_2;
    let _e320 = q_2;
    let _e326 = q_2;
    c_4 = mix(_e300, vec3<f32>(1f, 0.3813f, 0.0116f), vec3((smoothstep(0.8f, 0.95f, _e307) * max(smoothstep(-0.35f, -0.75f, _e313.x), (smoothstep(-0.3f, -0.75f, _e320.y) * smoothstep(0.65f, -0.1f, _e326.x))))));
    let _e334 = s;
    let _e336 = s;
    let _e345 = textureSample(T_m, S_m, ((vec2<f32>(_e334.x, -(_e336.y)) * 0.4805f) + vec2(0.5f)));
    let _e346 = S2L(_e345);
    e = _e346;
    let _e348 = e;
    let _e350 = e;
    let _e352 = e;
    let _e357 = (_e350.xyz / vec3(max(_e352.w, 0.001f)));
    e.x = _e357.x;
    e.y = _e357.y;
    e.z = _e357.z;
    let _e364 = c_4;
    let _e365 = e;
    let _e376 = b;
    let _e384 = e;
    let _e388 = s;
    let _e394 = r_2;
    c_4 = mix(_e364, (_e365.xyz * mix(vec3(1f), vec3<f32>(1f, 0.8f, 0.62f), vec3((smoothstep(0.1f, -0.7f, _e376.y) * 0.5f)))), vec3(((_e384.w * smoothstep(0f, 0.2f, _e388.z)) * smoothstep(1f, 0.93f, _e394))));
    let _e399 = c_4;
    let _e406 = q_2;
    let _e414 = el(_e406, vec2<f32>(-0.61f, -0.14f), vec2(0.07f));
    c_4 = mix(_e399, vec3<f32>(1f, 0.3231f, 0.0513f), vec3((smoothstep(1f, 0.2f, _e414) * 0.8f)));
    let _e420 = c_4;
    let _e427 = q_2;
    let _e435 = el(_e427, vec2<f32>(-0.42f, -0.57f), vec2(0.08f));
    c_4 = mix(_e420, vec3<f32>(1f, 0.2542f, 0.0423f), vec3((smoothstep(1f, 0.2f, _e435) * 0.7f)));
    let _e441 = c_4;
    let _e448 = q_2;
    let _e457 = el(_e448, vec2<f32>(-0.8f, -0.08f), vec2<f32>(0.085f, 0.2f));
    c_4 = mix(_e441, vec3<f32>(1f, 0.9047f, 0.8228f), vec3(smoothstep(1f, 0.35f, _e457)));
    let _e466 = q_2;
    w = (0.055f + (0.045f * smoothstep(0.4f, -0.7f, _e466.y)));
    let _e472 = c_4;
    let _e478 = w;
    let _e483 = w;
    let _e485 = r_2;
    c_4 = mix(_e472, vec3<f32>(1f, 0.6867f, 0.2789f), vec3((smoothstep((1f - (_e478 * 2.1f)), (1f - _e483), _e485) * 0.9f)));
    let _e491 = c_4;
    let _e497 = w;
    let _e500 = w;
    let _e504 = r_2;
    c_4 = mix(_e491, vec3<f32>(1f, 0.95f, 0.84f), vec3(smoothstep((1f - _e497), (1f - (_e500 * 0.45f)), _e504)));
    let _e508 = c_4;
    pc_fragColor = vec4<f32>(_e508.x, _e508.y, _e508.z, 1f);
    return;
}

fn main_2() {
    let _e12 = global.u[8];
    sp = _e12.xy;
    main_1();
    let _e15 = gl_FragCoord_1;
    dist = vec4(_e15.w);
    return;
}

@fragment
fn main(@location(0) n: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    n_1 = n;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e23 = pc_fragColor;
    let _e25 = dist;
    return FragmentOutput(_e23, _e25);
}
