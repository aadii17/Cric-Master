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
var T_uTree: texture_2d<f32>;
@group(1) @binding(1)
var S_uTree: sampler;
@group(1) @binding(2)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(3)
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
    let _e30 = x_1;
    let _e32 = x_1;
    let _e34 = x_1;
    let _e35 = x_1;
    return (sign(_e30) * log((abs(_e32) + sqrt(((_e34 * _e35) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e30 = p_1;
    let _e33 = p_1;
    return vec2<f32>(_e30.x, (1f - _e33.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e31 = x_3;
    (*i) = trunc(_e31);
    let _e33 = x_3;
    let _e34 = (*i);
    return (_e33 - _e34);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e38 = dir_1;
    let _e44 = matrix_1;
    return normalize((vec4<f32>(_e38.x, _e38.y, _e38.z, 0f) * _e44).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e36 = x_5;
    let _e37 = uBend;
    u = ((_e36 - _e37.x) - 4f);
    let _e43 = uBend;
    let _e47 = u;
    let _e48 = u;
    let _e49 = u;
    return ((_e43.y * 0.0535f) * (_e47 + sqrt(((_e48 * _e49) + 16f))));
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

    let _e34 = normal_1;
    objectNormal = vec3<f32>(_e34);
    let _e37 = objectNormal;
    transformedNormal = _e37;
    let _e39 = normalMatrix;
    let _e40 = transformedNormal;
    transformedNormal = (_e39 * _e40);
    let _e42 = transformedNormal;
    vNormal = normalize(_e42);
    let _e44 = position_1;
    transformed = vec3<f32>(_e44);
    let _e47 = transformed;
    mvPosition = vec4<f32>(_e47.x, _e47.y, _e47.z, 1f);
    let _e54 = modelMatrix;
    let _e55 = mvPosition;
    bx = (_e54 * _e55).x;
    let _e59 = modelViewMatrix;
    let _e60 = mvPosition;
    mvPosition = (_e59 * _e60);
    let _e62 = uBend;
    if (_e62.y > 0f) {
        let _e66 = mvPosition;
        let _e68 = mvPosition;
        let _e72 = viewMatrix[2];
        let _e74 = bx;
        let _e75 = bendAt(_e74);
        let _e77 = (_e68.xyz - (_e72.xyz * _e75));
        mvPosition.x = _e77.x;
        mvPosition.y = _e77.y;
        mvPosition.z = _e77.z;
    }
    let _e85 = projectionMatrix;
    let _e86 = mvPosition;
    gl_Position = (_e85 * _e86);
    let _e88 = mvPosition;
    vViewPosition = -(_e88.xyz);
    let _e91 = transformed;
    worldPosition = vec4<f32>(_e91.x, _e91.y, _e91.z, 1f);
    let _e98 = modelMatrix;
    let _e99 = worldPosition;
    worldPosition = (_e98 * _e99);
    let _e101 = transformedNormal;
    let _e102 = viewMatrix;
    let _e103 = inverseTransformDirection(_e101, _e102);
    shadowWorldNormal = _e103;
    let _e106 = worldPosition;
    let _e107 = shadowWorldNormal;
    let _e110 = directionalLightShadows[0];
    let _e112 = (_e107 * _e110.shadowNormalBias);
    shadowWorldPosition = (_e106 + vec4<f32>(_e112.x, _e112.y, _e112.z, 0f));
    let _e122 = directionalShadowMatrix[0];
    let _e123 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e122 * _e123);
    let _e125 = mvPosition;
    vFogDepth = -(_e125.z);
    return;
}

fn main_2() {
    let _e37 = global.u[0];
    let _e40 = global.u[1];
    let _e43 = global.u[2];
    let _e46 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e37.x, _e37.y, _e37.z, _e37.w), vec4<f32>(_e40.x, _e40.y, _e40.z, _e40.w), vec4<f32>(_e43.x, _e43.y, _e43.z, _e43.w), vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w));
    let _e70 = global.u[4];
    let _e73 = global.u[5];
    let _e76 = global.u[6];
    let _e79 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e70.x, _e70.y, _e70.z, _e70.w), vec4<f32>(_e73.x, _e73.y, _e73.z, _e73.w), vec4<f32>(_e76.x, _e76.y, _e76.z, _e76.w), vec4<f32>(_e79.x, _e79.y, _e79.z, _e79.w));
    let _e103 = global.u[8];
    let _e106 = global.u[9];
    let _e109 = global.u[10];
    let _e112 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e103.x, _e103.y, _e103.z, _e103.w), vec4<f32>(_e106.x, _e106.y, _e106.z, _e106.w), vec4<f32>(_e109.x, _e109.y, _e109.z, _e109.w), vec4<f32>(_e112.x, _e112.y, _e112.z, _e112.w));
    let _e136 = global.u[12];
    let _e139 = global.u[13];
    let _e142 = global.u[14];
    let _e145 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e136.x, _e136.y, _e136.z, _e136.w), vec4<f32>(_e139.x, _e139.y, _e139.z, _e139.w), vec4<f32>(_e142.x, _e142.y, _e142.z, _e142.w), vec4<f32>(_e145.x, _e145.y, _e145.z, _e145.w));
    let _e169 = global.u[16];
    let _e170 = _e169.xyz;
    let _e173 = global.u[17];
    let _e174 = _e173.xyz;
    let _e177 = global.u[18];
    let _e178 = _e177.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e170.x, _e170.y, _e170.z), vec3<f32>(_e174.x, _e174.y, _e174.z), vec3<f32>(_e178.x, _e178.y, _e178.z));
    let _e194 = global.u[19];
    uBend = _e194.xy;
    let _e200 = global.u[20];
    let _e203 = global.u[21];
    let _e206 = global.u[22];
    let _e209 = global.u[23];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e200.x, _e200.y, _e200.z, _e200.w), vec4<f32>(_e203.x, _e203.y, _e203.z, _e203.w), vec4<f32>(_e206.x, _e206.y, _e206.z, _e206.w), vec4<f32>(_e209.x, _e209.y, _e209.z, _e209.w));
    let _e236 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e236.x;
    let _e243 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e243.y;
    let _e250 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e250.z;
    let _e257 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e257.w;
    let _e264 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e264.xy;
    main_1();
    let _e267 = gl_Position;
    let _e269 = gl_Position;
    gl_Position.z = ((_e267.z + _e269.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    main_2();
    let _e71 = vViewPosition;
    let _e73 = vFogDepth;
    let _e75 = vNormal;
    let _e77 = vDirectionalShadowCoord0_;
    let _e79 = gl_Position;
    return VertexOutput(_e71, _e73, _e75, _e77, _e79);
}
