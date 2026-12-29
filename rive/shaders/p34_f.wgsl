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
    let _e32 = x_1;
    let _e34 = x_1;
    let _e36 = x_1;
    let _e37 = x_1;
    return (sign(_e32) * log((abs(_e34) + sqrt(((_e36 * _e37) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e32 = p_1;
    let _e35 = p_1;
    return vec2<f32>(_e32.x, (1f - _e35.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e33 = x_3;
    (*i) = trunc(_e33);
    let _e35 = x_3;
    let _e36 = (*i);
    return (_e35 - _e36);
}

fn LinearTransferOETF(value: vec4<f32>) -> vec4<f32> {
    var value_1: vec4<f32>;

    value_1 = value;
    let _e37 = value_1;
    return _e37;
}

fn linearToOutputTexel(value_2: vec4<f32>) -> vec4<f32> {
    var value_3: vec4<f32>;

    value_3 = value_2;
    let _e37 = value_3;
    let _e55 = (_e37.xyz * mat3x3<f32>(vec3<f32>(1f, -0f, -0f), vec3<f32>(-0f, 1f, 0f), vec3<f32>(0f, 0f, 1f)));
    let _e56 = value_3;
    let _e62 = LinearTransferOETF(vec4<f32>(_e55.x, _e55.y, _e55.z, _e56.w));
    return _e62;
}

fn BRDF_Lambert(diffuseColor: vec3<f32>) -> vec3<f32> {
    var diffuseColor_1: vec3<f32>;

    diffuseColor_1 = diffuseColor;
    let _e38 = diffuseColor_1;
    return (0.31830987f * _e38);
}

fn bendAt(x_4: f32) -> f32 {
    var x_5: f32;
    var u: f32;

    x_5 = x_4;
    let _e37 = x_5;
    let _e38 = uBend;
    u = ((_e37 - _e38.x) - 4f);
    let _e44 = uBend;
    let _e48 = u;
    let _e49 = u;
    let _e50 = u;
    return ((_e44.y * 0.0535f) * (_e48 + sqrt(((_e49 * _e50) + 16f))));
}

fn unpackRGBAToDepth(v: vec4<f32>) -> f32 {
    var v_1: vec4<f32>;

    v_1 = v;
    let _e40 = v_1;
    return dot(_e40, UnpackFactors4_);
}

fn getGradientIrradiance(normal: vec3<f32>, lightDirection: vec3<f32>) -> vec3<f32> {
    var normal_1: vec3<f32>;
    var lightDirection_1: vec3<f32>;
    var dotNL: f32;
    var coord: vec2<f32>;

    normal_1 = normal;
    lightDirection_1 = lightDirection;
    let _e42 = normal_1;
    let _e43 = lightDirection_1;
    dotNL = dot(_e42, _e43);
    let _e46 = dotNL;
    coord = vec2<f32>(((_e46 * 0.5f) + 0.5f), 0f);
    let _e54 = coord;
    let _e55 = textureSample(T_gradientMap, S_gradientMap, _e54);
    return vec3(_e55.x);
}

fn lampTo(p_2: vec3<f32>) -> vec4<f32> {
    var p_3: vec3<f32>;
    var d: f32 = 99f;
    var k: f32 = 1f;
    var e: f32;
    var l: vec3<f32>;

    p_3 = p_2;
    let _e45 = p_3;
    let _e50 = ((_e45.x - 3.4f) + 25.6f);
    e = ((_e50 - (floor((_e50 / 51.2f)) * 51.2f)) - 25.6f);
    let _e58 = e;
    let _e60 = d;
    if (abs(_e58) < abs(_e60)) {
        {
            let _e63 = e;
            d = _e63;
            k = 0.86f;
        }
    }
    let _e65 = p_3;
    let _e70 = ((_e65.x - 16.5f) + 25.6f);
    e = ((_e70 - (floor((_e70 / 51.2f)) * 51.2f)) - 25.6f);
    let _e78 = e;
    let _e80 = d;
    if (abs(_e78) < abs(_e80)) {
        {
            let _e83 = e;
            d = _e83;
            k = 1f;
        }
    }
    let _e85 = p_3;
    let _e90 = ((_e85.x - 24.55f) + 25.6f);
    e = ((_e90 - (floor((_e90 / 51.2f)) * 51.2f)) - 25.6f);
    let _e98 = e;
    let _e100 = d;
    if (abs(_e98) < abs(_e100)) {
        {
            let _e103 = e;
            d = _e103;
            k = 0.72f;
        }
    }
    let _e105 = p_3;
    let _e110 = ((_e105.x - 33.95f) + 25.6f);
    e = ((_e110 - (floor((_e110 / 51.2f)) * 51.2f)) - 25.6f);
    let _e118 = e;
    let _e120 = d;
    if (abs(_e118) < abs(_e120)) {
        {
            let _e123 = e;
            d = _e123;
            k = 0.57f;
        }
    }
    let _e125 = p_3;
    let _e130 = ((_e125.x - 46f) + 25.6f);
    e = ((_e130 - (floor((_e130 / 51.2f)) * 51.2f)) - 25.6f);
    let _e138 = e;
    let _e140 = d;
    if (abs(_e138) < abs(_e140)) {
        {
            let _e143 = e;
            d = _e143;
            k = 0.8f;
        }
    }
    let _e145 = d;
    let _e146 = p_3;
    let _e149 = k;
    let _e152 = p_3;
    l = vec3<f32>(_e145, (_e146.y - (3.76f * _e149)), (_e152.z - 1.68f));
    let _e158 = l;
    let _e161 = l;
    let _e162 = l;
    return vec4<f32>(_e158.x, _e158.y, _e158.z, (3.2f / (1.5f + dot(_e161, _e162))));
}

fn mapX(v_2: f32) -> f32 {
    var v_3: f32;

    v_3 = v_2;
    let _e40 = v_3;
    let _e45 = asinh_(((_e40 - 3f) / 12f));
    return ((_e45 - -2.39104f) / 4.687f);
}

fn mapZ(v_4: f32) -> f32 {
    var v_5: f32;

    v_5 = v_4;
    let _e40 = v_5;
    let _e45 = asinh_(((_e40 - 0f) / 8f));
    return ((_e45 - -2.74498f) / 5.48995f);
}

fn getAmbientLightIrradiance(ambientLightColor: vec3<f32>) -> vec3<f32> {
    var ambientLightColor_1: vec3<f32>;
    var irradiance: vec3<f32>;

    ambientLightColor_1 = ambientLightColor;
    let _e40 = ambientLightColor_1;
    irradiance = _e40;
    let _e42 = irradiance;
    return _e42;
}

fn getDirectionalLightInfo(directionalLight: DirectionalLight, light: ptr<function, IncidentLight>) {
    var directionalLight_1: DirectionalLight;

    directionalLight_1 = directionalLight;
    let _e42 = directionalLight_1;
    (*light).color = _e42.color;
    let _e45 = directionalLight_1;
    (*light).direction = _e45.direction;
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
    let _e42 = normal_3;
    let _e43 = hemiLight_1;
    dotNL_1 = dot(_e42, _e43.direction);
    let _e48 = dotNL_1;
    hemiDiffuseWeight = ((0.5f * _e48) + 0.5f);
    let _e53 = hemiLight_1;
    let _e55 = hemiLight_1;
    let _e57 = hemiDiffuseWeight;
    irradiance_1 = mix(_e53.groundColor, _e55.skyColor, vec3(_e57));
    let _e61 = irradiance_1;
    return _e61;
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
    let _e51 = geometryNormal_1;
    let _e52 = directLight_1;
    let _e54 = getGradientIrradiance(_e51, _e52.direction);
    let _e55 = directLight_1;
    irradiance_2 = (_e54 * _e55.color);
    let _e60 = (*reflectedLight);
    let _e62 = irradiance_2;
    let _e63 = material_1;
    let _e65 = BRDF_Lambert(_e63.diffuseColor);
    (*reflectedLight).directDiffuse = (_e60.directDiffuse + (_e62 * _e65));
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
    let _e52 = (*reflectedLight_1);
    let _e54 = irradiance_4;
    let _e55 = material_3;
    let _e57 = BRDF_Lambert(_e55.diffuseColor);
    (*reflectedLight_1).indirectDiffuse = (_e52.indirectDiffuse + (_e54 * _e57));
    return;
}

fn texture2DCompare(uv: vec2<f32>, compare: f32) -> f32 {
    var uv_1: vec2<f32>;
    var compare_1: f32;
    var depth: f32;

    uv_1 = uv;
    compare_1 = compare;
    let _e42 = uv_1;
    let _e43 = fl(_e42);
    let _e44 = textureSampleLevel(T_directionalShadowMap, S_directionalShadowMap, _e43, 0.0);
    let _e45 = unpackRGBAToDepth(_e44);
    depth = _e45;
    let _e47 = compare_1;
    let _e48 = depth;
    return step(_e47, _e48);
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
    let _e50 = shadowCoord_1;
    let _e52 = shadowCoord_1;
    let _e54 = shadowCoord_1;
    let _e57 = (_e52.xyz / vec3(_e54.w));
    shadowCoord_1.x = _e57.x;
    shadowCoord_1.y = _e57.y;
    shadowCoord_1.z = _e57.z;
    let _e65 = shadowCoord_1;
    let _e67 = shadowBias_1;
    shadowCoord_1.z = (_e65.z + _e67);
    let _e69 = shadowCoord_1;
    let _e73 = shadowCoord_1;
    let _e78 = shadowCoord_1;
    let _e83 = shadowCoord_1;
    inFrustum = ((((_e69.x >= 0f) && (_e73.x <= 1f)) && (_e78.y >= 0f)) && (_e83.y <= 1f));
    let _e89 = inFrustum;
    let _e90 = shadowCoord_1;
    frustumTest = (_e89 && (_e90.z <= 1f));
    let _e96 = frustumTest;
    if _e96 {
        {
            let _e98 = shadowMapSize_1;
            ts = (vec2(1f) / _e98);
            let _e102 = shadowCoord_1;
            let _e104 = shadowMapSize_1;
            su = ((_e102.xy * _e104) - vec2(0.5f));
            let _e110 = su;
            sf = fract(_e110);
            let _e113 = su;
            let _e118 = ts;
            su = ((floor(_e113) + vec2(0.5f)) * _e118);
            shadow = 0f;
            loop {
                let _e124 = y;
                if !((_e124 < 3i)) {
                    break;
                }
                x_6 = -1i;
                loop {
                    let _e134 = x_6;
                    if !((_e134 < 3i)) {
                        break;
                    }
                    let _e141 = shadow;
                    let _e142 = su;
                    let _e143 = x_6;
                    let _e145 = y;
                    let _e148 = ts;
                    let _e151 = shadowCoord_1;
                    let _e153 = texture2DCompare((_e142 + (vec2<f32>(f32(_e143), f32(_e145)) * _e148)), _e151.z);
                    let _e154 = x_6;
                    if (_e154 < 0i) {
                        let _e158 = sf;
                        local_1 = (1f - _e158.x);
                    } else {
                        let _e161 = x_6;
                        if (_e161 > 1i) {
                            let _e164 = sf;
                            local = _e164.x;
                        } else {
                            local = 1f;
                        }
                        let _e168 = local;
                        local_1 = _e168;
                    }
                    let _e170 = local_1;
                    let _e172 = y;
                    if (_e172 < 0i) {
                        let _e176 = sf;
                        local_3 = (1f - _e176.y);
                    } else {
                        let _e179 = y;
                        if (_e179 > 1i) {
                            let _e182 = sf;
                            local_2 = _e182.y;
                        } else {
                            local_2 = 1f;
                        }
                        let _e186 = local_2;
                        local_3 = _e186;
                    }
                    let _e188 = local_3;
                    shadow = (_e141 + ((_e153 * _e170) * _e188));
                    continuing {
                        let _e138 = x_6;
                        x_6 = (_e138 + 1i);
                    }
                }
                continuing {
                    let _e128 = y;
                    y = (_e128 + 1i);
                }
            }
            let _e191 = shadow;
            shadow = (_e191 / 9f);
        }
    }
    let _e195 = shadow;
    let _e196 = shadowIntensity_1;
    return mix(1f, _e195, _e196);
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

    let _e38 = diffuse;
    let _e39 = opacity;
    diffuseColor_2 = vec4<f32>(_e38.x, _e38.y, _e38.z, _e39);
    let _e55 = emissive;
    totalEmissiveRadiance = _e55;
    let _e58 = gl_FrontFacing_1;
    if _e58 {
        local_4 = 1f;
    } else {
        local_4 = -1f;
    }
    let _e63 = local_4;
    faceDirection = _e63;
    let _e65 = vNormal_1;
    normal_4 = normalize(_e65);
    let _e68 = normal_4;
    nonPerturbedNormal = _e68;
    let _e72 = diffuseColor_2;
    material_4.diffuseColor = _e72.xyz;
    let _e76 = vViewPosition_1;
    geometryPosition_4 = -(_e76);
    let _e79 = normal_4;
    geometryNormal_4 = _e79;
    let _e81 = isOrthographic;
    if (_e81 != 0i) {
        local_5 = vec3<f32>(0f, 0f, 1f);
    } else {
        let _e91 = vViewPosition_1;
        local_5 = normalize(_e91);
    }
    let _e94 = local_5;
    geometryViewDir_4 = _e94;
    let _e104 = directionalLights[0];
    directionalLight_2 = _e104;
    let _e105 = directionalLight_2;
    getDirectionalLightInfo(_e105, (&directLight_2));
    {
        let _e108 = viewMatrix;
        let _e119 = vViewPosition_1;
        let _e122 = cameraPosition;
        wp = ((transpose(mat3x3<f32>(_e108[0].xyz, _e108[1].xyz, _e108[2].xyz)) * -(_e119)) + _e122);
        let _e126 = wp;
        let _e128 = wp;
        let _e130 = bendAt(_e128.x);
        wp.z = (_e126.z + _e130);
        let _e132 = wp;
        let _e134 = uLaneV;
        if (_e134.x > 0.5f) {
            local_6 = vec2<f32>(-1.7f, 0.2f);
        } else {
            let _e148 = uLaneV;
            local_6 = (vec2<f32>(1.143f, -0.905f) * (1f - (2f * _e148.y)));
        }
        let _e154 = local_6;
        let _e155 = wp;
        sq = (_e132.xz + (_e154 * _e155.y));
        let _e161 = uLaneV;
        if (_e161.x > 0.5f) {
            open = 1f;
        } else {
            {
                let _e166 = sq;
                let _e169 = uLaneV;
                s2_ = (_e166 * (1f - (2f * _e169.y)));
                let _e175 = s2_;
                let _e177 = mapX(_e175.x);
                let _e179 = s2_;
                let _e181 = mapZ(_e179.y);
                let _e185 = textureSampleLevel(T_uTree, S_uTree, vec2<f32>(_e177, (1f - _e181)), 5f);
                tt = _e185.xy;
                let _e192 = tt;
                let _e194 = tt;
                let _e196 = uLaneV;
                open = (1f - (0.8f * smoothstep(0.2f, 0.7f, mix(_e192.x, _e194.y, _e196.y))));
            }
        }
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
        local_7 = _e267;
    } else {
        local_7 = 1f;
    }
    let _e270 = local_7;
    directLight_2.color = (_e250.color * _e270);
    let _e272 = directLight_2;
    let _e273 = geometryPosition_4;
    let _e274 = geometryNormal_4;
    let _e275 = geometryViewDir_4;
    let _e276 = geometryClearcoatNormal_4;
    let _e277 = material_4;
    RE_Direct_Toon(_e272, _e273, _e274, _e275, _e276, _e277, (&reflectedLight_2));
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
            let _e342 = normal_4;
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
    RE_IndirectDiffuse_Toon(_e372, _e373, _e374, _e375, _e376, _e377, (&reflectedLight_2));
    let _e380 = reflectedLight_2;
    let _e382 = reflectedLight_2;
    let _e385 = totalEmissiveRadiance;
    outgoingLight = ((_e380.directDiffuse + _e382.indirectDiffuse) + _e385);
    diffuseColor_2.w = 1f;
    let _e390 = outgoingLight;
    let _e391 = diffuseColor_2;
    pc_fragColor = vec4<f32>(_e390.x, _e390.y, _e390.z, _e391.w);
    let _e397 = pc_fragColor;
    let _e398 = linearToOutputTexel(_e397);
    pc_fragColor = _e398;
    let _e399 = fogNear;
    let _e400 = fogFar;
    let _e401 = vFogDepth_1;
    fogFactor = smoothstep(_e399, _e400, _e401);
    let _e404 = pc_fragColor;
    let _e406 = pc_fragColor;
    let _e408 = fogColor;
    let _e409 = fogFactor;
    let _e411 = mix(_e406.xyz, _e408, vec3(_e409));
    pc_fragColor.x = _e411.x;
    pc_fragColor.y = _e411.y;
    pc_fragColor.z = _e411.z;
    return;
}

fn main_2() {
    let _e41 = global.u[12];
    let _e44 = global.u[13];
    let _e47 = global.u[14];
    let _e50 = global.u[15];
    viewMatrix = mat4x4<f32>(vec4<f32>(_e41.x, _e41.y, _e41.z, _e41.w), vec4<f32>(_e44.x, _e44.y, _e44.z, _e44.w), vec4<f32>(_e47.x, _e47.y, _e47.z, _e47.w), vec4<f32>(_e50.x, _e50.y, _e50.z, _e50.w));
    let _e74 = global.u[19];
    uBend = _e74.xy;
    let _e81 = global.u[24];
    directionalLightShadows[0i].shadowIntensity = _e81.x;
    let _e88 = global.u[24];
    directionalLightShadows[0i].shadowBias = _e88.y;
    let _e95 = global.u[24];
    directionalLightShadows[0i].shadowNormalBias = _e95.z;
    let _e102 = global.u[24];
    directionalLightShadows[0i].shadowRadius = _e102.w;
    let _e109 = global.u[25];
    directionalLightShadows[0i].shadowMapSize = _e109.xy;
    let _e113 = global.u[26];
    cameraPosition = _e113.xyz;
    let _e117 = global.u[26];
    isOrthographic = bitcast<i32>(_e117.w);
    let _e122 = global.u[27];
    diffuse = _e122.xyz;
    let _e126 = global.u[28];
    emissive = _e126.xyz;
    let _e130 = global.u[28];
    opacity = _e130.w;
    let _e134 = global.u[29];
    fogColor = _e134.xyz;
    let _e138 = global.u[29];
    fogNear = _e138.w;
    let _e142 = global.u[30];
    fogFar = _e142.x;
    let _e146 = global.u[31];
    uShadeP = _e146.xyzw;
    let _e150 = global.u[32];
    uLaneV = _e150.xy;
    let _e154 = global.u[32];
    receiveShadow = bitcast<i32>(_e154.z);
    let _e159 = global.u[33];
    ambientLightColor_2 = _e159.xyz;
    let _e166 = global.u[34];
    directionalLights[0i].direction = _e166.xyz;
    let _e173 = global.u[35];
    directionalLights[0i].color = _e173.xyz;
    let _e180 = global.u[36];
    hemisphereLights[0i].direction = _e180.xyz;
    let _e187 = global.u[37];
    hemisphereLights[0i].skyColor = _e187.xyz;
    let _e194 = global.u[38];
    hemisphereLights[0i].groundColor = _e194.xyz;
    main_1();
    let _e198 = gl_FragCoord_1;
    pc_fragColor.w = _e198.w;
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
    let _e87 = pc_fragColor;
    return FragmentOutput(_e87);
}
