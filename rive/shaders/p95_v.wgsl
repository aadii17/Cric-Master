struct UBO {
    u: array<vec4<f32>, 1>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> sz: vec2<f32>;
var<private> k: f32;
@group(1) @binding(0)
var T_t: texture_2d<f32>;
@group(1) @binding(1)
var S_t: sampler;
var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> u: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e12 = x_1;
    let _e13 = x_1;
    return (sign(_e8) * log((abs(_e10) + sqrt(((_e12 * _e13) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e8 = p_1;
    let _e11 = p_1;
    return vec2<f32>(_e8.x, (1f - _e11.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    (*i) = trunc(_e9);
    let _e11 = x_3;
    let _e12 = (*i);
    return (_e11 - _e12);
}

fn main_1() {
    let _e9 = uv_1;
    u = _e9;
    let _e11 = position_1;
    let _e12 = _e11.xy;
    gl_Position = vec4<f32>(_e12.x, _e12.y, 0f, 1f);
    return;
}

fn main_2() {
    main_1();
    let _e11 = gl_Position;
    let _e13 = gl_Position;
    gl_Position.z = ((_e11.z + _e13.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e21 = u;
    let _e23 = gl_Position;
    return VertexOutput(_e21, _e23);
}
