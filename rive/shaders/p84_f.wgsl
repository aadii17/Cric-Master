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
var<private> uGo: f32;
var<private> v_1: vec4<f32>;
var<private> w_1: vec2<f32>;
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

fn h1_(p_2: vec2<f32>) -> f32 {
    var p_3: vec2<f32>;

    p_3 = p_2;
    let _e13 = p_3;
    return fract((sin(dot(_e13, vec2<f32>(41.3f, 289.1f))) * 43758.5f));
}

fn vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    i_1 = floor(_e13);
    let _e16 = p_5;
    f = fract(_e16);
    let _e19 = f;
    let _e20 = f;
    let _e24 = f;
    f = ((_e19 * _e20) * (vec2(3f) - (2f * _e24)));
    let _e29 = i_1;
    let _e30 = h1_(_e29);
    let _e31 = i_1;
    let _e36 = h1_((_e31 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i_1;
    let _e45 = h1_((_e40 + vec2<f32>(0f, 1f)));
    let _e46 = i_1;
    let _e50 = h1_((_e46 + vec2(1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e30, _e36, _e37.x), mix(_e45, _e50, _e51.x), _e54.y);
}

fn main_1() {
    var s: f32;
    var e: f32;
    var c: vec3<f32> = vec3<f32>(1f, 0.4342f, 0.162f);
    var k: vec3<f32> = vec3<f32>(1f, 0.9387f, 0.6724f);
    var f_1: f32;
    var a: f32;

    let _e11 = v_1;
    s = _e11.x;
    let _e14 = v_1;
    e = abs(_e14.y);
    let _e23 = c;
    let _e30 = s;
    c = mix(_e23, vec3<f32>(1f, 0.2542f, 0.107f), vec3(smoothstep(34f, 62f, _e30)));
    let _e34 = c;
    let _e41 = s;
    c = mix(_e34, vec3<f32>(0.956f, 0.162f, 0.1329f), vec3(smoothstep(62f, 100f, _e41)));
    let _e45 = c;
    let _e52 = s;
    c = mix(_e45, vec3<f32>(0.855f, 0.1441f, 0.2232f), vec3(smoothstep(100f, 160f, _e52)));
    let _e56 = c;
    let _e63 = s;
    c = mix(_e56, vec3<f32>(0.6867f, 0.1384f, 0.3712f), vec3(smoothstep(160f, 250f, _e63)));
    let _e67 = c;
    let _e74 = s;
    c = mix(_e67, vec3<f32>(0.3515f, 0.1221f, 0.5776f), vec3(smoothstep(250f, 345f, _e74)));
    let _e78 = c;
    let _e85 = s;
    c = mix(_e78, vec3<f32>(0.1946f, 0.0976f, 0.6308f), vec3(smoothstep(345f, 480f, _e85)));
    let _e94 = k;
    let _e101 = s;
    k = mix(_e94, vec3<f32>(1f, 0.7913f, 0.4233f), vec3(smoothstep(34f, 66f, _e101)));
    let _e105 = k;
    let _e112 = s;
    k = mix(_e105, vec3<f32>(1f, 0.552f, 0.3325f), vec3(smoothstep(66f, 104f, _e112)));
    let _e116 = k;
    let _e123 = s;
    k = mix(_e116, vec3<f32>(1f, 0.3712f, 0.305f), vec3(smoothstep(104f, 160f, _e123)));
    let _e127 = k;
    let _e134 = s;
    k = mix(_e127, vec3<f32>(0.8714f, 0.2705f, 0.4233f), vec3(smoothstep(160f, 240f, _e134)));
    let _e138 = k;
    let _e145 = s;
    k = mix(_e138, vec3<f32>(0.5776f, 0.2384f, 0.6445f), vec3(smoothstep(240f, 345f, _e145)));
    let _e149 = k;
    let _e156 = s;
    k = mix(_e149, vec3<f32>(0.3231f, 0.1946f, 0.7305f), vec3(smoothstep(345f, 480f, _e156)));
    let _e160 = c;
    let _e161 = k;
    let _e164 = e;
    let _e166 = v_1;
    c = mix(_e160, _e161, vec3((smoothstep(0.6f, 0.06f, _e164) * step(_e166.w, 0.95f))));
    let _e176 = s;
    let _e179 = uT;
    let _e183 = w_1;
    let _e186 = vn(vec2<f32>(((_e176 * 0.019f) + (_e179 * 5.5f)), _e183.y));
    let _e189 = uA;
    f_1 = mix(1f, (0.66f + (0.68f * _e186)), min(_e189, 1f));
    let _e194 = w_1;
    let _e198 = v_1;
    let _e201 = e;
    let _e206 = v_1;
    let _e212 = v_1;
    let _e218 = f_1;
    let _e220 = uGo;
    let _e223 = uGo;
    let _e228 = s;
    a = (((((_e194.x * smoothstep(1f, (1f - _e198.w), _e201)) * smoothstep(1f, 0.42f, _e206.z)) * smoothstep(0f, 0.1f, (_e212.z + 0.02f))) * _e218) * smoothstep((_e220 * 560f), ((_e223 * 560f) - 60f), _e228));
    let _e232 = a;
    let _e237 = s;
    a = (_e232 * mix(1f, 0.6f, smoothstep(130f, 430f, _e237)));
    let _e241 = c;
    let _e242 = a;
    let _e243 = (_e241 * _e242);
    let _e244 = a;
    pc_fragColor = vec4<f32>(_e243.x, _e243.y, _e243.z, (_e244 * 0.82f));
    return;
}

fn main_2() {
    let _e13 = global.u[8];
    uT = _e13.x;
    let _e17 = global.u[8];
    uA = _e17.y;
    let _e21 = global.u[8];
    uGo = _e21.z;
    main_1();
    let _e24 = gl_FragCoord_1;
    dist = vec4(_e24.w);
    return;
}

@fragment
fn main(@location(0) v: vec4<f32>, @location(1) w: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    v_1 = v;
    w_1 = w;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e27 = pc_fragColor;
    let _e29 = dist;
    return FragmentOutput(_e27, _e29);
}
