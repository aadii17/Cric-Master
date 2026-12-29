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
    @location(0) vViewPosition: vec3<f32>,
    @location(1) vMapUv: vec2<f32>,
    @location(2) vColor: vec3<f32>,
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
var<private> uDusk: f32;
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
var<private> color_q_1: vec4<f32>;
var<private> vViewPosition: vec3<f32>;
var<private> vMapUv: vec2<f32>;
var<private> vColor: vec3<f32>;
var<private> vFogDepth: f32;
var<private> vNormal: vec3<f32>;
var<private> vDirectionalShadowCoord0_: vec4<f32>;
var<private> gl_Position: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e38 = x_1;
    let _e40 = x_1;
    let _e42 = x_1;
    let _e43 = x_1;
    return (sign(_e38) * log((abs(_e40) + sqrt(((_e42 * _e43) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e38 = p_1;
    let _e41 = p_1;
    return vec2<f32>(_e38.x, (1f - _e41.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e39 = x_3;
    (*i) = trunc(_e39);
    let _e41 = x_3;
    let _e42 = (*i);
    return (_e41 - _e42);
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
    vColor = vec3(1f);
    let _e57 = vColor;
    let _e58 = color_q_1;
    let _e60 = color_q_1;
    vColor = (_e57 * ((_e58.xyz * _e60.xyz) * 1.7f));
    let _e66 = normal_1;
    objectNormal = vec3<f32>(_e66);
    let _e69 = objectNormal;
    transformedNormal = _e69;
    let _e71 = normalMatrix;
    let _e72 = transformedNormal;
    transformedNormal = (_e71 * _e72);
    let _e74 = transformedNormal;
    vNormal = normalize(_e74);
    let _e76 = position_1;
    transformed = vec3<f32>(_e76);
    let _e79 = transformed;
    mvPosition = vec4<f32>(_e79.x, _e79.y, _e79.z, 1f);
    let _e86 = modelMatrix;
    let _e87 = mvPosition;
    bx = (_e86 * _e87).x;
    let _e91 = modelViewMatrix;
    let _e92 = mvPosition;
    mvPosition = (_e91 * _e92);
    let _e94 = uBend;
    if (_e94.y > 0f) {
        let _e98 = mvPosition;
        let _e100 = mvPosition;
        let _e104 = viewMatrix[2];
        let _e106 = bx;
        let _e107 = bendAt(_e106);
        let _e109 = (_e100.xyz - (_e104.xyz * _e107));
        mvPosition.x = _e109.x;
        mvPosition.y = _e109.y;
        mvPosition.z = _e109.z;
    }
    let _e117 = projectionMatrix;
    let _e118 = mvPosition;
    gl_Position = (_e117 * _e118);
    let _e120 = mvPosition;
    vViewPosition = -(_e120.xyz);
    let _e123 = transformed;
    worldPosition = vec4<f32>(_e123.x, _e123.y, _e123.z, 1f);
    let _e130 = modelMatrix;
    let _e131 = worldPosition;
    worldPosition = (_e130 * _e131);
    let _e133 = transformedNormal;
    let _e134 = viewMatrix;
    let _e135 = inverseTransformDirection(_e133, _e134);
    shadowWorldNormal = _e135;
    let _e138 = worldPosition;
    let _e139 = shadowWorldNormal;
    let _e142 = directionalLightShadows[0];
    let _e144 = (_e139 * _e142.shadowNormalBias);
    shadowWorldPosition = (_e138 + vec4<f32>(_e144.x, _e144.y, _e144.z, 0f));
    let _e154 = directionalShadowMatrix[0];
    let _e155 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e154 * _e155);
    let _e157 = mvPosition;
    vFogDepth = -(_e157.z);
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
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) uv: vec2<f32>, @location(3) color_q: vec4<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    uv_1 = uv;
    color_q_1 = color_q;
    main_2();
    let _e99 = vViewPosition;
    let _e101 = vMapUv;
    let _e103 = vColor;
    let _e105 = vFogDepth;
    let _e107 = vNormal;
    let _e109 = vDirectionalShadowCoord0_;
    let _e111 = gl_Position;
    return VertexOutput(_e99, _e101, _e103, _e105, _e107, _e109, _e111);
}
