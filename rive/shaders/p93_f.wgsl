struct UBO {
    u: array<vec4<f32>, 15>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
    @location(1) dist: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> uT: f32;
var<private> uA: f32;
var<private> uM: mat3x3<f32>;
var<private> uH: f32;
var<private> uR: vec2<f32>;
var<private> uW: f32;
var<private> uG: vec3<f32>;
@group(1) @binding(0)
var T_m: texture_2d<f32>;
@group(1) @binding(1)
var S_m: sampler;
var<private> u_1: vec2<f32>;
var<private> n_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> dist: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e20 = c_1;
    let _e33 = c_1;
    let _e36 = mix((_e15.xyz / vec3(12.92f)), pow(((_e20.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e33.xyz));
    let _e37 = c_1;
    return vec4<f32>(_e36.x, _e36.y, _e36.z, _e37.w);
}

fn main_1() {
    var a: f32;
    var o: vec2<f32>;
    var l: f32;
    var k: f32;
    var R: vec2<f32>;
    var i_1: i32 = 0i;
    var b: f32;
    var h: f32;

    let _e17 = u_1;
    let _e19 = textureSampleLevel(T_m, S_m, _e17, 0f);
    let _e20 = S2L(_e19);
    a = _e20.w;
    let _e23 = a;
    if (_e23 > 0.995f) {
        discard;
    }
    let _e26 = n_1;
    o = normalize((_e26.xy + vec2(0.00001f)));
    let _e36 = o;
    l = smoothstep(-0.1f, 0.6f, dot(_e36, vec2<f32>(-0.82f, 0.57f)));
    let _e44 = a;
    k = _e44;
    let _e46 = uR;
    let _e49 = l;
    let _e52 = uW;
    R = ((_e46 * mix(2.15f, 1.25f, _e49)) * _e52);
    loop {
        let _e57 = i_1;
        if !((_e57 < 8i)) {
            break;
        }
        {
            let _e64 = i_1;
            b = (f32(_e64) * 0.7854f);
            let _e69 = k;
            let _e70 = u_1;
            let _e71 = b;
            let _e73 = b;
            let _e76 = R;
            let _e80 = textureSampleLevel(T_m, S_m, (_e70 + (vec2<f32>(cos(_e71), sin(_e73)) * _e76)), 0f);
            let _e81 = S2L(_e80);
            k = max(_e69, _e81.w);
        }
        continuing {
            let _e61 = i_1;
            i_1 = (_e61 + 1i);
        }
    }
    if false {
        discard;
    }
    let _e87 = k;
    let _e91 = l;
    k = (1f - pow((1f - _e87), mix(2f, 1.25f, _e91)));
    let _e97 = u_1;
    let _e99 = textureSampleLevel(T_m, S_m, _e97, 3.19f);
    let _e100 = S2L(_e99);
    let _e103 = l;
    let _e108 = k;
    h = (((smoothstep(0.02f, 0.5f, _e100.w) * _e103) * 0.5f) * (1f - _e108));
    let _e112 = uG;
    let _e121 = l;
    let _e124 = k;
    let _e126 = mix(_e112, mix(vec3<f32>(0.0194f, 0.007f, 0.013f), vec3<f32>(0.6445f, 0.0887f, 0.013f), vec3(_e121)), vec3(_e124));
    let _e127 = k;
    let _e128 = h;
    pc_fragColor = vec4<f32>(_e126.x, _e126.y, _e126.z, (_e127 + _e128));
    return;
}

fn main_2() {
    let _e19 = global.u[12];
    uR = _e19.zw;
    let _e23 = global.u[13];
    uW = _e23.x;
    let _e27 = global.u[14];
    uG = _e27.xyz;
    main_1();
    let _e30 = gl_FragCoord_1;
    dist = vec4(_e30.w);
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>, @location(1) n: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    u_1 = u;
    n_1 = n;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e39 = pc_fragColor;
    let _e41 = dist;
    return FragmentOutput(_e39, _e41);
}
