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
    u: array<vec4<f32>, 48>,
}

struct VertexOutput {
    @location(0) vTone: f32,
    @location(1) vViewPosition: vec3<f32>,
    @location(2) vMapUv: vec2<f32>,
    @location(3) vColor: vec3<f32>,
    @location(4) vFogDepth: f32,
    @location(5) vNormal: vec3<f32>,
    @location(6) vDirectionalShadowCoord0_: vec4<f32>,
    @builtin(position) gl_Position: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> modelViewMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> normalMatrix: mat3x3<f32>;
var<private> uT: f32;
var<private> uBend: vec2<f32>;
var<private> mapTransform: mat3x3<f32>;
var<private> directionalShadowMatrix: array<mat4x4<f32>, 1>;
var<private> directionalLightShadows: array<DirectionalLightShadow, 1>;
var<private> cameraPosition: vec3<f32>;
var<private> isOrthographic: i32;
var<private> uR: array<vec3<f32>, 4>;
var<private> uK: vec4<f32>;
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
var<private> normal_1: vec3<f32>;
var<private> uv_1: vec2<f32>;
var<private> color_q_1: vec4<f32>;
var<private> mid_1: vec3<f32>;
var<private> corner_1: vec2<f32>;
var<private> tone_1: f32;
var<private> vTone: f32;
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
    let _e41 = x_1;
    let _e43 = x_1;
    let _e45 = x_1;
    let _e46 = x_1;
    return (sign(_e41) * log((abs(_e43) + sqrt(((_e45 * _e46) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e41 = p_1;
    let _e44 = p_1;
    return vec2<f32>(_e41.x, (1f - _e44.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e42 = x_3;
    (*i) = trunc(_e42);
    let _e44 = x_3;
    let _e45 = (*i);
    return (_e44 - _e45);
}

fn inverseTransformDirection(dir: vec3<f32>, matrix: mat4x4<f32>) -> vec3<f32> {
    var dir_1: vec3<f32>;
    var matrix_1: mat4x4<f32>;

    dir_1 = dir;
    matrix_1 = matrix;
    let _e56 = dir_1;
    let _e62 = matrix_1;
    return normalize((vec4<f32>(_e56.x, _e56.y, _e56.z, 0f) * _e62).xyz);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e54 = x_5;
    let _e55 = uBend;
    u = ((_e54 - _e55.x) - 4f);
    let _e61 = uBend;
    let _e65 = u;
    let _e66 = u;
    let _e67 = u;
    return ((_e61.y * 0.0535f) * (_e65 + sqrt(((_e66 * _e67) + 16f))));
}

fn main_1() {
    var objectNormal: vec3<f32>;
    var transformedNormal: vec3<f32>;
    var transformed: vec3<f32>;
    var mvPosition: vec4<f32>;
    var bx: f32;
    var a: f32;
    var worldPosition: vec4<f32>;
    var shadowWorldNormal: vec3<f32>;
    var shadowWorldPosition: vec4<f32>;

    let _e52 = mapTransform;
    let _e53 = uv_1;
    vMapUv = (_e52 * vec3<f32>(_e53.x, _e53.y, 1f)).xy;
    vColor = vec3(1f);
    let _e63 = vColor;
    let _e64 = color_q_1;
    let _e66 = color_q_1;
    vColor = (_e63 * ((_e64.xyz * _e66.xyz) * 1.7f));
    let _e72 = normal_1;
    objectNormal = vec3<f32>(_e72);
    let _e75 = objectNormal;
    transformedNormal = _e75;
    let _e77 = normalMatrix;
    let _e78 = transformedNormal;
    transformedNormal = (_e77 * _e78);
    let _e80 = transformedNormal;
    vNormal = normalize(_e80);
    let _e82 = tone_1;
    vTone = _e82;
    let _e83 = mid_1;
    transformed = _e83;
    let _e86 = transformed;
    let _e88 = uT;
    let _e91 = mid_1;
    let _e96 = mid_1;
    transformed.x = (_e86.x + (sin((((_e88 * 1.3f) + (_e91.y * 1.1f)) + (_e96.x * 2f))) * 0.035f));
    let _e106 = transformed;
    let _e108 = uT;
    let _e111 = mid_1;
    let _e116 = mid_1;
    transformed.y = (_e106.y + (sin((((_e108 * 1.7f) + (_e111.x * 2.3f)) + _e116.z)) * 0.025f));
    let _e123 = transformed;
    mvPosition = vec4<f32>(_e123.x, _e123.y, _e123.z, 1f);
    let _e130 = modelMatrix;
    let _e131 = mvPosition;
    bx = (_e130 * _e131).x;
    let _e135 = modelViewMatrix;
    let _e136 = mvPosition;
    mvPosition = (_e135 * _e136);
    let _e138 = uBend;
    if (_e138.y > 0f) {
        let _e142 = mvPosition;
        let _e144 = mvPosition;
        let _e148 = viewMatrix[2];
        let _e150 = bx;
        let _e151 = bendAt(_e150);
        let _e153 = (_e144.xyz - (_e148.xyz * _e151));
        mvPosition.x = _e153.x;
        mvPosition.y = _e153.y;
        mvPosition.z = _e153.z;
    }
    let _e161 = projectionMatrix;
    let _e162 = mvPosition;
    gl_Position = (_e161 * _e162);
    {
        let _e164 = uT;
        let _e167 = mid_1;
        let _e172 = mid_1;
        a = (sin((((_e164 * 1.2f) + (_e167.x * 3f)) + (_e172.z * 2f))) * 0.05f);
        let _e181 = mvPosition;
        let _e183 = mvPosition;
        let _e185 = a;
        let _e187 = a;
        let _e190 = a;
        let _e192 = a;
        let _e197 = corner_1;
        let _e201 = modelMatrix[0];
        let _e207 = modelMatrix;
        let _e208 = mid_1;
        let _e216 = uBend;
        let _e221 = (_e183.xy + (((mat2x2<f32>(vec2<f32>(cos(_e185), -(sin(_e187))), vec2<f32>(sin(_e190), cos(_e192))) * _e197) * length(_e201.xyz)) * smoothstep(47f, 44f, ((_e207 * vec4<f32>(_e208.x, _e208.y, _e208.z, 1f)).x - _e216.x))));
        mvPosition.x = _e221.x;
        mvPosition.y = _e221.y;
        let _e226 = projectionMatrix;
        let _e227 = mvPosition;
        gl_Position = (_e226 * _e227);
    }
    let _e229 = mvPosition;
    vViewPosition = -(_e229.xyz);
    let _e232 = transformed;
    worldPosition = vec4<f32>(_e232.x, _e232.y, _e232.z, 1f);
    let _e239 = modelMatrix;
    let _e240 = worldPosition;
    worldPosition = (_e239 * _e240);
    let _e242 = transformedNormal;
    let _e243 = viewMatrix;
    let _e244 = inverseTransformDirection(_e242, _e243);
    shadowWorldNormal = _e244;
    let _e247 = worldPosition;
    let _e248 = shadowWorldNormal;
    let _e251 = directionalLightShadows[0];
    let _e253 = (_e248 * _e251.shadowNormalBias);
    shadowWorldPosition = (_e247 + vec4<f32>(_e253.x, _e253.y, _e253.z, 0f));
    let _e263 = directionalShadowMatrix[0];
    let _e264 = shadowWorldPosition;
    vDirectionalShadowCoord0_ = (_e263 * _e264);
    let _e266 = mvPosition;
    vFogDepth = -(_e266.z);
    return;
}

fn main_2() {
    let _e55 = global.u[0];
    let _e58 = global.u[1];
    let _e61 = global.u[2];
    let _e64 = global.u[3];
    modelMatrix = mat4x4<f32>(vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w), vec4<f32>(_e64.x, _e64.y, _e64.z, _e64.w));
    let _e88 = global.u[4];
    let _e91 = global.u[5];
    let _e94 = global.u[6];
    let _e97 = global.u[7];
    modelViewMatrix = mat4x4<f32>(vec4<f32>(_e88.x, _e88.y, _e88.z, _e88.w), vec4<f32>(_e91.x, _e91.y, _e91.z, _e91.w), vec4<f32>(_e94.x, _e94.y, _e94.z, _e94.w), vec4<f32>(_e97.x, _e97.y, _e97.z, _e97.w));
    let _e121 = global.u[8];
    let _e124 = global.u[9];
    let _e127 = global.u[10];
    let _e130 = global.u[11];
    projectionMatrix = mat4x4<f32>(vec4<f32>(_e121.x, _e121.y, _e121.z, _e121.w), vec4<f32>(_e124.x, _e124.y, _e124.z, _e124.w), vec4<f32>(_e127.x, _e127.y, _e127.z, _e127.w), vec4<f32>(_e130.x, _e130.y, _e130.z, _e130.w));
    let _e154 = global.u[12];
    let _e157 = global.u[13];
    let _e160 = global.u[14];
    let _e163 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e154.x, _e154.y, _e154.z, _e154.w), vec4<f32>(_e157.x, _e157.y, _e157.z, _e157.w), vec4<f32>(_e160.x, _e160.y, _e160.z, _e160.w), vec4<f32>(_e163.x, _e163.y, _e163.z, _e163.w));
    let _e187 = global.u[16];
    let _e188 = _e187.xyz;
    let _e191 = global.u[17];
    let _e192 = _e191.xyz;
    let _e195 = global.u[18];
    let _e196 = _e195.xyz;
    normalMatrix = mat3x3<f32>(vec3<f32>(_e188.x, _e188.y, _e188.z), vec3<f32>(_e192.x, _e192.y, _e192.z), vec3<f32>(_e196.x, _e196.y, _e196.z));
    let _e212 = global.u[19];
    uT = _e212.x;
    let _e216 = global.u[19];
    uBend = _e216.zw;
    let _e220 = global.u[20];
    let _e221 = _e220.xyz;
    let _e224 = global.u[21];
    let _e225 = _e224.xyz;
    let _e228 = global.u[22];
    let _e229 = _e228.xyz;
    mapTransform = mat3x3<f32>(vec3<f32>(_e221.x, _e221.y, _e221.z), vec3<f32>(_e225.x, _e225.y, _e225.z), vec3<f32>(_e229.x, _e229.y, _e229.z));
    let _e247 = global.u[23];
    let _e250 = global.u[24];
    let _e253 = global.u[25];
    let _e256 = global.u[26];
    directionalShadowMatrix[0i] = mat4x4<f32>(vec4<f32>(_e247.x, _e247.y, _e247.z, _e247.w), vec4<f32>(_e250.x, _e250.y, _e250.z, _e250.w), vec4<f32>(_e253.x, _e253.y, _e253.z, _e253.w), vec4<f32>(_e256.x, _e256.y, _e256.z, _e256.w));
    let _e283 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e283.x;
    let _e290 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e290.y;
    let _e297 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e297.z;
    let _e304 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e304.w;
    let _e311 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e311.xy;
    main_1();
    let _e314 = gl_Position;
    let _e316 = gl_Position;
    gl_Position.z = ((_e314.z + _e316.w) * 0.5f);
    return;
}

@vertex
fn main(@location(0) normal: vec3<f32>, @location(1) uv: vec2<f32>, @location(2) color_q: vec4<f32>, @location(3) mid: vec3<f32>, @location(4) corner: vec2<f32>, @location(5) tone: f32) -> VertexOutput {
    normal_1 = normal;
    uv_1 = uv;
    color_q_1 = color_q;
    mid_1 = mid;
    corner_1 = corner;
    tone_1 = tone;
    main_2();
    let _e115 = vTone;
    let _e117 = vViewPosition;
    let _e119 = vMapUv;
    let _e121 = vColor;
    let _e123 = vFogDepth;
    let _e125 = vNormal;
    let _e127 = vDirectionalShadowCoord0_;
    let _e129 = gl_Position;
    return VertexOutput(_e115, _e117, _e119, _e121, _e123, _e125, _e127, _e129);
}
