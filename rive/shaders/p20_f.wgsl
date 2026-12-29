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
var<private> uL: vec4<f32>;
var<private> uC: array<vec3<f32>, 3>;
var<private> diffuse: vec3<f32>;
var<private> opacity: f32;
var<private> fN_1: vec3<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e13 = x_1;
    let _e15 = x_1;
    let _e17 = x_1;
    let _e18 = x_1;
    return (sign(_e13) * log((abs(_e15) + sqrt(((_e17 * _e18) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e13 = p_1;
    let _e16 = p_1;
    return vec2<f32>(_e13.x, (1f - _e16.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e14 = x_3;
    (*i) = trunc(_e14);
    let _e16 = x_3;
    let _e17 = (*i);
    return (_e16 - _e17);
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
    var l: f32;

    let _e13 = diffuse;
    let _e14 = opacity;
    diffuseColor = vec4<f32>(_e13.x, _e13.y, _e13.z, _e14);
    specularStrength = 1f;
    let _e33 = reflectedLight;
    reflectedLight.indirectDiffuse = (_e33.indirectDiffuse + vec3(1f));
    let _e39 = reflectedLight;
    let _e41 = diffuseColor;
    reflectedLight.indirectDiffuse = (_e39.indirectDiffuse * _e41.xyz);
    let _e44 = reflectedLight;
    outgoingLight = _e44.indirectDiffuse;
    {
        let _e47 = fN_1;
        let _e49 = uL;
        l = dot(normalize(_e47), _e49.xyz);
        let _e55 = uC[0];
        let _e58 = uC[1];
        let _e62 = l;
        let _e68 = uC[2];
        let _e71 = l;
        let _e81 = uL;
        outgoingLight = (mix(mix(_e55, _e58, vec3(smoothstep(-0.75f, 0.05f, _e62))), _e68, vec3(smoothstep(0.12f, 0.62f, _e71))) * mix(vec3(1f), vec3<f32>(0.3f, 0.34f, 0.62f), vec3(_e81.w)));
    }
    diffuseColor.w = 1f;
    let _e88 = outgoingLight;
    let _e89 = diffuseColor;
    pc_fragColor = vec4<f32>(_e88.x, _e88.y, _e88.z, _e89.w);
    let _e95 = pc_fragColor;
    let _e96 = linearToOutputTexel(_e95);
    pc_fragColor = _e96;
    return;
}

fn main_2() {
    let _e15 = global.u[17];
    uL = _e15.xyzw;
    let _e21 = global.u[18];
    uC[0i] = _e21.xyz;
    let _e27 = global.u[19];
    uC[1i] = _e27.xyz;
    let _e33 = global.u[20];
    uC[2i] = _e33.xyz;
    let _e37 = global.u[21];
    diffuse = _e37.xyz;
    let _e41 = global.u[21];
    opacity = _e41.w;
    main_1();
    let _e45 = gl_FragCoord_1;
    pc_fragColor.w = _e45.w;
    return;
}

@fragment
fn main(@location(0) fN: vec3<f32>, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    fN_1 = fN;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e29 = pc_fragColor;
    return FragmentOutput(_e29);
}
