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
    u: array<vec4<f32>, 222>,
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

const BONE: i32 = 24i;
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
var<private> ambientLightColor_2: vec3<f32>;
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
var<private> vA_1: vec3<f32>;
var<private> vB_1: vec3<f32>;
var<private> vX_1: vec4<f32>;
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
    var cAo: f32;
    var cGl: f32;
    var cFace: f32 = 0f;
    var fw: f32;
    var local_4: f32;
    var local_5: f32;
    var faceDirection: f32;
    var normal_4: vec3<f32>;
    var nonPerturbedNormal: vec3<f32>;
    var material_4: ToonMaterial;
    var openL: f32 = 1f;
    var geometryPosition_4: vec3<f32>;
    var geometryNormal_4: vec3<f32>;
    var local_6: vec3<f32>;
    var geometryViewDir_4: vec3<f32>;
    var geometryClearcoatNormal_4: vec3<f32> = vec3(0f);
    var directLight_2: IncidentLight;
    var directionalLight_2: DirectionalLight;
    var directionalLightShadow: DirectionalLightShadow;
    var wp: vec3<f32>;
    var local_7: vec2<f32>;
    var sq: vec2<f32>;
    var open: f32;
    var s2_: vec2<f32>;
    var tt: vec2<f32>;
    var out: f32;
    var local_8: f32;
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
    var c: vec3<f32>;
    var fr: f32;
    var rm: f32;
    var sp: f32;
    var fogFactor: f32;

    let _e47 = diffuse;
    let _e48 = opacity;
    diffuseColor_2 = vec4<f32>(_e47.x, _e47.y, _e47.z, _e48);
    let _e64 = emissive;
    totalEmissiveRadiance = _e64;
    let _e66 = vX_1;
    cAo = _e66.x;
    let _e69 = vX_1;
    cGl = _e69.z;
    {
        let _e74 = vX_1;
        let _e76 = fwidth(_e74.y);
        fw = ((_e76 * 0.7f) + 0.00001f);
        let _e82 = diffuseColor_2;
        let _e84 = vA_1;
        let _e85 = vB_1;
        let _e86 = vX_1;
        if (_e86.w > 0f) {
            let _e90 = vX_1;
            let _e92 = fw;
            let _e94 = vX_1;
            let _e96 = fw;
            let _e98 = vX_1;
            local_4 = smoothstep((_e90.w + _e92), (_e94.w - _e96), abs(_e98.y));
        } else {
            let _e102 = fw;
            let _e104 = fw;
            let _e105 = vX_1;
            local_4 = smoothstep(-(_e102), _e104, _e105.y);
        }
        let _e109 = local_4;
        let _e111 = mix(_e84, _e85, vec3(_e109));
        diffuseColor_2.x = _e111.x;
        diffuseColor_2.y = _e111.y;
        diffuseColor_2.z = _e111.z;
    }
    let _e119 = gl_FrontFacing_1;
    if _e119 {
        local_5 = 1f;
    } else {
        local_5 = -1f;
    }
    let _e124 = local_5;
    faceDirection = _e124;
    let _e126 = vNormal_1;
    normal_4 = normalize(_e126);
    let _e129 = normal_4;
    nonPerturbedNormal = _e129;
    let _e133 = diffuseColor_2;
    material_4.diffuseColor = _e133.xyz;
    let _e137 = vViewPosition_1;
    geometryPosition_4 = -(_e137);
    let _e140 = normal_4;
    geometryNormal_4 = _e140;
    let _e142 = isOrthographic;
    if (_e142 != 0i) {
        local_6 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e152 = vViewPosition_1;
        local_6 = normalize(_e152);
    }
    let _e155 = local_6;
    geometryViewDir_4 = _e155;
    let _e165 = directionalLights[0];
    directionalLight_2 = _e165;
    let _e166 = directionalLight_2;
    getDirectionalLightInfo(_e166, (&directLight_2));
    {
        let _e169 = viewMatrix;
        let _e180 = vViewPosition_1;
        let _e183 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e169[0].xyz, _e169[1].xyz, _e169[2].xyz)) * -(_e180)) + _e183);
        let _e187 = wp;
        let _e189 = wp;
        let _e191 = bendAt(_e189.x);
        wp.z = (_e187.z + _e191);
        let _e193 = wp;
        let _e195 = uLaneV;
        if (_e195.x > 0.5f) {
            local_7 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e209 = uLaneV;
            local_7 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e209.y)));
        }
        let _e215 = local_7;
        let _e216 = wp;
        sq = (_e193.xz + (_e215 * _e216.y));
        let _e222 = uLaneV;
        if (_e222.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e227 = sq;
                let _e230 = uLaneV;
                s2_ = (_e227 * (1f - (2f * _e230.y)));
                let _e236 = s2_;
                let _e238 = mapX(_e236.x);
                let _e240 = s2_;
                let _e242 = mapZ(_e240.y);
                let _e246 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e238, (1f - _e242)), 5f);
                tt = _e246.xy;
                let _e253 = tt;
                let _e255 = tt;
                let _e257 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e253.x, _e255.y, _e257.y))));
            }
        }
        let _e263 = open;
        openL = _e263;
        let _e264 = wp;
        let _e268 = uLaneV;
        out = (length(_e264.xz) * (1f - _e268.x));
        let _e274 = directLight_2;
        let _e277 = open;
        let _e279 = uLaneV;
        let _e282 = uShadeP;
        let _e289 = out;
        let _e297 = uShadeP;
        let _e301 = out;
        directLight_2.color = (_e274.color * (mix(1f, _e277, (((1f - _e279.x) * _e282.z) * (1f - (0.55f * smoothstep(56f, 72f, _e289))))) * mix(1f, 0.16f, (_e297.w * smoothstep(57f, 74f, _e301)))));
    }
    let _e309 = directionalLightShadows[0];
    directionalLightShadow = _e309;
    let _e311 = directLight_2;
    let _e315 = directLight_2;
    let _e317 = receiveShadow;
    if (_e315.visible && (_e317 != 0i)) {
        let _e321 = directionalLightShadow;
        let _e323 = directionalLightShadow;
        let _e325 = directionalLightShadow;
        let _e327 = directionalLightShadow;
        let _e329 = vDirectionalShadowCoord0_1;
        let _e330 = getShadow(_e321.shadowMapSize, _e323.shadowIntensity, _e325.shadowBias, _e327.shadowRadius, _e329);
        local_8 = _e330;
    } else {
        local_8 = 1f;
    }
    let _e333 = local_8;
    directLight_2.color = (_e311.color * smoothstep(0.3f, 0.7f, _e333));
    let _e336 = directLight_2;
    let _e337 = geometryPosition_4;
    let _e338 = geometryNormal_4;
    let _e339 = geometryViewDir_4;
    let _e340 = geometryClearcoatNormal_4;
    let _e341 = material_4;
    RE_Direct_Toon(_e336, _e337, _e338, _e339, _e340, _e341, (&reflectedLight_2));
    let _e347 = ambientLightColor_2;
    let _e348 = getAmbientLightIrradiance(_e347);
    irradiance_5 = _e348;
    let _e350 = irradiance_5;
    let _e353 = hemisphereLights[0];
    let _e354 = geometryNormal_4;
    let _e355 = getHemisphereLightIrradiance(_e353, _e354);
    irradiance_5 = (_e350 + _e355);
    let _e360 = uLaneV;
    let _e362 = uShadeP;
    if ((_e360.x * _e362.w) > 0.01f) {
        {
            let _e367 = viewMatrix;
            let _e378 = vViewPosition_1;
            let _e381 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e367[0].xyz, _e367[1].xyz, _e367[2].xyz)) * -(_e378)) + _e381);
            let _e385 = wp_1;
            let _e387 = wp_1;
            let _e389 = bendAt(_e387.x);
            wp_1.z = (_e385.z + _e389);
            let _e391 = wp_1;
            let _e392 = lampTo(_e391);
            lp = _e392;
            let _e394 = diffuseColor_2;
            let _e401 = uShadeP;
            let _e406 = normal_4;
            let _e407 = viewMatrix;
            let _e417 = lp;
            let _e428 = lp;
            lampL = ((((_e394.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e401.w) * (0.35f + (0.65f * max(dot(_e406, normalize((mat3x3<f32>(_e407[0].xyz, _e407[1].xyz, _e407[2].xyz) * -(_e417.xyz)))), 0f)))) * _e428.w);
            let _e432 = reflectedLight_2;
            let _e434 = lampL;
            reflectedLight_2.directDiffuse = (_e432.directDiffuse + _e434);
        }
    }
    let _e436 = irradiance_5;
    let _e437 = geometryPosition_4;
    let _e438 = geometryNormal_4;
    let _e439 = geometryViewDir_4;
    let _e440 = geometryClearcoatNormal_4;
    let _e441 = material_4;
    RE_IndirectDiffuse_Toon(_e436, _e437, _e438, _e439, _e440, _e441, (&reflectedLight_2));
    let _e444 = reflectedLight_2;
    let _e446 = reflectedLight_2;
    let _e449 = totalEmissiveRadiance;
    outgoingLight = ((_e444.directDiffuse + _e446.indirectDiffuse) + _e449);
    {
        let _e452 = normal_4;
        cn = _e452;
        let _e454 = vViewPosition_1;
        cv = normalize(_e454);
        let _e459 = directionalLights[0];
        sd = _e459.direction;
        let _e462 = sd;
        let _e466 = uLaneV;
        let _e472 = uLaneV;
        cl = normalize((_e462 + vec3<f32>(0f, (0.12f + (0.1f * _e466.x)), (0.85f - (0.5f * _e472.x)))));
        let _e480 = diffuseColor_2;
        b = _e480.xyz;
        let _e483 = cGl;
        if (_e483 > 0.9f) {
            let _e486 = sd;
            cl = normalize((_e486 + vec3<f32>(0f, 0.1f, 0.42f)));
        }
        let _e493 = cn;
        let _e494 = cl;
        nl = dot(_e493, _e494);
        let _e498 = directLight_2;
        let _e503 = directionalLights[0];
        let _e506 = openL;
        let _e518 = cn;
        let _e519 = sd;
        let _e525 = openL;
        vis = min(mix(1f, clamp((_e498.color.y / max((_e503.color.y * max(_e506, 0.05f)), 0.0001f)), 0f, 1f), smoothstep(0.02f, 0.3f, dot(_e518, _e519))), mix(0.1f, 1f, _e525));
        let _e530 = cGl;
        shiny = step(0.9f, _e530);
        let _e537 = cAo;
        let _e544 = shiny;
        edge = mix((0.2f + ((1f - smoothstep(0.35f, 0.95f, _e537)) * 0.4f)), 0.5f, _e544);
        let _e549 = shiny;
        sf_1 = mix(0.085f, 0.05f, _e549);
        let _e554 = cGl;
        let _e556 = cGl;
        skin = (step(-0.75f, _e554) * step(_e556, -0.25f));
        let _e563 = cGl;
        let _e565 = cGl;
        hair = (step(0.15f, _e563) * step(_e565, 0.22f));
        let _e570 = edge;
        let _e571 = sf_1;
        let _e573 = edge;
        let _e574 = sf_1;
        let _e576 = nl;
        let _e580 = vis;
        k_1 = (smoothstep((_e570 - _e571), (_e573 + _e574), _e576) * smoothstep(0.2f, 0.75f, _e580));
        let _e585 = cGl;
        let _e587 = cGl;
        wood = (step(0.25f, _e585) * step(_e587, 0.35f));
        let _e594 = b;
        let _e596 = b;
        let _e599 = b;
        let _e601 = b;
        warm = smoothstep(0.05f, 0.6f, ((_e594.x - _e596.z) / max(max(_e599.x, _e601.z), 0.001f)));
        let _e609 = cn;
        up = ((_e609.y * 0.5f) + 0.5f);
        let _e616 = b;
        let _e618 = b;
        let _e620 = b;
        top = max(_e616.x, max(_e618.y, _e620.z));
        let _e627 = b;
        let _e629 = b;
        let _e631 = b;
        let _e635 = top;
        let _e642 = top;
        pale = (smoothstep(0.5f, 0.78f, (min(_e627.x, min(_e629.y, _e631.z)) / max(_e635, 0.001f))) * smoothstep(0.25f, 0.6f, _e642));
        let _e646 = b;
        let _e655 = warm;
        let _e662 = pale;
        let _e669 = uShd;
        let _e673 = pale;
        let _e676 = up;
        let _e681 = pale;
        let _e686 = cAo;
        let _e696 = hair;
        let _e697 = uLaneV;
        sh = ((((((_e646 * mix(mix(vec3<f32>(0.35f, 0.385f, 0.45f), vec3<f32>(0.6f, 0.44f, 0.37f), vec3(_e655)), vec3<f32>(0.64f, 0.6f, 0.66f), vec3(_e662))) + vec3(0.0025f)) * _e669) * mix(mix(0.8f, 0.92f, _e673), 1.14f, _e676)) * mix(mix(0.5f, 0.66f, _e681), 1f, smoothstep(0.1f, 0.85f, _e686))) * mix(vec3(1f), vec3<f32>(0.62f, 0.6f, 0.72f), vec3((_e696 * _e697.x))));
        let _e704 = b;
        let _e705 = uLit;
        let _e709 = nl;
        let _e721 = cAo;
        li = (((_e704 * _e705) * (0.94f + (0.1f * _e709))) * mix(vec3<f32>(0.5f, 0.48f, 0.52f), vec3(1f), vec3(smoothstep(0.12f, 0.62f, _e721))));
        let _e727 = k_1;
        let _e728 = wood;
        let _e731 = cFace;
        let _e732 = skin;
        k_1 = max(_e727, max((_e728 * 0.72f), (max(_e731, _e732) * 0.6f)));
        let _e738 = sh;
        let _e739 = li;
        let _e740 = k_1;
        c = mix(_e738, _e739, vec3(_e740));
        let _e745 = cv;
        let _e746 = cn;
        fr = (1f - abs(dot(_e745, _e746)));
        let _e753 = uLaneV;
        let _e759 = uLaneV;
        let _e763 = fr;
        let _e768 = cn;
        let _e769 = sd;
        let _e775 = vis;
        let _e778 = uLaneV;
        let _e784 = cAo;
        let _e787 = uLaneV;
        rm = (((smoothstep((0.56f - (0.05f * _e753.x)), (0.74f - (0.07f * _e759.x)), _e763) * smoothstep(-0.05f, 0.3f, dot(_e768, _e769))) * mix(smoothstep(0.2f, 0.7f, _e775), 1f, _e778.x)) * mix(smoothstep(0.4f, 0.8f, _e784), 1f, (_e787.x * 0.7f)));
        let _e794 = c;
        let _e795 = b;
        let _e798 = uLit;
        let _e800 = uRimC;
        let _e803 = uLaneV;
        let _e808 = hair;
        let _e814 = rm;
        let _e815 = uRim;
        let _e819 = uLaneV;
        c = mix(_e794, (((_e795 * 1.3f) * _e798) + ((_e800 * mix(0.2f, 0.34f, _e803.x)) * (1f - (_e808 * 0.7f)))), vec3(((_e814 * _e815) * (1f - (0.45f * _e819.x)))));
        let _e826 = cGl;
        if (_e826 > 0.05f) {
            {
                let _e829 = cn;
                let _e830 = cl;
                let _e831 = cv;
                sp = dot(_e829, normalize((_e830 + _e831)));
                let _e836 = c;
                let _e837 = b;
                let _e838 = b;
                let _e840 = b;
                let _e842 = b;
                let _e844 = b;
                let _e856 = sp;
                let _e859 = shiny;
                let _e861 = uRimC;
                let _e862 = b;
                let _e871 = sp;
                let _e876 = shiny;
                let _e880 = cGl;
                let _e886 = vis;
                c = (_e836 + ((((((((_e837 * _e838) / vec3(max(max(_e840.x, max(_e842.y, _e844.z)), 0.001f))) * 0.34f) * smoothstep(0.62f, 0.97f, _e856)) * _e859) + (((_e861 * ((_e862 * 0.5f) + vec3(0.16f))) * smoothstep(0.972f, 0.999f, _e871)) * mix(0.3f, 0.5f, _e876))) * min(_e880, 1f)) * smoothstep(0.15f, 0.6f, _e886)));
            }
        }
        let _e890 = c;
        let _e891 = lampL;
        outgoingLight = (_e890 + _e891);
    }
    diffuseColor_2.w = 1f;
    let _e895 = outgoingLight;
    let _e896 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e895.x, _e895.y, _e895.z, _e896.w);
    let _e902 = pc_fragColor;
    let _e903 = linearToOutputTexel(_e902);
    pc_fragColor = _e903;
    let _e904 = fogNear;
    let _e905 = fogFar;
    let _e906 = vFogDepth_1;
    fogFactor = smoothstep(_e904, _e905, _e906);
    let _e909 = pc_fragColor;
    let _e911 = pc_fragColor;
    let _e913 = fogColor;
    let _e914 = fogFactor;
    let _e916 = mix(_e911.xyz, _e913, vec3(_e914));
    pc_fragColor.x = _e916.x;
    pc_fragColor.y = _e916.y;
    pc_fragColor.z = _e916.z;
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
    let _e90 = global.u[204];
    directionalLightShadows[0i].shadowIntensity = _e90.x;
    let _e97 = global.u[204];
    directionalLightShadows[0i].shadowBias = _e97.y;
    let _e104 = global.u[204];
    directionalLightShadows[0i].shadowNormalBias = _e104.z;
    let _e111 = global.u[204];
    directionalLightShadows[0i].shadowRadius = _e111.w;
    let _e118 = global.u[205];
    directionalLightShadows[0i].shadowMapSize = _e118.xy;
    let _e122 = global.u[206];
    cameraPosition = _e122.xyz;
    let _e126 = global.u[206];
    isOrthographic = bitcast<i32>(_e126.w);
    let _e131 = global.u[207];
    uLit = _e131.xyz;
    let _e135 = global.u[208];
    uShd = _e135.xyz;
    let _e139 = global.u[209];
    uRimC = _e139.xyz;
    let _e143 = global.u[209];
    uRim = _e143.w;
    let _e147 = global.u[210];
    diffuse = _e147.xyz;
    let _e151 = global.u[211];
    emissive = _e151.xyz;
    let _e155 = global.u[211];
    opacity = _e155.w;
    let _e159 = global.u[212];
    fogColor = _e159.xyz;
    let _e163 = global.u[212];
    fogNear = _e163.w;
    let _e167 = global.u[213];
    fogFar = _e167.x;
    let _e171 = global.u[214];
    uShadeP = _e171.xyzw;
    let _e175 = global.u[215];
    uLaneV = _e175.xy;
    let _e179 = global.u[215];
    receiveShadow = bitcast<i32>(_e179.z);
    let _e184 = global.u[216];
    ambientLightColor_2 = _e184.xyz;
    let _e191 = global.u[217];
    directionalLights[0i].direction = _e191.xyz;
    let _e198 = global.u[218];
    directionalLights[0i].color = _e198.xyz;
    let _e205 = global.u[219];
    hemisphereLights[0i].direction = _e205.xyz;
    let _e212 = global.u[220];
    hemisphereLights[0i].skyColor = _e212.xyz;
    let _e219 = global.u[221];
    hemisphereLights[0i].groundColor = _e219.xyz;
    main_1();
    let _e223 = gl_FragCoord_1;
    pc_fragColor.w = _e223.w;
    return;
}

@fragment
fn main(@location(0) vA: vec3<f32>, @location(1) vB: vec3<f32>, @location(2) vX: vec4<f32>, @location(4) vFogDepth: f32, @location(5) vNormal: vec3<f32>, @location(3) vViewPosition: vec3<f32>, @location(6) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vA_1 = vA;
    vB_1 = vB;
    vX_1 = vX;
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
