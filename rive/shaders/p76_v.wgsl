struct UBO {
    u: array<vec4<f32>, 21>,
}

struct VertexOutput {
    @location(0) vMapUv: vec2<f32>,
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
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vMapUv: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e19 = x_1;
    return (sign(_e14) * log((abs(_e16) + sqrt(((_e18 * _e19) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e14 = p_1;
    let _e17 = p_1;
    return vec2<f32>(_e14.x, (1f - _e17.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    (*i) = trunc(_e15);
    let _e17 = x_3;
    let _e18 = (*i);
    return (_e17 - _e18);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e19 = c_1;
    let _e32 = c_1;
    let _e35 = mix((_e14.xyz / vec3(12.92f)), pow(((_e19.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e32.xyz));
    let _e36 = c_1;
    return vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w);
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

    let _e15 = mapTransform;
    let _e16 = uv_1;
    vMapUv = (_e15 * vec3<f32>(_e16.x, _e16.y, 1f)).xy;
    let _e24 = position_1;
    transformed = vec3<f32>(_e24);
    let _e27 = transformed;
    mvPosition = vec4<f32>(_e27.x, _e27.y, _e27.z, 1f);
    let _e34 = modelMatrix;
    let _e35 = mvPosition;
    bx = (_e34 * _e35).x;
    let _e39 = modelViewMatrix;
    let _e40 = mvPosition;
    mvPosition = (_e39 * _e40);
    let _e42 = uBend;
    if (_e42.y > 0f) {
        let _e46 = mvPosition;
        let _e48 = mvPosition;
        let _e52 = viewMatrix[2];
        let _e54 = bx;
        let _e55 = bendAt(_e54);
        let _e57 = (_e48.xyz - (_e52.xyz * _e55));
        mvPosition.x = _e57.x;
        mvPosition.y = _e57.y;
        mvPosition.z = _e57.z;
    }
    let _e65 = projectionMatrix;
    let _e66 = mvPosition;
    gl_Position = (_e65 * _e66);
    let _e68 = transformed;
    worldPosition = vec4<f32>(_e68.x, _e68.y, _e68.z, 1f);
    let _e75 = modelMatrix;
    let _e76 = worldPosition;
    worldPosition = (_e75 * _e76);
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
    let _e154 = global.u[17];
    let _e155 = _e154.xyz;
    let _e158 = global.u[18];
    let _e159 = _e158.xyz;
    let _e162 = global.u[19];
    let _e163 = _e162.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e155.x, _e155.y, _e155.z), vec3<f32>(_e159.x, _e159.y, _e159.z), vec3<f32>(_e163.x, _e163.y, _e163.z));
    main_1();
    let _e178 = gl_Position;
    let _e180 = gl_Position;
    gl_Position.z = ((_e178.z + _e180.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e33 = vMapUv;
    let _e35 = gl_Position;
    return VertexOutput(_e33, _e35);
}
