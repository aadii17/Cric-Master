struct UBO {
    u: array<vec4<f32>, 24>,
}

struct VertexOutput {
    @location(0) vc: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

const UnpackDownscale: f32 = 0.99609375f;
const PackFactors: vec4<f32> = vec4<f32>(1f, 256f, 65536f, 16777216f);
const UnpackFactors4_: vec4<f32> = vec4<f32>(0.99609375f, 0.0038909912f, 0.000015199184f, 0.000000059604645f);

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> sOn: f32;
var<private> lc: vec2<f32>;
var<private> ar: vec4<f32>;
var<private> sM: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uShadeP: vec4<f32>;
var<private> uLaneV: vec2<f32>;
var<private> uTurf: array<vec3<f32>, 6>;
var<private> lo: vec2<f32>;
@group(1) @binding(0)
var T_gm: texture_2d<f32>;
@group(1) @binding(1)
var S_gm: sampler;
@group(1) @binding(2)
var T_sm: texture_2d<f32>;
@group(1) @binding(3)
var S_sm: sampler;
@group(1) @binding(4)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(5)
var S_uShadeMap: sampler;
@group(1) @binding(6)
var T_uTree: texture_2d<f32>;
@group(1) @binding(7)
var S_uTree: sampler;
@group(2) @binding(0)
var T_uGlade: texture_2d<f32>;
@group(2) @binding(1)
var S_uGlade: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> ofs_1: vec4<f32>;
var<private> ring_1: f32;
var<private> vc: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e26 = x_1;
    let _e28 = x_1;
    let _e30 = x_1;
    let _e31 = x_1;
    return (sign(_e26) * log((abs(_e28) + sqrt(((_e30 * _e31) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e26 = p_1;
    let _e29 = p_1;
    return vec2<f32>(_e26.x, (1f - _e29.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e27 = x_3;
    (*i) = trunc(_e27);
    let _e29 = x_3;
    let _e30 = (*i);
    return (_e29 - _e30);
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e35 = v_1;
    return dot(_e35, UnpackFactors4_);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e35 = x_5;
    let _e36 = uBend;
    u = ((_e35 - _e36.x) - 4f);
    let _e42 = uBend;
    let _e46 = u;
    let _e47 = u;
    let _e48 = u;
    return ((_e42.y * 0.0535f) * (_e46 + sqrt(((_e47 * _e48) + 16f))));
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e40 = p_3;
    let _e45 = ((_e40.x - 3.4f) + 25.6f);
    e = ((_e45 - (floor((_e45 / 51.2f)) * 51.2f)) - 25.6f);
    let _e53 = e;
    let _e55 = d;
    if (abs(_e53) < abs(_e55)) {
        {
            let _e58 = e;
            d = _e58;
            k = 0.86f;
        }
    }
    let _e60 = p_3;
    let _e65 = ((_e60.x - 16.5f) + 25.6f);
    e = ((_e65 - (floor((_e65 / 51.2f)) * 51.2f)) - 25.6f);
    let _e73 = e;
    let _e75 = d;
    if (abs(_e73) < abs(_e75)) {
        {
            let _e78 = e;
            d = _e78;
            k = 1f;
        }
    }
    let _e80 = p_3;
    let _e85 = ((_e80.x - 24.55f) + 25.6f);
    e = ((_e85 - (floor((_e85 / 51.2f)) * 51.2f)) - 25.6f);
    let _e93 = e;
    let _e95 = d;
    if (abs(_e93) < abs(_e95)) {
        {
            let _e98 = e;
            d = _e98;
            k = 0.72f;
        }
    }
    let _e100 = p_3;
    let _e105 = ((_e100.x - 33.95f) + 25.6f);
    e = ((_e105 - (floor((_e105 / 51.2f)) * 51.2f)) - 25.6f);
    let _e113 = e;
    let _e115 = d;
    if (abs(_e113) < abs(_e115)) {
        {
            let _e118 = e;
            d = _e118;
            k = 0.57f;
        }
    }
    let _e120 = p_3;
    let _e125 = ((_e120.x - 46f) + 25.6f);
    e = ((_e125 - (floor((_e125 / 51.2f)) * 51.2f)) - 25.6f);
    let _e133 = e;
    let _e135 = d;
    if (abs(_e133) < abs(_e135)) {
        {
            let _e138 = e;
            d = _e138;
            k = 0.8f;
        }
    }
    let _e140 = d;
    let _e141 = p_3;
    let _e144 = k;
    let _e147 = p_3;
    l = vec3<f32>(_e140, (_e141.y - (3.76f * _e144)), (_e147.z - 1.68f));
    let _e153 = l;
    let _e156 = l;
    let _e157 = l;
    return vec4<f32>(_e153.x, _e153.y, _e153.z, (3.2f / (1.5f + dot(_e156, _e157))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e35 = v_3;
    let _e40 = asinh_(((_e35 - 3f) / 12f));
    return ((_e40 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e35 = v_5;
    let _e40 = asinh_(((_e35 - 0f) / 8f));
    return ((_e40 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e36 = uLaneV;
    if (_e36.x > 0.5f) {
        {
            let _e40 = sq_1;
            let _e45 = sq_1;
            let _e55 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e40.x / 51.2f), (1f - ((_e45.y - -5.2f) / 9f))), 1f);
            gl = _e55.x;
            let _e60 = gl;
            let _e61 = sq_1;
            let _e67 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e61 / vec2<f32>(6.1f, 2.9f)), 1f);
            let _e75 = gl;
            let _e80 = gl;
            o = smoothstep(0.4f, 0.62f, (_e60 + ((((_e67.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e75)) * smoothstep(1.02f, 0.7f, _e80))));
        }
    } else {
        {
            let _e85 = sq_1;
            let _e86 = uShadeP;
            let _e93 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e85 + _e86.xy) / vec2(62f)), 1f);
            big = _e93.x;
            let _e96 = sq_1;
            let _e99 = uLaneV;
            sq_1 = (_e96 * (1f - (2f * _e99.y)));
            let _e104 = sq_1;
            let _e106 = mapX(_e104.x);
            let _e108 = sq_1;
            let _e110 = mapZ(_e108.y);
            let _e114 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e106, (1f - _e110)), 1f);
            tt = _e114.xy;
            let _e117 = tt;
            let _e119 = tt;
            let _e121 = uLaneV;
            tr = mix(_e117.x, _e119.y, _e121.y);
            let _e125 = tr;
            let _e126 = sq_1;
            let _e132 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e126 / vec2<f32>(1.9f, 3.7f)), 1f);
            let _e140 = tr;
            let _e145 = tr;
            tr = (_e125 + ((((_e132.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e140)) * smoothstep(1f, 0.7f, _e145)));
            let _e153 = tr;
            let _e160 = tr;
            let _e168 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e153))) - (0.5f * smoothstep(0.62f, 0.82f, _e160))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e168 + 0.07f))));
        }
    }
    let _e174 = o;
    return _e174;
}

fn turfCol(t: f32) -> vec3<f32> {
    var t_1: f32;
    var c: vec3<f32>;

    t_1 = t;
    let _e37 = uTurf[0];
    let _e40 = uTurf[1];
    let _e44 = t_1;
    c = mix(_e37, _e40, vec3(smoothstep(-0.02f, 0.2f, _e44)));
    let _e49 = c;
    let _e52 = uTurf[2];
    let _e55 = t_1;
    c = mix(_e49, _e52, vec3(smoothstep(0.2f, 0.44f, _e55)));
    let _e59 = c;
    let _e62 = uTurf[3];
    let _e65 = t_1;
    c = mix(_e59, _e62, vec3(smoothstep(0.42f, 0.68f, _e65)));
    let _e69 = c;
    let _e72 = uTurf[4];
    let _e75 = t_1;
    c = mix(_e69, _e72, vec3(smoothstep(0.66f, 0.9f, _e75)));
    let _e79 = c;
    let _e82 = uTurf[5];
    let _e85 = t_1;
    return mix(_e79, _e82, vec3(smoothstep(0.92f, 1.2f, _e85)));
}

fn turfTone(open: f32, band: f32, w: vec2<f32>, soft: vec4<f32>) -> f32 {
    var open_1: f32;
    var band_1: f32;
    var w_1: vec2<f32>;
    var soft_1: vec4<f32>;
    var s: f32;
    var left: f32;
    var m: f32;
    var far: f32;

    open_1 = open;
    band_1 = band;
    w_1 = w;
    soft_1 = soft;
    let _e43 = uLaneV;
    s = (1f - (2f * _e43.y));
    let _e51 = w_1;
    let _e53 = s;
    let _e55 = w_1;
    let _e57 = s;
    let _e66 = w_1;
    let _e68 = s;
    let _e74 = w_1;
    let _e76 = s;
    left = (smoothstep(-15f, 7f, ((_e51.y * _e53) + ((_e55.x * _e57) * 0.16f))) + ((smoothstep(4f, -20f, (_e66.x * _e68)) * smoothstep(-2f, 14f, (_e74.y * _e76))) * 0.7f));
    let _e84 = soft_1;
    let _e88 = soft_1;
    m = (((_e84.x * 0.6f) + (_e88.z * 0.4f)) - 0.5f);
    let _e98 = w_1;
    let _e99 = lo;
    far = smoothstep(9f, 34f, distance(_e98, _e99));
    let _e104 = m;
    let _e108 = band_1;
    let _e112 = far;
    let _e118 = left;
    let _e120 = far;
    let _e124 = m;
    let _e128 = band_1;
    let _e132 = open_1;
    return mix((((0.2f + (_e104 * 0.34f)) + (_e108 * 0.2f)) + (_e112 * 0.12f)), (((mix(0.62f, 0.82f, _e118) + (_e120 * 0.1f)) + (_e124 * 0.62f)) + (_e128 * 0.42f)), _e132);
}

fn lampAt(p_4: vec3<f32>) -> f32 {
    var p_5: vec3<f32>;

    p_5 = p_4;
    let _e35 = uLaneV;
    let _e37 = uShadeP;
    let _e40 = p_5;
    let _e41 = lampTo(_e40);
    return ((_e35.x * _e37.w) * _e41.w);
}

fn main_1() {
    var mc: vec2<f32>;
    var ip: vec2<f32>;
    var d_1: f32;
    var k_1: f32;
    var rr: f32;
    var far_1: f32;
    var pa: vec2<f32>;
    var eg: f32;
    var gh: f32;
    var gk: f32;
    var cr: f32;
    var sr: f32;
    var wd: f32;
    var sp: f32;
    var q: vec3<f32>;
    var ww: f32;
    var p_6: vec3<f32>;
    var w_2: vec2<f32>;
    var open_2: f32;
    var sc: vec4<f32>;
    var s3_: vec3<f32>;
    var band_2: f32;
    var soft_2: vec4<f32>;
    var la: f32;
    var t_2: f32;
    var hs: f32;
    var cl: f32;
    var ge: f32;
    var cs: f32;

    let _e33 = lo;
    let _e34 = lc;
    let _e35 = lo;
    let _e37 = ring_1;
    mc = (_e33 + (((_e34 - _e35) * _e37) * 0.058f));
    let _e43 = ofs_1;
    let _e45 = mc;
    let _e47 = ring_1;
    let _e49 = ((_e43.xy - _e45) + vec2(_e47));
    let _e51 = ring_1;
    let _e53 = vec2((2f * _e51));
    let _e58 = ring_1;
    let _e61 = mc;
    ip = (((_e49 - (floor((_e49 / _e53)) * _e53)) - vec2(_e58)) + _e61);
    let _e64 = ip;
    let _e65 = mc;
    let _e68 = ring_1;
    d_1 = (length((_e64 - _e65)) / _e68);
    let _e71 = ofs_1;
    let _e75 = d_1;
    k_1 = (_e71.z * smoothstep(1f, 0.74f, _e75));
    let _e79 = ip;
    rr = length(_e79);
    let _e82 = ip;
    let _e83 = lo;
    far_1 = length((_e82 - _e83));
    let _e87 = ip;
    pa = abs(_e87);
    let _e92 = ip;
    let _e98 = ip;
    let _e108 = ip;
    eg = ((1.93f + ((0.1f * sin((_e92.x * 7f))) * sin(((_e98.x * 2.3f) + 1f)))) + (0.07f * sin((_e108.x * 23f))));
    let _e116 = k_1;
    let _e118 = pa;
    let _e122 = pa;
    let _e124 = eg;
    k_1 = (_e116 * (1f - (step(_e118.x, 13.15f) * step(_e122.y, _e124))));
    let _e129 = k_1;
    let _e133 = rr;
    k_1 = (_e129 * (1f - smoothstep(55.1f, 55.2f, _e133)));
    let _e137 = k_1;
    let _e142 = rr;
    k_1 = (_e137 * mix(1f, 1.7f, smoothstep(51f, 53f, _e142)));
    let _e146 = k_1;
    if (_e146 < 0.02f) {
        {
            gl_Position = vec4<f32>(2f, 2f, 2f, 1f);
            return;
        }
    }
    let _e155 = uv_1;
    gh = _e155.y;
    let _e158 = ofs_1;
    let _e162 = uv_1;
    gk = fract(((_e158.z * 37.7f) + (_e162.x * 1.7f)));
    let _e169 = ofs_1;
    cr = cos(_e169.w);
    let _e173 = ofs_1;
    sr = sin(_e173.w);
    let _e179 = far_1;
    let _e182 = uLaneV;
    wd = (1f + (max(0f, ((_e179 * mix(1f, 0.55f, _e182.y)) - 4f)) * 0.16f));
    let _e195 = far_1;
    sp = (1f + (max(0f, (_e195 - 3f)) * 0.07f));
    let _e203 = position_1;
    let _e205 = sp;
    let _e208 = position_1;
    let _e210 = sp;
    let _e213 = normal_1;
    let _e214 = wd;
    q = (vec3<f32>((_e203.x * _e205), 0f, (_e208.z * _e210)) + (_e213 * _e214));
    let _e218 = q;
    let _e220 = cr;
    let _e222 = q;
    let _e224 = sr;
    let _e227 = position_1;
    let _e229 = k_1;
    let _e231 = q;
    let _e233 = sr;
    let _e235 = q;
    let _e237 = cr;
    q = vec3<f32>(((_e218.x * _e220) - (_e222.z * _e224)), (_e227.y * _e229), ((_e231.x * _e233) + (_e235.z * _e237)));
    let _e241 = q;
    let _e243 = q;
    let _e247 = k_1;
    let _e252 = (_e243.xz * min(1f, (0.45f + (_e247 * 0.75f))));
    q.x = _e252.x;
    q.z = _e252.y;
    let _e257 = uT;
    let _e260 = ip;
    let _e265 = ip;
    let _e272 = uT;
    let _e275 = ip;
    let _e280 = ofs_1;
    ww = (sin((((_e257 * 1.5f) + (_e260.x * 0.32f)) + (_e265.y * 0.24f))) + (0.5f * sin((((_e272 * 3.1f) + (_e275.x * 1.7f)) + (_e280.w * 3f)))));
    let _e290 = q;
    let _e292 = gh;
    let _e293 = gh;
    let _e295 = ww;
    let _e299 = k_1;
    q.x = (_e290.x + (((((_e292 * _e293) * _e295) * 0.035f) * _e299) * 1f));
    let _e304 = ip;
    let _e307 = ip;
    let _e310 = q;
    p_6 = (vec3<f32>(_e304.x, 0f, _e307.y) + _e310);
    let _e313 = ip;
    let _e314 = position_1;
    let _e316 = sp;
    w_2 = (_e313 + (_e314.xz * _e316));
    let _e320 = w_2;
    let _e321 = sunOpen(_e320);
    open_2 = _e321;
    let _e323 = sOn;
    if (_e323 > 0.5f) {
        {
            let _e326 = sM;
            let _e327 = w_2;
            let _e330 = w_2;
            sc = (_e326 * vec4<f32>(_e327.x, 0.03f, _e330.y, 1f));
            let _e336 = sc;
            let _e338 = sc;
            s3_ = (_e336.xyz / vec3(_e338.w));
            let _e343 = s3_;
            let _e347 = s3_;
            let _e352 = s3_;
            let _e357 = s3_;
            if ((((_e343.x > 0f) && (_e347.x < 1f)) && (_e352.y > 0f)) && (_e357.y < 1f)) {
                let _e362 = open_2;
                let _e365 = s3_;
                let _e369 = s3_;
                let _e372 = textureSampleLevel(T_sm, S_sm, _e369.xy, 0f);
                let _e373 = unpackRGBAToDepth(_e372);
                open_2 = (_e362 * (0.12f + (0.88f * step((_e365.z - 0.0012f), _e373))));
            }
        }
    }
    let _e378 = w_2;
    let _e380 = ar;
    let _e383 = ar;
    let _e387 = w_2;
    let _e389 = ar;
    let _e392 = ar;
    let _e398 = textureSampleLevel(T_gm, S_gm, vec2<f32>(((_e378.x - _e380.x) / _e383.z), (1f - ((_e387.y - _e389.y) / _e392.w))), 0f);
    band_2 = (_e398.x - 0.5f);
    let _e403 = w_2;
    let _e412 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e403 / vec2<f32>(21f, 33f)) + vec2(0.13f)), 0f);
    let _e415 = w_2;
    let _e421 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e415 / vec2<f32>(4.6f, 3.1f)), 0f);
    soft_2 = vec4<f32>(_e412.x, 0f, _e421.z, 1f);
    let _e426 = w_2;
    let _e429 = w_2;
    let _e432 = lampAt(vec3<f32>(_e426.x, 0.1f, _e429.y));
    la = _e432;
    let _e434 = open_2;
    let _e435 = la;
    open_2 = clamp((_e434 + (_e435 * 0.5f)), 0f, 1f);
    let _e442 = open_2;
    let _e443 = band_2;
    let _e444 = w_2;
    let _e445 = soft_2;
    let _e446 = turfTone(_e442, _e443, _e444, _e445);
    let _e447 = gk;
    let _e452 = open_2;
    let _e456 = gh;
    let _e461 = open_2;
    let _e466 = gk;
    let _e468 = gh;
    let _e470 = gh;
    let _e474 = open_2;
    t_2 = (((_e446 + ((_e447 - 0.5f) * mix(0.1f, 0.17f, _e452))) + ((_e456 - 0.4f) * mix(0.14f, 0.26f, _e461))) + (((step(0.86f, _e466) * _e468) * _e470) * mix(0.05f, 0.28f, _e474)));
    let _e479 = uLaneV;
    if (_e479.x > 0.5f) {
        {
            let _e483 = ofs_1;
            let _e487 = uv_1;
            hs = fract(((_e483.z * 91.7f) + (_e487.x * 5.31f)));
            let _e494 = soft_2;
            cl = (_e494.z - 0.5f);
            let _e499 = gh;
            ge = pow(_e499, 0.9f);
            let _e506 = ge;
            let _e510 = hs;
            let _e512 = hs;
            let _e516 = cl;
            let _e519 = gh;
            cs = min(((mix(-0.01f, 0.6f, _e506) * (0.42f + ((0.9f * _e510) * _e512))) + ((_e516 * 0.2f) * _e519)), 0.6f);
            let _e525 = cs;
            let _e530 = w_2;
            let _e533 = w_2;
            let _e541 = far_1;
            let _e545 = hs;
            let _e548 = gh;
            let _e550 = gh;
            cs = (_e525 + ((((((smoothstep(-3.1f, -2.35f, _e530.y) * step(_e533.y, -2.1f)) * smoothstep(5.6f, 7f, _e541)) * step(0.52f, _e545)) * _e548) * _e550) * 0.4f));
            let _e555 = cs;
            let _e558 = gh;
            let _e564 = hs;
            let _e568 = cl;
            let _e571 = gh;
            let _e574 = open_2;
            t_2 = mix(_e555, ((mix(0.12f, 1.22f, pow(_e558, 0.8f)) * (0.5f + (0.78f * _e564))) + ((_e568 * 0.2f) * _e571)), _e574);
            let _e578 = ge;
            let _e582 = hs;
            let _e584 = hs;
            let _e588 = t_2;
            let _e591 = far_1;
            t_2 = mix((mix(0f, 0.3f, _e578) * (0.4f + ((1.2f * _e582) * _e584))), _e588, smoothstep(3.7f, 5.3f, _e591));
        }
    }
    let _e594 = t_2;
    let _e595 = turfCol(_e594);
    let _e597 = la;
    vc = (_e595 * (vec3(1f) + (_e597 * vec3<f32>(0.5f, 0.24f, 0f))));
    let _e607 = p_6;
    let _e609 = p_6;
    let _e611 = bendAt(_e609.x);
    p_6.z = (_e607.z - _e611);
    let _e613 = projectionMatrix;
    let _e614 = viewMatrix;
    let _e616 = p_6;
    gl_Position = ((_e613 * _e614) * vec4<f32>(_e616.x, _e616.y, _e616.z, 1f));
    return;
}

fn main_2() {
    let _e36 = global.u[0];
    let _e39 = global.u[1];
    let _e42 = global.u[2];
    let _e45 = global.u[3];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e36.x, _e36.y, _e36.z, _e36.w), vec4<f32>(_e39.x, _e39.y, _e39.z, _e39.w), vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w));
    let _e69 = global.u[4];
    let _e72 = global.u[5];
    let _e75 = global.u[6];
    let _e78 = global.u[7];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e69.x, _e69.y, _e69.z, _e69.w), vec4<f32>(_e72.x, _e72.y, _e72.z, _e72.w), vec4<f32>(_e75.x, _e75.y, _e75.z, _e75.w), vec4<f32>(_e78.x, _e78.y, _e78.z, _e78.w));
    let _e102 = global.u[8];
    uT = _e102.x;
    let _e106 = global.u[8];
    sOn = _e106.y;
    let _e110 = global.u[8];
    lc = _e110.zw;
    let _e114 = global.u[9];
    ar = _e114.xyzw;
    let _e118 = global.u[10];
    let _e121 = global.u[11];
    let _e124 = global.u[12];
    let _e127 = global.u[13];
    sM = mat4x4<f32>(vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w));
    let _e151 = global.u[14];
    uBend = _e151.xy;
    let _e155 = global.u[15];
    uShadeP = _e155.xyzw;
    let _e159 = global.u[16];
    uLaneV = _e159.xy;
    let _e165 = global.u[17];
    uTurf[0i] = _e165.xyz;
    let _e171 = global.u[18];
    uTurf[1i] = _e171.xyz;
    let _e177 = global.u[19];
    uTurf[2i] = _e177.xyz;
    let _e183 = global.u[20];
    uTurf[3i] = _e183.xyz;
    let _e189 = global.u[21];
    uTurf[4i] = _e189.xyz;
    let _e195 = global.u[22];
    uTurf[5i] = _e195.xyz;
    let _e199 = global.u[23];
    lo = _e199.xy;
    main_1();
    let _e202 = gl_Position;
    let _e204 = gl_Position;
    gl_Position.z = ((_e202.z + _e204.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>, @location(3) ofs: vec4<f32>, @location(4) ring: f32) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    ofs_1 = ofs;
    ring_1 = ring;
    main_2();
    let _e75 = vc;
    let _e77 = gl_Position;
    return VertexOutput(_e75, _e77);
}
