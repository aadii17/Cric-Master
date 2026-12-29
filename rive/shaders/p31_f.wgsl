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
var T_uG: texture_2d<f32>;
@group(1) @binding(1)
var S_uG: sampler;
@group(1) @binding(2)
var T_map: texture_2d<f32>;
@group(1) @binding(3)
var S_map: sampler;
var<private> fN_1: vec3<f32>;
var<private> vColor_1: vec3<f32>;
var<private> vMapUv_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e17 = c_1;
    let _e22 = c_1;
    let _e35 = c_1;
    let _e38 = mix((_e17.xyz / vec3(12.92f)), pow(((_e22.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e35.xyz));
    let _e39 = c_1;
    return vec4<f32>(_e38.x, _e38.y, _e38.z, _e39.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e21 = value_1;
    return _e21;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e21 = value_3;
    let _e39 = (_e21.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e40 = value_3;
    let _e46 = LinearTransferOETF(vec4<f32>(_e39.x, _e39.y, _e39.z, _e40.w));
    return _e46;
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

    let _e19 = diffuse;
    let _e20 = opacity;
    diffuseColor = vec4<f32>(_e19.x, _e19.y, _e19.z, _e20);
    let _e26 = vMapUv_1;
    let _e27 = textureSample(T_map, S_map, _e26);
    let _e28 = S2L(_e27);
    sampledDiffuseColor = _e28;
    let _e30 = diffuseColor;
    let _e31 = sampledDiffuseColor;
    diffuseColor = (_e30 * _e31);
    let _e33 = diffuseColor;
    let _e35 = diffuseColor;
    let _e37 = vColor_1;
    let _e38 = (_e35.xyz * _e37);
    diffuseColor.x = _e38.x;
    diffuseColor.y = _e38.y;
    diffuseColor.z = _e38.z;
    specularStrength = 1f;
    let _e58 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e58.indirectDiffuse + vec3(1f));
    let _e64 = reflectedLight;
    let _e66 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e64.indirectDiffuse * _e66.xyz);
    let _e69 = reflectedLight;
    outgoingLight = _e69.indirectDiffuse;
    {
        let _e73 = gl_FrontFacing_1;
        if _e73 {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e78 = local;
        fd = _e78;
        let _e80 = fN_1;
        let _e82 = fd;
        nn = (normalize(_e80) * _e82);
        let _e85 = nn;
        let _e86 = uL;
        l = dot(_e85, _e86.xyz);
        let _e90 = nn;
        let _e93 = uL;
        r = (-(_e90.z) * sign(_e93.z));
        let _e98 = outgoingLight;
        let _e108 = l;
        let _e120 = r;
        let _e131 = uL;
        outgoingLight = (_e98 * ((mix(vec3(1f), vec3<f32>(1.16f, 1.1f, 1f), vec3(smoothstep(-0.45f, 0.45f, _e108))) * mix(vec3(1f), vec3<f32>(0.7f, 0.72f, 0.88f), vec3(smoothstep(0.35f, 0.95f, _e120)))) * mix(vec3(1f), vec3<f32>(0.3f, 0.34f, 0.62f), vec3(_e131.w))));
        let _e137 = outgoingLight;
        let _e138 = vMapUv_1;
        let _e139 = textureSample(T_uG, S_uG, _e138);
        let _e140 = S2L(_e139);
        let _e142 = uL;
        outgoingLight = (_e137 + (_e140.xyz * _e142.w));
    }
    diffuseColor.w = 1f;
    let _e148 = outgoingLight;
    let _e149 = diffuseColor;
    pc_fragColor = vec4<f32>(_e148.x, _e148.y, _e148.z, _e149.w);
    let _e155 = pc_fragColor;
    let _e156 = linearToOutputTexel(_e155);
    pc_fragColor = _e156;
    return;
}

fn main_2() {
    let _e22 = global.u[20];
    uL = _e22.xyzw;
    let _e26 = global.u[21];
    diffuse = _e26.xyz;
    let _e30 = global.u[21];
    opacity = _e30.w;
    main_1();
    let _e34 = gl_FragCoord_1;
    pc_fragColor.w = _e34.w;
    return;
}

@fragment
fn main(@location(0) fN: vec3<f32>, @location(2) vColor: vec3<f32>, @location(1) vMapUv: vec2<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    fN_1 = fN;
    vColor_1 = vColor;
    vMapUv_1 = vMapUv;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e47 = pc_fragColor;
    return FragmentOutput(_e47);
}
