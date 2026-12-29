struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) a: vec3<f32>,
    @location(1) b: vec3<f32>,
    @location(2) v: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
@group(1) @binding(0)
var T_tD: texture_2d<f32>;
@group(1) @binding(1)
var S_tD: sampler;
@group(1) @binding(2)
var T_tM: texture_2d<f32>;
@group(1) @binding(3)
var S_tM: sampler;
@group(1) @binding(4)
var T_tL: texture_2d<f32>;
@group(1) @binding(5)
var S_tL: sampler;
var<private> position_1: vec3<f32>;
var<private> iA_1: vec4<f32>;
var<private> iB_1: vec4<f32>;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> v: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e19 = x_1;
    return (sign(_e14) * log((abs(_e16) + sqrt(((_e18 * _e19) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e14 = p_1;
    let _e17 = p_1;
    return vec2<f32>(_e14.x, (1f - _e17.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    (*i) = trunc(_e15);
    let _e17 = x_3;
    let _e18 = (*i);
    return (_e17 - _e18);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e19 = c_1;
    let _e32 = c_1;
    let _e35 = mix((_e14.xyz / vec3(12.92f)), pow(((_e19.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e32.xyz));
    let _e36 = c_1;
    return vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e20 = p_3;
    let _e24 = p_3;
    let _e28 = p_3;
    let _e31 = p_3;
    let _e36 = p_3;
    return (vec3<f32>(((_e20.x - 892.5f) * _e24.z), ((440.5f - _e28.y) * _e31.z), (-1155f * _e36.z)) / vec3(1155f));
}

fn tu(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e20 = p_5;
    let _e30 = p_5;
    return vec2<f32>(((((_e20.x + 1f) / 102.08f) + 0.5f) / 18f), ((((_e30.y - 809.75f) / 9.5f) + 0.5f) / 8f));
}

fn main_1() {
    var t: f32;
    var w: f32;
    var l: f32;
    var q: vec2<f32>;
    var u: vec2<f32>;
    var lo: vec3<f32>;
    var m: vec3<f32>;
    var hi: vec3<f32>;
    var s: f32;
    var local: vec3<f32>;
    var k: f32;
    var g: f32;

    let _e18 = position_1;
    t = _e18.y;
    let _e21 = uA;
    let _e22 = uT;
    let _e25 = iA_1;
    let _e30 = iB_1;
    let _e36 = uT;
    let _e39 = iA_1;
    w = (_e21 * ((sin((((_e22 * 1.5f) + (_e25.x * 0.011f)) + _e30.w)) * 0.07f) + (sin(((_e36 * 0.6f) + (_e39.x * 0.004f))) * 0.09f)));
    let _e50 = iB_1;
    let _e52 = w;
    l = (_e50.x + _e52);
    let _e55 = iA_1;
    let _e57 = position_1;
    let _e59 = iB_1;
    let _e63 = l;
    let _e64 = iA_1;
    let _e69 = t;
    let _e71 = t;
    let _e74 = iA_1;
    let _e76 = iA_1;
    let _e78 = t;
    let _e82 = l;
    let _e84 = l;
    let _e86 = t;
    q = vec2<f32>(((_e55.x + (_e57.x * _e59.y)) + ((((_e63 * _e64.w) * 0.62f) * _e69) * _e71)), (_e74.y - ((_e76.w * _e78) * (1f - (((0.16f * _e82) * _e84) * _e86)))));
    let _e93 = q;
    let _e98 = tu((_e93 - vec2<f32>(0f, 1.5f)));
    u = _e98;
    let _e100 = u;
    let _e102 = textureSampleLevel(T_tD, S_tD, _e100, 0f);
    let _e103 = S2L(_e102);
    lo = _e103.xyz;
    let _e106 = u;
    let _e108 = textureSampleLevel(T_tM, S_tM, _e106, 0f);
    let _e109 = S2L(_e108);
    m = _e109.xyz;
    let _e112 = u;
    let _e114 = textureSampleLevel(T_tL, S_tL, _e112, 0f);
    let _e115 = S2L(_e114);
    hi = _e115.xyz;
    let _e118 = iB_1;
    s = _e118.z;
    let _e121 = s;
    if (_e121 < 0.56f) {
        let _e124 = lo;
        let _e127 = m;
        let _e130 = s;
        local = mix((_e124 * 0.82f), (_e127 * 0.95f), vec3((_e130 / 0.56f)));
    } else {
        let _e135 = m;
        let _e138 = hi;
        let _e141 = s;
        local = mix((_e135 * 0.95f), (_e138 * 1.1f), vec3(pow(((_e141 - 0.56f) / 0.44f), 1.5f)));
    }
    let _e151 = local;
    b = _e151;
    let _e152 = lo;
    let _e155 = b;
    a = mix((_e152 * 0.5f), _e155, vec3(0.16f));
    {
        let _e163 = q;
        let _e171 = q;
        let _e177 = q;
        k = (mix(1f, 0.56f, smoothstep(838f, 872f, _e163.y)) * (1f + ((0.15f * smoothstep(806f, 822f, _e171.y)) * smoothstep(848f, 833f, _e177.y))));
        let _e186 = q;
        g = smoothstep(828f, 862f, _e186.y);
        let _e190 = a;
        let _e191 = k;
        let _e200 = g;
        a = (_e190 * (_e191 * mix(vec3<f32>(0.96f, 1f, 1f), vec3<f32>(0.72f, 0.95f, 1.25f), vec3(_e200))));
        let _e205 = b;
        let _e206 = k;
        let _e215 = g;
        b = (_e205 * (_e206 * mix(vec3<f32>(0.98f, 1f, 1f), vec3<f32>(0.76f, 0.96f, 1.3f), vec3(_e215))));
    }
    let _e220 = position_1;
    let _e222 = t;
    v = vec2<f32>(_e220.x, _e222);
    let _e225 = projectionMatrix;
    let _e226 = modelViewMatrix;
    let _e228 = q;
    let _e229 = iA_1;
    let _e231 = t;
    let _e238 = put(vec3<f32>(_e228.x, _e228.y, (_e229.z - (_e231 * 0.004f))));
    gl_Position = ((_e225 * _e226) * vec4<f32>(_e238.x, _e238.y, _e238.z, 1f));
    return;
}

fn main_2() {
    let _e21 = global.u[0];
    let _e24 = global.u[1];
    let _e27 = global.u[2];
    let _e30 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w), vec4<f32>(_e30.x, _e30.y, _e30.z, _e30.w));
    let _e54 = global.u[4];
    let _e57 = global.u[5];
    let _e60 = global.u[6];
    let _e63 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w), vec4<f32>(_e63.x, _e63.y, _e63.z, _e63.w));
    let _e87 = global.u[8];
    uT = _e87.x;
    let _e91 = global.u[8];
    uA = _e91.y;
    main_1();
    let _e94 = gl_Position;
    let _e96 = gl_Position;
    gl_Position.z = ((_e94.z + _e96.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>, @location(2) iB: vec4<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    iB_1 = iB;
    main_2();
    let _e41 = a;
    let _e43 = b;
    let _e45 = v;
    let _e47 = gl_Position;
    return VertexOutput(_e41, _e43, _e45, _e47);
}
