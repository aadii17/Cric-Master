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
var<private> vColor_1: vec3<f32>;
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
    let _e17 = value_1;
    return _e17;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e17 = value_3;
    let _e35 = (_e17.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e36 = value_3;
    let _e42 = LinearTransferOETF(vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w));
    return _e42;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;
    var fogFactor: f32;

    let _e15 = diffuse;
    let _e16 = opacity;
    diffuseColor = vec4<f32>(_e15.x, _e15.y, _e15.z, _e16);
    let _e22 = diffuseColor;
    let _e24 = diffuseColor;
    let _e26 = vColor_1;
    let _e27 = (_e24.xyz * _e26);
    diffuseColor.x = _e27.x;
    diffuseColor.y = _e27.y;
    diffuseColor.z = _e27.z;
    specularStrength = 1f;
    let _e47 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e47.indirectDiffuse + vec3(1f));
    let _e53 = reflectedLight;
    let _e55 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e53.indirectDiffuse * _e55.xyz);
    let _e58 = reflectedLight;
    outgoingLight = _e58.indirectDiffuse;
    diffuseColor.w = 1f;
    let _e63 = outgoingLight;
    let _e64 = diffuseColor;
    pc_fragColor = vec4<f32>(_e63.x, _e63.y, _e63.z, _e64.w);
    let _e70 = pc_fragColor;
    let _e71 = linearToOutputTexel(_e70);
    pc_fragColor = _e71;
    let _e72 = fogNear;
    let _e73 = fogFar;
    let _e74 = vFogDepth_1;
    fogFactor = smoothstep(_e72, _e73, _e74);
    let _e77 = pc_fragColor;
    let _e79 = pc_fragColor;
    let _e81 = fogColor;
    let _e82 = fogFactor;
    let _e84 = mix(_e79.xyz, _e81, vec3(_e82));
    pc_fragColor.x = _e84.x;
    pc_fragColor.y = _e84.y;
    pc_fragColor.z = _e84.z;
    return;
}

fn main_2() {
    let _e17 = global.u[17];
    diffuse = _e17.xyz;
    let _e21 = global.u[17];
    opacity = _e21.w;
    let _e25 = global.u[18];
    fogColor = _e25.xyz;
    let _e29 = global.u[18];
    fogNear = _e29.w;
    let _e33 = global.u[19];
    fogFar = _e33.x;
    main_1();
    let _e37 = gl_FragCoord_1;
    pc_fragColor.w = _e37.w;
    return;
}

@fragment
fn main(@location(0) vColor: vec3<f32>, @location(1) vFogDepth: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vColor_1 = vColor;
    vFogDepth_1 = vFogDepth;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e35 = pc_fragColor;
    return FragmentOutput(_e35);
}
