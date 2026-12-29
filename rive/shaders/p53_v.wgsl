struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) c: vec3<f32>,
    @location(2) s: vec3<f32>,
    @location(3) k: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> position_1: vec3<f32>;
var<private> iA_1: vec4<f32>;
var<private> iB_1: vec4<f32>;
var<private> iC_1: vec3<f32>;
var<private> iS_1: vec3<f32>;
var<private> u: vec2<f32>;
var<private> c: vec3<f32>;
var<private> s: vec3<f32>;
var<private> k: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e13 = x_1;
    return (sign(_e8) * log((abs(_e10) + sqrt(((_e12 * _e13) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e8 = p_1;
    let _e11 = p_1;
    return vec2<f32>(_e8.x, (1f - _e11.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    (*i) = trunc(_e9);
    let _e11 = x_3;
    let _e12 = (*i);
    return (_e11 - _e12);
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
    var j: f32;

    let _e15 = uT;
    let _e17 = iB_1;
    let _e23 = iB_1;
    let _e29 = uT;
    let _e32 = iA_1;
    let _e38 = iB_1;
    let _e45 = uA;
    j = ((abs(sin(((_e15 * (2.2f + (_e17.z * 1.6f))) + _e23.x))) * step(0.72f, (sin(((_e29 * 0.35f) + (_e32.x * 0.013f))) + (_e38.z * 0.6f)))) * _e45);
    let _e48 = position_1;
    u = (_e48.xy * 2f);
    let _e52 = iC_1;
    c = _e52;
    let _e53 = iS_1;
    s = _e53;
    let _e54 = iB_1;
    let _e56 = j;
    k = vec2<f32>(_e54.y, _e56);
    let _e59 = projectionMatrix;
    let _e60 = modelViewMatrix;
    let _e62 = iA_1;
    let _e64 = position_1;
    let _e66 = iA_1;
    let _e72 = iA_1;
    let _e74 = iA_1;
    let _e79 = position_1;
    let _e81 = iA_1;
    let _e87 = j;
    let _e88 = iA_1;
    let _e94 = iA_1;
    let _e97 = put(vec3<f32>((_e62.x + ((_e64.x * _e66.w) * 1.25f)), (((_e72.y - (_e74.w * 0.5f)) + ((_e79.y * _e81.w) * 1.85f)) - ((_e87 * _e88.w) * 0.3f)), _e94.z));
    gl_Position = ((_e59 * _e60) * vec4<f32>(_e97.x, _e97.y, _e97.z, 1f));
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
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>, @location(2) iB: vec4<f32>, @location(3) iC: vec3<f32>, @location(4) iS: vec3<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    iB_1 = iB;
    iC_1 = iC;
    iS_1 = iS;
    main_2();
    let _e39 = u;
    let _e41 = c;
    let _e43 = s;
    let _e45 = k;
    let _e47 = gl_Position;
    return VertexOutput(_e39, _e41, _e43, _e45, _e47);
}
