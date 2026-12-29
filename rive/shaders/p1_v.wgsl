struct VertexOutput {
    @location(0) vq: vec3<f32>,
    @location(1) vc: vec3<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

var<private> position_1: vec3<f32>;
var<private> q_1: vec3<f32>;
var<private> c_1: vec3<f32>;
var<private> vq: vec3<f32>;
var<private> vc: vec3<f32>;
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
    let _e5 = q_1;
    vq = _e5;
    let _e6 = c_1;
    vc = _e6;
    let _e8 = position_1;
    let _e9 = _e8.xy;
    gl_Position = vec4<f32>(_e9.x, _e9.y, 0f, 1f);
    return;
}

fn main_2() {
    main_1();
    let _e7 = gl_Position;
    let _e9 = gl_Position;
    gl_Position.z = ((_e7.z + _e9.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec3<f32>, @location(2) c: vec3<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    c_1 = c;
    main_2();
    let _e17 = vq;
    let _e19 = vc;
    let _e21 = gl_Position;
    return VertexOutput(_e17, _e19, _e21);
}
