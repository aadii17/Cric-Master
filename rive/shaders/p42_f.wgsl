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
var<private> ambientLightColor_2: vec3<f32>;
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
var<private> vB_1: vec2<f32>;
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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e41 = value_1;
    return _e41;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e41 = value_3;
    let _e59 = (_e41.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e60 = value_3;
    let _e66 = LinearTransferOETF(vec4<f32>(_e59.x, _e59.y, _e59.z, _e60.w));
    return _e66;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e42 = diffuseColor_1;
    return (0.31830987f * _e42);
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

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e44 = v_1;
    return dot(_e44, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e49 = p_3;
    let _e54 = ((_e49.x - 3.4f) + 25.6f);
    e = ((_e54 - (floor((_e54 / 51.2f)) * 51.2f)) - 25.6f);
    let _e62 = e;
    let _e64 = d;
    if (abs(_e62) < abs(_e64)) {
        {
            let _e67 = e;
            d = _e67;
            k = 0.86f;
        }
    }
    let _e69 = p_3;
    let _e74 = ((_e69.x - 16.5f) + 25.6f);
    e = ((_e74 - (floor((_e74 / 51.2f)) * 51.2f)) - 25.6f);
    let _e82 = e;
    let _e84 = d;
    if (abs(_e82) < abs(_e84)) {
        {
            let _e87 = e;
            d = _e87;
            k = 1f;
        }
    }
    let _e89 = p_3;
    let _e94 = ((_e89.x - 24.55f) + 25.6f);
    e = ((_e94 - (floor((_e94 / 51.2f)) * 51.2f)) - 25.6f);
    let _e102 = e;
    let _e104 = d;
    if (abs(_e102) < abs(_e104)) {
        {
            let _e107 = e;
            d = _e107;
            k = 0.72f;
        }
    }
    let _e109 = p_3;
    let _e114 = ((_e109.x - 33.95f) + 25.6f);
    e = ((_e114 - (floor((_e114 / 51.2f)) * 51.2f)) - 25.6f);
    let _e122 = e;
    let _e124 = d;
    if (abs(_e122) < abs(_e124)) {
        {
            let _e127 = e;
            d = _e127;
            k = 0.57f;
        }
    }
    let _e129 = p_3;
    let _e134 = ((_e129.x - 46f) + 25.6f);
    e = ((_e134 - (floor((_e134 / 51.2f)) * 51.2f)) - 25.6f);
    let _e142 = e;
    let _e144 = d;
    if (abs(_e142) < abs(_e144)) {
        {
            let _e147 = e;
            d = _e147;
            k = 0.8f;
        }
    }
    let _e149 = d;
    let _e150 = p_3;
    let _e153 = k;
    let _e156 = p_3;
    l = vec3<f32>(_e149, (_e150.y - (3.76f * _e153)), (_e156.z - 1.68f));
    let _e162 = l;
    let _e165 = l;
    let _e166 = l;
    return vec4<f32>(_e162.x, _e162.y, _e162.z, (3.2f / (1.5f + dot(_e165, _e166))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e44 = v_3;
    let _e49 = asinh_(((_e44 - 3f) / 12f));
    return ((_e49 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e44 = v_5;
    let _e49 = asinh_(((_e44 - 0f) / 8f));
    return ((_e49 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e45 = uLaneV;
    if (_e45.x > 0.5f) {
        {
            let _e49 = sq_1;
            let _e54 = sq_1;
            let _e63 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e49.x / 51.2f), (1f - ((_e54.y - -5.2f) / 9f))), lod_());
            gl = _e63.x;
            let _e68 = gl;
            let _e69 = sq_1;
            let _e74 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e69 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e82 = gl;
            let _e87 = gl;
            o = smoothstep(0.4f, 0.62f, (_e68 + ((((_e74.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e82)) * smoothstep(1.02f, 0.7f, _e87))));
        }
    } else {
        {
            let _e92 = sq_1;
            let _e93 = uShadeP;
            let _e99 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e92 + _e93.xy) / vec2(62f)), lod_());
            big = _e99.x;
            let _e102 = sq_1;
            let _e105 = uLaneV;
            sq_1 = (_e102 * (1f - (2f * _e105.y)));
            let _e110 = sq_1;
            let _e112 = mapX(_e110.x);
            let _e114 = sq_1;
            let _e116 = mapZ(_e114.y);
            let _e119 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e112, (1f - _e116)), lod_());
            tt = _e119.xy;
            let _e122 = tt;
            let _e124 = tt;
            let _e126 = uLaneV;
            tr = mix(_e122.x, _e124.y, _e126.y);
            let _e130 = tr;
            let _e131 = sq_1;
            let _e136 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e131 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e144 = tr;
            let _e149 = tr;
            tr = (_e130 + ((((_e136.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e144)) * smoothstep(1f, 0.7f, _e149)));
            let _e157 = tr;
            let _e164 = tr;
            let _e172 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e157))) - (0.5f * smoothstep(0.62f, 0.82f, _e164))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e172 + 0.07f))));
        }
    }
    let _e178 = o;
    return _e178;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e44 = ambientLightColor_1;
    irradiance = _e44;
    let _e46 = irradiance;
    return _e46;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e46 = directionalLight_1;
    (*light).color = _e46.color;
    let _e49 = directionalLight_1;
    (*light).direction = _e49.direction;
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
    let _e46 = normal_1;
    let _e47 = hemiLight_1;
    dotNL = dot(_e46, _e47.direction);
    let _e52 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e52) + 0.5f);
    let _e57 = hemiLight_1;
    let _e59 = hemiLight_1;
    let _e61 = hemiDiffuseWeight;
    irradiance_1 = mix(_e57.groundColor, _e59.skyColor, vec3(_e61));
    let _e65 = irradiance_1;
    return _e65;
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
    let _e55 = geometryNormal_1;
    let _e56 = directLight_1;
    dotNL_1 = clamp(dot(_e55, _e56.direction), 0f, 1f);
    let _e63 = dotNL_1;
    let _e64 = directLight_1;
    irradiance_2 = (_e63 * _e64.color);
    let _e69 = (*reflectedLight);
    let _e71 = irradiance_2;
    let _e72 = material_1;
    let _e74 = BRDF_Lambert(_e72.diffuseColor);
    (*reflectedLight).directDiffuse = (_e69.directDiffuse + (_e71 * _e74));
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
    let _e56 = (*reflectedLight_1);
    let _e58 = irradiance_4;
    let _e59 = material_3;
    let _e61 = BRDF_Lambert(_e59.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e56.indirectDiffuse + (_e58 * _e61));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e46 = uv_1;
    let _e47 = fl(_e46);
    let _e48 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e47, 0.0);
    let _e49 = unpackRGBAToDepth(_e48);
    depth = _e49;
    let _e51 = compare_1;
    let _e52 = depth;
    return step(_e51, _e52);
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
    let _e54 = shadowCoord_1;
    let _e56 = shadowCoord_1;
    let _e58 = shadowCoord_1;
    let _e61 = (_e56.xyz / vec3(_e58.w));
    shadowCoord_1.x = _e61.x;
    shadowCoord_1.y = _e61.y;
    shadowCoord_1.z = _e61.z;
    let _e69 = shadowCoord_1;
    let _e71 = shadowBias_1;
    shadowCoord_1.z = (_e69.z + _e71);
    let _e73 = shadowCoord_1;
    let _e77 = shadowCoord_1;
    let _e82 = shadowCoord_1;
    let _e87 = shadowCoord_1;
    inFrustum = ((((_e73.x >= 0f) && (_e77.x <= 1f)) && (_e82.y >= 0f)) && (_e87.y <= 1f));
    let _e93 = inFrustum;
    let _e94 = shadowCoord_1;
    frustumTest = (_e93 && (_e94.z <= 1f));
    let _e100 = frustumTest;
    if _e100 {
        {
            let _e102 = shadowMapSize_1;
            ts = (vec2(1f) / _e102);
            let _e106 = shadowCoord_1;
            let _e108 = shadowMapSize_1;
            su = ((_e106.xy * _e108) - vec2(0.5f));
            let _e114 = su;
            sf = fract(_e114);
            let _e117 = su;
            let _e122 = ts;
            su = ((floor(_e117) + vec2(0.5f)) * _e122);
            let _e124 = su;
            let _e125 = shadowCoord_1;
            let _e127 = texture2DCompare(_e124, _e125.z);
            let _e128 = su;
            let _e129 = ts;
            let _e134 = shadowCoord_1;
            let _e136 = texture2DCompare((_e128 + vec2<f32>(_e129.x, 0f)), _e134.z);
            let _e137 = sf;
            let _e140 = su;
            let _e142 = ts;
            let _e146 = shadowCoord_1;
            let _e148 = texture2DCompare((_e140 + vec2<f32>(0f, _e142.y)), _e146.z);
            let _e149 = su;
            let _e150 = ts;
            let _e152 = shadowCoord_1;
            let _e154 = texture2DCompare((_e149 + _e150), _e152.z);
            let _e155 = sf;
            let _e158 = sf;
            shadow = mix(mix(_e127, _e136, _e137.x), mix(_e148, _e154, _e155.x), _e158.y);
        }
    }
    let _e162 = shadow;
    let _e163 = shadowIntensity_1;
    return mix(1f, _e162, _e163);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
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
    var open: f32;
    var out: f32;
    var local_3: f32;
    var iblIrradiance: vec3<f32> = vec3(0f);
    var irradiance_5: vec3<f32>;
    var lampL: vec3<f32> = vec3(0f);
    var wp_1: vec3<f32>;
    var lp: vec4<f32>;
    var outgoingLight: vec3<f32>;
    var open_1: f32;
    var nl: f32;
    var rib: f32;
    var t: f32;
    var wp_2: vec3<f32>;
    var lp_1: vec4<f32>;
    var c: vec3<f32>;
    var s: f32;
    var a: f32;
    var b: f32;
    var w: f32;
    var hy: f32;
    var ly: f32;
    var q: f32;
    var d_1: vec3<f32>;
    var e2_: f32;
    var rim: f32;
    var cut: f32;
    var fogFactor: f32;

    let _e42 = diffuse;
    let _e43 = opacity;
    diffuseColor_2 = vec4<f32>(_e42.x, _e42.y, _e42.z, _e43);
    let _e59 = emissive;
    totalEmissiveRadiance = _e59;
    specularStrength = 1f;
    let _e64 = gl_FrontFacing_1;
    if _e64 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e69 = local;
    faceDirection = _e69;
    let _e71 = vNormal_1;
    normal_2 = normalize(_e71);
    let _e74 = normal_2;
    nonPerturbedNormal = _e74;
    let _e78 = diffuseColor_2;
    material_4.diffuseColor = _e78.xyz;
    let _e81 = specularStrength;
    material_4.specularStrength = _e81;
    let _e84 = vViewPosition_1;
    geometryPosition_4 = -(_e84);
    let _e87 = normal_2;
    geometryNormal_4 = _e87;
    let _e89 = isOrthographic;
    if (_e89 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e99 = vViewPosition_1;
        local_1 = normalize(_e99);
    }
    let _e102 = local_1;
    geometryViewDir_4 = _e102;
    let _e112 = directionalLights[0];
    directionalLight_2 = _e112;
    let _e113 = directionalLight_2;
    getDirectionalLightInfo(_e113, (&directLight_2));
    {
        let _e116 = viewMatrix;
        let _e127 = vViewPosition_1;
        let _e130 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e116[0].xyz, _e116[1].xyz, _e116[2].xyz)) * -(_e127)) + _e130);
        let _e134 = wp;
        let _e136 = wp;
        let _e138 = bendAt(_e136.x);
        wp.z = (_e134.z + _e138);
        let _e140 = wp;
        let _e142 = uLaneV;
        if (_e142.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e156 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e156.y)));
        }
        let _e162 = local_2;
        let _e163 = wp;
        sq_2 = (_e140.xz + (_e162 * _e163.y));
        let _e169 = sq_2;
        let _e170 = sunOpen(_e169);
        open = _e170;
        let _e171 = open;
        openL = _e171;
        let _e172 = wp;
        let _e176 = uLaneV;
        out = (length(_e172.xz) * (1f - _e176.x));
        let _e182 = directLight_2;
        let _e185 = open;
        let _e187 = uLaneV;
        let _e190 = uShadeP;
        let _e197 = out;
        let _e205 = uShadeP;
        let _e209 = out;
        directLight_2.color = (_e182.color * (mix(1f, _e185, (((1f - _e187.x) * _e190.z) * (1f - (0.55f * smoothstep(56f, 72f, _e197))))) * mix(1f, 0.16f, (_e205.w * smoothstep(57f, 74f, _e209)))));
    }
    let _e217 = directionalLightShadows[0];
    directionalLightShadow = _e217;
    let _e219 = directLight_2;
    let _e221 = directLight_2;
    let _e223 = receiveShadow;
    if (_e221.visible && (_e223 != 0i)) {
        let _e227 = directionalLightShadow;
        let _e229 = directionalLightShadow;
        let _e231 = directionalLightShadow;
        let _e233 = directionalLightShadow;
        let _e235 = vDirectionalShadowCoord0_1;
        let _e236 = getShadow(_e227.shadowMapSize, _e229.shadowIntensity, _e231.shadowBias, _e233.shadowRadius, _e235);
        local_3 = _e236;
    } else {
        local_3 = 1f;
    }
    let _e239 = local_3;
    directLight_2.color = (_e219.color * _e239);
    let _e241 = directLight_2;
    let _e242 = geometryPosition_4;
    let _e243 = geometryNormal_4;
    let _e244 = geometryViewDir_4;
    let _e245 = geometryClearcoatNormal_4;
    let _e246 = material_4;
    RE_Direct_Lambert(_e241, _e242, _e243, _e244, _e245, _e246, (&reflectedLight_2));
    let _e252 = ambientLightColor_2;
    let _e253 = getAmbientLightIrradiance(_e252);
    irradiance_5 = _e253;
    let _e255 = irradiance_5;
    let _e258 = hemisphereLights[0];
    let _e259 = geometryNormal_4;
    let _e260 = getHemisphereLightIrradiance(_e258, _e259);
    irradiance_5 = (_e255 + _e260);
    let _e265 = uLaneV;
    let _e267 = uShadeP;
    if ((_e265.x * _e267.w) > 0.01f) {
        {
            let _e272 = viewMatrix;
            let _e283 = vViewPosition_1;
            let _e286 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e272[0].xyz, _e272[1].xyz, _e272[2].xyz)) * -(_e283)) + _e286);
            let _e290 = wp_1;
            let _e292 = wp_1;
            let _e294 = bendAt(_e292.x);
            wp_1.z = (_e290.z + _e294);
            let _e296 = wp_1;
            let _e297 = lampTo(_e296);
            lp = _e297;
            let _e299 = diffuseColor_2;
            let _e306 = uShadeP;
            let _e311 = normal_2;
            let _e312 = viewMatrix;
            let _e322 = lp;
            let _e333 = lp;
            lampL = ((((_e299.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e306.w) * (0.35f + (0.65f * max(dot(_e311, normalize((mat3x3<f32>(_e312[0].xyz, _e312[1].xyz, _e312[2].xyz) * -(_e322.xyz)))), 0f)))) * _e333.w);
            let _e337 = reflectedLight_2;
            let _e339 = lampL;
            reflectedLight_2.directDiffuse = (_e337.directDiffuse + _e339);
        }
    }
    let _e341 = irradiance_5;
    let _e342 = geometryPosition_4;
    let _e343 = geometryNormal_4;
    let _e344 = geometryViewDir_4;
    let _e345 = geometryClearcoatNormal_4;
    let _e346 = material_4;
    RE_IndirectDiffuse_Lambert(_e341, _e342, _e343, _e344, _e345, _e346, (&reflectedLight_2));
    let _e349 = reflectedLight_2;
    let _e351 = reflectedLight_2;
    let _e354 = totalEmissiveRadiance;
    outgoingLight = ((_e349.directDiffuse + _e351.indirectDiffuse) + _e354);
    {
        let _e357 = directLight_2;
        let _e364 = directionalLights[0];
        open_1 = clamp((dot(_e357.color, vec3(1f)) / max(dot(_e364.color, vec3(1f)), 0.001f)), 0f, 1f);
        let _e376 = normal_2;
        let _e377 = directLight_2;
        nl = dot(_e376, normalize((_e377.direction + vec3<f32>(0f, 0f, 0.25f))));
        let _e387 = vB_1;
        let _e391 = vB_1;
        let _e396 = vB_1;
        let _e401 = textureSample(T_uShadeMap, S_uShadeMap, vec2<f32>(((_e387.x * 0.42f) + (_e391.y * 0.02f)), (_e396.y * 0.055f)));
        let _e405 = vB_1;
        let _e409 = vB_1;
        let _e417 = textureSample(T_uShadeMap, S_uShadeMap, (vec2<f32>((_e405.x * 0.9f), (_e409.y * 0.13f)) + vec2(0.4f)));
        rib = (((_e401.y * 0.6f) + (_e417.y * 0.4f)) - 0.5f);
        let _e427 = nl;
        let _e430 = rib;
        let _e434 = nl;
        let _e437 = open_1;
        t = (((0.26f + (0.24f * _e427)) + (_e430 * 0.62f)) + ((max(_e434, 0f) * _e437) * 0.46f));
        let _e443 = viewMatrix;
        let _e454 = vViewPosition_1;
        let _e457 = cameraPosition;
        wp_2 = ((transpose(mat3x3<f32>(_e443[0].xyz, _e443[1].xyz, _e443[2].xyz)) * -(_e454)) + _e457);
        let _e461 = wp_2;
        let _e463 = wp_2;
        let _e465 = bendAt(_e463.x);
        wp_2.z = (_e461.z + _e465);
        let _e467 = wp_2;
        let _e468 = lampTo(_e467);
        lp_1 = _e468;
        let _e470 = t;
        let _e471 = uLaneV;
        let _e473 = uShadeP;
        let _e476 = normal_2;
        let _e477 = viewMatrix;
        let _e487 = lp_1;
        let _e496 = lp_1;
        t = (_e470 + ((((_e471.x * _e473.w) * max(dot(_e476, normalize((mat3x3<f32>(_e477[0].xyz, _e477[1].xyz, _e477[2].xyz) * -(_e487.xyz)))), 0f)) * _e496.w) * 0.6f));
        let _e504 = uR[0];
        let _e507 = uR[1];
        let _e510 = t;
        c = mix(_e504, _e507, vec3(smoothstep(0.08f, 0.3f, _e510)));
        let _e515 = c;
        let _e518 = uR[2];
        let _e521 = t;
        c = mix(_e515, _e518, vec3(smoothstep(0.4f, 0.66f, _e521)));
        let _e525 = c;
        let _e528 = uR[3];
        let _e531 = t;
        c = mix(_e525, _e528, vec3(smoothstep(0.72f, 0.98f, _e531)));
        {
            let _e535 = vB_1;
            let _e541 = vB_1;
            let _e546 = textureSample(T_uShadeMap, S_uShadeMap, vec2<f32>(((_e535.x * 0.62f) + 0.2f), (_e541.y * 0.27f)));
            let _e550 = vB_1;
            let _e554 = vB_1;
            let _e562 = textureSample(T_uShadeMap, S_uShadeMap, (vec2<f32>((_e550.x * 0.3f), (_e554.y * 0.12f)) + vec2(0.6f)));
            let _e567 = nl;
            s = (((_e546.y * 0.7f) + (_e562.x * 0.3f)) + (_e567 * 0.05f));
            let _e572 = c;
            let _e575 = uR[3];
            let _e583 = s;
            c = mix(_e572, (_e575 * vec3<f32>(1.4f, 1.25f, 1.1f)), vec3(smoothstep(0.715f, 0.735f, _e583)));
        }
        {
            let _e587 = wp_2;
            let _e589 = uBend;
            if ((_e587.x - _e589.x) > 46f) {
                discard;
            }
            let _e594 = vB_1;
            let _e598 = vB_1;
            let _e603 = vB_1;
            let _e608 = textureSample(T_uShadeMap, S_uShadeMap, vec2<f32>(((_e594.x * 1.1f) + (_e598.y * 0.05f)), (_e603.y * 0.2f)));
            a = _e608.y;
            let _e611 = vB_1;
            let _e615 = vB_1;
            let _e620 = vB_1;
            let _e628 = textureSample(T_uShadeMap, S_uShadeMap, (vec2<f32>(((_e611.x * 2.3f) - (_e615.y * 0.04f)), (_e620.y * 0.42f)) + vec2(0.3f)));
            b = _e628.y;
            let _e631 = vB_1;
            let _e635 = vB_1;
            let _e643 = textureSample(T_uShadeMap, S_uShadeMap, (vec2<f32>((_e631.x * 0.7f), (_e635.y * 0.2f)) + vec2(0.6f)));
            w = _e643.z;
            let _e648 = wp_2;
            hy = smoothstep(1.5f, 2.8f, _e648.y);
            let _e654 = wp_2;
            ly = smoothstep(0.8f, 1.4f, _e654.y);
            let _e660 = nl;
            let _e663 = a;
            let _e669 = w;
            let _e675 = hy;
            q = ((((0.31f + (0.18f * _e660)) + ((_e663 - 0.5f) * 0.42f)) + ((_e669 - 0.5f) * 0.5f)) - (_e675 * 0.2f));
            let _e682 = uR[0];
            let _e685 = uR[1];
            let _e688 = q;
            d_1 = mix(_e682, _e685, vec3(smoothstep(0.08f, 0.44f, _e688)));
            let _e693 = d_1;
            let _e696 = uR[1];
            let _e699 = uR[2];
            let _e705 = q;
            let _e709 = hy;
            d_1 = mix(_e693, mix(_e696, _e699, vec3(0.42f)), vec3((smoothstep(0.48f, 0.74f, _e705) * (1f - (0.8f * _e709)))));
            let _e715 = vB_1;
            let _e721 = vB_1;
            let _e726 = textureSample(T_uShadeMap, S_uShadeMap, vec2<f32>(((_e715.y * 0.27f) + 0.1f), (_e721.x * 0.16f)));
            e2_ = _e726.x;
            let _e729 = normal_2;
            rim = dot(_e729.xy, vec2<f32>(-0.82f, 0.57f));
            let _e738 = b;
            let _e744 = a;
            let _e752 = e2_;
            let _e757 = hy;
            let _e762 = ly;
            cut = (((((0.8f + ((_e738 - 0.5f) * 0.95f)) + ((_e744 - 0.5f) * 0.5f)) + (smoothstep(0.42f, 0.56f, _e752) * 0.4f)) + (_e757 * 0.2f)) + ((1f - _e762) * 0.6f));
            let _e768 = d_1;
            let _e771 = uR[3];
            let _e772 = cut;
            let _e773 = cut;
            let _e776 = rim;
            d_1 = mix(_e768, _e771, vec3((smoothstep(_e772, (_e773 + 0.06f), _e776) * 0.9f)));
            let _e782 = d_1;
            let _e785 = uR[2];
            let _e788 = uR[3];
            let _e794 = b;
            let _e797 = a;
            let _e804 = rim;
            let _e809 = ly;
            let _e812 = hy;
            d_1 = mix(_e782, mix(_e785, _e788, vec3(0.45f)), vec3(((((smoothstep(0.71f, 0.75f, ((_e794 * 0.55f) + (_e797 * 0.45f))) * smoothstep(0f, 0.5f, _e804)) * 0.7f) * _e809) * (1f - _e812))));
            let _e817 = d_1;
            let _e818 = c;
            let _e819 = uLaneV;
            let _e822 = uShadeP;
            let _e825 = normal_2;
            let _e826 = viewMatrix;
            let _e836 = lp_1;
            let _e845 = lp_1;
            d_1 = (_e817 + (((((_e818 * _e819.x) * _e822.w) * max(dot(_e825, normalize((mat3x3<f32>(_e826[0].xyz, _e826[1].xyz, _e826[2].xyz) * -(_e836.xyz)))), 0f)) * _e845.w) * 0.5f));
            let _e851 = d_1;
            c = _e851;
        }
        let _e852 = c;
        outgoingLight = _e852;
    }
    diffuseColor_2.w = 1f;
    let _e855 = outgoingLight;
    let _e856 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e855.x, _e855.y, _e855.z, _e856.w);
    let _e862 = pc_fragColor;
    let _e863 = linearToOutputTexel(_e862);
    pc_fragColor = _e863;
    let _e864 = fogNear;
    let _e865 = fogFar;
    let _e866 = vFogDepth_1;
    fogFactor = smoothstep(_e864, _e865, _e866);
    let _e869 = pc_fragColor;
    let _e871 = pc_fragColor;
    let _e873 = fogColor;
    let _e874 = fogFactor;
    let _e876 = mix(_e871.xyz, _e873, vec3(_e874));
    pc_fragColor.x = _e876.x;
    pc_fragColor.y = _e876.y;
    pc_fragColor.z = _e876.z;
    return;
}

fn main_2() {
    let _e45 = global.u[12];
    let _e48 = global.u[13];
    let _e51 = global.u[14];
    let _e54 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w));
    let _e78 = global.u[19];
    uBend = _e78.xy;
    let _e85 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e85.x;
    let _e92 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e92.y;
    let _e99 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e99.z;
    let _e106 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e106.w;
    let _e113 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e113.xy;
    let _e117 = global.u[26];
    cameraPosition = _e117.xyz;
    let _e121 = global.u[26];
    isOrthographic = bitcast<i32>(_e121.w);
    let _e128 = global.u[27];
    uR[0i] = _e128.xyz;
    let _e134 = global.u[28];
    uR[1i] = _e134.xyz;
    let _e140 = global.u[29];
    uR[2i] = _e140.xyz;
    let _e146 = global.u[30];
    uR[3i] = _e146.xyz;
    let _e150 = global.u[31];
    diffuse = _e150.xyz;
    let _e154 = global.u[32];
    emissive = _e154.xyz;
    let _e158 = global.u[32];
    opacity = _e158.w;
    let _e162 = global.u[33];
    fogColor = _e162.xyz;
    let _e166 = global.u[33];
    fogNear = _e166.w;
    let _e170 = global.u[34];
    fogFar = _e170.x;
    let _e174 = global.u[35];
    uShadeP = _e174.xyzw;
    let _e178 = global.u[36];
    uLaneV = _e178.xy;
    let _e182 = global.u[36];
    receiveShadow = bitcast<i32>(_e182.z);
    let _e187 = global.u[37];
    ambientLightColor_2 = _e187.xyz;
    let _e194 = global.u[38];
    directionalLights[0i].direction = _e194.xyz;
    let _e201 = global.u[39];
    directionalLights[0i].color = _e201.xyz;
    let _e208 = global.u[40];
    hemisphereLights[0i].direction = _e208.xyz;
    let _e215 = global.u[41];
    hemisphereLights[0i].skyColor = _e215.xyz;
    let _e222 = global.u[42];
    hemisphereLights[0i].groundColor = _e222.xyz;
    main_1();
    let _e226 = gl_FragCoord_1;
    pc_fragColor.w = _e226.w;
    return;
}

@fragment
fn main(@location(0) vB: vec2<f32>, @location(2) vFogDepth: f32, @location(3) vNormal: vec3<f32>, @location(1) vViewPosition: vec3<f32>, @location(4) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vB_1 = vB;
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e97 = pc_fragColor;
    return FragmentOutput(_e97);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
