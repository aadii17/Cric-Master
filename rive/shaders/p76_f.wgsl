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
var<private> vColor_1: vec4<f32>;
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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e13 = value_1;
    return _e13;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e13 = value_3;
    let _e31 = (_e13.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e32 = value_3;
    let _e38 = LinearTransferOETF(vec4<f32>(_e31.x, _e31.y, _e31.z, _e32.w));
    return _e38;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;

    let _e11 = diffuse;
    let _e12 = opacity;
    diffuseColor = vec4<f32>(_e11.x, _e11.y, _e11.z, _e12);
    let _e18 = diffuseColor;
    let _e19 = vColor_1;
    diffuseColor = (_e18 * _e19);
    specularStrength = 1f;
    let _e34 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e34.indirectDiffuse + vec3(1f));
    let _e40 = reflectedLight;
    let _e42 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e40.indirectDiffuse * _e42.xyz);
    let _e45 = reflectedLight;
    outgoingLight = _e45.indirectDiffuse;
    let _e48 = outgoingLight;
    let _e49 = diffuseColor;
    pc_fragColor = vec4<f32>(_e48.x, _e48.y, _e48.z, _e49.w);
    let _e55 = pc_fragColor;
    let _e56 = linearToOutputTexel(_e55);
    pc_fragColor = _e56;
    return;
}

fn main_2() {
    let _e13 = global.u[17];
    diffuse = _e13.xyz;
    let _e17 = global.u[17];
    opacity = _e17.w;
    main_1();
    return;
}

@fragment
fn main(@location(0) vColor: vec4<f32>) -> FragmentOutput {
    vColor_1 = vColor;
    main_2();
    let _e23 = pc_fragColor;
    return FragmentOutput(_e23);
}
