struct UBO {
    u: array<vec4<f32>, 25>,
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
var<private> cameraPosition: vec3<f32>;
var<private> uT: f32;
var<private> sOn: f32;
var<private> uDusk: f32;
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
    let _e28 = x_1;
    let _e30 = x_1;
    let _e32 = x_1;
    let _e33 = x_1;
    return (sign(_e28) * log((abs(_e30) + sqrt(((_e32 * _e33) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e28 = p_1;
    let _e31 = p_1;
    return vec2<f32>(_e28.x, (1f - _e31.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e29 = x_3;
    (*i) = trunc(_e29);
    let _e31 = x_3;
    let _e32 = (*i);
    return (_e31 - _e32);
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e37 = v_1;
    return dot(_e37, UnpackFactors4_);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e37 = x_5;
    let _e38 = uBend;
    u = ((_e37 - _e38.x) - 4f);
    let _e44 = uBend;
    let _e48 = u;
    let _e49 = u;
    let _e50 = u;
    return ((_e44.y * 0.0535f) * (_e48 + sqrt(((_e49 * _e50) + 16f))));
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e42 = p_3;
    let _e47 = ((_e42.x - 3.4f) + 25.6f);
    e = ((_e47 - (floor((_e47 / 51.2f)) * 51.2f)) - 25.6f);
    let _e55 = e;
    let _e57 = d;
    if (abs(_e55) < abs(_e57)) {
        {
            let _e60 = e;
            d = _e60;
            k = 0.86f;
        }
    }
    let _e62 = p_3;
    let _e67 = ((_e62.x - 16.5f) + 25.6f);
    e = ((_e67 - (floor((_e67 / 51.2f)) * 51.2f)) - 25.6f);
    let _e75 = e;
    let _e77 = d;
    if (abs(_e75) < abs(_e77)) {
        {
            let _e80 = e;
            d = _e80;
            k = 1f;
        }
    }
    let _e82 = p_3;
    let _e87 = ((_e82.x - 24.55f) + 25.6f);
    e = ((_e87 - (floor((_e87 / 51.2f)) * 51.2f)) - 25.6f);
    let _e95 = e;
    let _e97 = d;
    if (abs(_e95) < abs(_e97)) {
        {
            let _e100 = e;
            d = _e100;
            k = 0.72f;
        }
    }
    let _e102 = p_3;
    let _e107 = ((_e102.x - 33.95f) + 25.6f);
    e = ((_e107 - (floor((_e107 / 51.2f)) * 51.2f)) - 25.6f);
    let _e115 = e;
    let _e117 = d;
    if (abs(_e115) < abs(_e117)) {
        {
            let _e120 = e;
            d = _e120;
            k = 0.57f;
        }
    }
    let _e122 = p_3;
    let _e127 = ((_e122.x - 46f) + 25.6f);
    e = ((_e127 - (floor((_e127 / 51.2f)) * 51.2f)) - 25.6f);
    let _e135 = e;
    let _e137 = d;
    if (abs(_e135) < abs(_e137)) {
        {
            let _e140 = e;
            d = _e140;
            k = 0.8f;
        }
    }
    let _e142 = d;
    let _e143 = p_3;
    let _e146 = k;
    let _e149 = p_3;
    l = vec3<f32>(_e142, (_e143.y - (3.76f * _e146)), (_e149.z - 1.68f));
    let _e155 = l;
    let _e158 = l;
    let _e159 = l;
    return vec4<f32>(_e155.x, _e155.y, _e155.z, (3.2f / (1.5f + dot(_e158, _e159))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e37 = v_3;
    let _e42 = asinh_(((_e37 - 3f) / 12f));
    return ((_e42 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e37 = v_5;
    let _e42 = asinh_(((_e37 - 0f) / 8f));
    return ((_e42 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e38 = uLaneV;
    if (_e38.x > 0.5f) {
        {
            let _e42 = sq_1;
            let _e47 = sq_1;
            let _e57 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e42.x / 51.2f), (1f - ((_e47.y - -5.2f) / 9f))), 1f);
            gl = _e57.x;
            let _e62 = gl;
            let _e63 = sq_1;
            let _e69 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e63 / vec2<f32>(6.1f, 2.9f)), 1f);
            let _e77 = gl;
            let _e82 = gl;
            o = smoothstep(0.4f, 0.62f, (_e62 + ((((_e69.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e77)) * smoothstep(1.02f, 0.7f, _e82))));
        }
    } else {
        {
            let _e87 = sq_1;
            let _e88 = uShadeP;
            let _e95 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e87 + _e88.xy) / vec2(62f)), 1f);
            big = _e95.x;
            let _e98 = sq_1;
            let _e101 = uLaneV;
            sq_1 = (_e98 * (1f - (2f * _e101.y)));
            let _e106 = sq_1;
            let _e108 = mapX(_e106.x);
            let _e110 = sq_1;
            let _e112 = mapZ(_e110.y);
            let _e116 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e108, (1f - _e112)), 1f);
            tt = _e116.xy;
            let _e119 = tt;
            let _e121 = tt;
            let _e123 = uLaneV;
            tr = mix(_e119.x, _e121.y, _e123.y);
            let _e127 = tr;
            let _e128 = sq_1;
            let _e134 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e128 / vec2<f32>(1.9f, 3.7f)), 1f);
            let _e142 = tr;
            let _e147 = tr;
            tr = (_e127 + ((((_e134.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e142)) * smoothstep(1f, 0.7f, _e147)));
            let _e155 = tr;
            let _e162 = tr;
            let _e170 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e155))) - (0.5f * smoothstep(0.62f, 0.82f, _e162))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e170 + 0.07f))));
        }
    }
    let _e176 = o;
    return _e176;
}

fn turfCol(t: f32) -> vec3<f32> {
    var t_1: f32;
    var c: vec3<f32>;

    t_1 = t;
    let _e39 = uTurf[0];
    let _e42 = uTurf[1];
    let _e46 = t_1;
    c = mix(_e39, _e42, vec3(smoothstep(-0.02f, 0.2f, _e46)));
    let _e51 = c;
    let _e54 = uTurf[2];
    let _e57 = t_1;
    c = mix(_e51, _e54, vec3(smoothstep(0.2f, 0.44f, _e57)));
    let _e61 = c;
    let _e64 = uTurf[3];
    let _e67 = t_1;
    c = mix(_e61, _e64, vec3(smoothstep(0.42f, 0.68f, _e67)));
    let _e71 = c;
    let _e74 = uTurf[4];
    let _e77 = t_1;
    c = mix(_e71, _e74, vec3(smoothstep(0.66f, 0.9f, _e77)));
    let _e81 = c;
    let _e84 = uTurf[5];
    let _e87 = t_1;
    return mix(_e81, _e84, vec3(smoothstep(0.92f, 1.2f, _e87)));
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
    let _e45 = uLaneV;
    s = (1f - (2f * _e45.y));
    let _e53 = w_1;
    let _e55 = s;
    let _e57 = w_1;
    let _e59 = s;
    let _e68 = w_1;
    let _e70 = s;
    let _e76 = w_1;
    let _e78 = s;
    left = (smoothstep(-15f, 7f, ((_e53.y * _e55) + ((_e57.x * _e59) * 0.16f))) + ((smoothstep(4f, -20f, (_e68.x * _e70)) * smoothstep(-2f, 14f, (_e76.y * _e78))) * 0.7f));
    let _e86 = soft_1;
    let _e90 = soft_1;
    m = (((_e86.x * 0.6f) + (_e90.z * 0.4f)) - 0.5f);
    let _e100 = w_1;
    let _e101 = lo;
    far = smoothstep(9f, 34f, distance(_e100, _e101));
    let _e106 = m;
    let _e110 = band_1;
    let _e114 = far;
    let _e120 = left;
    let _e122 = far;
    let _e126 = m;
    let _e130 = band_1;
    let _e134 = open_1;
    return mix((((0.2f + (_e106 * 0.34f)) + (_e110 * 0.2f)) + (_e114 * 0.12f)), (((mix(0.62f, 0.82f, _e120) + (_e122 * 0.1f)) + (_e126 * 0.62f)) + (_e130 * 0.42f)), _e134);
}

fn lampAt(p_4: vec3<f32>) -> f32 {
    var p_5: vec3<f32>;

    p_5 = p_4;
    let _e37 = uLaneV;
    let _e39 = uShadeP;
    let _e42 = p_5;
    let _e43 = lampTo(_e42);
    return ((_e37.x * _e39.w) * _e43.w);
}

fn main_1() {
    var mc: vec2<f32>;
    var ip: vec2<f32>;
    var d_1: f32;
    var k_1: f32;
    var rr: f32;
    var far_1: f32;
    var z0_: f32;
    var fx: f32;
    var gh: f32;
    var gk: f32;
    var cr: f32;
    var sr: f32;
    var wd: f32;
    var sp: f32;
    var q: vec3<f32>;
    var tg: vec3<f32>;
    var wv: vec3<f32>;
    var tl: f32;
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

    let _e35 = lo;
    let _e36 = lc;
    let _e37 = lo;
    let _e39 = ring_1;
    mc = (_e35 + (((_e36 - _e37) * _e39) * 0.058f));
    let _e45 = ofs_1;
    let _e47 = mc;
    let _e49 = ring_1;
    let _e51 = ((_e45.xy - _e47) + vec2(_e49));
    let _e53 = ring_1;
    let _e55 = vec2((2f * _e53));
    let _e60 = ring_1;
    let _e63 = mc;
    ip = (((_e51 - (floor((_e51 / _e55)) * _e55)) - vec2(_e60)) + _e63);
    let _e66 = ip;
    let _e67 = mc;
    let _e70 = ring_1;
    d_1 = (length((_e66 - _e67)) / _e70);
    let _e73 = ofs_1;
    let _e77 = d_1;
    k_1 = (_e73.z * smoothstep(1f, 0.74f, _e77));
    let _e81 = ip;
    rr = length(_e81);
    let _e84 = ip;
    let _e85 = lo;
    far_1 = length((_e84 - _e85));
    let _e89 = ip;
    z0_ = _e89.y;
    let _e92 = ip;
    let _e97 = ((_e92.x - 6.1f) + 25.6f);
    fx = ((_e97 - (floor((_e97 / 51.2f)) * 51.2f)) - 25.6f);
    let _e106 = k_1;
    let _e110 = z0_;
    let _e112 = z0_;
    k_1 = (_e106 * (1f - (step(-2.285f, _e110) * step(_e112, 0.96f))));
    let _e118 = k_1;
    let _e121 = z0_;
    k_1 = (_e118 * (1f - step(3.7f, _e121)));
    let _e125 = k_1;
    let _e129 = z0_;
    let _e138 = z0_;
    let _e141 = z0_;
    let _e150 = fx;
    let _e153 = z0_;
    k_1 = (_e125 * ((mix(1f, 0.6f, step(0f, _e129)) * mix(0.66f, 1f, (smoothstep(-2.28f, -2.9f, _e138) + step(0f, _e141)))) * mix(0.5f, 1f, smoothstep(0.3f, 0.7f, length(vec2<f32>((_e150 * 0.8f), (_e153 - 1.7f)))))));
    let _e162 = k_1;
    if (_e162 < 0.02f) {
        {
            gl_Position = vec4<f32>(2f, 2f, 2f, 1f);
            return;
        }
    }
    let _e171 = uv_1;
    gh = _e171.y;
    let _e174 = ofs_1;
    let _e178 = uv_1;
    gk = fract(((_e174.z * 37.7f) + (_e178.x * 1.7f)));
    let _e185 = ofs_1;
    cr = cos(_e185.w);
    let _e189 = ofs_1;
    sr = sin(_e189.w);
    let _e195 = far_1;
    let _e198 = uLaneV;
    wd = (1f + (max(0f, ((_e195 * mix(1f, 0.55f, _e198.y)) - 4f)) * 0.16f));
    let _e211 = far_1;
    sp = (1f + (max(0f, (_e211 - 3f)) * 0.07f));
    let _e219 = position_1;
    let _e221 = cr;
    let _e223 = position_1;
    let _e225 = sr;
    let _e228 = sp;
    let _e230 = position_1;
    let _e232 = position_1;
    let _e234 = sr;
    let _e236 = position_1;
    let _e238 = cr;
    let _e241 = sp;
    let _e244 = k_1;
    q = (vec3<f32>((((_e219.x * _e221) - (_e223.z * _e225)) * _e228), _e230.y, (((_e232.x * _e234) + (_e236.z * _e238)) * _e241)) * _e244);
    let _e247 = normal_1;
    let _e249 = cr;
    let _e251 = normal_1;
    let _e253 = sr;
    let _e256 = normal_1;
    let _e258 = normal_1;
    let _e260 = sr;
    let _e262 = normal_1;
    let _e264 = cr;
    tg = vec3<f32>(((_e247.x * _e249) - (_e251.z * _e253)), _e256.y, ((_e258.x * _e260) + (_e262.z * _e264)));
    let _e269 = tg;
    let _e270 = ip;
    let _e273 = ip;
    let _e276 = cameraPosition;
    wv = cross(_e269, normalize((vec3<f32>(_e270.x, 0.12f, _e273.y) - _e276)));
    {
        let _e281 = tg;
        tl = length(_e281);
        let _e284 = q;
        let _e285 = wv;
        let _e286 = tl;
        let _e288 = wv;
        let _e290 = tl;
        let _e298 = wd;
        let _e302 = k_1;
        q = (_e284 + ((((_e285 * _e286) / vec3(max(length(_e288), ((_e290 * 0.35f) + 0.000001f)))) * _e298) * min(1f, (0.55f + (_e302 * 0.45f)))));
    }
    let _e309 = uT;
    let _e312 = ip;
    let _e317 = ip;
    let _e324 = uT;
    let _e327 = ip;
    let _e332 = ofs_1;
    ww = (sin((((_e309 * 1.5f) + (_e312.x * 0.32f)) + (_e317.y * 0.24f))) + (0.5f * sin((((_e324 * 3.1f) + (_e327.x * 1.7f)) + (_e332.w * 3f)))));
    let _e342 = q;
    let _e344 = gh;
    let _e345 = gh;
    let _e347 = ww;
    let _e351 = k_1;
    q.x = (_e342.x + (((((_e344 * _e345) * _e347) * 0.035f) * _e351) * 0.45f));
    let _e356 = ip;
    let _e359 = ip;
    let _e362 = q;
    p_6 = (vec3<f32>(_e356.x, 0f, _e359.y) + _e362);
    let _e365 = ip;
    let _e366 = position_1;
    let _e368 = sp;
    w_2 = (_e365 + (_e366.xz * _e368));
    let _e372 = w_2;
    let _e373 = sunOpen(_e372);
    open_2 = _e373;
    let _e375 = sOn;
    if (_e375 > 0.5f) {
        {
            let _e378 = sM;
            let _e379 = w_2;
            let _e382 = w_2;
            sc = (_e378 * vec4<f32>(_e379.x, 0.03f, _e382.y, 1f));
            let _e388 = sc;
            let _e390 = sc;
            s3_ = (_e388.xyz / vec3(_e390.w));
            let _e395 = s3_;
            let _e399 = s3_;
            let _e404 = s3_;
            let _e409 = s3_;
            if ((((_e395.x > 0f) && (_e399.x < 1f)) && (_e404.y > 0f)) && (_e409.y < 1f)) {
                let _e414 = open_2;
                let _e417 = s3_;
                let _e421 = s3_;
                let _e424 = textureSampleLevel(T_sm, S_sm, _e421.xy, 0f);
                let _e425 = unpackRGBAToDepth(_e424);
                open_2 = (_e414 * (0.12f + (0.88f * step((_e417.z - 0.0012f), _e425))));
            }
        }
    }
    let _e430 = w_2;
    let _e432 = ar;
    let _e435 = ar;
    let _e439 = w_2;
    let _e441 = ar;
    let _e444 = ar;
    let _e450 = textureSampleLevel(T_gm, S_gm, vec2<f32>(((_e430.x - _e432.x) / _e435.z), (1f - ((_e439.y - _e441.y) / _e444.w))), 0f);
    band_2 = (_e450.x - 0.5f);
    let _e455 = w_2;
    let _e464 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e455 / vec2<f32>(21f, 33f)) + vec2(0.13f)), 0f);
    let _e467 = w_2;
    let _e473 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e467 / vec2<f32>(4.6f, 3.1f)), 0f);
    soft_2 = vec4<f32>(_e464.x, 0f, _e473.z, 1f);
    let _e478 = w_2;
    let _e481 = w_2;
    let _e484 = lampAt(vec3<f32>(_e478.x, 0.1f, _e481.y));
    la = _e484;
    let _e486 = open_2;
    let _e487 = la;
    open_2 = clamp((_e486 + (_e487 * 0.5f)), 0f, 1f);
    let _e494 = open_2;
    let _e495 = band_2;
    let _e496 = w_2;
    let _e497 = soft_2;
    let _e498 = turfTone(_e494, _e495, _e496, _e497);
    let _e499 = gk;
    let _e504 = open_2;
    let _e508 = gh;
    let _e513 = open_2;
    let _e518 = gk;
    let _e520 = gh;
    let _e522 = gh;
    let _e526 = open_2;
    t_2 = (((_e498 + ((_e499 - 0.5f) * mix(0.1f, 0.17f, _e504))) + ((_e508 - 0.4f) * mix(0.14f, 0.26f, _e513))) + (((step(0.86f, _e518) * _e520) * _e522) * mix(0.05f, 0.28f, _e526)));
    let _e531 = uLaneV;
    if (_e531.x > 0.5f) {
        {
            let _e535 = ofs_1;
            let _e539 = uv_1;
            hs = fract(((_e535.z * 91.7f) + (_e539.x * 5.31f)));
            let _e546 = soft_2;
            cl = (_e546.z - 0.5f);
            let _e551 = gh;
            ge = pow(_e551, 0.9f);
            let _e558 = ge;
            let _e562 = hs;
            let _e564 = hs;
            let _e568 = cl;
            let _e571 = gh;
            cs = min(((mix(-0.01f, 0.6f, _e558) * (0.42f + ((0.9f * _e562) * _e564))) + ((_e568 * 0.2f) * _e571)), 0.6f);
            let _e577 = cs;
            let _e582 = w_2;
            let _e585 = w_2;
            let _e593 = far_1;
            let _e597 = hs;
            let _e600 = gh;
            let _e602 = gh;
            cs = (_e577 + ((((((smoothstep(-3.1f, -2.35f, _e582.y) * step(_e585.y, -2.1f)) * smoothstep(5.6f, 7f, _e593)) * step(0.52f, _e597)) * _e600) * _e602) * 0.4f));
            let _e607 = cs;
            let _e610 = gh;
            let _e616 = hs;
            let _e620 = cl;
            let _e623 = gh;
            let _e626 = open_2;
            t_2 = mix(_e607, ((mix(0.12f, 1.22f, pow(_e610, 0.8f)) * (0.5f + (0.78f * _e616))) + ((_e620 * 0.2f) * _e623)), _e626);
            let _e630 = ge;
            let _e634 = hs;
            let _e636 = hs;
            let _e640 = t_2;
            let _e643 = far_1;
            t_2 = mix((mix(0f, 0.3f, _e630) * (0.4f + ((1.2f * _e634) * _e636))), _e640, smoothstep(3.7f, 5.3f, _e643));
        }
    }
    let _e646 = t_2;
    let _e647 = turfCol(_e646);
    let _e649 = la;
    vc = (_e647 * (vec3(1f) + (_e649 * vec3<f32>(0.5f, 0.24f, 0f))));
    let _e658 = vc;
    let _e669 = uDusk;
    let _e675 = far_1;
    let _e681 = open_2;
    vc = mix(_e658, (vec3<f32>(0.0787f, 0.1214f, 0.0678f) * mix(vec3<f32>(0.42f, 0.5f, 0.88f), vec3(1f), vec3(_e669))), vec3(((smoothstep(6.5f, 19f, _e675) * 0.42f) * (1f - (0.75f * _e681)))));
    let _e688 = p_6;
    let _e690 = p_6;
    let _e692 = bendAt(_e690.x);
    p_6.z = (_e688.z - _e692);
    let _e694 = projectionMatrix;
    let _e695 = viewMatrix;
    let _e697 = p_6;
    gl_Position = ((_e694 * _e695) * vec4<f32>(_e697.x, _e697.y, _e697.z, 1f));
    return;
}

fn main_2() {
    let _e38 = global.u[0];
    let _e41 = global.u[1];
    let _e44 = global.u[2];
    let _e47 = global.u[3];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e38.x, _e38.y, _e38.z, _e38.w), vec4<f32>(_e41.x, _e41.y, _e41.z, _e41.w), vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w));
    let _e71 = global.u[4];
    let _e74 = global.u[5];
    let _e77 = global.u[6];
    let _e80 = global.u[7];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e71.x, _e71.y, _e71.z, _e71.w), vec4<f32>(_e74.x, _e74.y, _e74.z, _e74.w), vec4<f32>(_e77.x, _e77.y, _e77.z, _e77.w), vec4<f32>(_e80.x, _e80.y, _e80.z, _e80.w));
    let _e104 = global.u[8];
    cameraPosition = _e104.xyz;
    let _e108 = global.u[8];
    uT = _e108.w;
    let _e112 = global.u[9];
    sOn = _e112.x;
    let _e116 = global.u[9];
    uDusk = _e116.y;
    let _e120 = global.u[9];
    lc = _e120.zw;
    let _e124 = global.u[10];
    ar = _e124.xyzw;
    let _e128 = global.u[11];
    let _e131 = global.u[12];
    let _e134 = global.u[13];
    let _e137 = global.u[14];
    sM = mat4x4<f32>(vec4<f32>(_e128.x, _e128.y, _e128.z, _e128.w), vec4<f32>(_e131.x, _e131.y, _e131.z, _e131.w), vec4<f32>(_e134.x, _e134.y, _e134.z, _e134.w), vec4<f32>(_e137.x, _e137.y, _e137.z, _e137.w));
    let _e161 = global.u[15];
    uBend = _e161.xy;
    let _e165 = global.u[16];
    uShadeP = _e165.xyzw;
    let _e169 = global.u[17];
    uLaneV = _e169.xy;
    let _e175 = global.u[18];
    uTurf[0i] = _e175.xyz;
    let _e181 = global.u[19];
    uTurf[1i] = _e181.xyz;
    let _e187 = global.u[20];
    uTurf[2i] = _e187.xyz;
    let _e193 = global.u[21];
    uTurf[3i] = _e193.xyz;
    let _e199 = global.u[22];
    uTurf[4i] = _e199.xyz;
    let _e205 = global.u[23];
    uTurf[5i] = _e205.xyz;
    let _e209 = global.u[24];
    lo = _e209.xy;
    main_1();
    let _e212 = gl_Position;
    let _e214 = gl_Position;
    gl_Position.z = ((_e212.z + _e214.w) * 0.5f);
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
    let _e79 = vc;
    let _e81 = gl_Position;
    return VertexOutput(_e79, _e81);
}
