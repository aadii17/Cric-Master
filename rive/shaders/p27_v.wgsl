struct UBO {
    u: array<vec4<f32>, 19>,
}

struct VertexOutput {
    @location(0) fN: vec3<f32>,
    @location(1) vColor: vec3<f32>,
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
var<private> color_q_1: vec4<f32>;
var<private> fN: vec3<f32>;
var<private> vColor: vec3<f32>;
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
    let _e17 = x_5;
    let _e18 = uBend;
    u = ((_e17 - _e18.x) - 4f);
    let _e24 = uBend;
    let _e28 = u;
    let _e29 = u;
    let _e30 = u;
    return ((_e24.y * 0.0535f) * (_e28 + sqrt(((_e29 * _e30) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    vColor = vec3(1f);
    let _e17 = vColor;
    let _e18 = color_q_1;
    let _e20 = color_q_1;
    vColor = (_e17 * ((_e18.xyz * _e20.xyz) * 1.7f));
    let _e26 = position_1;
    transformed = vec3<f32>(_e26);
    let _e29 = modelMatrix;
    let _e39 = normal_1;
    fN = (mat3x3<f32>(_e29[0].xyz, _e29[1].xyz, _e29[2].xyz) * _e39);
    let _e41 = transformed;
    mvPosition = vec4<f32>(_e41.x, _e41.y, _e41.z, 1f);
    let _e48 = modelMatrix;
    let _e49 = mvPosition;
    bx = (_e48 * _e49).x;
    let _e53 = modelViewMatrix;
    let _e54 = mvPosition;
    mvPosition = (_e53 * _e54);
    let _e56 = uBend;
    if (_e56.y > 0f) {
        let _e60 = mvPosition;
        let _e62 = mvPosition;
        let _e66 = viewMatrix[2];
        let _e68 = bx;
        let _e69 = bendAt(_e68);
        let _e71 = (_e62.xyz - (_e66.xyz * _e69));
        mvPosition.x = _e71.x;
        mvPosition.y = _e71.y;
        mvPosition.z = _e71.z;
    }
    let _e79 = projectionMatrix;
    let _e80 = mvPosition;
    gl_Position = (_e79 * _e80);
    let _e82 = transformed;
    worldPosition = vec4<f32>(_e82.x, _e82.y, _e82.z, 1f);
    let _e89 = modelMatrix;
    let _e90 = worldPosition;
    worldPosition = (_e89 * _e90);
    return;
}

fn main_2() {
    let _e18 = global.u[0];
    let _e21 = global.u[1];
    let _e24 = global.u[2];
    let _e27 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w));
    let _e51 = global.u[4];
    let _e54 = global.u[5];
    let _e57 = global.u[6];
    let _e60 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w));
    let _e84 = global.u[8];
    let _e87 = global.u[9];
    let _e90 = global.u[10];
    let _e93 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w), vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w), vec4<f32>(_e93.x, _e93.y, _e93.z, _e93.w));
    let _e117 = global.u[12];
    let _e120 = global.u[13];
    let _e123 = global.u[14];
    let _e126 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e117.x, _e117.y, _e117.z, _e117.w), vec4<f32>(_e120.x, _e120.y, _e120.z, _e120.w), vec4<f32>(_e123.x, _e123.y, _e123.z, _e123.w), vec4<f32>(_e126.x, _e126.y, _e126.z, _e126.w));
    let _e150 = global.u[16];
    uBend = _e150.xy;
    main_1();
    let _e153 = gl_Position;
    let _e155 = gl_Position;
    gl_Position.z = ((_e153.z + _e155.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) color_q: vec4<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    color_q_1 = color_q;
    main_2();
    let _e35 = fN;
    let _e37 = vColor;
    let _e39 = gl_Position;
    return VertexOutput(_e35, _e37, _e39);
}
