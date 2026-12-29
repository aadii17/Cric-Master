struct UBO {
    u: array<vec4<f32>, 16>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> modelMatrix: mat4x4<f32>;
var<private> projectionMatrix: mat4x4<f32>;
var<private> viewMatrix: mat4x4<f32>;
var<private> cameraPosition: vec3<f32>;
var<private> t: f32;
var<private> uBend: vec2<f32>;
var<private> uShadeP: vec4<f32>;
var<private> uLaneV: vec2<f32>;
var<private> n: f32;
@group(1) @binding(0)
var T_uShadeMap: texture_2d<f32>;
@group(1) @binding(1)
var S_uShadeMap: sampler;
@group(1) @binding(2)
var T_uTree: texture_2d<f32>;
@group(1) @binding(3)
var S_uTree: sampler;
@group(1) @binding(4)
var T_uGlade: texture_2d<f32>;
@group(1) @binding(5)
var S_uGlade: sampler;
var<private> q_1: vec2<f32>;
var<private> o_1: vec4<f32>;
var<private> li_1: f32;
var<private> part_1: f32;
var<private> yl_1: f32;
var<private> pc_fragColor: vec4<f32>;
var<private> gl_FragCoord_1: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e19 = x_1;
    let _e21 = x_1;
    let _e23 = x_1;
    let _e24 = x_1;
    return (sign(_e19) * log((abs(_e21) + sqrt(((_e23 * _e24) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e19 = p_1;
    let _e22 = p_1;
    return vec2<f32>(_e19.x, (1f - _e22.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e20 = x_3;
    (*i) = trunc(_e20);
    let _e22 = x_3;
    let _e23 = (*i);
    return (_e22 - _e23);
}

fn main_1() {
    var c: vec3<f32>;
    var r: f32;
    var s: f32;
    var f: f32;
    var y: f32;
    var wd: f32;
    var e: f32;
    var r_1: f32;
    var nn: f32;
    var s_1: f32;
    var f_1: f32;
    var e_1: f32;
    var local: vec3<f32>;

    let _e24 = part_1;
    if (_e24 > 0.5f) {
        {
            let _e35 = q_1;
            let _e37 = li_1;
            c = mix(vec3<f32>(0.02f, 0.09f, 0.03f), vec3<f32>(0.1f, 0.24f, 0.03f), vec3((_e35.y * _e37)));
        }
    } else {
        let _e41 = yl_1;
        if (_e41 > 1.5f) {
            {
                let _e44 = q_1;
                r = length(_e44);
                let _e47 = q_1;
                let _e49 = q_1;
                let _e52 = o_1;
                s = ((atan2(_e47.y, _e49.x) + _e52.w) * 0.79577f);
                let _e58 = s;
                f = abs((fract(_e58) - 0.5f));
                let _e64 = f;
                let _e68 = r;
                y = (sin((_e64 * 1.2566f)) * _e68);
                let _e75 = r;
                let _e81 = r;
                wd = ((0.3f * smoothstep(-0.06f, 0.64f, _e75)) * pow(max(0f, (1f - pow(max(0f, ((_e81 - 0.6f) / 0.4f)), 2f))), 0.6f));
                let _e95 = r;
                let _e98 = y;
                let _e99 = wd;
                if ((_e95 > 0.2f) && (_e98 > _e99)) {
                    discard;
                }
                let _e102 = y;
                let _e103 = wd;
                e = (_e102 / max(_e103, 0.01f));
                let _e118 = r;
                let _e124 = e;
                c = mix(vec3<f32>(0.46f, 0.38f, 0.58f), vec3<f32>(0.93f, 0.84f, 0.88f), vec3((smoothstep(0.12f, 0.62f, _e118) * (1f - (0.34f * smoothstep(0.5f, 1f, _e124))))));
                let _e131 = c;
                let _e137 = yl_1;
                c = mix(_e131, vec3<f32>(0.95f, 0.62f, 0.72f), vec3((step(2.5f, _e137) * 0.62f)));
                let _e143 = c;
                let _e146 = s;
                c = (_e143 * (0.93f + (0.07f * sin((_e146 * 6.28f)))));
                let _e153 = r;
                if (_e153 < 0.2f) {
                    let _e167 = q_1;
                    let _e170 = r;
                    c = mix(vec3<f32>(0.9f, 0.42f, 0.05f), vec3<f32>(0.55f, 0.18f, 0.01f), vec3(smoothstep(-0.06f, 0.2f, (-(_e167.y) + (_e170 * 0.4f)))));
                }
                let _e177 = c;
                let _e184 = li_1;
                c = (_e177 * mix(vec3<f32>(0.84f, 0.83f, 0.96f), vec3(1f), vec3(_e184)));
            }
        } else {
            {
                let _e188 = q_1;
                r_1 = length(_e188);
                let _e192 = o_1;
                nn = (5f + floor((fract((_e192.w * 3.3f)) * 2.99f)));
                let _e202 = q_1;
                let _e204 = q_1;
                let _e207 = o_1;
                let _e210 = nn;
                s_1 = (((atan2(_e202.y, _e204.x) + _e207.w) * _e210) / 6.28318f);
                let _e215 = s_1;
                f_1 = abs((fract(_e215) - 0.5f));
                let _e221 = r_1;
                let _e226 = f_1;
                let _e229 = r_1;
                let _e231 = nn;
                let _e235 = nn;
                e_1 = length(vec2<f32>(((_e221 - 0.6f) / 0.4f), ((((_e226 * 6.28318f) * _e229) / _e231) / (0.3f - (0.012f * _e235)))));
                let _e242 = r_1;
                let _e245 = e_1;
                if ((_e242 > 0.25f) && (_e245 > 1f)) {
                    discard;
                }
                let _e249 = yl_1;
                if (_e249 > 0.5f) {
                    let _e262 = r_1;
                    local = mix(vec3<f32>(0.93f, 0.5f, 0.02f), vec3<f32>(1f, 0.8f, 0.06f), vec3(smoothstep(0.25f, 0.7f, _e262)));
                } else {
                    let _e276 = r_1;
                    let _e282 = e_1;
                    local = mix(vec3<f32>(0.66f, 0.62f, 0.86f), vec3<f32>(1f, 0.985f, 0.97f), vec3((smoothstep(0.3f, 0.62f, _e276) * (1f - (0.35f * smoothstep(0.55f, 1f, _e282))))));
                }
                let _e290 = local;
                c = _e290;
                let _e291 = r_1;
                if (_e291 < 0.25f) {
                    let _e305 = q_1;
                    let _e308 = r_1;
                    c = mix(vec3<f32>(0.98f, 0.66f, 0.04f), vec3<f32>(0.78f, 0.3f, 0.01f), vec3(smoothstep(-0.1f, 0.26f, (-(_e305.y) + (_e308 * 0.4f)))));
                }
                let _e315 = c;
                let _e322 = li_1;
                c = (_e315 * mix(vec3<f32>(0.42f, 0.52f, 0.86f), vec3(1f), vec3(_e322)));
            }
        }
    }
    let _e326 = c;
    let _e333 = n;
    let _e336 = (_e326 * mix(vec3(1f), vec3<f32>(0.4f, 0.45f, 0.75f), vec3(_e333)));
    pc_fragColor = vec4<f32>(_e336.x, _e336.y, _e336.z, 1f);
    return;
}

fn main_2() {
    let _e25 = global.u[15];
    n = _e25.z;
    main_1();
    let _e29 = gl_FragCoord_1;
    pc_fragColor.w = _e29.w;
    return;
}

@fragment
fn main(@location(0) q: vec2<f32>, @location(1) o: vec4<f32>, @location(2) li: f32, @location(3) part: f32, @location(4) yl: f32, @builtin(position) gl_FragCoord: vec4<f32>) -> FragmentOutput {
    q_1 = q;
    o_1 = o;
    li_1 = li;
    part_1 = part;
    yl_1 = yl;
    gl_FragCoord_1 = gl_FragCoord;
    main_2();
    let _e57 = pc_fragColor;
    return FragmentOutput(_e57);
}
