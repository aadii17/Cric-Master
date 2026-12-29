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
    u: array<vec4<f32>, 39>,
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
var T_uTree: texture_2d<f32>;
@group(1) @binding(1)
var S_uTree: sampler;
@group(1) @binding(2)
var T_directionalShadowMap: texture_2d<f32>;
@group(1) @binding(3)
var S_directionalShadowMap: sampler;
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
    let _e30 = x_1;
    let _e32 = x_1;
    let _e34 = x_1;
    let _e35 = x_1;
    return (sign(_e30) * log((abs(_e32) + sqrt(((_e34 * _e35) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e30 = p_1;
    let _e33 = p_1;
    return vec2<f32>(_e30.x, (1f - _e33.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e31 = x_3;
    (*i) = trunc(_e31);
    let _e33 = x_3;
    let _e34 = (*i);
    return (_e33 - _e34);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e35 = value_1;
    return _e35;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e35 = value_3;
    let _e53 = (_e35.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e54 = value_3;
    let _e60 = LinearTransferOETF(vec4<f32>(_e53.x, _e53.y, _e53.z, _e54.w));
    return _e60;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e36 = diffuseColor_1;
    return (0.31830987f * _e36);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e35 = x_5;
    let _e36 = uBend;
    u = ((_e35 - _e36.x) - 4f);
    let _e42 = uBend;
    let _e46 = u;
    let _e47 = u;
    let _e48 = u;
    return ((_e42.y * 0.0535f) * (_e46 + sqrt(((_e47 * _e48) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e38 = v_1;
    return dot(_e38, UnpackFactors4_);
}

fn getGradientIrradiance(normal: vec3<f32>, lightDirection: vec3<f32>) -> vec3<f32> {
    var normal_1: vec3<f32>;
    var lightDirection_1: vec3<f32>;
    var dotNL: f32;
    var coord: vec2<f32>;
    var fw: vec2<f32>;

    normal_1 = normal;
    lightDirection_1 = lightDirection;
    let _e40 = normal_1;
    let _e41 = lightDirection_1;
    dotNL = dot(_e40, _e41);
    let _e44 = dotNL;
    coord = vec2<f32>(((_e44 * 0.5f) + 0.5f), 0f);
    let _e52 = coord;
    let _e53 = fwidth(_e52);
    fw = (_e53 * 0.5f);
    let _e62 = fw;
    let _e66 = fw;
    let _e69 = coord;
    return mix(vec3(0.7f), vec3(1f), vec3(smoothstep((0.7f - _e62.x), (0.7f + _e66.x), _e69.x)));
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e43 = p_3;
    let _e48 = ((_e43.x - 3.4f) + 25.6f);
    e = ((_e48 - (floor((_e48 / 51.2f)) * 51.2f)) - 25.6f);
    let _e56 = e;
    let _e58 = d;
    if (abs(_e56) < abs(_e58)) {
        {
            let _e61 = e;
            d = _e61;
            k = 0.86f;
        }
    }
    let _e63 = p_3;
    let _e68 = ((_e63.x - 16.5f) + 25.6f);
    e = ((_e68 - (floor((_e68 / 51.2f)) * 51.2f)) - 25.6f);
    let _e76 = e;
    let _e78 = d;
    if (abs(_e76) < abs(_e78)) {
        {
            let _e81 = e;
            d = _e81;
            k = 1f;
        }
    }
    let _e83 = p_3;
    let _e88 = ((_e83.x - 24.55f) + 25.6f);
    e = ((_e88 - (floor((_e88 / 51.2f)) * 51.2f)) - 25.6f);
    let _e96 = e;
    let _e98 = d;
    if (abs(_e96) < abs(_e98)) {
        {
            let _e101 = e;
            d = _e101;
            k = 0.72f;
        }
    }
    let _e103 = p_3;
    let _e108 = ((_e103.x - 33.95f) + 25.6f);
    e = ((_e108 - (floor((_e108 / 51.2f)) * 51.2f)) - 25.6f);
    let _e116 = e;
    let _e118 = d;
    if (abs(_e116) < abs(_e118)) {
        {
            let _e121 = e;
            d = _e121;
            k = 0.57f;
        }
    }
    let _e123 = p_3;
    let _e128 = ((_e123.x - 46f) + 25.6f);
    e = ((_e128 - (floor((_e128 / 51.2f)) * 51.2f)) - 25.6f);
    let _e136 = e;
    let _e138 = d;
    if (abs(_e136) < abs(_e138)) {
        {
            let _e141 = e;
            d = _e141;
            k = 0.8f;
        }
    }
    let _e143 = d;
    let _e144 = p_3;
    let _e147 = k;
    let _e150 = p_3;
    l = vec3<f32>(_e143, (_e144.y - (3.76f * _e147)), (_e150.z - 1.68f));
    let _e156 = l;
    let _e159 = l;
    let _e160 = l;
    return vec4<f32>(_e156.x, _e156.y, _e156.z, (3.2f / (1.5f + dot(_e159, _e160))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e38 = v_3;
    let _e43 = asinh_(((_e38 - 3f) / 12f));
    return ((_e43 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e38 = v_5;
    let _e43 = asinh_(((_e38 - 0f) / 8f));
    return ((_e43 - -2.74498f) / 5.48995f);
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e38 = ambientLightColor_1;
    irradiance = _e38;
    let _e40 = irradiance;
    return _e40;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e40 = directionalLight_1;
    (*light).color = _e40.color;
    let _e43 = directionalLight_1;
    (*light).direction = _e43.direction;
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
    let _e40 = normal_3;
    let _e41 = hemiLight_1;
    dotNL_1 = dot(_e40, _e41.direction);
    let _e46 = dotNL_1;
    hemiDiffuseWeight = ((0.5f * _e46) + 0.5f);
    let _e51 = hemiLight_1;
    let _e53 = hemiLight_1;
    let _e55 = hemiDiffuseWeight;
    irradiance_1 = mix(_e51.groundColor, _e53.skyColor, vec3(_e55));
    let _e59 = irradiance_1;
    return _e59;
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
    let _e49 = geometryNormal_1;
    let _e50 = directLight_1;
    let _e52 = getGradientIrradiance(_e49, _e50.direction);
    let _e53 = directLight_1;
    irradiance_2 = (_e52 * _e53.color);
    let _e58 = (*reflectedLight);
    let _e60 = irradiance_2;
    let _e61 = material_1;
    let _e63 = BRDF_Lambert(_e61.diffuseColor);
    (*reflectedLight).directDiffuse = (_e58.directDiffuse + (_e60 * _e63));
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
    let _e50 = (*reflectedLight_1);
    let _e52 = irradiance_4;
    let _e53 = material_3;
    let _e55 = BRDF_Lambert(_e53.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e50.indirectDiffuse + (_e52 * _e55));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e40 = uv_1;
    let _e41 = fl(_e40);
    let _e42 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e41, 0.0);
    let _e43 = unpackRGBAToDepth(_e42);
    depth = _e43;
    let _e45 = compare_1;
    let _e46 = depth;
    return step(_e45, _e46);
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
    let _e48 = shadowCoord_1;
    let _e50 = shadowCoord_1;
    let _e52 = shadowCoord_1;
    let _e55 = (_e50.xyz / vec3(_e52.w));
    shadowCoord_1.x = _e55.x;
    shadowCoord_1.y = _e55.y;
    shadowCoord_1.z = _e55.z;
    let _e63 = shadowCoord_1;
    let _e65 = shadowBias_1;
    shadowCoord_1.z = (_e63.z + _e65);
    let _e67 = shadowCoord_1;
    let _e71 = shadowCoord_1;
    let _e76 = shadowCoord_1;
    let _e81 = shadowCoord_1;
    inFrustum = ((((_e67.x >= 0f) && (_e71.x <= 1f)) && (_e76.y >= 0f)) && (_e81.y <= 1f));
    let _e87 = inFrustum;
    let _e88 = shadowCoord_1;
    frustumTest = (_e87 && (_e88.z <= 1f));
    let _e94 = frustumTest;
    if _e94 {
        {
            let _e96 = shadowMapSize_1;
            ts = (vec2(1f) / _e96);
            let _e100 = shadowCoord_1;
            let _e102 = shadowMapSize_1;
            su = ((_e100.xy * _e102) - vec2(0.5f));
            let _e108 = su;
            sf = fract(_e108);
            let _e111 = su;
            let _e116 = ts;
            su = ((floor(_e111) + vec2(0.5f)) * _e116);
            shadow = 0f;
            loop {
                let _e122 = y;
                if !((_e122 < 3i)) {
                    break;
                }
                x_6 = -1i;
                loop {
                    let _e132 = x_6;
                    if !((_e132 < 3i)) {
                        break;
                    }
                    let _e139 = shadow;
                    let _e140 = su;
                    let _e141 = x_6;
                    let _e143 = y;
                    let _e146 = ts;
                    let _e149 = shadowCoord_1;
                    let _e151 = texture2DCompare((_e140 + (vec2<f32>(f32(_e141), f32(_e143)) * _e146)), _e149.z);
                    let _e152 = x_6;
                    if (_e152 < 0i) {
                        let _e156 = sf;
                        local_1 = (1f - _e156.x);
                    } else {
                        let _e159 = x_6;
                        if (_e159 > 1i) {
                            let _e162 = sf;
                            local = _e162.x;
                        } else {
                            local = 1f;
                        }
                        let _e166 = local;
                        local_1 = _e166;
                    }
                    let _e168 = local_1;
                    let _e170 = y;
                    if (_e170 < 0i) {
                        let _e174 = sf;
                        local_3 = (1f - _e174.y);
                    } else {
                        let _e177 = y;
                        if (_e177 > 1i) {
                            let _e180 = sf;
                            local_2 = _e180.y;
                        } else {
                            local_2 = 1f;
                        }
                        let _e184 = local_2;
                        local_3 = _e184;
                    }
                    let _e186 = local_3;
                    shadow = (_e139 + ((_e151 * _e168) * _e186));
                    continuing {
                        let _e136 = x_6;
                        x_6 = (_e136 + 1i);
                    }
                }
                continuing {
                    let _e126 = y;
                    y = (_e126 + 1i);
                }
            }
            let _e189 = shadow;
            shadow = (_e189 / 9f);
        }
    }
    let _e193 = shadow;
    let _e194 = shadowIntensity_1;
    return mix(1f, _e193, _e194);
}

fn main_1() {
    var diffuseColor_2: vec4<f32>;
    var reflectedLight_2: ReflectedLight = ReflectedLight(vec3(0f), vec3(0f), vec3(0f), vec3(0f));
    var totalEmissiveRadiance: vec3<f32>;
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

    let _e36 = diffuse;
    let _e37 = opacity;
    diffuseColor_2 = vec4<f32>(_e36.x, _e36.y, _e36.z, _e37);
    let _e53 = emissive;
    totalEmissiveRadiance = _e53;
    let _e56 = gl_FrontFacing_1;
    if _e56 {
        local_4 = 1f;
    } else {
        local_4 = -1f;
    }
    let _e61 = local_4;
    faceDirection = _e61;
    let _e63 = vNormal_1;
    normal_4 = normalize(_e63);
    let _e66 = normal_4;
    let _e67 = faceDirection;
    normal_4 = (_e66 * _e67);
    let _e69 = normal_4;
    nonPerturbedNormal = _e69;
    let _e73 = diffuseColor_2;
    material_4.diffuseColor = _e73.xyz;
    let _e77 = vViewPosition_1;
    geometryPosition_4 = -(_e77);
    let _e80 = normal_4;
    geometryNormal_4 = _e80;
    let _e82 = isOrthographic;
    if (_e82 != 0i) {
        local_5 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e92 = vViewPosition_1;
        local_5 = normalize(_e92);
    }
    let _e95 = local_5;
    geometryViewDir_4 = _e95;
    let _e105 = directionalLights[0];
    directionalLight_2 = _e105;
    let _e106 = directionalLight_2;
    getDirectionalLightInfo(_e106, (&directLight_2));
    {
        let _e109 = viewMatrix;
        let _e120 = vViewPosition_1;
        let _e123 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e109[0].xyz, _e109[1].xyz, _e109[2].xyz)) * -(_e120)) + _e123);
        let _e127 = wp;
        let _e129 = wp;
        let _e131 = bendAt(_e129.x);
        wp.z = (_e127.z + _e131);
        let _e133 = wp;
        let _e135 = uLaneV;
        if (_e135.x > 0.5f) {
            local_6 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e149 = uLaneV;
            local_6 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e149.y)));
        }
        let _e155 = local_6;
        let _e156 = wp;
        sq = (_e133.xz + (_e155 * _e156.y));
        let _e162 = uLaneV;
        if (_e162.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e167 = sq;
                let _e170 = uLaneV;
                s2_ = (_e167 * (1f - (2f * _e170.y)));
                let _e176 = s2_;
                let _e178 = mapX(_e176.x);
                let _e180 = s2_;
                let _e182 = mapZ(_e180.y);
                let _e186 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e178, (1f - _e182)), 5f);
                tt = _e186.xy;
                let _e193 = tt;
                let _e195 = tt;
                let _e197 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e193.x, _e195.y, _e197.y))));
            }
        }
        let _e203 = open;
        openL = _e203;
        let _e204 = wp;
        let _e208 = uLaneV;
        out = (length(_e204.xz) * (1f - _e208.x));
        let _e214 = directLight_2;
        let _e217 = open;
        let _e219 = uLaneV;
        let _e222 = uShadeP;
        let _e229 = out;
        let _e237 = uShadeP;
        let _e241 = out;
        directLight_2.color = (_e214.color * (mix(1f, _e217, (((1f - _e219.x) * _e222.z) * (1f - (0.55f * smoothstep(56f, 72f, _e229))))) * mix(1f, 0.16f, (_e237.w * smoothstep(57f, 74f, _e241)))));
    }
    let _e249 = directionalLightShadows[0];
    directionalLightShadow = _e249;
    let _e251 = directLight_2;
    let _e253 = directLight_2;
    let _e255 = receiveShadow;
    if (_e253.visible && (_e255 != 0i)) {
        let _e259 = directionalLightShadow;
        let _e261 = directionalLightShadow;
        let _e263 = directionalLightShadow;
        let _e265 = directionalLightShadow;
        let _e267 = vDirectionalShadowCoord0_1;
        let _e268 = getShadow(_e259.shadowMapSize, _e261.shadowIntensity, _e263.shadowBias, _e265.shadowRadius, _e267);
        local_7 = _e268;
    } else {
        local_7 = 1f;
    }
    let _e271 = local_7;
    directLight_2.color = (_e251.color * _e271);
    let _e273 = directLight_2;
    let _e274 = geometryPosition_4;
    let _e275 = geometryNormal_4;
    let _e276 = geometryViewDir_4;
    let _e277 = geometryClearcoatNormal_4;
    let _e278 = material_4;
    RE_Direct_Toon(_e273, _e274, _e275, _e276, _e277, _e278, (&reflectedLight_2));
    let _e284 = ambientLightColor_2;
    let _e285 = getAmbientLightIrradiance(_e284);
    irradiance_5 = _e285;
    let _e287 = irradiance_5;
    let _e290 = hemisphereLights[0];
    let _e291 = geometryNormal_4;
    let _e292 = getHemisphereLightIrradiance(_e290, _e291);
    irradiance_5 = (_e287 + _e292);
    let _e297 = uLaneV;
    let _e299 = uShadeP;
    if ((_e297.x * _e299.w) > 0.01f) {
        {
            let _e304 = viewMatrix;
            let _e315 = vViewPosition_1;
            let _e318 = cameraPosition;
            wp_1 = ((transpose(mat3x3<f32>(_e304[0].xyz, _e304[1].xyz, _e304[2].xyz)) * -(_e315)) + _e318);
            let _e322 = wp_1;
            let _e324 = wp_1;
            let _e326 = bendAt(_e324.x);
            wp_1.z = (_e322.z + _e326);
            let _e328 = wp_1;
            let _e329 = lampTo(_e328);
            lp = _e329;
            let _e331 = diffuseColor_2;
            let _e338 = uShadeP;
            let _e343 = normal_4;
            let _e344 = viewMatrix;
            let _e354 = lp;
            let _e365 = lp;
            lampL = ((((_e331.xyz * vec3<f32>(1f, 0.56f, 0.2f)) * _e338.w) * (0.35f + (0.65f * max(dot(_e343, normalize((mat3x3<f32>(_e344[0].xyz, _e344[1].xyz, _e344[2].xyz) * -(_e354.xyz)))), 0f)))) * _e365.w);
            let _e369 = reflectedLight_2;
            let _e371 = lampL;
            reflectedLight_2.directDiffuse = (_e369.directDiffuse + _e371);
        }
    }
    let _e373 = irradiance_5;
    let _e374 = geometryPosition_4;
    let _e375 = geometryNormal_4;
    let _e376 = geometryViewDir_4;
    let _e377 = geometryClearcoatNormal_4;
    let _e378 = material_4;
    RE_IndirectDiffuse_Toon(_e373, _e374, _e375, _e376, _e377, _e378, (&reflectedLight_2));
    let _e381 = reflectedLight_2;
    let _e383 = reflectedLight_2;
    let _e386 = totalEmissiveRadiance;
    outgoingLight = ((_e381.directDiffuse + _e383.indirectDiffuse) + _e386);
    diffuseColor_2.w = 1f;
    let _e391 = outgoingLight;
    let _e392 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e391.x, _e391.y, _e391.z, _e392.w);
    let _e398 = pc_fragColor;
    let _e399 = linearToOutputTexel(_e398);
    pc_fragColor = _e399;
    let _e400 = fogNear;
    let _e401 = fogFar;
    let _e402 = vFogDepth_1;
    fogFactor = smoothstep(_e400, _e401, _e402);
    let _e405 = pc_fragColor;
    let _e407 = pc_fragColor;
    let _e409 = fogColor;
    let _e410 = fogFactor;
    let _e412 = mix(_e407.xyz, _e409, vec3(_e410));
    pc_fragColor.x = _e412.x;
    pc_fragColor.y = _e412.y;
    pc_fragColor.z = _e412.z;
    return;
}

fn main_2() {
    let _e39 = global.u[12];
    let _e42 = global.u[13];
    let _e45 = global.u[14];
    let _e48 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e39.x, _e39.y, _e39.z, _e39.w), vec4<f32>(_e42.x, _e42.y, _e42.z, _e42.w), vec4<f32>(_e45.x, _e45.y, _e45.z, _e45.w), vec4<f32>(_e48.x, _e48.y, _e48.z, _e48.w));
    let _e72 = global.u[19];
    uBend = _e72.xy;
    let _e79 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e79.x;
    let _e86 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e86.y;
    let _e93 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e93.z;
    let _e100 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e100.w;
    let _e107 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e107.xy;
    let _e111 = global.u[26];
    cameraPosition = _e111.xyz;
    let _e115 = global.u[26];
    isOrthographic = bitcast<i32>(_e115.w);
    let _e120 = global.u[27];
    diffuse = _e120.xyz;
    let _e124 = global.u[28];
    emissive = _e124.xyz;
    let _e128 = global.u[28];
    opacity = _e128.w;
    let _e132 = global.u[29];
    fogColor = _e132.xyz;
    let _e136 = global.u[29];
    fogNear = _e136.w;
    let _e140 = global.u[30];
    fogFar = _e140.x;
    let _e144 = global.u[31];
    uShadeP = _e144.xyzw;
    let _e148 = global.u[32];
    uLaneV = _e148.xy;
    let _e152 = global.u[32];
    receiveShadow = bitcast<i32>(_e152.z);
    let _e157 = global.u[33];
    ambientLightColor_2 = _e157.xyz;
    let _e164 = global.u[34];
    directionalLights[0i].direction = _e164.xyz;
    let _e171 = global.u[35];
    directionalLights[0i].color = _e171.xyz;
    let _e178 = global.u[36];
    hemisphereLights[0i].direction = _e178.xyz;
    let _e185 = global.u[37];
    hemisphereLights[0i].skyColor = _e185.xyz;
    let _e192 = global.u[38];
    hemisphereLights[0i].groundColor = _e192.xyz;
    main_1();
    let _e196 = gl_FragCoord_1;
    pc_fragColor.w = _e196.w;
    return;
}

@fragment
fn main(@location(1) vFogDepth: f32, @location(2) vNormal: vec3<f32>, @location(0) vViewPosition: vec3<f32>, @location(3) vDirectionalShadowCoord0_: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    vFogDepth_1 = vFogDepth;
    vNormal_1 = vNormal;
    vViewPosition_1 = vViewPosition;
    vDirectionalShadowCoord0_1 = vDirectionalShadowCoord0_;
    gl_FrontFacing_1 = gl_FrontFacing;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e83 = pc_fragColor;
    return FragmentOutput(_e83);
}
