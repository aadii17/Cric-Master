struct UBO {
    u: array<vec4<f32>, 22>,
}

struct VertexOutput {
    @location(0) vMapUv: vec2<f32>,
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
var<private> mapTransform: mat3x3<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> alphaTest: f32;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> im0_1: vec4<f32>;
var<private> im1_1: vec4<f32>;
var<private> im2_1: vec4<f32>;
var<private> im3_1: vec4<f32>;
var<private> instanceColor_1: vec3<f32>;
var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vColor: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e20 = x_1;
    return (sign(_e15) * log((abs(_e17) + sqrt(((_e19 * _e20) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e15 = p_1;
    let _e18 = p_1;
    return vec2<f32>(_e15.x, (1f - _e18.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e16 = x_3;
    (*i) = trunc(_e16);
    let _e18 = x_3;
    let _e19 = (*i);
    return (_e18 - _e19);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e20 = c_1;
    let _e33 = c_1;
    let _e36 = mix((_e15.xyz / vec3(12.92f)), pow(((_e20.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e33.xyz));
    let _e37 = c_1;
    return vec4<f32>(_e36.x, _e36.y, _e36.z, _e37.w);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e24 = x_5;
    let _e25 = uBend;
    u = ((_e24 - _e25.x) - 4f);
    let _e31 = uBend;
    let _e35 = u;
    let _e36 = u;
    let _e37 = u;
    return ((_e31.y * 0.0535f) * (_e35 + sqrt(((_e36 * _e37) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    let _e22 = mapTransform;
    let _e23 = uv_1;
    vMapUv = (_e22 * vec3<f32>(_e23.x, _e23.y, 1f)).xy;
    vColor = vec3(1f);
    let _e33 = vColor;
    let _e35 = vColor;
    let _e37 = instanceColor_1;
    let _e39 = (_e35.xyz * _e37.xyz);
    vColor.x = _e39.x;
    vColor.y = _e39.y;
    vColor.z = _e39.z;
    let _e46 = position_1;
    transformed = vec3<f32>(_e46);
    let _e49 = transformed;
    mvPosition = vec4<f32>(_e49.x, _e49.y, _e49.z, 1f);
    let _e56 = im0_1;
    let _e57 = im1_1;
    let _e58 = im2_1;
    let _e59 = im3_1;
    let _e81 = mvPosition;
    mvPosition = (mat4x4<f32>(vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w)) * _e81);
    let _e83 = modelMatrix;
    let _e84 = mvPosition;
    bx = (_e83 * _e84).x;
    let _e88 = modelViewMatrix;
    let _e89 = mvPosition;
    mvPosition = (_e88 * _e89);
    let _e91 = uBend;
    if (_e91.y > 0f) {
        let _e95 = mvPosition;
        let _e97 = mvPosition;
        let _e101 = viewMatrix[2];
        let _e103 = bx;
        let _e104 = bendAt(_e103);
        let _e106 = (_e97.xyz - (_e101.xyz * _e104));
        mvPosition.x = _e106.x;
        mvPosition.y = _e106.y;
        mvPosition.z = _e106.z;
    }
    let _e114 = projectionMatrix;
    let _e115 = mvPosition;
    gl_Position = (_e114 * _e115);
    let _e117 = transformed;
    worldPosition = vec4<f32>(_e117.x, _e117.y, _e117.z, 1f);
    let _e124 = im0_1;
    let _e125 = im1_1;
    let _e126 = im2_1;
    let _e127 = im3_1;
    let _e149 = worldPosition;
    worldPosition = (mat4x4<f32>(vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e125.x, _e125.y, _e125.z, _e125.w), vec4<f32>(_e126.x, _e126.y, _e126.z, _e126.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w)) * _e149);
    let _e151 = modelMatrix;
    let _e152 = worldPosition;
    worldPosition = (_e151 * _e152);
    return;
}

fn main_2() {
    let _e25 = global.u[0];
    let _e28 = global.u[1];
    let _e31 = global.u[2];
    let _e34 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w), vec4<f32>(_e34.x, _e34.y, _e34.z, _e34.w));
    let _e58 = global.u[4];
    let _e61 = global.u[5];
    let _e64 = global.u[6];
    let _e67 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w), vec4<f32>(_e67.x, _e67.y, _e67.z, _e67.w));
    let _e91 = global.u[8];
    let _e94 = global.u[9];
    let _e97 = global.u[10];
    let _e100 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w), vec4<f32>(_e100.x, _e100.y, _e100.z, _e100.w));
    let _e124 = global.u[12];
    let _e127 = global.u[13];
    let _e130 = global.u[14];
    let _e133 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w), vec4<f32>(_e130.x, _e130.y, _e130.z, _e130.w), vec4<f32>(_e133.x, _e133.y, _e133.z, _e133.w));
    let _e157 = global.u[16];
    uBend = _e157.xy;
    let _e161 = global.u[17];
    let _e162 = _e161.xyz;
    let _e165 = global.u[18];
    let _e166 = _e165.xyz;
    let _e169 = global.u[19];
    let _e170 = _e169.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e162.x, _e162.y, _e162.z), vec3<f32>(_e166.x, _e166.y, _e166.z), vec3<f32>(_e170.x, _e170.y, _e170.z));
    main_1();
    let _e185 = gl_Position;
    let _e187 = gl_Position;
    gl_Position.z = ((_e185.z + _e187.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) im0_: vec4<f32>, @location(1) im1_: vec4<f32>, @location(2) im2_: vec4<f32>, @location(3) im3_: vec4<f32>, @location(4) instanceColor: vec3<f32>, @location(5) position: vec3<f32>, @location(6) uv: vec2<f32>) -> VertexOutput {
    im0_1 = im0_;
    im1_1 = im1_;
    im2_1 = im2_;
    im3_1 = im3_;
    instanceColor_1 = instanceColor;
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e57 = vMapUv;
    let _e59 = vColor;
    let _e61 = gl_Position;
    return VertexOutput(_e57, _e59, _e61);
}
