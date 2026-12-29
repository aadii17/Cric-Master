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
var<private> ambientLightColor_2: vec3<f32>;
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
var<private> vTone_1: f32;
var<private> vColor_1: vec3<f32>;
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
    var lf: vec4<f32>;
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
    var L: vec3<f32>;
    var tn: f32;
    var bloom: f32;
    var t: f32;
    var c: vec3<f32>;
    var wp_2: vec3<f32>;
    var la: f32;
    var local_4: vec3<f32>;
    var fogFactor: f32;

    let _e50 = diffuse;
    let _e51 = opacity;
    diffuseColor_2 = vec4<f32>(_e50.x, _e50.y, _e50.z, _e51);
    let _e67 = emissive;
    totalEmissiveRadiance = _e67;
    let _e69 = vMapUv_1;
    let _e70 = textureSample(T_map, S_map, _e69);
    lf = _e70;
    let _e75 = lf;
    diffuseColor_2 = vec4<f32>(1f, 1f, 1f, _e75.w);
    let _e79 = alphaTest;
    let _e80 = alphaTest;
    let _e81 = diffuseColor_2;
    let _e83 = fwidth(_e81.w);
    let _e85 = diffuseColor_2;
    diffuseColor_2.w = smoothstep(_e79, (_e80 + _e83), _e85.w);
    let _e88 = diffuseColor_2;
    if (_e88.w == 0f) {
        discard;
    }
    specularStrength = 1f;
    let _e95 = gl_FrontFacing_1;
    if _e95 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e100 = local;
    faceDirection = _e100;
    let _e102 = vNormal_1;
    normal_2 = normalize(_e102);
    let _e105 = normal_2;
    nonPerturbedNormal = _e105;
    let _e109 = diffuseColor_2;
    material_4.diffuseColor = _e109.xyz;
    let _e112 = specularStrength;
    material_4.specularStrength = _e112;
    let _e115 = vViewPosition_1;
    geometryPosition_4 = -(_e115);
    let _e118 = normal_2;
    geometryNormal_4 = _e118;
    let _e120 = isOrthographic;
    if (_e120 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e130 = vViewPosition_1;
        local_1 = normalize(_e130);
    }
    let _e133 = local_1;
    geometryViewDir_4 = _e133;
    let _e143 = directionalLights[0];
    directionalLight_2 = _e143;
    let _e144 = directionalLight_2;
    getDirectionalLightInfo(_e144, (&directLight_2));
    {
        let _e147 = viewMatrix;
        let _e158 = vViewPosition_1;
        let _e161 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e147[0].xyz, _e147[1].xyz, _e147[2].xyz)) * -(_e158)) + _e161);
        let _e165 = wp;
        let _e167 = wp;
        let _e169 = bendAt(_e167.x);
        wp.z = (_e165.z + _e169);
        let _e171 = wp;
        let _e173 = uLaneV;
        if (_e173.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e187 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e187.y)));
        }
        let _e193 = local_2;
        let _e194 = wp;
        sq_2 = (_e171.xz + (_e193 * _e194.y));
        let _e200 = sq_2;
        let _e201 = sunOpen(_e200);
        open = _e201;
        let _e202 = open;
        openL = _e202;
        let _e203 = wp;
        let _e207 = uLaneV;
        out = (length(_e203.xz) * (1f - _e207.x));
        let _e213 = directLight_2;
        let _e216 = open;
        let _e218 = uLaneV;
        let _e221 = uShadeP;
        let _e228 = out;
        let _e236 = uShadeP;
        let _e240 = out;
        directLight_2.color = (_e213.color * (mix(1f, _e216, (((1f - _e218.x) * _e221.z) * (1f - (0.55f * smoothstep(56f, 72f, _e228))))) * mix(1f, 0.16f, (_e236.w * smoothstep(57f, 74f, _e240)))));
    }
    let _e248 = directionalLightShadows[0];
    directionalLightShadow = _e248;
    let _e250 = directLight_2;
    let _e252 = directLight_2;
    let _e254 = receiveShadow;
    if (_e252.visible && (_e254 != 0i)) {
        let _e258 = directionalLightShadow;
        let _e260 = directionalLightShadow;
        let _e262 = directionalLightShadow;
        let _e264 = directionalLightShadow;
        let _e266 = vDirectionalShadowCoord0_1;
        let _e267 = getShadow(_e258.shadowMapSize, _e260.shadowIntensity, _e262.shadowBias, _e264.shadowRadius, _e266);
        local_3 = _e267;
    } else {
        local_3 = 1f;
    }
    let _e270 = local_3;
    directLight_2.color = (_e250.color * _e270);
    let _e272 = directLight_2;
    let _e273 = geometryPosition_4;
    let _e274 = geometryNormal_4;
    let _e275 = geometryViewDir_4;
    let _e276 = geometryClearcoatNormal_4;
    let _e277 = material_4;
    RE_Direct_Lambert(_e272, _e273, _e274, _e275, _e276, _e277, (&reflectedLight_2));
    let _e283 = ambientLightColor_2;
    let _e284 = getAmbientLightIrradiance(_e283);
    irradiance_5 = _e284;
    let _e286 = irradiance_5;
    let _e289 = hemisphereLights[0];
    let _e290 = geometryNormal_4;
    let _e291 = getHemisphereLightIrradiance(_e289, _e290);
    irradiance_5 = (_e286 + _e291);
    let _e296 = uLaneV;
    let _e298 = uShadeP;
    if ((_e296.x * _e298.w) > 0.01f) {
        {
            let _e303 = viewMatrix;
            let _e314 = vViewPosition_1;
            let _e317 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e303[0].xyz, _e303[1].xyz, _e303[2].xyz)) * -(_e314)) + _e317);
            let _e321 = wp_1;
            let _e323 = wp_1;
            let _e325 = bendAt(_e323.x);
            wp_1.z = (_e321.z + _e325);
            let _e327 = wp_1;
            let _e328 = lampTo(_e327);
            lp = _e328;
            let _e330 = diffuseColor_2;
            let _e337 = uShadeP;
            let _e342 = normal_2;
            let _e343 = viewMatrix;
            let _e353 = lp;
            let _e364 = lp;
            lampL = ((((_e330.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e337.w) * (0.35f + (0.65f * max(dot(_e342, normalize((mat3x3<f32>(_e343[0].xyz, _e343[1].xyz, _e343[2].xyz) * -(_e353.xyz)))), 0f)))) * _e364.w);
            let _e368 = reflectedLight_2;
            let _e370 = lampL;
            reflectedLight_2.directDiffuse = (_e368.directDiffuse + _e370);
        }
    }
    let _e372 = irradiance_5;
    let _e373 = geometryPosition_4;
    let _e374 = geometryNormal_4;
    let _e375 = geometryViewDir_4;
    let _e376 = geometryClearcoatNormal_4;
    let _e377 = material_4;
    RE_IndirectDiffuse_Lambert(_e372, _e373, _e374, _e375, _e376, _e377, (&reflectedLight_2));
    let _e380 = reflectedLight_2;
    let _e382 = reflectedLight_2;
    let _e385 = totalEmissiveRadiance;
    outgoingLight = ((_e380.directDiffuse + _e382.indirectDiffuse) + _e385);
    {
        let _e388 = directLight_2;
        let _e395 = directionalLights[0];
        open_1 = clamp((dot(_e388.color, vec3(1f)) / max(dot(_e395.color, vec3(1f)), 0.001f)), 0f, 1f);
        let _e407 = directLight_2;
        L = normalize((_e407.direction + vec3<f32>(-0.12f, 0.12f, 0.72f)));
        let _e417 = vTone_1;
        tn = fract(_e417);
        let _e421 = vTone_1;
        bloom = step(1f, _e421);
        let _e425 = uK;
        let _e428 = uK;
        let _e430 = normal_2;
        let _e431 = L;
        let _e435 = tn;
        let _e441 = lf;
        let _e445 = uK;
        t = ((((0.42f + _e425.w) + (_e428.y * dot(_e430, _e431))) + ((_e435 - 0.5f) * 0.56f)) + ((_e441.x - 0.5f) * _e445.x));
        let _e450 = t;
        let _e451 = vColor_1;
        let _e456 = bloom;
        t = (_e450 + ((_e451.x - 1f) * (1f - _e456)));
        let _e460 = t;
        let _e464 = open_1;
        let _e467 = uK;
        t = (_e460 * mix(1f, (0.55f + (0.45f * _e464)), _e467.z));
        let _e473 = uR[0];
        let _e476 = uR[1];
        let _e479 = t;
        c = mix(_e473, _e476, vec3(smoothstep(0.12f, 0.36f, _e479)));
        let _e484 = c;
        let _e487 = uR[2];
        let _e490 = t;
        c = mix(_e484, _e487, vec3(smoothstep(0.45f, 0.68f, _e490)));
        let _e494 = c;
        let _e497 = uR[3];
        let _e500 = t;
        c = mix(_e494, _e497, vec3(smoothstep(0.74f, 0.95f, _e500)));
        let _e504 = c;
        let _e505 = vColor_1;
        let _e514 = t;
        let _e521 = uShadeP;
        let _e524 = uLaneV;
        let _e530 = bloom;
        c = mix(_e504, ((_e505 * mix(vec3<f32>(0.42f, 0.4f, 0.6f), vec3(1.15f), vec3(smoothstep(0.1f, 0.7f, _e514)))) * mix(1f, 0.34f, (_e521.w * (1f - _e524.x)))), vec3(_e530));
        let _e533 = c;
        let _e538 = bloom;
        let _e541 = lf;
        let _e543 = lf;
        c = mix(_e533, vec3<f32>(0.72f, 0.32f, 0.07f), vec3((_e538 * smoothstep(0.16f, 0.42f, (_e541.y - _e543.x)))));
        let _e550 = uLaneV;
        let _e552 = uShadeP;
        if ((_e550.x * _e552.w) > 0.01f) {
            {
                let _e557 = viewMatrix;
                let _e568 = vViewPosition_1;
                let _e571 = cameraPosition;
                wp_2 = ((transpose(mat3x3<f32>(_e557[0].xyz, _e557[1].xyz, _e557[2].xyz)) * -(_e568)) + _e571);
                let _e575 = wp_2;
                let _e577 = wp_2;
                let _e579 = bendAt(_e577.x);
                wp_2.z = (_e575.z + _e579);
                let _e581 = uShadeP;
                let _e583 = wp_2;
                let _e584 = lampTo(_e583);
                let _e596 = t;
                la = ((_e581.w * clamp(((_e584.w * 1.1f) - 0.26f), 0f, 1f)) * smoothstep(0.1f, 0.7f, (_e596 + 0.1f)));
                let _e602 = c;
                let _e613 = t;
                let _e614 = la;
                let _e621 = bloom;
                if (_e621 > 0.5f) {
                    let _e624 = vColor_1;
                    local_4 = ((_e624 * 1.6f) + vec3(0.2f));
                } else {
                    local_4 = vec3(1f);
                }
                let _e633 = local_4;
                let _e635 = la;
                c = mix(_e602, (mix(vec3<f32>(0.0976f, 0.0914f, 0.0087f), vec3<f32>(0.7119f, 0.5864f, 0.1174f), vec3(smoothstep(0.2f, 0.95f, (_e613 + (_e614 * 0.25f))))) * _e633), vec3((_e635 * 0.85f)));
            }
        }
        let _e640 = c;
        outgoingLight = _e640;
    }
    let _e641 = outgoingLight;
    let _e642 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e641.x, _e641.y, _e641.z, _e642.w);
    let _e648 = pc_fragColor;
    let _e649 = linearToOutputTexel(_e648);
    pc_fragColor = _e649;
    let _e650 = fogNear;
    let _e651 = fogFar;
    let _e652 = vFogDepth_1;
    fogFactor = smoothstep(_e650, _e651, _e652);
    let _e655 = pc_fragColor;
    let _e657 = pc_fragColor;
    let _e659 = fogColor;
    let _e660 = fogFactor;
    let _e662 = mix(_e657.xyz, _e659, vec3(_e660));
    pc_fragColor.x = _e662.x;
    pc_fragColor.y = _e662.y;
    pc_fragColor.z = _e662.z;
    return;
}

fn main_2() {
    let _e53 = global.u[12];
    let _e56 = global.u[13];
    let _e59 = global.u[14];
    let _e62 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w), vec4<f32>(_e62.x, _e62.y, _e62.z, _e62.w));
    let _e86 = global.u[19];
    uBend = _e86.zw;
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
    uR[0i] = _e136.xyz;
    let _e142 = global.u[31];
    uR[1i] = _e142.xyz;
    let _e148 = global.u[32];
    uR[2i] = _e148.xyz;
    let _e154 = global.u[33];
    uR[3i] = _e154.xyz;
    let _e158 = global.u[34];
    uK = _e158.xyzw;
    let _e162 = global.u[35];
    diffuse = _e162.xyz;
    let _e166 = global.u[36];
    emissive = _e166.xyz;
    let _e170 = global.u[36];
    opacity = _e170.w;
    let _e174 = global.u[37];
    alphaTest = _e174.x;
    let _e178 = global.u[38];
    fogColor = _e178.xyz;
    let _e182 = global.u[38];
    fogNear = _e182.w;
    let _e186 = global.u[39];
    fogFar = _e186.x;
    let _e190 = global.u[40];
    uShadeP = _e190.xyzw;
    let _e194 = global.u[41];
    uLaneV = _e194.xy;
    let _e198 = global.u[41];
    receiveShadow = bitcast<i32>(_e198.z);
    let _e203 = global.u[42];
    ambientLightColor_2 = _e203.xyz;
    let _e210 = global.u[43];
    directionalLights[0i].direction = _e210.xyz;
    let _e217 = global.u[44];
    directionalLights[0i].color = _e217.xyz;
    let _e224 = global.u[45];
    hemisphereLights[0i].direction = _e224.xyz;
    let _e231 = global.u[46];
    hemisphereLights[0i].skyColor = _e231.xyz;
    let _e238 = global.u[47];
    hemisphereLights[0i].groundColor = _e238.xyz;
    main_1();
    let _e240 = pc_fragColor;
    if (_e240.w < 0.5f) {
        discard;
    }
    let _e246 = gl_FragCoord_1;
    pc_fragColor.w = _e246.w;
    return;
}

@fragment
fn main(@location(0) vTone: f32, @location(3) vColor: vec3<f32>, @location(2) vMapUv: vec2<f32>, @location(4) vFogDepth: f32, @location(5) vNormal: vec3<f32>, @location(1) vViewPosition: vec3<f32>, @location(6) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vTone_1 = vTone;
    vColor_1 = vColor;
    vMapUv_1 = vMapUv;
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e117 = pc_fragColor;
    return FragmentOutput(_e117);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
