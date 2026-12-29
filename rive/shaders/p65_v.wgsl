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
    u: array<vec4<f32>, 46>,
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
var<private> uLit: vec3<f32>;
var<private> uShd: vec3<f32>;
var<private> uRimC: vec3<f32>;
var<private> uRim: f32;
var<private> diffuse: vec3<f32>;
var<private> emissive: vec3<f32>;
var<private> opacity: f32;
var<private> alphaTest: f32;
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
var T_gradientMap: texture_2d<f32>;
@group(1) @binding(3)
var S_gradientMap: sampler;
@group(1) @binding(4)
var T_uTree: texture_2d<f32>;
@group(1) @binding(5)
var S_uTree: sampler;
@group(1) @binding(6)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(7)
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

    let _e46 = mapTransform;
    let _e47 = uv_1;
    vMapUv = (_e46 * vec3<f32>(_e47.x, _e47.y, 1f)).xy;
    let _e55 = normal_1;
    objectNormal = vec3<f32>(_e55);
    let _e58 = objectNormal;
    transformedNormal = _e58;
    let _e60 = normalMatrix;
    let _e61 = transformedNormal;
    transformedNormal = (_e60 * _e61);
    let _e63 = transformedNormal;
    transformedNormal = -(_e63);
    let _e65 = transformedNormal;
    vNormal = normalize(_e65);
    let _e67 = position_1;
    transformed = vec3<f32>(_e67);
    let _e70 = transformed;
    mvPosition = vec4<f32>(_e70.x, _e70.y, _e70.z, 1f);
    let _e77 = modelMatrix;
    let _e78 = mvPosition;
    bx = (_e77 * _e78).x;
    let _e82 = modelViewMatrix;
    let _e83 = mvPosition;
    mvPosition = (_e82 * _e83);
    let _e85 = uBend;
    if (_e85.y > 0f) {
        let _e89 = mvPosition;
        let _e91 = mvPosition;
        let _e95 = viewMatrix[2];
        let _e97 = bx;
        let _e98 = bendAt(_e97);
        let _e100 = (_e91.xyz - (_e95.xyz * _e98));
        mvPosition.x = _e100.x;
        mvPosition.y = _e100.y;
        mvPosition.z = _e100.z;
    }
    let _e108 = projectionMatrix;
    let _e109 = mvPosition;
    gl_Position = (_e108 * _e109);
    let _e111 = mvPosition;
    vViewPosition = -(_e111.xyz);
    let _e114 = transformed;
    worldPosition = vec4<f32>(_e114.x, _e114.y, _e114.z, 1f);
    let _e121 = modelMatrix;
    let _e122 = worldPosition;
    worldPosition = (_e121 * _e122);
    let _e124 = transformedNormal;
    let _e125 = viewMatrix;
    let _e126 = inverseTransformDirection(_e124, _e125);
    shadowWorldNormal = _e126;
    let _e129 = worldPosition;
    let _e130 = shadowWorldNormal;
    let _e133 = directionalLightShadows[0];
    let _e135 = (_e130 * _e133.shadowNormalBias);
    shadowWorldPosition = (_e129 + vec4<f32>(_e135.x, _e135.y, _e135.z, 0f));
    let _e145 = directionalShadowMatrix[0];
    let _e146 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e145 * _e146);
    let _e148 = mvPosition;
    vFogDepth = -(_e148.z);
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
    let _e210 = global.u[20];
    let _e211 = _e210.xyz;
    let _e214 = global.u[21];
    let _e215 = _e214.xyz;
    let _e218 = global.u[22];
    let _e219 = _e218.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e211.x, _e211.y, _e211.z), vec3<f32>(_e215.x, _e215.y, _e215.z), vec3<f32>(_e219.x, _e219.y, _e219.z));
    let _e237 = global.u[23];
    let _e240 = global.u[24];
    let _e243 = global.u[25];
    let _e246 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e237.x, _e237.y, _e237.z, _e237.w), vec4<f32>(_e240.x, _e240.y, _e240.z, _e240.w), vec4<f32>(_e243.x, _e243.y, _e243.z, _e243.w), vec4<f32>(_e246.x, _e246.y, _e246.z, _e246.w));
    let _e273 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e273.x;
    let _e280 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e280.y;
    let _e287 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e287.z;
    let _e294 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e294.w;
    let _e301 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e301.xy;
    main_1();
    let _e304 = gl_Position;
    let _e306 = gl_Position;
    gl_Position.z = ((_e304.z + _e306.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e97 = vViewPosition;
    let _e99 = vMapUv;
    let _e101 = vFogDepth;
    let _e103 = vNormal;
    let _e105 = vDirectionalShadowCoord0_;
    let _e107 = gl_Position;
    return VertexOutput(_e97, _e99, _e101, _e103, _e105, _e107);
}
