struct UBO {
    u: array<vec4<f32>, 22>,
}

struct VertexOutput {
    @location(0) fN: vec3<f32>,
    @location(1) vMapUv: vec2<f32>,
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
var<private> uL: vec4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> fN: vec3<f32>;
var<private> vMapUv: vec2<f32>;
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
    let _e20 = x_5;
    let _e21 = uBend;
    u = ((_e20 - _e21.x) - 4f);
    let _e27 = uBend;
    let _e31 = u;
    let _e32 = u;
    let _e33 = u;
    return ((_e27.y * 0.0535f) * (_e31 + sqrt(((_e32 * _e33) + 16f))));
}

fn main_1() {
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;

    let _e18 = mapTransform;
    let _e19 = uv_1;
    vMapUv = (_e18 * vec3<f32>(_e19.x, _e19.y, 1f)).xy;
    let _e27 = position_1;
    transformed = vec3<f32>(_e27);
    let _e30 = modelMatrix;
    let _e40 = normal_1;
    fN = (mat3x3<f32>(_e30[0].xyz, _e30[1].xyz, _e30[2].xyz) * _e40);
    let _e42 = transformed;
    mvPosition = vec4<f32>(_e42.x, _e42.y, _e42.z, 1f);
    let _e49 = modelMatrix;
    let _e50 = mvPosition;
    bx = (_e49 * _e50).x;
    let _e54 = modelViewMatrix;
    let _e55 = mvPosition;
    mvPosition = (_e54 * _e55);
    let _e57 = uBend;
    if (_e57.y > 0f) {
        let _e61 = mvPosition;
        let _e63 = mvPosition;
        let _e67 = viewMatrix[2];
        let _e69 = bx;
        let _e70 = bendAt(_e69);
        let _e72 = (_e63.xyz - (_e67.xyz * _e70));
        mvPosition.x = _e72.x;
        mvPosition.y = _e72.y;
        mvPosition.z = _e72.z;
    }
    let _e80 = projectionMatrix;
    let _e81 = mvPosition;
    gl_Position = (_e80 * _e81);
    let _e83 = transformed;
    worldPosition = vec4<f32>(_e83.x, _e83.y, _e83.z, 1f);
    let _e90 = modelMatrix;
    let _e91 = worldPosition;
    worldPosition = (_e90 * _e91);
    return;
}

fn main_2() {
    let _e21 = global.u[0];
    let _e24 = global.u[1];
    let _e27 = global.u[2];
    let _e30 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w), vec4<f32>(_e27.x, _e27.y, _e27.z, _e27.w), vec4<f32>(_e30.x, _e30.y, _e30.z, _e30.w));
    let _e54 = global.u[4];
    let _e57 = global.u[5];
    let _e60 = global.u[6];
    let _e63 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w), vec4<f32>(_e63.x, _e63.y, _e63.z, _e63.w));
    let _e87 = global.u[8];
    let _e90 = global.u[9];
    let _e93 = global.u[10];
    let _e96 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w), vec4<f32>(_e93.x, _e93.y, _e93.z, _e93.w), vec4<f32>(_e96.x, _e96.y, _e96.z, _e96.w));
    let _e120 = global.u[12];
    let _e123 = global.u[13];
    let _e126 = global.u[14];
    let _e129 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e120.x, _e120.y, _e120.z, _e120.w), vec4<f32>(_e123.x, _e123.y, _e123.z, _e123.w), vec4<f32>(_e126.x, _e126.y, _e126.z, _e126.w), vec4<f32>(_e129.x, _e129.y, _e129.z, _e129.w));
    let _e153 = global.u[16];
    uBend = _e153.xy;
    let _e157 = global.u[17];
    let _e158 = _e157.xyz;
    let _e161 = global.u[18];
    let _e162 = _e161.xyz;
    let _e165 = global.u[19];
    let _e166 = _e165.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e158.x, _e158.y, _e158.z), vec3<f32>(_e162.x, _e162.y, _e162.z), vec3<f32>(_e166.x, _e166.y, _e166.z));
    main_1();
    let _e181 = gl_Position;
    let _e183 = gl_Position;
    gl_Position.z = ((_e181.z + _e183.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e41 = fN;
    let _e43 = vMapUv;
    let _e45 = gl_Position;
    return VertexOutput(_e41, _e43, _e45);
}
