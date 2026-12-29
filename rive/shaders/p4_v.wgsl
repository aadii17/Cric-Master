struct UBO {
    u: array<vec4<f32>, 17>,
}

struct VertexOutput {
    @location(0) vHighPrecisionZW: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> position_1: vec3<f32>;
var<private> vHighPrecisionZW: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e14 = x_1;
    return (sign(_e9) * log((abs(_e11) + sqrt(((_e13 * _e14) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e9 = p_1;
    let _e12 = p_1;
    return vec2<f32>(_e9.x, (1f - _e12.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e10 = x_3;
    (*i) = trunc(_e10);
    let _e12 = x_3;
    let _e13 = (*i);
    return (_e12 - _e13);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e11 = x_5;
    let _e12 = uBend;
    u = ((_e11 - _e12.x) - 4f);
    let _e18 = uBend;
    let _e22 = u;
    let _e23 = u;
    let _e24 = u;
    return ((_e18.y * 0.0535f) * (_e22 + sqrt(((_e23 * _e24) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;

    let _e9 = position_1;
    transformed = vec3<f32>(_e9);
    let _e12 = transformed;
    mvPosition = vec4<f32>(_e12.x, _e12.y, _e12.z, 1f);
    let _e19 = modelMatrix;
    let _e20 = mvPosition;
    bx = (_e19 * _e20).x;
    let _e24 = modelViewMatrix;
    let _e25 = mvPosition;
    mvPosition = (_e24 * _e25);
    let _e27 = uBend;
    if (_e27.y > 0f) {
        let _e31 = mvPosition;
        let _e33 = mvPosition;
        let _e37 = viewMatrix[2];
        let _e39 = bx;
        let _e40 = bendAt(_e39);
        let _e42 = (_e33.xyz - (_e37.xyz * _e40));
        mvPosition.x = _e42.x;
        mvPosition.y = _e42.y;
        mvPosition.z = _e42.z;
    }
    let _e50 = projectionMatrix;
    let _e51 = mvPosition;
    gl_Position = (_e50 * _e51);
    let _e53 = gl_Position;
    vHighPrecisionZW = _e53.zw;
    return;
}

fn main_2() {
    let _e12 = global.u[0];
    let _e15 = global.u[1];
    let _e18 = global.u[2];
    let _e21 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e12.x, _e12.y, _e12.z, _e12.w), vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w));
    let _e45 = global.u[4];
    let _e48 = global.u[5];
    let _e51 = global.u[6];
    let _e54 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w));
    let _e78 = global.u[8];
    let _e81 = global.u[9];
    let _e84 = global.u[10];
    let _e87 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e78.x, _e78.y, _e78.z, _e78.w), vec4<f32>(_e81.x, _e81.y, _e81.z, _e81.w), vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w), vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w));
    let _e111 = global.u[12];
    let _e114 = global.u[13];
    let _e117 = global.u[14];
    let _e120 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e111.x, _e111.y, _e111.z, _e111.w), vec4<f32>(_e114.x, _e114.y, _e114.z, _e114.w), vec4<f32>(_e117.x, _e117.y, _e117.z, _e117.w), vec4<f32>(_e120.x, _e120.y, _e120.z, _e120.w));
    let _e144 = global.u[16];
    uBend = _e144.xy;
    main_1();
    let _e147 = gl_Position;
    let _e149 = gl_Position;
    gl_Position.z = ((_e147.z + _e149.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e19 = vHighPrecisionZW;
    let _e21 = gl_Position;
    return VertexOutput(_e19, _e21);
}
