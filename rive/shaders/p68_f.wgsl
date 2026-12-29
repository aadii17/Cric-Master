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
    u: array<vec4<f32>, 46>,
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

struct ToonMaterial {
    diffuseColor: vec3<f32>,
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
var<private> uLit: vec3<f32>;
var<private> uShd: vec3<f32>;
var<private> uRimC: vec3<f32>;
var<private> uRim: f32;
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
var T_gradientMap: texture_2d<f32>;
@group(1) @binding(3)
var S_gradientMap: sampler;
@group(1) @binding(4)
var T_uTree: texture_2d<f32>;
@group(1) @binding(5)
var S_uTree: sampler;
@group(1) @binding(6)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(7)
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
    let _e46 = value_1;
    return _e46;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e46 = value_3;
    let _e64 = (_e46.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e65 = value_3;
    let _e71 = LinearTransferOETF(vec4<f32>(_e64.x, _e64.y, _e64.z, _e65.w));
    return _e71;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e47 = diffuseColor_1;
    return (0.31830987f * _e47);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e46 = x_5;
    let _e47 = uBend;
    u = ((_e46 - _e47.x) - 4f);
    let _e53 = uBend;
    let _e57 = u;
    let _e58 = u;
    let _e59 = u;
    return ((_e53.y * 0.0535f) * (_e57 + sqrt(((_e58 * _e59) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e49 = v_1;
    return dot(_e49, UnpackFactors4_);
}

fn getGradientIrradiance(normal: vec3<f32>, lightDirection: vec3<f32>) -> vec3<f32> {
    var normal_1: vec3<f32>;
    var lightDirection_1: vec3<f32>;
    var dotNL: f32;
    var coord: vec2<f32>;

    normal_1 = normal;
    lightDirection_1 = lightDirection;
    let _e51 = normal_1;
    let _e52 = lightDirection_1;
    dotNL = dot(_e51, _e52);
    let _e55 = dotNL;
    coord = vec2<f32>(((_e55 * 0.5f) + 0.5f), 0f);
    let _e63 = coord;
    let _e64 = textureSample(T_gradientMap, S_gradientMap, _e63);
    return vec3(_e64.x);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e54 = p_3;
    let _e59 = ((_e54.x - 3.4f) + 25.6f);
    e = ((_e59 - (floor((_e59 / 51.2f)) * 51.2f)) - 25.6f);
    let _e67 = e;
    let _e69 = d;
    if (abs(_e67) < abs(_e69)) {
        {
            let _e72 = e;
            d = _e72;
            k = 0.86f;
        }
    }
    let _e74 = p_3;
    let _e79 = ((_e74.x - 16.5f) + 25.6f);
    e = ((_e79 - (floor((_e79 / 51.2f)) * 51.2f)) - 25.6f);
    let _e87 = e;
    let _e89 = d;
    if (abs(_e87) < abs(_e89)) {
        {
            let _e92 = e;
            d = _e92;
            k = 1f;
        }
    }
    let _e94 = p_3;
    let _e99 = ((_e94.x - 24.55f) + 25.6f);
    e = ((_e99 - (floor((_e99 / 51.2f)) * 51.2f)) - 25.6f);
    let _e107 = e;
    let _e109 = d;
    if (abs(_e107) < abs(_e109)) {
        {
            let _e112 = e;
            d = _e112;
            k = 0.72f;
        }
    }
    let _e114 = p_3;
    let _e119 = ((_e114.x - 33.95f) + 25.6f);
    e = ((_e119 - (floor((_e119 / 51.2f)) * 51.2f)) - 25.6f);
    let _e127 = e;
    let _e129 = d;
    if (abs(_e127) < abs(_e129)) {
        {
            let _e132 = e;
            d = _e132;
            k = 0.57f;
        }
    }
    let _e134 = p_3;
    let _e139 = ((_e134.x - 46f) + 25.6f);
    e = ((_e139 - (floor((_e139 / 51.2f)) * 51.2f)) - 25.6f);
    let _e147 = e;
    let _e149 = d;
    if (abs(_e147) < abs(_e149)) {
        {
            let _e152 = e;
            d = _e152;
            k = 0.8f;
        }
    }
    let _e154 = d;
    let _e155 = p_3;
    let _e158 = k;
    let _e161 = p_3;
    l = vec3<f32>(_e154, (_e155.y - (3.76f * _e158)), (_e161.z - 1.68f));
    let _e167 = l;
    let _e170 = l;
    let _e171 = l;
    return vec4<f32>(_e167.x, _e167.y, _e167.z, (3.2f / (1.5f + dot(_e170, _e171))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e49 = v_3;
    let _e54 = asinh_(((_e49 - 3f) / 12f));
    return ((_e54 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e49 = v_5;
    let _e54 = asinh_(((_e49 - 0f) / 8f));
    return ((_e54 - -2.74498f) / 5.48995f);
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e49 = ambientLightColor_1;
    irradiance = _e49;
    let _e51 = irradiance;
    return _e51;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e51 = directionalLight_1;
    (*light).color = _e51.color;
    let _e54 = directionalLight_1;
    (*light).direction = _e54.direction;
    (*light).visible = true;
    return;
}

fn getHemisphereLightIrradiance(hemiLight: HemisphereLight, normal_2: vec3<f32>) -> vec3<f32> {
    var hemiLight_1: HemisphereLight;
    var normal_3: vec3<f32>;
    var dotNL_1: f32;
    var hemiDiffuseWeight: f32;
    var irradiance_1: vec3<f32>;

    hemiLight_1 = hemiLight;
    normal_3 = normal_2;
    let _e51 = normal_3;
    let _e52 = hemiLight_1;
    dotNL_1 = dot(_e51, _e52.direction);
    let _e57 = dotNL_1;
    hemiDiffuseWeight = ((0.5f * _e57) + 0.5f);
    let _e62 = hemiLight_1;
    let _e64 = hemiLight_1;
    let _e66 = hemiDiffuseWeight;
    irradiance_1 = mix(_e62.groundColor, _e64.skyColor, vec3(_e66));
    let _e70 = irradiance_1;
    return _e70;
}

fn RE_Direct_Toon(directLight: IncidentLight, geometryPosition: vec3<f32>, geometryNormal: vec3<f32>, geometryViewDir: vec3<f32>, geometryClearcoatNormal: vec3<f32>, material: ToonMaterial, reflectedLight: ptr<function, ReflectedLight>) {
    var directLight_1: IncidentLight;
    var geometryPosition_1: vec3<f32>;
    var geometryNormal_1: vec3<f32>;
    var geometryViewDir_1: vec3<f32>;
    var geometryClearcoatNormal_1: vec3<f32>;
    var material_1: ToonMaterial;
    var irradiance_2: vec3<f32>;

    directLight_1 = directLight;
    geometryPosition_1 = geometryPosition;
    geometryNormal_1 = geometryNormal;
    geometryViewDir_1 = geometryViewDir;
    geometryClearcoatNormal_1 = geometryClearcoatNormal;
    material_1 = material;
    let _e60 = geometryNormal_1;
    let _e61 = directLight_1;
    let _e63 = getGradientIrradiance(_e60, _e61.direction);
    let _e64 = directLight_1;
    irradiance_2 = (_e63 * _e64.color);
    let _e69 = (*reflectedLight);
    let _e71 = irradiance_2;
    let _e72 = material_1;
    let _e74 = BRDF_Lambert(_e72.diffuseColor);
    (*reflectedLight).directDiffuse = (_e69.directDiffuse + (_e71 * _e74));
    return;
}

fn RE_IndirectDiffuse_Toon(irradiance_3: vec3<f32>, geometryPosition_2: vec3<f32>, geometryNormal_2: vec3<f32>, geometryViewDir_2: vec3<f32>, geometryClearcoatNormal_2: vec3<f32>, material_2: ToonMaterial, reflectedLight_1: ptr<function, ReflectedLight>) {
    var irradiance_4: vec3<f32>;
    var geometryPosition_3: vec3<f32>;
    var geometryNormal_3: vec3<f32>;
    var geometryViewDir_3: vec3<f32>;
    var geometryClearcoatNormal_3: vec3<f32>;
    var material_3: ToonMaterial;

    irradiance_4 = irradiance_3;
    geometryPosition_3 = geometryPosition_2;
    geometryNormal_3 = geometryNormal_2;
    geometryViewDir_3 = geometryViewDir_2;
    geometryClearcoatNormal_3 = geometryClearcoatNormal_2;
    material_3 = material_2;
    let _e61 = (*reflectedLight_1);
    let _e63 = irradiance_4;
    let _e64 = material_3;
    let _e66 = BRDF_Lambert(_e64.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e61.indirectDiffuse + (_e63 * _e66));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e51 = uv_1;
    let _e52 = fl(_e51);
    let _e53 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e52, 0.0);
    let _e54 = unpackRGBAToDepth(_e53);
    depth = _e54;
    let _e56 = compare_1;
    let _e57 = depth;
    return step(_e56, _e57);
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
    var y: i32 = -1i;
    var x_6: i32;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;

    shadowMapSize_1 = shadowMapSize;
    shadowIntensity_1 = shadowIntensity;
    shadowBias_1 = shadowBias;
    shadowRadius_1 = shadowRadius;
    shadowCoord_1 = shadowCoord;
    let _e59 = shadowCoord_1;
    let _e61 = shadowCoord_1;
    let _e63 = shadowCoord_1;
    let _e66 = (_e61.xyz / vec3(_e63.w));
    shadowCoord_1.x = _e66.x;
    shadowCoord_1.y = _e66.y;
    shadowCoord_1.z = _e66.z;
    let _e74 = shadowCoord_1;
    let _e76 = shadowBias_1;
    shadowCoord_1.z = (_e74.z + _e76);
    let _e78 = shadowCoord_1;
    let _e82 = shadowCoord_1;
    let _e87 = shadowCoord_1;
    let _e92 = shadowCoord_1;
    inFrustum = ((((_e78.x >= 0f) && (_e82.x <= 1f)) && (_e87.y >= 0f)) && (_e92.y <= 1f));
    let _e98 = inFrustum;
    let _e99 = shadowCoord_1;
    frustumTest = (_e98 && (_e99.z <= 1f));
    let _e105 = frustumTest;
    if _e105 {
        {
            let _e107 = shadowMapSize_1;
            ts = (vec2(1f) / _e107);
            let _e111 = shadowCoord_1;
            let _e113 = shadowMapSize_1;
            su = ((_e111.xy * _e113) - vec2(0.5f));
            let _e119 = su;
            sf = fract(_e119);
            let _e122 = su;
            let _e127 = ts;
            su = ((floor(_e122) + vec2(0.5f)) * _e127);
            shadow = 0f;
            loop {
                let _e133 = y;
                if !((_e133 < 3i)) {
                    break;
                }
                x_6 = -1i;
                loop {
                    let _e143 = x_6;
                    if !((_e143 < 3i)) {
                        break;
                    }
                    let _e150 = shadow;
                    let _e151 = su;
                    let _e152 = x_6;
                    let _e154 = y;
                    let _e157 = ts;
                    let _e160 = shadowCoord_1;
                    let _e162 = texture2DCompare((_e151 + (vec2<f32>(f32(_e152), f32(_e154)) * _e157)), _e160.z);
                    let _e163 = x_6;
                    if (_e163 < 0i) {
                        let _e167 = sf;
                        local_1 = (1f - _e167.x);
                    } else {
                        let _e170 = x_6;
                        if (_e170 > 1i) {
                            let _e173 = sf;
                            local = _e173.x;
                        } else {
                            local = 1f;
                        }
                        let _e177 = local;
                        local_1 = _e177;
                    }
                    let _e179 = local_1;
                    let _e181 = y;
                    if (_e181 < 0i) {
                        let _e185 = sf;
                        local_3 = (1f - _e185.y);
                    } else {
                        let _e188 = y;
                        if (_e188 > 1i) {
                            let _e191 = sf;
                            local_2 = _e191.y;
                        } else {
                            local_2 = 1f;
                        }
                        let _e195 = local_2;
                        local_3 = _e195;
                    }
                    let _e197 = local_3;
                    shadow = (_e150 + ((_e162 * _e179) * _e197));
                    continuing {
                        let _e147 = x_6;
                        x_6 = (_e147 + 1i);
                    }
                }
                continuing {
                    let _e137 = y;
                    y = (_e137 + 1i);
                }
            }
            let _e200 = shadow;
            shadow = (_e200 / 9f);
        }
    }
    let _e204 = shadow;
    let _e205 = shadowIntensity_1;
    return mix(1f, _e204, _e205);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var mp: vec4<f32>;
    var cAo: f32 = 1f;
    var cGl: f32 = 0f;
    var cFace: f32 = 1f;
    var local_4: f32;
    var faceDirection: f32;
    var normal_4: vec3<f32>;
    var nonPerturbedNormal: vec3<f32>;
    var material_4: ToonMaterial;
    var openL: f32 = 1f;
    var geometryPosition_4: vec3<f32>;
    var geometryNormal_4: vec3<f32>;
    var local_5: vec3<f32>;
    var geometryViewDir_4: vec3<f32>;
    var geometryClearcoatNormal_4: vec3<f32> = vec3(0f);
    var directLight_2: IncidentLight;
    var directionalLight_2: DirectionalLight;
    var directionalLightShadow: DirectionalLightShadow;
    var wp: vec3<f32>;
    var local_6: vec2<f32>;
    var sq: vec2<f32>;
    var open: f32;
    var s2_: vec2<f32>;
    var tt: vec2<f32>;
    var out: f32;
    var local_7: f32;
    var iblIrradiance: vec3<f32> = vec3(0f);
    var irradiance_5: vec3<f32>;
    var lampL: vec3<f32> = vec3(0f);
    var wp_1: vec3<f32>;
    var lp: vec4<f32>;
    var outgoingLight: vec3<f32>;
    var cn: vec3<f32>;
    var cv: vec3<f32>;
    var sd: vec3<f32>;
    var cl: vec3<f32>;
    var b: vec3<f32>;
    var nl: f32;
    var vis: f32;
    var shiny: f32;
    var edge: f32;
    var sf_1: f32;
    var skin: f32;
    var hair: f32;
    var k_1: f32;
    var wood: f32;
    var warm: f32;
    var up: f32;
    var top: f32;
    var pale: f32;
    var sh: vec3<f32>;
    var li: vec3<f32>;
    var c_2: vec3<f32>;
    var fr: f32;
    var rm: f32;
    var sp: f32;
    var fogFactor: f32;

    let _e47 = diffuse;
    let _e48 = opacity;
    diffuseColor_2 = vec4<f32>(_e47.x, _e47.y, _e47.z, _e48);
    let _e64 = emissive;
    totalEmissiveRadiance = _e64;
    let _e66 = vMapUv_1;
    let _e69 = textureSampleBias(T_map, S_map, _e66, -1.6f);
    let _e70 = S2L(_e69);
    mp = _e70;
    let _e72 = diffuseColor_2;
    let _e73 = mp;
    diffuseColor_2 = (_e72 * _e73);
    let _e81 = diffuseColor_2;
    let _e83 = alphaTest;
    if (_e81.w < _e83) {
        discard;
    }
    let _e86 = gl_FrontFacing_1;
    if _e86 {
        local_4 = 1f;
    } else {
        local_4 = -1f;
    }
    let _e91 = local_4;
    faceDirection = _e91;
    let _e93 = vNormal_1;
    normal_4 = normalize(_e93);
    let _e96 = normal_4;
    nonPerturbedNormal = _e96;
    let _e100 = diffuseColor_2;
    material_4.diffuseColor = _e100.xyz;
    let _e104 = vViewPosition_1;
    geometryPosition_4 = -(_e104);
    let _e107 = normal_4;
    geometryNormal_4 = _e107;
    let _e109 = isOrthographic;
    if (_e109 != 0i) {
        local_5 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e119 = vViewPosition_1;
        local_5 = normalize(_e119);
    }
    let _e122 = local_5;
    geometryViewDir_4 = _e122;
    let _e132 = directionalLights[0];
    directionalLight_2 = _e132;
    let _e133 = directionalLight_2;
    getDirectionalLightInfo(_e133, (&directLight_2));
    {
        let _e136 = viewMatrix;
        let _e147 = vViewPosition_1;
        let _e150 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e136[0].xyz, _e136[1].xyz, _e136[2].xyz)) * -(_e147)) + _e150);
        let _e154 = wp;
        let _e156 = wp;
        let _e158 = bendAt(_e156.x);
        wp.z = (_e154.z + _e158);
        let _e160 = wp;
        let _e162 = uLaneV;
        if (_e162.x > 0.5f) {
            local_6 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e176 = uLaneV;
            local_6 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e176.y)));
        }
        let _e182 = local_6;
        let _e183 = wp;
        sq = (_e160.xz + (_e182 * _e183.y));
        let _e189 = uLaneV;
        if (_e189.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e194 = sq;
                let _e197 = uLaneV;
                s2_ = (_e194 * (1f - (2f * _e197.y)));
                let _e203 = s2_;
                let _e205 = mapX(_e203.x);
                let _e207 = s2_;
                let _e209 = mapZ(_e207.y);
                let _e213 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e205, (1f - _e209)), 5f);
                tt = _e213.xy;
                let _e220 = tt;
                let _e222 = tt;
                let _e224 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e220.x, _e222.y, _e224.y))));
            }
        }
        let _e230 = open;
        openL = _e230;
        let _e231 = wp;
        let _e235 = uLaneV;
        out = (length(_e231.xz) * (1f - _e235.x));
        let _e241 = directLight_2;
        let _e244 = open;
        let _e246 = uLaneV;
        let _e249 = uShadeP;
        let _e256 = out;
        let _e264 = uShadeP;
        let _e268 = out;
        directLight_2.color = (_e241.color * (mix(1f, _e244, (((1f - _e246.x) * _e249.z) * (1f - (0.55f * smoothstep(56f, 72f, _e256))))) * mix(1f, 0.16f, (_e264.w * smoothstep(57f, 74f, _e268)))));
    }
    let _e276 = directionalLightShadows[0];
    directionalLightShadow = _e276;
    let _e278 = directLight_2;
    let _e282 = directLight_2;
    let _e284 = receiveShadow;
    if (_e282.visible && (_e284 != 0i)) {
        let _e288 = directionalLightShadow;
        let _e290 = directionalLightShadow;
        let _e292 = directionalLightShadow;
        let _e294 = directionalLightShadow;
        let _e296 = vDirectionalShadowCoord0_1;
        let _e297 = getShadow(_e288.shadowMapSize, _e290.shadowIntensity, _e292.shadowBias, _e294.shadowRadius, _e296);
        local_7 = _e297;
    } else {
        local_7 = 1f;
    }
    let _e300 = local_7;
    directLight_2.color = (_e278.color * smoothstep(0.3f, 0.7f, _e300));
    let _e303 = directLight_2;
    let _e304 = geometryPosition_4;
    let _e305 = geometryNormal_4;
    let _e306 = geometryViewDir_4;
    let _e307 = geometryClearcoatNormal_4;
    let _e308 = material_4;
    RE_Direct_Toon(_e303, _e304, _e305, _e306, _e307, _e308, (&reflectedLight_2));
    let _e314 = ambientLightColor_2;
    let _e315 = getAmbientLightIrradiance(_e314);
    irradiance_5 = _e315;
    let _e317 = irradiance_5;
    let _e320 = hemisphereLights[0];
    let _e321 = geometryNormal_4;
    let _e322 = getHemisphereLightIrradiance(_e320, _e321);
    irradiance_5 = (_e317 + _e322);
    let _e327 = uLaneV;
    let _e329 = uShadeP;
    if ((_e327.x * _e329.w) > 0.01f) {
        {
            let _e334 = viewMatrix;
            let _e345 = vViewPosition_1;
            let _e348 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e334[0].xyz, _e334[1].xyz, _e334[2].xyz)) * -(_e345)) + _e348);
            let _e352 = wp_1;
            let _e354 = wp_1;
            let _e356 = bendAt(_e354.x);
            wp_1.z = (_e352.z + _e356);
            let _e358 = wp_1;
            let _e359 = lampTo(_e358);
            lp = _e359;
            let _e361 = diffuseColor_2;
            let _e368 = uShadeP;
            let _e373 = normal_4;
            let _e374 = viewMatrix;
            let _e384 = lp;
            let _e395 = lp;
            lampL = ((((_e361.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e368.w) * (0.35f + (0.65f * max(dot(_e373, normalize((mat3x3<f32>(_e374[0].xyz, _e374[1].xyz, _e374[2].xyz) * -(_e384.xyz)))), 0f)))) * _e395.w);
            let _e399 = reflectedLight_2;
            let _e401 = lampL;
            reflectedLight_2.directDiffuse = (_e399.directDiffuse + _e401);
        }
    }
    let _e403 = irradiance_5;
    let _e404 = geometryPosition_4;
    let _e405 = geometryNormal_4;
    let _e406 = geometryViewDir_4;
    let _e407 = geometryClearcoatNormal_4;
    let _e408 = material_4;
    RE_IndirectDiffuse_Toon(_e403, _e404, _e405, _e406, _e407, _e408, (&reflectedLight_2));
    let _e411 = reflectedLight_2;
    let _e413 = reflectedLight_2;
    let _e416 = totalEmissiveRadiance;
    outgoingLight = ((_e411.directDiffuse + _e413.indirectDiffuse) + _e416);
    {
        let _e419 = normal_4;
        cn = _e419;
        let _e421 = vViewPosition_1;
        cv = normalize(_e421);
        let _e426 = directionalLights[0];
        sd = _e426.direction;
        let _e429 = sd;
        let _e434 = uLaneV;
        cl = normalize((_e429 + vec3<f32>(0f, 0.12f, (0.85f - (0.36f * _e434.x)))));
        let _e442 = diffuseColor_2;
        b = _e442.xyz;
        let _e445 = cGl;
        if (_e445 > 0.9f) {
            let _e448 = sd;
            cl = normalize((_e448 + vec3<f32>(0f, 0.1f, 0.42f)));
        }
        let _e455 = cn;
        let _e456 = cl;
        nl = dot(_e455, _e456);
        let _e460 = directLight_2;
        let _e465 = directionalLights[0];
        let _e468 = openL;
        let _e480 = cn;
        let _e481 = sd;
        let _e487 = openL;
        vis = min(mix(1f, clamp((_e460.color.y / max((_e465.color.y * max(_e468, 0.05f)), 0.0001f)), 0f, 1f), smoothstep(0.02f, 0.3f, dot(_e480, _e481))), mix(0.1f, 1f, _e487));
        let _e492 = cGl;
        shiny = step(0.9f, _e492);
        let _e499 = cAo;
        let _e506 = shiny;
        edge = mix((0.2f + ((1f - smoothstep(0.35f, 0.95f, _e499)) * 0.4f)), 0.5f, _e506);
        let _e511 = shiny;
        sf_1 = mix(0.085f, 0.05f, _e511);
        let _e516 = cGl;
        let _e518 = cGl;
        skin = (step(-0.75f, _e516) * step(_e518, -0.25f));
        let _e525 = cGl;
        let _e527 = cGl;
        hair = (step(0.15f, _e525) * step(_e527, 0.22f));
        let _e532 = edge;
        let _e533 = sf_1;
        let _e535 = edge;
        let _e536 = sf_1;
        let _e538 = nl;
        let _e542 = vis;
        k_1 = (smoothstep((_e532 - _e533), (_e535 + _e536), _e538) * smoothstep(0.2f, 0.75f, _e542));
        let _e547 = cGl;
        let _e549 = cGl;
        wood = (step(0.25f, _e547) * step(_e549, 0.35f));
        let _e556 = b;
        let _e558 = b;
        let _e561 = b;
        let _e563 = b;
        warm = smoothstep(0.05f, 0.6f, ((_e556.x - _e558.z) / max(max(_e561.x, _e563.z), 0.001f)));
        let _e571 = cn;
        up = ((_e571.y * 0.5f) + 0.5f);
        let _e578 = b;
        let _e580 = b;
        let _e582 = b;
        top = max(_e578.x, max(_e580.y, _e582.z));
        let _e589 = b;
        let _e591 = b;
        let _e593 = b;
        let _e597 = top;
        let _e604 = top;
        pale = (smoothstep(0.5f, 0.78f, (min(_e589.x, min(_e591.y, _e593.z)) / max(_e597, 0.001f))) * smoothstep(0.25f, 0.6f, _e604));
        let _e608 = b;
        let _e617 = warm;
        let _e624 = pale;
        let _e631 = uShd;
        let _e635 = pale;
        let _e638 = up;
        let _e643 = pale;
        let _e648 = cAo;
        let _e658 = hair;
        let _e659 = uLaneV;
        sh = ((((((_e608 * mix(mix(vec3<f32>(0.35f, 0.385f, 0.45f), vec3<f32>(0.6f, 0.44f, 0.37f), vec3(_e617)), vec3<f32>(0.6f, 0.56f, 0.7f), vec3(_e624))) + vec3(0.0025f)) * _e631) * mix(mix(0.8f, 0.92f, _e635), 1.14f, _e638)) * mix(mix(0.5f, 0.66f, _e643), 1f, smoothstep(0.1f, 0.85f, _e648))) * mix(vec3(1f), vec3<f32>(0.62f, 0.6f, 0.72f), vec3((_e658 * _e659.x))));
        let _e666 = b;
        let _e667 = uLit;
        let _e671 = nl;
        let _e683 = cAo;
        li = (((_e666 * _e667) * (0.94f + (0.1f * _e671))) * mix(vec3<f32>(0.5f, 0.48f, 0.52f), vec3(1f), vec3(smoothstep(0.12f, 0.62f, _e683))));
        let _e689 = k_1;
        let _e690 = wood;
        let _e693 = cFace;
        let _e694 = skin;
        k_1 = max(_e689, max((_e690 * 0.72f), (max(_e693, _e694) * 0.6f)));
        let _e700 = sh;
        let _e701 = li;
        let _e702 = k_1;
        c_2 = mix(_e700, _e701, vec3(_e702));
        let _e707 = cv;
        let _e708 = cn;
        fr = (1f - abs(dot(_e707, _e708)));
        let _e715 = uLaneV;
        let _e721 = uLaneV;
        let _e725 = fr;
        let _e730 = cn;
        let _e731 = sd;
        let _e737 = vis;
        let _e740 = uLaneV;
        let _e746 = cAo;
        let _e749 = uLaneV;
        rm = (((smoothstep((0.56f - (0.05f * _e715.x)), (0.74f - (0.07f * _e721.x)), _e725) * smoothstep(-0.05f, 0.3f, dot(_e730, _e731))) * mix(smoothstep(0.2f, 0.7f, _e737), 1f, _e740.x)) * mix(smoothstep(0.4f, 0.8f, _e746), 1f, (_e749.x * 0.7f)));
        let _e756 = c_2;
        let _e757 = b;
        let _e760 = uLit;
        let _e762 = uRimC;
        let _e765 = uLaneV;
        let _e770 = rm;
        let _e771 = uRim;
        c_2 = mix(_e756, (((_e757 * 1.3f) * _e760) + (_e762 * mix(0.2f, 0.7f, _e765.x))), vec3((_e770 * _e771)));
        let _e775 = cGl;
        if (_e775 > 0.05f) {
            {
                let _e778 = cn;
                let _e779 = cl;
                let _e780 = cv;
                sp = dot(_e778, normalize((_e779 + _e780)));
                let _e785 = c_2;
                let _e786 = b;
                let _e787 = b;
                let _e789 = b;
                let _e791 = b;
                let _e793 = b;
                let _e805 = sp;
                let _e808 = shiny;
                let _e810 = uRimC;
                let _e811 = b;
                let _e820 = sp;
                let _e825 = shiny;
                let _e829 = cGl;
                let _e835 = vis;
                c_2 = (_e785 + ((((((((_e786 * _e787) / vec3(max(max(_e789.x, max(_e791.y, _e793.z)), 0.001f))) * 0.34f) * smoothstep(0.62f, 0.97f, _e805)) * _e808) + (((_e810 * ((_e811 * 0.5f) + vec3(0.16f))) * smoothstep(0.972f, 0.999f, _e820)) * mix(0.3f, 0.5f, _e825))) * min(_e829, 1f)) * smoothstep(0.15f, 0.6f, _e835)));
            }
        }
        let _e839 = c_2;
        let _e840 = lampL;
        outgoingLight = (_e839 + _e840);
    }
    let _e842 = outgoingLight;
    let _e843 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e842.x, _e842.y, _e842.z, _e843.w);
    let _e849 = pc_fragColor;
    let _e850 = linearToOutputTexel(_e849);
    pc_fragColor = _e850;
    let _e851 = fogNear;
    let _e852 = fogFar;
    let _e853 = vFogDepth_1;
    fogFactor = smoothstep(_e851, _e852, _e853);
    let _e856 = pc_fragColor;
    let _e858 = pc_fragColor;
    let _e860 = fogColor;
    let _e861 = fogFactor;
    let _e863 = mix(_e858.xyz, _e860, vec3(_e861));
    pc_fragColor.x = _e863.x;
    pc_fragColor.y = _e863.y;
    pc_fragColor.z = _e863.z;
    return;
}

fn main_2() {
    let _e50 = global.u[12];
    let _e53 = global.u[13];
    let _e56 = global.u[14];
    let _e59 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w), vec4<f32>(_e53.x, _e53.y, _e53.z, _e53.w), vec4<f32>(_e56.x, _e56.y, _e56.z, _e56.w), vec4<f32>(_e59.x, _e59.y, _e59.z, _e59.w));
    let _e83 = global.u[19];
    uBend = _e83.xy;
    let _e90 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e90.x;
    let _e97 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e97.y;
    let _e104 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e104.z;
    let _e111 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e111.w;
    let _e118 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e118.xy;
    let _e122 = global.u[29];
    cameraPosition = _e122.xyz;
    let _e126 = global.u[29];
    isOrthographic = bitcast<i32>(_e126.w);
    let _e131 = global.u[30];
    uLit = _e131.xyz;
    let _e135 = global.u[31];
    uShd = _e135.xyz;
    let _e139 = global.u[32];
    uRimC = _e139.xyz;
    let _e143 = global.u[32];
    uRim = _e143.w;
    let _e147 = global.u[33];
    diffuse = _e147.xyz;
    let _e151 = global.u[34];
    emissive = _e151.xyz;
    let _e155 = global.u[34];
    opacity = _e155.w;
    let _e159 = global.u[35];
    alphaTest = _e159.x;
    let _e163 = global.u[36];
    fogColor = _e163.xyz;
    let _e167 = global.u[36];
    fogNear = _e167.w;
    let _e171 = global.u[37];
    fogFar = _e171.x;
    let _e175 = global.u[38];
    uShadeP = _e175.xyzw;
    let _e179 = global.u[39];
    uLaneV = _e179.xy;
    let _e183 = global.u[39];
    receiveShadow = bitcast<i32>(_e183.z);
    let _e188 = global.u[40];
    ambientLightColor_2 = _e188.xyz;
    let _e195 = global.u[41];
    directionalLights[0i].direction = _e195.xyz;
    let _e202 = global.u[42];
    directionalLights[0i].color = _e202.xyz;
    let _e209 = global.u[43];
    hemisphereLights[0i].direction = _e209.xyz;
    let _e216 = global.u[44];
    hemisphereLights[0i].skyColor = _e216.xyz;
    let _e223 = global.u[45];
    hemisphereLights[0i].groundColor = _e223.xyz;
    main_1();
    let _e227 = gl_FragCoord_1;
    pc_fragColor.w = _e227.w;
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
    let _e107 = pc_fragColor;
    return FragmentOutput(_e107);
}
