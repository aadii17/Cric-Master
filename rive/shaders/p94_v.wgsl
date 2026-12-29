struct UBO {
    u: array<vec4<f32>, 14>,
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
var<private> uL: vec3<f32>;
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
    let _e13 = x_1;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e18 = x_1;
    return (sign(_e13) * log((abs(_e15) + sqrt(((_e17 * _e18) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e13 = p_1;
    let _e16 = p_1;
    return vec2<f32>(_e13.x, (1f - _e16.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e14 = x_3;
    (*i) = trunc(_e14);
    let _e16 = x_3;
    let _e17 = (*i);
    return (_e16 - _e17);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e13 = c_1;
    let _e18 = c_1;
    let _e31 = c_1;
    let _e34 = mix((_e13.xyz / vec3(12.92f)), pow(((_e18.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e31.xyz));
    let _e35 = c_1;
    return vec4<f32>(_e34.x, _e34.y, _e34.z, _e35.w);
}

fn put(p_2: vec3<f32>) -> vec3<f32> {
    var p_3: vec3<f32>;

    p_3 = p_2;
    let _e17 = p_3;
    let _e21 = p_3;
    let _e25 = p_3;
    let _e28 = p_3;
    let _e33 = p_3;
    return (vec3<f32>(((_e17.x - 892.5f) * _e21.z), ((440.5f - _e25.y) * _e28.z), (-1155f * _e33.z)) / vec3(1155f));
}

fn main_1() {
    var p_4: vec2<f32>;
    var k: f32;

    let _e15 = q_1;
    u = _e15.xy;
    let _e17 = q_1;
    let _e18 = _e17.zw;
    n = vec3<f32>(_e18.x, _e18.y, 1f);
    let _e23 = position_1;
    p_4 = _e23.xy;
    let _e26 = uH;
    if (_e26 > 0f) {
        {
            let _e31 = p_4;
            let _e37 = p_4;
            k = (smoothstep(62f, 150f, distance(_e31, vec2<f32>(330f, 268f))) * step(_e37.y, 372f));
            let _e43 = p_4;
            let _e44 = uA;
            let _e45 = k;
            let _e47 = uT;
            let _e50 = p_4;
            let _e58 = uT;
            let _e61 = p_4;
            p_4 = (_e43 + ((_e44 * _e45) * vec2<f32>((sin(((_e47 * 1.7f) + (_e50.y * 0.035f))) * 2.6f), (cos(((_e58 * 1.35f) + (_e61.x * 0.03f))) * 1.5f))));
        }
    }
    let _e73 = projectionMatrix;
    let _e74 = modelViewMatrix;
    let _e76 = uM;
    let _e77 = p_4;
    let _e83 = (_e76 * vec3<f32>(_e77.x, _e77.y, 1f)).xy;
    let _e84 = position_1;
    let _e89 = put(vec3<f32>(_e83.x, _e83.y, _e84.z));
    gl_Position = ((_e73 * _e74) * vec4<f32>(_e89.x, _e89.y, _e89.z, 1f));
    return;
}

fn main_2() {
    let _e18 = global.u[0];
    let _e21 = global.u[1];
    let _e24 = global.u[2];
    let _e27 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w));
    let _e51 = global.u[4];
    let _e54 = global.u[5];
    let _e57 = global.u[6];
    let _e60 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w));
    let _e84 = global.u[8];
    uT = _e84.x;
    let _e88 = global.u[8];
    uA = _e88.y;
    let _e92 = global.u[9];
    let _e93 = _e92.xyz;
    let _e96 = global.u[10];
    let _e97 = _e96.xyz;
    let _e100 = global.u[11];
    let _e101 = _e100.xyz;
    uM = mat3x3<f32>(vec3<f32>(_e93.x, _e93.y, _e93.z), vec3<f32>(_e97.x, _e97.y, _e97.z), vec3<f32>(_e101.x, _e101.y, _e101.z));
    let _e117 = global.u[12];
    uH = _e117.x;
    main_1();
    let _e120 = gl_Position;
    let _e122 = gl_Position;
    gl_Position.z = ((_e120.z + _e122.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec4<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    main_2();
    let _e33 = u;
    let _e35 = n;
    let _e37 = gl_Position;
    return VertexOutput(_e33, _e35, _e37);
}
