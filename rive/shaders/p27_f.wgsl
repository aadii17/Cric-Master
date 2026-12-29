struct UBO {
    u: array<vec4<f32>, 19>,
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
var<private> uL: vec4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> fN_1: vec3<f32>;
var<private> vColor_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e15 = value_1;
    return _e15;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e15 = value_3;
    let _e33 = (_e15.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e34 = value_3;
    let _e40 = LinearTransferOETF(vec4<f32>(_e33.x, _e33.y, _e33.z, _e34.w));
    return _e40;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;
    var local: f32;
    var fd: f32;
    var nn: vec3<f32>;
    var l: f32;
    var r: f32;

    let _e13 = diffuse;
    let _e14 = opacity;
    diffuseColor = vec4<f32>(_e13.x, _e13.y, _e13.z, _e14);
    let _e20 = diffuseColor;
    let _e22 = diffuseColor;
    let _e24 = vColor_1;
    let _e25 = (_e22.xyz * _e24);
    diffuseColor.x = _e25.x;
    diffuseColor.y = _e25.y;
    diffuseColor.z = _e25.z;
    specularStrength = 1f;
    let _e45 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e45.indirectDiffuse + vec3(1f));
    let _e51 = reflectedLight;
    let _e53 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e51.indirectDiffuse * _e53.xyz);
    let _e56 = reflectedLight;
    outgoingLight = _e56.indirectDiffuse;
    {
        let _e60 = gl_FrontFacing_1;
        if _e60 {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e65 = local;
        fd = _e65;
        let _e67 = fN_1;
        let _e69 = fd;
        nn = (normalize(_e67) * _e69);
        let _e72 = nn;
        let _e73 = uL;
        l = dot(_e72, _e73.xyz);
        let _e77 = nn;
        let _e80 = uL;
        r = (-(_e77.z) * sign(_e80.z));
        let _e85 = outgoingLight;
        let _e95 = l;
        let _e107 = r;
        let _e118 = uL;
        outgoingLight = (_e85 * ((mix(vec3(1f), vec3<f32>(1.16f, 1.1f, 1f), vec3(smoothstep(-0.45f, 0.45f, _e95))) * mix(vec3(1f), vec3<f32>(0.7f, 0.72f, 0.88f), vec3(smoothstep(0.35f, 0.95f, _e107)))) * mix(vec3(1f), vec3<f32>(0.3f, 0.34f, 0.62f), vec3(_e118.w))));
    }
    diffuseColor.w = 1f;
    let _e126 = outgoingLight;
    let _e127 = diffuseColor;
    pc_fragColor = vec4<f32>(_e126.x, _e126.y, _e126.z, _e127.w);
    let _e133 = pc_fragColor;
    let _e134 = linearToOutputTexel(_e133);
    pc_fragColor = _e134;
    return;
}

fn main_2() {
    let _e16 = global.u[17];
    uL = _e16.xyzw;
    let _e20 = global.u[18];
    diffuse = _e20.xyz;
    let _e24 = global.u[18];
    opacity = _e24.w;
    main_1();
    let _e28 = gl_FragCoord_1;
    pc_fragColor.w = _e28.w;
    return;
}

@fragment
fn main(@location(0) fN: vec3<f32>, @location(1) vColor: vec3<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    fN_1 = fN;
    vColor_1 = vColor;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e33 = pc_fragColor;
    return FragmentOutput(_e33);
}
