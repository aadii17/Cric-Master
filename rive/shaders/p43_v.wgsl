struct UBO {
    u: array<vec4<f32>, 14>,
}

struct VertexOutput {
    @location(0) vC: vec3<f32>,
    @location(1) vN: vec3<f32>,
    @location(2) vW: vec3<f32>,
    @location(3) vF: vec3<f32>,
    @location(4) vU: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> uShadeP: vec4<f32>;
@group(1) @binding(0)
var T_stone: texture_2d<f32>;
@group(1) @binding(1)
var S_stone: sampler;
@group(1) @binding(2)
var T_sheet: texture_2d<f32>;
@group(1) @binding(3)
var S_sheet: sampler;
@group(1) @binding(4)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(5)
var S_uShadeMap: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> col_1: vec3<f32>;
var<private> fx_1: vec3<f32>;
var<private> vC: vec3<f32>;
var<private> vN: vec3<f32>;
var<private> vW: vec3<f32>;
var<private> vF: vec3<f32>;
var<private> vU: vec2<f32>;
var<private> vQ: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e21 = x_1;
    return (sign(_e16) * log((abs(_e18) + sqrt(((_e20 * _e21) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e16 = p_1;
    let _e19 = p_1;
    return vec2<f32>(_e16.x, (1f - _e19.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e17 = x_3;
    (*i) = trunc(_e17);
    let _e19 = x_3;
    let _e20 = (*i);
    return (_e19 - _e20);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e16 = c_1;
    let _e21 = c_1;
    let _e34 = c_1;
    let _e37 = mix((_e16.xyz / vec3(12.92f)), pow(((_e21.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e34.xyz));
    let _e38 = c_1;
    return vec4<f32>(_e37.x, _e37.y, _e37.z, _e38.w);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e27 = x_5;
    let _e28 = uBend;
    u = ((_e27 - _e28.x) - 4f);
    let _e34 = uBend;
    let _e38 = u;
    let _e39 = u;
    let _e40 = u;
    return ((_e34.y * 0.0535f) * (_e38 + sqrt(((_e39 * _e40) + 16f))));
}

fn main_1() {
    var w: vec4<f32>;

    let _e25 = col_1;
    vC = _e25;
    let _e26 = fx_1;
    vF = _e26;
    let _e27 = uv_1;
    vU = _e27;
    let _e28 = normal_1;
    vN = _e28;
    let _e29 = modelMatrix;
    let _e30 = position_1;
    w = (_e29 * vec4<f32>(_e30.x, _e30.y, _e30.z, 1f));
    let _e38 = w;
    vW = _e38.xyz;
    let _e40 = w;
    let _e42 = uBend;
    vQ = (_e40.x - _e42.x);
    let _e46 = w;
    let _e48 = w;
    let _e50 = bendAt(_e48.x);
    w.z = (_e46.z - _e50);
    let _e53 = projectionMatrix;
    let _e54 = viewMatrix;
    let _e56 = w;
    gl_Position = ((_e53 * _e54) * _e56);
    return;
}

fn main_2() {
    let _e28 = global.u[0];
    let _e31 = global.u[1];
    let _e34 = global.u[2];
    let _e37 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w), vec4<f32>(_e34.x, _e34.y, _e34.z, _e34.w), vec4<f32>(_e37.x, _e37.y, _e37.z, _e37.w));
    let _e61 = global.u[4];
    let _e64 = global.u[5];
    let _e67 = global.u[6];
    let _e70 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w), vec4<f32>(_e67.x, _e67.y, _e67.z, _e67.w), vec4<f32>(_e70.x, _e70.y, _e70.z, _e70.w));
    let _e94 = global.u[8];
    let _e97 = global.u[9];
    let _e100 = global.u[10];
    let _e103 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w), vec4<f32>(_e100.x, _e100.y, _e100.z, _e100.w), vec4<f32>(_e103.x, _e103.y, _e103.z, _e103.w));
    let _e127 = global.u[12];
    uBend = _e127.xy;
    main_1();
    let _e130 = gl_Position;
    let _e132 = gl_Position;
    gl_Position.z = ((_e130.z + _e132.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>, @location(3) col: vec3<f32>, @location(4) fx: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    col_1 = col;
    fx_1 = fx;
    main_2();
    let _e59 = vC;
    let _e61 = vN;
    let _e63 = vW;
    let _e65 = vF;
    let _e67 = vU;
    let _e69 = gl_Position;
    return VertexOutput(_e59, _e61, _e63, _e65, _e67, _e69);
}
