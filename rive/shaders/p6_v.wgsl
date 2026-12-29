struct UBO {
    u: array<vec4<f32>, 195>,
}

struct VertexOutput {
    @location(0) vFogDepth: f32,
    @builtin(position) gl_Position: vec4<f32>,
}

const BONE: i32 = 24i;

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uBend: vec2<f32>;
var<private> bindMatrixInverse: mat4x4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> fogColor: vec3<f32>;
var<private> fogNear: f32;
var<private> fogFar: f32;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> skinIndex_i_1: vec4<u32>;
var<private> vFogDepth: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e21 = x_1;
    let _e22 = x_1;
    return (sign(_e17) * log((abs(_e19) + sqrt(((_e21 * _e22) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e17 = p_1;
    let _e20 = p_1;
    return vec2<f32>(_e17.x, (1f - _e20.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e18 = x_3;
    (*i) = trunc(_e18);
    let _e20 = x_3;
    let _e21 = (*i);
    return (_e20 - _e21);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e21 = x_5;
    let _e22 = uBend;
    u = ((_e21 - _e22.x) - 4f);
    let _e28 = uBend;
    let _e32 = u;
    let _e33 = u;
    let _e34 = u;
    return ((_e28.y * 0.0535f) * (_e32 + sqrt(((_e33 * _e34) + 16f))));
}

fn getBoneMatrix(i_1: f32) -> mat4x4<f32> {
    var i_2: f32;
    var b: i32;

    i_2 = i_1;
    let _e22 = i_2;
    b = (BONE + (4i * i32(_e22)));
    let _e27 = b;
    let _e29 = global.u[_e27];
    let _e30 = b;
    let _e34 = global.u[(_e30 + 1i)];
    let _e35 = b;
    let _e39 = global.u[(_e35 + 2i)];
    let _e40 = b;
    let _e44 = global.u[(_e40 + 3i)];
    return mat4x4<f32>(vec4<f32>(_e29.x, _e29.y, _e29.z, _e29.w), vec4<f32>(_e34.x, _e34.y, _e34.z, _e34.w), vec4<f32>(_e39.x, _e39.y, _e39.z, _e39.w), vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w));
}

fn main_1() {
    var objectNormal: vec3<f32>;
    var js: f32;
    var joint: mat4x4<f32>;
    var transformedNormal: vec3<f32>;
    var transformed: vec3<f32>;
    var iq: vec4<f32>;
    var ppm: f32;
    var iw: f32;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var ib: vec4<f32>;
    var worldPosition: vec4<f32>;

    let _e19 = normal_1;
    objectNormal = vec3<f32>(_e19);
    let _e22 = skinIndex_i_1;
    js = (vec4<f32>(_e22).z / 255f);
    let _e28 = bindMatrixInverse;
    let _e29 = skinIndex_i_1;
    let _e32 = getBoneMatrix(vec4<f32>(_e29).x);
    let _e33 = js;
    let _e35 = skinIndex_i_1;
    let _e38 = getBoneMatrix(vec4<f32>(_e35).y);
    let _e40 = js;
    joint = (_e28 * ((_e32 * _e33) + (_e38 * (1f - _e40))));
    let _e46 = joint;
    let _e47 = objectNormal;
    objectNormal = (_e46 * vec4<f32>(_e47.x, _e47.y, _e47.z, 0f)).xyz;
    let _e55 = objectNormal;
    transformedNormal = _e55;
    let _e57 = normalMatrix;
    let _e58 = transformedNormal;
    transformedNormal = (_e57 * _e58);
    let _e60 = transformedNormal;
    transformedNormal = -(_e60);
    let _e62 = position_1;
    transformed = vec3<f32>(_e62);
    let _e65 = joint;
    let _e66 = transformed;
    transformed = (_e65 * vec4<f32>(_e66.x, _e66.y, _e66.z, 1f)).xyz;
    let _e74 = modelViewMatrix;
    let _e75 = transformed;
    iq = (_e74 * vec4<f32>(_e75.x, _e75.y, _e75.z, 1f));
    let _e87 = projectionMatrix[1][1];
    let _e90 = iq;
    ppm = ((_e87 * 441f) / max(-(_e90.z), 0.1f));
    let _e101 = ppm;
    let _e104 = ppm;
    iw = (mix(1.05f, 1.95f, smoothstep(16f, 150f, _e101)) / _e104);
    let _e107 = transformed;
    let _e108 = objectNormal;
    let _e110 = iw;
    let _e114 = modelViewMatrix[0];
    transformed = (_e107 + ((normalize(_e108) * _e110) / vec3(length(_e114.xyz))));
    let _e120 = transformed;
    mvPosition = vec4<f32>(_e120.x, _e120.y, _e120.z, 1f);
    let _e127 = modelMatrix;
    let _e128 = mvPosition;
    bx = (_e127 * _e128).x;
    let _e132 = modelViewMatrix;
    let _e133 = mvPosition;
    mvPosition = (_e132 * _e133);
    let _e135 = uBend;
    if (_e135.y > 0f) {
        let _e139 = mvPosition;
        let _e141 = mvPosition;
        let _e145 = viewMatrix[2];
        let _e147 = bx;
        let _e148 = bendAt(_e147);
        let _e150 = (_e141.xyz - (_e145.xyz * _e148));
        mvPosition.x = _e150.x;
        mvPosition.y = _e150.y;
        mvPosition.z = _e150.z;
    }
    let _e158 = projectionMatrix;
    let _e159 = mvPosition;
    gl_Position = (_e158 * _e159);
    let _e161 = projectionMatrix;
    let _e162 = mvPosition;
    let _e163 = _e162.xy;
    let _e164 = mvPosition;
    let _e166 = iw;
    ib = (_e161 * vec4<f32>(_e163.x, _e163.y, (_e164.z - (_e166 * 1.15f)), 1f));
    let _e177 = ib;
    let _e179 = ib;
    let _e182 = gl_Position;
    gl_Position.z = ((_e177.z / _e179.w) * _e182.w);
    let _e185 = transformed;
    worldPosition = vec4<f32>(_e185.x, _e185.y, _e185.z, 1f);
    let _e192 = modelMatrix;
    let _e193 = worldPosition;
    worldPosition = (_e192 * _e193);
    let _e195 = mvPosition;
    vFogDepth = -(_e195.z);
    return;
}

fn main_2() {
    let _e22 = global.u[0];
    let _e25 = global.u[1];
    let _e28 = global.u[2];
    let _e31 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w));
    let _e55 = global.u[4];
    let _e58 = global.u[5];
    let _e61 = global.u[6];
    let _e64 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w));
    let _e88 = global.u[8];
    let _e91 = global.u[9];
    let _e94 = global.u[10];
    let _e97 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w));
    let _e121 = global.u[12];
    let _e124 = global.u[13];
    let _e127 = global.u[14];
    let _e130 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w), vec4<f32>(_e130.x, _e130.y, _e130.z, _e130.w));
    let _e154 = global.u[16];
    let _e155 = _e154.xyz;
    let _e158 = global.u[17];
    let _e159 = _e158.xyz;
    let _e162 = global.u[18];
    let _e163 = _e162.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e155.x, _e155.y, _e155.z), vec3<f32>(_e159.x, _e159.y, _e159.z), vec3<f32>(_e163.x, _e163.y, _e163.z));
    let _e179 = global.u[19];
    uBend = _e179.xy;
    let _e183 = global.u[20];
    let _e186 = global.u[21];
    let _e189 = global.u[22];
    let _e192 = global.u[23];
    bindMatrixInverse = mat4x4<f32>(vec4<f32>(_e183.x, _e183.y, _e183.z, _e183.w), vec4<f32>(_e186.x, _e186.y, _e186.z, _e186.w), vec4<f32>(_e189.x, _e189.y, _e189.z, _e189.w), vec4<f32>(_e192.x, _e192.y, _e192.z, _e192.w));
    main_1();
    let _e215 = gl_Position;
    let _e217 = gl_Position;
    gl_Position.z = ((_e215.z + _e217.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) skinIndex_i: vec4<u32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    skinIndex_i_1 = skinIndex_i;
    main_2();
    let _e43 = vFogDepth;
    let _e45 = gl_Position;
    return VertexOutput(_e43, _e45);
}
