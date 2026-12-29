struct UBO {
    u: array<vec4<f32>, 10>,
}

struct VertexOutput {
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> c: vec3<f32>;
var<private> position_1: vec3<f32>;
var<private> o_1: vec4<f32>;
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
    var a: f32;
    var f: f32;
    var p_2: vec3<f32>;
    var s: f32;
    var k: f32;
    var w: vec3<f32>;

    let _e8 = o_1;
    let _e10 = t;
    let _e12 = o_1;
    a = (_e8.x + (_e10 * (3.2f / _e12.y)));
    let _e18 = t;
    let _e21 = o_1;
    let _e27 = t;
    let _e30 = o_1;
    f = (sin(((_e18 * 7f) + _e21.w)) * step(-0.2f, sin(((_e27 * 0.7f) + _e30.w))));
    let _e37 = position_1;
    p_2 = (_e37 * 1.1f);
    let _e42 = p_2;
    let _e44 = position_1;
    let _e48 = f;
    p_2.y = (_e42.y + (abs(_e44.x) * (0.25f + (_e48 * 0.6f))));
    let _e54 = a;
    s = sin(_e54);
    let _e57 = a;
    k = cos(_e57);
    let _e60 = p_2;
    let _e62 = k;
    let _e64 = p_2;
    let _e66 = s;
    let _e69 = p_2;
    let _e71 = p_2;
    let _e73 = s;
    let _e75 = p_2;
    let _e77 = k;
    w = vec3<f32>(((_e60.x * _e62) - (_e64.z * _e66)), _e69.y, ((_e71.x * _e73) + (_e75.z * _e77)));
    let _e82 = w;
    let _e83 = k;
    let _e84 = o_1;
    let _e91 = o_1;
    let _e93 = t;
    let _e96 = o_1;
    let _e103 = s;
    let _e104 = o_1;
    w = (_e82 + vec3<f32>((((_e83 * _e84.y) * 1.5f) - 20f), (_e91.z + (sin(((_e93 * 0.4f) + _e96.w)) * 2f)), (_e103 * _e104.y)));
    let _e110 = projectionMatrix;
    let _e111 = viewMatrix;
    let _e113 = w;
    gl_Position = ((_e110 * _e111) * vec4<f32>(_e113.x, _e113.y, _e113.z, 1f));
    return;
}

fn main_2() {
    let _e11 = global.u[0];
    let _e14 = global.u[1];
    let _e17 = global.u[2];
    let _e20 = global.u[3];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e11.x, _e11.y, _e11.z, _e11.w), vec4<f32>(_e14.x, _e14.y, _e14.z, _e14.w), vec4<f32>(_e17.x, _e17.y, _e17.z, _e17.w), vec4<f32>(_e20.x, _e20.y, _e20.z, _e20.w));
    let _e44 = global.u[4];
    let _e47 = global.u[5];
    let _e50 = global.u[6];
    let _e53 = global.u[7];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w));
    let _e77 = global.u[8];
    t = _e77.x;
    main_1();
    let _e80 = gl_Position;
    let _e82 = gl_Position;
    gl_Position.z = ((_e80.z + _e82.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) o: vec4<f32>) -> VertexOutput {
    position_1 = position;
    o_1 = o;
    main_2();
    let _e19 = gl_Position;
    return VertexOutput(_e19);
}
