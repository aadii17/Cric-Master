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
    u: array<vec4<f32>, 42>,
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
    let _e37 = x_1;
    let _e39 = x_1;
    let _e41 = x_1;
    let _e42 = x_1;
    return (sign(_e37) * log((abs(_e39) + sqrt(((_e41 * _e42) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e37 = p_1;
    let _e40 = p_1;
    return vec2<f32>(_e37.x, (1f - _e40.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e38 = x_3;
    (*i) = trunc(_e38);
    let _e40 = x_3;
    let _e41 = (*i);
    return (_e40 - _e41);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e37 = c_1;
    let _e42 = c_1;
    let _e55 = c_1;
    let _e58 = mix((_e37.xyz / vec3(12.92f)), pow(((_e42.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e55.xyz));
    let _e59 = c_1;
    return vec4<f32>(_e58.x, _e58.y, _e58.z, _e59.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e43 = value_1;
    return _e43;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e43 = value_3;
    let _e61 = (_e43.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e62 = value_3;
    let _e68 = LinearTransferOETF(vec4<f32>(_e61.x, _e61.y, _e61.z, _e62.w));
    return _e68;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e44 = diffuseColor_1;
    return (0.31830987f * _e44);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e43 = x_5;
    let _e44 = uBend;
    u = ((_e43 - _e44.x) - 4f);
    let _e50 = uBend;
    let _e54 = u;
    let _e55 = u;
    let _e56 = u;
    return ((_e50.y * 0.0535f) * (_e54 + sqrt(((_e55 * _e56) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e46 = v_1;
    return dot(_e46, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e51 = p_3;
    let _e56 = ((_e51.x - 3.4f) + 25.6f);
    e = ((_e56 - (floor((_e56 / 51.2f)) * 51.2f)) - 25.6f);
    let _e64 = e;
    let _e66 = d;
    if (abs(_e64) < abs(_e66)) {
        {
            let _e69 = e;
            d = _e69;
            k = 0.86f;
        }
    }
    let _e71 = p_3;
    let _e76 = ((_e71.x - 16.5f) + 25.6f);
    e = ((_e76 - (floor((_e76 / 51.2f)) * 51.2f)) - 25.6f);
    let _e84 = e;
    let _e86 = d;
    if (abs(_e84) < abs(_e86)) {
        {
            let _e89 = e;
            d = _e89;
            k = 1f;
        }
    }
    let _e91 = p_3;
    let _e96 = ((_e91.x - 24.55f) + 25.6f);
    e = ((_e96 - (floor((_e96 / 51.2f)) * 51.2f)) - 25.6f);
    let _e104 = e;
    let _e106 = d;
    if (abs(_e104) < abs(_e106)) {
        {
            let _e109 = e;
            d = _e109;
            k = 0.72f;
        }
    }
    let _e111 = p_3;
    let _e116 = ((_e111.x - 33.95f) + 25.6f);
    e = ((_e116 - (floor((_e116 / 51.2f)) * 51.2f)) - 25.6f);
    let _e124 = e;
    let _e126 = d;
    if (abs(_e124) < abs(_e126)) {
        {
            let _e129 = e;
            d = _e129;
            k = 0.57f;
        }
    }
    let _e131 = p_3;
    let _e136 = ((_e131.x - 46f) + 25.6f);
    e = ((_e136 - (floor((_e136 / 51.2f)) * 51.2f)) - 25.6f);
    let _e144 = e;
    let _e146 = d;
    if (abs(_e144) < abs(_e146)) {
        {
            let _e149 = e;
            d = _e149;
            k = 0.8f;
        }
    }
    let _e151 = d;
    let _e152 = p_3;
    let _e155 = k;
    let _e158 = p_3;
    l = vec3<f32>(_e151, (_e152.y - (3.76f * _e155)), (_e158.z - 1.68f));
    let _e164 = l;
    let _e167 = l;
    let _e168 = l;
    return vec4<f32>(_e164.x, _e164.y, _e164.z, (3.2f / (1.5f + dot(_e167, _e168))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e46 = v_3;
    let _e51 = asinh_(((_e46 - 3f) / 12f));
    return ((_e51 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e46 = v_5;
    let _e51 = asinh_(((_e46 - 0f) / 8f));
    return ((_e51 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e47 = uLaneV;
    if (_e47.x > 0.5f) {
        {
            let _e51 = sq_1;
            let _e56 = sq_1;
            let _e65 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e51.x / 51.2f), (1f - ((_e56.y - -5.2f) / 9f))), lod_());
            gl = _e65.x;
            let _e70 = gl;
            let _e71 = sq_1;
            let _e76 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e71 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e84 = gl;
            let _e89 = gl;
            o = smoothstep(0.4f, 0.62f, (_e70 + ((((_e76.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e84)) * smoothstep(1.02f, 0.7f, _e89))));
        }
    } else {
        {
            let _e94 = sq_1;
            let _e95 = uShadeP;
            let _e101 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e94 + _e95.xy) / vec2(62f)), lod_());
            big = _e101.x;
            let _e104 = sq_1;
            let _e107 = uLaneV;
            sq_1 = (_e104 * (1f - (2f * _e107.y)));
            let _e112 = sq_1;
            let _e114 = mapX(_e112.x);
            let _e116 = sq_1;
            let _e118 = mapZ(_e116.y);
            let _e121 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e114, (1f - _e118)), lod_());
            tt = _e121.xy;
            let _e124 = tt;
            let _e126 = tt;
            let _e128 = uLaneV;
            tr = mix(_e124.x, _e126.y, _e128.y);
            let _e132 = tr;
            let _e133 = sq_1;
            let _e138 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e133 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e146 = tr;
            let _e151 = tr;
            tr = (_e132 + ((((_e138.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e146)) * smoothstep(1f, 0.7f, _e151)));
            let _e159 = tr;
            let _e166 = tr;
            let _e174 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e159))) - (0.5f * smoothstep(0.62f, 0.82f, _e166))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e174 + 0.07f))));
        }
    }
    let _e180 = o;
    return _e180;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e46 = ambientLightColor_1;
    irradiance = _e46;
    let _e48 = irradiance;
    return _e48;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e48 = directionalLight_1;
    (*light).color = _e48.color;
    let _e51 = directionalLight_1;
    (*light).direction = _e51.direction;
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
    let _e48 = normal_1;
    let _e49 = hemiLight_1;
    dotNL = dot(_e48, _e49.direction);
    let _e54 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e54) + 0.5f);
    let _e59 = hemiLight_1;
    let _e61 = hemiLight_1;
    let _e63 = hemiDiffuseWeight;
    irradiance_1 = mix(_e59.groundColor, _e61.skyColor, vec3(_e63));
    let _e67 = irradiance_1;
    return _e67;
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
    let _e57 = geometryNormal_1;
    let _e58 = directLight_1;
    dotNL_1 = clamp(dot(_e57, _e58.direction), 0f, 1f);
    let _e65 = dotNL_1;
    let _e66 = directLight_1;
    irradiance_2 = (_e65 * _e66.color);
    let _e71 = (*reflectedLight);
    let _e73 = irradiance_2;
    let _e74 = material_1;
    let _e76 = BRDF_Lambert(_e74.diffuseColor);
    (*reflectedLight).directDiffuse = (_e71.directDiffuse + (_e73 * _e76));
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
    let _e58 = (*reflectedLight_1);
    let _e60 = irradiance_4;
    let _e61 = material_3;
    let _e63 = BRDF_Lambert(_e61.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e58.indirectDiffuse + (_e60 * _e63));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e48 = uv_1;
    let _e49 = fl(_e48);
    let _e50 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e49, 0.0);
    let _e51 = unpackRGBAToDepth(_e50);
    depth = _e51;
    let _e53 = compare_1;
    let _e54 = depth;
    return step(_e53, _e54);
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
    let _e56 = shadowCoord_1;
    let _e58 = shadowCoord_1;
    let _e60 = shadowCoord_1;
    let _e63 = (_e58.xyz / vec3(_e60.w));
    shadowCoord_1.x = _e63.x;
    shadowCoord_1.y = _e63.y;
    shadowCoord_1.z = _e63.z;
    let _e71 = shadowCoord_1;
    let _e73 = shadowBias_1;
    shadowCoord_1.z = (_e71.z + _e73);
    let _e75 = shadowCoord_1;
    let _e79 = shadowCoord_1;
    let _e84 = shadowCoord_1;
    let _e89 = shadowCoord_1;
    inFrustum = ((((_e75.x >= 0f) && (_e79.x <= 1f)) && (_e84.y >= 0f)) && (_e89.y <= 1f));
    let _e95 = inFrustum;
    let _e96 = shadowCoord_1;
    frustumTest = (_e95 && (_e96.z <= 1f));
    let _e102 = frustumTest;
    if _e102 {
        {
            let _e104 = shadowMapSize_1;
            ts = (vec2(1f) / _e104);
            let _e108 = shadowCoord_1;
            let _e110 = shadowMapSize_1;
            su = ((_e108.xy * _e110) - vec2(0.5f));
            let _e116 = su;
            sf = fract(_e116);
            let _e119 = su;
            let _e124 = ts;
            su = ((floor(_e119) + vec2(0.5f)) * _e124);
            let _e126 = su;
            let _e127 = shadowCoord_1;
            let _e129 = texture2DCompare(_e126, _e127.z);
            let _e130 = su;
            let _e131 = ts;
            let _e136 = shadowCoord_1;
            let _e138 = texture2DCompare((_e130 + vec2<f32>(_e131.x, 0f)), _e136.z);
            let _e139 = sf;
            let _e142 = su;
            let _e144 = ts;
            let _e148 = shadowCoord_1;
            let _e150 = texture2DCompare((_e142 + vec2<f32>(0f, _e144.y)), _e148.z);
            let _e151 = su;
            let _e152 = ts;
            let _e154 = shadowCoord_1;
            let _e156 = texture2DCompare((_e151 + _e152), _e154.z);
            let _e157 = sf;
            let _e160 = sf;
            shadow = mix(mix(_e129, _e138, _e139.x), mix(_e150, _e156, _e157.x), _e160.y);
        }
    }
    let _e164 = shadow;
    let _e165 = shadowIntensity_1;
    return mix(1f, _e164, _e165);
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

    let _e44 = diffuse;
    let _e45 = opacity;
    diffuseColor_2 = vec4<f32>(_e44.x, _e44.y, _e44.z, _e45);
    let _e61 = emissive;
    totalEmissiveRadiance = _e61;
    let _e63 = vMapUv_1;
    let _e64 = textureSample(T_map, S_map, _e63);
    let _e65 = S2L(_e64);
    sampledDiffuseColor = _e65;
    let _e67 = diffuseColor_2;
    let _e68 = sampledDiffuseColor;
    diffuseColor_2 = (_e67 * _e68);
    specularStrength = 1f;
    let _e73 = gl_FrontFacing_1;
    if _e73 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e78 = local;
    faceDirection = _e78;
    let _e80 = vNormal_1;
    normal_2 = normalize(_e80);
    let _e83 = normal_2;
    let _e84 = faceDirection;
    normal_2 = (_e83 * _e84);
    let _e86 = normal_2;
    nonPerturbedNormal = _e86;
    let _e90 = diffuseColor_2;
    material_4.diffuseColor = _e90.xyz;
    let _e93 = specularStrength;
    material_4.specularStrength = _e93;
    let _e96 = vViewPosition_1;
    geometryPosition_4 = -(_e96);
    let _e99 = normal_2;
    geometryNormal_4 = _e99;
    let _e101 = isOrthographic;
    if (_e101 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e111 = vViewPosition_1;
        local_1 = normalize(_e111);
    }
    let _e114 = local_1;
    geometryViewDir_4 = _e114;
    let _e124 = directionalLights[0];
    directionalLight_2 = _e124;
    let _e125 = directionalLight_2;
    getDirectionalLightInfo(_e125, (&directLight_2));
    {
        let _e128 = viewMatrix;
        let _e139 = vViewPosition_1;
        let _e142 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e128[0].xyz, _e128[1].xyz, _e128[2].xyz)) * -(_e139)) + _e142);
        let _e146 = wp;
        let _e148 = wp;
        let _e150 = bendAt(_e148.x);
        wp.z = (_e146.z + _e150);
        let _e152 = wp;
        let _e154 = uLaneV;
        if (_e154.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e168 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e168.y)));
        }
        let _e174 = local_2;
        let _e175 = wp;
        sq_2 = (_e152.xz + (_e174 * _e175.y));
        let _e181 = sq_2;
        let _e182 = sunOpen(_e181);
        open = _e182;
        let _e183 = open;
        openL = _e183;
        let _e184 = wp;
        let _e188 = uLaneV;
        out = (length(_e184.xz) * (1f - _e188.x));
        let _e194 = directLight_2;
        let _e197 = open;
        let _e199 = uLaneV;
        let _e202 = uShadeP;
        let _e209 = out;
        let _e217 = uShadeP;
        let _e221 = out;
        directLight_2.color = (_e194.color * (mix(1f, _e197, (((1f - _e199.x) * _e202.z) * (1f - (0.55f * smoothstep(56f, 72f, _e209))))) * mix(1f, 0.16f, (_e217.w * smoothstep(57f, 74f, _e221)))));
    }
    let _e229 = directionalLightShadows[0];
    directionalLightShadow = _e229;
    let _e231 = directLight_2;
    let _e233 = directLight_2;
    let _e235 = receiveShadow;
    if (_e233.visible && (_e235 != 0i)) {
        let _e239 = directionalLightShadow;
        let _e241 = directionalLightShadow;
        let _e243 = directionalLightShadow;
        let _e245 = directionalLightShadow;
        let _e247 = vDirectionalShadowCoord0_1;
        let _e248 = getShadow(_e239.shadowMapSize, _e241.shadowIntensity, _e243.shadowBias, _e245.shadowRadius, _e247);
        local_3 = _e248;
    } else {
        local_3 = 1f;
    }
    let _e251 = local_3;
    directLight_2.color = (_e231.color * _e251);
    let _e253 = directLight_2;
    let _e254 = geometryPosition_4;
    let _e255 = geometryNormal_4;
    let _e256 = geometryViewDir_4;
    let _e257 = geometryClearcoatNormal_4;
    let _e258 = material_4;
    RE_Direct_Lambert(_e253, _e254, _e255, _e256, _e257, _e258, (&reflectedLight_2));
    let _e264 = ambientLightColor_2;
    let _e265 = getAmbientLightIrradiance(_e264);
    irradiance_5 = _e265;
    let _e267 = irradiance_5;
    let _e270 = hemisphereLights[0];
    let _e271 = geometryNormal_4;
    let _e272 = getHemisphereLightIrradiance(_e270, _e271);
    irradiance_5 = (_e267 + _e272);
    let _e277 = uLaneV;
    let _e279 = uShadeP;
    if ((_e277.x * _e279.w) > 0.01f) {
        {
            let _e284 = viewMatrix;
            let _e295 = vViewPosition_1;
            let _e298 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e284[0].xyz, _e284[1].xyz, _e284[2].xyz)) * -(_e295)) + _e298);
            let _e302 = wp_1;
            let _e304 = wp_1;
            let _e306 = bendAt(_e304.x);
            wp_1.z = (_e302.z + _e306);
            let _e308 = wp_1;
            let _e309 = lampTo(_e308);
            lp = _e309;
            let _e311 = diffuseColor_2;
            let _e318 = uShadeP;
            let _e323 = normal_2;
            let _e324 = viewMatrix;
            let _e334 = lp;
            let _e345 = lp;
            lampL = ((((_e311.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e318.w) * (0.35f + (0.65f * max(dot(_e323, normalize((mat3x3<f32>(_e324[0].xyz, _e324[1].xyz, _e324[2].xyz) * -(_e334.xyz)))), 0f)))) * _e345.w);
            let _e349 = reflectedLight_2;
            let _e351 = lampL;
            reflectedLight_2.directDiffuse = (_e349.directDiffuse + _e351);
        }
    }
    let _e353 = irradiance_5;
    let _e354 = geometryPosition_4;
    let _e355 = geometryNormal_4;
    let _e356 = geometryViewDir_4;
    let _e357 = geometryClearcoatNormal_4;
    let _e358 = material_4;
    RE_IndirectDiffuse_Lambert(_e353, _e354, _e355, _e356, _e357, _e358, (&reflectedLight_2));
    let _e361 = reflectedLight_2;
    let _e363 = reflectedLight_2;
    let _e366 = totalEmissiveRadiance;
    outgoingLight = ((_e361.directDiffuse + _e363.indirectDiffuse) + _e366);
    diffuseColor_2.w = 1f;
    let _e371 = outgoingLight;
    let _e372 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e371.x, _e371.y, _e371.z, _e372.w);
    let _e378 = pc_fragColor;
    let _e379 = linearToOutputTexel(_e378);
    pc_fragColor = _e379;
    let _e380 = fogNear;
    let _e381 = fogFar;
    let _e382 = vFogDepth_1;
    fogFactor = smoothstep(_e380, _e381, _e382);
    let _e385 = pc_fragColor;
    let _e387 = pc_fragColor;
    let _e389 = fogColor;
    let _e390 = fogFactor;
    let _e392 = mix(_e387.xyz, _e389, vec3(_e390));
    pc_fragColor.x = _e392.x;
    pc_fragColor.y = _e392.y;
    pc_fragColor.z = _e392.z;
    return;
}

fn main_2() {
    let _e47 = global.u[12];
    let _e50 = global.u[13];
    let _e53 = global.u[14];
    let _e56 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w));
    let _e80 = global.u[19];
    uBend = _e80.xy;
    let _e87 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e87.x;
    let _e94 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e94.y;
    let _e101 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e101.z;
    let _e108 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e108.w;
    let _e115 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e115.xy;
    let _e119 = global.u[29];
    cameraPosition = _e119.xyz;
    let _e123 = global.u[29];
    isOrthographic = bitcast<i32>(_e123.w);
    let _e128 = global.u[30];
    diffuse = _e128.xyz;
    let _e132 = global.u[31];
    emissive = _e132.xyz;
    let _e136 = global.u[31];
    opacity = _e136.w;
    let _e140 = global.u[32];
    fogColor = _e140.xyz;
    let _e144 = global.u[32];
    fogNear = _e144.w;
    let _e148 = global.u[33];
    fogFar = _e148.x;
    let _e152 = global.u[34];
    uShadeP = _e152.xyzw;
    let _e156 = global.u[35];
    uLaneV = _e156.xy;
    let _e160 = global.u[35];
    receiveShadow = bitcast<i32>(_e160.z);
    let _e165 = global.u[36];
    ambientLightColor_2 = _e165.xyz;
    let _e172 = global.u[37];
    directionalLights[0i].direction = _e172.xyz;
    let _e179 = global.u[38];
    directionalLights[0i].color = _e179.xyz;
    let _e186 = global.u[39];
    hemisphereLights[0i].direction = _e186.xyz;
    let _e193 = global.u[40];
    hemisphereLights[0i].skyColor = _e193.xyz;
    let _e200 = global.u[41];
    hemisphereLights[0i].groundColor = _e200.xyz;
    main_1();
    let _e204 = gl_FragCoord_1;
    pc_fragColor.w = _e204.w;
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
    let _e101 = pc_fragColor;
    return FragmentOutput(_e101);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
