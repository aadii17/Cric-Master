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
    u: array<vec4<f32>, 214>,
}

struct VertexOutput {
    @location(0) vA: vec3<f32>,
    @location(1) vB: vec3<f32>,
    @location(2) vX: vec4<f32>,
    @location(3) vViewPosition: vec3<f32>,
    @location(4) vFogDepth: f32,
    @location(5) vNormal: vec3<f32>,
    @location(6) vDirectionalShadowCoord0_: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

const BONE: i32 = 24i;

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uBend: vec2<f32>;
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
var<private> skinIndex_i_1: vec4<u32>;
var<private> cA_q_1: vec3<f32>;
var<private> cB_q_1: vec3<f32>;
var<private> aux_1: vec4<f32>;
var<private> vA: vec3<f32>;
var<private> vB: vec3<f32>;
var<private> vX: vec4<f32>;
var<private> vViewPosition: vec3<f32>;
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

    let _e49 = normal_1;
    objectNormal = vec3<f32>(_e49);
    let _e52 = skinIndex_i_1;
    js = (vec4<f32>(_e52).z / 255f);
    let _e58 = bindMatrixInverse;
    let _e59 = skinIndex_i_1;
    let _e62 = getBoneMatrix(vec4<f32>(_e59).x);
    let _e63 = js;
    let _e65 = skinIndex_i_1;
    let _e68 = getBoneMatrix(vec4<f32>(_e65).y);
    let _e70 = js;
    joint = (_e58 * ((_e62 * _e63) + (_e68 * (1f - _e70))));
    let _e76 = joint;
    let _e77 = objectNormal;
    objectNormal = (_e76 * vec4<f32>(_e77.x, _e77.y, _e77.z, 0f)).xyz;
    let _e85 = objectNormal;
    transformedNormal = _e85;
    let _e87 = normalMatrix;
    let _e88 = transformedNormal;
    transformedNormal = (_e87 * _e88);
    let _e90 = transformedNormal;
    vNormal = normalize(_e90);
    let _e92 = position_1;
    transformed = vec3<f32>(_e92);
    let _e95 = cA_q_1;
    let _e97 = cA_q_1;
    vA = ((_e95.xyz * _e97.xyz) * 1.7f);
    let _e102 = cB_q_1;
    let _e104 = cB_q_1;
    vB = ((_e102.xyz * _e104.xyz) * 1.7f);
    let _e109 = aux_1;
    vX = _e109;
    let _e110 = joint;
    let _e111 = transformed;
    transformed = (_e110 * vec4<f32>(_e111.x, _e111.y, _e111.z, 1f)).xyz;
    let _e119 = transformed;
    mvPosition = vec4<f32>(_e119.x, _e119.y, _e119.z, 1f);
    let _e126 = modelMatrix;
    let _e127 = mvPosition;
    bx = (_e126 * _e127).x;
    let _e131 = modelViewMatrix;
    let _e132 = mvPosition;
    mvPosition = (_e131 * _e132);
    let _e134 = uBend;
    if (_e134.y > 0f) {
        let _e138 = mvPosition;
        let _e140 = mvPosition;
        let _e144 = viewMatrix[2];
        let _e146 = bx;
        let _e147 = bendAt(_e146);
        let _e149 = (_e140.xyz - (_e144.xyz * _e147));
        mvPosition.x = _e149.x;
        mvPosition.y = _e149.y;
        mvPosition.z = _e149.z;
    }
    let _e157 = projectionMatrix;
    let _e158 = mvPosition;
    gl_Position = (_e157 * _e158);
    let _e160 = mvPosition;
    vViewPosition = -(_e160.xyz);
    let _e163 = transformed;
    worldPosition = vec4<f32>(_e163.x, _e163.y, _e163.z, 1f);
    let _e170 = modelMatrix;
    let _e171 = worldPosition;
    worldPosition = (_e170 * _e171);
    let _e173 = transformedNormal;
    let _e174 = viewMatrix;
    let _e175 = inverseTransformDirection(_e173, _e174);
    shadowWorldNormal = _e175;
    let _e178 = worldPosition;
    let _e179 = shadowWorldNormal;
    let _e182 = directionalLightShadows[0];
    let _e184 = (_e179 * _e182.shadowNormalBias);
    shadowWorldPosition = (_e178 + vec4<f32>(_e184.x, _e184.y, _e184.z, 0f));
    let _e194 = directionalShadowMatrix[0];
    let _e195 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e194 * _e195);
    let _e197 = mvPosition;
    vFogDepth = -(_e197.z);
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
    let _e216 = global.u[21];
    let _e219 = global.u[22];
    let _e222 = global.u[23];
    bindMatrixInverse = mat4x4<f32>(vec4<f32>(_e213.x, _e213.y, _e213.z, _e213.w), vec4<f32>(_e216.x, _e216.y, _e216.z, _e216.w), vec4<f32>(_e219.x, _e219.y, _e219.z, _e219.w), vec4<f32>(_e222.x, _e222.y, _e222.z, _e222.w));
    let _e248 = global.u[192];
    let _e251 = global.u[193];
    let _e254 = global.u[194];
    let _e257 = global.u[195];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e248.x, _e248.y, _e248.z, _e248.w), vec4<f32>(_e251.x, _e251.y, _e251.z, _e251.w), vec4<f32>(_e254.x, _e254.y, _e254.z, _e254.w), vec4<f32>(_e257.x, _e257.y, _e257.z, _e257.w));
    let _e284 = global.u[196];
    directionalLightShadows[0i].shadowIntensity = _e284.x;
    let _e291 = global.u[196];
    directionalLightShadows[0i].shadowBias = _e291.y;
    let _e298 = global.u[196];
    directionalLightShadows[0i].shadowNormalBias = _e298.z;
    let _e305 = global.u[196];
    directionalLightShadows[0i].shadowRadius = _e305.w;
    let _e312 = global.u[197];
    directionalLightShadows[0i].shadowMapSize = _e312.xy;
    main_1();
    let _e315 = gl_Position;
    let _e317 = gl_Position;
    gl_Position.z = ((_e315.z + _e317.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) position: vec3<f32>, @location(1) normal: vec3<f32>, @location(2) skinIndex_i: vec4<u32>, @location(3) cA_q: vec3<f32>, @location(4) cB_q: vec3<f32>, @location(5) aux: vec4<f32>) -> VertexOutput {
    position_1 = position;
    normal_1 = normal;
    skinIndex_i_1 = skinIndex_i;
    cA_q_1 = cA_q;
    cB_q_1 = cB_q;
    aux_1 = aux;
    main_2();
    let _e109 = vA;
    let _e111 = vB;
    let _e113 = vX;
    let _e115 = vViewPosition;
    let _e117 = vFogDepth;
    let _e119 = vNormal;
    let _e121 = vDirectionalShadowCoord0_;
    let _e123 = gl_Position;
    return VertexOutput(_e109, _e111, _e113, _e115, _e117, _e119, _e121, _e123);
}
