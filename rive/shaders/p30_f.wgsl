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
    u: array<vec4<f32>, 45>,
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
var<private> emissiveMapTransform: mat3x3<f32>;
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
var<private> ambientLightColor_2: vec3<f32>;
var<private> directionalLights: array<DirectionalLight, 1>;
var<private> hemisphereLights: array<HemisphereLight, 1>;
@group(1) @binding(0)
var T_map: texture_2d<f32>;
@group(1) @binding(1)
var S_map: sampler;
@group(1) @binding(2)
var T_emissiveMap: texture_2d<f32>;
@group(1) @binding(3)
var S_emissiveMap: sampler;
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
var<private> vEmissiveMapUv_1: vec2<f32>;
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
    let _e40 = x_1;
    let _e42 = x_1;
    let _e44 = x_1;
    let _e45 = x_1;
    return (sign(_e40) * log((abs(_e42) + sqrt(((_e44 * _e45) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e40 = p_1;
    let _e43 = p_1;
    return vec2<f32>(_e40.x, (1f - _e43.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e41 = x_3;
    (*i) = trunc(_e41);
    let _e43 = x_3;
    let _e44 = (*i);
    return (_e43 - _e44);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e40 = c_1;
    let _e45 = c_1;
    let _e58 = c_1;
    let _e61 = mix((_e40.xyz / vec3(12.92f)), pow(((_e45.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e58.xyz));
    let _e62 = c_1;
    return vec4<f32>(_e61.x, _e61.y, _e61.z, _e62.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e47 = value_1;
    return _e47;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e47 = value_3;
    let _e65 = (_e47.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e66 = value_3;
    let _e72 = LinearTransferOETF(vec4<f32>(_e65.x, _e65.y, _e65.z, _e66.w));
    return _e72;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e48 = diffuseColor_1;
    return (0.31830987f * _e48);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e47 = x_5;
    let _e48 = uBend;
    u = ((_e47 - _e48.x) - 4f);
    let _e54 = uBend;
    let _e58 = u;
    let _e59 = u;
    let _e60 = u;
    return ((_e54.y * 0.0535f) * (_e58 + sqrt(((_e59 * _e60) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e50 = v_1;
    return dot(_e50, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e55 = p_3;
    let _e60 = ((_e55.x - 3.4f) + 25.6f);
    e = ((_e60 - (floor((_e60 / 51.2f)) * 51.2f)) - 25.6f);
    let _e68 = e;
    let _e70 = d;
    if (abs(_e68) < abs(_e70)) {
        {
            let _e73 = e;
            d = _e73;
            k = 0.86f;
        }
    }
    let _e75 = p_3;
    let _e80 = ((_e75.x - 16.5f) + 25.6f);
    e = ((_e80 - (floor((_e80 / 51.2f)) * 51.2f)) - 25.6f);
    let _e88 = e;
    let _e90 = d;
    if (abs(_e88) < abs(_e90)) {
        {
            let _e93 = e;
            d = _e93;
            k = 1f;
        }
    }
    let _e95 = p_3;
    let _e100 = ((_e95.x - 24.55f) + 25.6f);
    e = ((_e100 - (floor((_e100 / 51.2f)) * 51.2f)) - 25.6f);
    let _e108 = e;
    let _e110 = d;
    if (abs(_e108) < abs(_e110)) {
        {
            let _e113 = e;
            d = _e113;
            k = 0.72f;
        }
    }
    let _e115 = p_3;
    let _e120 = ((_e115.x - 33.95f) + 25.6f);
    e = ((_e120 - (floor((_e120 / 51.2f)) * 51.2f)) - 25.6f);
    let _e128 = e;
    let _e130 = d;
    if (abs(_e128) < abs(_e130)) {
        {
            let _e133 = e;
            d = _e133;
            k = 0.57f;
        }
    }
    let _e135 = p_3;
    let _e140 = ((_e135.x - 46f) + 25.6f);
    e = ((_e140 - (floor((_e140 / 51.2f)) * 51.2f)) - 25.6f);
    let _e148 = e;
    let _e150 = d;
    if (abs(_e148) < abs(_e150)) {
        {
            let _e153 = e;
            d = _e153;
            k = 0.8f;
        }
    }
    let _e155 = d;
    let _e156 = p_3;
    let _e159 = k;
    let _e162 = p_3;
    l = vec3<f32>(_e155, (_e156.y - (3.76f * _e159)), (_e162.z - 1.68f));
    let _e168 = l;
    let _e171 = l;
    let _e172 = l;
    return vec4<f32>(_e168.x, _e168.y, _e168.z, (3.2f / (1.5f + dot(_e171, _e172))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e50 = v_3;
    let _e55 = asinh_(((_e50 - 3f) / 12f));
    return ((_e55 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e50 = v_5;
    let _e55 = asinh_(((_e50 - 0f) / 8f));
    return ((_e55 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e51 = uLaneV;
    if (_e51.x > 0.5f) {
        {
            let _e55 = sq_1;
            let _e60 = sq_1;
            let _e69 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e55.x / 51.2f), (1f - ((_e60.y - -5.2f) / 9f))), lod_());
            gl = _e69.x;
            let _e74 = gl;
            let _e75 = sq_1;
            let _e80 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e75 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e88 = gl;
            let _e93 = gl;
            o = smoothstep(0.4f, 0.62f, (_e74 + ((((_e80.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e88)) * smoothstep(1.02f, 0.7f, _e93))));
        }
    } else {
        {
            let _e98 = sq_1;
            let _e99 = uShadeP;
            let _e105 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e98 + _e99.xy) / vec2(62f)), lod_());
            big = _e105.x;
            let _e108 = sq_1;
            let _e111 = uLaneV;
            sq_1 = (_e108 * (1f - (2f * _e111.y)));
            let _e116 = sq_1;
            let _e118 = mapX(_e116.x);
            let _e120 = sq_1;
            let _e122 = mapZ(_e120.y);
            let _e125 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e118, (1f - _e122)), lod_());
            tt = _e125.xy;
            let _e128 = tt;
            let _e130 = tt;
            let _e132 = uLaneV;
            tr = mix(_e128.x, _e130.y, _e132.y);
            let _e136 = tr;
            let _e137 = sq_1;
            let _e142 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e137 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e150 = tr;
            let _e155 = tr;
            tr = (_e136 + ((((_e142.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e150)) * smoothstep(1f, 0.7f, _e155)));
            let _e163 = tr;
            let _e170 = tr;
            let _e178 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e163))) - (0.5f * smoothstep(0.62f, 0.82f, _e170))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e178 + 0.07f))));
        }
    }
    let _e184 = o;
    return _e184;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e50 = ambientLightColor_1;
    irradiance = _e50;
    let _e52 = irradiance;
    return _e52;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e52 = directionalLight_1;
    (*light).color = _e52.color;
    let _e55 = directionalLight_1;
    (*light).direction = _e55.direction;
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
    let _e52 = normal_1;
    let _e53 = hemiLight_1;
    dotNL = dot(_e52, _e53.direction);
    let _e58 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e58) + 0.5f);
    let _e63 = hemiLight_1;
    let _e65 = hemiLight_1;
    let _e67 = hemiDiffuseWeight;
    irradiance_1 = mix(_e63.groundColor, _e65.skyColor, vec3(_e67));
    let _e71 = irradiance_1;
    return _e71;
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
    let _e61 = geometryNormal_1;
    let _e62 = directLight_1;
    dotNL_1 = clamp(dot(_e61, _e62.direction), 0f, 1f);
    let _e69 = dotNL_1;
    let _e70 = directLight_1;
    irradiance_2 = (_e69 * _e70.color);
    let _e75 = (*reflectedLight);
    let _e77 = irradiance_2;
    let _e78 = material_1;
    let _e80 = BRDF_Lambert(_e78.diffuseColor);
    (*reflectedLight).directDiffuse = (_e75.directDiffuse + (_e77 * _e80));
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
    let _e62 = (*reflectedLight_1);
    let _e64 = irradiance_4;
    let _e65 = material_3;
    let _e67 = BRDF_Lambert(_e65.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e62.indirectDiffuse + (_e64 * _e67));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e52 = uv_1;
    let _e53 = fl(_e52);
    let _e54 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e53, 0.0);
    let _e55 = unpackRGBAToDepth(_e54);
    depth = _e55;
    let _e57 = compare_1;
    let _e58 = depth;
    return step(_e57, _e58);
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
    let _e60 = shadowCoord_1;
    let _e62 = shadowCoord_1;
    let _e64 = shadowCoord_1;
    let _e67 = (_e62.xyz / vec3(_e64.w));
    shadowCoord_1.x = _e67.x;
    shadowCoord_1.y = _e67.y;
    shadowCoord_1.z = _e67.z;
    let _e75 = shadowCoord_1;
    let _e77 = shadowBias_1;
    shadowCoord_1.z = (_e75.z + _e77);
    let _e79 = shadowCoord_1;
    let _e83 = shadowCoord_1;
    let _e88 = shadowCoord_1;
    let _e93 = shadowCoord_1;
    inFrustum = ((((_e79.x >= 0f) && (_e83.x <= 1f)) && (_e88.y >= 0f)) && (_e93.y <= 1f));
    let _e99 = inFrustum;
    let _e100 = shadowCoord_1;
    frustumTest = (_e99 && (_e100.z <= 1f));
    let _e106 = frustumTest;
    if _e106 {
        {
            let _e108 = shadowMapSize_1;
            ts = (vec2(1f) / _e108);
            let _e112 = shadowCoord_1;
            let _e114 = shadowMapSize_1;
            su = ((_e112.xy * _e114) - vec2(0.5f));
            let _e120 = su;
            sf = fract(_e120);
            let _e123 = su;
            let _e128 = ts;
            su = ((floor(_e123) + vec2(0.5f)) * _e128);
            let _e130 = su;
            let _e131 = shadowCoord_1;
            let _e133 = texture2DCompare(_e130, _e131.z);
            let _e134 = su;
            let _e135 = ts;
            let _e140 = shadowCoord_1;
            let _e142 = texture2DCompare((_e134 + vec2<f32>(_e135.x, 0f)), _e140.z);
            let _e143 = sf;
            let _e146 = su;
            let _e148 = ts;
            let _e152 = shadowCoord_1;
            let _e154 = texture2DCompare((_e146 + vec2<f32>(0f, _e148.y)), _e152.z);
            let _e155 = su;
            let _e156 = ts;
            let _e158 = shadowCoord_1;
            let _e160 = texture2DCompare((_e155 + _e156), _e158.z);
            let _e161 = sf;
            let _e164 = sf;
            shadow = mix(mix(_e133, _e142, _e143.x), mix(_e154, _e160, _e161.x), _e164.y);
        }
    }
    let _e168 = shadow;
    let _e169 = shadowIntensity_1;
    return mix(1f, _e168, _e169);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var sampledDiffuseColor: vec4<f32>;
    var specularStrength: f32;
    var local: f32;
    var faceDirection: f32;
    var normal_2: vec3<f32>;
    var nonPerturbedNormal: vec3<f32>;
    var emissiveColor: vec4<f32>;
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
    var fogFactor: f32;

    let _e48 = diffuse;
    let _e49 = opacity;
    diffuseColor_2 = vec4<f32>(_e48.x, _e48.y, _e48.z, _e49);
    let _e65 = emissive;
    totalEmissiveRadiance = _e65;
    let _e67 = vMapUv_1;
    let _e68 = textureSample(T_map, S_map, _e67);
    let _e69 = S2L(_e68);
    sampledDiffuseColor = _e69;
    let _e71 = diffuseColor_2;
    let _e72 = sampledDiffuseColor;
    diffuseColor_2 = (_e71 * _e72);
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
    let _e88 = faceDirection;
    normal_2 = (_e87 * _e88);
    let _e90 = normal_2;
    nonPerturbedNormal = _e90;
    let _e92 = vEmissiveMapUv_1;
    let _e93 = textureSample(T_emissiveMap, S_emissiveMap, _e92);
    let _e94 = S2L(_e93);
    emissiveColor = _e94;
    let _e96 = totalEmissiveRadiance;
    let _e97 = emissiveColor;
    totalEmissiveRadiance = (_e96 * _e97.xyz);
    let _e102 = diffuseColor_2;
    material_4.diffuseColor = _e102.xyz;
    let _e105 = specularStrength;
    material_4.specularStrength = _e105;
    let _e108 = vViewPosition_1;
    geometryPosition_4 = -(_e108);
    let _e111 = normal_2;
    geometryNormal_4 = _e111;
    let _e113 = isOrthographic;
    if (_e113 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e123 = vViewPosition_1;
        local_1 = normalize(_e123);
    }
    let _e126 = local_1;
    geometryViewDir_4 = _e126;
    let _e136 = directionalLights[0];
    directionalLight_2 = _e136;
    let _e137 = directionalLight_2;
    getDirectionalLightInfo(_e137, (&directLight_2));
    {
        let _e140 = viewMatrix;
        let _e151 = vViewPosition_1;
        let _e154 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e140[0].xyz, _e140[1].xyz, _e140[2].xyz)) * -(_e151)) + _e154);
        let _e158 = wp;
        let _e160 = wp;
        let _e162 = bendAt(_e160.x);
        wp.z = (_e158.z + _e162);
        let _e164 = wp;
        let _e166 = uLaneV;
        if (_e166.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e180 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e180.y)));
        }
        let _e186 = local_2;
        let _e187 = wp;
        sq_2 = (_e164.xz + (_e186 * _e187.y));
        let _e193 = sq_2;
        let _e194 = sunOpen(_e193);
        open = _e194;
        let _e195 = open;
        openL = _e195;
        let _e196 = wp;
        let _e200 = uLaneV;
        out = (length(_e196.xz) * (1f - _e200.x));
        let _e206 = directLight_2;
        let _e209 = open;
        let _e211 = uLaneV;
        let _e214 = uShadeP;
        let _e221 = out;
        let _e229 = uShadeP;
        let _e233 = out;
        directLight_2.color = (_e206.color * (mix(1f, _e209, (((1f - _e211.x) * _e214.z) * (1f - (0.55f * smoothstep(56f, 72f, _e221))))) * mix(1f, 0.16f, (_e229.w * smoothstep(57f, 74f, _e233)))));
    }
    let _e241 = directionalLightShadows[0];
    directionalLightShadow = _e241;
    let _e243 = directLight_2;
    let _e245 = directLight_2;
    let _e247 = receiveShadow;
    if (_e245.visible && (_e247 != 0i)) {
        let _e251 = directionalLightShadow;
        let _e253 = directionalLightShadow;
        let _e255 = directionalLightShadow;
        let _e257 = directionalLightShadow;
        let _e259 = vDirectionalShadowCoord0_1;
        let _e260 = getShadow(_e251.shadowMapSize, _e253.shadowIntensity, _e255.shadowBias, _e257.shadowRadius, _e259);
        local_3 = _e260;
    } else {
        local_3 = 1f;
    }
    let _e263 = local_3;
    directLight_2.color = (_e243.color * _e263);
    let _e265 = directLight_2;
    let _e266 = geometryPosition_4;
    let _e267 = geometryNormal_4;
    let _e268 = geometryViewDir_4;
    let _e269 = geometryClearcoatNormal_4;
    let _e270 = material_4;
    RE_Direct_Lambert(_e265, _e266, _e267, _e268, _e269, _e270, (&reflectedLight_2));
    let _e276 = ambientLightColor_2;
    let _e277 = getAmbientLightIrradiance(_e276);
    irradiance_5 = _e277;
    let _e279 = irradiance_5;
    let _e282 = hemisphereLights[0];
    let _e283 = geometryNormal_4;
    let _e284 = getHemisphereLightIrradiance(_e282, _e283);
    irradiance_5 = (_e279 + _e284);
    let _e289 = uLaneV;
    let _e291 = uShadeP;
    if ((_e289.x * _e291.w) > 0.01f) {
        {
            let _e296 = viewMatrix;
            let _e307 = vViewPosition_1;
            let _e310 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e296[0].xyz, _e296[1].xyz, _e296[2].xyz)) * -(_e307)) + _e310);
            let _e314 = wp_1;
            let _e316 = wp_1;
            let _e318 = bendAt(_e316.x);
            wp_1.z = (_e314.z + _e318);
            let _e320 = wp_1;
            let _e321 = lampTo(_e320);
            lp = _e321;
            let _e323 = diffuseColor_2;
            let _e330 = uShadeP;
            let _e335 = normal_2;
            let _e336 = viewMatrix;
            let _e346 = lp;
            let _e357 = lp;
            lampL = ((((_e323.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e330.w) * (0.35f + (0.65f * max(dot(_e335, normalize((mat3x3<f32>(_e336[0].xyz, _e336[1].xyz, _e336[2].xyz) * -(_e346.xyz)))), 0f)))) * _e357.w);
            let _e361 = reflectedLight_2;
            let _e363 = lampL;
            reflectedLight_2.directDiffuse = (_e361.directDiffuse + _e363);
        }
    }
    let _e365 = irradiance_5;
    let _e366 = geometryPosition_4;
    let _e367 = geometryNormal_4;
    let _e368 = geometryViewDir_4;
    let _e369 = geometryClearcoatNormal_4;
    let _e370 = material_4;
    RE_IndirectDiffuse_Lambert(_e365, _e366, _e367, _e368, _e369, _e370, (&reflectedLight_2));
    let _e373 = reflectedLight_2;
    let _e375 = reflectedLight_2;
    let _e378 = totalEmissiveRadiance;
    outgoingLight = ((_e373.directDiffuse + _e375.indirectDiffuse) + _e378);
    diffuseColor_2.w = 1f;
    let _e383 = outgoingLight;
    let _e384 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e383.x, _e383.y, _e383.z, _e384.w);
    let _e390 = pc_fragColor;
    let _e391 = linearToOutputTexel(_e390);
    pc_fragColor = _e391;
    let _e392 = fogNear;
    let _e393 = fogFar;
    let _e394 = vFogDepth_1;
    fogFactor = smoothstep(_e392, _e393, _e394);
    let _e397 = pc_fragColor;
    let _e399 = pc_fragColor;
    let _e401 = fogColor;
    let _e402 = fogFactor;
    let _e404 = mix(_e399.xyz, _e401, vec3(_e402));
    pc_fragColor.x = _e404.x;
    pc_fragColor.y = _e404.y;
    pc_fragColor.z = _e404.z;
    return;
}

fn main_2() {
    let _e51 = global.u[12];
    let _e54 = global.u[13];
    let _e57 = global.u[14];
    let _e60 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w), vec4<f32>(_e60.x, _e60.y, _e60.z, _e60.w));
    let _e84 = global.u[19];
    uBend = _e84.xy;
    let _e91 = global.u[30];
    directionalLightShadows[0i].shadowIntensity = _e91.x;
    let _e98 = global.u[30];
    directionalLightShadows[0i].shadowBias = _e98.y;
    let _e105 = global.u[30];
    directionalLightShadows[0i].shadowNormalBias = _e105.z;
    let _e112 = global.u[30];
    directionalLightShadows[0i].shadowRadius = _e112.w;
    let _e119 = global.u[31];
    directionalLightShadows[0i].shadowMapSize = _e119.xy;
    let _e123 = global.u[32];
    cameraPosition = _e123.xyz;
    let _e127 = global.u[32];
    isOrthographic = bitcast<i32>(_e127.w);
    let _e132 = global.u[33];
    diffuse = _e132.xyz;
    let _e136 = global.u[34];
    emissive = _e136.xyz;
    let _e140 = global.u[34];
    opacity = _e140.w;
    let _e144 = global.u[35];
    fogColor = _e144.xyz;
    let _e148 = global.u[35];
    fogNear = _e148.w;
    let _e152 = global.u[36];
    fogFar = _e152.x;
    let _e156 = global.u[37];
    uShadeP = _e156.xyzw;
    let _e160 = global.u[38];
    uLaneV = _e160.xy;
    let _e164 = global.u[38];
    receiveShadow = bitcast<i32>(_e164.z);
    let _e169 = global.u[39];
    ambientLightColor_2 = _e169.xyz;
    let _e176 = global.u[40];
    directionalLights[0i].direction = _e176.xyz;
    let _e183 = global.u[41];
    directionalLights[0i].color = _e183.xyz;
    let _e190 = global.u[42];
    hemisphereLights[0i].direction = _e190.xyz;
    let _e197 = global.u[43];
    hemisphereLights[0i].skyColor = _e197.xyz;
    let _e204 = global.u[44];
    hemisphereLights[0i].groundColor = _e204.xyz;
    main_1();
    let _e208 = gl_FragCoord_1;
    pc_fragColor.w = _e208.w;
    return;
}

@fragment
fn main(@location(1) vMapUv: vec2<f32>, @location(2) vEmissiveMapUv: vec2<f32>, @location(3) vFogDepth: f32, @location(4) vNormal: vec3<f32>, @location(0) vViewPosition: vec3<f32>, @location(5) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vMapUv_1 = vMapUv;
    vEmissiveMapUv_1 = vEmissiveMapUv;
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
