struct UBO {
    u: array<vec4<f32>, 22>,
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
var<private> uL: vec4<f32>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
var<private> fN_1: vec3<f32>;
var<private> vMapUv_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e19 = x_1;
    let _e20 = x_1;
    return (sign(_e15) * log((abs(_e17) + sqrt(((_e19 * _e20) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e15 = p_1;
    let _e18 = p_1;
    return vec2<f32>(_e15.x, (1f - _e18.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e16 = x_3;
    (*i) = trunc(_e16);
    let _e18 = x_3;
    let _e19 = (*i);
    return (_e18 - _e19);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e20 = c_1;
    let _e33 = c_1;
    let _e36 = mix((_e15.xyz / vec3(12.92f)), pow(((_e20.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e33.xyz));
    let _e37 = c_1;
    return vec4<f32>(_e36.x, _e36.y, _e36.z, _e37.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e18 = value_1;
    return _e18;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e18 = value_3;
    let _e36 = (_e18.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e37 = value_3;
    let _e43 = LinearTransferOETF(vec4<f32>(_e36.x, _e36.y, _e36.z, _e37.w));
    return _e43;
}

fn main_1() {
    var diffuseColor: vec4<f32>;
    var sampledDiffuseColor: vec4<f32>;
    var specularStrength: f32;
    var reflectedLight: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var outgoingLight: vec3<f32>;
    var local: f32;
    var fd: f32;
    var nn: vec3<f32>;
    var l: f32;
    var r: f32;

    let _e16 = diffuse;
    let _e17 = opacity;
    diffuseColor = vec4<f32>(_e16.x, _e16.y, _e16.z, _e17);
    let _e23 = vMapUv_1;
    let _e24 = textureSample(T_map, S_map, _e23);
    let _e25 = S2L(_e24);
    sampledDiffuseColor = _e25;
    let _e27 = diffuseColor;
    let _e28 = sampledDiffuseColor;
    diffuseColor = (_e27 * _e28);
    specularStrength = 1f;
    let _e43 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e43.indirectDiffuse + vec3(1f));
    let _e49 = reflectedLight;
    let _e51 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e49.indirectDiffuse * _e51.xyz);
    let _e54 = reflectedLight;
    outgoingLight = _e54.indirectDiffuse;
    {
        let _e58 = gl_FrontFacing_1;
        if _e58 {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e63 = local;
        fd = _e63;
        fd = -1f;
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
    let _e19 = global.u[20];
    uL = _e19.xyzw;
    let _e23 = global.u[21];
    diffuse = _e23.xyz;
    let _e27 = global.u[21];
    opacity = _e27.w;
    main_1();
    let _e31 = gl_FragCoord_1;
    pc_fragColor.w = _e31.w;
    return;
}

@fragment
fn main(@location(0) fN: vec3<f32>, @location(1) vMapUv: vec2<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    fN_1 = fN;
    vMapUv_1 = vMapUv;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e39 = pc_fragColor;
    return FragmentOutput(_e39);
}
