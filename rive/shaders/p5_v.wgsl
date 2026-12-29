struct UBO {
    u: array<vec4<f32>, 20>,
}

struct VertexOutput {
    @location(0) vFogDepth: f32,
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
var<private> fogColor: vec3<f32>;
var<private> fogNear: f32;
var<private> fogFar: f32;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> vFogDepth: f32;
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
    var iq: vec4<f32>;
    var ppm: f32;
    var iw: f32;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var ib: vec4<f32>;
    var worldPosition: vec4<f32>;

    let _e15 = position_1;
    transformed = vec3<f32>(_e15);
    let _e18 = modelViewMatrix;
    let _e19 = transformed;
    iq = (_e18 * vec4<f32>(_e19.x, _e19.y, _e19.z, 1f));
    let _e31 = projectionMatrix[1][1];
    let _e34 = iq;
    ppm = ((_e31 * 441f) / max(-(_e34.z), 0.1f));
    let _e45 = ppm;
    let _e48 = ppm;
    iw = (mix(0.95f, 1.35f, smoothstep(16f, 150f, _e45)) / _e48);
    let _e51 = transformed;
    let _e52 = normal_1;
    let _e54 = iw;
    let _e58 = modelViewMatrix[0];
    transformed = (_e51 + ((normalize(_e52) * _e54) / vec3(length(_e58.xyz))));
    let _e64 = transformed;
    mvPosition = vec4<f32>(_e64.x, _e64.y, _e64.z, 1f);
    let _e71 = modelMatrix;
    let _e72 = mvPosition;
    bx = (_e71 * _e72).x;
    let _e76 = modelViewMatrix;
    let _e77 = mvPosition;
    mvPosition = (_e76 * _e77);
    let _e79 = uBend;
    if (_e79.y > 0f) {
        let _e83 = mvPosition;
        let _e85 = mvPosition;
        let _e89 = viewMatrix[2];
        let _e91 = bx;
        let _e92 = bendAt(_e91);
        let _e94 = (_e85.xyz - (_e89.xyz * _e92));
        mvPosition.x = _e94.x;
        mvPosition.y = _e94.y;
        mvPosition.z = _e94.z;
    }
    let _e102 = projectionMatrix;
    let _e103 = mvPosition;
    gl_Position = (_e102 * _e103);
    let _e105 = projectionMatrix;
    let _e106 = mvPosition;
    let _e107 = _e106.xy;
    let _e108 = mvPosition;
    let _e110 = iw;
    ib = (_e105 * vec4<f32>(_e107.x, _e107.y, (_e108.z - (_e110 * 1.15f)), 1f));
    let _e121 = ib;
    let _e123 = ib;
    let _e126 = gl_Position;
    gl_Position.z = ((_e121.z / _e123.w) * _e126.w);
    let _e129 = transformed;
    worldPosition = vec4<f32>(_e129.x, _e129.y, _e129.z, 1f);
    let _e136 = modelMatrix;
    let _e137 = worldPosition;
    worldPosition = (_e136 * _e137);
    let _e139 = mvPosition;
    vFogDepth = -(_e139.z);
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
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    main_2();
    let _e33 = vFogDepth;
    let _e35 = gl_Position;
    return VertexOutput(_e33, _e35);
}
