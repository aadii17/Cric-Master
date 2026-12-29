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
    u: array<vec4<f32>, 50>,
}

struct VertexOutput {
    @location(0) gw: vec2<f32>,
    @location(1) vViewPosition: vec3<f32>,
    @location(2) vMapUv: vec2<f32>,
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
var<private> directionalShadowMatrix: array<mat4x4<f32>, 1>;
var<private> directionalLightShadows: array<DirectionalLightShadow, 1>;
var<private> cameraPosition: vec3<f32>;
var<private> isOrthographic: i32;
var<private> uC: array<vec3<f32>, 4>;
var<private> uS: array<vec3<f32>, 3>;
var<private> uW: array<vec3<f32>, 1>;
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
var T_gr: texture_2d<f32>;
@group(1) @binding(1)
var S_gr: sampler;
@group(1) @binding(2)
var T_map: texture_2d<f32>;
@group(1) @binding(3)
var S_map: sampler;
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
var<private> gw: vec2<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e42 = x_1;
    let _e44 = x_1;
    let _e46 = x_1;
    let _e47 = x_1;
    return (sign(_e42) * log((abs(_e44) + sqrt(((_e46 * _e47) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e42 = p_1;
    let _e45 = p_1;
    return vec2<f32>(_e42.x, (1f - _e45.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e43 = x_3;
    (*i) = trunc(_e43);
    let _e45 = x_3;
    let _e46 = (*i);
    return (_e45 - _e46);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e53 = dir_1;
    let _e59 = matrix_1;
    return normalize((vec4<f32>(_e53.x, _e53.y, _e53.z, 0f) * _e59).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e51 = x_5;
    let _e52 = uBend;
    u = ((_e51 - _e52.x) - 4f);
    let _e58 = uBend;
    let _e62 = u;
    let _e63 = u;
    let _e64 = u;
    return ((_e58.y * 0.0535f) * (_e62 + sqrt(((_e63 * _e64) + 16f))));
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

    let _e49 = mapTransform;
    let _e50 = uv_1;
    vMapUv = (_e49 * vec3<f32>(_e50.x, _e50.y, 1f)).xy;
    let _e58 = normal_1;
    objectNormal = vec3<f32>(_e58);
    let _e61 = objectNormal;
    transformedNormal = _e61;
    let _e63 = normalMatrix;
    let _e64 = transformedNormal;
    transformedNormal = (_e63 * _e64);
    let _e66 = transformedNormal;
    vNormal = normalize(_e66);
    let _e68 = position_1;
    transformed = vec3<f32>(_e68);
    let _e71 = position_1;
    gw = _e71.xy;
    let _e73 = transformed;
    mvPosition = vec4<f32>(_e73.x, _e73.y, _e73.z, 1f);
    let _e80 = modelMatrix;
    let _e81 = mvPosition;
    bx = (_e80 * _e81).x;
    let _e85 = modelViewMatrix;
    let _e86 = mvPosition;
    mvPosition = (_e85 * _e86);
    let _e88 = uBend;
    if (_e88.y > 0f) {
        let _e92 = mvPosition;
        let _e94 = mvPosition;
        let _e98 = viewMatrix[2];
        let _e100 = bx;
        let _e101 = bendAt(_e100);
        let _e103 = (_e94.xyz - (_e98.xyz * _e101));
        mvPosition.x = _e103.x;
        mvPosition.y = _e103.y;
        mvPosition.z = _e103.z;
    }
    let _e111 = projectionMatrix;
    let _e112 = mvPosition;
    gl_Position = (_e111 * _e112);
    let _e114 = mvPosition;
    vViewPosition = -(_e114.xyz);
    let _e117 = transformed;
    worldPosition = vec4<f32>(_e117.x, _e117.y, _e117.z, 1f);
    let _e124 = modelMatrix;
    let _e125 = worldPosition;
    worldPosition = (_e124 * _e125);
    let _e127 = transformedNormal;
    let _e128 = viewMatrix;
    let _e129 = inverseTransformDirection(_e127, _e128);
    shadowWorldNormal = _e129;
    let _e132 = worldPosition;
    let _e133 = shadowWorldNormal;
    let _e136 = directionalLightShadows[0];
    let _e138 = (_e133 * _e136.shadowNormalBias);
    shadowWorldPosition = (_e132 + vec4<f32>(_e138.x, _e138.y, _e138.z, 0f));
    let _e148 = directionalShadowMatrix[0];
    let _e149 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e148 * _e149);
    let _e151 = mvPosition;
    vFogDepth = -(_e151.z);
    return;
}

fn main_2() {
    let _e52 = global.u[0];
    let _e55 = global.u[1];
    let _e58 = global.u[2];
    let _e61 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w));
    let _e85 = global.u[4];
    let _e88 = global.u[5];
    let _e91 = global.u[6];
    let _e94 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e85.x, _e85.y, _e85.z, _e85.w), vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w));
    let _e118 = global.u[8];
    let _e121 = global.u[9];
    let _e124 = global.u[10];
    let _e127 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e118.x, _e118.y, _e118.z, _e118.w), vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w));
    let _e151 = global.u[12];
    let _e154 = global.u[13];
    let _e157 = global.u[14];
    let _e160 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e151.x, _e151.y, _e151.z, _e151.w), vec4<f32>(_e154.x, _e154.y, _e154.z, _e154.w), vec4<f32>(_e157.x, _e157.y, _e157.z, _e157.w), vec4<f32>(_e160.x, _e160.y, _e160.z, _e160.w));
    let _e184 = global.u[16];
    let _e185 = _e184.xyz;
    let _e188 = global.u[17];
    let _e189 = _e188.xyz;
    let _e192 = global.u[18];
    let _e193 = _e192.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e185.x, _e185.y, _e185.z), vec3<f32>(_e189.x, _e189.y, _e189.z), vec3<f32>(_e193.x, _e193.y, _e193.z));
    let _e209 = global.u[19];
    uBend = _e209.xy;
    let _e213 = global.u[20];
    let _e214 = _e213.xyz;
    let _e217 = global.u[21];
    let _e218 = _e217.xyz;
    let _e221 = global.u[22];
    let _e222 = _e221.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e214.x, _e214.y, _e214.z), vec3<f32>(_e218.x, _e218.y, _e218.z), vec3<f32>(_e222.x, _e222.y, _e222.z));
    let _e240 = global.u[23];
    let _e243 = global.u[24];
    let _e246 = global.u[25];
    let _e249 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e240.x, _e240.y, _e240.z, _e240.w), vec4<f32>(_e243.x, _e243.y, _e243.z, _e243.w), vec4<f32>(_e246.x, _e246.y, _e246.z, _e246.w), vec4<f32>(_e249.x, _e249.y, _e249.z, _e249.w));
    let _e276 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e276.x;
    let _e283 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e283.y;
    let _e290 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e290.z;
    let _e297 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e297.w;
    let _e304 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e304.xy;
    main_1();
    let _e307 = gl_Position;
    let _e309 = gl_Position;
    gl_Position.z = ((_e307.z + _e309.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e103 = gw;
    let _e105 = vViewPosition;
    let _e107 = vMapUv;
    let _e109 = vFogDepth;
    let _e111 = vNormal;
    let _e113 = vDirectionalShadowCoord0_;
    let _e115 = gl_Position;
    return VertexOutput(_e103, _e105, _e107, _e109, _e111, _e113, _e115);
}
