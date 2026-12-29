struct UBO {
    u: array<vec4<f32>, 3>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> px: vec2<f32>;
var<private> lv: f32;
var<private> n: f32;
var<private> focus: f32;
var<private> sl: f32;
var<private> fl_1: f32;
var<private> tm: f32;
var<private> asp: f32;
var<private> dof: f32;
var<private> fr: f32;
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

fn main_1() {
    let _e17 = uv_1;
    u = _e17;
    let _e19 = position_1;
    let _e20 = _e19.xy;
    gl_Position = vec4<f32>(_e20.x, _e20.y, 0f, 1f);
    return;
}

fn main_2() {
    main_1();
    let _e19 = gl_Position;
    let _e21 = gl_Position;
    gl_Position.z = ((_e19.z + _e21.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e37 = u;
    let _e39 = gl_Position;
    return VertexOutput(_e37, _e39);
}
