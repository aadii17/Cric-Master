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
    @location(0) vViewPosition: vec3<f32>,
    @location(1) vMapUv: vec2<f32>,
    @location(2) vFogDepth: f32,
    @location(3) vNormal: vec3<f32>,
    @location(4) vDirectionalShadowCoord0_: vec4<f32>,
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
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(3)
var S_uShadeMap: sampler;
@group(1) @binding(4)
var T_uTree: texture_2d<f32>;
@group(1) @binding(5)
var S_uTree: sampler;
@group(1) @binding(6)
var T_uGlade: texture_2d<f32>;
@group(1) @binding(7)
var S_uGlade: sampler;
@group(2) @binding(0)
var T_directionalShadowMap: texture_2d<f32>;
@group(2) @binding(1)
var S_directionalShadowMap: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e37 = x_1;
    let _e39 = x_1;
    let _e41 = x_1;
    let _e42 = x_1;
    return (sign(_e37) * log((abs(_e39) + sqrt(((_e41 * _e42) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e37 = p_1;
    let _e40 = p_1;
    return vec2<f32>(_e37.x, (1f - _e40.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e38 = x_3;
    (*i) = trunc(_e38);
    let _e40 = x_3;
    let _e41 = (*i);
    return (_e40 - _e41);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e37 = c_1;
    let _e42 = c_1;
    let _e55 = c_1;
    let _e58 = mix((_e37.xyz / vec3(12.92f)), pow(((_e42.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e55.xyz));
    let _e59 = c_1;
    return vec4<f32>(_e58.x, _e58.y, _e58.z, _e59.w);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e47 = dir_1;
    let _e53 = matrix_1;
    return normalize((vec4<f32>(_e47.x, _e47.y, _e47.z, 0f) * _e53).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e45 = x_5;
    let _e46 = uBend;
    u = ((_e45 - _e46.x) - 4f);
    let _e52 = uBend;
    let _e56 = u;
    let _e57 = u;
    let _e58 = u;
    return ((_e52.y * 0.0535f) * (_e56 + sqrt(((_e57 * _e58) + 16f))));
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

    let _e43 = mapTransform;
    let _e44 = uv_1;
    vMapUv = (_e43 * vec3<f32>(_e44.x, _e44.y, 1f)).xy;
    let _e52 = normal_1;
    objectNormal = vec3<f32>(_e52);
    let _e55 = objectNormal;
    transformedNormal = _e55;
    let _e57 = normalMatrix;
    let _e58 = transformedNormal;
    transformedNormal = (_e57 * _e58);
    let _e60 = transformedNormal;
    vNormal = normalize(_e60);
    let _e62 = position_1;
    transformed = vec3<f32>(_e62);
    let _e65 = transformed;
    mvPosition = vec4<f32>(_e65.x, _e65.y, _e65.z, 1f);
    let _e72 = modelMatrix;
    let _e73 = mvPosition;
    bx = (_e72 * _e73).x;
    let _e77 = modelViewMatrix;
    let _e78 = mvPosition;
    mvPosition = (_e77 * _e78);
    let _e80 = uBend;
    if (_e80.y > 0f) {
        let _e84 = mvPosition;
        let _e86 = mvPosition;
        let _e90 = viewMatrix[2];
        let _e92 = bx;
        let _e93 = bendAt(_e92);
        let _e95 = (_e86.xyz - (_e90.xyz * _e93));
        mvPosition.x = _e95.x;
        mvPosition.y = _e95.y;
        mvPosition.z = _e95.z;
    }
    let _e103 = projectionMatrix;
    let _e104 = mvPosition;
    gl_Position = (_e103 * _e104);
    let _e106 = mvPosition;
    vViewPosition = -(_e106.xyz);
    let _e109 = transformed;
    worldPosition = vec4<f32>(_e109.x, _e109.y, _e109.z, 1f);
    let _e116 = modelMatrix;
    let _e117 = worldPosition;
    worldPosition = (_e116 * _e117);
    let _e119 = transformedNormal;
    let _e120 = viewMatrix;
    let _e121 = inverseTransformDirection(_e119, _e120);
    shadowWorldNormal = _e121;
    let _e124 = worldPosition;
    let _e125 = shadowWorldNormal;
    let _e128 = directionalLightShadows[0];
    let _e130 = (_e125 * _e128.shadowNormalBias);
    shadowWorldPosition = (_e124 + vec4<f32>(_e130.x, _e130.y, _e130.z, 0f));
    let _e140 = directionalShadowMatrix[0];
    let _e141 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e140 * _e141);
    let _e143 = mvPosition;
    vFogDepth = -(_e143.z);
    return;
}

fn main_2() {
    let _e46 = global.u[0];
    let _e49 = global.u[1];
    let _e52 = global.u[2];
    let _e55 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w), vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w));
    let _e79 = global.u[4];
    let _e82 = global.u[5];
    let _e85 = global.u[6];
    let _e88 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e79.x, _e79.y, _e79.z, _e79.w), vec4<f32>(_e82.x, _e82.y, _e82.z, _e82.w), vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w));
    let _e112 = global.u[8];
    let _e115 = global.u[9];
    let _e118 = global.u[10];
    let _e121 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e112.x, _e112.y, _e112.z, _e112.w), vec4<f32>(_e115.x, _e115.y, _e115.z, _e115.w), vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w));
    let _e145 = global.u[12];
    let _e148 = global.u[13];
    let _e151 = global.u[14];
    let _e154 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e145.x, _e145.y, _e145.z, _e145.w), vec4<f32>(_e148.x, _e148.y, _e148.z, _e148.w), vec4<f32>(_e151.x, _e151.y, _e151.z, _e151.w), vec4<f32>(_e154.x, _e154.y, _e154.z, _e154.w));
    let _e178 = global.u[16];
    let _e179 = _e178.xyz;
    let _e182 = global.u[17];
    let _e183 = _e182.xyz;
    let _e186 = global.u[18];
    let _e187 = _e186.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e179.x, _e179.y, _e179.z), vec3<f32>(_e183.x, _e183.y, _e183.z), vec3<f32>(_e187.x, _e187.y, _e187.z));
    let _e203 = global.u[19];
    uBend = _e203.xy;
    let _e207 = global.u[20];
    let _e208 = _e207.xyz;
    let _e211 = global.u[21];
    let _e212 = _e211.xyz;
    let _e215 = global.u[22];
    let _e216 = _e215.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e208.x, _e208.y, _e208.z), vec3<f32>(_e212.x, _e212.y, _e212.z), vec3<f32>(_e216.x, _e216.y, _e216.z));
    let _e234 = global.u[23];
    let _e237 = global.u[24];
    let _e240 = global.u[25];
    let _e243 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e234.x, _e234.y, _e234.z, _e234.w), vec4<f32>(_e237.x, _e237.y, _e237.z, _e237.w), vec4<f32>(_e240.x, _e240.y, _e240.z, _e240.w), vec4<f32>(_e243.x, _e243.y, _e243.z, _e243.w));
    let _e270 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e270.x;
    let _e277 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e277.y;
    let _e284 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e284.z;
    let _e291 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e291.w;
    let _e298 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e298.xy;
    main_1();
    let _e301 = gl_Position;
    let _e303 = gl_Position;
    gl_Position.z = ((_e301.z + _e303.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e91 = vViewPosition;
    let _e93 = vMapUv;
    let _e95 = vFogDepth;
    let _e97 = vNormal;
    let _e99 = vDirectionalShadowCoord0_;
    let _e101 = gl_Position;
    return VertexOutput(_e91, _e93, _e95, _e97, _e99, _e101);
}
