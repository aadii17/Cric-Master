struct UBO {
    u: array<vec4<f32>, 20>,
}

struct VertexOutput {
    @location(0) vColor: vec3<f32>,
    @location(1) vFogDepth: f32,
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
var<private> im0_1: vec4<f32>;
var<private> im1_1: vec4<f32>;
var<private> im2_1: vec4<f32>;
var<private> im3_1: vec4<f32>;
var<private> instanceColor_1: vec3<f32>;
var<private> position_1: vec3<f32>;
var<private> vColor: vec3<f32>;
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
    let _e22 = x_5;
    let _e23 = uBend;
    u = ((_e22 - _e23.x) - 4f);
    let _e29 = uBend;
    let _e33 = u;
    let _e34 = u;
    let _e35 = u;
    return ((_e29.y * 0.0535f) * (_e33 + sqrt(((_e34 * _e35) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    vColor = vec3(1f);
    let _e22 = vColor;
    let _e24 = vColor;
    let _e26 = instanceColor_1;
    let _e28 = (_e24.xyz * _e26.xyz);
    vColor.x = _e28.x;
    vColor.y = _e28.y;
    vColor.z = _e28.z;
    let _e35 = position_1;
    transformed = vec3<f32>(_e35);
    let _e38 = transformed;
    mvPosition = vec4<f32>(_e38.x, _e38.y, _e38.z, 1f);
    let _e45 = im0_1;
    let _e46 = im1_1;
    let _e47 = im2_1;
    let _e48 = im3_1;
    let _e70 = mvPosition;
    mvPosition = (mat4x4<f32>(vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w)) * _e70);
    let _e72 = modelMatrix;
    let _e73 = mvPosition;
    bx = (_e72 * _e73).x;
    let _e77 = modelViewMatrix;
    let _e78 = mvPosition;
    mvPosition = (_e77 * _e78);
    let _e80 = uBend;
    if (_e80.y > 0f) {
        let _e84 = mvPosition;
        let _e86 = mvPosition;
        let _e90 = viewMatrix[2];
        let _e92 = bx;
        let _e93 = bendAt(_e92);
        let _e95 = (_e86.xyz - (_e90.xyz * _e93));
        mvPosition.x = _e95.x;
        mvPosition.y = _e95.y;
        mvPosition.z = _e95.z;
    }
    let _e103 = projectionMatrix;
    let _e104 = mvPosition;
    gl_Position = (_e103 * _e104);
    let _e106 = transformed;
    worldPosition = vec4<f32>(_e106.x, _e106.y, _e106.z, 1f);
    let _e113 = im0_1;
    let _e114 = im1_1;
    let _e115 = im2_1;
    let _e116 = im3_1;
    let _e138 = worldPosition;
    worldPosition = (mat4x4<f32>(vec4<f32>(_e113.x, _e113.y, _e113.z, _e113.w), vec4<f32>(_e114.x, _e114.y, _e114.z, _e114.w), vec4<f32>(_e115.x, _e115.y, _e115.z, _e115.w), vec4<f32>(_e116.x, _e116.y, _e116.z, _e116.w)) * _e138);
    let _e140 = modelMatrix;
    let _e141 = worldPosition;
    worldPosition = (_e140 * _e141);
    let _e143 = mvPosition;
    vFogDepth = -(_e143.z);
    return;
}

fn main_2() {
    let _e23 = global.u[0];
    let _e26 = global.u[1];
    let _e29 = global.u[2];
    let _e32 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e23.x, _e23.y, _e23.z, _e23.w), vec4<f32>(_e26.x, _e26.y, _e26.z, _e26.w), vec4<f32>(_e29.x, _e29.y, _e29.z, _e29.w), vec4<f32>(_e32.x, _e32.y, _e32.z, _e32.w));
    let _e56 = global.u[4];
    let _e59 = global.u[5];
    let _e62 = global.u[6];
    let _e65 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w), vec4<f32>(_e62.x, _e62.y, _e62.z, _e62.w), vec4<f32>(_e65.x, _e65.y, _e65.z, _e65.w));
    let _e89 = global.u[8];
    let _e92 = global.u[9];
    let _e95 = global.u[10];
    let _e98 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e89.x, _e89.y, _e89.z, _e89.w), vec4<f32>(_e92.x, _e92.y, _e92.z, _e92.w), vec4<f32>(_e95.x, _e95.y, _e95.z, _e95.w), vec4<f32>(_e98.x, _e98.y, _e98.z, _e98.w));
    let _e122 = global.u[12];
    let _e125 = global.u[13];
    let _e128 = global.u[14];
    let _e131 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e122.x, _e122.y, _e122.z, _e122.w), vec4<f32>(_e125.x, _e125.y, _e125.z, _e125.w), vec4<f32>(_e128.x, _e128.y, _e128.z, _e128.w), vec4<f32>(_e131.x, _e131.y, _e131.z, _e131.w));
    let _e155 = global.u[16];
    uBend = _e155.xy;
    main_1();
    let _e158 = gl_Position;
    let _e160 = gl_Position;
    gl_Position.z = ((_e158.z + _e160.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) im0_: vec4<f32>, @location(1) im1_: vec4<f32>, @location(2) im2_: vec4<f32>, @location(3) im3_: vec4<f32>, @location(4) instanceColor: vec3<f32>, @location(5) position: vec3<f32>) -> VertexOutput {
    im0_1 = im0_;
    im1_1 = im1_;
    im2_1 = im2_;
    im3_1 = im3_;
    instanceColor_1 = instanceColor;
    position_1 = position;
    main_2();
    let _e51 = vColor;
    let _e53 = vFogDepth;
    let _e55 = gl_Position;
    return VertexOutput(_e51, _e53, _e55);
}
