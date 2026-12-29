struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) c: vec3<f32>,
    @location(2) k: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> position_1: vec3<f32>;
var<private> iA_1: vec4<f32>;
var<private> iB_1: vec4<f32>;
var<private> iC_1: vec3<f32>;
var<private> u: vec2<f32>;
var<private> c: vec3<f32>;
var<private> k: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e15 = x_1;
    return (sign(_e10) * log((abs(_e12) + sqrt(((_e14 * _e15) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e10 = p_1;
    let _e13 = p_1;
    return vec2<f32>(_e10.x, (1f - _e13.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e11 = x_3;
    (*i) = trunc(_e11);
    let _e13 = x_3;
    let _e14 = (*i);
    return (_e13 - _e14);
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
    var a: f32;
    var s: f32;
    var o: f32;
    var p_4: vec2<f32>;

    let _e15 = iB_1;
    let _e17 = uA;
    let _e18 = uT;
    let _e21 = iB_1;
    a = (_e15.x + ((_e17 * sin(((_e18 * 1.1f) + _e21.z))) * 0.05f));
    let _e30 = a;
    s = sin(_e30);
    let _e33 = a;
    o = cos(_e33);
    let _e36 = o;
    let _e37 = s;
    let _e38 = s;
    let _e40 = o;
    let _e44 = position_1;
    p_4 = (mat2x2<f32>(vec2<f32>(_e36, _e37), vec2<f32>(-(_e38), _e40)) * _e44.xy);
    let _e48 = iC_1;
    c = _e48;
    let _e49 = p_4;
    k = _e49.y;
    let _e51 = position_1;
    let _e55 = iB_1;
    let _e60 = position_1;
    u = vec2<f32>((((_e51.x + 0.5f) + _e55.y) / 3f), (_e60.y + 0.5f));
    let _e66 = projectionMatrix;
    let _e67 = modelViewMatrix;
    let _e69 = iA_1;
    let _e71 = p_4;
    let _e72 = iA_1;
    let _e78 = uA;
    let _e79 = uT;
    let _e82 = iA_1;
    let _e93 = ((_e69.xy + ((_e71 * _e72.w) * 1.35f)) + (_e78 * vec2<f32>((sin(((_e79 * 0.8f) + (_e82.x * 0.02f))) * 0.8f), 0f)));
    let _e94 = iA_1;
    let _e99 = put(vec3<f32>(_e93.x, _e93.y, _e94.z));
    gl_Position = ((_e66 * _e67) * vec4<f32>(_e99.x, _e99.y, _e99.z, 1f));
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
    main_1();
    let _e91 = gl_Position;
    let _e93 = gl_Position;
    gl_Position.z = ((_e91.z + _e93.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>, @location(2) iB: vec4<f32>, @location(3) iC: vec3<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    iB_1 = iB;
    iC_1 = iC;
    main_2();
    let _e37 = u;
    let _e39 = c;
    let _e41 = k;
    let _e43 = gl_Position;
    return VertexOutput(_e37, _e39, _e41, _e43);
}
