struct UBO {
    u: array<vec4<f32>, 16>,
}

struct VertexOutput {
    @location(0) q: vec2<f32>,
    @location(1) o: vec4<f32>,
    @location(2) li: f32,
    @location(3) part: f32,
    @location(4) yl: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
var<private> uBend: vec2<f32>;
var<private> uShadeP: vec4<f32>;
var<private> uLaneV: vec2<f32>;
var<private> n: f32;
@group(1) @binding(0)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(1)
var S_uShadeMap: sampler;
@group(1) @binding(2)
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_uGlade: texture_2d<f32>;
@group(1) @binding(5)
var S_uGlade: sampler;
var<private> position_1: vec3<f32>;
var<private> ofs_1: vec4<f32>;
var<private> sy_1: vec3<f32>;
var<private> q: vec2<f32>;
var<private> o_1: vec4<f32>;
var<private> li: f32;
var<private> part: f32;
var<private> yl: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e19 = x_1;
    let _e21 = x_1;
    let _e23 = x_1;
    let _e24 = x_1;
    return (sign(_e19) * log((abs(_e21) + sqrt(((_e23 * _e24) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e19 = p_1;
    let _e22 = p_1;
    return vec2<f32>(_e19.x, (1f - _e22.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e20 = x_3;
    (*i) = trunc(_e20);
    let _e22 = x_3;
    let _e23 = (*i);
    return (_e22 - _e23);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e27 = x_5;
    let _e28 = uBend;
    u = ((_e27 - _e28.x) - 4f);
    let _e34 = uBend;
    let _e38 = u;
    let _e39 = u;
    let _e40 = u;
    return ((_e34.y * 0.0535f) * (_e38 + sqrt(((_e39 * _e40) + 16f))));
}

fn mapX(v: f32) -> f32 {
    var v_1: f32;

    v_1 = v;
    let _e27 = v_1;
    let _e32 = asinh_(((_e27 - 3f) / 12f));
    return ((_e32 - -2.39104f) / 4.687f);
}

fn mapZ(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e27 = v_3;
    let _e32 = asinh_(((_e27 - 0f) / 8f));
    return ((_e32 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e28 = uLaneV;
    if (_e28.x > 0.5f) {
        {
            let _e32 = sq_1;
            let _e37 = sq_1;
            let _e47 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e32.x / 51.2f), (1f - ((_e37.y - -5.2f) / 9f))), 1f);
            gl = _e47.x;
            let _e52 = gl;
            let _e53 = sq_1;
            let _e59 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e53 / vec2<f32>(6.1f, 2.9f)), 1f);
            let _e67 = gl;
            let _e72 = gl;
            o = smoothstep(0.4f, 0.62f, (_e52 + ((((_e59.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e67)) * smoothstep(1.02f, 0.7f, _e72))));
        }
    } else {
        {
            let _e77 = sq_1;
            let _e78 = uShadeP;
            let _e85 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e77 + _e78.xy) / vec2(62f)), 1f);
            big = _e85.x;
            let _e88 = sq_1;
            let _e91 = uLaneV;
            sq_1 = (_e88 * (1f - (2f * _e91.y)));
            let _e96 = sq_1;
            let _e98 = mapX(_e96.x);
            let _e100 = sq_1;
            let _e102 = mapZ(_e100.y);
            let _e106 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e98, (1f - _e102)), 1f);
            tt = _e106.xy;
            let _e109 = tt;
            let _e111 = tt;
            let _e113 = uLaneV;
            tr = mix(_e109.x, _e111.y, _e113.y);
            let _e117 = tr;
            let _e118 = sq_1;
            let _e124 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e118 / vec2<f32>(1.9f, 3.7f)), 1f);
            let _e132 = tr;
            let _e137 = tr;
            tr = (_e117 + ((((_e124.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e132)) * smoothstep(1f, 0.7f, _e137)));
            let _e145 = tr;
            let _e152 = tr;
            let _e160 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e145))) - (0.5f * smoothstep(0.62f, 0.82f, _e152))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e160 + 0.07f))));
        }
    }
    let _e166 = o;
    return _e166;
}

fn main_1() {
    var ip: vec2<f32>;
    var w: vec3<f32>;
    var s: f32;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var y: f32;
    var nn: vec3<f32>;
    var a: vec3<f32>;
    var b: vec3<f32>;

    let _e25 = ofs_1;
    o_1 = _e25;
    let _e26 = position_1;
    q = _e26.xy;
    let _e28 = position_1;
    part = _e28.z;
    li = 1f;
    let _e31 = ofs_1;
    let _e35 = modelMatrix[3];
    let _e39 = modelMatrix[3];
    ip = (_e31.xy + vec2<f32>(_e35.x, _e39.z));
    let _e45 = sy_1;
    s = _e45.x;
    let _e48 = sy_1;
    if (_e48.z > 0.001f) {
        let _e52 = sy_1;
        let _e55 = ofs_1;
        local_2 = (_e52.z + (0.02f * fract((_e55.w * 3.1f))));
    } else {
        let _e62 = sy_1;
        if (_e62.y > 1.5f) {
            let _e66 = sy_1;
            if (_e66.y > 2.9f) {
                local = 0.26f;
            } else {
                local = 0.17f;
            }
            let _e73 = local;
            let _e75 = ofs_1;
            local_1 = (_e73 + (0.07f * fract((_e75.w * 3.1f))));
        } else {
            let _e82 = s;
            let _e85 = ofs_1;
            local_1 = (_e82 * (0.7f + (0.5f * fract((_e85.w * 3.1f)))));
        }
        let _e94 = local_1;
        local_2 = _e94;
    }
    let _e96 = local_2;
    y = _e96;
    let _e98 = ip;
    let _e99 = sunOpen(_e98);
    li = _e99;
    let _e100 = sy_1;
    yl = _e100.y;
    let _e102 = ofs_1;
    let _e108 = ofs_1;
    let _e114 = cameraPosition;
    let _e116 = ip;
    let _e120 = cameraPosition;
    let _e122 = ip;
    nn = normalize((vec3<f32>((sin(_e102.w) * 0.5f), 0.8f, (cos(_e108.w) * 0.5f)) + (normalize(vec3<f32>((_e114.x - _e116.x), 0f, (_e120.z - _e122.y))) * 0.8f)));
    let _e136 = viewMatrix[0][2];
    let _e141 = viewMatrix[1][2];
    let _e146 = viewMatrix[2][2];
    let _e148 = nn;
    a = normalize(cross(vec3<f32>(_e136, _e141, _e146), _e148));
    let _e152 = nn;
    let _e153 = a;
    b = cross(_e152, _e153);
    let _e156 = part;
    if (_e156 > 0.5f) {
        {
            let _e159 = ip;
            let _e161 = y;
            let _e162 = position_1;
            let _e165 = ip;
            let _e168 = a;
            let _e169 = position_1;
            let _e172 = s;
            w = (vec3<f32>(_e159.x, (_e161 * _e162.y), _e165.y) + (((_e168 * _e169.x) * _e172) * 0.07f));
            let _e177 = w;
            let _e178 = nn;
            let _e182 = position_1;
            w = (_e177 - ((_e178 * 0.004f) * step(0.5f, _e182.y)));
        }
    } else {
        let _e187 = ip;
        let _e189 = t;
        let _e192 = ip;
        let _e201 = y;
        let _e202 = ip;
        let _e205 = a;
        let _e206 = position_1;
        let _e209 = b;
        let _e210 = position_1;
        let _e214 = s;
        w = (vec3<f32>((_e187.x + (sin(((_e189 * 1.5f) + (_e192.x * 0.4f))) * 0.006f)), _e201, _e202.y) + ((((_e205 * _e206.x) + (_e209 * _e210.y)) * _e214) * 0.5f));
    }
    let _e219 = w;
    let _e220 = cameraPosition;
    let _e221 = w;
    let _e224 = uLaneV;
    let _e229 = part;
    w = (_e219 + (((normalize((_e220 - _e221)) * _e224.x) * 0.12f) * step(_e229, 0.5f)));
    let _e235 = w;
    let _e237 = w;
    let _e239 = bendAt(_e237.x);
    w.z = (_e235.z - _e239);
    let _e242 = projectionMatrix;
    let _e243 = viewMatrix;
    let _e245 = w;
    gl_Position = ((_e242 * _e243) * vec4<f32>(_e245.x, _e245.y, _e245.z, 1f));
    return;
}

fn main_2() {
    let _e28 = global.u[0];
    let _e31 = global.u[1];
    let _e34 = global.u[2];
    let _e37 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w), vec4<f32>(_e34.x, _e34.y, _e34.z, _e34.w), vec4<f32>(_e37.x, _e37.y, _e37.z, _e37.w));
    let _e61 = global.u[4];
    let _e64 = global.u[5];
    let _e67 = global.u[6];
    let _e70 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w), vec4<f32>(_e67.x, _e67.y, _e67.z, _e67.w), vec4<f32>(_e70.x, _e70.y, _e70.z, _e70.w));
    let _e94 = global.u[8];
    let _e97 = global.u[9];
    let _e100 = global.u[10];
    let _e103 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w), vec4<f32>(_e100.x, _e100.y, _e100.z, _e100.w), vec4<f32>(_e103.x, _e103.y, _e103.z, _e103.w));
    let _e127 = global.u[12];
    cameraPosition = _e127.xyz;
    let _e131 = global.u[12];
    t = _e131.w;
    let _e135 = global.u[13];
    uBend = _e135.xy;
    let _e139 = global.u[14];
    uShadeP = _e139.xyzw;
    let _e143 = global.u[15];
    uLaneV = _e143.xy;
    main_1();
    let _e146 = gl_Position;
    let _e148 = gl_Position;
    gl_Position.z = ((_e146.z + _e148.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) ofs: vec4<f32>, @location(2) sy: vec3<f32>) -> VertexOutput {
    position_1 = position;
    ofs_1 = ofs;
    sy_1 = sy;
    main_2();
    let _e55 = q;
    let _e57 = o_1;
    let _e59 = li;
    let _e61 = part;
    let _e63 = yl;
    let _e65 = gl_Position;
    return VertexOutput(_e55, _e57, _e59, _e61, _e63, _e65);
}
