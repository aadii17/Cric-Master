struct UBO {
    u: array<vec4<f32>, 22>,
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
var<private> uC: array<vec3<f32>, 3>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> fN: vec3<f32>;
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
    var worldPosition: vec4<f32>;

    let _e14 = position_1;
    transformed = vec3<f32>(_e14);
    let _e17 = modelMatrix;
    let _e27 = normal_1;
    fN = (mat3x3<f32>(_e17[0].xyz, _e17[1].xyz, _e17[2].xyz) * _e27);
    let _e29 = transformed;
    mvPosition = vec4<f32>(_e29.x, _e29.y, _e29.z, 1f);
    let _e36 = modelMatrix;
    let _e37 = mvPosition;
    bx = (_e36 * _e37).x;
    let _e41 = modelViewMatrix;
    let _e42 = mvPosition;
    mvPosition = (_e41 * _e42);
    let _e44 = uBend;
    if (_e44.y > 0f) {
        let _e48 = mvPosition;
        let _e50 = mvPosition;
        let _e54 = viewMatrix[2];
        let _e56 = bx;
        let _e57 = bendAt(_e56);
        let _e59 = (_e50.xyz - (_e54.xyz * _e57));
        mvPosition.x = _e59.x;
        mvPosition.y = _e59.y;
        mvPosition.z = _e59.z;
    }
    let _e67 = projectionMatrix;
    let _e68 = mvPosition;
    gl_Position = (_e67 * _e68);
    let _e70 = transformed;
    worldPosition = vec4<f32>(_e70.x, _e70.y, _e70.z, 1f);
    let _e77 = modelMatrix;
    let _e78 = worldPosition;
    worldPosition = (_e77 * _e78);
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
    main_1();
    let _e152 = gl_Position;
    let _e154 = gl_Position;
    gl_Position.z = ((_e152.z + _e154.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    main_2();
    let _e31 = fN;
    let _e33 = gl_Position;
    return VertexOutput(_e31, _e33);
}
