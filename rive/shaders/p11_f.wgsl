struct UBO {
    u: array<vec4<f32>, 20>,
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
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;
    var fogFactor: f32;

    let _e14 = diffuse;
    let _e15 = opacity;
    diffuseColor = vec4<f32>(_e14.x, _e14.y, _e14.z, _e15);
    specularStrength = 1f;
    let _e34 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e34.indirectDiffuse + vec3(1f));
    let _e40 = reflectedLight;
    let _e42 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e40.indirectDiffuse * _e42.xyz);
    let _e45 = reflectedLight;
    outgoingLight = _e45.indirectDiffuse;
    diffuseColor.w = 1f;
    let _e50 = outgoingLight;
    let _e51 = diffuseColor;
    pc_fragColor = vec4<f32>(_e50.x, _e50.y, _e50.z, _e51.w);
    let _e57 = pc_fragColor;
    let _e58 = linearToOutputTexel(_e57);
    pc_fragColor = _e58;
    let _e59 = fogNear;
    let _e60 = fogFar;
    let _e61 = vFogDepth_1;
    fogFactor = smoothstep(_e59, _e60, _e61);
    let _e64 = pc_fragColor;
    let _e66 = pc_fragColor;
    let _e68 = fogColor;
    let _e69 = fogFactor;
    let _e71 = mix(_e66.xyz, _e68, vec3(_e69));
    pc_fragColor.x = _e71.x;
    pc_fragColor.y = _e71.y;
    pc_fragColor.z = _e71.z;
    return;
}

fn main_2() {
    let _e16 = global.u[17];
    diffuse = _e16.xyz;
    let _e20 = global.u[17];
    opacity = _e20.w;
    let _e24 = global.u[18];
    fogColor = _e24.xyz;
    let _e28 = global.u[18];
    fogNear = _e28.w;
    let _e32 = global.u[19];
    fogFar = _e32.x;
    main_1();
    let _e36 = gl_FragCoord_1;
    pc_fragColor.w = _e36.w;
    return;
}

@fragment
fn main(@location(0) vFogDepth: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vFogDepth_1 = vFogDepth;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e31 = pc_fragColor;
    return FragmentOutput(_e31);
}
