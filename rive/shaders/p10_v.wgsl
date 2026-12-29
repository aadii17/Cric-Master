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
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(5)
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
    let _e33 = x_1;
    let _e35 = x_1;
    let _e37 = x_1;
    let _e38 = x_1;
    return (sign(_e33) * log((abs(_e35) + sqrt(((_e37 * _e38) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e33 = p_1;
    let _e36 = p_1;
    return vec2<f32>(_e33.x, (1f - _e36.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e34 = x_3;
    (*i) = trunc(_e34);
    let _e36 = x_3;
    let _e37 = (*i);
    return (_e36 - _e37);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e33 = c_1;
    let _e38 = c_1;
    let _e51 = c_1;
    let _e54 = mix((_e33.xyz / vec3(12.92f)), pow(((_e38.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e51.xyz));
    let _e55 = c_1;
    return vec4<f32>(_e54.x, _e54.y, _e54.z, _e55.w);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e43 = dir_1;
    let _e49 = matrix_1;
    return normalize((vec4<f32>(_e43.x, _e43.y, _e43.z, 0f) * _e49).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e41 = x_5;
    let _e42 = uBend;
    u = ((_e41 - _e42.x) - 4f);
    let _e48 = uBend;
    let _e52 = u;
    let _e53 = u;
    let _e54 = u;
    return ((_e48.y * 0.0535f) * (_e52 + sqrt(((_e53 * _e54) + 16f))));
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

    let _e39 = mapTransform;
    let _e40 = uv_1;
    vMapUv = (_e39 * vec3<f32>(_e40.x, _e40.y, 1f)).xy;
    let _e48 = normal_1;
    objectNormal = vec3<f32>(_e48);
    let _e51 = objectNormal;
    transformedNormal = _e51;
    let _e53 = normalMatrix;
    let _e54 = transformedNormal;
    transformedNormal = (_e53 * _e54);
    let _e56 = transformedNormal;
    vNormal = normalize(_e56);
    let _e58 = position_1;
    transformed = vec3<f32>(_e58);
    let _e61 = transformed;
    mvPosition = vec4<f32>(_e61.x, _e61.y, _e61.z, 1f);
    let _e68 = modelMatrix;
    let _e69 = mvPosition;
    bx = (_e68 * _e69).x;
    let _e73 = modelViewMatrix;
    let _e74 = mvPosition;
    mvPosition = (_e73 * _e74);
    let _e76 = uBend;
    if (_e76.y > 0f) {
        let _e80 = mvPosition;
        let _e82 = mvPosition;
        let _e86 = viewMatrix[2];
        let _e88 = bx;
        let _e89 = bendAt(_e88);
        let _e91 = (_e82.xyz - (_e86.xyz * _e89));
        mvPosition.x = _e91.x;
        mvPosition.y = _e91.y;
        mvPosition.z = _e91.z;
    }
    let _e99 = projectionMatrix;
    let _e100 = mvPosition;
    gl_Position = (_e99 * _e100);
    let _e102 = mvPosition;
    vViewPosition = -(_e102.xyz);
    let _e105 = transformed;
    worldPosition = vec4<f32>(_e105.x, _e105.y, _e105.z, 1f);
    let _e112 = modelMatrix;
    let _e113 = worldPosition;
    worldPosition = (_e112 * _e113);
    let _e115 = transformedNormal;
    let _e116 = viewMatrix;
    let _e117 = inverseTransformDirection(_e115, _e116);
    shadowWorldNormal = _e117;
    let _e120 = worldPosition;
    let _e121 = shadowWorldNormal;
    let _e124 = directionalLightShadows[0];
    let _e126 = (_e121 * _e124.shadowNormalBias);
    shadowWorldPosition = (_e120 + vec4<f32>(_e126.x, _e126.y, _e126.z, 0f));
    let _e136 = directionalShadowMatrix[0];
    let _e137 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e136 * _e137);
    let _e139 = mvPosition;
    vFogDepth = -(_e139.z);
    return;
}

fn main_2() {
    let _e42 = global.u[0];
    let _e45 = global.u[1];
    let _e48 = global.u[2];
    let _e51 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w));
    let _e75 = global.u[4];
    let _e78 = global.u[5];
    let _e81 = global.u[6];
    let _e84 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e75.x, _e75.y, _e75.z, _e75.w), vec4<f32>(_e78.x, _e78.y, _e78.z, _e78.w), vec4<f32>(_e81.x, _e81.y, _e81.z, _e81.w), vec4<f32>(_e84.x, _e84.y, _e84.z, _e84.w));
    let _e108 = global.u[8];
    let _e111 = global.u[9];
    let _e114 = global.u[10];
    let _e117 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e108.x, _e108.y, _e108.z, _e108.w), vec4<f32>(_e111.x, _e111.y, _e111.z, _e111.w), vec4<f32>(_e114.x, _e114.y, _e114.z, _e114.w), vec4<f32>(_e117.x, _e117.y, _e117.z, _e117.w));
    let _e141 = global.u[12];
    let _e144 = global.u[13];
    let _e147 = global.u[14];
    let _e150 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e141.x, _e141.y, _e141.z, _e141.w), vec4<f32>(_e144.x, _e144.y, _e144.z, _e144.w), vec4<f32>(_e147.x, _e147.y, _e147.z, _e147.w), vec4<f32>(_e150.x, _e150.y, _e150.z, _e150.w));
    let _e174 = global.u[16];
    let _e175 = _e174.xyz;
    let _e178 = global.u[17];
    let _e179 = _e178.xyz;
    let _e182 = global.u[18];
    let _e183 = _e182.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e175.x, _e175.y, _e175.z), vec3<f32>(_e179.x, _e179.y, _e179.z), vec3<f32>(_e183.x, _e183.y, _e183.z));
    let _e199 = global.u[19];
    uBend = _e199.xy;
    let _e203 = global.u[20];
    let _e204 = _e203.xyz;
    let _e207 = global.u[21];
    let _e208 = _e207.xyz;
    let _e211 = global.u[22];
    let _e212 = _e211.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e204.x, _e204.y, _e204.z), vec3<f32>(_e208.x, _e208.y, _e208.z), vec3<f32>(_e212.x, _e212.y, _e212.z));
    let _e230 = global.u[23];
    let _e233 = global.u[24];
    let _e236 = global.u[25];
    let _e239 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e230.x, _e230.y, _e230.z, _e230.w), vec4<f32>(_e233.x, _e233.y, _e233.z, _e233.w), vec4<f32>(_e236.x, _e236.y, _e236.z, _e236.w), vec4<f32>(_e239.x, _e239.y, _e239.z, _e239.w));
    let _e266 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e266.x;
    let _e273 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e273.y;
    let _e280 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e280.z;
    let _e287 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e287.w;
    let _e294 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e294.xy;
    main_1();
    let _e297 = gl_Position;
    let _e299 = gl_Position;
    gl_Position.z = ((_e297.z + _e299.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e83 = vViewPosition;
    let _e85 = vMapUv;
    let _e87 = vFogDepth;
    let _e89 = vNormal;
    let _e91 = vDirectionalShadowCoord0_;
    let _e93 = gl_Position;
    return VertexOutput(_e83, _e85, _e87, _e89, _e91, _e93);
}
