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
    let _e14 = value_1;
    return _e14;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e14 = value_3;
    let _e32 = (_e14.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e33 = value_3;
    let _e39 = LinearTransferOETF(vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w));
    return _e39;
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

    let _e12 = diffuse;
    let _e13 = opacity;
    diffuseColor = vec4<f32>(_e12.x, _e12.y, _e12.z, _e13);
    specularStrength = 1f;
    let _e32 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e32.indirectDiffuse + vec3(1f));
    let _e38 = reflectedLight;
    let _e40 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e38.indirectDiffuse * _e40.xyz);
    let _e43 = reflectedLight;
    outgoingLight = _e43.indirectDiffuse;
    {
        let _e47 = gl_FrontFacing_1;
        if _e47 {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e52 = local;
        fd = _e52;
        fd = -1f;
        let _e56 = fN_1;
        let _e58 = fd;
        nn = (normalize(_e56) * _e58);
        let _e61 = nn;
        let _e62 = uL;
        l = dot(_e61, _e62.xyz);
        let _e66 = nn;
        let _e69 = uL;
        r = (-(_e66.z) * sign(_e69.z));
        let _e74 = outgoingLight;
        let _e84 = l;
        let _e96 = r;
        let _e107 = uL;
        outgoingLight = (_e74 * ((mix(vec3(1f), vec3<f32>(1.16f, 1.1f, 1f), vec3(smoothstep(-0.45f, 0.45f, _e84))) * mix(vec3(1f), vec3<f32>(0.7f, 0.72f, 0.88f), vec3(smoothstep(0.35f, 0.95f, _e96)))) * mix(vec3(1f), vec3<f32>(0.3f, 0.34f, 0.62f), vec3(_e107.w))));
    }
    diffuseColor.w = 1f;
    let _e115 = outgoingLight;
    let _e116 = diffuseColor;
    pc_fragColor = vec4<f32>(_e115.x, _e115.y, _e115.z, _e116.w);
    let _e122 = pc_fragColor;
    let _e123 = linearToOutputTexel(_e122);
    pc_fragColor = _e123;
    return;
}

fn main_2() {
    let _e15 = global.u[17];
    uL = _e15.xyzw;
    let _e19 = global.u[18];
    diffuse = _e19.xyz;
    let _e23 = global.u[18];
    opacity = _e23.w;
    main_1();
    let _e27 = gl_FragCoord_1;
    pc_fragColor.w = _e27.w;
    return;
}

@fragment
fn main(@location(0) fN: vec3<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    fN_1 = fN;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e29 = pc_fragColor;
    return FragmentOutput(_e29);
}
