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
    u: array<vec4<f32>, 42>,
}

struct VertexOutput {
    @location(0) vA: vec3<f32>,
    @location(1) vB: vec3<f32>,
    @location(2) vX: vec4<f32>,
    @location(3) vViewPosition: vec3<f32>,
    @location(4) vFogDepth: f32,
    @location(5) vNormal: vec3<f32>,
    @location(6) vDirectionalShadowCoord0_: vec4<f32>,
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
var<private> directionalShadowMatrix: array<mat4x4<f32>, 1>;
var<private> directionalLightShadows: array<DirectionalLightShadow, 1>;
var<private> cameraPosition: vec3<f32>;
var<private> isOrthographic: i32;
var<private> uLit: vec3<f32>;
var<private> uShd: vec3<f32>;
var<private> uRimC: vec3<f32>;
var<private> uRim: f32;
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
var T_gradientMap: texture_2d<f32>;
@group(1) @binding(1)
var S_gradientMap: sampler;
@group(1) @binding(2)
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(5)
var S_directionalShadowMap: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> cA_1: vec3<f32>;
var<private> cB_1: vec3<f32>;
var<private> aux_1: vec4<f32>;
var<private> vA: vec3<f32>;
var<private> vB: vec3<f32>;
var<private> vX: vec4<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e36 = x_1;
    let _e38 = x_1;
    let _e40 = x_1;
    let _e41 = x_1;
    return (sign(_e36) * log((abs(_e38) + sqrt(((_e40 * _e41) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e36 = p_1;
    let _e39 = p_1;
    return vec2<f32>(_e36.x, (1f - _e39.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e37 = x_3;
    (*i) = trunc(_e37);
    let _e39 = x_3;
    let _e40 = (*i);
    return (_e39 - _e40);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e50 = dir_1;
    let _e56 = matrix_1;
    return normalize((vec4<f32>(_e50.x, _e50.y, _e50.z, 0f) * _e56).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e48 = x_5;
    let _e49 = uBend;
    u = ((_e48 - _e49.x) - 4f);
    let _e55 = uBend;
    let _e59 = u;
    let _e60 = u;
    let _e61 = u;
    return ((_e55.y * 0.0535f) * (_e59 + sqrt(((_e60 * _e61) + 16f))));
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

    let _e46 = normal_1;
    objectNormal = vec3<f32>(_e46);
    let _e49 = objectNormal;
    transformedNormal = _e49;
    let _e51 = normalMatrix;
    let _e52 = transformedNormal;
    transformedNormal = (_e51 * _e52);
    let _e54 = transformedNormal;
    vNormal = normalize(_e54);
    let _e56 = position_1;
    transformed = vec3<f32>(_e56);
    let _e59 = cA_1;
    vA = _e59;
    let _e60 = cB_1;
    vB = _e60;
    let _e61 = aux_1;
    vX = _e61;
    let _e62 = transformed;
    mvPosition = vec4<f32>(_e62.x, _e62.y, _e62.z, 1f);
    let _e69 = modelMatrix;
    let _e70 = mvPosition;
    bx = (_e69 * _e70).x;
    let _e74 = modelViewMatrix;
    let _e75 = mvPosition;
    mvPosition = (_e74 * _e75);
    let _e77 = uBend;
    if (_e77.y > 0f) {
        let _e81 = mvPosition;
        let _e83 = mvPosition;
        let _e87 = viewMatrix[2];
        let _e89 = bx;
        let _e90 = bendAt(_e89);
        let _e92 = (_e83.xyz - (_e87.xyz * _e90));
        mvPosition.x = _e92.x;
        mvPosition.y = _e92.y;
        mvPosition.z = _e92.z;
    }
    let _e100 = projectionMatrix;
    let _e101 = mvPosition;
    gl_Position = (_e100 * _e101);
    let _e103 = mvPosition;
    vViewPosition = -(_e103.xyz);
    let _e106 = transformed;
    worldPosition = vec4<f32>(_e106.x, _e106.y, _e106.z, 1f);
    let _e113 = modelMatrix;
    let _e114 = worldPosition;
    worldPosition = (_e113 * _e114);
    let _e116 = transformedNormal;
    let _e117 = viewMatrix;
    let _e118 = inverseTransformDirection(_e116, _e117);
    shadowWorldNormal = _e118;
    let _e121 = worldPosition;
    let _e122 = shadowWorldNormal;
    let _e125 = directionalLightShadows[0];
    let _e127 = (_e122 * _e125.shadowNormalBias);
    shadowWorldPosition = (_e121 + vec4<f32>(_e127.x, _e127.y, _e127.z, 0f));
    let _e137 = directionalShadowMatrix[0];
    let _e138 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e137 * _e138);
    let _e140 = mvPosition;
    vFogDepth = -(_e140.z);
    return;
}

fn main_2() {
    let _e49 = global.u[0];
    let _e52 = global.u[1];
    let _e55 = global.u[2];
    let _e58 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w));
    let _e82 = global.u[4];
    let _e85 = global.u[5];
    let _e88 = global.u[6];
    let _e91 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e82.x, _e82.y, _e82.z, _e82.w), vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w));
    let _e115 = global.u[8];
    let _e118 = global.u[9];
    let _e121 = global.u[10];
    let _e124 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e115.x, _e115.y, _e115.z, _e115.w), vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w));
    let _e148 = global.u[12];
    let _e151 = global.u[13];
    let _e154 = global.u[14];
    let _e157 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e148.x, _e148.y, _e148.z, _e148.w), vec4<f32>(_e151.x, _e151.y, _e151.z, _e151.w), vec4<f32>(_e154.x, _e154.y, _e154.z, _e154.w), vec4<f32>(_e157.x, _e157.y, _e157.z, _e157.w));
    let _e181 = global.u[16];
    let _e182 = _e181.xyz;
    let _e185 = global.u[17];
    let _e186 = _e185.xyz;
    let _e189 = global.u[18];
    let _e190 = _e189.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e182.x, _e182.y, _e182.z), vec3<f32>(_e186.x, _e186.y, _e186.z), vec3<f32>(_e190.x, _e190.y, _e190.z));
    let _e206 = global.u[19];
    uBend = _e206.xy;
    let _e212 = global.u[20];
    let _e215 = global.u[21];
    let _e218 = global.u[22];
    let _e221 = global.u[23];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e212.x, _e212.y, _e212.z, _e212.w), vec4<f32>(_e215.x, _e215.y, _e215.z, _e215.w), vec4<f32>(_e218.x, _e218.y, _e218.z, _e218.w), vec4<f32>(_e221.x, _e221.y, _e221.z, _e221.w));
    let _e248 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e248.x;
    let _e255 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e255.y;
    let _e262 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e262.z;
    let _e269 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e269.w;
    let _e276 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e276.xy;
    main_1();
    let _e279 = gl_Position;
    let _e281 = gl_Position;
    gl_Position.z = ((_e279.z + _e281.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) cA: vec3<f32>, @location(3) cB: vec3<f32>, @location(4) aux: vec4<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    cA_1 = cA;
    cB_1 = cB;
    aux_1 = aux;
    main_2();
    let _e101 = vA;
    let _e103 = vB;
    let _e105 = vX;
    let _e107 = vViewPosition;
    let _e109 = vFogDepth;
    let _e111 = vNormal;
    let _e113 = vDirectionalShadowCoord0_;
    let _e115 = gl_Position;
    return VertexOutput(_e101, _e103, _e105, _e107, _e109, _e111, _e113, _e115);
}
