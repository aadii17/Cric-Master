struct UBO {
    u: array<vec4<f32>, 14>,
}

struct VertexOutput {
    @location(0) q: vec2<f32>,
    @location(1) o: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
var<private> H: f32;
var<private> lc: vec2<f32>;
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
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e20 = x_1;
    return (sign(_e15) * log((abs(_e17) + sqrt(((_e19 * _e20) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e15 = p_1;
    let _e18 = p_1;
    return vec2<f32>(_e15.x, (1f - _e18.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e16 = x_3;
    (*i) = trunc(_e16);
    let _e18 = x_3;
    let _e19 = (*i);
    return (_e18 - _e19);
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
    let _e27 = lc;
    let _e29 = H;
    let _e31 = ((_e25.xy - _e27) + vec2(_e29));
    let _e33 = H;
    let _e35 = vec2((2f * _e33));
    let _e40 = H;
    let _e43 = lc;
    ip = (((_e31 - (floor((_e31 / _e35)) * _e35)) - vec2(_e40)) + _e43);
    let _e47 = ofs_1;
    let _e49 = t;
    let _e52 = ofs_1;
    f = fract((_e47.z + (_e49 * (0.03f + (0.028f * fract((_e52.w * 3.7f)))))));
    let _e63 = ofs_1;
    let _e65 = t;
    let _e67 = ofs_1;
    a = (_e63.w + (_e65 * (0.6f + (_e67.z * 0.7f))));
    let _e75 = ofs_1;
    let _e79 = t;
    b = ((_e75.w * 2f) + (_e79 * 1.1f));
    let _e84 = ip;
    let _e85 = t;
    let _e88 = ofs_1;
    let _e92 = t;
    let _e95 = ofs_1;
    ip = (_e84 + (vec2<f32>(sin(((_e85 * 0.8f) + _e88.w)), cos(((_e92 * 0.6f) + _e95.w))) * 0.6f));
    let _e103 = ip;
    let _e107 = f;
    let _e112 = ip;
    w = vec3<f32>(_e103.x, (0.03f + ((1f - _e107) * 5.5f)), _e112.y);
    let _e115 = a;
    let _e117 = b;
    let _e121 = a;
    u_1 = vec3<f32>(cos(_e115), (sin(_e117) * 0.5f), sin(_e121));
    let _e125 = a;
    let _e128 = b;
    let _e131 = b;
    let _e133 = a;
    let _e135 = b;
    v = normalize(vec3<f32>((-(sin(_e125)) * cos(_e128)), cos(_e131), (cos(_e133) * sin(_e135))));
    let _e143 = uLaneV;
    let _e148 = uLaneV;
    let _e151 = w;
    let _e152 = cameraPosition;
    near = (smoothstep(mix(3.2f, 17f, _e143.y), mix(6f, 24f, _e148.y), distance(_e151, _e152)) * 1.9f);
    let _e158 = w;
    let _e159 = u_1;
    let _e160 = position_1;
    let _e165 = v;
    let _e166 = position_1;
    let _e170 = position_1;
    let _e172 = position_1;
    let _e180 = near;
    w = (_e158 + ((((_e159 * _e160.x) * 0.085f) + (_e165 * ((_e166.y * 0.045f) + ((_e170.x * _e172.x) * 0.03f)))) * _e180));
    let _e184 = w;
    let _e186 = w;
    let _e188 = bendAt(_e186.x);
    w.z = (_e184.z - _e188);
    let _e191 = projectionMatrix;
    let _e192 = viewMatrix;
    let _e194 = w;
    gl_Position = ((_e191 * _e192) * vec4<f32>(_e194.x, _e194.y, _e194.z, 1f));
    return;
}

fn main_2() {
    let _e22 = global.u[0];
    let _e25 = global.u[1];
    let _e28 = global.u[2];
    let _e31 = global.u[3];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e22.x, _e22.y, _e22.z, _e22.w), vec4<f32>(_e25.x, _e25.y, _e25.z, _e25.w), vec4<f32>(_e28.x, _e28.y, _e28.z, _e28.w), vec4<f32>(_e31.x, _e31.y, _e31.z, _e31.w));
    let _e55 = global.u[4];
    let _e58 = global.u[5];
    let _e61 = global.u[6];
    let _e64 = global.u[7];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w));
    let _e88 = global.u[8];
    cameraPosition = _e88.xyz;
    let _e92 = global.u[8];
    t = _e92.w;
    let _e96 = global.u[9];
    H = _e96.x;
    let _e100 = global.u[9];
    lc = _e100.zw;
    let _e104 = global.u[10];
    uBend = _e104.xy;
    let _e108 = global.u[10];
    uLaneV = _e108.zw;
    main_1();
    let _e111 = gl_Position;
    let _e113 = gl_Position;
    gl_Position.z = ((_e111.z + _e113.w) * 0.5f);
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
