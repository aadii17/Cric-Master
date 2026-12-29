struct UBO {
    u: array<vec4<f32>, 21>,
}

struct ReflectedLight {
    directDiffuse: vec3<f32>,
    directSpecular: vec3<f32>,
    indirectDiffuse: vec3<f32>,
    indirectSpecular: vec3<f32>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> uBend: vec2<f32>;
var<private> mapTransform: mat3x3<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> vMapUv_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e19 = c_1;
    let _e32 = c_1;
    let _e35 = mix((_e14.xyz / vec3(12.92f)), pow(((_e19.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e32.xyz));
    let _e36 = c_1;
    return vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e16 = value_1;
    return _e16;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e16 = value_3;
    let _e34 = (_e16.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e35 = value_3;
    let _e41 = LinearTransferOETF(vec4<f32>(_e34.x, _e34.y, _e34.z, _e35.w));
    return _e41;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var sampledDiffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;

    let _e14 = diffuse;
    let _e15 = opacity;
    diffuseColor = vec4<f32>(_e14.x, _e14.y, _e14.z, _e15);
    let _e21 = vMapUv_1;
    let _e22 = textureSample(T_map, S_map, _e21);
    let _e23 = S2L(_e22);
    sampledDiffuseColor = _e23;
    let _e25 = diffuseColor;
    let _e26 = sampledDiffuseColor;
    diffuseColor = (_e25 * _e26);
    specularStrength = 1f;
    let _e41 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e41.indirectDiffuse + vec3(1f));
    let _e47 = reflectedLight;
    let _e49 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e47.indirectDiffuse * _e49.xyz);
    let _e52 = reflectedLight;
    outgoingLight = _e52.indirectDiffuse;
    diffuseColor.w = 1f;
    let _e57 = outgoingLight;
    let _e58 = diffuseColor;
    pc_fragColor = vec4<f32>(_e57.x, _e57.y, _e57.z, _e58.w);
    let _e64 = pc_fragColor;
    let _e65 = linearToOutputTexel(_e64);
    pc_fragColor = _e65;
    return;
}

fn main_2() {
    let _e16 = global.u[20];
    diffuse = _e16.xyz;
    let _e20 = global.u[20];
    opacity = _e20.w;
    main_1();
    let _e24 = gl_FragCoord_1;
    pc_fragColor.w = _e24.w;
    return;
}

@fragment
fn main(@location(0) vMapUv: vec2<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vMapUv_1 = vMapUv;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e31 = pc_fragColor;
    return FragmentOutput(_e31);
}
