struct UBO {
    u: array<vec4<f32>, 20>,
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
var<private> mapTransform: mat3x3<f32>;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> vMapUv_1: vec2<f32>;
var<private> vHighPrecisionZW_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e12 = x_1;
    let _e14 = x_1;
    let _e16 = x_1;
    let _e17 = x_1;
    return (sign(_e12) * log((abs(_e14) + sqrt(((_e16 * _e17) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e12 = p_1;
    let _e15 = p_1;
    return vec2<f32>(_e12.x, (1f - _e15.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e13 = x_3;
    (*i) = trunc(_e13);
    let _e15 = x_3;
    let _e16 = (*i);
    return (_e15 - _e16);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e17 = c_1;
    let _e30 = c_1;
    let _e33 = mix((_e12.xyz / vec3(12.92f)), pow(((_e17.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e30.xyz));
    let _e34 = c_1;
    return vec4<f32>(_e33.x, _e33.y, _e33.z, _e34.w);
}

fn packDepthToRGBA(v: f32) -> vec4<f32> {
    var v_1: f32;
    var vuf: f32;
    var af: f32;
    var bf: f32;
    var gf: f32;

    v_1 = v;
    let _e19 = v_1;
    if (_e19 <= 0f) {
        return vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e27 = v_1;
    if (_e27 >= 1f) {
        return vec4<f32>(1f, 1f, 1f, 1f);
    }
    let _e36 = v_1;
    let _e45 = modf_((_e36 * 16777216f), (&vuf));
    af = _e45;
    let _e47 = vuf;
    let _e51 = modf_((_e47 * ShiftRight8_), (&vuf));
    bf = _e51;
    let _e53 = vuf;
    let _e57 = modf_((_e53 * ShiftRight8_), (&vuf));
    gf = _e57;
    let _e59 = vuf;
    let _e61 = gf;
    let _e63 = bf;
    let _e65 = af;
    return vec4<f32>((_e59 * Inv255_), (_e61 * PackUpscale), (_e63 * PackUpscale), _e65);
}

fn main_1() {
    var diffuseColor: vec4<f32> = vec4(1f);
    var sampledDiffuseColor: vec4<f32>;
    var fragCoordZ: f32;

    let _e20 = vMapUv_1;
    let _e21 = textureSample(T_map, S_map, _e20);
    let _e22 = S2L(_e21);
    sampledDiffuseColor = _e22;
    let _e24 = diffuseColor;
    let _e25 = sampledDiffuseColor;
    diffuseColor = (_e24 * _e25);
    let _e30 = vHighPrecisionZW_1.x;
    let _e34 = vHighPrecisionZW_1.y;
    fragCoordZ = (((0.5f * _e30) / _e34) + 0.5f);
    let _e39 = fragCoordZ;
    let _e40 = packDepthToRGBA(_e39);
    pc_fragColor = _e40;
    return;
}

fn main_2() {
    main_1();
    return;
}

@fragment
fn main(@location(0) vMapUv: vec2<f32>, @location(1) vHighPrecisionZW: vec2<f32>) -> FragmentOutput {
    vMapUv_1 = vMapUv;
    vHighPrecisionZW_1 = vHighPrecisionZW;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
