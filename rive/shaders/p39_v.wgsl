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
var<private> ld: vec2<f32>;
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
var<private> uTurf: array<vec3<f32>, 6>;
var<private> lo: vec2<f32>;
@group(1) @binding(0)
var T_gt: texture_2d<f32>;
@group(1) @binding(1)
var S_gt: sampler;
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
    let _e52 = dir_1;
    let _e58 = matrix_1;
    return normalize((vec4<f32>(_e52.x, _e52.y, _e52.z, 0f) * _e58).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e50 = x_5;
    let _e51 = uBend;
    u = ((_e50 - _e51.x) - 4f);
    let _e57 = uBend;
    let _e61 = u;
    let _e62 = u;
    let _e63 = u;
    return ((_e57.y * 0.0535f) * (_e61 + sqrt(((_e62 * _e63) + 16f))));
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

    let _e48 = mapTransform;
    let _e49 = uv_1;
    vMapUv = (_e48 * vec3<f32>(_e49.x, _e49.y, 1f)).xy;
    let _e57 = normal_1;
    objectNormal = vec3<f32>(_e57);
    let _e60 = objectNormal;
    transformedNormal = _e60;
    let _e62 = normalMatrix;
    let _e63 = transformedNormal;
    transformedNormal = (_e62 * _e63);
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
    let _e51 = global.u[0];
    let _e54 = global.u[1];
    let _e57 = global.u[2];
    let _e60 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w));
    let _e84 = global.u[4];
    let _e87 = global.u[5];
    let _e90 = global.u[6];
    let _e93 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w), vec4<f32>(_e87.x, _e87.y, _e87.z, _e87.w), vec4<f32>(_e90.x, _e90.y, _e90.z, _e90.w), vec4<f32>(_e93.x, _e93.y, _e93.z, _e93.w));
    let _e117 = global.u[8];
    let _e120 = global.u[9];
    let _e123 = global.u[10];
    let _e126 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e117.x, _e117.y, _e117.z, _e117.w), vec4<f32>(_e120.x, _e120.y, _e120.z, _e120.w), vec4<f32>(_e123.x, _e123.y, _e123.z, _e123.w), vec4<f32>(_e126.x, _e126.y, _e126.z, _e126.w));
    let _e150 = global.u[12];
    let _e153 = global.u[13];
    let _e156 = global.u[14];
    let _e159 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e150.x, _e150.y, _e150.z, _e150.w), vec4<f32>(_e153.x, _e153.y, _e153.z, _e153.w), vec4<f32>(_e156.x, _e156.y, _e156.z, _e156.w), vec4<f32>(_e159.x, _e159.y, _e159.z, _e159.w));
    let _e183 = global.u[16];
    let _e184 = _e183.xyz;
    let _e187 = global.u[17];
    let _e188 = _e187.xyz;
    let _e191 = global.u[18];
    let _e192 = _e191.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e184.x, _e184.y, _e184.z), vec3<f32>(_e188.x, _e188.y, _e188.z), vec3<f32>(_e192.x, _e192.y, _e192.z));
    let _e208 = global.u[19];
    uBend = _e208.xy;
    let _e212 = global.u[20];
    let _e213 = _e212.xyz;
    let _e216 = global.u[21];
    let _e217 = _e216.xyz;
    let _e220 = global.u[22];
    let _e221 = _e220.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e213.x, _e213.y, _e213.z), vec3<f32>(_e217.x, _e217.y, _e217.z), vec3<f32>(_e221.x, _e221.y, _e221.z));
    let _e239 = global.u[23];
    let _e242 = global.u[24];
    let _e245 = global.u[25];
    let _e248 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e239.x, _e239.y, _e239.z, _e239.w), vec4<f32>(_e242.x, _e242.y, _e242.z, _e242.w), vec4<f32>(_e245.x, _e245.y, _e245.z, _e245.w), vec4<f32>(_e248.x, _e248.y, _e248.z, _e248.w));
    let _e275 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e275.x;
    let _e282 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e282.y;
    let _e289 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e289.z;
    let _e296 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e296.w;
    let _e303 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e303.xy;
    main_1();
    let _e306 = gl_Position;
    let _e308 = gl_Position;
    gl_Position.z = ((_e306.z + _e308.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e101 = vViewPosition;
    let _e103 = vMapUv;
    let _e105 = vFogDepth;
    let _e107 = vNormal;
    let _e109 = vDirectionalShadowCoord0_;
    let _e111 = gl_Position;
    return VertexOutput(_e101, _e103, _e105, _e107, _e109, _e111);
}
