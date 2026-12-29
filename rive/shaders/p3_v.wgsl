struct UBO {
    u: array<vec4<f32>, 197>,
}

struct VertexOutput {
    @location(0) vHighPrecisionZW: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

const BONE: i32 = 21i;

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> bindMatrixInverse: mat4x4<f32>;
var<private> position_1: vec3<f32>;
var<private> skinIndex_i_1: vec4<u32>;
var<private> vHighPrecisionZW: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e16 = x_1;
    return (sign(_e11) * log((abs(_e13) + sqrt(((_e15 * _e16) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e11 = p_1;
    let _e14 = p_1;
    return vec2<f32>(_e11.x, (1f - _e14.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e12 = x_3;
    (*i) = trunc(_e12);
    let _e14 = x_3;
    let _e15 = (*i);
    return (_e14 - _e15);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e14 = x_5;
    let _e15 = uBend;
    u = ((_e14 - _e15.x) - 4f);
    let _e21 = uBend;
    let _e25 = u;
    let _e26 = u;
    let _e27 = u;
    return ((_e21.y * 0.0535f) * (_e25 + sqrt(((_e26 * _e27) + 16f))));
}

fn getBoneMatrix(i_1: f32) -> mat4x4<f32> {
    var i_2: f32;
    var b: i32;

    i_2 = i_1;
    let _e15 = i_2;
    b = (BONE + (4i * i32(_e15)));
    let _e20 = b;
    let _e22 = global.u[_e20];
    let _e23 = b;
    let _e27 = global.u[(_e23 + 1i)];
    let _e28 = b;
    let _e32 = global.u[(_e28 + 2i)];
    let _e33 = b;
    let _e37 = global.u[(_e33 + 3i)];
    return mat4x4<f32>(vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w), vec4<f32>(_e32.x, _e32.y, _e32.z, _e32.w), vec4<f32>(_e37.x, _e37.y, _e37.z, _e37.w));
}

fn main_1() {
    var js: f32;
    var joint: mat4x4<f32>;
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;

    let _e12 = skinIndex_i_1;
    js = (vec4<f32>(_e12).z / 255f);
    let _e18 = bindMatrixInverse;
    let _e19 = skinIndex_i_1;
    let _e22 = getBoneMatrix(vec4<f32>(_e19).x);
    let _e23 = js;
    let _e25 = skinIndex_i_1;
    let _e28 = getBoneMatrix(vec4<f32>(_e25).y);
    let _e30 = js;
    joint = (_e18 * ((_e22 * _e23) + (_e28 * (1f - _e30))));
    let _e36 = position_1;
    transformed = vec3<f32>(_e36);
    let _e39 = joint;
    let _e40 = transformed;
    transformed = (_e39 * vec4<f32>(_e40.x, _e40.y, _e40.z, 1f)).xyz;
    let _e48 = transformed;
    mvPosition = vec4<f32>(_e48.x, _e48.y, _e48.z, 1f);
    let _e55 = modelMatrix;
    let _e56 = mvPosition;
    bx = (_e55 * _e56).x;
    let _e60 = modelViewMatrix;
    let _e61 = mvPosition;
    mvPosition = (_e60 * _e61);
    let _e63 = uBend;
    if (_e63.y > 0f) {
        let _e67 = mvPosition;
        let _e69 = mvPosition;
        let _e73 = viewMatrix[2];
        let _e75 = bx;
        let _e76 = bendAt(_e75);
        let _e78 = (_e69.xyz - (_e73.xyz * _e76));
        mvPosition.x = _e78.x;
        mvPosition.y = _e78.y;
        mvPosition.z = _e78.z;
    }
    let _e86 = projectionMatrix;
    let _e87 = mvPosition;
    gl_Position = (_e86 * _e87);
    let _e89 = gl_Position;
    vHighPrecisionZW = _e89.zw;
    return;
}

fn main_2() {
    let _e15 = global.u[0];
    let _e18 = global.u[1];
    let _e21 = global.u[2];
    let _e24 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w));
    let _e48 = global.u[4];
    let _e51 = global.u[5];
    let _e54 = global.u[6];
    let _e57 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w));
    let _e81 = global.u[8];
    let _e84 = global.u[9];
    let _e87 = global.u[10];
    let _e90 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e81.x, _e81.y, _e81.z, _e81.w), vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w), vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w));
    let _e114 = global.u[12];
    let _e117 = global.u[13];
    let _e120 = global.u[14];
    let _e123 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e114.x, _e114.y, _e114.z, _e114.w), vec4<f32>(_e117.x, _e117.y, _e117.z, _e117.w), vec4<f32>(_e120.x, _e120.y, _e120.z, _e120.w), vec4<f32>(_e123.x, _e123.y, _e123.z, _e123.w));
    let _e147 = global.u[16];
    uBend = _e147.xy;
    let _e151 = global.u[17];
    let _e154 = global.u[18];
    let _e157 = global.u[19];
    let _e160 = global.u[20];
    bindMatrixInverse = mat4x4<f32>(vec4<f32>(_e151.x, _e151.y, _e151.z, _e151.w), vec4<f32>(_e154.x, _e154.y, _e154.z, _e154.w), vec4<f32>(_e157.x, _e157.y, _e157.z, _e157.w), vec4<f32>(_e160.x, _e160.y, _e160.z, _e160.w));
    main_1();
    let _e183 = gl_Position;
    let _e185 = gl_Position;
    gl_Position.z = ((_e183.z + _e185.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) skinIndex_i: vec4<u32>) -> VertexOutput {
    position_1 = position;
    skinIndex_i_1 = skinIndex_i;
    main_2();
    let _e27 = vHighPrecisionZW;
    let _e29 = gl_Position;
    return VertexOutput(_e27, _e29);
}
