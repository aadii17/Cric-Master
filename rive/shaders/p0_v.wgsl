struct VertexOutput {
    @location(0) u: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

var<private> position_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> u: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e2 = x_1;
    let _e4 = x_1;
    let _e6 = x_1;
    let _e7 = x_1;
    return (sign(_e2) * log((abs(_e4) + sqrt(((_e6 * _e7) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e2 = p_1;
    let _e5 = p_1;
    return vec2<f32>(_e2.x, (1f - _e5.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e3 = x_3;
    (*i) = trunc(_e3);
    let _e5 = x_3;
    let _e6 = (*i);
    return (_e5 - _e6);
}

fn main_1() {
    let _e3 = uv_1;
    u = _e3;
    let _e5 = position_1;
    let _e6 = _e5.xy;
    gl_Position = vec4<f32>(_e6.x, _e6.y, 0f, 1f);
    return;
}

fn main_2() {
    main_1();
    let _e5 = gl_Position;
    let _e7 = gl_Position;
    gl_Position.z = ((_e5.z + _e7.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    uv_1 = uv;
    main_2();
    let _e11 = u;
    let _e13 = gl_Position;
    return VertexOutput(_e11, _e13);
}
