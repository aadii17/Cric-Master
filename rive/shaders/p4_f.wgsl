struct UBO {
    u: array<vec4<f32>, 17>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

const PackUpscale: f32 = 1.0039216f;
const ShiftRight8_: f32 = 0.00390625f;
const Inv255_: f32 = 0.003921569f;
const PackFactors: vec4<f32> = vec4<f32>(1f, 256f, 65536f, 16777216f);

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> vHighPrecisionZW_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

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

fn packDepthToRGBA(v: f32) -> vec4<f32> {
    var v_1: f32;
    var vuf: f32;
    var af: f32;
    var bf: f32;
    var gf: f32;

    v_1 = v;
    let _e15 = v_1;
    if (_e15 <= 0f) {
        return vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e23 = v_1;
    if (_e23 >= 1f) {
        return vec4<f32>(1f, 1f, 1f, 1f);
    }
    let _e32 = v_1;
    let _e41 = modf_((_e32 * 16777216f), (&vuf));
    af = _e41;
    let _e43 = vuf;
    let _e47 = modf_((_e43 * ShiftRight8_), (&vuf));
    bf = _e47;
    let _e49 = vuf;
    let _e53 = modf_((_e49 * ShiftRight8_), (&vuf));
    gf = _e53;
    let _e55 = vuf;
    let _e57 = gf;
    let _e59 = bf;
    let _e61 = af;
    return vec4<f32>((_e55 * Inv255_), (_e57 * PackUpscale), (_e59 * PackUpscale), _e61);
}

fn main_1() {
    var diffuseColor: vec4<f32> = vec4(1f);
    var fragCoordZ: f32;

    let _e19 = vHighPrecisionZW_1.x;
    let _e23 = vHighPrecisionZW_1.y;
    fragCoordZ = (((0.5f * _e19) / _e23) + 0.5f);
    let _e28 = fragCoordZ;
    let _e29 = packDepthToRGBA(_e28);
    pc_fragColor = _e29;
    return;
}

fn main_2() {
    main_1();
    return;
}

@fragment
fn main(@location(0) vHighPrecisionZW: vec2<f32>) -> FragmentOutput {
    vHighPrecisionZW_1 = vHighPrecisionZW;
    main_2();
    let _e27 = pc_fragColor;
    return FragmentOutput(_e27);
}
