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
var<private> im0_1: vec4<f32>;
var<private> im1_1: vec4<f32>;
var<private> im2_1: vec4<f32>;
var<private> im3_1: vec4<f32>;
var<private> instanceColor_1: vec3<f32>;
var<private> position_1: vec3<f32>;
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
    let _e18 = x_5;
    let _e19 = uBend;
    u = ((_e18 - _e19.x) - 4f);
    let _e25 = uBend;
    let _e29 = u;
    let _e30 = u;
    let _e31 = u;
    return ((_e25.y * 0.0535f) * (_e29 + sqrt(((_e30 * _e31) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    vColor = vec3(1f);
    let _e18 = vColor;
    let _e20 = vColor;
    let _e22 = instanceColor_1;
    let _e24 = (_e20.xyz * _e22.xyz);
    vColor.x = _e24.x;
    vColor.y = _e24.y;
    vColor.z = _e24.z;
    let _e31 = position_1;
    transformed = vec3<f32>(_e31);
    let _e34 = transformed;
    mvPosition = vec4<f32>(_e34.x, _e34.y, _e34.z, 1f);
    let _e41 = im0_1;
    let _e42 = im1_1;
    let _e43 = im2_1;
    let _e44 = im3_1;
    let _e66 = mvPosition;
    mvPosition = (mat4x4<f32>(vec4<f32>(_e41.x, _e41.y, _e41.z, _e41.w), vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e43.x, _e43.y, _e43.z, _e43.w), vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w)) * _e66);
    let _e68 = modelMatrix;
    let _e69 = mvPosition;
    bx = (_e68 * _e69).x;
    let _e73 = modelViewMatrix;
    let _e74 = mvPosition;
    mvPosition = (_e73 * _e74);
    let _e76 = uBend;
    if (_e76.y > 0f) {
        let _e80 = mvPosition;
        let _e82 = mvPosition;
        let _e86 = viewMatrix[2];
        let _e88 = bx;
        let _e89 = bendAt(_e88);
        let _e91 = (_e82.xyz - (_e86.xyz * _e89));
        mvPosition.x = _e91.x;
        mvPosition.y = _e91.y;
        mvPosition.z = _e91.z;
    }
    let _e99 = projectionMatrix;
    let _e100 = mvPosition;
    gl_Position = (_e99 * _e100);
    let _e102 = transformed;
    worldPosition = vec4<f32>(_e102.x, _e102.y, _e102.z, 1f);
    let _e109 = im0_1;
    let _e110 = im1_1;
    let _e111 = im2_1;
    let _e112 = im3_1;
    let _e134 = worldPosition;
    worldPosition = (mat4x4<f32>(vec4<f32>(_e109.x, _e109.y, _e109.z, _e109.w), vec4<f32>(_e110.x, _e110.y, _e110.z, _e110.w), vec4<f32>(_e111.x, _e111.y, _e111.z, _e111.w), vec4<f32>(_e112.x, _e112.y, _e112.z, _e112.w)) * _e134);
    let _e136 = modelMatrix;
    let _e137 = worldPosition;
    worldPosition = (_e136 * _e137);
    return;
}

fn main_2() {
    let _e19 = global.u[0];
    let _e22 = global.u[1];
    let _e25 = global.u[2];
    let _e28 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w));
    let _e52 = global.u[4];
    let _e55 = global.u[5];
    let _e58 = global.u[6];
    let _e61 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w));
    let _e85 = global.u[8];
    let _e88 = global.u[9];
    let _e91 = global.u[10];
    let _e94 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w));
    let _e118 = global.u[12];
    let _e121 = global.u[13];
    let _e124 = global.u[14];
    let _e127 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w));
    let _e151 = global.u[16];
    uBend = _e151.xy;
    main_1();
    let _e154 = gl_Position;
    let _e156 = gl_Position;
    gl_Position.z = ((_e154.z + _e156.w) * 0.5f);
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
    let _e43 = vColor;
    let _e45 = gl_Position;
    return VertexOutput(_e43, _e45);
}
