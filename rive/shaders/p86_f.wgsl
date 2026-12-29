struct UBO {
    u: array<vec4<f32>, 8>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
    @location(1) dist: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> u_1: vec2<f32>;
var<private> s_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e6 = x_1;
    let _e8 = x_1;
    let _e10 = x_1;
    let _e11 = x_1;
    return (sign(_e6) * log((abs(_e8) + sqrt(((_e10 * _e11) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e6 = p_1;
    let _e9 = p_1;
    return vec2<f32>(_e6.x, (1f - _e9.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e7 = x_3;
    (*i) = trunc(_e7);
    let _e9 = x_3;
    let _e10 = (*i);
    return (_e9 - _e10);
}

fn main_1() {
    var d: f32;
    var a: f32;
    var c: vec3<f32>;

    let _e8 = u_1;
    d = length((_e8 * vec2<f32>(1f, 1.06f)));
    let _e17 = s_1;
    if (_e17 > 100f) {
        {
            let _e20 = d;
            let _e22 = d;
            let _e29 = d;
            a = ((exp(((-(_e20) * _e22) / 2300f)) * 0.26f) + (exp((-(_e29) / 62f)) * 0.08f));
            let _e37 = a;
            let _e40 = d;
            a = (_e37 * smoothstep(165f, 90f, _e40));
            c = vec3<f32>(1f, 0.624f, 0.4233f);
        }
    } else {
        {
            let _e49 = d;
            let _e51 = d;
            let _e64 = d;
            a = max(smoothstep(11.6f, 8.4f, _e49), ((exp((-(max((_e51 - 9f), 0f)) / 3.4f)) * 0.42f) * smoothstep(27f, 16f, _e64)));
            let _e78 = d;
            c = mix(vec3<f32>(1f, 0.5776f, 0.2789f), vec3<f32>(1.08f, 1.06f, 0.99f), vec3(smoothstep(13.5f, 9f, _e78)));
        }
    }
    let _e82 = c;
    let _e83 = a;
    let _e84 = (_e82 * _e83);
    let _e85 = a;
    pc_fragColor = vec4<f32>(_e84.x, _e84.y, _e84.z, (_e85 * 0.72f));
    return;
}

fn main_2() {
    main_1();
    let _e9 = gl_FragCoord_1;
    dist = vec4(_e9.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) s: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    s_1 = s;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e21 = pc_fragColor;
    let _e23 = dist;
    return FragmentOutput(_e21, _e23);
}
