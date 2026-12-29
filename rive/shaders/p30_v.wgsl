struct DirectionalLightShadow {
    shadowIntensity: f32,
    shadowBias: f32,
    shadowNormalBias: f32,
    shadowRadius: f32,
    shadowMapSize: vec2<f32>,
}

struct DirectionalLight {
    direction: vec3<f32>,
    color: vec3<f32>,
}

struct HemisphereLight {
    direction: vec3<f32>,
    skyColor: vec3<f32>,
    groundColor: vec3<f32>,
}

struct UBO {
    u: array<vec4<f32>, 45>,
}

struct VertexOutput {
    @location(0) vViewPosition: vec3<f32>,
    @location(1) vMapUv: vec2<f32>,
    @location(2) vEmissiveMapUv: vec2<f32>,
    @location(3) vFogDepth: f32,
    @location(4) vNormal: vec3<f32>,
    @location(5) vDirectionalShadowCoord0_: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uBend: vec2<f32>;
var<private> mapTransform: mat3x3<f32>;
var<private> emissiveMapTransform: mat3x3<f32>;
var<private> directionalShadowMatrix: array<mat4x4<f32>, 1>;
var<private> directionalLightShadows: array<DirectionalLightShadow, 1>;
var<private> cameraPosition: vec3<f32>;
var<private> isOrthographic: i32;
var<private> diffuse: vec3<f32>;
var<private> emissive: vec3<f32>;
var<private> opacity: f32;
var<private> fogColor: vec3<f32>;
var<private> fogNear: f32;
var<private> fogFar: f32;
var<private> uShadeP: vec4<f32>;
var<private> uLaneV: vec2<f32>;
var<private> receiveShadow: i32;
var<private> ambientLightColor: vec3<f32>;
var<private> directionalLights: array<DirectionalLight, 1>;
var<private> hemisphereLights: array<HemisphereLight, 1>;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
@group(1) @binding(2)
var T_emissiveMap: texture_2d<f32>;
@group(1) @binding(3)
var S_emissiveMap: sampler;
@group(1) @binding(4)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(5)
var S_uShadeMap: sampler;
@group(1) @binding(6)
var T_uTree: texture_2d<f32>;
@group(1) @binding(7)
var S_uTree: sampler;
@group(2) @binding(0)
var T_uGlade: texture_2d<f32>;
@group(2) @binding(1)
var S_uGlade: sampler;
@group(2) @binding(2)
var T_directionalShadowMap: texture_2d<f32>;
@group(2) @binding(3)
var S_directionalShadowMap: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vEmissiveMapUv: vec2<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e40 = x_1;
    let _e42 = x_1;
    let _e44 = x_1;
    let _e45 = x_1;
    return (sign(_e40) * log((abs(_e42) + sqrt(((_e44 * _e45) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e40 = p_1;
    let _e43 = p_1;
    return vec2<f32>(_e40.x, (1f - _e43.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e41 = x_3;
    (*i) = trunc(_e41);
    let _e43 = x_3;
    let _e44 = (*i);
    return (_e43 - _e44);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e40 = c_1;
    let _e45 = c_1;
    let _e58 = c_1;
    let _e61 = mix((_e40.xyz / vec3(12.92f)), pow(((_e45.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e58.xyz));
    let _e62 = c_1;
    return vec4<f32>(_e61.x, _e61.y, _e61.z, _e62.w);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e51 = dir_1;
    let _e57 = matrix_1;
    return normalize((vec4<f32>(_e51.x, _e51.y, _e51.z, 0f) * _e57).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e49 = x_5;
    let _e50 = uBend;
    u = ((_e49 - _e50.x) - 4f);
    let _e56 = uBend;
    let _e60 = u;
    let _e61 = u;
    let _e62 = u;
    return ((_e56.y * 0.0535f) * (_e60 + sqrt(((_e61 * _e62) + 16f))));
}

fn main_1() {
    var objectNormal: vec3<f32>;
    var transformedNormal: vec3<f32>;
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var worldPosition: vec4<f32>;
    var shadowWorldNormal: vec3<f32>;
    var shadowWorldPosition: vec4<f32>;

    let _e47 = mapTransform;
    let _e48 = uv_1;
    vMapUv = (_e47 * vec3<f32>(_e48.x, _e48.y, 1f)).xy;
    let _e56 = emissiveMapTransform;
    let _e57 = uv_1;
    vEmissiveMapUv = (_e56 * vec3<f32>(_e57.x, _e57.y, 1f)).xy;
    let _e65 = normal_1;
    objectNormal = vec3<f32>(_e65);
    let _e68 = objectNormal;
    transformedNormal = _e68;
    let _e70 = normalMatrix;
    let _e71 = transformedNormal;
    transformedNormal = (_e70 * _e71);
    let _e73 = transformedNormal;
    vNormal = normalize(_e73);
    let _e75 = position_1;
    transformed = vec3<f32>(_e75);
    let _e78 = transformed;
    mvPosition = vec4<f32>(_e78.x, _e78.y, _e78.z, 1f);
    let _e85 = modelMatrix;
    let _e86 = mvPosition;
    bx = (_e85 * _e86).x;
    let _e90 = modelViewMatrix;
    let _e91 = mvPosition;
    mvPosition = (_e90 * _e91);
    let _e93 = uBend;
    if (_e93.y > 0f) {
        let _e97 = mvPosition;
        let _e99 = mvPosition;
        let _e103 = viewMatrix[2];
        let _e105 = bx;
        let _e106 = bendAt(_e105);
        let _e108 = (_e99.xyz - (_e103.xyz * _e106));
        mvPosition.x = _e108.x;
        mvPosition.y = _e108.y;
        mvPosition.z = _e108.z;
    }
    let _e116 = projectionMatrix;
    let _e117 = mvPosition;
    gl_Position = (_e116 * _e117);
    let _e119 = mvPosition;
    vViewPosition = -(_e119.xyz);
    let _e122 = transformed;
    worldPosition = vec4<f32>(_e122.x, _e122.y, _e122.z, 1f);
    let _e129 = modelMatrix;
    let _e130 = worldPosition;
    worldPosition = (_e129 * _e130);
    let _e132 = transformedNormal;
    let _e133 = viewMatrix;
    let _e134 = inverseTransformDirection(_e132, _e133);
    shadowWorldNormal = _e134;
    let _e137 = worldPosition;
    let _e138 = shadowWorldNormal;
    let _e141 = directionalLightShadows[0];
    let _e143 = (_e138 * _e141.shadowNormalBias);
    shadowWorldPosition = (_e137 + vec4<f32>(_e143.x, _e143.y, _e143.z, 0f));
    let _e153 = directionalShadowMatrix[0];
    let _e154 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e153 * _e154);
    let _e156 = mvPosition;
    vFogDepth = -(_e156.z);
    return;
}

fn main_2() {
    let _e50 = global.u[0];
    let _e53 = global.u[1];
    let _e56 = global.u[2];
    let _e59 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w));
    let _e83 = global.u[4];
    let _e86 = global.u[5];
    let _e89 = global.u[6];
    let _e92 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e83.x, _e83.y, _e83.z, _e83.w), vec4<f32>(_e86.x, _e86.y, _e86.z, _e86.w), vec4<f32>(_e89.x, _e89.y, _e89.z, _e89.w), vec4<f32>(_e92.x, _e92.y, _e92.z, _e92.w));
    let _e116 = global.u[8];
    let _e119 = global.u[9];
    let _e122 = global.u[10];
    let _e125 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e116.x, _e116.y, _e116.z, _e116.w), vec4<f32>(_e119.x, _e119.y, _e119.z, _e119.w), vec4<f32>(_e122.x, _e122.y, _e122.z, _e122.w), vec4<f32>(_e125.x, _e125.y, _e125.z, _e125.w));
    let _e149 = global.u[12];
    let _e152 = global.u[13];
    let _e155 = global.u[14];
    let _e158 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e149.x, _e149.y, _e149.z, _e149.w), vec4<f32>(_e152.x, _e152.y, _e152.z, _e152.w), vec4<f32>(_e155.x, _e155.y, _e155.z, _e155.w), vec4<f32>(_e158.x, _e158.y, _e158.z, _e158.w));
    let _e182 = global.u[16];
    let _e183 = _e182.xyz;
    let _e186 = global.u[17];
    let _e187 = _e186.xyz;
    let _e190 = global.u[18];
    let _e191 = _e190.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e183.x, _e183.y, _e183.z), vec3<f32>(_e187.x, _e187.y, _e187.z), vec3<f32>(_e191.x, _e191.y, _e191.z));
    let _e207 = global.u[19];
    uBend = _e207.xy;
    let _e211 = global.u[20];
    let _e212 = _e211.xyz;
    let _e215 = global.u[21];
    let _e216 = _e215.xyz;
    let _e219 = global.u[22];
    let _e220 = _e219.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e212.x, _e212.y, _e212.z), vec3<f32>(_e216.x, _e216.y, _e216.z), vec3<f32>(_e220.x, _e220.y, _e220.z));
    let _e236 = global.u[23];
    let _e237 = _e236.xyz;
    let _e240 = global.u[24];
    let _e241 = _e240.xyz;
    let _e244 = global.u[25];
    let _e245 = _e244.xyz;
    emissiveMapTransform = mat3x3<f32>(vec3<f32>(_e237.x, _e237.y, _e237.z), vec3<f32>(_e241.x, _e241.y, _e241.z), vec3<f32>(_e245.x, _e245.y, _e245.z));
    let _e263 = global.u[26];
    let _e266 = global.u[27];
    let _e269 = global.u[28];
    let _e272 = global.u[29];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e263.x, _e263.y, _e263.z, _e263.w), vec4<f32>(_e266.x, _e266.y, _e266.z, _e266.w), vec4<f32>(_e269.x, _e269.y, _e269.z, _e269.w), vec4<f32>(_e272.x, _e272.y, _e272.z, _e272.w));
    let _e299 = global.u[30];
    directionalLightShadows[0i].shadowIntensity = _e299.x;
    let _e306 = global.u[30];
    directionalLightShadows[0i].shadowBias = _e306.y;
    let _e313 = global.u[30];
    directionalLightShadows[0i].shadowNormalBias = _e313.z;
    let _e320 = global.u[30];
    directionalLightShadows[0i].shadowRadius = _e320.w;
    let _e327 = global.u[31];
    directionalLightShadows[0i].shadowMapSize = _e327.xy;
    main_1();
    let _e330 = gl_Position;
    let _e332 = gl_Position;
    gl_Position.z = ((_e330.z + _e332.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e99 = vViewPosition;
    let _e101 = vMapUv;
    let _e103 = vEmissiveMapUv;
    let _e105 = vFogDepth;
    let _e107 = vNormal;
    let _e109 = vDirectionalShadowCoord0_;
    let _e111 = gl_Position;
    return VertexOutput(_e99, _e101, _e103, _e105, _e107, _e109, _e111);
}
