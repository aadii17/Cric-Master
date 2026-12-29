struct UBO {
    u: array<vec4<f32>, 10>,
}

struct VertexOutput {
    @location(0) a: f32,
    @location(1) pc: vec2<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> t: f32;
var<private> c: vec3<f32>;
var<private> k: f32;
var<private> position_1: vec3<f32>;
var<private> a: f32;
var<private> pc: vec2<f32>;
var<private> ps: f32;
var<private> gl_VertexIndex_1: u32;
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

fn main_1() {
    var w: vec3<f32>;
    var v: vec4<f32>;
    var d: f32;
    var local: f32;
    var local_1: f32;

    let _e11 = position_1;
    let _e12 = t;
    let _e15 = t;
    let _e18 = position_1;
    let _e24 = t;
    w = (_e11 + vec3<f32>((_e12 * 0.35f), (sin(((_e15 * 0.5f) + _e18.z)) * 0.4f), (_e24 * 0.12f)));
    let _e30 = w;
    let _e31 = c;
    let _e35 = ((_e30 - _e31) + vec3(8f));
    let _e37 = vec3(16f);
    let _e45 = c;
    w = (((_e35 - (floor((_e35 / _e37)) * _e37)) - vec3(8f)) + _e45);
    let _e48 = w;
    w.y = max(_e48.y, 0.15f);
    let _e52 = viewMatrix;
    let _e53 = w;
    v = (_e52 * vec4<f32>(_e53.x, _e53.y, _e53.z, 1f));
    let _e61 = v;
    d = -(_e61.z);
    let _e67 = d;
    let _e71 = d;
    let _e76 = t;
    let _e79 = position_1;
    a = ((smoothstep(1f, 3f, _e67) * smoothstep(9f, 6f, _e71)) * (0.35f + (0.65f * abs(sin(((_e76 * 0.9f) + (_e79.x * 3f)))))));
    let _e90 = gl_VertexIndex_1;
    let _e94 = gl_VertexIndex_1;
    let _e99 = gl_VertexIndex_1;
    if (((_e90 == 1u) || (_e94 == 2u)) || (_e99 == 4u)) {
        local = 1f;
    } else {
        local = 0f;
    }
    let _e107 = local;
    let _e108 = gl_VertexIndex_1;
    let _e112 = gl_VertexIndex_1;
    let _e117 = gl_VertexIndex_1;
    if (((_e108 == 2u) || (_e112 == 4u)) || (_e117 == 5u)) {
        local_1 = 1f;
    } else {
        local_1 = 0f;
    }
    let _e125 = local_1;
    pc = vec2<f32>(_e107, _e125);
    let _e129 = d;
    ps = min(7f, (26f / max(_e129, 0.5f)));
    let _e135 = projectionMatrix;
    let _e136 = v;
    gl_Position = (_e135 * _e136);
    let _e138 = gl_Position;
    let _e140 = gl_Position;
    let _e142 = pc;
    let _e152 = projectionMatrix[0][0];
    let _e157 = projectionMatrix[1][1];
    let _e162 = ps;
    let _e167 = gl_Position;
    let _e170 = (_e140.xy + ((((((_e142 * 2f) - vec2(1f)) * vec2<f32>((_e152 / _e157), 1f)) * _e162) / vec2(882f)) * _e167.w));
    gl_Position.x = _e170.x;
    gl_Position.y = _e170.y;
    return;
}

fn main_2() {
    let _e15 = global.u[0];
    let _e18 = global.u[1];
    let _e21 = global.u[2];
    let _e24 = global.u[3];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e15.x, _e15.y, _e15.z, _e15.w), vec4<f32>(_e18.x, _e18.y, _e18.z, _e18.w), vec4<f32>(_e21.x, _e21.y, _e21.z, _e21.w), vec4<f32>(_e24.x, _e24.y, _e24.z, _e24.w));
    let _e48 = global.u[4];
    let _e51 = global.u[5];
    let _e54 = global.u[6];
    let _e57 = global.u[7];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w));
    let _e81 = global.u[8];
    t = _e81.x;
    let _e85 = global.u[9];
    c = _e85.xyz;
    main_1();
    let _e88 = gl_Position;
    let _e90 = gl_Position;
    gl_Position.z = ((_e88.z + _e90.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @builtin(vertex_index) gl_VertexIndex: u32) -> VertexOutput {
    position_1 = position;
    gl_VertexIndex_1 = gl_VertexIndex;
    main_2();
    let _e25 = a;
    let _e27 = pc;
    let _e29 = gl_Position;
    return VertexOutput(_e25, _e27, _e29);
}
