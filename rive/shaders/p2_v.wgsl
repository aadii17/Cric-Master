struct UBO {
    u: array<vec4<f32>, 20>,
}

struct VertexOutput {
    @location(0) vMapUv: vec2<f32>,
    @location(1) vHighPrecisionZW: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> mapTransform: mat3x3<f32>;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vHighPrecisionZW: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e17 = x_1;
    return (sign(_e12) * log((abs(_e14) + sqrt(((_e16 * _e17) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e12 = p_1;
    let _e15 = p_1;
    return vec2<f32>(_e12.x, (1f - _e15.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e13 = x_3;
    (*i) = trunc(_e13);
    let _e15 = x_3;
    let _e16 = (*i);
    return (_e15 - _e16);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e17 = c_1;
    let _e30 = c_1;
    let _e33 = mix((_e12.xyz / vec3(12.92f)), pow(((_e17.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e30.xyz));
    let _e34 = c_1;
    return vec4<f32>(_e33.x, _e33.y, _e33.z, _e34.w);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e16 = x_5;
    let _e17 = uBend;
    u = ((_e16 - _e17.x) - 4f);
    let _e23 = uBend;
    let _e27 = u;
    let _e28 = u;
    let _e29 = u;
    return ((_e23.y * 0.0535f) * (_e27 + sqrt(((_e28 * _e29) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;

    let _e14 = mapTransform;
    let _e15 = uv_1;
    vMapUv = (_e14 * vec3<f32>(_e15.x, _e15.y, 1f)).xy;
    let _e23 = position_1;
    transformed = vec3<f32>(_e23);
    let _e26 = transformed;
    mvPosition = vec4<f32>(_e26.x, _e26.y, _e26.z, 1f);
    let _e33 = modelMatrix;
    let _e34 = mvPosition;
    bx = (_e33 * _e34).x;
    let _e38 = modelViewMatrix;
    let _e39 = mvPosition;
    mvPosition = (_e38 * _e39);
    let _e41 = uBend;
    if (_e41.y > 0f) {
        let _e45 = mvPosition;
        let _e47 = mvPosition;
        let _e51 = viewMatrix[2];
        let _e53 = bx;
        let _e54 = bendAt(_e53);
        let _e56 = (_e47.xyz - (_e51.xyz * _e54));
        mvPosition.x = _e56.x;
        mvPosition.y = _e56.y;
        mvPosition.z = _e56.z;
    }
    let _e64 = projectionMatrix;
    let _e65 = mvPosition;
    gl_Position = (_e64 * _e65);
    let _e67 = gl_Position;
    vHighPrecisionZW = _e67.zw;
    return;
}

fn main_2() {
    let _e17 = global.u[0];
    let _e20 = global.u[1];
    let _e23 = global.u[2];
    let _e26 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e17.x, _e17.y, _e17.z, _e17.w), vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w), vec4<f32>(_e23.x, _e23.y, _e23.z, _e23.w), vec4<f32>(_e26.x, _e26.y, _e26.z, _e26.w));
    let _e50 = global.u[4];
    let _e53 = global.u[5];
    let _e56 = global.u[6];
    let _e59 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w));
    let _e83 = global.u[8];
    let _e86 = global.u[9];
    let _e89 = global.u[10];
    let _e92 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e83.x, _e83.y, _e83.z, _e83.w), vec4<f32>(_e86.x, _e86.y, _e86.z, _e86.w), vec4<f32>(_e89.x, _e89.y, _e89.z, _e89.w), vec4<f32>(_e92.x, _e92.y, _e92.z, _e92.w));
    let _e116 = global.u[12];
    let _e119 = global.u[13];
    let _e122 = global.u[14];
    let _e125 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e116.x, _e116.y, _e116.z, _e116.w), vec4<f32>(_e119.x, _e119.y, _e119.z, _e119.w), vec4<f32>(_e122.x, _e122.y, _e122.z, _e122.w), vec4<f32>(_e125.x, _e125.y, _e125.z, _e125.w));
    let _e149 = global.u[16];
    uBend = _e149.xy;
    let _e153 = global.u[17];
    let _e154 = _e153.xyz;
    let _e157 = global.u[18];
    let _e158 = _e157.xyz;
    let _e161 = global.u[19];
    let _e162 = _e161.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e154.x, _e154.y, _e154.z), vec3<f32>(_e158.x, _e158.y, _e158.z), vec3<f32>(_e162.x, _e162.y, _e162.z));
    main_1();
    let _e177 = gl_Position;
    let _e179 = gl_Position;
    gl_Position.z = ((_e177.z + _e179.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e31 = vMapUv;
    let _e33 = vHighPrecisionZW;
    let _e35 = gl_Position;
    return VertexOutput(_e31, _e33, _e35);
}
