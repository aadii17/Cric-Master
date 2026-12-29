struct UBO {
    u: array<vec4<f32>, 11>,
}

struct VertexOutput {
    @location(0) vt: vec2<f32>,
    @location(1) va: f32,
    @location(2) vn: vec3<f32>,
    @location(3) w: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> lit: vec3<f32>;
var<private> dim: vec3<f32>;
var<private> far: vec3<f32>;
var<private> side: f32;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> t_1: vec2<f32>;
var<private> a_1: f32;
var<private> vt: vec2<f32>;
var<private> va: f32;
var<private> vn: vec3<f32>;
var<private> w: vec3<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e15 = x_1;
    return (sign(_e10) * log((abs(_e12) + sqrt(((_e14 * _e15) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e10 = p_1;
    let _e13 = p_1;
    return vec2<f32>(_e10.x, (1f - _e13.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e11 = x_3;
    (*i) = trunc(_e11);
    let _e13 = x_3;
    let _e14 = (*i);
    return (_e13 - _e14);
}

fn main_1() {
    let _e16 = t_1;
    vt = _e16;
    let _e17 = a_1;
    va = _e17;
    let _e18 = normal_1;
    vn = _e18;
    let _e19 = position_1;
    w = _e19;
    let _e21 = projectionMatrix;
    let _e22 = modelViewMatrix;
    let _e24 = position_1;
    gl_Position = ((_e21 * _e22) * vec4<f32>(_e24.x, _e24.y, _e24.z, 1f));
    return;
}

fn main_2() {
    let _e19 = global.u[0];
    let _e22 = global.u[1];
    let _e25 = global.u[2];
    let _e28 = global.u[3];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e19.x, _e19.y, _e19.z, _e19.w), vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w));
    let _e52 = global.u[4];
    let _e55 = global.u[5];
    let _e58 = global.u[6];
    let _e61 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w));
    main_1();
    let _e84 = gl_Position;
    let _e86 = gl_Position;
    gl_Position.z = ((_e84.z + _e86.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) t: vec2<f32>, @location(3) a: f32) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    t_1 = t;
    a_1 = a;
    main_2();
    let _e39 = vt;
    let _e41 = va;
    let _e43 = vn;
    let _e45 = w;
    let _e47 = gl_Position;
    return VertexOutput(_e39, _e41, _e43, _e45, _e47);
}
