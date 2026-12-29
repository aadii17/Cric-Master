struct UBO {
    u: array<vec4<f32>, 18>,
}

struct VertexOutput {
    @location(0) vColor: vec3<f32>,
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
var<private> color_1: vec3<f32>;
var<private> vColor: vec3<f32>;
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

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    vColor = vec3(1f);
    let _e14 = vColor;
    let _e15 = color_1;
    vColor = (_e14 * _e15);
    let _e17 = position_1;
    transformed = vec3<f32>(_e17);
    let _e20 = transformed;
    mvPosition = vec4<f32>(_e20.x, _e20.y, _e20.z, 1f);
    let _e27 = modelMatrix;
    let _e28 = mvPosition;
    bx = (_e27 * _e28).x;
    let _e32 = modelViewMatrix;
    let _e33 = mvPosition;
    mvPosition = (_e32 * _e33);
    let _e35 = uBend;
    if (_e35.y > 0f) {
        let _e39 = mvPosition;
        let _e41 = mvPosition;
        let _e45 = viewMatrix[2];
        let _e47 = bx;
        let _e48 = bendAt(_e47);
        let _e50 = (_e41.xyz - (_e45.xyz * _e48));
        mvPosition.x = _e50.x;
        mvPosition.y = _e50.y;
        mvPosition.z = _e50.z;
    }
    let _e58 = projectionMatrix;
    let _e59 = mvPosition;
    gl_Position = (_e58 * _e59);
    let _e61 = transformed;
    worldPosition = vec4<f32>(_e61.x, _e61.y, _e61.z, 1f);
    let _e68 = modelMatrix;
    let _e69 = worldPosition;
    worldPosition = (_e68 * _e69);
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
    main_1();
    let _e150 = gl_Position;
    let _e152 = gl_Position;
    gl_Position.z = ((_e150.z + _e152.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) color: vec3<f32>) -> VertexOutput {
    position_1 = position;
    color_1 = color;
    main_2();
    let _e27 = vColor;
    let _e29 = gl_Position;
    return VertexOutput(_e27, _e29);
}
