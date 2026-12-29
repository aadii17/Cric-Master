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
var<private> uC: array<vec3<f32>, 4>;
var<private> uS: array<vec3<f32>, 3>;
var<private> uW: array<vec3<f32>, 1>;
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
var T_gr: texture_2d<f32>;
@group(1) @binding(1)
var S_gr: sampler;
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
var<private> gw_1: vec2<f32>;
var<private> vMapUv_1: vec2<f32>;
var<private> vFogDepth_1: f32;
var<private> vNormal_1: vec3<f32>;
var<private> vViewPosition_1: vec3<f32>;
var<private> vDirectionalShadowCoord0_1: vec4<f32>;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FrontFacing_1: bool;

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
    let _e49 = value_1;
    return _e49;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e49 = value_3;
    let _e67 = (_e49.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e68 = value_3;
    let _e74 = LinearTransferOETF(vec4<f32>(_e67.x, _e67.y, _e67.z, _e68.w));
    return _e74;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e50 = diffuseColor_1;
    return (0.31830987f * _e50);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e49 = x_5;
    let _e50 = uBend;
    u = ((_e49 - _e50.x) - 4f);
    let _e56 = uBend;
    let _e60 = u;
    let _e61 = u;
    let _e62 = u;
    return ((_e56.y * 0.0535f) * (_e60 + sqrt(((_e61 * _e62) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e52 = v_1;
    return dot(_e52, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e57 = p_3;
    let _e62 = ((_e57.x - 3.4f) + 25.6f);
    e = ((_e62 - (floor((_e62 / 51.2f)) * 51.2f)) - 25.6f);
    let _e70 = e;
    let _e72 = d;
    if (abs(_e70) < abs(_e72)) {
        {
            let _e75 = e;
            d = _e75;
            k = 0.86f;
        }
    }
    let _e77 = p_3;
    let _e82 = ((_e77.x - 16.5f) + 25.6f);
    e = ((_e82 - (floor((_e82 / 51.2f)) * 51.2f)) - 25.6f);
    let _e90 = e;
    let _e92 = d;
    if (abs(_e90) < abs(_e92)) {
        {
            let _e95 = e;
            d = _e95;
            k = 1f;
        }
    }
    let _e97 = p_3;
    let _e102 = ((_e97.x - 24.55f) + 25.6f);
    e = ((_e102 - (floor((_e102 / 51.2f)) * 51.2f)) - 25.6f);
    let _e110 = e;
    let _e112 = d;
    if (abs(_e110) < abs(_e112)) {
        {
            let _e115 = e;
            d = _e115;
            k = 0.72f;
        }
    }
    let _e117 = p_3;
    let _e122 = ((_e117.x - 33.95f) + 25.6f);
    e = ((_e122 - (floor((_e122 / 51.2f)) * 51.2f)) - 25.6f);
    let _e130 = e;
    let _e132 = d;
    if (abs(_e130) < abs(_e132)) {
        {
            let _e135 = e;
            d = _e135;
            k = 0.57f;
        }
    }
    let _e137 = p_3;
    let _e142 = ((_e137.x - 46f) + 25.6f);
    e = ((_e142 - (floor((_e142 / 51.2f)) * 51.2f)) - 25.6f);
    let _e150 = e;
    let _e152 = d;
    if (abs(_e150) < abs(_e152)) {
        {
            let _e155 = e;
            d = _e155;
            k = 0.8f;
        }
    }
    let _e157 = d;
    let _e158 = p_3;
    let _e161 = k;
    let _e164 = p_3;
    l = vec3<f32>(_e157, (_e158.y - (3.76f * _e161)), (_e164.z - 1.68f));
    let _e170 = l;
    let _e173 = l;
    let _e174 = l;
    return vec4<f32>(_e170.x, _e170.y, _e170.z, (3.2f / (1.5f + dot(_e173, _e174))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e52 = v_3;
    let _e57 = asinh_(((_e52 - 3f) / 12f));
    return ((_e57 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e52 = v_5;
    let _e57 = asinh_(((_e52 - 0f) / 8f));
    return ((_e57 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e53 = uLaneV;
    if (_e53.x > 0.5f) {
        {
            let _e57 = sq_1;
            let _e62 = sq_1;
            let _e71 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e57.x / 51.2f), (1f - ((_e62.y - -5.2f) / 9f))), lod_());
            gl = _e71.x;
            let _e76 = gl;
            let _e77 = sq_1;
            let _e82 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e77 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e90 = gl;
            let _e95 = gl;
            o = smoothstep(0.4f, 0.62f, (_e76 + ((((_e82.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e90)) * smoothstep(1.02f, 0.7f, _e95))));
        }
    } else {
        {
            let _e100 = sq_1;
            let _e101 = uShadeP;
            let _e107 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e100 + _e101.xy) / vec2(62f)), lod_());
            big = _e107.x;
            let _e110 = sq_1;
            let _e113 = uLaneV;
            sq_1 = (_e110 * (1f - (2f * _e113.y)));
            let _e118 = sq_1;
            let _e120 = mapX(_e118.x);
            let _e122 = sq_1;
            let _e124 = mapZ(_e122.y);
            let _e127 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e120, (1f - _e124)), lod_());
            tt = _e127.xy;
            let _e130 = tt;
            let _e132 = tt;
            let _e134 = uLaneV;
            tr = mix(_e130.x, _e132.y, _e134.y);
            let _e138 = tr;
            let _e139 = sq_1;
            let _e144 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e139 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e152 = tr;
            let _e157 = tr;
            tr = (_e138 + ((((_e144.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e152)) * smoothstep(1f, 0.7f, _e157)));
            let _e165 = tr;
            let _e172 = tr;
            let _e180 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e165))) - (0.5f * smoothstep(0.62f, 0.82f, _e172))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e180 + 0.07f))));
        }
    }
    let _e186 = o;
    return _e186;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e52 = ambientLightColor_1;
    irradiance = _e52;
    let _e54 = irradiance;
    return _e54;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e54 = directionalLight_1;
    (*light).color = _e54.color;
    let _e57 = directionalLight_1;
    (*light).direction = _e57.direction;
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
    let _e54 = normal_1;
    let _e55 = hemiLight_1;
    dotNL = dot(_e54, _e55.direction);
    let _e60 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e60) + 0.5f);
    let _e65 = hemiLight_1;
    let _e67 = hemiLight_1;
    let _e69 = hemiDiffuseWeight;
    irradiance_1 = mix(_e65.groundColor, _e67.skyColor, vec3(_e69));
    let _e73 = irradiance_1;
    return _e73;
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
    let _e63 = geometryNormal_1;
    let _e64 = directLight_1;
    dotNL_1 = clamp(dot(_e63, _e64.direction), 0f, 1f);
    let _e71 = dotNL_1;
    let _e72 = directLight_1;
    irradiance_2 = (_e71 * _e72.color);
    let _e77 = (*reflectedLight);
    let _e79 = irradiance_2;
    let _e80 = material_1;
    let _e82 = BRDF_Lambert(_e80.diffuseColor);
    (*reflectedLight).directDiffuse = (_e77.directDiffuse + (_e79 * _e82));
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
    let _e64 = (*reflectedLight_1);
    let _e66 = irradiance_4;
    let _e67 = material_3;
    let _e69 = BRDF_Lambert(_e67.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e64.indirectDiffuse + (_e66 * _e69));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e54 = uv_1;
    let _e55 = fl(_e54);
    let _e56 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e55, 0.0);
    let _e57 = unpackRGBAToDepth(_e56);
    depth = _e57;
    let _e59 = compare_1;
    let _e60 = depth;
    return step(_e59, _e60);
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
    let _e62 = shadowCoord_1;
    let _e64 = shadowCoord_1;
    let _e66 = shadowCoord_1;
    let _e69 = (_e64.xyz / vec3(_e66.w));
    shadowCoord_1.x = _e69.x;
    shadowCoord_1.y = _e69.y;
    shadowCoord_1.z = _e69.z;
    let _e77 = shadowCoord_1;
    let _e79 = shadowBias_1;
    shadowCoord_1.z = (_e77.z + _e79);
    let _e81 = shadowCoord_1;
    let _e85 = shadowCoord_1;
    let _e90 = shadowCoord_1;
    let _e95 = shadowCoord_1;
    inFrustum = ((((_e81.x >= 0f) && (_e85.x <= 1f)) && (_e90.y >= 0f)) && (_e95.y <= 1f));
    let _e101 = inFrustum;
    let _e102 = shadowCoord_1;
    frustumTest = (_e101 && (_e102.z <= 1f));
    let _e108 = frustumTest;
    if _e108 {
        {
            let _e110 = shadowMapSize_1;
            ts = (vec2(1f) / _e110);
            let _e114 = shadowCoord_1;
            let _e116 = shadowMapSize_1;
            su = ((_e114.xy * _e116) - vec2(0.5f));
            let _e122 = su;
            sf = fract(_e122);
            let _e125 = su;
            let _e130 = ts;
            su = ((floor(_e125) + vec2(0.5f)) * _e130);
            let _e132 = su;
            let _e133 = shadowCoord_1;
            let _e135 = texture2DCompare(_e132, _e133.z);
            let _e136 = su;
            let _e137 = ts;
            let _e142 = shadowCoord_1;
            let _e144 = texture2DCompare((_e136 + vec2<f32>(_e137.x, 0f)), _e142.z);
            let _e145 = sf;
            let _e148 = su;
            let _e150 = ts;
            let _e154 = shadowCoord_1;
            let _e156 = texture2DCompare((_e148 + vec2<f32>(0f, _e150.y)), _e154.z);
            let _e157 = su;
            let _e158 = ts;
            let _e160 = shadowCoord_1;
            let _e162 = texture2DCompare((_e157 + _e158), _e160.z);
            let _e163 = sf;
            let _e166 = sf;
            shadow = mix(mix(_e135, _e144, _e145.x), mix(_e156, _e162, _e163.x), _e166.y);
        }
    }
    let _e170 = shadow;
    let _e171 = shadowIntensity_1;
    return mix(1f, _e170, _e171);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var ck: vec4<f32>;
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
    var g1_: f32;
    var g2_: f32;
    var t: f32;
    var c: vec3<f32>;
    var d_1: vec3<f32>;
    var w: f32;
    var fogFactor: f32;

    let _e50 = diffuse;
    let _e51 = opacity;
    diffuseColor_2 = vec4<f32>(_e50.x, _e50.y, _e50.z, _e51);
    let _e67 = emissive;
    totalEmissiveRadiance = _e67;
    let _e69 = vMapUv_1;
    let _e70 = textureSample(T_map, S_map, _e69);
    ck = _e70;
    let _e75 = ck;
    diffuseColor_2 = vec4<f32>(1f, 1f, 1f, _e75.w);
    specularStrength = 1f;
    let _e81 = gl_FrontFacing_1;
    if _e81 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e86 = local;
    faceDirection = _e86;
    let _e88 = vNormal_1;
    normal_2 = normalize(_e88);
    let _e91 = normal_2;
    nonPerturbedNormal = _e91;
    let _e95 = diffuseColor_2;
    material_4.diffuseColor = _e95.xyz;
    let _e98 = specularStrength;
    material_4.specularStrength = _e98;
    let _e101 = vViewPosition_1;
    geometryPosition_4 = -(_e101);
    let _e104 = normal_2;
    geometryNormal_4 = _e104;
    let _e106 = isOrthographic;
    if (_e106 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e116 = vViewPosition_1;
        local_1 = normalize(_e116);
    }
    let _e119 = local_1;
    geometryViewDir_4 = _e119;
    let _e129 = directionalLights[0];
    directionalLight_2 = _e129;
    let _e130 = directionalLight_2;
    getDirectionalLightInfo(_e130, (&directLight_2));
    {
        let _e133 = viewMatrix;
        let _e144 = vViewPosition_1;
        let _e147 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e133[0].xyz, _e133[1].xyz, _e133[2].xyz)) * -(_e144)) + _e147);
        let _e151 = wp;
        let _e153 = wp;
        let _e155 = bendAt(_e153.x);
        wp.z = (_e151.z + _e155);
        let _e157 = wp;
        let _e159 = uLaneV;
        if (_e159.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e173 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e173.y)));
        }
        let _e179 = local_2;
        let _e180 = wp;
        sq_2 = (_e157.xz + (_e179 * _e180.y));
        let _e186 = sq_2;
        let _e187 = sunOpen(_e186);
        open = _e187;
        let _e188 = open;
        openL = _e188;
        let _e189 = wp;
        let _e193 = uLaneV;
        out = (length(_e189.xz) * (1f - _e193.x));
        let _e199 = directLight_2;
        let _e202 = open;
        let _e204 = uLaneV;
        let _e207 = uShadeP;
        let _e214 = out;
        let _e222 = uShadeP;
        let _e226 = out;
        directLight_2.color = (_e199.color * (mix(1f, _e202, (((1f - _e204.x) * _e207.z) * (1f - (0.55f * smoothstep(56f, 72f, _e214))))) * mix(1f, 0.16f, (_e222.w * smoothstep(57f, 74f, _e226)))));
    }
    let _e234 = directionalLightShadows[0];
    directionalLightShadow = _e234;
    let _e236 = directLight_2;
    let _e238 = directLight_2;
    let _e240 = receiveShadow;
    if (_e238.visible && (_e240 != 0i)) {
        let _e244 = directionalLightShadow;
        let _e246 = directionalLightShadow;
        let _e248 = directionalLightShadow;
        let _e250 = directionalLightShadow;
        let _e252 = vDirectionalShadowCoord0_1;
        let _e253 = getShadow(_e244.shadowMapSize, _e246.shadowIntensity, _e248.shadowBias, _e250.shadowRadius, _e252);
        local_3 = _e253;
    } else {
        local_3 = 1f;
    }
    let _e256 = local_3;
    directLight_2.color = (_e236.color * _e256);
    let _e258 = directLight_2;
    let _e259 = geometryPosition_4;
    let _e260 = geometryNormal_4;
    let _e261 = geometryViewDir_4;
    let _e262 = geometryClearcoatNormal_4;
    let _e263 = material_4;
    RE_Direct_Lambert(_e258, _e259, _e260, _e261, _e262, _e263, (&reflectedLight_2));
    let _e269 = ambientLightColor_2;
    let _e270 = getAmbientLightIrradiance(_e269);
    irradiance_5 = _e270;
    let _e272 = irradiance_5;
    let _e275 = hemisphereLights[0];
    let _e276 = geometryNormal_4;
    let _e277 = getHemisphereLightIrradiance(_e275, _e276);
    irradiance_5 = (_e272 + _e277);
    let _e282 = uLaneV;
    let _e284 = uShadeP;
    if ((_e282.x * _e284.w) > 0.01f) {
        {
            let _e289 = viewMatrix;
            let _e300 = vViewPosition_1;
            let _e303 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e289[0].xyz, _e289[1].xyz, _e289[2].xyz)) * -(_e300)) + _e303);
            let _e307 = wp_1;
            let _e309 = wp_1;
            let _e311 = bendAt(_e309.x);
            wp_1.z = (_e307.z + _e311);
            let _e313 = wp_1;
            let _e314 = lampTo(_e313);
            lp = _e314;
            let _e316 = diffuseColor_2;
            let _e323 = uShadeP;
            let _e328 = normal_2;
            let _e329 = viewMatrix;
            let _e339 = lp;
            let _e350 = lp;
            lampL = ((((_e316.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e323.w) * (0.35f + (0.65f * max(dot(_e328, normalize((mat3x3<f32>(_e329[0].xyz, _e329[1].xyz, _e329[2].xyz) * -(_e339.xyz)))), 0f)))) * _e350.w);
            let _e354 = reflectedLight_2;
            let _e356 = lampL;
            reflectedLight_2.directDiffuse = (_e354.directDiffuse + _e356);
        }
    }
    let _e358 = irradiance_5;
    let _e359 = geometryPosition_4;
    let _e360 = geometryNormal_4;
    let _e361 = geometryViewDir_4;
    let _e362 = geometryClearcoatNormal_4;
    let _e363 = material_4;
    RE_IndirectDiffuse_Lambert(_e358, _e359, _e360, _e361, _e362, _e363, (&reflectedLight_2));
    let _e366 = reflectedLight_2;
    let _e368 = reflectedLight_2;
    let _e371 = totalEmissiveRadiance;
    outgoingLight = ((_e366.directDiffuse + _e368.indirectDiffuse) + _e371);
    {
        let _e374 = directLight_2;
        let _e381 = directionalLights[0];
        open_1 = clamp((dot(_e374.color, vec3(1f)) / max(dot(_e381.color, vec3(1f)), 0.001f)), 0f, 1f);
        let _e393 = gw_1;
        let _e399 = textureSampleBias(T_gr, S_gr, (_e393 / vec2(2.3f)), -0.7f);
        g1_ = (_e399.x - 0.5f);
        let _e404 = gw_1;
        let _e412 = textureSample(T_gr, S_gr, ((_e404.yx / vec2(7.1f)) + vec2(0.3f)));
        g2_ = (_e412.x - 0.5f);
        let _e417 = ck;
        let _e419 = g1_;
        let _e423 = g2_;
        let _e427 = uLaneV;
        let _e433 = gw_1;
        let _e441 = gw_1;
        let _e449 = uLaneV;
        let _e456 = gw_1;
        let _e464 = g2_;
        let _e465 = g1_;
        t = ((((_e417.x + (_e419 * 0.44f)) + (_e423 * 0.3f)) + (_e427.y * (0.05f + ((0.16f * smoothstep(1.7f, 0.2f, abs(_e433.y))) * smoothstep(9f, -3f, _e441.x))))) - ((1f - _e449.y) * (0.075f + ((0.13f * smoothstep(3f, 9.5f, abs(_e456.x))) * smoothstep(-0.25f, 0.2f, (_e464 + (_e465 * 0.6f)))))));
        let _e477 = uC[0];
        let _e480 = uC[1];
        let _e483 = t;
        c = mix(_e477, _e480, vec3(smoothstep(0.05f, 0.3f, _e483)));
        let _e488 = c;
        let _e491 = uC[2];
        let _e494 = t;
        c = mix(_e488, _e491, vec3(smoothstep(0.3f, 0.5f, _e494)));
        let _e498 = c;
        let _e501 = uC[3];
        let _e504 = t;
        c = mix(_e498, _e501, vec3(smoothstep(0.56f, 0.86f, _e504)));
        let _e510 = uS[0];
        let _e513 = uS[1];
        let _e516 = t;
        d_1 = mix(_e510, _e513, vec3(smoothstep(0.15f, 0.62f, _e516)));
        let _e521 = ck;
        let _e524 = g1_;
        w = (_e521.y * (0.92f + (_e524 * 0.5f)));
        let _e530 = c;
        let _e533 = uW[0];
        let _e534 = w;
        c = mix(_e530, _e533, vec3(_e534));
        let _e537 = d_1;
        let _e540 = uS[2];
        let _e541 = w;
        d_1 = mix(_e537, _e540, vec3(_e541));
        let _e544 = d_1;
        let _e545 = c;
        let _e546 = open_1;
        outgoingLight = mix(_e544, _e545, vec3(_e546));
    }
    let _e549 = outgoingLight;
    let _e550 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e549.x, _e549.y, _e549.z, _e550.w);
    let _e556 = pc_fragColor;
    let _e557 = linearToOutputTexel(_e556);
    pc_fragColor = _e557;
    let _e558 = fogNear;
    let _e559 = fogFar;
    let _e560 = vFogDepth_1;
    fogFactor = smoothstep(_e558, _e559, _e560);
    let _e563 = pc_fragColor;
    let _e565 = pc_fragColor;
    let _e567 = fogColor;
    let _e568 = fogFactor;
    let _e570 = mix(_e565.xyz, _e567, vec3(_e568));
    pc_fragColor.x = _e570.x;
    pc_fragColor.y = _e570.y;
    pc_fragColor.z = _e570.z;
    return;
}

fn main_2() {
    let _e53 = global.u[12];
    let _e56 = global.u[13];
    let _e59 = global.u[14];
    let _e62 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w), vec4<f32>(_e62.x, _e62.y, _e62.z, _e62.w));
    let _e86 = global.u[19];
    uBend = _e86.xy;
    let _e93 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e93.x;
    let _e100 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e100.y;
    let _e107 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e107.z;
    let _e114 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e114.w;
    let _e121 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e121.xy;
    let _e125 = global.u[29];
    cameraPosition = _e125.xyz;
    let _e129 = global.u[29];
    isOrthographic = bitcast<i32>(_e129.w);
    let _e136 = global.u[30];
    uC[0i] = _e136.xyz;
    let _e142 = global.u[31];
    uC[1i] = _e142.xyz;
    let _e148 = global.u[32];
    uC[2i] = _e148.xyz;
    let _e154 = global.u[33];
    uC[3i] = _e154.xyz;
    let _e160 = global.u[34];
    uS[0i] = _e160.xyz;
    let _e166 = global.u[35];
    uS[1i] = _e166.xyz;
    let _e172 = global.u[36];
    uS[2i] = _e172.xyz;
    let _e178 = global.u[37];
    uW[0i] = _e178.xyz;
    let _e182 = global.u[38];
    diffuse = _e182.xyz;
    let _e186 = global.u[39];
    emissive = _e186.xyz;
    let _e190 = global.u[39];
    opacity = _e190.w;
    let _e194 = global.u[40];
    fogColor = _e194.xyz;
    let _e198 = global.u[40];
    fogNear = _e198.w;
    let _e202 = global.u[41];
    fogFar = _e202.x;
    let _e206 = global.u[42];
    uShadeP = _e206.xyzw;
    let _e210 = global.u[43];
    uLaneV = _e210.xy;
    let _e214 = global.u[43];
    receiveShadow = bitcast<i32>(_e214.z);
    let _e219 = global.u[44];
    ambientLightColor_2 = _e219.xyz;
    let _e226 = global.u[45];
    directionalLights[0i].direction = _e226.xyz;
    let _e233 = global.u[46];
    directionalLights[0i].color = _e233.xyz;
    let _e240 = global.u[47];
    hemisphereLights[0i].direction = _e240.xyz;
    let _e247 = global.u[48];
    hemisphereLights[0i].skyColor = _e247.xyz;
    let _e254 = global.u[49];
    hemisphereLights[0i].groundColor = _e254.xyz;
    main_1();
    return;
}

@fragment
fn main(@location(0) gw: vec2<f32>, @location(2) vMapUv: vec2<f32>, @location(3) vFogDepth: f32, @location(4) vNormal: vec3<f32>, @location(1) vViewPosition: vec3<f32>, @location(5) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool) -> FragmentOutput {
    gw_1 = gw;
    vMapUv_1 = vMapUv;
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    main_2();
    let _e113 = pc_fragColor;
    return FragmentOutput(_e113);
}

fn lod_() -> f32 { return 1.0; }
