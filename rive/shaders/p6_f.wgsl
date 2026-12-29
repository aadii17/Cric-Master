struct UBO {
    u: array<vec4<f32>, 203>,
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

const BONE: i32 = 24i;

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uBend: vec2<f32>;
var<private> bindMatrixInverse: mat4x4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> fogColor: vec3<f32>;
var<private> fogNear: f32;
var<private> fogFar: f32;
var<private> vFogDepth_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e21 = x_1;
    let _e22 = x_1;
    return (sign(_e17) * log((abs(_e19) + sqrt(((_e21 * _e22) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e17 = p_1;
    let _e20 = p_1;
    return vec2<f32>(_e17.x, (1f - _e20.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e18 = x_3;
    (*i) = trunc(_e18);
    let _e20 = x_3;
    let _e21 = (*i);
    return (_e20 - _e21);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e19 = value_1;
    return _e19;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e19 = value_3;
    let _e37 = (_e19.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e38 = value_3;
    let _e44 = LinearTransferOETF(vec4<f32>(_e37.x, _e37.y, _e37.z, _e38.w));
    return _e44;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;
    var fogFactor: f32;

    let _e17 = diffuse;
    let _e18 = opacity;
    diffuseColor = vec4<f32>(_e17.x, _e17.y, _e17.z, _e18);
    specularStrength = 1f;
    let _e37 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e37.indirectDiffuse + vec3(1f));
    let _e43 = reflectedLight;
    let _e45 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e43.indirectDiffuse * _e45.xyz);
    let _e48 = reflectedLight;
    outgoingLight = _e48.indirectDiffuse;
    diffuseColor.w = 1f;
    let _e53 = outgoingLight;
    let _e54 = diffuseColor;
    pc_fragColor = vec4<f32>(_e53.x, _e53.y, _e53.z, _e54.w);
    let _e60 = pc_fragColor;
    let _e61 = linearToOutputTexel(_e60);
    pc_fragColor = _e61;
    let _e62 = fogNear;
    let _e63 = fogFar;
    let _e64 = vFogDepth_1;
    fogFactor = smoothstep(_e62, _e63, _e64);
    let _e67 = pc_fragColor;
    let _e69 = pc_fragColor;
    let _e71 = fogColor;
    let _e72 = fogFactor;
    let _e74 = mix(_e69.xyz, _e71, vec3(_e72));
    pc_fragColor.x = _e74.x;
    pc_fragColor.y = _e74.y;
    pc_fragColor.z = _e74.z;
    return;
}

fn main_2() {
    let _e19 = global.u[200];
    diffuse = _e19.xyz;
    let _e23 = global.u[200];
    opacity = _e23.w;
    let _e27 = global.u[201];
    fogColor = _e27.xyz;
    let _e31 = global.u[201];
    fogNear = _e31.w;
    let _e35 = global.u[202];
    fogFar = _e35.x;
    main_1();
    let _e39 = gl_FragCoord_1;
    pc_fragColor.w = _e39.w;
    return;
}

@fragment
fn main(@location(0) vFogDepth: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vFogDepth_1 = vFogDepth;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
