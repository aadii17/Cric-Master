struct UBO {
    u: array<vec4<f32>, 18>,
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
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e12 = value_1;
    return _e12;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e12 = value_3;
    let _e30 = (_e12.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e31 = value_3;
    let _e37 = LinearTransferOETF(vec4<f32>(_e30.x, _e30.y, _e30.z, _e31.w));
    return _e37;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;

    let _e10 = diffuse;
    let _e11 = opacity;
    diffuseColor = vec4<f32>(_e10.x, _e10.y, _e10.z, _e11);
    specularStrength = 1f;
    let _e30 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e30.indirectDiffuse + vec3(1f));
    let _e36 = reflectedLight;
    let _e38 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e36.indirectDiffuse * _e38.xyz);
    let _e41 = reflectedLight;
    outgoingLight = _e41.indirectDiffuse;
    diffuseColor.w = 1f;
    let _e46 = outgoingLight;
    let _e47 = diffuseColor;
    pc_fragColor = vec4<f32>(_e46.x, _e46.y, _e46.z, _e47.w);
    let _e53 = pc_fragColor;
    let _e54 = linearToOutputTexel(_e53);
    pc_fragColor = _e54;
    return;
}

fn main_2() {
    let _e12 = global.u[17];
    diffuse = _e12.xyz;
    let _e16 = global.u[17];
    opacity = _e16.w;
    main_1();
    let _e20 = gl_FragCoord_1;
    pc_fragColor.w = _e20.w;
    return;
}

@fragment
fn main(@builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e21 = pc_fragColor;
    return FragmentOutput(_e21);
}
