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
    u: array<vec4<f32>, 218>,
}

struct VertexOutput {
    @location(0) vViewPosition: vec3<f32>,
    @location(1) vMapUv: vec2<f32>,
    @location(2) vFogDepth: f32,
    @location(3) vNormal: vec3<f32>,
    @location(4) vDirectionalShadowCoord0_: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

const BONE: i32 = 27i;

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uBend: vec2<f32>;
var<private> mapTransform: mat3x3<f32>;
var<private> bindMatrixInverse: mat4x4<f32>;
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
var<private> skinIndex_i_1: vec4<u32>;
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

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e42 = c_1;
    let _e47 = c_1;
    let _e60 = c_1;
    let _e63 = mix((_e42.xyz / vec3(12.92f)), pow(((_e47.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e60.xyz));
    let _e64 = c_1;
    return vec4<f32>(_e63.x, _e63.y, _e63.z, _e64.w);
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

fn getBoneMatrix(i_1: f32) -> mat4x4<f32> {
    var i_2: f32;
    var b: i32;

    i_2 = i_1;
    let _e52 = i_2;
    b = (BONE + (4i * i32(_e52)));
    let _e57 = b;
    let _e59 = global.u[_e57];
    let _e60 = b;
    let _e64 = global.u[(_e60 + 1i)];
    let _e65 = b;
    let _e69 = global.u[(_e65 + 2i)];
    let _e70 = b;
    let _e74 = global.u[(_e70 + 3i)];
    return mat4x4<f32>(vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w), vec4<f32>(_e69.x, _e69.y, _e69.z, _e69.w), vec4<f32>(_e74.x, _e74.y, _e74.z, _e74.w));
}

fn main_1() {
    var objectNormal: vec3<f32>;
    var js: f32;
    var joint: mat4x4<f32>;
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
    let _e61 = skinIndex_i_1;
    js = (vec4<f32>(_e61).z / 255f);
    let _e67 = bindMatrixInverse;
    let _e68 = skinIndex_i_1;
    let _e71 = getBoneMatrix(vec4<f32>(_e68).x);
    let _e72 = js;
    let _e74 = skinIndex_i_1;
    let _e77 = getBoneMatrix(vec4<f32>(_e74).y);
    let _e79 = js;
    joint = (_e67 * ((_e71 * _e72) + (_e77 * (1f - _e79))));
    let _e85 = joint;
    let _e86 = objectNormal;
    objectNormal = (_e85 * vec4<f32>(_e86.x, _e86.y, _e86.z, 0f)).xyz;
    let _e94 = objectNormal;
    transformedNormal = _e94;
    let _e96 = normalMatrix;
    let _e97 = transformedNormal;
    transformedNormal = (_e96 * _e97);
    let _e99 = transformedNormal;
    transformedNormal = -(_e99);
    let _e101 = transformedNormal;
    vNormal = normalize(_e101);
    let _e103 = position_1;
    transformed = vec3<f32>(_e103);
    let _e106 = joint;
    let _e107 = transformed;
    transformed = (_e106 * vec4<f32>(_e107.x, _e107.y, _e107.z, 1f)).xyz;
    let _e115 = transformed;
    mvPosition = vec4<f32>(_e115.x, _e115.y, _e115.z, 1f);
    let _e122 = modelMatrix;
    let _e123 = mvPosition;
    bx = (_e122 * _e123).x;
    let _e127 = modelViewMatrix;
    let _e128 = mvPosition;
    mvPosition = (_e127 * _e128);
    let _e130 = uBend;
    if (_e130.y > 0f) {
        let _e134 = mvPosition;
        let _e136 = mvPosition;
        let _e140 = viewMatrix[2];
        let _e142 = bx;
        let _e143 = bendAt(_e142);
        let _e145 = (_e136.xyz - (_e140.xyz * _e143));
        mvPosition.x = _e145.x;
        mvPosition.y = _e145.y;
        mvPosition.z = _e145.z;
    }
    let _e153 = projectionMatrix;
    let _e154 = mvPosition;
    gl_Position = (_e153 * _e154);
    let _e156 = mvPosition;
    vViewPosition = -(_e156.xyz);
    let _e159 = transformed;
    worldPosition = vec4<f32>(_e159.x, _e159.y, _e159.z, 1f);
    let _e166 = modelMatrix;
    let _e167 = worldPosition;
    worldPosition = (_e166 * _e167);
    let _e169 = transformedNormal;
    let _e170 = viewMatrix;
    let _e171 = inverseTransformDirection(_e169, _e170);
    shadowWorldNormal = _e171;
    let _e174 = worldPosition;
    let _e175 = shadowWorldNormal;
    let _e178 = directionalLightShadows[0];
    let _e180 = (_e175 * _e178.shadowNormalBias);
    shadowWorldPosition = (_e174 + vec4<f32>(_e180.x, _e180.y, _e180.z, 0f));
    let _e190 = directionalShadowMatrix[0];
    let _e191 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e190 * _e191);
    let _e193 = mvPosition;
    vFogDepth = -(_e193.z);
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
    let _e238 = global.u[23];
    let _e241 = global.u[24];
    let _e244 = global.u[25];
    let _e247 = global.u[26];
    bindMatrixInverse = mat4x4<f32>(vec4<f32>(_e238.x, _e238.y, _e238.z, _e238.w), vec4<f32>(_e241.x, _e241.y, _e241.z, _e241.w), vec4<f32>(_e244.x, _e244.y, _e244.z, _e244.w), vec4<f32>(_e247.x, _e247.y, _e247.z, _e247.w));
    let _e273 = global.u[195];
    let _e276 = global.u[196];
    let _e279 = global.u[197];
    let _e282 = global.u[198];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e273.x, _e273.y, _e273.z, _e273.w), vec4<f32>(_e276.x, _e276.y, _e276.z, _e276.w), vec4<f32>(_e279.x, _e279.y, _e279.z, _e279.w), vec4<f32>(_e282.x, _e282.y, _e282.z, _e282.w));
    let _e309 = global.u[199];
    directionalLightShadows[0i].shadowIntensity = _e309.x;
    let _e316 = global.u[199];
    directionalLightShadows[0i].shadowBias = _e316.y;
    let _e323 = global.u[199];
    directionalLightShadows[0i].shadowNormalBias = _e323.z;
    let _e330 = global.u[199];
    directionalLightShadows[0i].shadowRadius = _e330.w;
    let _e337 = global.u[200];
    directionalLightShadows[0i].shadowMapSize = _e337.xy;
    main_1();
    let _e340 = gl_Position;
    let _e342 = gl_Position;
    gl_Position.z = ((_e340.z + _e342.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>, @location(3) skinIndex_i: vec4<u32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    skinIndex_i_1 = skinIndex_i;
    main_2();
    let _e105 = vViewPosition;
    let _e107 = vMapUv;
    let _e109 = vFogDepth;
    let _e111 = vNormal;
    let _e113 = vDirectionalShadowCoord0_;
    let _e115 = gl_Position;
    return VertexOutput(_e105, _e107, _e109, _e111, _e113, _e115);
}
