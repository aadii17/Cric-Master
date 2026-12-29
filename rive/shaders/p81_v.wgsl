struct UBO {
    u: array<vec4<f32>, 18>,
}

struct VertexOutput {
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> position_1: vec3<f32>;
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
    let _e12 = x_5;
    let _e13 = uBend;
    u = ((_e12 - _e13.x) - 4f);
    let _e19 = uBend;
    let _e23 = u;
    let _e24 = u;
    let _e25 = u;
    return ((_e19.y * 0.0535f) * (_e23 + sqrt(((_e24 * _e25) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    let _e10 = position_1;
    transformed = vec3<f32>(_e10);
    let _e13 = transformed;
    mvPosition = vec4<f32>(_e13.x, _e13.y, _e13.z, 1f);
    let _e20 = modelMatrix;
    let _e21 = mvPosition;
    bx = (_e20 * _e21).x;
    let _e25 = modelViewMatrix;
    let _e26 = mvPosition;
    mvPosition = (_e25 * _e26);
    let _e28 = uBend;
    if (_e28.y > 0f) {
        let _e32 = mvPosition;
        let _e34 = mvPosition;
        let _e38 = viewMatrix[2];
        let _e40 = bx;
        let _e41 = bendAt(_e40);
        let _e43 = (_e34.xyz - (_e38.xyz * _e41));
        mvPosition.x = _e43.x;
        mvPosition.y = _e43.y;
        mvPosition.z = _e43.z;
    }
    let _e51 = projectionMatrix;
    let _e52 = mvPosition;
    gl_Position = (_e51 * _e52);
    let _e54 = transformed;
    worldPosition = vec4<f32>(_e54.x, _e54.y, _e54.z, 1f);
    let _e61 = modelMatrix;
    let _e62 = worldPosition;
    worldPosition = (_e61 * _e62);
    return;
}

fn main_2() {
    let _e13 = global.u[0];
    let _e16 = global.u[1];
    let _e19 = global.u[2];
    let _e22 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e13.x, _e13.y, _e13.z, _e13.w), vec4<f32>(_e16.x, _e16.y, _e16.z, _e16.w), vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w));
    let _e46 = global.u[4];
    let _e49 = global.u[5];
    let _e52 = global.u[6];
    let _e55 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w), vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w));
    let _e79 = global.u[8];
    let _e82 = global.u[9];
    let _e85 = global.u[10];
    let _e88 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e79.x, _e79.y, _e79.z, _e79.w), vec4<f32>(_e82.x, _e82.y, _e82.z, _e82.w), vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w));
    let _e112 = global.u[12];
    let _e115 = global.u[13];
    let _e118 = global.u[14];
    let _e121 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e112.x, _e112.y, _e112.z, _e112.w), vec4<f32>(_e115.x, _e115.y, _e115.z, _e115.w), vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w));
    let _e145 = global.u[16];
    uBend = _e145.xy;
    main_1();
    let _e148 = gl_Position;
    let _e150 = gl_Position;
    gl_Position.z = ((_e148.z + _e150.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>) -> VertexOutput {
    position_1 = position;
    main_2();
    let _e21 = gl_Position;
    return VertexOutput(_e21);
}
