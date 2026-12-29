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

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e45 = value_1;
    return _e45;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e45 = value_3;
    let _e63 = (_e45.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e64 = value_3;
    let _e70 = LinearTransferOETF(vec4<f32>(_e63.x, _e63.y, _e63.z, _e64.w));
    return _e70;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e46 = diffuseColor_1;
    return (0.31830987f * _e46);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e45 = x_5;
    let _e46 = uBend;
    u = ((_e45 - _e46.x) - 4f);
    let _e52 = uBend;
    let _e56 = u;
    let _e57 = u;
    let _e58 = u;
    return ((_e52.y * 0.0535f) * (_e56 + sqrt(((_e57 * _e58) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e48 = v_1;
    return dot(_e48, UnpackFactors4_);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e53 = p_3;
    let _e58 = ((_e53.x - 3.4f) + 25.6f);
    e = ((_e58 - (floor((_e58 / 51.2f)) * 51.2f)) - 25.6f);
    let _e66 = e;
    let _e68 = d;
    if (abs(_e66) < abs(_e68)) {
        {
            let _e71 = e;
            d = _e71;
            k = 0.86f;
        }
    }
    let _e73 = p_3;
    let _e78 = ((_e73.x - 16.5f) + 25.6f);
    e = ((_e78 - (floor((_e78 / 51.2f)) * 51.2f)) - 25.6f);
    let _e86 = e;
    let _e88 = d;
    if (abs(_e86) < abs(_e88)) {
        {
            let _e91 = e;
            d = _e91;
            k = 1f;
        }
    }
    let _e93 = p_3;
    let _e98 = ((_e93.x - 24.55f) + 25.6f);
    e = ((_e98 - (floor((_e98 / 51.2f)) * 51.2f)) - 25.6f);
    let _e106 = e;
    let _e108 = d;
    if (abs(_e106) < abs(_e108)) {
        {
            let _e111 = e;
            d = _e111;
            k = 0.72f;
        }
    }
    let _e113 = p_3;
    let _e118 = ((_e113.x - 33.95f) + 25.6f);
    e = ((_e118 - (floor((_e118 / 51.2f)) * 51.2f)) - 25.6f);
    let _e126 = e;
    let _e128 = d;
    if (abs(_e126) < abs(_e128)) {
        {
            let _e131 = e;
            d = _e131;
            k = 0.57f;
        }
    }
    let _e133 = p_3;
    let _e138 = ((_e133.x - 46f) + 25.6f);
    e = ((_e138 - (floor((_e138 / 51.2f)) * 51.2f)) - 25.6f);
    let _e146 = e;
    let _e148 = d;
    if (abs(_e146) < abs(_e148)) {
        {
            let _e151 = e;
            d = _e151;
            k = 0.8f;
        }
    }
    let _e153 = d;
    let _e154 = p_3;
    let _e157 = k;
    let _e160 = p_3;
    l = vec3<f32>(_e153, (_e154.y - (3.76f * _e157)), (_e160.z - 1.68f));
    let _e166 = l;
    let _e169 = l;
    let _e170 = l;
    return vec4<f32>(_e166.x, _e166.y, _e166.z, (3.2f / (1.5f + dot(_e169, _e170))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e48 = v_3;
    let _e53 = asinh_(((_e48 - 3f) / 12f));
    return ((_e53 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e48 = v_5;
    let _e53 = asinh_(((_e48 - 0f) / 8f));
    return ((_e53 - -2.74498f) / 5.48995f);
}

fn sunOpen(sq: vec2<f32>) -> f32 {
    var sq_1: vec2<f32>;
    var o: f32;
    var gl: f32;
    var big: f32;
    var tt: vec2<f32>;
    var tr: f32;

    sq_1 = sq;
    let _e49 = uLaneV;
    if (_e49.x > 0.5f) {
        {
            let _e53 = sq_1;
            let _e58 = sq_1;
            let _e67 = textureSampleLevel(T_uGlade, S_uGlade, vec2<f32>((_e53.x / 51.2f), (1f - ((_e58.y - -5.2f) / 9f))), lod_());
            gl = _e67.x;
            let _e72 = gl;
            let _e73 = sq_1;
            let _e78 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e73 / vec2<f32>(6.1f, 2.9f)), lod_());
            let _e86 = gl;
            let _e91 = gl;
            o = smoothstep(0.4f, 0.62f, (_e72 + ((((_e78.y - 0.5f) * 0.62f) * smoothstep(0.02f, 0.3f, _e86)) * smoothstep(1.02f, 0.7f, _e91))));
        }
    } else {
        {
            let _e96 = sq_1;
            let _e97 = uShadeP;
            let _e103 = textureSampleLevel(T_uShadeMap, S_uShadeMap, ((_e96 + _e97.xy) / vec2(62f)), lod_());
            big = _e103.x;
            let _e106 = sq_1;
            let _e109 = uLaneV;
            sq_1 = (_e106 * (1f - (2f * _e109.y)));
            let _e114 = sq_1;
            let _e116 = mapX(_e114.x);
            let _e118 = sq_1;
            let _e120 = mapZ(_e118.y);
            let _e123 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e116, (1f - _e120)), lod_());
            tt = _e123.xy;
            let _e126 = tt;
            let _e128 = tt;
            let _e130 = uLaneV;
            tr = mix(_e126.x, _e128.y, _e130.y);
            let _e134 = tr;
            let _e135 = sq_1;
            let _e140 = textureSampleLevel(T_uShadeMap, S_uShadeMap, (_e135 / vec2<f32>(1.9f, 3.7f)), lod_());
            let _e148 = tr;
            let _e153 = tr;
            tr = (_e134 + ((((_e140.y - 0.5f) * 0.34f) * smoothstep(0.03f, 0.3f, _e148)) * smoothstep(1f, 0.7f, _e153)));
            let _e161 = tr;
            let _e168 = tr;
            let _e176 = big;
            o = (((1f - (0.5f * smoothstep(0.04f, 0.6f, _e161))) - (0.5f * smoothstep(0.62f, 0.82f, _e168))) * mix(0.86f, 1f, smoothstep(0.4f, 0.54f, (_e176 + 0.07f))));
        }
    }
    let _e182 = o;
    return _e182;
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e48 = ambientLightColor_1;
    irradiance = _e48;
    let _e50 = irradiance;
    return _e50;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e50 = directionalLight_1;
    (*light).color = _e50.color;
    let _e53 = directionalLight_1;
    (*light).direction = _e53.direction;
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
    let _e50 = normal_1;
    let _e51 = hemiLight_1;
    dotNL = dot(_e50, _e51.direction);
    let _e56 = dotNL;
    hemiDiffuseWeight = ((0.5f * _e56) + 0.5f);
    let _e61 = hemiLight_1;
    let _e63 = hemiLight_1;
    let _e65 = hemiDiffuseWeight;
    irradiance_1 = mix(_e61.groundColor, _e63.skyColor, vec3(_e65));
    let _e69 = irradiance_1;
    return _e69;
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
    let _e59 = geometryNormal_1;
    let _e60 = directLight_1;
    dotNL_1 = clamp(dot(_e59, _e60.direction), 0f, 1f);
    let _e67 = dotNL_1;
    let _e68 = directLight_1;
    irradiance_2 = (_e67 * _e68.color);
    let _e73 = (*reflectedLight);
    let _e75 = irradiance_2;
    let _e76 = material_1;
    let _e78 = BRDF_Lambert(_e76.diffuseColor);
    (*reflectedLight).directDiffuse = (_e73.directDiffuse + (_e75 * _e78));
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
    let _e60 = (*reflectedLight_1);
    let _e62 = irradiance_4;
    let _e63 = material_3;
    let _e65 = BRDF_Lambert(_e63.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e60.indirectDiffuse + (_e62 * _e65));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e50 = uv_1;
    let _e51 = fl(_e50);
    let _e52 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e51, 0.0);
    let _e53 = unpackRGBAToDepth(_e52);
    depth = _e53;
    let _e55 = compare_1;
    let _e56 = depth;
    return step(_e55, _e56);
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
    let _e58 = shadowCoord_1;
    let _e60 = shadowCoord_1;
    let _e62 = shadowCoord_1;
    let _e65 = (_e60.xyz / vec3(_e62.w));
    shadowCoord_1.x = _e65.x;
    shadowCoord_1.y = _e65.y;
    shadowCoord_1.z = _e65.z;
    let _e73 = shadowCoord_1;
    let _e75 = shadowBias_1;
    shadowCoord_1.z = (_e73.z + _e75);
    let _e77 = shadowCoord_1;
    let _e81 = shadowCoord_1;
    let _e86 = shadowCoord_1;
    let _e91 = shadowCoord_1;
    inFrustum = ((((_e77.x >= 0f) && (_e81.x <= 1f)) && (_e86.y >= 0f)) && (_e91.y <= 1f));
    let _e97 = inFrustum;
    let _e98 = shadowCoord_1;
    frustumTest = (_e97 && (_e98.z <= 1f));
    let _e104 = frustumTest;
    if _e104 {
        {
            let _e106 = shadowMapSize_1;
            ts = (vec2(1f) / _e106);
            let _e110 = shadowCoord_1;
            let _e112 = shadowMapSize_1;
            su = ((_e110.xy * _e112) - vec2(0.5f));
            let _e118 = su;
            sf = fract(_e118);
            let _e121 = su;
            let _e126 = ts;
            su = ((floor(_e121) + vec2(0.5f)) * _e126);
            let _e128 = su;
            let _e129 = shadowCoord_1;
            let _e131 = texture2DCompare(_e128, _e129.z);
            let _e132 = su;
            let _e133 = ts;
            let _e138 = shadowCoord_1;
            let _e140 = texture2DCompare((_e132 + vec2<f32>(_e133.x, 0f)), _e138.z);
            let _e141 = sf;
            let _e144 = su;
            let _e146 = ts;
            let _e150 = shadowCoord_1;
            let _e152 = texture2DCompare((_e144 + vec2<f32>(0f, _e146.y)), _e150.z);
            let _e153 = su;
            let _e154 = ts;
            let _e156 = shadowCoord_1;
            let _e158 = texture2DCompare((_e153 + _e154), _e156.z);
            let _e159 = sf;
            let _e162 = sf;
            shadow = mix(mix(_e131, _e140, _e141.x), mix(_e152, _e158, _e159.x), _e162.y);
        }
    }
    let _e166 = shadow;
    let _e167 = shadowIntensity_1;
    return mix(1f, _e166, _e167);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var tx: vec3<f32>;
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
    var shd: f32;
    var sun: f32;
    var kerb: f32;
    var top: f32;
    var vd: vec3<f32>;
    var wp_2: vec3<f32>;
    var gz: f32;
    var dist: f32;
    var rd: vec3<f32>;
    var br: f32;
    var wide: f32;
    var t: f32;
    var s1_: f32;
    var warm: f32;
    var sh: vec3<f32>;
    var li: vec3<f32>;
    var far: f32;
    var hole: f32;
    var c: vec3<f32>;
    var hp: vec2<f32>;
    var s0_: f32;
    var g: f32 = 0f;
    var fogFactor: f32;

    let _e46 = diffuse;
    let _e47 = opacity;
    diffuseColor_2 = vec4<f32>(_e46.x, _e46.y, _e46.z, _e47);
    let _e63 = emissive;
    totalEmissiveRadiance = _e63;
    let _e65 = vMapUv_1;
    let _e66 = textureSample(T_map, S_map, _e65);
    tx = _e66.xyz;
    specularStrength = 1f;
    let _e72 = gl_FrontFacing_1;
    if _e72 {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e77 = local;
    faceDirection = _e77;
    let _e79 = vNormal_1;
    normal_2 = normalize(_e79);
    let _e82 = normal_2;
    let _e83 = faceDirection;
    normal_2 = (_e82 * _e83);
    let _e85 = normal_2;
    nonPerturbedNormal = _e85;
    let _e89 = diffuseColor_2;
    material_4.diffuseColor = _e89.xyz;
    let _e92 = specularStrength;
    material_4.specularStrength = _e92;
    let _e95 = vViewPosition_1;
    geometryPosition_4 = -(_e95);
    let _e98 = normal_2;
    geometryNormal_4 = _e98;
    let _e100 = isOrthographic;
    if (_e100 != 0i) {
        local_1 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e110 = vViewPosition_1;
        local_1 = normalize(_e110);
    }
    let _e113 = local_1;
    geometryViewDir_4 = _e113;
    let _e123 = directionalLights[0];
    directionalLight_2 = _e123;
    let _e124 = directionalLight_2;
    getDirectionalLightInfo(_e124, (&directLight_2));
    {
        let _e127 = viewMatrix;
        let _e138 = vViewPosition_1;
        let _e141 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e127[0].xyz, _e127[1].xyz, _e127[2].xyz)) * -(_e138)) + _e141);
        let _e145 = wp;
        let _e147 = wp;
        let _e149 = bendAt(_e147.x);
        wp.z = (_e145.z + _e149);
        let _e151 = wp;
        let _e153 = uLaneV;
        if (_e153.x > 0.5f) {
            local_2 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e167 = uLaneV;
            local_2 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e167.y)));
        }
        let _e173 = local_2;
        let _e174 = wp;
        sq_2 = (_e151.xz + (_e173 * _e174.y));
        let _e180 = sq_2;
        let _e181 = sunOpen(_e180);
        open = _e181;
        let _e182 = open;
        openL = _e182;
        let _e183 = wp;
        let _e187 = uLaneV;
        out = (length(_e183.xz) * (1f - _e187.x));
        let _e193 = directLight_2;
        let _e196 = open;
        let _e198 = uLaneV;
        let _e201 = uShadeP;
        let _e208 = out;
        let _e216 = uShadeP;
        let _e220 = out;
        directLight_2.color = (_e193.color * (mix(1f, _e196, (((1f - _e198.x) * _e201.z) * (1f - (0.55f * smoothstep(56f, 72f, _e208))))) * mix(1f, 0.16f, (_e216.w * smoothstep(57f, 74f, _e220)))));
    }
    let _e228 = directionalLightShadows[0];
    directionalLightShadow = _e228;
    let _e230 = directLight_2;
    let _e232 = directLight_2;
    let _e234 = receiveShadow;
    if (_e232.visible && (_e234 != 0i)) {
        let _e238 = directionalLightShadow;
        let _e240 = directionalLightShadow;
        let _e242 = directionalLightShadow;
        let _e244 = directionalLightShadow;
        let _e246 = vDirectionalShadowCoord0_1;
        let _e247 = getShadow(_e238.shadowMapSize, _e240.shadowIntensity, _e242.shadowBias, _e244.shadowRadius, _e246);
        local_3 = _e247;
    } else {
        local_3 = 1f;
    }
    let _e250 = local_3;
    directLight_2.color = (_e230.color * _e250);
    let _e252 = directLight_2;
    let _e253 = geometryPosition_4;
    let _e254 = geometryNormal_4;
    let _e255 = geometryViewDir_4;
    let _e256 = geometryClearcoatNormal_4;
    let _e257 = material_4;
    RE_Direct_Lambert(_e252, _e253, _e254, _e255, _e256, _e257, (&reflectedLight_2));
    let _e263 = ambientLightColor_2;
    let _e264 = getAmbientLightIrradiance(_e263);
    irradiance_5 = _e264;
    let _e266 = irradiance_5;
    let _e269 = hemisphereLights[0];
    let _e270 = geometryNormal_4;
    let _e271 = getHemisphereLightIrradiance(_e269, _e270);
    irradiance_5 = (_e266 + _e271);
    let _e276 = uLaneV;
    let _e278 = uShadeP;
    if ((_e276.x * _e278.w) > 0.01f) {
        {
            let _e283 = viewMatrix;
            let _e294 = vViewPosition_1;
            let _e297 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e283[0].xyz, _e283[1].xyz, _e283[2].xyz)) * -(_e294)) + _e297);
            let _e301 = wp_1;
            let _e303 = wp_1;
            let _e305 = bendAt(_e303.x);
            wp_1.z = (_e301.z + _e305);
            let _e307 = wp_1;
            let _e308 = lampTo(_e307);
            lp = _e308;
            let _e310 = diffuseColor_2;
            let _e317 = uShadeP;
            let _e322 = normal_2;
            let _e323 = viewMatrix;
            let _e333 = lp;
            let _e344 = lp;
            lampL = ((((_e310.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e317.w) * (0.35f + (0.65f * max(dot(_e322, normalize((mat3x3<f32>(_e323[0].xyz, _e323[1].xyz, _e323[2].xyz) * -(_e333.xyz)))), 0f)))) * _e344.w);
            let _e348 = reflectedLight_2;
            let _e350 = lampL;
            reflectedLight_2.directDiffuse = (_e348.directDiffuse + _e350);
        }
    }
    let _e352 = irradiance_5;
    let _e353 = geometryPosition_4;
    let _e354 = geometryNormal_4;
    let _e355 = geometryViewDir_4;
    let _e356 = geometryClearcoatNormal_4;
    let _e357 = material_4;
    RE_IndirectDiffuse_Lambert(_e352, _e353, _e354, _e355, _e356, _e357, (&reflectedLight_2));
    let _e360 = reflectedLight_2;
    let _e362 = reflectedLight_2;
    let _e365 = totalEmissiveRadiance;
    outgoingLight = ((_e360.directDiffuse + _e362.indirectDiffuse) + _e365);
    {
        let _e368 = directLight_2;
        let _e373 = directionalLights[0];
        shd = clamp((_e368.color.y / max(_e373.color.y, 0.001f)), 0f, 1f);
        let _e383 = openL;
        sun = _e383;
        let _e385 = vColor_1;
        kerb = _e385.x;
        let _e388 = vColor_1;
        top = _e388.y;
        let _e391 = vViewPosition_1;
        vd = normalize(_e391);
        let _e394 = viewMatrix;
        let _e405 = vViewPosition_1;
        let _e408 = cameraPosition;
        wp_2 = ((transpose(mat3x3<f32>(_e394[0].xyz, _e394[1].xyz, _e394[2].xyz)) * -(_e405)) + _e408);
        let _e412 = vd;
        let _e413 = normal_2;
        gz = (1f - abs(dot(_e412, _e413)));
        let _e418 = vViewPosition_1;
        dist = length(_e418);
        let _e421 = wp_2;
        let _e422 = cameraPosition;
        rd = reflect(normalize((_e421 - _e422)), vec3<f32>(0f, 1f, 0f));
        let _e432 = wp_2;
        let _e434 = wp_2;
        let _e436 = bendAt(_e434.x);
        wp_2.z = (_e432.z + _e436);
        let _e438 = wp_2;
        let _e444 = textureSample(T_uShadeMap, S_uShadeMap, (_e438.xz / vec2<f32>(2.3f, 1.7f)));
        br = _e444.z;
        let _e447 = wp_2;
        let _e456 = textureSample(T_uShadeMap, S_uShadeMap, ((_e447.xz / vec2<f32>(9f, 5f)) + vec2(0.2f)));
        wide = _e456.x;
        let _e459 = tx;
        let _e463 = br;
        let _e469 = wide;
        t = clamp(((((_e459.x * 1.15f) + ((_e463 - 0.5f) * 0.34f)) + ((_e469 - 0.5f) * 0.4f)) - 0.04f), 0f, 1f);
        let _e481 = wp_2;
        s1_ = ((_e481.x - (floor((_e481.x / 51.2f)) * 51.2f)) - 8f);
        let _e495 = s1_;
        let _e501 = s1_;
        warm = (smoothstep(-0.7f, -2.2f, _e495) * smoothstep(-10f, -7f, _e501));
        let _e515 = t;
        sh = mix(vec3<f32>(0.0294f, 0.0187f, 0.0261f), vec3<f32>(0.0733f, 0.0427f, 0.0472f), vec3(smoothstep(0.12f, 0.62f, _e515)));
        let _e520 = sh;
        let _e527 = t;
        sh = mix(_e520, vec3<f32>(0.1598f, 0.0857f, 0.0781f), vec3(smoothstep(0.6f, 0.95f, _e527)));
        let _e531 = sh;
        let _e532 = sh;
        let _e540 = tx;
        let _e546 = warm;
        sh = mix(_e531, (_e532 * vec3<f32>(0.88f, 0.94f, 1.22f)), vec3(((smoothstep(0.35f, 0.7f, _e540.z) * 0.6f) * (1f - _e546))));
        let _e551 = sh;
        let _e558 = warm;
        sh = (_e551 * mix(vec3(1f), vec3<f32>(1.24f, 1.1f, 1.02f), vec3(_e558)));
        let _e572 = t;
        li = mix(vec3<f32>(0.3754f, 0.1118f, 0.0696f), vec3<f32>(0.611f, 0.2522f, 0.1714f), vec3(smoothstep(0.08f, 0.42f, _e572)));
        let _e577 = li;
        let _e584 = t;
        li = mix(_e577, vec3<f32>(0.9055f, 0.4482f, 0.2968f), vec3(smoothstep(0.42f, 0.8f, _e584)));
        let _e588 = sh;
        let _e597 = t;
        let _e608 = t;
        let _e611 = top;
        let _e614 = kerb;
        sh = mix(_e588, mix(mix(vec3<f32>(0.0505f, 0.0412f, 0.0495f), vec3<f32>(0.1095f, 0.088f, 0.089f), vec3(_e597)), mix(vec3<f32>(0.1816f, 0.1224f, 0.1209f), vec3<f32>(0.3491f, 0.2349f, 0.2459f), vec3(_e608)), vec3(_e611)), vec3(_e614));
        let _e617 = li;
        let _e626 = top;
        let _e629 = kerb;
        li = mix(_e617, mix(vec3<f32>(0.3787f, 0.2039f, 0.1634f), vec3<f32>(0.8254f, 0.4912f, 0.3704f), vec3(_e626)), vec3(_e629));
        let _e634 = dist;
        far = smoothstep(10f, 30f, _e634);
        let _e637 = sh;
        let _e644 = dist;
        sh = mix(_e637, vec3<f32>(0.2303f, 0.128f, 0.1544f), vec3((smoothstep(8f, 30f, _e644) * 0.6f)));
        let _e650 = li;
        let _e655 = far;
        li = mix(_e650, vec3<f32>(0.861f, 0.3041f, 0.2486f), vec3((_e655 * 0.6f)));
        let _e662 = shd;
        let _e666 = sun;
        hole = (1f - ((1f - _e662) * mix(0.5f, 1f, _e666)));
        let _e671 = sh;
        let _e678 = shd;
        let _e682 = li;
        let _e683 = sun;
        let _e684 = shd;
        c = mix((_e671 * mix(vec3<f32>(0.5f, 0.52f, 0.66f), vec3(1f), vec3(_e678))), _e682, vec3((_e683 * _e684)));
        let _e689 = c;
        let _e692 = tx;
        let _e695 = kerb;
        let _e699 = far;
        c = (_e689 * mix(1f, 0.34f, ((_e692.y * (1f - _e695)) * (1f - (_e699 * 0.7f)))));
        let _e706 = c;
        let _e709 = vColor_1;
        c = (_e706 * (1f - (0.62f * _e709.z)));
        let _e714 = dist;
        if (_e714 < 16f) {
            {
                let _e717 = wp_2;
                let _e721 = rd;
                let _e724 = wp_2;
                let _e728 = rd;
                hp = (vec2<f32>(_e717.x, 0f) + ((_e721.xy * (8.6f - _e724.z)) / vec2(max(_e728.z, 0.02f))));
                let _e737 = hp;
                let _e739 = tx;
                let _e745 = br;
                hp.x = (_e737.x + (((_e739.z - 0.5f) * 0.16f) + ((_e745 - 0.5f) * 0.24f)));
                let _e752 = hp;
                s0_ = (_e752.x - (floor((_e752.x / 51.2f)) * 51.2f));
                let _e762 = g;
                let _e765 = s0_;
                let _e769 = s0_;
                let _e775 = hp;
                let _e781 = hp;
                g = (_e762 + ((((smoothstep(9.65f, 9.87f, _e765) * smoothstep(10.21f, 9.99f, _e769)) * smoothstep(-0.3f, 0.5f, _e775.y)) * smoothstep(3.3f, 2.4f, _e781.y)) * 0.85f));
                let _e788 = g;
                let _e791 = s0_;
                let _e795 = s0_;
                let _e801 = hp;
                let _e807 = hp;
                g = (_e788 + ((((smoothstep(8.38f, 8.6f, _e791) * smoothstep(8.98f, 8.76f, _e795)) * smoothstep(-0.1f, 0.7f, _e801.y)) * smoothstep(3.4f, 2.5f, _e807.y)) * 0.75f));
                let _e814 = g;
                let _e817 = s0_;
                let _e821 = s0_;
                let _e827 = hp;
                let _e833 = hp;
                g = (_e814 + ((((smoothstep(7.48f, 7.7f, _e817) * smoothstep(8.22f, 8f, _e821)) * smoothstep(-0.1f, 0.7f, _e827.y)) * smoothstep(3.4f, 2.5f, _e833.y)) * 0.8f));
                let _e840 = g;
                let _e843 = s0_;
                let _e847 = s0_;
                let _e852 = hp;
                let _e858 = hp;
                g = (_e840 + ((((smoothstep(5.78f, 6f, _e843) * smoothstep(7.22f, 7f, _e847)) * smoothstep(0f, 0.8f, _e852.y)) * smoothstep(3.4f, 2.5f, _e858.y)) * 0.7f));
                let _e865 = g;
                let _e868 = s0_;
                let _e872 = s0_;
                let _e877 = hp;
                let _e883 = hp;
                g = (_e865 + ((((smoothstep(3.18f, 3.4f, _e868) * smoothstep(4.52f, 4.3f, _e872)) * smoothstep(0f, 0.8f, _e877.y)) * smoothstep(3.4f, 2.5f, _e883.y)) * 0.7f));
                let _e890 = g;
                let _e893 = s0_;
                let _e897 = s0_;
                let _e902 = hp;
                let _e908 = hp;
                g = (_e890 + ((((smoothstep(12.18f, 12.4f, _e893) * smoothstep(12.74f, 12.52f, _e897)) * smoothstep(0.2f, 1f, _e902.y)) * smoothstep(3.4f, 2.5f, _e908.y)) * 0.4f));
                let _e915 = g;
                let _e918 = s0_;
                let _e922 = s0_;
                let _e927 = hp;
                let _e933 = hp;
                g = (_e915 + ((((smoothstep(17.88f, 18.1f, _e918) * smoothstep(18.62f, 18.4f, _e922)) * smoothstep(0.7f, 1.5f, _e927.y)) * smoothstep(3.2f, 2.3f, _e933.y)) * 0.4f));
                let _e940 = g;
                let _e943 = s0_;
                let _e947 = s0_;
                let _e952 = hp;
                let _e958 = hp;
                g = (_e940 + ((((smoothstep(23.98f, 24.2f, _e943) * smoothstep(24.82f, 24.6f, _e947)) * smoothstep(0.4f, 1.2f, _e952.y)) * smoothstep(2.9f, 2f, _e958.y)) * 0.5f));
                let _e965 = g;
                let _e968 = s0_;
                let _e972 = s0_;
                let _e977 = hp;
                let _e983 = hp;
                g = (_e965 + ((((smoothstep(31.98f, 32.2f, _e968) * smoothstep(32.82f, 32.6f, _e972)) * smoothstep(0.1f, 0.9f, _e977.y)) * smoothstep(3.1f, 2.2f, _e983.y)) * 0.5f));
                let _e990 = g;
                let _e993 = s0_;
                let _e997 = s0_;
                let _e1002 = hp;
                let _e1008 = hp;
                g = (_e990 + ((((smoothstep(37.28f, 37.5f, _e993) * smoothstep(39.52f, 39.3f, _e997)) * smoothstep(0.1f, 0.9f, _e1002.y)) * smoothstep(3.1f, 2.2f, _e1008.y)) * 0.6f));
                let _e1015 = c;
                let _e1020 = g;
                let _e1022 = gz;
                let _e1028 = br;
                let _e1031 = tx;
                let _e1036 = wide;
                let _e1048 = shd;
                let _e1052 = kerb;
                let _e1056 = tx;
                let _e1065 = rd;
                let _e1071 = dist;
                c = (_e1015 + (((((((((vec3<f32>(0.8363f, 0.2211f, 0.0808f) * _e1020) * _e1022) * (0.3f + (0.9f * smoothstep(0.3f, 0.62f, (((_e1028 * 0.55f) + (_e1031.x * 0.55f)) + ((_e1036 - 0.5f) * 0.5f)))))) * mix(0.35f, 1f, _e1048)) * (1f - _e1052)) * (1f - (_e1056.y * 0.7f))) * 0.62f) * step(0.02f, _e1065.z)) * smoothstep(16f, 8f, _e1071)));
            }
        }
        let _e1075 = c;
        let _e1076 = lampL;
        c = (_e1075 + (_e1076 * 1.1f));
        let _e1080 = c;
        let _e1087 = uDusk;
        c = (_e1080 * mix(vec3<f32>(0.42f, 0.5f, 0.88f), vec3(1f), vec3(_e1087)));
        let _e1091 = c;
        outgoingLight = _e1091;
    }
    diffuseColor_2.w = 1f;
    let _e1094 = outgoingLight;
    let _e1095 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e1094.x, _e1094.y, _e1094.z, _e1095.w);
    let _e1101 = pc_fragColor;
    let _e1102 = linearToOutputTexel(_e1101);
    pc_fragColor = _e1102;
    let _e1103 = fogNear;
    let _e1104 = fogFar;
    let _e1105 = vFogDepth_1;
    fogFactor = smoothstep(_e1103, _e1104, _e1105);
    let _e1108 = pc_fragColor;
    let _e1110 = pc_fragColor;
    let _e1112 = fogColor;
    let _e1113 = fogFactor;
    let _e1115 = mix(_e1110.xyz, _e1112, vec3(_e1113));
    pc_fragColor.x = _e1115.x;
    pc_fragColor.y = _e1115.y;
    pc_fragColor.z = _e1115.z;
    return;
}

fn main_2() {
    let _e49 = global.u[12];
    let _e52 = global.u[13];
    let _e55 = global.u[14];
    let _e58 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w), vec4<f32>(_e55.x, _e55.y, _e55.z, _e55.w), vec4<f32>(_e58.x, _e58.y, _e58.z, _e58.w));
    let _e82 = global.u[19];
    uBend = _e82.xy;
    let _e89 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e89.x;
    let _e96 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e96.y;
    let _e103 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e103.z;
    let _e110 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e110.w;
    let _e117 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e117.xy;
    let _e121 = global.u[29];
    cameraPosition = _e121.xyz;
    let _e125 = global.u[29];
    isOrthographic = bitcast<i32>(_e125.w);
    let _e130 = global.u[30];
    uDusk = _e130.x;
    let _e134 = global.u[31];
    diffuse = _e134.xyz;
    let _e138 = global.u[32];
    emissive = _e138.xyz;
    let _e142 = global.u[32];
    opacity = _e142.w;
    let _e146 = global.u[33];
    fogColor = _e146.xyz;
    let _e150 = global.u[33];
    fogNear = _e150.w;
    let _e154 = global.u[34];
    fogFar = _e154.x;
    let _e158 = global.u[35];
    uShadeP = _e158.xyzw;
    let _e162 = global.u[36];
    uLaneV = _e162.xy;
    let _e166 = global.u[36];
    receiveShadow = bitcast<i32>(_e166.z);
    let _e171 = global.u[37];
    ambientLightColor_2 = _e171.xyz;
    let _e178 = global.u[38];
    directionalLights[0i].direction = _e178.xyz;
    let _e185 = global.u[39];
    directionalLights[0i].color = _e185.xyz;
    let _e192 = global.u[40];
    hemisphereLights[0i].direction = _e192.xyz;
    let _e199 = global.u[41];
    hemisphereLights[0i].skyColor = _e199.xyz;
    let _e206 = global.u[42];
    hemisphereLights[0i].groundColor = _e206.xyz;
    main_1();
    let _e210 = gl_FragCoord_1;
    pc_fragColor.w = _e210.w;
    return;
}

@fragment
fn main(@location(2) vColor: vec3<f32>, @location(1) vMapUv: vec2<f32>, @location(3) vFogDepth: f32, @location(4) vNormal: vec3<f32>, @location(0) vViewPosition: vec3<f32>, @location(5) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vColor_1 = vColor;
    vMapUv_1 = vMapUv;
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e107 = pc_fragColor;
    return FragmentOutput(_e107);
}

fn lod_() -> f32 { return clamp(log2(0.12 / gl_FragCoord_1.w), 0.0, 6.0); }
