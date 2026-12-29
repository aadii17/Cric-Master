struct UBO {
    u: array<vec4<f32>, 17>,
}

struct VertexOutput {
    @location(0) q: vec2<f32>,
    @location(1) o: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
var<private> uBend: vec2<f32>;
var<private> uLaneV: vec2<f32>;
var<private> n: f32;
var<private> fa: vec3<f32>;
var<private> fb: vec3<f32>;
var<private> position_1: vec3<f32>;
var<private> ofs_1: vec4<f32>;
var<private> q: vec2<f32>;
var<private> o: vec4<f32>;
var<private> li: f32;
var<private> part: f32;
var<private> yl: f32;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e19 = x_1;
    return (sign(_e14) * log((abs(_e16) + sqrt(((_e18 * _e19) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e14 = p_1;
    let _e17 = p_1;
    return vec2<f32>(_e14.x, (1f - _e17.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    (*i) = trunc(_e15);
    let _e17 = x_3;
    let _e18 = (*i);
    return (_e17 - _e18);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e21 = x_5;
    let _e22 = uBend;
    u = ((_e21 - _e22.x) - 4f);
    let _e28 = uBend;
    let _e32 = u;
    let _e33 = u;
    let _e34 = u;
    return ((_e28.y * 0.0535f) * (_e32 + sqrt(((_e33 * _e34) + 16f))));
}

fn main_1() {
    var ip: vec2<f32>;
    var w: vec3<f32>;
    var f: f32;
    var a: f32;
    var b: f32;
    var u_1: vec3<f32>;
    var v: vec3<f32>;
    var near: f32;

    let _e19 = ofs_1;
    o = _e19;
    let _e20 = position_1;
    q = _e20.xy;
    let _e22 = position_1;
    part = _e22.z;
    li = 1f;
    let _e25 = ofs_1;
    let _e29 = modelMatrix[3];
    let _e33 = modelMatrix[3];
    ip = (_e25.xy + vec2<f32>(_e29.x, _e33.z));
    yl = 0f;
    let _e40 = ofs_1;
    let _e42 = t;
    let _e45 = ofs_1;
    f = fract((_e40.z + (_e42 * (0.03f + (0.028f * fract((_e45.w * 3.7f)))))));
    let _e56 = ofs_1;
    let _e58 = t;
    let _e60 = ofs_1;
    a = (_e56.w + (_e58 * (0.6f + (_e60.z * 0.7f))));
    let _e68 = ofs_1;
    let _e72 = t;
    b = ((_e68.w * 2f) + (_e72 * 1.1f));
    let _e77 = ip;
    let _e78 = t;
    let _e81 = ofs_1;
    let _e85 = t;
    let _e88 = ofs_1;
    ip = (_e77 + (vec2<f32>(sin(((_e78 * 0.8f) + _e81.w)), cos(((_e85 * 0.6f) + _e88.w))) * 0.6f));
    let _e96 = ip;
    let _e100 = f;
    let _e105 = ip;
    w = vec3<f32>(_e96.x, (0.03f + ((1f - _e100) * 5.5f)), _e105.y);
    let _e108 = a;
    let _e110 = b;
    let _e114 = a;
    u_1 = vec3<f32>(cos(_e108), (sin(_e110) * 0.5f), sin(_e114));
    let _e118 = a;
    let _e121 = b;
    let _e124 = b;
    let _e126 = a;
    let _e128 = b;
    v = normalize(vec3<f32>((-(sin(_e118)) * cos(_e121)), cos(_e124), (cos(_e126) * sin(_e128))));
    let _e136 = uLaneV;
    let _e141 = uLaneV;
    let _e144 = w;
    let _e145 = cameraPosition;
    near = (smoothstep(mix(3.2f, 17f, _e136.y), mix(6f, 24f, _e141.y), distance(_e144, _e145)) * 0.98f);
    let _e151 = w;
    let _e152 = u_1;
    let _e153 = position_1;
    let _e158 = v;
    let _e159 = position_1;
    let _e163 = position_1;
    let _e165 = position_1;
    let _e173 = near;
    w = (_e151 + ((((_e152 * _e153.x) * 0.085f) + (_e158 * ((_e159.y * 0.045f) + ((_e163.x * _e165.x) * 0.03f)))) * _e173));
    let _e177 = w;
    let _e179 = w;
    let _e181 = bendAt(_e179.x);
    w.z = (_e177.z - _e181);
    let _e184 = projectionMatrix;
    let _e185 = viewMatrix;
    let _e187 = w;
    gl_Position = ((_e184 * _e185) * vec4<f32>(_e187.x, _e187.y, _e187.z, 1f));
    return;
}

fn main_2() {
    let _e22 = global.u[0];
    let _e25 = global.u[1];
    let _e28 = global.u[2];
    let _e31 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w));
    let _e55 = global.u[4];
    let _e58 = global.u[5];
    let _e61 = global.u[6];
    let _e64 = global.u[7];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w));
    let _e88 = global.u[8];
    let _e91 = global.u[9];
    let _e94 = global.u[10];
    let _e97 = global.u[11];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w));
    let _e121 = global.u[12];
    cameraPosition = _e121.xyz;
    let _e125 = global.u[12];
    t = _e125.w;
    let _e129 = global.u[13];
    uBend = _e129.xy;
    let _e133 = global.u[13];
    uLaneV = _e133.zw;
    main_1();
    let _e136 = gl_Position;
    let _e138 = gl_Position;
    gl_Position.z = ((_e136.z + _e138.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) ofs: vec4<f32>) -> VertexOutput {
    position_1 = position;
    ofs_1 = ofs;
    main_2();
    let _e41 = q;
    let _e43 = o;
    let _e45 = gl_Position;
    return VertexOutput(_e41, _e43, _e45);
}
