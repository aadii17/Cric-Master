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
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(5)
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
    let _e33 = x_1;
    let _e35 = x_1;
    let _e37 = x_1;
    let _e38 = x_1;
    return (sign(_e33) * log((abs(_e35) + sqrt(((_e37 * _e38) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e33 = p_1;
    let _e36 = p_1;
    return vec2<f32>(_e33.x, (1f - _e36.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e34 = x_3;
    (*i) = trunc(_e34);
    let _e36 = x_3;
    let _e37 = (*i);
    return (_e36 - _e37);
}

fn S2L(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e33 = c_1;
    let _e38 = c_1;
    let _e51 = c_1;
    let _e54 = mix((_e33.xyz / vec3(12.92f)), pow(((_e38.xyz + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f)), step(vec3(0.04045f), _e51.xyz));
    let _e55 = c_1;
    return vec4<f32>(_e54.x, _e54.y, _e54.z, _e55.w);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e39 = value_1;
    return _e39;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e39 = value_3;
    let _e57 = (_e39.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e58 = value_3;
    let _e64 = LinearTransferOETF(vec4<f32>(_e57.x, _e57.y, _e57.z, _e58.w));
    return _e64;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e40 = diffuseColor_1;
    return (0.31830987f * _e40);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e39 = x_5;
    let _e40 = uBend;
    u = ((_e39 - _e40.x) - 4f);
    let _e46 = uBend;
    let _e50 = u;
    let _e51 = u;
    let _e52 = u;
    return ((_e46.y * 0.0535f) * (_e50 + sqrt(((_e51 * _e52) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e42 = v_1;
    return dot(_e42, UnpackFactors4_);
}

fn getGradientIrradiance(normal: vec3<f32>, lightDirection: vec3<f32>) -> vec3<f32> {
    var normal_1: vec3<f32>;
    var lightDirection_1: vec3<f32>;
    var dotNL: f32;
    var coord: vec2<f32>;
    var fw: vec2<f32>;

    normal_1 = normal;
    lightDirection_1 = lightDirection;
    let _e44 = normal_1;
    let _e45 = lightDirection_1;
    dotNL = dot(_e44, _e45);
    let _e48 = dotNL;
    coord = vec2<f32>(((_e48 * 0.5f) + 0.5f), 0f);
    let _e56 = coord;
    let _e57 = fwidth(_e56);
    fw = (_e57 * 0.5f);
    let _e66 = fw;
    let _e70 = fw;
    let _e73 = coord;
    return mix(vec3(0.7f), vec3(1f), vec3(smoothstep((0.7f - _e66.x), (0.7f + _e70.x), _e73.x)));
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e47 = p_3;
    let _e52 = ((_e47.x - 3.4f) + 25.6f);
    e = ((_e52 - (floor((_e52 / 51.2f)) * 51.2f)) - 25.6f);
    let _e60 = e;
    let _e62 = d;
    if (abs(_e60) < abs(_e62)) {
        {
            let _e65 = e;
            d = _e65;
            k = 0.86f;
        }
    }
    let _e67 = p_3;
    let _e72 = ((_e67.x - 16.5f) + 25.6f);
    e = ((_e72 - (floor((_e72 / 51.2f)) * 51.2f)) - 25.6f);
    let _e80 = e;
    let _e82 = d;
    if (abs(_e80) < abs(_e82)) {
        {
            let _e85 = e;
            d = _e85;
            k = 1f;
        }
    }
    let _e87 = p_3;
    let _e92 = ((_e87.x - 24.55f) + 25.6f);
    e = ((_e92 - (floor((_e92 / 51.2f)) * 51.2f)) - 25.6f);
    let _e100 = e;
    let _e102 = d;
    if (abs(_e100) < abs(_e102)) {
        {
            let _e105 = e;
            d = _e105;
            k = 0.72f;
        }
    }
    let _e107 = p_3;
    let _e112 = ((_e107.x - 33.95f) + 25.6f);
    e = ((_e112 - (floor((_e112 / 51.2f)) * 51.2f)) - 25.6f);
    let _e120 = e;
    let _e122 = d;
    if (abs(_e120) < abs(_e122)) {
        {
            let _e125 = e;
            d = _e125;
            k = 0.57f;
        }
    }
    let _e127 = p_3;
    let _e132 = ((_e127.x - 46f) + 25.6f);
    e = ((_e132 - (floor((_e132 / 51.2f)) * 51.2f)) - 25.6f);
    let _e140 = e;
    let _e142 = d;
    if (abs(_e140) < abs(_e142)) {
        {
            let _e145 = e;
            d = _e145;
            k = 0.8f;
        }
    }
    let _e147 = d;
    let _e148 = p_3;
    let _e151 = k;
    let _e154 = p_3;
    l = vec3<f32>(_e147, (_e148.y - (3.76f * _e151)), (_e154.z - 1.68f));
    let _e160 = l;
    let _e163 = l;
    let _e164 = l;
    return vec4<f32>(_e160.x, _e160.y, _e160.z, (3.2f / (1.5f + dot(_e163, _e164))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e42 = v_3;
    let _e47 = asinh_(((_e42 - 3f) / 12f));
    return ((_e47 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e42 = v_5;
    let _e47 = asinh_(((_e42 - 0f) / 8f));
    return ((_e47 - -2.74498f) / 5.48995f);
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e42 = ambientLightColor_1;
    irradiance = _e42;
    let _e44 = irradiance;
    return _e44;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e44 = directionalLight_1;
    (*light).color = _e44.color;
    let _e47 = directionalLight_1;
    (*light).direction = _e47.direction;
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
    let _e44 = normal_3;
    let _e45 = hemiLight_1;
    dotNL_1 = dot(_e44, _e45.direction);
    let _e50 = dotNL_1;
    hemiDiffuseWeight = ((0.5f * _e50) + 0.5f);
    let _e55 = hemiLight_1;
    let _e57 = hemiLight_1;
    let _e59 = hemiDiffuseWeight;
    irradiance_1 = mix(_e55.groundColor, _e57.skyColor, vec3(_e59));
    let _e63 = irradiance_1;
    return _e63;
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
    let _e53 = geometryNormal_1;
    let _e54 = directLight_1;
    let _e56 = getGradientIrradiance(_e53, _e54.direction);
    let _e57 = directLight_1;
    irradiance_2 = (_e56 * _e57.color);
    let _e62 = (*reflectedLight);
    let _e64 = irradiance_2;
    let _e65 = material_1;
    let _e67 = BRDF_Lambert(_e65.diffuseColor);
    (*reflectedLight).directDiffuse = (_e62.directDiffuse + (_e64 * _e67));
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
    let _e54 = (*reflectedLight_1);
    let _e56 = irradiance_4;
    let _e57 = material_3;
    let _e59 = BRDF_Lambert(_e57.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e54.indirectDiffuse + (_e56 * _e59));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e44 = uv_1;
    let _e45 = fl(_e44);
    let _e46 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e45, 0.0);
    let _e47 = unpackRGBAToDepth(_e46);
    depth = _e47;
    let _e49 = compare_1;
    let _e50 = depth;
    return step(_e49, _e50);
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
    let _e52 = shadowCoord_1;
    let _e54 = shadowCoord_1;
    let _e56 = shadowCoord_1;
    let _e59 = (_e54.xyz / vec3(_e56.w));
    shadowCoord_1.x = _e59.x;
    shadowCoord_1.y = _e59.y;
    shadowCoord_1.z = _e59.z;
    let _e67 = shadowCoord_1;
    let _e69 = shadowBias_1;
    shadowCoord_1.z = (_e67.z + _e69);
    let _e71 = shadowCoord_1;
    let _e75 = shadowCoord_1;
    let _e80 = shadowCoord_1;
    let _e85 = shadowCoord_1;
    inFrustum = ((((_e71.x >= 0f) && (_e75.x <= 1f)) && (_e80.y >= 0f)) && (_e85.y <= 1f));
    let _e91 = inFrustum;
    let _e92 = shadowCoord_1;
    frustumTest = (_e91 && (_e92.z <= 1f));
    let _e98 = frustumTest;
    if _e98 {
        {
            let _e100 = shadowMapSize_1;
            ts = (vec2(1f) / _e100);
            let _e104 = shadowCoord_1;
            let _e106 = shadowMapSize_1;
            su = ((_e104.xy * _e106) - vec2(0.5f));
            let _e112 = su;
            sf = fract(_e112);
            let _e115 = su;
            let _e120 = ts;
            su = ((floor(_e115) + vec2(0.5f)) * _e120);
            shadow = 0f;
            loop {
                let _e126 = y;
                if !((_e126 < 3i)) {
                    break;
                }
                x_6 = -1i;
                loop {
                    let _e136 = x_6;
                    if !((_e136 < 3i)) {
                        break;
                    }
                    let _e143 = shadow;
                    let _e144 = su;
                    let _e145 = x_6;
                    let _e147 = y;
                    let _e150 = ts;
                    let _e153 = shadowCoord_1;
                    let _e155 = texture2DCompare((_e144 + (vec2<f32>(f32(_e145), f32(_e147)) * _e150)), _e153.z);
                    let _e156 = x_6;
                    if (_e156 < 0i) {
                        let _e160 = sf;
                        local_1 = (1f - _e160.x);
                    } else {
                        let _e163 = x_6;
                        if (_e163 > 1i) {
                            let _e166 = sf;
                            local = _e166.x;
                        } else {
                            local = 1f;
                        }
                        let _e170 = local;
                        local_1 = _e170;
                    }
                    let _e172 = local_1;
                    let _e174 = y;
                    if (_e174 < 0i) {
                        let _e178 = sf;
                        local_3 = (1f - _e178.y);
                    } else {
                        let _e181 = y;
                        if (_e181 > 1i) {
                            let _e184 = sf;
                            local_2 = _e184.y;
                        } else {
                            local_2 = 1f;
                        }
                        let _e188 = local_2;
                        local_3 = _e188;
                    }
                    let _e190 = local_3;
                    shadow = (_e143 + ((_e155 * _e172) * _e190));
                    continuing {
                        let _e140 = x_6;
                        x_6 = (_e140 + 1i);
                    }
                }
                continuing {
                    let _e130 = y;
                    y = (_e130 + 1i);
                }
            }
            let _e193 = shadow;
            shadow = (_e193 / 9f);
        }
    }
    let _e197 = shadow;
    let _e198 = shadowIntensity_1;
    return mix(1f, _e197, _e198);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
    var sampledDiffuseColor: vec4<f32>;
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
    var fogFactor: f32;

    let _e40 = diffuse;
    let _e41 = opacity;
    diffuseColor_2 = vec4<f32>(_e40.x, _e40.y, _e40.z, _e41);
    let _e57 = emissive;
    totalEmissiveRadiance = _e57;
    let _e59 = vMapUv_1;
    let _e60 = textureSample(T_map, S_map, _e59);
    let _e61 = S2L(_e60);
    sampledDiffuseColor = _e61;
    let _e63 = diffuseColor_2;
    let _e64 = sampledDiffuseColor;
    diffuseColor_2 = (_e63 * _e64);
    let _e67 = gl_FrontFacing_1;
    if _e67 {
        local_4 = 1f;
    } else {
        local_4 = -1f;
    }
    let _e72 = local_4;
    faceDirection = _e72;
    let _e74 = vNormal_1;
    normal_4 = normalize(_e74);
    let _e77 = normal_4;
    nonPerturbedNormal = _e77;
    let _e81 = diffuseColor_2;
    material_4.diffuseColor = _e81.xyz;
    let _e85 = vViewPosition_1;
    geometryPosition_4 = -(_e85);
    let _e88 = normal_4;
    geometryNormal_4 = _e88;
    let _e90 = isOrthographic;
    if (_e90 != 0i) {
        local_5 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e100 = vViewPosition_1;
        local_5 = normalize(_e100);
    }
    let _e103 = local_5;
    geometryViewDir_4 = _e103;
    let _e113 = directionalLights[0];
    directionalLight_2 = _e113;
    let _e114 = directionalLight_2;
    getDirectionalLightInfo(_e114, (&directLight_2));
    {
        let _e117 = viewMatrix;
        let _e128 = vViewPosition_1;
        let _e131 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e117[0].xyz, _e117[1].xyz, _e117[2].xyz)) * -(_e128)) + _e131);
        let _e135 = wp;
        let _e137 = wp;
        let _e139 = bendAt(_e137.x);
        wp.z = (_e135.z + _e139);
        let _e141 = wp;
        let _e143 = uLaneV;
        if (_e143.x > 0.5f) {
            local_6 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e157 = uLaneV;
            local_6 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e157.y)));
        }
        let _e163 = local_6;
        let _e164 = wp;
        sq = (_e141.xz + (_e163 * _e164.y));
        let _e170 = uLaneV;
        if (_e170.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e175 = sq;
                let _e178 = uLaneV;
                s2_ = (_e175 * (1f - (2f * _e178.y)));
                let _e184 = s2_;
                let _e186 = mapX(_e184.x);
                let _e188 = s2_;
                let _e190 = mapZ(_e188.y);
                let _e194 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e186, (1f - _e190)), 5f);
                tt = _e194.xy;
                let _e201 = tt;
                let _e203 = tt;
                let _e205 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e201.x, _e203.y, _e205.y))));
            }
        }
        let _e211 = open;
        openL = _e211;
        let _e212 = wp;
        let _e216 = uLaneV;
        out = (length(_e212.xz) * (1f - _e216.x));
        let _e222 = directLight_2;
        let _e225 = open;
        let _e227 = uLaneV;
        let _e230 = uShadeP;
        let _e237 = out;
        let _e245 = uShadeP;
        let _e249 = out;
        directLight_2.color = (_e222.color * (mix(1f, _e225, (((1f - _e227.x) * _e230.z) * (1f - (0.55f * smoothstep(56f, 72f, _e237))))) * mix(1f, 0.16f, (_e245.w * smoothstep(57f, 74f, _e249)))));
    }
    let _e257 = directionalLightShadows[0];
    directionalLightShadow = _e257;
    let _e259 = directLight_2;
    let _e261 = directLight_2;
    let _e263 = receiveShadow;
    if (_e261.visible && (_e263 != 0i)) {
        let _e267 = directionalLightShadow;
        let _e269 = directionalLightShadow;
        let _e271 = directionalLightShadow;
        let _e273 = directionalLightShadow;
        let _e275 = vDirectionalShadowCoord0_1;
        let _e276 = getShadow(_e267.shadowMapSize, _e269.shadowIntensity, _e271.shadowBias, _e273.shadowRadius, _e275);
        local_7 = _e276;
    } else {
        local_7 = 1f;
    }
    let _e279 = local_7;
    directLight_2.color = (_e259.color * _e279);
    let _e281 = directLight_2;
    let _e282 = geometryPosition_4;
    let _e283 = geometryNormal_4;
    let _e284 = geometryViewDir_4;
    let _e285 = geometryClearcoatNormal_4;
    let _e286 = material_4;
    RE_Direct_Toon(_e281, _e282, _e283, _e284, _e285, _e286, (&reflectedLight_2));
    let _e292 = ambientLightColor_2;
    let _e293 = getAmbientLightIrradiance(_e292);
    irradiance_5 = _e293;
    let _e295 = irradiance_5;
    let _e298 = hemisphereLights[0];
    let _e299 = geometryNormal_4;
    let _e300 = getHemisphereLightIrradiance(_e298, _e299);
    irradiance_5 = (_e295 + _e300);
    let _e305 = uLaneV;
    let _e307 = uShadeP;
    if ((_e305.x * _e307.w) > 0.01f) {
        {
            let _e312 = viewMatrix;
            let _e323 = vViewPosition_1;
            let _e326 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e312[0].xyz, _e312[1].xyz, _e312[2].xyz)) * -(_e323)) + _e326);
            let _e330 = wp_1;
            let _e332 = wp_1;
            let _e334 = bendAt(_e332.x);
            wp_1.z = (_e330.z + _e334);
            let _e336 = wp_1;
            let _e337 = lampTo(_e336);
            lp = _e337;
            let _e339 = diffuseColor_2;
            let _e346 = uShadeP;
            let _e351 = normal_4;
            let _e352 = viewMatrix;
            let _e362 = lp;
            let _e373 = lp;
            lampL = ((((_e339.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e346.w) * (0.35f + (0.65f * max(dot(_e351, normalize((mat3x3<f32>(_e352[0].xyz, _e352[1].xyz, _e352[2].xyz) * -(_e362.xyz)))), 0f)))) * _e373.w);
            let _e377 = reflectedLight_2;
            let _e379 = lampL;
            reflectedLight_2.directDiffuse = (_e377.directDiffuse + _e379);
        }
    }
    let _e381 = irradiance_5;
    let _e382 = geometryPosition_4;
    let _e383 = geometryNormal_4;
    let _e384 = geometryViewDir_4;
    let _e385 = geometryClearcoatNormal_4;
    let _e386 = material_4;
    RE_IndirectDiffuse_Toon(_e381, _e382, _e383, _e384, _e385, _e386, (&reflectedLight_2));
    let _e389 = reflectedLight_2;
    let _e391 = reflectedLight_2;
    let _e394 = totalEmissiveRadiance;
    outgoingLight = ((_e389.directDiffuse + _e391.indirectDiffuse) + _e394);
    diffuseColor_2.w = 1f;
    let _e399 = outgoingLight;
    let _e400 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e399.x, _e399.y, _e399.z, _e400.w);
    let _e406 = pc_fragColor;
    let _e407 = linearToOutputTexel(_e406);
    pc_fragColor = _e407;
    let _e408 = fogNear;
    let _e409 = fogFar;
    let _e410 = vFogDepth_1;
    fogFactor = smoothstep(_e408, _e409, _e410);
    let _e413 = pc_fragColor;
    let _e415 = pc_fragColor;
    let _e417 = fogColor;
    let _e418 = fogFactor;
    let _e420 = mix(_e415.xyz, _e417, vec3(_e418));
    pc_fragColor.x = _e420.x;
    pc_fragColor.y = _e420.y;
    pc_fragColor.z = _e420.z;
    return;
}

fn main_2() {
    let _e43 = global.u[12];
    let _e46 = global.u[13];
    let _e49 = global.u[14];
    let _e52 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e43.x, _e43.y, _e43.z, _e43.w), vec4<f32>(_e46.x, _e46.y, _e46.z, _e46.w), vec4<f32>(_e49.x, _e49.y, _e49.z, _e49.w), vec4<f32>(_e52.x, _e52.y, _e52.z, _e52.w));
    let _e76 = global.u[19];
    uBend = _e76.xy;
    let _e83 = global.u[27];
    directionalLightShadows[0i].shadowIntensity = _e83.x;
    let _e90 = global.u[27];
    directionalLightShadows[0i].shadowBias = _e90.y;
    let _e97 = global.u[27];
    directionalLightShadows[0i].shadowNormalBias = _e97.z;
    let _e104 = global.u[27];
    directionalLightShadows[0i].shadowRadius = _e104.w;
    let _e111 = global.u[28];
    directionalLightShadows[0i].shadowMapSize = _e111.xy;
    let _e115 = global.u[29];
    cameraPosition = _e115.xyz;
    let _e119 = global.u[29];
    isOrthographic = bitcast<i32>(_e119.w);
    let _e124 = global.u[30];
    diffuse = _e124.xyz;
    let _e128 = global.u[31];
    emissive = _e128.xyz;
    let _e132 = global.u[31];
    opacity = _e132.w;
    let _e136 = global.u[32];
    fogColor = _e136.xyz;
    let _e140 = global.u[32];
    fogNear = _e140.w;
    let _e144 = global.u[33];
    fogFar = _e144.x;
    let _e148 = global.u[34];
    uShadeP = _e148.xyzw;
    let _e152 = global.u[35];
    uLaneV = _e152.xy;
    let _e156 = global.u[35];
    receiveShadow = bitcast<i32>(_e156.z);
    let _e161 = global.u[36];
    ambientLightColor_2 = _e161.xyz;
    let _e168 = global.u[37];
    directionalLights[0i].direction = _e168.xyz;
    let _e175 = global.u[38];
    directionalLights[0i].color = _e175.xyz;
    let _e182 = global.u[39];
    hemisphereLights[0i].direction = _e182.xyz;
    let _e189 = global.u[40];
    hemisphereLights[0i].skyColor = _e189.xyz;
    let _e196 = global.u[41];
    hemisphereLights[0i].groundColor = _e196.xyz;
    main_1();
    let _e200 = gl_FragCoord_1;
    pc_fragColor.w = _e200.w;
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
    let _e93 = pc_fragColor;
    return FragmentOutput(_e93);
}
