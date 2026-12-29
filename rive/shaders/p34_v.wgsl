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
    u: array<vec4<f32>, 39>,
}

struct VertexOutput {
    @location(0) vViewPosition: vec3<f32>,
    @location(1) vFogDepth: f32,
    @location(2) vNormal: vec3<f32>,
    @location(3) vDirectionalShadowCoord0_: vec4<f32>,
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
var<private> vViewPosition: vec3<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e32 = x_1;
    let _e34 = x_1;
    let _e36 = x_1;
    let _e37 = x_1;
    return (sign(_e32) * log((abs(_e34) + sqrt(((_e36 * _e37) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e32 = p_1;
    let _e35 = p_1;
    return vec2<f32>(_e32.x, (1f - _e35.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e33 = x_3;
    (*i) = trunc(_e33);
    let _e35 = x_3;
    let _e36 = (*i);
    return (_e35 - _e36);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e40 = dir_1;
    let _e46 = matrix_1;
    return normalize((vec4<f32>(_e40.x, _e40.y, _e40.z, 0f) * _e46).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e38 = x_5;
    let _e39 = uBend;
    u = ((_e38 - _e39.x) - 4f);
    let _e45 = uBend;
    let _e49 = u;
    let _e50 = u;
    let _e51 = u;
    return ((_e45.y * 0.0535f) * (_e49 + sqrt(((_e50 * _e51) + 16f))));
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

    let _e36 = normal_1;
    objectNormal = vec3<f32>(_e36);
    let _e39 = objectNormal;
    transformedNormal = _e39;
    let _e41 = normalMatrix;
    let _e42 = transformedNormal;
    transformedNormal = (_e41 * _e42);
    let _e44 = transformedNormal;
    vNormal = normalize(_e44);
    let _e46 = position_1;
    transformed = vec3<f32>(_e46);
    let _e49 = transformed;
    mvPosition = vec4<f32>(_e49.x, _e49.y, _e49.z, 1f);
    let _e56 = modelMatrix;
    let _e57 = mvPosition;
    bx = (_e56 * _e57).x;
    let _e61 = modelViewMatrix;
    let _e62 = mvPosition;
    mvPosition = (_e61 * _e62);
    let _e64 = uBend;
    if (_e64.y > 0f) {
        let _e68 = mvPosition;
        let _e70 = mvPosition;
        let _e74 = viewMatrix[2];
        let _e76 = bx;
        let _e77 = bendAt(_e76);
        let _e79 = (_e70.xyz - (_e74.xyz * _e77));
        mvPosition.x = _e79.x;
        mvPosition.y = _e79.y;
        mvPosition.z = _e79.z;
    }
    let _e87 = projectionMatrix;
    let _e88 = mvPosition;
    gl_Position = (_e87 * _e88);
    let _e90 = mvPosition;
    vViewPosition = -(_e90.xyz);
    let _e93 = transformed;
    worldPosition = vec4<f32>(_e93.x, _e93.y, _e93.z, 1f);
    let _e100 = modelMatrix;
    let _e101 = worldPosition;
    worldPosition = (_e100 * _e101);
    let _e103 = transformedNormal;
    let _e104 = viewMatrix;
    let _e105 = inverseTransformDirection(_e103, _e104);
    shadowWorldNormal = _e105;
    let _e108 = worldPosition;
    let _e109 = shadowWorldNormal;
    let _e112 = directionalLightShadows[0];
    let _e114 = (_e109 * _e112.shadowNormalBias);
    shadowWorldPosition = (_e108 + vec4<f32>(_e114.x, _e114.y, _e114.z, 0f));
    let _e124 = directionalShadowMatrix[0];
    let _e125 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e124 * _e125);
    let _e127 = mvPosition;
    vFogDepth = -(_e127.z);
    return;
}

fn main_2() {
    let _e39 = global.u[0];
    let _e42 = global.u[1];
    let _e45 = global.u[2];
    let _e48 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e39.x, _e39.y, _e39.z, _e39.w), vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w));
    let _e72 = global.u[4];
    let _e75 = global.u[5];
    let _e78 = global.u[6];
    let _e81 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e72.x, _e72.y, _e72.z, _e72.w), vec4<f32>(_e75.x, _e75.y, _e75.z, _e75.w), vec4<f32>(_e78.x, _e78.y, _e78.z, _e78.w), vec4<f32>(_e81.x, _e81.y, _e81.z, _e81.w));
    let _e105 = global.u[8];
    let _e108 = global.u[9];
    let _e111 = global.u[10];
    let _e114 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e105.x, _e105.y, _e105.z, _e105.w), vec4<f32>(_e108.x, _e108.y, _e108.z, _e108.w), vec4<f32>(_e111.x, _e111.y, _e111.z, _e111.w), vec4<f32>(_e114.x, _e114.y, _e114.z, _e114.w));
    let _e138 = global.u[12];
    let _e141 = global.u[13];
    let _e144 = global.u[14];
    let _e147 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e138.x, _e138.y, _e138.z, _e138.w), vec4<f32>(_e141.x, _e141.y, _e141.z, _e141.w), vec4<f32>(_e144.x, _e144.y, _e144.z, _e144.w), vec4<f32>(_e147.x, _e147.y, _e147.z, _e147.w));
    let _e171 = global.u[16];
    let _e172 = _e171.xyz;
    let _e175 = global.u[17];
    let _e176 = _e175.xyz;
    let _e179 = global.u[18];
    let _e180 = _e179.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e172.x, _e172.y, _e172.z), vec3<f32>(_e176.x, _e176.y, _e176.z), vec3<f32>(_e180.x, _e180.y, _e180.z));
    let _e196 = global.u[19];
    uBend = _e196.xy;
    let _e202 = global.u[20];
    let _e205 = global.u[21];
    let _e208 = global.u[22];
    let _e211 = global.u[23];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e202.x, _e202.y, _e202.z, _e202.w), vec4<f32>(_e205.x, _e205.y, _e205.z, _e205.w), vec4<f32>(_e208.x, _e208.y, _e208.z, _e208.w), vec4<f32>(_e211.x, _e211.y, _e211.z, _e211.w));
    let _e238 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e238.x;
    let _e245 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e245.y;
    let _e252 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e252.z;
    let _e259 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e259.w;
    let _e266 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e266.xy;
    main_1();
    let _e269 = gl_Position;
    let _e271 = gl_Position;
    gl_Position.z = ((_e269.z + _e271.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    main_2();
    let _e75 = vViewPosition;
    let _e77 = vFogDepth;
    let _e79 = vNormal;
    let _e81 = vDirectionalShadowCoord0_;
    let _e83 = gl_Position;
    return VertexOutput(_e75, _e77, _e79, _e81, _e83);
}
