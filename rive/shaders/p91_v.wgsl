struct UBO {
    u: array<vec4<f32>, 9>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) a: vec3<f32>,
    @location(2) b: vec3<f32>,
    @location(3) s: f32,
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
var<private> iD_1: vec2<f32>;
var<private> iK_1: vec3<f32>;
var<private> iL_1: vec3<f32>;
var<private> u: vec2<f32>;
var<private> a: vec3<f32>;
var<private> b: vec3<f32>;
var<private> s: f32;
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
    let _e20 = p_3;
    let _e24 = p_3;
    let _e28 = p_3;
    let _e31 = p_3;
    let _e36 = p_3;
    return (vec3<f32>(((_e20.x - 892.5f) * _e24.z), ((440.5f - _e28.y) * _e31.z), (-1155f * _e36.z)) / vec3(1155f));
}

fn main_1() {
    var w: f32;
    var r: f32;
    var S: f32;
    var C: f32;
    var p_4: vec2<f32>;
    var o: vec2<f32>;

    let _e18 = uA;
    let _e19 = iD_1;
    let _e22 = uT;
    let _e25 = iD_1;
    let _e31 = uT;
    let _e34 = iD_1;
    w = ((_e18 * _e19.x) * ((sin(((_e22 * 1.3f) + _e25.y)) * 0.09f) + (sin(((_e31 * 2.9f) + (_e34.y * 2f))) * 0.035f)));
    let _e45 = iB_1;
    let _e47 = w;
    r = (_e45.x + _e47);
    let _e50 = r;
    S = sin(_e50);
    let _e53 = r;
    C = cos(_e53);
    let _e56 = position_1;
    let _e58 = iB_1;
    let _e63 = uA;
    let _e65 = uT;
    let _e68 = iD_1;
    let _e75 = position_1;
    p_4 = vec2<f32>(((_e56.x * _e58.w) * (1f - ((0.12f * _e63) * sin(((_e65 * 1.7f) + _e68.y))))), (_e75.y + 0.45f));
    let _e81 = C;
    let _e82 = S;
    let _e83 = S;
    let _e85 = C;
    let _e89 = p_4;
    p_4 = (mat2x2<f32>(vec2<f32>(_e81, _e82), vec2<f32>(-(_e83), _e85)) * _e89);
    let _e92 = p_4;
    p_4.y = (_e92.y - 0f);
    let _e96 = iB_1;
    let _e99 = iB_1;
    let _e102 = iB_1;
    let _e106 = iB_1;
    o = (mat2x2<f32>(vec2<f32>(cos(_e96.x), sin(_e99.x)), vec2<f32>(-(sin(_e102.x)), cos(_e106.x))) * vec2<f32>(0f, -0.45f));
    let _e118 = position_1;
    let _e122 = iB_1;
    let _e127 = position_1;
    u = vec2<f32>((((_e118.x + 0.5f) + _e122.y) * 0.125f), (_e127.y + 0.5f));
    let _e132 = iK_1;
    a = _e132;
    let _e133 = iL_1;
    b = _e133;
    let _e134 = iB_1;
    s = _e134.z;
    let _e137 = projectionMatrix;
    let _e138 = modelViewMatrix;
    let _e140 = iA_1;
    let _e142 = p_4;
    let _e143 = o;
    let _e145 = iA_1;
    let _e151 = uA;
    let _e152 = iD_1;
    let _e155 = uT;
    let _e158 = iA_1;
    let _e164 = uT;
    let _e167 = iA_1;
    let _e177 = ((_e140.xy + (((_e142 + _e143) * _e145.w) * 1.136f)) + (((_e151 * _e152.x) * vec2<f32>(sin(((_e155 * 0.7f) + (_e158.x * 0.01f))), cos(((_e164 * 0.5f) + (_e167.x * 0.013f))))) * 0.9f));
    let _e178 = iA_1;
    let _e183 = put(vec3<f32>(_e177.x, _e177.y, _e178.z));
    gl_Position = ((_e137 * _e138) * vec4<f32>(_e183.x, _e183.y, _e183.z, 1f));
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
fn main(@location(0) position: vec3<f32>, @location(1) iA: vec4<f32>, @location(2) iB: vec4<f32>, @location(3) iD: vec2<f32>, @location(4) iK: vec3<f32>, @location(5) iL: vec3<f32>) -> VertexOutput {
    position_1 = position;
    iA_1 = iA;
    iB_1 = iB;
    iD_1 = iD;
    iK_1 = iK;
    iL_1 = iL;
    main_2();
    let _e47 = u;
    let _e49 = a;
    let _e51 = b;
    let _e53 = s;
    let _e55 = gl_Position;
    return VertexOutput(_e47, _e49, _e51, _e53, _e55);
}
