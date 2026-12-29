struct UBO {
    u: array<vec4<f32>, 13>,
}

struct VertexOutput {
    @location(0) u: vec2<f32>,
    @location(1) b: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> uDusk: f32;
var<private> position_1: vec3<f32>;
var<private> q_1: vec2<f32>;
var<private> a_1: vec2<f32>;
var<private> u_1: vec2<f32>;
var<private> b: vec2<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e14 = x_1;
    return (sign(_e9) * log((abs(_e11) + sqrt(((_e13 * _e14) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e9 = p_1;
    let _e12 = p_1;
    return vec2<f32>(_e9.x, (1f - _e12.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e10 = x_3;
    (*i) = trunc(_e10);
    let _e12 = x_3;
    let _e13 = (*i);
    return (_e12 - _e13);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e14 = x_5;
    let _e15 = uBend;
    u = ((_e14 - _e15.x) - 4f);
    let _e21 = uBend;
    let _e25 = u;
    let _e26 = u;
    let _e27 = u;
    return ((_e21.y * 0.0535f) * (_e25 + sqrt(((_e26 * _e27) + 16f))));
}

fn main_1() {
    var w: vec4<f32>;
    var v: vec4<f32>;

    let _e12 = q_1;
    u_1 = (normalize(_e12) * 1.41421f);
    let _e16 = a_1;
    b = _e16;
    let _e17 = modelMatrix;
    let _e18 = position_1;
    w = (_e17 * vec4<f32>(_e18.x, _e18.y, _e18.z, 1f));
    let _e27 = b;
    let _e31 = w;
    let _e33 = uBend;
    b.x = (_e27.x * smoothstep(47f, 44f, (_e31.x - _e33.x)));
    let _e39 = w;
    let _e41 = w;
    let _e43 = bendAt(_e41.x);
    w.z = (_e39.z - _e43);
    let _e45 = viewMatrix;
    let _e46 = w;
    v = (_e45 * _e46);
    let _e49 = v;
    let _e51 = v;
    let _e53 = q_1;
    let _e54 = (_e51.xy + _e53);
    v.x = _e54.x;
    v.y = _e54.y;
    let _e60 = v;
    let _e62 = b;
    v.z = (_e60.z + _e62.y);
    let _e66 = projectionMatrix;
    let _e67 = v;
    gl_Position = (_e66 * _e67);
    return;
}

fn main_2() {
    let _e15 = global.u[0];
    let _e18 = global.u[1];
    let _e21 = global.u[2];
    let _e24 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w));
    let _e48 = global.u[4];
    let _e51 = global.u[5];
    let _e54 = global.u[6];
    let _e57 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w));
    let _e81 = global.u[8];
    let _e84 = global.u[9];
    let _e87 = global.u[10];
    let _e90 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e81.x, _e81.y, _e81.z, _e81.w), vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w), vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w));
    let _e114 = global.u[12];
    uBend = _e114.xy;
    main_1();
    let _e117 = gl_Position;
    let _e119 = gl_Position;
    gl_Position.z = ((_e117.z + _e119.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) q: vec2<f32>, @location(2) a: vec2<f32>) -> VertexOutput {
    position_1 = position;
    q_1 = q;
    a_1 = a;
    main_2();
    let _e29 = u_1;
    let _e31 = b;
    let _e33 = gl_Position;
    return VertexOutput(_e29, _e31, _e33);
}
