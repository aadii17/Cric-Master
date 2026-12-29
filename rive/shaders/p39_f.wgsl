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

struct IncidentLight {
    color: vec3<f32>,
    direction: vec3<f32>,
    visible: bool,
}

struct ReflectedLight {
    directDiffuse: vec3<f32>,
    directSpecular: vec3<f32>,
    indirectDiffuse: vec3<f32>,
    indirectSpecular: vec3<f32>,
}

struct LambertMaterial {
    diffuseColor: vec3<f32>,
    specularStrength: f32,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

const UnpackDownscale: f32 = 0.99609375f;
const PackFactors: vec4<f32> = vec4<f32>(1f, 256f, 65536f, 16777216f);
const UnpackFactors4_: vec4<f32> = vec4<f32>(0.99609375f, 0.0038909912f, 0.000015199184f, 0.000000059604645f);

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
var<private> ambientLightColor_2: vec3<f32>;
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
var<private> vMapUv_1: vec2<f32>;
var<private> vFogDepth_1: f32;
var<private> vNormal_1: vec3<f32>;
var<private> vViewPosition_1: vec3<f32>;
var<private> vDirectionalShadowCoord0_1: vec4<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;
var<private> gl_FragCoord_1: vec4<f32>;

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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e48 = value_1;
    return _e48;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e48 = value_3;
    let _e66 = (_e48.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e67 = value_3;
    let _e73 = LinearTransferOETF(vec4<f32>(_e66.x, _e66.y, _e66.z, _e67.w));
    return _e73;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e49 = diffuseColor_1;
    return (0.31830987f * _e49);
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

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e51 = v_1;
    return dot(_e51, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e56 = p_3;
    let _e61 = ((_e56.x - 3.4f) + 25.6f);
    e = ((_e61 - (floor((_e61 / 51.2f)) * 51.2f)) - 25.6f);
    let _e69 = e;
    let _e71 = d;
    if (abs(_e69) < abs(_e71)) {
        {
            let _e74 = e;
            d = _e74;
            k = 0.86f;
        }
    }
    let _e76 = p_3;
    let _e81 = ((_e76.x - 16.5f) + 25.6f);
    e = ((_e81 - (floor((_e81 / 51.2f)) * 51.2f)) - 25.6f);
    let _e89 = e;
    let _e91 = d;
    if (abs(_e89) < abs(_e91)) {
        {
            let _e94 = e;
            d = _e94;
            k = 1f;
        }
    }
    let _e96 = p_3;
    let _e101 = ((_e96.x - 24.55f) + 25.6f);
    e = ((_e101 - (floor((_e101 / 51.2f)) * 51.2f)) - 25.6f);
    let _e109 = e;
    let _e111 = d;
    if (abs(_e109) < abs(_e111)) {
        {
            let _e114 = e;
            d = _e114;
            k = 0.72f;
        }
    }
    let _e116 = p_3;
    let _e121 = ((_e116.x - 33.95f) + 25.6f);
    e = ((_e121 - (floor((_e121 / 51.2f)) * 51.2f)) - 25.6f);
    let _e129 = e;
    let _e131 = d;
    if (abs(_e129) < abs(_e131)) {
        {
            let _e134 = e;
            d = _e134;
            k = 0.57f;
        }
    }
    let _e136 = p_3;
    let _e141 = ((_e136.x - 46f) + 25.6f);
    e = ((_e141 - (floor((_e141 / 51.2f)) * 51.2f)) - 25.6f);
    let _e149 = e;
    let _e151 = d;
    if (abs(_e149) < abs(_e151)) {
        {
            let _e154 = e;
            d = _e154;
            k = 0.8f;
        }
    }
    let _e156 = d;
    let _e157 = p_3;
    let _e160 = k;
    let _e163 = p_3;
    l = vec3<f32>(_e156, (_e157.y - (3.76f * _e160)), (_e163.z - 1.68f));
    let _e169 = l;
    let _e172 = l;
    let _e173 = l;
    return vec4<f32>(_e169.x, _e169.y, _e169.z, (3.2f / (1.5f + dot(_e172, _e173))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e51 = v_3;
    let _e56 = asinh_(((_e51 - 3f) / 12f));
    return ((_e56 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e51 = v_5;
    let _e56 = asinh_(((_e51 - 0f) / 8f));
    return ((_e56 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e52 = uLaneV;
    if (_e52.x > 0.5f) {
        {
            let _e56 = sq_1;
            let _e61 = sq_1;
            let _e70 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e56.x / 51.2f), (1f - ((_e61.y - -5.2f) / 9f))), lod_());
            gl = _e70.x;
            let _e75 = gl;
            let _e76 = sq_1;
            let _e81 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e76 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e89 = gl;
            let _e94 = gl;
            o = smoothstep(0.4f, 0.62f, (_e75 + ((((_e81.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e89)) * smoothstep(1.02f, 0.7f, _e94))));
        }
    } else {
        {
            let _e99 = sq_1;
            let _e100 = uShadeP;
            let _e106 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e99 + _e100.xy) / vec2(62f)), lod_());
            big = _e106.x;
            let _e109 = sq_1;
            let _e112 = uLaneV;
            sq_1 = (_e109 * (1f - (2f * _e112.y)));
            let _e117 = sq_1;
            let _e119 = mapX(_e117.x);
            let _e121 = sq_1;
            let _e123 = mapZ(_e121.y);
            let _e126 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e119, (1f - _e123)), lod_());
            tt = _e126.xy;
            let _e129 = tt;
            let _e131 = tt;
            let _e133 = uLaneV;
            tr = mix(_e129.x, _e131.y, _e133.y);
            let _e137 = tr;
            let _e138 = sq_1;
            let _e143 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e138 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e151 = tr;
            let _e156 = tr;
            tr = (_e137 + ((((_e143.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e151)) * smoothstep(1f, 0.7f, _e156)));
            let _e164 = tr;
            let _e171 = tr;
            let _e179 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e164))) - (0.5f * smoothstep(0.62f, 0.82f, _e171))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e179 + 0.07f))));
        }
    }
    let _e185 = o;
    return _e185;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e51 = ambientLightColor_1;
    irradiance = _e51;
    let _e53 = irradiance;
    return _e53;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e53 = directionalLight_1;
    (*light).color = _e53.color;
    let _e56 = directionalLight_1;
    (*light).direction = _e56.direction;
    (*light).visible = true;
    return;
}

fn getHemisphereLightIrradiance(hemiLight: HemisphereLight, normal: vec3<f32>) -> vec3<f32> {
    var hemiLight_1: HemisphereLight;
    var normal_1: vec3<f32>;
    var dotNL: f32;
    var hemiDiffuseWeight: f32;
    var irradiance_1: vec3<f32>;

    hemiLight_1 = hemiLight;
    normal_1 = normal;
    let _e53 = normal_1;
    let _e54 = hemiLight_1;
    dotNL = dot(_e53, _e54.direction);
    let _e59 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e59) + 0.5f);
    let _e64 = hemiLight_1;
    let _e66 = hemiLight_1;
    let _e68 = hemiDiffuseWeight;
    irradiance_1 = mix(_e64.groundColor, _e66.skyColor, vec3(_e68));
    let _e72 = irradiance_1;
    return _e72;
}

fn RE_Direct_Lambert(directLight: IncidentLight, geometryPosition: vec3<f32>, geometryNormal: vec3<f32>, geometryViewDir: vec3<f32>, geometryClearcoatNormal: vec3<f32>, material: LambertMaterial, reflectedLight: ptr<function, ReflectedLight>) {
    var directLight_1: IncidentLight;
    var geometryPosition_1: vec3<f32>;
    var geometryNormal_1: vec3<f32>;
    var geometryViewDir_1: vec3<f32>;
    var geometryClearcoatNormal_1: vec3<f32>;
    var material_1: LambertMaterial;
    var dotNL_1: f32;
    var irradiance_2: vec3<f32>;

    directLight_1 = directLight;
    geometryPosition_1 = geometryPosition;
    geometryNormal_1 = geometryNormal;
    geometryViewDir_1 = geometryViewDir;
    geometryClearcoatNormal_1 = geometryClearcoatNormal;
    material_1 = material;
    let _e62 = geometryNormal_1;
    let _e63 = directLight_1;
    dotNL_1 = clamp(dot(_e62, _e63.direction), 0f, 1f);
    let _e70 = dotNL_1;
    let _e71 = directLight_1;
    irradiance_2 = (_e70 * _e71.color);
    let _e76 = (*reflectedLight);
    let _e78 = irradiance_2;
    let _e79 = material_1;
    let _e81 = BRDF_Lambert(_e79.diffuseColor);
    (*reflectedLight).directDiffuse = (_e76.directDiffuse + (_e78 * _e81));
    return;
}

fn RE_IndirectDiffuse_Lambert(irradiance_3: vec3<f32>, geometryPosition_2: vec3<f32>, geometryNormal_2: vec3<f32>, geometryViewDir_2: vec3<f32>, geometryClearcoatNormal_2: vec3<f32>, material_2: LambertMaterial, reflectedLight_1: ptr<function, ReflectedLight>) {
    var irradiance_4: vec3<f32>;
    var geometryPosition_3: vec3<f32>;
    var geometryNormal_3: vec3<f32>;
    var geometryViewDir_3: vec3<f32>;
    var geometryClearcoatNormal_3: vec3<f32>;
    var material_3: LambertMaterial;

    irradiance_4 = irradiance_3;
    geometryPosition_3 = geometryPosition_2;
    geometryNormal_3 = geometryNormal_2;
    geometryViewDir_3 = geometryViewDir_2;
    geometryClearcoatNormal_3 = geometryClearcoatNormal_2;
    material_3 = material_2;
    let _e63 = (*reflectedLight_1);
    let _e65 = irradiance_4;
    let _e66 = material_3;
    let _e68 = BRDF_Lambert(_e66.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e63.indirectDiffuse + (_e65 * _e68));
    return;
}

fn turfCol(t: f32) -> vec3<f32> {
    var t_1: f32;
    var c: vec3<f32>;

    t_1 = t;
    let _e53 = uTurf[0];
    let _e56 = uTurf[1];
    let _e60 = t_1;
    c = mix(_e53, _e56, vec3(smoothstep(-0.02f, 0.2f, _e60)));
    let _e65 = c;
    let _e68 = uTurf[2];
    let _e71 = t_1;
    c = mix(_e65, _e68, vec3(smoothstep(0.2f, 0.44f, _e71)));
    let _e75 = c;
    let _e78 = uTurf[3];
    let _e81 = t_1;
    c = mix(_e75, _e78, vec3(smoothstep(0.42f, 0.68f, _e81)));
    let _e85 = c;
    let _e88 = uTurf[4];
    let _e91 = t_1;
    c = mix(_e85, _e88, vec3(smoothstep(0.66f, 0.9f, _e91)));
    let _e95 = c;
    let _e98 = uTurf[5];
    let _e101 = t_1;
    return mix(_e95, _e98, vec3(smoothstep(0.92f, 1.2f, _e101)));
}

fn turfTone(open: f32, band: f32, w: vec2<f32>, soft: vec4<f32>) -> f32 {
    var open_1: f32;
    var band_1: f32;
    var w_1: vec2<f32>;
    var soft_1: vec4<f32>;
    var s: f32;
    var left: f32;
    var m: f32;
    var far: f32;

    open_1 = open;
    band_1 = band;
    w_1 = w;
    soft_1 = soft;
    let _e59 = uLaneV;
    s = (1f - (2f * _e59.y));
    let _e67 = w_1;
    let _e69 = s;
    let _e71 = w_1;
    let _e73 = s;
    let _e82 = w_1;
    let _e84 = s;
    let _e90 = w_1;
    let _e92 = s;
    left = (smoothstep(-15f, 7f, ((_e67.y * _e69) + ((_e71.x * _e73) * 0.16f))) + ((smoothstep(4f, -20f, (_e82.x * _e84)) * smoothstep(-2f, 14f, (_e90.y * _e92))) * 0.7f));
    let _e100 = soft_1;
    let _e104 = soft_1;
    m = (((_e100.x * 0.6f) + (_e104.z * 0.4f)) - 0.5f);
    let _e114 = w_1;
    let _e115 = lo;
    far = smoothstep(9f, 34f, distance(_e114, _e115));
    let _e120 = m;
    let _e124 = band_1;
    let _e128 = far;
    let _e134 = left;
    let _e136 = far;
    let _e140 = m;
    let _e144 = band_1;
    let _e148 = open_1;
    return mix((((0.2f + (_e120 * 0.34f)) + (_e124 * 0.2f)) + (_e128 * 0.12f)), (((mix(0.62f, 0.82f, _e134) + (_e136 * 0.1f)) + (_e140 * 0.62f)) + (_e144 * 0.42f)), _e148);
}

fn lampAt(p_4: vec3<f32>) -> f32 {
    var p_5: vec3<f32>;

    p_5 = p_4;
    let _e51 = uLaneV;
    let _e53 = uShadeP;
    let _e56 = p_5;
    let _e57 = lampTo(_e56);
    return ((_e51.x * _e53.w) * _e57.w);
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e53 = uv_1;
    let _e54 = fl(_e53);
    let _e55 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e54, 0.0);
    let _e56 = unpackRGBAToDepth(_e55);
    depth = _e56;
    let _e58 = compare_1;
    let _e59 = depth;
    return step(_e58, _e59);
}

fn getShadow(shadowMapSize: vec2<f32>, shadowIntensity: f32, shadowBias: f32, shadowRadius: f32, shadowCoord: vec4<f32>) -> f32 {
    var shadowMapSize_1: vec2<f32>;
    var shadowIntensity_1: f32;
    var shadowBias_1: f32;
    var shadowRadius_1: f32;
    var shadowCoord_1: vec4<f32>;
    var shadow: f32 = 1f;
    var inFrustum: bool;
    var frustumTest: bool;
    var ts: vec2<f32>;
    var su: vec2<f32>;
    var sf: vec2<f32>;

    shadowMapSize_1 = shadowMapSize;
    shadowIntensity_1 = shadowIntensity;
    shadowBias_1 = shadowBias;
    shadowRadius_1 = shadowRadius;
    shadowCoord_1 = shadowCoord;
    let _e61 = shadowCoord_1;
    let _e63 = shadowCoord_1;
    let _e65 = shadowCoord_1;
    let _e68 = (_e63.xyz / vec3(_e65.w));
    shadowCoord_1.x = _e68.x;
    shadowCoord_1.y = _e68.y;
    shadowCoord_1.z = _e68.z;
    let _e76 = shadowCoord_1;
    let _e78 = shadowBias_1;
    shadowCoord_1.z = (_e76.z + _e78);
    let _e80 = shadowCoord_1;
    let _e84 = shadowCoord_1;
    let _e89 = shadowCoord_1;
    let _e94 = shadowCoord_1;
    inFrustum = ((((_e80.x >= 0f) && (_e84.x <= 1f)) && (_e89.y >= 0f)) && (_e94.y <= 1f));
    let _e100 = inFrustum;
    let _e101 = shadowCoord_1;
    frustumTest = (_e100 && (_e101.z <= 1f));
    let _e107 = frustumTest;
    if _e107 {
        {
            let _e109 = shadowMapSize_1;
            ts = (vec2(1f) / _e109);
            let _e113 = shadowCoord_1;
            let _e115 = shadowMapSize_1;
            su = ((_e113.xy * _e115) - vec2(0.5f));
            let _e121 = su;
            sf = fract(_e121);
            let _e124 = su;
            let _e129 = ts;
            su = ((floor(_e124) + vec2(0.5f)) * _e129);
            let _e131 = su;
            let _e132 = shadowCoord_1;
            let _e134 = texture2DCompare(_e131, _e132.z);
            let _e135 = su;
            let _e136 = ts;
            let _e141 = shadowCoord_1;
            let _e143 = texture2DCompare((_e135 + vec2<f32>(_e136.x, 0f)), _e141.z);
            let _e144 = sf;
            let _e147 = su;
            let _e149 = ts;
            let _e153 = shadowCoord_1;
            let _e155 = texture2DCompare((_e147 + vec2<f32>(0f, _e149.y)), _e153.z);
            let _e156 = su;
            let _e157 = ts;
            let _e159 = shadowCoord_1;
            let _e161 = texture2DCompare((_e156 + _e157), _e159.z);
            let _e162 = sf;
            let _e165 = sf;
            shadow = mix(mix(_e134, _e143, _e144.x), mix(_e155, _e161, _e162.x), _e165.y);
        }
    }
    let _e169 = shadow;
    let _e170 = shadowIntensity_1;
    return mix(1f, _e169, _e170);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var band_2: f32;
    var specularStrength: f32;
    var local: f32;
    var faceDirection: f32;
    var normal_2: vec3<f32>;
    var nonPerturbedNormal: vec3<f32>;
    var material_4: LambertMaterial;
    var openL: f32 = 1f;
    var geometryPosition_4: vec3<f32>;
    var geometryNormal_4: vec3<f32>;
    var local_1: vec3<f32>;
    var geometryViewDir_4: vec3<f32>;
    var geometryClearcoatNormal_4: vec3<f32> = vec3(0f);
    var directLight_2: IncidentLight;
    var directionalLight_2: DirectionalLight;
    var directionalLightShadow: DirectionalLightShadow;
    var wp: vec3<f32>;
    var local_2: vec2<f32>;
    var sq_2: vec2<f32>;
    var open_2: f32;
    var out: f32;
    var local_3: f32;
    var iblIrradiance: vec3<f32> = vec3(0f);
    var irradiance_5: vec3<f32>;
    var lampL: vec3<f32> = vec3(0f);
    var wp_1: vec3<f32>;
    var lp: vec4<f32>;
    var outgoingLight: vec3<f32>;
    var open_3: f32;
    var wp_2: vec3<f32>;
    var w_2: vec2<f32>;
    var g: vec2<f32>;
    var e_1: f32;
    var f: f32;
    var k_1: f32;
    var s0_: f32;
    var dx: vec2<f32>;
    var dy: vec2<f32>;
    var st: vec2<f32>;
    var soft_2: vec4<f32>;
    var la: f32;
    var t_2: f32;
    var fogFactor: f32;

    let _e49 = diffuse;
    let _e50 = opacity;
    diffuseColor_2 = vec4<f32>(_e49.x, _e49.y, _e49.z, _e50);
    let _e66 = emissive;
    totalEmissiveRadiance = _e66;
    let _e68 = vMapUv_1;
    let _e69 = textureSample(T_map, S_map, _e68);
    band_2 = (_e69.x - 0.5f);
    specularStrength = 1f;
    let _e77 = gl_FrontFacing_1;
    if _e77 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e82 = local;
    faceDirection = _e82;
    let _e84 = vNormal_1;
    normal_2 = normalize(_e84);
    let _e87 = normal_2;
    nonPerturbedNormal = _e87;
    let _e91 = diffuseColor_2;
    material_4.diffuseColor = _e91.xyz;
    let _e94 = specularStrength;
    material_4.specularStrength = _e94;
    let _e97 = vViewPosition_1;
    geometryPosition_4 = -(_e97);
    let _e100 = normal_2;
    geometryNormal_4 = _e100;
    let _e102 = isOrthographic;
    if (_e102 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e112 = vViewPosition_1;
        local_1 = normalize(_e112);
    }
    let _e115 = local_1;
    geometryViewDir_4 = _e115;
    let _e125 = directionalLights[0];
    directionalLight_2 = _e125;
    let _e126 = directionalLight_2;
    getDirectionalLightInfo(_e126, (&directLight_2));
    {
        let _e129 = viewMatrix;
        let _e140 = vViewPosition_1;
        let _e143 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e129[0].xyz, _e129[1].xyz, _e129[2].xyz)) * -(_e140)) + _e143);
        let _e147 = wp;
        let _e149 = wp;
        let _e151 = bendAt(_e149.x);
        wp.z = (_e147.z + _e151);
        let _e153 = wp;
        let _e155 = uLaneV;
        if (_e155.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e169 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e169.y)));
        }
        let _e175 = local_2;
        let _e176 = wp;
        sq_2 = (_e153.xz + (_e175 * _e176.y));
        let _e182 = sq_2;
        let _e183 = sunOpen(_e182);
        open_2 = _e183;
        let _e184 = open_2;
        openL = _e184;
        let _e185 = wp;
        let _e189 = uLaneV;
        out = (length(_e185.xz) * (1f - _e189.x));
        let _e195 = directLight_2;
        let _e198 = open_2;
        let _e200 = uLaneV;
        let _e203 = uShadeP;
        let _e210 = out;
        let _e218 = uShadeP;
        let _e222 = out;
        directLight_2.color = (_e195.color * (mix(1f, _e198, (((1f - _e200.x) * _e203.z) * (1f - (0.55f * smoothstep(56f, 72f, _e210))))) * mix(1f, 0.16f, (_e218.w * smoothstep(57f, 74f, _e222)))));
    }
    let _e230 = directionalLightShadows[0];
    directionalLightShadow = _e230;
    let _e232 = directLight_2;
    let _e234 = directLight_2;
    let _e236 = receiveShadow;
    if (_e234.visible && (_e236 != 0i)) {
        let _e240 = directionalLightShadow;
        let _e242 = directionalLightShadow;
        let _e244 = directionalLightShadow;
        let _e246 = directionalLightShadow;
        let _e248 = vDirectionalShadowCoord0_1;
        let _e249 = getShadow(_e240.shadowMapSize, _e242.shadowIntensity, _e244.shadowBias, _e246.shadowRadius, _e248);
        local_3 = _e249;
    } else {
        local_3 = 1f;
    }
    let _e252 = local_3;
    directLight_2.color = (_e232.color * _e252);
    let _e254 = directLight_2;
    let _e255 = geometryPosition_4;
    let _e256 = geometryNormal_4;
    let _e257 = geometryViewDir_4;
    let _e258 = geometryClearcoatNormal_4;
    let _e259 = material_4;
    RE_Direct_Lambert(_e254, _e255, _e256, _e257, _e258, _e259, (&reflectedLight_2));
    let _e265 = ambientLightColor_2;
    let _e266 = getAmbientLightIrradiance(_e265);
    irradiance_5 = _e266;
    let _e268 = irradiance_5;
    let _e271 = hemisphereLights[0];
    let _e272 = geometryNormal_4;
    let _e273 = getHemisphereLightIrradiance(_e271, _e272);
    irradiance_5 = (_e268 + _e273);
    let _e278 = uLaneV;
    let _e280 = uShadeP;
    if ((_e278.x * _e280.w) > 0.01f) {
        {
            let _e285 = viewMatrix;
            let _e296 = vViewPosition_1;
            let _e299 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e285[0].xyz, _e285[1].xyz, _e285[2].xyz)) * -(_e296)) + _e299);
            let _e303 = wp_1;
            let _e305 = wp_1;
            let _e307 = bendAt(_e305.x);
            wp_1.z = (_e303.z + _e307);
            let _e309 = wp_1;
            let _e310 = lampTo(_e309);
            lp = _e310;
            let _e312 = diffuseColor_2;
            let _e319 = uShadeP;
            let _e324 = normal_2;
            let _e325 = viewMatrix;
            let _e335 = lp;
            let _e346 = lp;
            lampL = ((((_e312.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e319.w) * (0.35f + (0.65f * max(dot(_e324, normalize((mat3x3<f32>(_e325[0].xyz, _e325[1].xyz, _e325[2].xyz) * -(_e335.xyz)))), 0f)))) * _e346.w);
            let _e350 = reflectedLight_2;
            let _e352 = lampL;
            reflectedLight_2.directDiffuse = (_e350.directDiffuse + _e352);
        }
    }
    let _e354 = irradiance_5;
    let _e355 = geometryPosition_4;
    let _e356 = geometryNormal_4;
    let _e357 = geometryViewDir_4;
    let _e358 = geometryClearcoatNormal_4;
    let _e359 = material_4;
    RE_IndirectDiffuse_Lambert(_e354, _e355, _e356, _e357, _e358, _e359, (&reflectedLight_2));
    let _e362 = reflectedLight_2;
    let _e364 = reflectedLight_2;
    let _e367 = totalEmissiveRadiance;
    outgoingLight = ((_e362.directDiffuse + _e364.indirectDiffuse) + _e367);
    {
        let _e370 = directLight_2;
        let _e377 = directionalLights[0];
        open_3 = clamp((dot(_e370.color, vec3(1f)) / max(dot(_e377.color, vec3(1f)), 0.001f)), 0f, 1f);
        let _e389 = viewMatrix;
        let _e400 = vViewPosition_1;
        let _e403 = cameraPosition;
        wp_2 = ((transpose(mat3x3<f32>(_e389[0].xyz, _e389[1].xyz, _e389[2].xyz)) * -(_e400)) + _e403);
        let _e407 = wp_2;
        let _e409 = wp_2;
        let _e411 = bendAt(_e409.x);
        wp_2.z = (_e407.z + _e411);
        let _e413 = open_3;
        let _e415 = openL;
        let _e416 = uLaneV;
        open_3 = (_e413 * mix(1f, _e415, _e416.x));
        let _e420 = wp_2;
        w_2 = _e420.xz;
        let _e423 = w_2;
        let _e424 = ld;
        let _e427 = ld;
        let _e431 = w_2;
        let _e432 = ld;
        g = (vec2<f32>(dot(_e423, vec2<f32>(-(_e424.y), _e427.x)), dot(_e431, _e432)) / vec2<f32>(1.35f, 1.7f));
        let _e440 = w_2;
        let _e441 = lo;
        let _e445 = uLaneV;
        e_1 = (log2((max((distance(_e440, _e441) * mix(1f, 0.55f, _e445.y)), 2.6f) / 5.5f)) * 0.9f);
        let _e457 = e_1;
        f = floor(_e457);
        let _e462 = e_1;
        let _e463 = f;
        k_1 = smoothstep(0.15f, 0.85f, (_e462 - _e463));
        let _e467 = f;
        s0_ = exp2(_e467);
        let _e470 = g;
        let _e471 = dpdx(_e470);
        let _e472 = s0_;
        dx = (_e471 / vec2(_e472));
        let _e476 = g;
        let _e477 = dpdy(_e476);
        let _e478 = s0_;
        dy = (_e477 / vec2(_e478));
        let _e482 = g;
        let _e483 = s0_;
        let _e486 = f;
        let _e491 = dx;
        let _e492 = dy;
        let _e493 = textureSampleGrad(T_gt, S_gt, ((_e482 / vec2(_e483)) + vec2((_e486 * 0.37f))), _e491, _e492);
        let _e495 = g;
        let _e497 = s0_;
        let _e501 = f;
        let _e508 = dx;
        let _e511 = dy;
        let _e514 = textureSampleGrad(T_gt, S_gt, ((_e495 / vec2((2f * _e497))) + vec2(((_e501 + 1f) * 0.37f))), (_e508 * 0.5f), (_e511 * 0.5f));
        let _e516 = k_1;
        st = mix(_e493.xy, _e514.xy, vec2(_e516));
        let _e520 = w_2;
        let _e528 = textureSample(T_uShadeMap, S_uShadeMap, ((_e520 / vec2<f32>(21f, 33f)) + vec2(0.13f)));
        let _e531 = w_2;
        let _e536 = textureSample(T_uShadeMap, S_uShadeMap, (_e531 / vec2<f32>(4.6f, 3.1f)));
        soft_2 = vec4<f32>(_e528.x, 0f, _e536.z, 1f);
        let _e541 = wp_2;
        let _e542 = lampAt(_e541);
        la = _e542;
        let _e544 = open_3;
        let _e545 = la;
        open_3 = clamp((_e544 + (_e545 * 0.5f)), 0f, 1f);
        let _e552 = open_3;
        let _e553 = band_2;
        let _e554 = w_2;
        let _e555 = soft_2;
        let _e556 = turfTone(_e552, _e553, _e554, _e555);
        let _e557 = st;
        let _e563 = open_3;
        let _e568 = k_1;
        let _e571 = k_1;
        let _e577 = st;
        let _e581 = open_3;
        t_2 = ((_e556 + (((_e557.x - 0.44f) * mix(0.2f, 0.36f, _e563)) * (1f + ((0.5f * _e568) * (1f - _e571))))) + (_e577.y * mix(0.04f, 0.2f, _e581)));
        let _e586 = uLaneV;
        if (_e586.x > 0.5f) {
            let _e591 = st;
            let _e599 = open_3;
            let _e602 = t_2;
            let _e607 = w_2;
            let _e608 = lo;
            t_2 = mix(((0.02f + ((_e591.x - 0.44f) * 0.2f)) + (0.1f * _e599)), (_e602 - 0.04f), smoothstep(4f, 13f, distance(_e607, _e608)));
        }
        let _e612 = t_2;
        let _e613 = turfCol(_e612);
        let _e615 = la;
        outgoingLight = (_e613 * (vec3(1f) + (_e615 * vec3<f32>(0.5f, 0.24f, 0f))));
    }
    diffuseColor_2.w = 1f;
    let _e626 = outgoingLight;
    let _e627 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e626.x, _e626.y, _e626.z, _e627.w);
    let _e633 = pc_fragColor;
    let _e634 = linearToOutputTexel(_e633);
    pc_fragColor = _e634;
    let _e635 = fogNear;
    let _e636 = fogFar;
    let _e637 = vFogDepth_1;
    fogFactor = smoothstep(_e635, _e636, _e637);
    let _e640 = pc_fragColor;
    let _e642 = pc_fragColor;
    let _e644 = fogColor;
    let _e645 = fogFactor;
    let _e647 = mix(_e642.xyz, _e644, vec3(_e645));
    pc_fragColor.x = _e647.x;
    pc_fragColor.y = _e647.y;
    pc_fragColor.z = _e647.z;
    return;
}

fn main_2() {
    let _e52 = global.u[12];
    let _e55 = global.u[13];
    let _e58 = global.u[14];
    let _e61 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w), vec4<f32>(_e61.x, _e61.y, _e61.z, _e61.w));
    let _e85 = global.u[19];
    uBend = _e85.xy;
    let _e92 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e92.x;
    let _e99 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e99.y;
    let _e106 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e106.z;
    let _e113 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e113.w;
    let _e120 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e120.xy;
    let _e124 = global.u[29];
    cameraPosition = _e124.xyz;
    let _e128 = global.u[29];
    isOrthographic = bitcast<i32>(_e128.w);
    let _e133 = global.u[30];
    ld = _e133.xy;
    let _e137 = global.u[31];
    diffuse = _e137.xyz;
    let _e141 = global.u[32];
    emissive = _e141.xyz;
    let _e145 = global.u[32];
    opacity = _e145.w;
    let _e149 = global.u[33];
    fogColor = _e149.xyz;
    let _e153 = global.u[33];
    fogNear = _e153.w;
    let _e157 = global.u[34];
    fogFar = _e157.x;
    let _e161 = global.u[35];
    uShadeP = _e161.xyzw;
    let _e165 = global.u[36];
    uLaneV = _e165.xy;
    let _e169 = global.u[36];
    receiveShadow = bitcast<i32>(_e169.z);
    let _e174 = global.u[37];
    ambientLightColor_2 = _e174.xyz;
    let _e181 = global.u[38];
    directionalLights[0i].direction = _e181.xyz;
    let _e188 = global.u[39];
    directionalLights[0i].color = _e188.xyz;
    let _e195 = global.u[40];
    hemisphereLights[0i].direction = _e195.xyz;
    let _e202 = global.u[41];
    hemisphereLights[0i].skyColor = _e202.xyz;
    let _e209 = global.u[42];
    hemisphereLights[0i].groundColor = _e209.xyz;
    let _e215 = global.u[43];
    uTurf[0i] = _e215.xyz;
    let _e221 = global.u[44];
    uTurf[1i] = _e221.xyz;
    let _e227 = global.u[45];
    uTurf[2i] = _e227.xyz;
    let _e233 = global.u[46];
    uTurf[3i] = _e233.xyz;
    let _e239 = global.u[47];
    uTurf[4i] = _e239.xyz;
    let _e245 = global.u[48];
    uTurf[5i] = _e245.xyz;
    let _e249 = global.u[49];
    lo = _e249.xy;
    main_1();
    let _e253 = gl_FragCoord_1;
    pc_fragColor.w = _e253.w;
    return;
}

@fragment
fn main(@location(1) vMapUv: vec2<f32>, @location(2) vFogDepth: f32, @location(3) vNormal: vec3<f32>, @location(0) vViewPosition: vec3<f32>, @location(4) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vMapUv_1 = vMapUv;
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e111 = pc_fragColor;
    return FragmentOutput(_e111);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
