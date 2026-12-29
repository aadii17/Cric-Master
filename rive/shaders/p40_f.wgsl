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
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> uShadeP: vec4<f32>;
@group(1) @binding(0)
var T_stone: texture_2d<f32>;
@group(1) @binding(1)
var S_stone: sampler;
@group(1) @binding(2)
var T_sheet: texture_2d<f32>;
@group(1) @binding(3)
var S_sheet: sampler;
@group(1) @binding(4)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(5)
var S_uShadeMap: sampler;
var<private> vC_1: vec3<f32>;
var<private> vN_1: vec3<f32>;
var<private> vW_1: vec3<f32>;
var<private> vF_1: vec3<f32>;
var<private> vU_1: vec2<f32>;
var<private> vQ_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;
var<private> gl_FrontFacing_1: bool;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e21 = x_1;
    return (sign(_e16) * log((abs(_e18) + sqrt(((_e20 * _e21) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e16 = p_1;
    let _e19 = p_1;
    return vec2<f32>(_e16.x, (1f - _e19.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e17 = x_3;
    (*i) = trunc(_e17);
    let _e19 = x_3;
    let _e20 = (*i);
    return (_e19 - _e20);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e16 = c_1;
    let _e21 = c_1;
    let _e34 = c_1;
    let _e37 = mix((_e16.xyz / vec3(12.92f)), pow(((_e21.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e34.xyz));
    let _e38 = c_1;
    return vec4<f32>(_e37.x, _e37.y, _e37.z, _e38.w);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e28 = p_3;
    let _e33 = ((_e28.x - 3.4f) + 25.6f);
    e = ((_e33 - (floor((_e33 / 51.2f)) * 51.2f)) - 25.6f);
    let _e41 = e;
    let _e43 = d;
    if (abs(_e41) < abs(_e43)) {
        {
            let _e46 = e;
            d = _e46;
            k = 0.86f;
        }
    }
    let _e48 = p_3;
    let _e53 = ((_e48.x - 16.5f) + 25.6f);
    e = ((_e53 - (floor((_e53 / 51.2f)) * 51.2f)) - 25.6f);
    let _e61 = e;
    let _e63 = d;
    if (abs(_e61) < abs(_e63)) {
        {
            let _e66 = e;
            d = _e66;
            k = 1f;
        }
    }
    let _e68 = p_3;
    let _e73 = ((_e68.x - 24.55f) + 25.6f);
    e = ((_e73 - (floor((_e73 / 51.2f)) * 51.2f)) - 25.6f);
    let _e81 = e;
    let _e83 = d;
    if (abs(_e81) < abs(_e83)) {
        {
            let _e86 = e;
            d = _e86;
            k = 0.72f;
        }
    }
    let _e88 = p_3;
    let _e93 = ((_e88.x - 33.95f) + 25.6f);
    e = ((_e93 - (floor((_e93 / 51.2f)) * 51.2f)) - 25.6f);
    let _e101 = e;
    let _e103 = d;
    if (abs(_e101) < abs(_e103)) {
        {
            let _e106 = e;
            d = _e106;
            k = 0.57f;
        }
    }
    let _e108 = p_3;
    let _e113 = ((_e108.x - 46f) + 25.6f);
    e = ((_e113 - (floor((_e113 / 51.2f)) * 51.2f)) - 25.6f);
    let _e121 = e;
    let _e123 = d;
    if (abs(_e121) < abs(_e123)) {
        {
            let _e126 = e;
            d = _e126;
            k = 0.8f;
        }
    }
    let _e128 = d;
    let _e129 = p_3;
    let _e132 = k;
    let _e135 = p_3;
    l = vec3<f32>(_e128, (_e129.y - (3.76f * _e132)), (_e135.z - 1.68f));
    let _e141 = l;
    let _e144 = l;
    let _e145 = l;
    return vec4<f32>(_e141.x, _e141.y, _e141.z, (3.2f / (1.5f + dot(_e144, _e145))));
}

fn main_1() {
    var local: f32;
    var n: vec3<f32>;
    var b: vec3<f32>;
    var local_1: f32;
    var st: f32;
    var mo: vec3<f32>;
    var k_1: f32;
    var c_2: vec3<f32>;
    var lp: vec4<f32>;

    let _e22 = vW_1;
    let _e26 = vQ_1;
    let _e30 = gl_FragCoord_1;
    let _e43 = vQ_1;
    if (((_e22.y > 0.3f) && (_e26 > 43.3f)) && (fract((sin(dot(floor(_e30.xy), vec2<f32>(12.9898f, 78.233f))) * 43758.547f)) < smoothstep(43.3f, 46.5f, _e43))) {
        discard;
    }
    let _e48 = vN_1;
    let _e50 = gl_FrontFacing_1;
    if _e50 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e55 = local;
    n = (normalize(_e48) * _e55);
    let _e58 = vC_1;
    b = _e58;
    let _e60 = vF_1;
    if (_e60.z > 0.5f) {
        let _e64 = b;
        let _e65 = vU_1;
        let _e66 = textureSampleLevel(T_sheet, S_sheet, _e65, lod_());
        let _e67 = S2L(_e66);
        b = (_e64 * _e67.xyz);
    }
    let _e71 = n;
    if (abs(_e71.x) > 0.7f) {
        let _e76 = vW_1;
        local_1 = _e76.z;
    } else {
        let _e78 = vW_1;
        local_1 = _e78.x;
    }
    let _e81 = local_1;
    let _e82 = vW_1;
    let _e89 = textureSample(T_stone, S_stone, (vec2<f32>(_e81, _e82.y) / vec2<f32>(4f, 3f)));
    let _e91 = vF_1;
    st = mix(0.5f, _e89.x, _e91.y);
    let _e95 = vW_1;
    let _e97 = vW_1;
    let _e104 = textureSample(T_uShadeMap, S_uShadeMap, ((_e95.xy + (_e97.zz * 0.7f)) * 0.19f));
    mo = _e104.xyz;
    let _e109 = n;
    k_1 = clamp((0.64f + (0.44f * dot(_e109, vec3<f32>(0.51782966f, 0.3584975f, -0.7767445f)))), 0f, 1.12f);
    let _e127 = b;
    let _e130 = st;
    let _e140 = k_1;
    let _e146 = mo;
    let _e151 = mo;
    let _e158 = n;
    c_2 = ((((_e127 * (0.34f + (1.32f * _e130))) * mix(vec3<f32>(0.56f, 0.53f, 0.72f), vec3(1f), vec3(_e140))) * ((0.88f + (0.16f * _e146.z)) + (0.12f * _e151.x))) * (1f + (0.16f * max(_e158.y, 0f))));
    let _e166 = vW_1;
    let _e167 = lampTo(_e166);
    lp = _e167;
    let _e169 = c_2;
    let _e170 = b;
    let _e176 = uShadeP;
    let _e179 = lp;
    let _e184 = n;
    let _e185 = lp;
    c_2 = (_e169 + (((((_e170 * vec3<f32>(1f, 0.55f, 0.2f)) * _e176.w) * _e179.w) * (0.25f + (0.75f * max(dot(_e184, normalize(-(_e185.xyz))), 0f)))) * 0.8f));
    let _e198 = c_2;
    let _e205 = uDusk;
    c_2 = (_e198 * mix(vec3<f32>(0.4f, 0.48f, 0.86f), vec3(1f), vec3(_e205)));
    let _e209 = c_2;
    let _e210 = b;
    let _e217 = uDusk;
    let _e221 = vF_1;
    let _e224 = mix(_e209, (_e210 * mix(vec3<f32>(0.96f, 0.9f, 0.86f), vec3(1f), vec3(_e217))), vec3(_e221.x));
    pc_fragColor = vec4<f32>(_e224.x, _e224.y, _e224.z, 1f);
    return;
}

fn main_2() {
    let _e25 = global.u[12];
    uDusk = _e25.z;
    let _e29 = global.u[13];
    uShadeP = _e29.xyzw;
    main_1();
    let _e32 = gl_FragCoord_1;
    pc_fragColor.w = _e32.w;
    return;
}

@fragment
fn main(@location(0) vC: vec3<f32>, @location(1) vN: vec3<f32>, @location(2) vW: vec3<f32>, @location(3) vF: vec3<f32>, @location(4) vU: vec2<f32>, @location(5) vQ: f32, @builtin(position) gl_FragCoord: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool) -> FragmentOutput {
    vC_1 = vC;
    vN_1 = vN;
    vW_1 = vW;
    vF_1 = vF;
    vU_1 = vU;
    vQ_1 = vQ;
    gl_FragCoord_1 = gl_FragCoord;
    gl_FrontFacing_1 = gl_FrontFacing;
    main_2();
    let _e57 = pc_fragColor;
    return FragmentOutput(_e57);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
