struct UBO {
    u: array<vec4<f32>, 19>,
}

struct VertexOutput {
    @location(0) fN: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uL: vec4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> fN: vec3<f32>;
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

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e15 = x_5;
    let _e16 = uBend;
    u = ((_e15 - _e16.x) - 4f);
    let _e22 = uBend;
    let _e26 = u;
    let _e27 = u;
    let _e28 = u;
    return ((_e22.y * 0.0535f) * (_e26 + sqrt(((_e27 * _e28) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    let _e13 = position_1;
    transformed = vec3<f32>(_e13);
    let _e16 = modelMatrix;
    let _e26 = normal_1;
    fN = (mat3x3<f32>(_e16[0].xyz, _e16[1].xyz, _e16[2].xyz) * _e26);
    let _e28 = transformed;
    mvPosition = vec4<f32>(_e28.x, _e28.y, _e28.z, 1f);
    let _e35 = modelMatrix;
    let _e36 = mvPosition;
    bx = (_e35 * _e36).x;
    let _e40 = modelViewMatrix;
    let _e41 = mvPosition;
    mvPosition = (_e40 * _e41);
    let _e43 = uBend;
    if (_e43.y > 0f) {
        let _e47 = mvPosition;
        let _e49 = mvPosition;
        let _e53 = viewMatrix[2];
        let _e55 = bx;
        let _e56 = bendAt(_e55);
        let _e58 = (_e49.xyz - (_e53.xyz * _e56));
        mvPosition.x = _e58.x;
        mvPosition.y = _e58.y;
        mvPosition.z = _e58.z;
    }
    let _e66 = projectionMatrix;
    let _e67 = mvPosition;
    gl_Position = (_e66 * _e67);
    let _e69 = transformed;
    worldPosition = vec4<f32>(_e69.x, _e69.y, _e69.z, 1f);
    let _e76 = modelMatrix;
    let _e77 = worldPosition;
    worldPosition = (_e76 * _e77);
    return;
}

fn main_2() {
    let _e16 = global.u[0];
    let _e19 = global.u[1];
    let _e22 = global.u[2];
    let _e25 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e16.x, _e16.y, _e16.z, _e16.w), vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w));
    let _e49 = global.u[4];
    let _e52 = global.u[5];
    let _e55 = global.u[6];
    let _e58 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w));
    let _e82 = global.u[8];
    let _e85 = global.u[9];
    let _e88 = global.u[10];
    let _e91 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e82.x, _e82.y, _e82.z, _e82.w), vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w));
    let _e115 = global.u[12];
    let _e118 = global.u[13];
    let _e121 = global.u[14];
    let _e124 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e115.x, _e115.y, _e115.z, _e115.w), vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w));
    let _e148 = global.u[16];
    uBend = _e148.xy;
    main_1();
    let _e151 = gl_Position;
    let _e153 = gl_Position;
    gl_Position.z = ((_e151.z + _e153.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    main_2();
    let _e29 = fN;
    let _e31 = gl_Position;
    return VertexOutput(_e29, _e31);
}
