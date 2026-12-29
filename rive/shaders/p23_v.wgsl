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
    u: array<vec4<f32>, 43>,
}

struct VertexOutput {
    @location(0) vB: vec2<f32>,
    @location(1) vViewPosition: vec3<f32>,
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
var<private> directionalShadowMatrix: array<mat4x4<f32>, 1>;
var<private> directionalLightShadows: array<DirectionalLightShadow, 1>;
var<private> cameraPosition: vec3<f32>;
var<private> isOrthographic: i32;
var<private> uR: array<vec3<f32>, 4>;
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
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(1)
var S_uShadeMap: sampler;
@group(1) @binding(2)
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_uGlade: texture_2d<f32>;
@group(1) @binding(5)
var S_uGlade: sampler;
@group(1) @binding(6)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(7)
var S_directionalShadowMap: sampler;
var<private> position_1: vec3<f32>;
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> vB: vec2<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e35 = x_1;
    let _e37 = x_1;
    let _e39 = x_1;
    let _e40 = x_1;
    return (sign(_e35) * log((abs(_e37) + sqrt(((_e39 * _e40) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e35 = p_1;
    let _e38 = p_1;
    return vec2<f32>(_e35.x, (1f - _e38.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e36 = x_3;
    (*i) = trunc(_e36);
    let _e38 = x_3;
    let _e39 = (*i);
    return (_e38 - _e39);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e45 = dir_1;
    let _e51 = matrix_1;
    return normalize((vec4<f32>(_e45.x, _e45.y, _e45.z, 0f) * _e51).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e43 = x_5;
    let _e44 = uBend;
    u = ((_e43 - _e44.x) - 4f);
    let _e50 = uBend;
    let _e54 = u;
    let _e55 = u;
    let _e56 = u;
    return ((_e50.y * 0.0535f) * (_e54 + sqrt(((_e55 * _e56) + 16f))));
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

    let _e41 = normal_1;
    objectNormal = vec3<f32>(_e41);
    let _e44 = objectNormal;
    transformedNormal = _e44;
    let _e46 = normalMatrix;
    let _e47 = transformedNormal;
    transformedNormal = (_e46 * _e47);
    let _e49 = transformedNormal;
    vNormal = normalize(_e49);
    let _e51 = position_1;
    transformed = vec3<f32>(_e51);
    let _e54 = uv_1;
    vB = _e54;
    let _e55 = transformed;
    mvPosition = vec4<f32>(_e55.x, _e55.y, _e55.z, 1f);
    let _e62 = modelMatrix;
    let _e63 = mvPosition;
    bx = (_e62 * _e63).x;
    let _e67 = modelViewMatrix;
    let _e68 = mvPosition;
    mvPosition = (_e67 * _e68);
    let _e70 = uBend;
    if (_e70.y > 0f) {
        let _e74 = mvPosition;
        let _e76 = mvPosition;
        let _e80 = viewMatrix[2];
        let _e82 = bx;
        let _e83 = bendAt(_e82);
        let _e85 = (_e76.xyz - (_e80.xyz * _e83));
        mvPosition.x = _e85.x;
        mvPosition.y = _e85.y;
        mvPosition.z = _e85.z;
    }
    let _e93 = projectionMatrix;
    let _e94 = mvPosition;
    gl_Position = (_e93 * _e94);
    let _e96 = mvPosition;
    vViewPosition = -(_e96.xyz);
    let _e99 = transformed;
    worldPosition = vec4<f32>(_e99.x, _e99.y, _e99.z, 1f);
    let _e106 = modelMatrix;
    let _e107 = worldPosition;
    worldPosition = (_e106 * _e107);
    let _e109 = transformedNormal;
    let _e110 = viewMatrix;
    let _e111 = inverseTransformDirection(_e109, _e110);
    shadowWorldNormal = _e111;
    let _e114 = worldPosition;
    let _e115 = shadowWorldNormal;
    let _e118 = directionalLightShadows[0];
    let _e120 = (_e115 * _e118.shadowNormalBias);
    shadowWorldPosition = (_e114 + vec4<f32>(_e120.x, _e120.y, _e120.z, 0f));
    let _e130 = directionalShadowMatrix[0];
    let _e131 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e130 * _e131);
    let _e133 = mvPosition;
    vFogDepth = -(_e133.z);
    return;
}

fn main_2() {
    let _e44 = global.u[0];
    let _e47 = global.u[1];
    let _e50 = global.u[2];
    let _e53 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w));
    let _e77 = global.u[4];
    let _e80 = global.u[5];
    let _e83 = global.u[6];
    let _e86 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e77.x, _e77.y, _e77.z, _e77.w), vec4<f32>(_e80.x, _e80.y, _e80.z, _e80.w), vec4<f32>(_e83.x, _e83.y, _e83.z, _e83.w), vec4<f32>(_e86.x, _e86.y, _e86.z, _e86.w));
    let _e110 = global.u[8];
    let _e113 = global.u[9];
    let _e116 = global.u[10];
    let _e119 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e110.x, _e110.y, _e110.z, _e110.w), vec4<f32>(_e113.x, _e113.y, _e113.z, _e113.w), vec4<f32>(_e116.x, _e116.y, _e116.z, _e116.w), vec4<f32>(_e119.x, _e119.y, _e119.z, _e119.w));
    let _e143 = global.u[12];
    let _e146 = global.u[13];
    let _e149 = global.u[14];
    let _e152 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e143.x, _e143.y, _e143.z, _e143.w), vec4<f32>(_e146.x, _e146.y, _e146.z, _e146.w), vec4<f32>(_e149.x, _e149.y, _e149.z, _e149.w), vec4<f32>(_e152.x, _e152.y, _e152.z, _e152.w));
    let _e176 = global.u[16];
    let _e177 = _e176.xyz;
    let _e180 = global.u[17];
    let _e181 = _e180.xyz;
    let _e184 = global.u[18];
    let _e185 = _e184.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e177.x, _e177.y, _e177.z), vec3<f32>(_e181.x, _e181.y, _e181.z), vec3<f32>(_e185.x, _e185.y, _e185.z));
    let _e201 = global.u[19];
    uBend = _e201.xy;
    let _e207 = global.u[20];
    let _e210 = global.u[21];
    let _e213 = global.u[22];
    let _e216 = global.u[23];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e207.x, _e207.y, _e207.z, _e207.w), vec4<f32>(_e210.x, _e210.y, _e210.z, _e210.w), vec4<f32>(_e213.x, _e213.y, _e213.z, _e213.w), vec4<f32>(_e216.x, _e216.y, _e216.z, _e216.w));
    let _e243 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e243.x;
    let _e250 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e250.y;
    let _e257 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e257.z;
    let _e264 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e264.w;
    let _e271 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e271.xy;
    main_1();
    let _e274 = gl_Position;
    let _e276 = gl_Position;
    gl_Position.z = ((_e274.z + _e276.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    main_2();
    let _e87 = vB;
    let _e89 = vViewPosition;
    let _e91 = vFogDepth;
    let _e93 = vNormal;
    let _e95 = vDirectionalShadowCoord0_;
    let _e97 = gl_Position;
    return VertexOutput(_e87, _e89, _e91, _e93, _e95, _e97);
}
