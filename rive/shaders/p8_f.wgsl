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
    let _e36 = x_1;
    let _e38 = x_1;
    let _e40 = x_1;
    let _e41 = x_1;
    return (sign(_e36) * log((abs(_e38) + sqrt(((_e40 * _e41) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e36 = p_1;
    let _e39 = p_1;
    return vec2<f32>(_e36.x, (1f - _e39.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e37 = x_3;
    (*i) = trunc(_e37);
    let _e39 = x_3;
    let _e40 = (*i);
    return (_e39 - _e40);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e44 = value_1;
    return _e44;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e44 = value_3;
    let _e62 = (_e44.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e63 = value_3;
    let _e69 = LinearTransferOETF(vec4<f32>(_e62.x, _e62.y, _e62.z, _e63.w));
    return _e69;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e45 = diffuseColor_1;
    return (0.31830987f * _e45);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e44 = x_5;
    let _e45 = uBend;
    u = ((_e44 - _e45.x) - 4f);
    let _e51 = uBend;
    let _e55 = u;
    let _e56 = u;
    let _e57 = u;
    return ((_e51.y * 0.0535f) * (_e55 + sqrt(((_e56 * _e57) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e47 = v_1;
    return dot(_e47, UnpackFactors4_);
}

fn getGradientIrradiance(normal: vec3<f32>, lightDirection: vec3<f32>) -> vec3<f32> {
    var normal_1: vec3<f32>;
    var lightDirection_1: vec3<f32>;
    var dotNL: f32;
    var coord: vec2<f32>;

    normal_1 = normal;
    lightDirection_1 = lightDirection;
    let _e49 = normal_1;
    let _e50 = lightDirection_1;
    dotNL = dot(_e49, _e50);
    let _e53 = dotNL;
    coord = vec2<f32>(((_e53 * 0.5f) + 0.5f), 0f);
    let _e61 = coord;
    let _e62 = textureSample(T_gradientMap, S_gradientMap, _e61);
    return vec3(_e62.x);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e52 = p_3;
    let _e57 = ((_e52.x - 3.4f) + 25.6f);
    e = ((_e57 - (floor((_e57 / 51.2f)) * 51.2f)) - 25.6f);
    let _e65 = e;
    let _e67 = d;
    if (abs(_e65) < abs(_e67)) {
        {
            let _e70 = e;
            d = _e70;
            k = 0.86f;
        }
    }
    let _e72 = p_3;
    let _e77 = ((_e72.x - 16.5f) + 25.6f);
    e = ((_e77 - (floor((_e77 / 51.2f)) * 51.2f)) - 25.6f);
    let _e85 = e;
    let _e87 = d;
    if (abs(_e85) < abs(_e87)) {
        {
            let _e90 = e;
            d = _e90;
            k = 1f;
        }
    }
    let _e92 = p_3;
    let _e97 = ((_e92.x - 24.55f) + 25.6f);
    e = ((_e97 - (floor((_e97 / 51.2f)) * 51.2f)) - 25.6f);
    let _e105 = e;
    let _e107 = d;
    if (abs(_e105) < abs(_e107)) {
        {
            let _e110 = e;
            d = _e110;
            k = 0.72f;
        }
    }
    let _e112 = p_3;
    let _e117 = ((_e112.x - 33.95f) + 25.6f);
    e = ((_e117 - (floor((_e117 / 51.2f)) * 51.2f)) - 25.6f);
    let _e125 = e;
    let _e127 = d;
    if (abs(_e125) < abs(_e127)) {
        {
            let _e130 = e;
            d = _e130;
            k = 0.57f;
        }
    }
    let _e132 = p_3;
    let _e137 = ((_e132.x - 46f) + 25.6f);
    e = ((_e137 - (floor((_e137 / 51.2f)) * 51.2f)) - 25.6f);
    let _e145 = e;
    let _e147 = d;
    if (abs(_e145) < abs(_e147)) {
        {
            let _e150 = e;
            d = _e150;
            k = 0.8f;
        }
    }
    let _e152 = d;
    let _e153 = p_3;
    let _e156 = k;
    let _e159 = p_3;
    l = vec3<f32>(_e152, (_e153.y - (3.76f * _e156)), (_e159.z - 1.68f));
    let _e165 = l;
    let _e168 = l;
    let _e169 = l;
    return vec4<f32>(_e165.x, _e165.y, _e165.z, (3.2f / (1.5f + dot(_e168, _e169))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e47 = v_3;
    let _e52 = asinh_(((_e47 - 3f) / 12f));
    return ((_e52 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e47 = v_5;
    let _e52 = asinh_(((_e47 - 0f) / 8f));
    return ((_e52 - -2.74498f) / 5.48995f);
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e47 = ambientLightColor_1;
    irradiance = _e47;
    let _e49 = irradiance;
    return _e49;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e49 = directionalLight_1;
    (*light).color = _e49.color;
    let _e52 = directionalLight_1;
    (*light).direction = _e52.direction;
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
    let _e49 = normal_3;
    let _e50 = hemiLight_1;
    dotNL_1 = dot(_e49, _e50.direction);
    let _e55 = dotNL_1;
    hemiDiffuseWeight = ((0.5f * _e55) + 0.5f);
    let _e60 = hemiLight_1;
    let _e62 = hemiLight_1;
    let _e64 = hemiDiffuseWeight;
    irradiance_1 = mix(_e60.groundColor, _e62.skyColor, vec3(_e64));
    let _e68 = irradiance_1;
    return _e68;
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
    let _e58 = geometryNormal_1;
    let _e59 = directLight_1;
    let _e61 = getGradientIrradiance(_e58, _e59.direction);
    let _e62 = directLight_1;
    irradiance_2 = (_e61 * _e62.color);
    let _e67 = (*reflectedLight);
    let _e69 = irradiance_2;
    let _e70 = material_1;
    let _e72 = BRDF_Lambert(_e70.diffuseColor);
    (*reflectedLight).directDiffuse = (_e67.directDiffuse + (_e69 * _e72));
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
    let _e59 = (*reflectedLight_1);
    let _e61 = irradiance_4;
    let _e62 = material_3;
    let _e64 = BRDF_Lambert(_e62.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e59.indirectDiffuse + (_e61 * _e64));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e49 = uv_1;
    let _e50 = fl(_e49);
    let _e51 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e50, 0.0);
    let _e52 = unpackRGBAToDepth(_e51);
    depth = _e52;
    let _e54 = compare_1;
    let _e55 = depth;
    return step(_e54, _e55);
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
    let _e57 = shadowCoord_1;
    let _e59 = shadowCoord_1;
    let _e61 = shadowCoord_1;
    let _e64 = (_e59.xyz / vec3(_e61.w));
    shadowCoord_1.x = _e64.x;
    shadowCoord_1.y = _e64.y;
    shadowCoord_1.z = _e64.z;
    let _e72 = shadowCoord_1;
    let _e74 = shadowBias_1;
    shadowCoord_1.z = (_e72.z + _e74);
    let _e76 = shadowCoord_1;
    let _e80 = shadowCoord_1;
    let _e85 = shadowCoord_1;
    let _e90 = shadowCoord_1;
    inFrustum = ((((_e76.x >= 0f) && (_e80.x <= 1f)) && (_e85.y >= 0f)) && (_e90.y <= 1f));
    let _e96 = inFrustum;
    let _e97 = shadowCoord_1;
    frustumTest = (_e96 && (_e97.z <= 1f));
    let _e103 = frustumTest;
    if _e103 {
        {
            let _e105 = shadowMapSize_1;
            ts = (vec2(1f) / _e105);
            let _e109 = shadowCoord_1;
            let _e111 = shadowMapSize_1;
            su = ((_e109.xy * _e111) - vec2(0.5f));
            let _e117 = su;
            sf = fract(_e117);
            let _e120 = su;
            let _e125 = ts;
            su = ((floor(_e120) + vec2(0.5f)) * _e125);
            shadow = 0f;
            loop {
                let _e131 = y;
                if !((_e131 < 3i)) {
                    break;
                }
                x_6 = -1i;
                loop {
                    let _e141 = x_6;
                    if !((_e141 < 3i)) {
                        break;
                    }
                    let _e148 = shadow;
                    let _e149 = su;
                    let _e150 = x_6;
                    let _e152 = y;
                    let _e155 = ts;
                    let _e158 = shadowCoord_1;
                    let _e160 = texture2DCompare((_e149 + (vec2<f32>(f32(_e150), f32(_e152)) * _e155)), _e158.z);
                    let _e161 = x_6;
                    if (_e161 < 0i) {
                        let _e165 = sf;
                        local_1 = (1f - _e165.x);
                    } else {
                        let _e168 = x_6;
                        if (_e168 > 1i) {
                            let _e171 = sf;
                            local = _e171.x;
                        } else {
                            local = 1f;
                        }
                        let _e175 = local;
                        local_1 = _e175;
                    }
                    let _e177 = local_1;
                    let _e179 = y;
                    if (_e179 < 0i) {
                        let _e183 = sf;
                        local_3 = (1f - _e183.y);
                    } else {
                        let _e186 = y;
                        if (_e186 > 1i) {
                            let _e189 = sf;
                            local_2 = _e189.y;
                        } else {
                            local_2 = 1f;
                        }
                        let _e193 = local_2;
                        local_3 = _e193;
                    }
                    let _e195 = local_3;
                    shadow = (_e148 + ((_e160 * _e177) * _e195));
                    continuing {
                        let _e145 = x_6;
                        x_6 = (_e145 + 1i);
                    }
                }
                continuing {
                    let _e135 = y;
                    y = (_e135 + 1i);
                }
            }
            let _e198 = shadow;
            shadow = (_e198 / 9f);
        }
    }
    let _e202 = shadow;
    let _e203 = shadowIntensity_1;
    return mix(1f, _e202, _e203);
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

    let _e45 = diffuse;
    let _e46 = opacity;
    diffuseColor_2 = vec4<f32>(_e45.x, _e45.y, _e45.z, _e46);
    let _e62 = emissive;
    totalEmissiveRadiance = _e62;
    let _e64 = vX_1;
    cAo = _e64.x;
    let _e67 = vX_1;
    cGl = _e67.z;
    {
        let _e72 = vX_1;
        let _e74 = fwidth(_e72.y);
        fw = ((_e74 * 0.7f) + 0.00001f);
        let _e80 = diffuseColor_2;
        let _e82 = vA_1;
        let _e83 = vB_1;
        let _e84 = vX_1;
        if (_e84.w > 0f) {
            let _e88 = vX_1;
            let _e90 = fw;
            let _e92 = vX_1;
            let _e94 = fw;
            let _e96 = vX_1;
            local_4 = smoothstep((_e88.w + _e90), (_e92.w - _e94), abs(_e96.y));
        } else {
            let _e100 = fw;
            let _e102 = fw;
            let _e103 = vX_1;
            local_4 = smoothstep(-(_e100), _e102, _e103.y);
        }
        let _e107 = local_4;
        let _e109 = mix(_e82, _e83, vec3(_e107));
        diffuseColor_2.x = _e109.x;
        diffuseColor_2.y = _e109.y;
        diffuseColor_2.z = _e109.z;
    }
    let _e117 = gl_FrontFacing_1;
    if _e117 {
        local_5 = 1f;
    } else {
        local_5 = -1f;
    }
    let _e122 = local_5;
    faceDirection = _e122;
    let _e124 = vNormal_1;
    normal_4 = normalize(_e124);
    let _e127 = normal_4;
    nonPerturbedNormal = _e127;
    let _e131 = diffuseColor_2;
    material_4.diffuseColor = _e131.xyz;
    let _e135 = vViewPosition_1;
    geometryPosition_4 = -(_e135);
    let _e138 = normal_4;
    geometryNormal_4 = _e138;
    let _e140 = isOrthographic;
    if (_e140 != 0i) {
        local_6 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e150 = vViewPosition_1;
        local_6 = normalize(_e150);
    }
    let _e153 = local_6;
    geometryViewDir_4 = _e153;
    let _e163 = directionalLights[0];
    directionalLight_2 = _e163;
    let _e164 = directionalLight_2;
    getDirectionalLightInfo(_e164, (&directLight_2));
    {
        let _e167 = viewMatrix;
        let _e178 = vViewPosition_1;
        let _e181 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e167[0].xyz, _e167[1].xyz, _e167[2].xyz)) * -(_e178)) + _e181);
        let _e185 = wp;
        let _e187 = wp;
        let _e189 = bendAt(_e187.x);
        wp.z = (_e185.z + _e189);
        let _e191 = wp;
        let _e193 = uLaneV;
        if (_e193.x > 0.5f) {
            local_7 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e207 = uLaneV;
            local_7 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e207.y)));
        }
        let _e213 = local_7;
        let _e214 = wp;
        sq = (_e191.xz + (_e213 * _e214.y));
        let _e220 = uLaneV;
        if (_e220.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e225 = sq;
                let _e228 = uLaneV;
                s2_ = (_e225 * (1f - (2f * _e228.y)));
                let _e234 = s2_;
                let _e236 = mapX(_e234.x);
                let _e238 = s2_;
                let _e240 = mapZ(_e238.y);
                let _e244 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e236, (1f - _e240)), 5f);
                tt = _e244.xy;
                let _e251 = tt;
                let _e253 = tt;
                let _e255 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e251.x, _e253.y, _e255.y))));
            }
        }
        let _e261 = open;
        openL = _e261;
        let _e262 = wp;
        let _e266 = uLaneV;
        out = (length(_e262.xz) * (1f - _e266.x));
        let _e272 = directLight_2;
        let _e275 = open;
        let _e277 = uLaneV;
        let _e280 = uShadeP;
        let _e287 = out;
        let _e295 = uShadeP;
        let _e299 = out;
        directLight_2.color = (_e272.color * (mix(1f, _e275, (((1f - _e277.x) * _e280.z) * (1f - (0.55f * smoothstep(56f, 72f, _e287))))) * mix(1f, 0.16f, (_e295.w * smoothstep(57f, 74f, _e299)))));
    }
    let _e307 = directionalLightShadows[0];
    directionalLightShadow = _e307;
    let _e309 = directLight_2;
    let _e313 = directLight_2;
    let _e315 = receiveShadow;
    if (_e313.visible && (_e315 != 0i)) {
        let _e319 = directionalLightShadow;
        let _e321 = directionalLightShadow;
        let _e323 = directionalLightShadow;
        let _e325 = directionalLightShadow;
        let _e327 = vDirectionalShadowCoord0_1;
        let _e328 = getShadow(_e319.shadowMapSize, _e321.shadowIntensity, _e323.shadowBias, _e325.shadowRadius, _e327);
        local_8 = _e328;
    } else {
        local_8 = 1f;
    }
    let _e331 = local_8;
    directLight_2.color = (_e309.color * smoothstep(0.3f, 0.7f, _e331));
    let _e334 = directLight_2;
    let _e335 = geometryPosition_4;
    let _e336 = geometryNormal_4;
    let _e337 = geometryViewDir_4;
    let _e338 = geometryClearcoatNormal_4;
    let _e339 = material_4;
    RE_Direct_Toon(_e334, _e335, _e336, _e337, _e338, _e339, (&reflectedLight_2));
    let _e345 = ambientLightColor_2;
    let _e346 = getAmbientLightIrradiance(_e345);
    irradiance_5 = _e346;
    let _e348 = irradiance_5;
    let _e351 = hemisphereLights[0];
    let _e352 = geometryNormal_4;
    let _e353 = getHemisphereLightIrradiance(_e351, _e352);
    irradiance_5 = (_e348 + _e353);
    let _e358 = uLaneV;
    let _e360 = uShadeP;
    if ((_e358.x * _e360.w) > 0.01f) {
        {
            let _e365 = viewMatrix;
            let _e376 = vViewPosition_1;
            let _e379 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e365[0].xyz, _e365[1].xyz, _e365[2].xyz)) * -(_e376)) + _e379);
            let _e383 = wp_1;
            let _e385 = wp_1;
            let _e387 = bendAt(_e385.x);
            wp_1.z = (_e383.z + _e387);
            let _e389 = wp_1;
            let _e390 = lampTo(_e389);
            lp = _e390;
            let _e392 = diffuseColor_2;
            let _e399 = uShadeP;
            let _e404 = normal_4;
            let _e405 = viewMatrix;
            let _e415 = lp;
            let _e426 = lp;
            lampL = ((((_e392.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e399.w) * (0.35f + (0.65f * max(dot(_e404, normalize((mat3x3<f32>(_e405[0].xyz, _e405[1].xyz, _e405[2].xyz) * -(_e415.xyz)))), 0f)))) * _e426.w);
            let _e430 = reflectedLight_2;
            let _e432 = lampL;
            reflectedLight_2.directDiffuse = (_e430.directDiffuse + _e432);
        }
    }
    let _e434 = irradiance_5;
    let _e435 = geometryPosition_4;
    let _e436 = geometryNormal_4;
    let _e437 = geometryViewDir_4;
    let _e438 = geometryClearcoatNormal_4;
    let _e439 = material_4;
    RE_IndirectDiffuse_Toon(_e434, _e435, _e436, _e437, _e438, _e439, (&reflectedLight_2));
    let _e442 = reflectedLight_2;
    let _e444 = reflectedLight_2;
    let _e447 = totalEmissiveRadiance;
    outgoingLight = ((_e442.directDiffuse + _e444.indirectDiffuse) + _e447);
    {
        let _e450 = normal_4;
        cn = _e450;
        let _e452 = vViewPosition_1;
        cv = normalize(_e452);
        let _e457 = directionalLights[0];
        sd = _e457.direction;
        let _e460 = sd;
        let _e465 = uLaneV;
        cl = normalize((_e460 + vec3<f32>(0f, 0.12f, (0.85f - (0.36f * _e465.x)))));
        let _e473 = diffuseColor_2;
        b = _e473.xyz;
        let _e476 = cGl;
        if (_e476 > 0.9f) {
            let _e479 = sd;
            cl = normalize((_e479 + vec3<f32>(0f, 0.1f, 0.42f)));
        }
        let _e486 = cn;
        let _e487 = cl;
        nl = dot(_e486, _e487);
        let _e491 = directLight_2;
        let _e496 = directionalLights[0];
        let _e499 = openL;
        let _e511 = cn;
        let _e512 = sd;
        let _e518 = openL;
        vis = min(mix(1f, clamp((_e491.color.y / max((_e496.color.y * max(_e499, 0.05f)), 0.0001f)), 0f, 1f), smoothstep(0.02f, 0.3f, dot(_e511, _e512))), mix(0.1f, 1f, _e518));
        let _e523 = cGl;
        shiny = step(0.9f, _e523);
        let _e530 = cAo;
        let _e537 = shiny;
        edge = mix((0.2f + ((1f - smoothstep(0.35f, 0.95f, _e530)) * 0.4f)), 0.5f, _e537);
        let _e542 = shiny;
        sf_1 = mix(0.085f, 0.05f, _e542);
        let _e547 = cGl;
        let _e549 = cGl;
        skin = (step(-0.75f, _e547) * step(_e549, -0.25f));
        let _e556 = cGl;
        let _e558 = cGl;
        hair = (step(0.15f, _e556) * step(_e558, 0.22f));
        let _e563 = edge;
        let _e564 = sf_1;
        let _e566 = edge;
        let _e567 = sf_1;
        let _e569 = nl;
        let _e573 = vis;
        k_1 = (smoothstep((_e563 - _e564), (_e566 + _e567), _e569) * smoothstep(0.2f, 0.75f, _e573));
        let _e578 = cGl;
        let _e580 = cGl;
        wood = (step(0.25f, _e578) * step(_e580, 0.35f));
        let _e587 = b;
        let _e589 = b;
        let _e592 = b;
        let _e594 = b;
        warm = smoothstep(0.05f, 0.6f, ((_e587.x - _e589.z) / max(max(_e592.x, _e594.z), 0.001f)));
        let _e602 = cn;
        up = ((_e602.y * 0.5f) + 0.5f);
        let _e609 = b;
        let _e611 = b;
        let _e613 = b;
        top = max(_e609.x, max(_e611.y, _e613.z));
        let _e620 = b;
        let _e622 = b;
        let _e624 = b;
        let _e628 = top;
        let _e635 = top;
        pale = (smoothstep(0.5f, 0.78f, (min(_e620.x, min(_e622.y, _e624.z)) / max(_e628, 0.001f))) * smoothstep(0.25f, 0.6f, _e635));
        let _e639 = b;
        let _e648 = warm;
        let _e655 = pale;
        let _e662 = uShd;
        let _e666 = pale;
        let _e669 = up;
        let _e674 = pale;
        let _e679 = cAo;
        let _e689 = hair;
        let _e690 = uLaneV;
        sh = ((((((_e639 * mix(mix(vec3<f32>(0.35f, 0.385f, 0.45f), vec3<f32>(0.6f, 0.44f, 0.37f), vec3(_e648)), vec3<f32>(0.6f, 0.56f, 0.7f), vec3(_e655))) + vec3(0.0025f)) * _e662) * mix(mix(0.8f, 0.92f, _e666), 1.14f, _e669)) * mix(mix(0.5f, 0.66f, _e674), 1f, smoothstep(0.1f, 0.85f, _e679))) * mix(vec3(1f), vec3<f32>(0.62f, 0.6f, 0.72f), vec3((_e689 * _e690.x))));
        let _e697 = b;
        let _e698 = uLit;
        let _e702 = nl;
        let _e714 = cAo;
        li = (((_e697 * _e698) * (0.94f + (0.1f * _e702))) * mix(vec3<f32>(0.5f, 0.48f, 0.52f), vec3(1f), vec3(smoothstep(0.12f, 0.62f, _e714))));
        let _e720 = k_1;
        let _e721 = wood;
        let _e724 = cFace;
        let _e725 = skin;
        k_1 = max(_e720, max((_e721 * 0.72f), (max(_e724, _e725) * 0.6f)));
        let _e731 = sh;
        let _e732 = li;
        let _e733 = k_1;
        c = mix(_e731, _e732, vec3(_e733));
        let _e738 = cv;
        let _e739 = cn;
        fr = (1f - abs(dot(_e738, _e739)));
        let _e746 = uLaneV;
        let _e752 = uLaneV;
        let _e756 = fr;
        let _e761 = cn;
        let _e762 = sd;
        let _e768 = vis;
        let _e771 = uLaneV;
        let _e777 = cAo;
        let _e780 = uLaneV;
        rm = (((smoothstep((0.56f - (0.05f * _e746.x)), (0.74f - (0.07f * _e752.x)), _e756) * smoothstep(-0.05f, 0.3f, dot(_e761, _e762))) * mix(smoothstep(0.2f, 0.7f, _e768), 1f, _e771.x)) * mix(smoothstep(0.4f, 0.8f, _e777), 1f, (_e780.x * 0.7f)));
        let _e787 = c;
        let _e788 = b;
        let _e791 = uLit;
        let _e793 = uRimC;
        let _e796 = uLaneV;
        let _e801 = rm;
        let _e802 = uRim;
        c = mix(_e787, (((_e788 * 1.3f) * _e791) + (_e793 * mix(0.2f, 0.7f, _e796.x))), vec3((_e801 * _e802)));
        let _e806 = cGl;
        if (_e806 > 0.05f) {
            {
                let _e809 = cn;
                let _e810 = cl;
                let _e811 = cv;
                sp = dot(_e809, normalize((_e810 + _e811)));
                let _e816 = c;
                let _e817 = b;
                let _e818 = b;
                let _e820 = b;
                let _e822 = b;
                let _e824 = b;
                let _e836 = sp;
                let _e839 = shiny;
                let _e841 = uRimC;
                let _e842 = b;
                let _e851 = sp;
                let _e856 = shiny;
                let _e860 = cGl;
                let _e866 = vis;
                c = (_e816 + ((((((((_e817 * _e818) / vec3(max(max(_e820.x, max(_e822.y, _e824.z)), 0.001f))) * 0.34f) * smoothstep(0.62f, 0.97f, _e836)) * _e839) + (((_e841 * ((_e842 * 0.5f) + vec3(0.16f))) * smoothstep(0.972f, 0.999f, _e851)) * mix(0.3f, 0.5f, _e856))) * min(_e860, 1f)) * smoothstep(0.15f, 0.6f, _e866)));
            }
        }
        let _e870 = c;
        let _e871 = lampL;
        outgoingLight = (_e870 + _e871);
    }
    diffuseColor_2.w = 1f;
    let _e875 = outgoingLight;
    let _e876 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e875.x, _e875.y, _e875.z, _e876.w);
    let _e882 = pc_fragColor;
    let _e883 = linearToOutputTexel(_e882);
    pc_fragColor = _e883;
    let _e884 = fogNear;
    let _e885 = fogFar;
    let _e886 = vFogDepth_1;
    fogFactor = smoothstep(_e884, _e885, _e886);
    let _e889 = pc_fragColor;
    let _e891 = pc_fragColor;
    let _e893 = fogColor;
    let _e894 = fogFactor;
    let _e896 = mix(_e891.xyz, _e893, vec3(_e894));
    pc_fragColor.x = _e896.x;
    pc_fragColor.y = _e896.y;
    pc_fragColor.z = _e896.z;
    return;
}

fn main_2() {
    let _e48 = global.u[12];
    let _e51 = global.u[13];
    let _e54 = global.u[14];
    let _e57 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w), vec4<f32>(_e51.x, _e51.y, _e51.z, _e51.w), vec4<f32>(_e54.x, _e54.y, _e54.z, _e54.w), vec4<f32>(_e57.x, _e57.y, _e57.z, _e57.w));
    let _e81 = global.u[19];
    uBend = _e81.xy;
    let _e88 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e88.x;
    let _e95 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e95.y;
    let _e102 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e102.z;
    let _e109 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e109.w;
    let _e116 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e116.xy;
    let _e120 = global.u[26];
    cameraPosition = _e120.xyz;
    let _e124 = global.u[26];
    isOrthographic = bitcast<i32>(_e124.w);
    let _e129 = global.u[27];
    uLit = _e129.xyz;
    let _e133 = global.u[28];
    uShd = _e133.xyz;
    let _e137 = global.u[29];
    uRimC = _e137.xyz;
    let _e141 = global.u[29];
    uRim = _e141.w;
    let _e145 = global.u[30];
    diffuse = _e145.xyz;
    let _e149 = global.u[31];
    emissive = _e149.xyz;
    let _e153 = global.u[31];
    opacity = _e153.w;
    let _e157 = global.u[32];
    fogColor = _e157.xyz;
    let _e161 = global.u[32];
    fogNear = _e161.w;
    let _e165 = global.u[33];
    fogFar = _e165.x;
    let _e169 = global.u[34];
    uShadeP = _e169.xyzw;
    let _e173 = global.u[35];
    uLaneV = _e173.xy;
    let _e177 = global.u[35];
    receiveShadow = bitcast<i32>(_e177.z);
    let _e182 = global.u[36];
    ambientLightColor_2 = _e182.xyz;
    let _e189 = global.u[37];
    directionalLights[0i].direction = _e189.xyz;
    let _e196 = global.u[38];
    directionalLights[0i].color = _e196.xyz;
    let _e203 = global.u[39];
    hemisphereLights[0i].direction = _e203.xyz;
    let _e210 = global.u[40];
    hemisphereLights[0i].skyColor = _e210.xyz;
    let _e217 = global.u[41];
    hemisphereLights[0i].groundColor = _e217.xyz;
    main_1();
    let _e221 = gl_FragCoord_1;
    pc_fragColor.w = _e221.w;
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
    let _e107 = pc_fragColor;
    return FragmentOutput(_e107);
}
