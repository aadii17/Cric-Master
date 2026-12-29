struct UBO {
    u: array<vec4<f32>, 15>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) n: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> uM: mat3x3<f32>;
var<private> uH: f32;
var<private> uR: vec2<f32>;
var<private> uW: f32;
var<private> uG: vec3<f32>;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> position_1: vec3<f32>;
var<private> q_1: vec4<f32>;
var<private> u: vec2<f32>;
var<private> n: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e20 = x_1;
    return (sign(_e15) * log((abs(_e17) + sqrt(((_e19 * _e20) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e15 = p_1;
    let _e18 = p_1;
    return vec2<f32>(_e15.x, (1f - _e18.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e16 = x_3;
    (*i) = trunc(_e16);
    let _e18 = x_3;
    let _e19 = (*i);
    return (_e18 - _e19);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e20 = c_1;
    let _e33 = c_1;
    let _e36 = mix((_e15.xyz / vec3(12.92f)), pow(((_e20.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e33.xyz));
    let _e37 = c_1;
    return vec4<f32>(_e36.x, _e36.y, _e36.z, _e37.w);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e19 = p_3;
    let _e23 = p_3;
    let _e27 = p_3;
    let _e30 = p_3;
    let _e35 = p_3;
    return (vec3<f32>(((_e19.x - 892.5f) * _e23.z), ((440.5f - _e27.y) * _e30.z), (-1155f * _e35.z)) / vec3(1155f));
}

fn main_1() {
    var p_4: vec2<f32>;
    var k: f32;

    let _e17 = q_1;
    u = _e17.xy;
    let _e19 = q_1;
    let _e20 = _e19.zw;
    n = vec3<f32>(_e20.x, _e20.y, 1f);
    let _e25 = position_1;
    p_4 = _e25.xy;
    let _e28 = uH;
    if (_e28 > 0f) {
        {
            let _e33 = p_4;
            let _e39 = p_4;
            k = (smoothstep(62f, 150f, distance(_e33, vec2<f32>(330f, 268f))) * step(_e39.y, 372f));
            let _e45 = p_4;
            let _e46 = uA;
            let _e47 = k;
            let _e49 = uT;
            let _e52 = p_4;
            let _e60 = uT;
            let _e63 = p_4;
            p_4 = (_e45 + ((_e46 * _e47) * vec2<f32>((sin(((_e49 * 1.7f) + (_e52.y * 0.035f))) * 2.6f), (cos(((_e60 * 1.35f) + (_e63.x * 0.03f))) * 1.5f))));
        }
    }
    let _e75 = projectionMatrix;
    let _e76 = modelViewMatrix;
    let _e78 = uM;
    let _e79 = p_4;
    let _e85 = (_e78 * vec3<f32>(_e79.x, _e79.y, 1f)).xy;
    let _e86 = position_1;
    let _e91 = put(vec3<f32>(_e85.x, _e85.y, _e86.z));
    gl_Position = ((_e75 * _e76) * vec4<f32>(_e91.x, _e91.y, _e91.z, 1f));
    return;
}

fn main_2() {
    let _e20 = global.u[0];
    let _e23 = global.u[1];
    let _e26 = global.u[2];
    let _e29 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w), vec4<f32>(_e23.x, _e23.y, _e23.z, _e23.w), vec4<f32>(_e26.x, _e26.y, _e26.z, _e26.w), vec4<f32>(_e29.x, _e29.y, _e29.z, _e29.w));
    let _e53 = global.u[4];
    let _e56 = global.u[5];
    let _e59 = global.u[6];
    let _e62 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w), vec4<f32>(_e62.x, _e62.y, _e62.z, _e62.w));
    let _e86 = global.u[8];
    uT = _e86.x;
    let _e90 = global.u[8];
    uA = _e90.y;
    let _e94 = global.u[9];
    let _e95 = _e94.xyz;
    let _e98 = global.u[10];
    let _e99 = _e98.xyz;
    let _e102 = global.u[11];
    let _e103 = _e102.xyz;
    uM = mat3x3<f32>(vec3<f32>(_e95.x, _e95.y, _e95.z), vec3<f32>(_e99.x, _e99.y, _e99.z), vec3<f32>(_e103.x, _e103.y, _e103.z));
    let _e119 = global.u[12];
    uH = _e119.x;
    main_1();
    let _e122 = gl_Position;
    let _e124 = gl_Position;
    gl_Position.z = ((_e122.z + _e124.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec4<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    main_2();
    let _e37 = u;
    let _e39 = n;
    let _e41 = gl_Position;
    return VertexOutput(_e37, _e39, _e41);
}
