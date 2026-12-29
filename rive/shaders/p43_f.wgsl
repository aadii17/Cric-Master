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
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;
var<private> gl_FragCoord_1: vec4<f32>;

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
    let _e27 = p_3;
    let _e32 = ((_e27.x - 3.4f) + 25.6f);
    e = ((_e32 - (floor((_e32 / 51.2f)) * 51.2f)) - 25.6f);
    let _e40 = e;
    let _e42 = d;
    if (abs(_e40) < abs(_e42)) {
        {
            let _e45 = e;
            d = _e45;
            k = 0.86f;
        }
    }
    let _e47 = p_3;
    let _e52 = ((_e47.x - 16.5f) + 25.6f);
    e = ((_e52 - (floor((_e52 / 51.2f)) * 51.2f)) - 25.6f);
    let _e60 = e;
    let _e62 = d;
    if (abs(_e60) < abs(_e62)) {
        {
            let _e65 = e;
            d = _e65;
            k = 1f;
        }
    }
    let _e67 = p_3;
    let _e72 = ((_e67.x - 24.55f) + 25.6f);
    e = ((_e72 - (floor((_e72 / 51.2f)) * 51.2f)) - 25.6f);
    let _e80 = e;
    let _e82 = d;
    if (abs(_e80) < abs(_e82)) {
        {
            let _e85 = e;
            d = _e85;
            k = 0.72f;
        }
    }
    let _e87 = p_3;
    let _e92 = ((_e87.x - 33.95f) + 25.6f);
    e = ((_e92 - (floor((_e92 / 51.2f)) * 51.2f)) - 25.6f);
    let _e100 = e;
    let _e102 = d;
    if (abs(_e100) < abs(_e102)) {
        {
            let _e105 = e;
            d = _e105;
            k = 0.57f;
        }
    }
    let _e107 = p_3;
    let _e112 = ((_e107.x - 46f) + 25.6f);
    e = ((_e112 - (floor((_e112 / 51.2f)) * 51.2f)) - 25.6f);
    let _e120 = e;
    let _e122 = d;
    if (abs(_e120) < abs(_e122)) {
        {
            let _e125 = e;
            d = _e125;
            k = 0.8f;
        }
    }
    let _e127 = d;
    let _e128 = p_3;
    let _e131 = k;
    let _e134 = p_3;
    l = vec3<f32>(_e127, (_e128.y - (3.76f * _e131)), (_e134.z - 1.68f));
    let _e140 = l;
    let _e143 = l;
    let _e144 = l;
    return vec4<f32>(_e140.x, _e140.y, _e140.z, (3.2f / (1.5f + dot(_e143, _e144))));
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

    let _e21 = vN_1;
    let _e23 = gl_FrontFacing_1;
    if _e23 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e28 = local;
    n = (normalize(_e21) * _e28);
    let _e31 = vC_1;
    b = _e31;
    let _e33 = vF_1;
    if (_e33.z > 0.5f) {
        let _e37 = b;
        let _e38 = vU_1;
        let _e39 = textureSampleLevel(T_sheet, S_sheet, _e38, lod_());
        let _e40 = S2L(_e39);
        b = (_e37 * _e40.xyz);
    }
    let _e44 = n;
    if (abs(_e44.x) > 0.7f) {
        let _e49 = vW_1;
        local_1 = _e49.z;
    } else {
        let _e51 = vW_1;
        local_1 = _e51.x;
    }
    let _e54 = local_1;
    let _e55 = vW_1;
    let _e62 = textureSample(T_stone, S_stone, (vec2<f32>(_e54, _e55.y) / vec2<f32>(4f, 3f)));
    let _e64 = vF_1;
    st = mix(0.5f, _e62.x, _e64.y);
    let _e68 = vW_1;
    let _e70 = vW_1;
    let _e77 = textureSample(T_uShadeMap, S_uShadeMap, ((_e68.xy + (_e70.zz * 0.7f)) * 0.19f));
    mo = _e77.xyz;
    let _e82 = n;
    k_1 = clamp((0.64f + (0.44f * dot(_e82, vec3<f32>(0.51782966f, 0.3584975f, -0.7767445f)))), 0f, 1.12f);
    let _e100 = b;
    let _e103 = st;
    let _e113 = k_1;
    let _e119 = mo;
    let _e124 = mo;
    let _e131 = n;
    c_2 = ((((_e100 * (0.34f + (1.32f * _e103))) * mix(vec3<f32>(0.56f, 0.53f, 0.72f), vec3(1f), vec3(_e113))) * ((0.88f + (0.16f * _e119.z)) + (0.12f * _e124.x))) * (1f + (0.16f * max(_e131.y, 0f))));
    let _e139 = vW_1;
    let _e140 = lampTo(_e139);
    lp = _e140;
    let _e142 = c_2;
    let _e143 = b;
    let _e149 = uShadeP;
    let _e152 = lp;
    let _e157 = n;
    let _e158 = lp;
    c_2 = (_e142 + (((((_e143 * vec3<f32>(1f, 0.55f, 0.2f)) * _e149.w) * _e152.w) * (0.25f + (0.75f * max(dot(_e157, normalize(-(_e158.xyz))), 0f)))) * 0.8f));
    let _e171 = c_2;
    let _e178 = uDusk;
    c_2 = (_e171 * mix(vec3<f32>(0.4f, 0.48f, 0.86f), vec3(1f), vec3(_e178)));
    let _e182 = c_2;
    let _e183 = b;
    let _e190 = uDusk;
    let _e194 = vF_1;
    let _e197 = mix(_e182, (_e183 * mix(vec3<f32>(0.96f, 0.9f, 0.86f), vec3(1f), vec3(_e190))), vec3(_e194.x));
    pc_fragColor = vec4<f32>(_e197.x, _e197.y, _e197.z, 1f);
    return;
}

fn main_2() {
    let _e23 = global.u[12];
    uDusk = _e23.z;
    let _e27 = global.u[13];
    uShadeP = _e27.xyzw;
    main_1();
    let _e31 = gl_FragCoord_1;
    pc_fragColor.w = _e31.w;
    return;
}

@fragment
fn main(@location(0) vC: vec3<f32>, @location(1) vN: vec3<f32>, @location(2) vW: vec3<f32>, @location(3) vF: vec3<f32>, @location(4) vU: vec2<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vC_1 = vC;
    vN_1 = vN;
    vW_1 = vW;
    vF_1 = vF;
    vU_1 = vU;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e53 = pc_fragColor;
    return FragmentOutput(_e53);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
