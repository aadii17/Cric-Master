struct UBO {
    u: array<vec4<f32>, 189>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

const BONE: i32 = 21i;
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
var<private> bindMatrixInverse: mat4x4<f32>;
var<private> vHighPrecisionZW_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e16 = x_1;
    return (sign(_e11) * log((abs(_e13) + sqrt(((_e15 * _e16) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e11 = p_1;
    let _e14 = p_1;
    return vec2<f32>(_e11.x, (1f - _e14.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e12 = x_3;
    (*i) = trunc(_e12);
    let _e14 = x_3;
    let _e15 = (*i);
    return (_e14 - _e15);
}

fn packDepthToRGBA(v: f32) -> vec4<f32> {
    var v_1: f32;
    var vuf: f32;
    var af: f32;
    var bf: f32;
    var gf: f32;

    v_1 = v;
    let _e17 = v_1;
    if (_e17 <= 0f) {
        return vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e25 = v_1;
    if (_e25 >= 1f) {
        return vec4<f32>(1f, 1f, 1f, 1f);
    }
    let _e34 = v_1;
    let _e43 = modf_((_e34 * 16777216f), (&vuf));
    af = _e43;
    let _e45 = vuf;
    let _e49 = modf_((_e45 * ShiftRight8_), (&vuf));
    bf = _e49;
    let _e51 = vuf;
    let _e55 = modf_((_e51 * ShiftRight8_), (&vuf));
    gf = _e55;
    let _e57 = vuf;
    let _e59 = gf;
    let _e61 = bf;
    let _e63 = af;
    return vec4<f32>((_e57 * Inv255_), (_e59 * PackUpscale), (_e61 * PackUpscale), _e63);
}

fn main_1() {
    var diffuseColor: vec4<f32> = vec4(1f);
    var fragCoordZ: f32;

    let _e21 = vHighPrecisionZW_1.x;
    let _e25 = vHighPrecisionZW_1.y;
    fragCoordZ = (((0.5f * _e21) / _e25) + 0.5f);
    let _e30 = fragCoordZ;
    let _e31 = packDepthToRGBA(_e30);
    pc_fragColor = _e31;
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
    let _e31 = pc_fragColor;
    return FragmentOutput(_e31);
}
